#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'JURXLOAD.CH'

Static aDadosNTY := {} // Dados de Legendas
Static aDadosNTZ := {} // Dados de Regras de Preenchimento
Static aDadosNVX := {} // Dadofs de Agrupamento Cabeçalho
Static aDadosNUX := {} // Dados de Agrupamento Agrupamentos
Static aDadosNUY := {} // Dados de Agrupamento Campos dos Agrupamentos

//-------------------------------------------------------------------
/*/{Protheus.doc} JurLoadLeg
Cria registros da tabela de legendas conforme parametros.

@param 	cTabela     Tabela de referencia
@param 	cFunction 	Nome da Funcao referente as legendas. Se nao For especificado pega as definiçoes cadastradas com o
nome da funcao em branco para a tabela.

@author Ernani Forastieri
@since 01/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurLoadLeg( cTabela, cFuncao )
Local aArea     := GetArea()
Local aAreaSX2  := SX2->( GetArea() )
Local aStruct   := {}
Local aChave    := {}
Local cChave    := ''
Local nReg      := 0
Local nI        := 0
Local lRet      := .T.
Local cAlias    := 'NTY'
Local cFilTab   := xFilial( cAlias )

ParamType 0 Var cTabela  As Character Optional Default Alias()
ParamType 1 Var cFuncao  As Character Optional Default ''

cFuncao := IIf( Empty( cFuncao ) , Space( 10 ) , cFuncao )

SX2->( dbSetOrder( 1 ) )
SX2->( dbSeek( cAlias ) )
aChave := StrToArray( SX2->X2_UNICO, '+' )

aAdd( aStruct, 'NTY_FILIAL' )
aAdd( aStruct, 'NTY_TABELA' )
aAdd( aStruct, 'NTY_FUNCAO' )
aAdd( aStruct, 'NTY_SEQ'    )
aAdd( aStruct, 'NTY_REGRA'  )
aAdd( aStruct, 'NTY_COR'    )
aAdd( aStruct, 'NTY_LEGEND' )
aAdd( aStruct, 'NTY_LEGENG' )
aAdd( aStruct, 'NTY_LEGSPA' )
aAdd( aStruct, 'NTY_PROPRI' )

// Cores GREEN, RED, YELLOW, ORANGE, BLUE , GRAY , BROWN , BLACK, PINK, WHITE

If Len( aDadosNTY ) == 0

	aAdd( aDadosNTY, { cFilTab, 'NSU', '          ', '001', 'NSU_FIMVGN > DATE() .OR. EMPTY(NSU_FIMVGN) .OR. NSU_DCAREN > DATE()                                                          ', 'GREEN          ', STR0023, STR0023, STR0023, 'S' } ) //"Ativo                                             "###"Ativo                                             "###"Ativo                                             "
	aAdd( aDadosNTY, { cFilTab, 'NSU', '          ', '002', 'NSU_FIMVGN <= DATE() .OR. NSU_DCAREN <= DATE()                                                                                ', 'RED            ', STR0024, STR0024, STR0024, 'S' } ) //"Encerrado                                         "###"Encerrado                                         "###"Encerrado
	aAdd( aDadosNTY, { cFilTab, 'NQL', '          ', '001', "JURLEGANEX('NQL','NQL->NQL_COD', "+"'"+"XFILIAL("+chr(34)+"NQL"+chr(34)+")+NQL->NQL_COD"+"'"+")				", 'GREEN          ', STR0003, STR0003, STR0003, 'S' } ) //"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "
	aAdd( aDadosNTY, { cFilTab, 'NQL', '          ', '002', "!JURLEGANEX('NQL','NQL->NQL_COD', "+"'"+"XFILIAL("+chr(34)+"NQL"+chr(34)+")+NQL->NQL_COD"+"'"+")			", 'RED            ', STR0004, STR0004, STR0004, 'S' } ) //"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "
	aAdd( aDadosNTY, { cFilTab, 'NSY', '          ', '001', "JURLEGANEX('NSY','NSY->NSY_COD', "+"'"+"XFILIAL("+chr(34)+"NSY"+chr(34)+")+NSY->NSY_COD+NSY->NSY_CAJURI"+"'"+")				", 'GREEN          ', STR0003, STR0003, STR0003, 'S' } ) //"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "
	aAdd( aDadosNTY, { cFilTab, 'NSY', '          ', '002', "!JURLEGANEX('NSY','NSY->NSY_COD', "+"'"+"XFILIAL("+chr(34)+"NSY"+chr(34)+")+NSY->NSY_COD+NSY->NSY_CAJURI"+"'"+")			", 'RED            ', STR0004, STR0004, STR0004, 'S' } ) //"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "
	aAdd( aDadosNTY, { cFilTab, 'NT2', '          ', '001', "JURLEGANEX('NT2','NT2->NT2_CAJURI+NT2->NT2_COD', "+"'"+"XFILIAL("+chr(34)+"NT2"+chr(34)+")+NT2->NT2_CAJURI+NT2->NT2_COD"+"'"+")				", 'GREEN          ', STR0003, STR0003, STR0003, 'S' } ) //"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "
	aAdd( aDadosNTY, { cFilTab, 'NT2', '          ', '002', "!JURLEGANEX('NT2','NT2->NT2_CAJURI+NT2->NT2_COD', "+"'"+"XFILIAL("+chr(34)+"NT2"+chr(34)+")+NT2->NT2_CAJURI+NT2->NT2_COD"+"'"+")			", 'RED            ', STR0004, STR0004, STR0004, 'S' } ) //"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "
	aAdd( aDadosNTY, { cFilTab, 'NT3', '          ', '001', "JURLEGANEX('NT3','NT3->NT3_CAJURI+NT3->NT3_COD', "+"'"+"XFILIAL("+chr(34)+"NT3"+chr(34)+")+NT3->NT3_CAJURI+NT3->NT3_COD"+"'"+")				", 'GREEN          ', STR0003, STR0003, STR0003, 'S' } ) //"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "
	aAdd( aDadosNTY, { cFilTab, 'NT3', '          ', '002', "!JURLEGANEX('NT3','NT3->NT3_CAJURI+NT3->NT3_COD', "+"'"+"XFILIAL("+chr(34)+"NT3"+chr(34)+")+NT3->NT3_CAJURI+NT3->NT3_COD"+"'"+")			", 'RED            ', STR0004, STR0004, STR0004, 'S' } ) //"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "
	aAdd( aDadosNTY, { cFilTab, 'NT4', '          ', '001', "JURLEGANEX('NT4','NT4->NT4_COD', "+"'"+"XFILIAL("+chr(34)+"NT4"+chr(34)+")+NT4->NT4_COD"+"'"+")				", 'GREEN          ', STR0003, STR0003, STR0003, 'S' } ) //"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "
	aAdd( aDadosNTY, { cFilTab, 'NT4', '          ', '002', "!JURLEGANEX('NT4','NT4->NT4_COD', "+"'"+"XFILIAL("+chr(34)+"NT4"+chr(34)+")+NT4->NT4_COD"+"'"+")			", 'RED            ', STR0004, STR0004, STR0004, 'S' } ) //"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "
	aAdd( aDadosNTY, { cFilTab, 'NTA', '          ', '001', "Posicione('NQN', 1 , xFilial('NQN') + NTA->NTA_CRESUL , 'NQN_TIPO') == '2'                          ", 'GREEN          ', STR0005, STR0005, STR0005, 'S' } ) //"Efetuado                                          "###"Efetuado                                          "###"Efetuado                                          "
	aAdd( aDadosNTY, { cFilTab, 'NTA', '          ', '002', "(Posicione('NQN',1,xFilial('NQN')+NTA->NTA_CRESUL,'NQN_TIPO')=='1').AND.(NTA->NTA_DTFLWP<DATE())    ", 'RED            ', STR0006, STR0006, STR0006, 'S' } ) //"Pendente - Em Atraso                              "###"Pendente - Em Atraso                              "###"Pendente - Em Atraso                              "
	aAdd( aDadosNTY, { cFilTab, 'NTA', '          ', '003', "Posicione('NQN', 1 , xFilial('NQN') + NTA->NTA_CRESUL , 'NQN_TIPO') == '3'                          ", 'GRAY           ', STR0007, STR0007, STR0007, 'S' } ) //"Cancelado                                         "###"Cancelado                                         "###"Cancelado                                         "
	aAdd( aDadosNTY, { cFilTab, 'NTA', '          ', '004', 'JUR106PEN()                                                                                         ', 'YELLOW         ', STR0008, STR0008, STR0008, 'S' } ) //"Pendente - Em Andamento                           "###"Pendente - Em Andamento                           "###"Pendente - Em Andamento                           "
	aAdd( aDadosNTY, { cFilTab, 'NTA', '          ', '005', 'JUR106REAG()                                                                                        ', 'BLUE           ', STR0009, STR0009, STR0009, 'S' } ) //"Reagendado                                        "###"Reagendado                                        "###"Reagendado                                        "
	aAdd( aDadosNTY, { cFilTab, 'NTA', '          ', '006', "Posicione('NQN', 1 , xFilial('NQN') + NTA->NTA_CRESUL , 'NQN_TIPO') == '4'"						 , 'WHITE'			 , STR0064, STR0064, STR0064, 'S' } ) //"Em Aprovação                                      "###"Em Aprovação                                      "###"Em Aprovação                                      "
	aAdd( aDadosNTY, { cFilTab, 'NUN', '          ', '001', "JURLEGANEX('NUN','NUN->NUN_COD', "+"'"+"XFILIAL("+chr(34)+"NUP"+chr(34)+")+NUN->NUN_COD+NUP->NUP_COD+NUP->NUP_CTPDOC"+"'"+")				", 'GREEN          ', STR0003, STR0003, STR0003, 'S' } ) //"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "
	aAdd( aDadosNTY, { cFilTab, 'NUN', '          ', '002', "!JURLEGANEX('NUN','NUN->NUN_COD', "+"'"+"XFILIAL("+chr(34)+"NUP"+chr(34)+")+NUN->NUN_COD+NUP->NUP_COD+NUP->NUP_CTPDOC"+"'"+")				", 'RED            ', STR0004, STR0004, STR0004, 'S' } ) //"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "
	aAdd( aDadosNTY, { cFilTab, 'NUZ', '          ', '001', 'NUZ_USAPRO=="1".AND.NUZ_USACAS=="1"                                                                 ', 'GREEN          ', STR0010, STR0010, STR0010, 'S' } ) //"Usado Processo/Caso                               "###"Usado Processo/Caso                               "###"Usado Processo/Caso                               "
	aAdd( aDadosNTY, { cFilTab, 'NUZ', '          ', '002', 'NUZ_USAPRO=="1".AND.NUZ_USACAS=="2"                                                                 ', 'YELLOW         ', STR0011, STR0011, STR0011, 'S' } ) //"Usado Processo                                    "###"Usado Processo                                    "###"Usado Processo                                    "
	aAdd( aDadosNTY, { cFilTab, 'NUZ', '          ', '003', 'NUZ_USAPRO=="2".AND.NUZ_USACAS=="1"                                                                 ', 'BLUE           ', STR0012, STR0012, STR0012, 'S' } ) //"Usado Caso                                        "###"Usado Caso                                        "###"Usado Caso                                        "
	aAdd( aDadosNTY, { cFilTab, 'NUZ', '          ', '004', 'NUZ_USAPRO=="2".AND.NUZ_USACAS=="2"                                                                 ', 'GRAY           ', STR0013, STR0013, STR0013, 'S' } ) //"Nao Usado                                         "###"Nao Usado                                         "###"Nao Usado                                         "
	aAdd( aDadosNTY, { cFilTab, 'NTY', '          ', '001', 'NTY_PROPRI == "S"                                                                                   ', 'BLUE           ', STR0014, STR0015, STR0015, 'S' } ) //"Legenda Padrão                                    "###"Não Permite Alteração                             "###"Não Permite Alteração                             "
	aAdd( aDadosNTY, { cFilTab, 'NTY', '          ', '002', 'NTY_PROPRI <> "S"                                                                                   ', 'YELLOW         ', STR0016, STR0017, STR0017, 'S' } ) //"Legenda Customizada                               "###"Permite Alteração                                 "###"Permite Alteração                                 "
	aAdd( aDadosNTY, { cFilTab, 'NTZ', '          ', '001', 'NTZ_PROPRI == "S"                                                                                   ', 'RED            ', STR0015, STR0015, STR0015, 'S' } ) //"Não Permite Alteração                             "###"Não Permite Alteração                             "###"Não Permite Alteração                             "
	aAdd( aDadosNTY, { cFilTab, 'NTZ', '          ', '002', 'NTZ_PROPRI <> "S"                                                                                   ', 'GREEN          ', STR0017, STR0017, STR0017, 'S' } ) //"Permite Alteração                                 "###"Permite Alteração                                 "###"Permite Alteração                                 "
	aAdd( aDadosNTY, { cFilTab, 'NX0', '          ', '001', 'NX0_SITUAC == "1"                                                                                   ', 'GREEN          ', tabela( 'JS', "1", .F. ), tabela( 'JS', "1", .F. ), tabela( 'JS', "1", .F. ), 'S' } ) //"Conferência", "Conferência", "S" } )   //"Conferência"
	aAdd( aDadosNTY, { cFilTab, 'NX0', '          ', '002', 'NX0_SITUAC == "2"                                                                                   ', 'RED            ', tabela( 'JS', "2", .F. ), tabela( 'JS', "2", .F. ), tabela( 'JS', "2", .F. ), 'S' } ) //"Análise", "Análise", "S" } )   //"Análise"
	aAdd( aDadosNTY, { cFilTab, 'NX0', '          ', '003', 'NX0_SITUAC == "3"                                                                                   ', 'YELLOW         ', tabela( 'JS', "3", .F. ), tabela( 'JS', "3", .F. ), tabela( 'JS', "3", .F. ), 'S' } ) //"Alterada", "Alterada", "S" } )   //"Alterada"
	aAdd( aDadosNTY, { cFilTab, 'NX0', '          ', '004', 'NX0_SITUAC == "4"                                                                                   ', 'ORANGE         ', tabela( 'JS', "4", .F. ), tabela( 'JS', "4", .F. ), tabela( 'JS', "4", .F. ), 'S' } ) //"Emitir Fatura", "Emitir Fatura", "S" } )   //"Emitir Fatura"
	aAdd( aDadosNTY, { cFilTab, 'NX0', '          ', '005', 'NX0_SITUAC == "5"                                                                                   ', 'BLUE           ', tabela( 'JS', "5", .F. ), tabela( 'JS', "5", .F. ), tabela( 'JS', "5", .F. ), 'S' } ) //"Emitir Minuta", "Emitir Minuta", "S" } )   //"Emitir Minuta"
	aAdd( aDadosNTY, { cFilTab, 'NX0', '          ', '006', 'NX0_SITUAC == "6"                                                                                   ', 'GRAY           ', tabela( 'JS', "6", .F. ), tabela( 'JS', "6", .F. ), tabela( 'JS', "6", .F. ), 'S' } ) //"Minuta Emitida", "Minuta Emitida", "S" } )   //"Minuta Emitida"
	aAdd( aDadosNTY, { cFilTab, 'NX0', '          ', '007', 'NX0_SITUAC == "7"                                                                                   ', 'BROWN          ', tabela( 'JS', "7", .F. ), tabela( 'JS', "7", .F. ), tabela( 'JS', "7", .F. ), 'S' } ) //"Minuta Cancelada", "Minuta Cancelada", "S" } )   //"Minuta Cancelada"
	aAdd( aDadosNTY, { cFilTab, 'NX0', '          ', '008', 'NX0_SITUAC == "8"                                                                                   ', 'BLACK          ', tabela( 'JS', "8", .F. ), tabela( 'JS', "8", .F. ), tabela( 'JS', "8", .F. ), 'S' } ) //"Pré-Fatura Substituída", "Pré-Fatura Substituída", "S" } )  	 //"Pré-Fatura Substituída"
	aAdd( aDadosNTY, { cFilTab, 'NX0', '          ', '009', 'NX0_SITUAC == "9"                                                                                   ', 'WHITE      	', tabela( 'JS', "9", .F. ), tabela( 'JS', "9", .F. ), tabela( 'JS', "9", .F. ), 'S' } ) //"Minuta Socio"
	aAdd( aDadosNTY, { cFilTab, 'NX0', '          ', '010', 'NX0_SITUAC == "A"                                                                                   ', 'HGREEN         ', tabela( 'JS', "A", .F. ), tabela( 'JS', "A", .F. ), tabela( 'JS', "A", .F. ), 'S' } ) //"Minuta Socio Emitida"
	aAdd( aDadosNTY, { cFilTab, 'NX0', '          ', '011', 'NX0_SITUAC == "B"                                                                                   ', 'BROWN          ', tabela( 'JS', "B", .F. ), tabela( 'JS', "B", .F. ), tabela( 'JS', "B", .F. ), 'S' } ) //"Minuta Socio Cancelada"
	aAdd( aDadosNTY, { cFilTab, 'NX0', '          ', '012', 'NX0_SITUAC == "C"                                                                                   ', 'PINK           ', tabela( 'JS', "C", .F. ), tabela( 'JS', "C", .F. ), tabela( 'JS', "C", .F. ), 'S' } ) //"Em Revisão"
	aAdd( aDadosNTY, { cFilTab, 'NX0', '          ', '013', 'NX0_SITUAC == "D"                                                                                   ', 'HGREEN         ', tabela( 'JS', "D", .F. ), tabela( 'JS', "D", .F. ), tabela( 'JS', "D", .F. ), 'S' } ) //"Revisada"
	aAdd( aDadosNTY, { cFilTab, 'NX0', '          ', '014', 'NX0_SITUAC == "E"                                                                                   ', 'LBLUE          ', tabela( 'JS', "E", .F. ), tabela( 'JS', "E", .F. ), tabela( 'JS', "E", .F. ), 'S' } ) //"Revisada com Restrições"
	aAdd( aDadosNTY, { cFilTab, 'NX0', '          ', '015', 'NX0_SITUAC == "F"                                                                                   ', 'VIOLET         ', tabela( 'JS', "F", .F. ), tabela( 'JS', "F", .F. ), tabela( 'JS', "F", .F. ), 'S' } ) //"Aguardando Sincronização"
	aAdd( aDadosNTY, { cFilTab, 'NWT', '          ', '001', 'NWT_FLAG == "1"                                                                                     ', 'GREEN          ', STR0033, STR0033, STR0033, 'S' } ) //"Registro importado com sucesso"
	aAdd( aDadosNTY, { cFilTab, 'NWT', '          ', '002', 'NWT_FLAG == "2"                                                                                     ', 'RED            ', STR0034, STR0034, STR0034, 'S' } ) //"Registro com falha na importacao"
	aAdd( aDadosNTY, { cFilTab, 'NZF', '          ', '001', 'NZF_STATUS == "1"'																						, 'RED'			, STR0060, STR0060, STR0060, 'S' } ) //"Pendente"	
	aAdd( aDadosNTY, { cFilTab, 'NZF', '          ', '002', 'NZF_STATUS == "2"'																						, 'BLUE'		, STR0061, STR0061, STR0061, 'S' } ) //"Aprovado"
	aAdd( aDadosNTY, { cFilTab, 'NZF', '          ', '003', 'NZF_STATUS == "3"'																						, 'YELLOW'		, STR0062, STR0062, STR0062, 'S' } ) //"Não Aprovado"
	aAdd( aDadosNTY, { cFilTab, 'NZF', '          ', '004', 'NZF_STATUS == "4"'																						, 'GREEN'		, STR0063, STR0063, STR0063, 'S' } ) //"Encerrado"

EndIf
For nReg := 1 To Len( aDadosNTY )

	If aDadosNTY[nReg][1] == xFilial( 'NTY' ) .AND. aDadosNTY[nReg][2] == cTabela .AND. aDadosNTY[nReg][3] == cFuncao
		cChave := ''
		For nI := 1 To Len( aChave )
			cChave += aDadosNTY[nReg][aScan( aStruct, { | x | x == aChave[nI] } ) ]
		Next

		( cAlias )->( dbSetOrder( 1 ) )
		If !( cAlias )->( dbSeek ( cChave ) )
			RecLock( cAlias, .T. )
			For nI := 1 To Len( aStruct )
				( cAlias )->( FieldPut( FieldPos( aStruct[nI] ) , aDadosNTY[nReg][nI] ) )
			Next
			MsUnLock()
		EndIf

	EndIf

Next

RestArea( aAreaSX2 )
RestArea( aArea )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurLoadRul
Cria registros da tabela de regras de preenchimento conforme parametros

@param 	cTabela     Tabela de referencia
@param 	cFunction 	Nome da Funcao referente as legendas. Se nao For especificado pega as definiçoes cadastradas com o
nome da funcao em branco para a tabela.

@author Ernani Forastieri
@since 01/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurLoadRul( cTabela, cFuncao )
Local aArea      := GetArea()
Local aAreaSX2   := SX2->( GetArea() )
Local aStruct    := {}
Local aDadosNTZ  := {}
Local aChave     := {}
Local cChave     := ''
Local nReg       := 0
Local nI         := 0
Local lRet       := .T.
Local cAlias     := 'NTZ'
Local cFilTab   := xFilial( cAlias )

ParamType 0 Var cTabela  As Character Optional Default Alias()
ParamType 1 Var cFuncao  As Character Optional Default ''

cFuncao := IIf( Empty( cFuncao ) , Space( 10 ) , cFuncao )

SX2->( dbSetOrder( 1 ) )
SX2->( dbSeek( cAlias ) )
aChave := StrToArray( SX2->X2_UNICO, '+' )

aAdd( aStruct, 'NTZ_FILIAL' )
aAdd( aStruct, 'NTZ_ORIGEM' )
aAdd( aStruct, 'NTZ_DESTIN' )
aAdd( aStruct, 'NTZ_TIPO'   )
aAdd( aStruct, 'NTZ_FUNCAO' )
aAdd( aStruct, 'NTZ_TABORI' )
aAdd( aStruct, 'NTZ_TABDES' )
aAdd( aStruct, 'NTZ_CONDIC' )
aAdd( aStruct, 'NTZ_PROPRI' )

If Len( aDadosNTZ ) == 0

	aAdd( aDadosNTZ, { cFilTab, 'NSZ_CAREAJ', 'NSZ_CSUBAR', '1', '          ', 'NSZ', 'NSZ', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NSZ_LCLIEN', 'NSZ_NUMCAS', '1', '          ', 'NSZ', 'NSZ', 'SuperGetMV("MV_JCASO1",, "1") == "1"    ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NT2_CAGENC', 'NT2_CCONTA', '3', '          ', 'NT2', 'NT2', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NT2_CBANCO', 'NT2_CAGENC', '3', '          ', 'NT2', 'NT2', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NT9_TIPOP ', 'NT9_CGC   ', '3', '          ', 'NT9', 'NT9', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NT9_TIPOEN', 'NT9_CTPENV', '1', '          ', 'NT9', 'NT9', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NUH_CAGENC', 'NUH_CCONTA', '3', '          ', 'NUH', 'NUH', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NUH_CBANCO', 'NUH_CAGENC', '3', '          ', 'NUH', 'NUH', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NUQ_CCOMAR', 'NUQ_CLOC2N', '1', '          ', 'NUQ', 'NUQ', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NUQ_INSTAN', 'NUQ_CLOC2N', '1', '          ', 'NUQ', 'NUQ', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NUQ_CCORRE', 'NUQ_CADVOG', '1', '          ', 'NUQ', 'NUQ', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NUQ_CLOC2N', 'NUQ_CLOC3N', '3', '          ', 'NUQ', 'NUQ', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NUQ_CNATUR', 'NUQ_CTIPAC', '1', '          ', 'NUQ', 'NUQ', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NUH_CAGENC', 'NUH_CCONTA', '3', '          ', 'NUH', 'NUH', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NUH_CBANCO', 'NUH_CAGENC', '3', '          ', 'NUH', 'NUH', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NUE_CCLIEN', 'NUE_CLOJA' , '3', '          ', 'NUE', 'NUE', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NUE_CLOJA ', 'NUE_CCASO' , '3', '          ', 'NUE', 'NUE', 'SuperGetMV("MV_JCASO1",, "1") == "1"    ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NUE_CFASE ', 'NUE_CTAREF', '3', '          ', 'NUE', 'NUE', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NUE_CTAREF', 'NUE_CTAREB', '3', '          ', 'NUE', 'NUE', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { cFilTab, 'NW2_CCLIEN', 'NW3_CCONTR', '3', '          ', 'NW2', 'NW3', '                                        ', 'S' } )

EndIf

For nReg := 1 To Len( aDadosNTZ )

	If aDadosNTZ[nReg][1] == xFilial( 'NTZ' ) .AND. aDadosNTZ[nReg][7] == cTabela .AND. aDadosNTZ[nReg][5] == cFuncao
		cChave := ''
		For nI := 1 To Len( aChave )
			cChave += aDadosNTZ[nReg][aScan( aStruct, { | x | x == aChave[nI] } ) ]
		Next

		( cAlias )->( dbSetOrder( 1 ) )
		RecLock( cAlias, !( cAlias )->( dbSeek ( cChave ) ) )
		For nI := 1 To Len( aStruct )
			( cAlias )->( FieldPut( FieldPos( aStruct[nI] ) , aDadosNTZ[nReg][nI] ) )
		Next
		MsUnLock()

	EndIf

Next

RestArea( aAreaSX2 )
RestArea( aArea )
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurLoadAgp
Cria registros das tabelas de agrupamento de campos conforme parametros

@param 	cTabela     Tabela de referencia
@param 	cFunction 	Nome da Funcao referente as legendas. Se nao For especificado pega as definiçoes cadastradas com o
nome da funcao em branco para a tabela.

@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurLoadAgp( cTabela, cFuncao )
Local aArea      := GetArea()
Local aAreaSX2   := SX2->( GetArea() )
Local aStruct    := {}
Local aDadosNVX  := {}
Local aChave     := {}
Local cChave     := ''
Local nReg       := 0
Local nI         := 0
Local lRet       := .T.
Local cAlias     := 'NVX'
Local aCriadas   := {}
Local cFilTab   := xFilial( cAlias )

ParamType 0 Var cTabela  As Character Optional Default Alias()
ParamType 1 Var cFuncao  As Character Optional Default ''

cFuncao := IIf( Empty( cFuncao ) , Space( 10 ) , cFuncao )

SX2->( dbSetOrder( 1 ) )
SX2->( dbSeek( cAlias ) )
aChave := StrToArray( SX2->X2_UNICO, '+' )

aAdd( aStruct, 'NVX_FILIAL' )
aAdd( aStruct, 'NVX_TABELA' )
aAdd( aStruct, 'NVX_FUNCAO' )
aAdd( aStruct, 'NVX_OUTROS' )
aAdd( aStruct, 'NVX_OUTENG' )
aAdd( aStruct, 'NVX_OUTSPA' )
aAdd( aStruct, 'NVX_INIFIM' )
aAdd( aStruct, 'NVX_TIPOUT' )
aAdd( aStruct, 'NVX_PROPRI' )

If Len( aDadosNVX ) == 0

	aAdd( aDadosNVX, { cFilTab, 'NT4', '          ', STR0021, STR0021, STR0021, '1', '1', 'S' } ) //"Dados do Andamento                      "###"Dados do Andamento                      "###"Dados do Andamento                      "
	aAdd( aDadosNVX, { cFilTab, 'NTA', '          ', STR0022, STR0022, STR0022, '1', '1', 'S' } ) //"Dados do Follow-up                      "###"Dados do Follow-up                      "###"Dados do Follow-up                      "
	aAdd( aDadosNVX, { cFilTab, 'NVE', '          ', STR0018, STR0018, STR0018, '1', '1', 'S' } ) //"Dados Gerais                            "###"Dados Gerais                            "###"Dados Gerais                            "
	aAdd( aDadosNVX, { cFilTab, 'NT2', '          ', STR0019, STR0019, STR0019, '1', '1', 'S' } ) //"Dados Garantia / Alvará                 "###"Dados Garantia / Alvará                 "###"Dados Garantia / Alvará                 "
	aAdd( aDadosNVX, { cFilTab, 'NSY', '          ', STR0018, STR0018, STR0018, '1', '1', 'S' } ) //"Dados Gerais                            "###"Dados Gerais                            "###"Dados Gerais                            "
	aAdd( aDadosNVX, { cFilTab, 'NT3', '          ', STR0020, STR0020, STR0020, '1', '1', 'S' } ) //"Dados Despesa Jurídica                  "###"Dados Despesa Jurídica                  "###"Dados Despesa Jurídica                  "
	aAdd( aDadosNVX, { cFilTab, 'NT0', '          ', STR0018, STR0018, STR0018, '1', '1', 'S' } ) //"Dados Gerais                            "###"Dados Gerais                            "###"Dados Gerais                            "
	aAdd( aDadosNVX, { cFilTab, 'NVK', '          ', STR0018, STR0018, STR0018, '1', '1', 'S' } ) //"Dados Gerais                            "###"Dados Gerais                            "###"Dados Gerais                            "
	aAdd( aDadosNVX, { cFilTab, 'NWU', '          ', STR0018, STR0018, STR0018, '1', '1', 'S' } ) //"Dados Gerais                            "###"Dados Gerais                            "###"Dados Gerais                            "
	Aadd( aDadosNVX, { cFilTab ,'NUF', '          ', STR0018, STR0018, STR0018, '1', '1', 'S' } ) //"Dados Gerais                            "###"Dados Gerais                            "###"Dados Gerais                            "

EndIf

For nReg := 1 To Len( aDadosNVX )

	If aDadosNVX[nReg][1] == xFilial( 'NVX' ) .AND. aDadosNVX[nReg][2] == cTabela .AND. aDadosNVX[nReg][3] == cFuncao

		cChave := ''
		For nI := 1 To Len( aChave )
			cChave += aDadosNVX[nReg][aScan( aStruct, { | x | x == aChave[nI] } ) ]
		Next

		( cAlias )->( dbSetOrder( 1 ) )
		If !( cAlias )->( dbSeek ( cChave ) )
			aAdd( aCriadas, { aDadosNVX[nReg][1], aDadosNVX[nReg][2], aDadosNVX[nReg][3] } )
			RecLock( cAlias, .T.  )
			For nI := 1 To Len( aStruct )
				( cAlias )->( FieldPut( FieldPos( aStruct[nI] ) , aDadosNVX[nReg][nI] ) )
			Next
			MsUnLock()
		EndIf

	EndIf

Next


// Agrupamentos
aStruct  := {}
aChave   := {}
cChave   := ''
cAlias   := 'NUX'
cFilTab  := xFilial( cAlias )

SX2->( dbSeek( cAlias ) )
aChave := StrToArray( SX2->X2_UNICO, '+' )

aAdd( aStruct, 'NUX_FILIAL' )
aAdd( aStruct, 'NUX_TABELA' )
aAdd( aStruct, 'NUX_FUNCAO' )
aAdd( aStruct, 'NUX_CODGRP' )
aAdd( aStruct, 'NUX_GRUPO'  )
aAdd( aStruct, 'NUX_SEQ'    )
aAdd( aStruct, 'NUX_GRUENG' )
aAdd( aStruct, 'NUX_GRUSPA' )
aAdd( aStruct, 'NUX_TIPO'   )

If Len( aDadosNUX ) == 0
	aAdd( aDadosNUX, { cFilTab, 'NT4', '          ', '001', 'Dados do Assunto Jurídico               ', '01', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NTA', '          ', '001', 'Dados do Assunto Jurídico               ', '01', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NVE', '          ', '001', 'Dados do caso                           ', '01', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '001', 'Objeto                                  ', '01', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '002', '1ª Instancia                            ', '02', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '003', 'Contingência                            ', '03', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '004', '2ª Instancia                            ', '04', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '005', 'Tribunal Superior                       ', '05', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NT3', '          ', '001', 'Dados do Assunto Jurídico               ', '01', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NT0', '          ', '001', 'teste1                                  ', '01', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NT2', '          ', '001', 'Dados do Assunto Jurídico               ', '01', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NVK', '          ', '001', 'Restricao Correspondentes - Andamento   ', '01', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NVK', '          ', '002', 'Restricao Correspondentes - Consulta    ', '02', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '006', 'Multa Objeto                            ', '02', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '007', 'Juros Objeto                            ', '03', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '008', 'Totais Objeto                           ', '04', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '009', 'Dados Processo                          ', '09', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '010', 'Multa 1ª Instância                      ', '10', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '011', 'Juros 1ª Instância                      ', '11', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '012', 'Totais 1ª Instância                     ', '12', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '013', 'Multa 2ª Instância                      ', '13', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '014', 'Juros 2ª Instância                      ', '14', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '015', 'Totais 2ª Instância                     ', '15', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '016', 'Multa Tribunal Superior                 ', '16', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '017', 'Juros Tribunal Superior                 ', '17', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '018', 'Totais Tribunal Superior                ', '18', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '019', 'Multa Contigência                       ', '19', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '020', 'Juros Contigência                       ', '20', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NSY', '          ', '021', 'Totais Contigência                      ', '21', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NWU', '          ', '001', 'Dados do Contrato                       ', '01', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NWU', '          ', '002', 'Ministério                              ', '02', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NWU', '          ', '003', 'Agência                                 ', '03', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NWU', '          ', '004', 'Casa Civil                              ', '04', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NWU', '          ', '005', 'Congresso                               ', '05', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '001', 'Objeto                                  ', '01', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '002', '1ª Instancia                            ', '02', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '003', 'Contingência                            ', '03', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '004', '2ª Instancia                            ', '04', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '005', 'Tribunal Superior                       ', '05', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '006', 'Multa Objeto                            ', '02', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '007', 'Juros Objeto                            ', '03', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '008', 'Totais Objeto                           ', '04', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '009', 'Dados Processo                          ', '09', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '010', 'Multa 1ª Instância                      ', '10', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '011', 'Juros 1ª Instância                      ', '11', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '012', 'Totais 1ª Instância                     ', '12', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '013', 'Multa 2ª Instância                      ', '13', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '014', 'Juros 2ª Instância                      ', '14', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '015', 'Totais 2ª Instância                     ', '15', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '016', 'Multa Tribunal Superior                 ', '16', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '017', 'Juros Tribunal Superior                 ', '17', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '018', 'Totais Tribunal Superior                ', '18', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '019', 'Multa Contigência                       ', '19', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '020', 'Juros Contigência                       ', '20', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { cFilTab, 'NZ1', '          ', '021', 'Totais Contigência                      ', '21', '                                        ', '                                        ', '1' } )
	Aadd( aDadosNUX, { cFilTab, 'NUF', '          ', '001', 'Dados da Fatura                         ', '01', '                                        ', '                                        ', '1' } )
EndIf

For nReg := 1 To Len( aDadosNUX )

	If aScan( aCriadas, { | aX | aX[1] == aDadosNUX[nReg][1] .AND. aX[2] == aDadosNUX[nReg][2] .AND. aX[3] == aDadosNUX[nReg][3] } ) > 0
		cChave := ''
		For nI := 1 To Len( aChave )
			cChave += aDadosNUX[nReg][aScan( aStruct, { | x | x == aChave[nI] } ) ]
		Next

		( cAlias )->( dbSetOrder( 1 ) )
		If !( cAlias )->( dbSeek ( cChave ) )
			RecLock( cAlias, .T. )
			For nI := 1 To Len( aStruct )
				( cAlias )->( FieldPut( FieldPos( aStruct[nI] ) , aDadosNUX[nReg][nI] ) )
			Next
			MsUnLock()
		EndIf
	EndIf

Next


// Campos dos Agrupamentos
aStruct  := {}
aChave   := {}
cChave   := ''
cAlias   := 'NUY'
cFilTab  := xFilial( cAlias )

SX2->( dbSeek( cAlias ) )
aChave := StrToArray( SX2->X2_UNICO, '+' )

aAdd( aStruct, 'NUY_FILIAL' )
aAdd( aStruct, 'NUY_TABELA' )
aAdd( aStruct, 'NUY_FUNCAO' )
aAdd( aStruct, 'NUY_CODGRP' )
aAdd( aStruct, 'NUY_CAMPO' )

If Len(  aDadosNUY ) == 0
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '001', 'NSY_CMOPED' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '001', 'NSY_DMOPED' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '001', 'NSY_PEDATA' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '001', 'NSY_PEINVL' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '001', 'NSY_PESOMA' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '001', 'NSY_PEVLR ' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '001', 'NSY_PEVLRA' } )
//	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '001', 'NSY_SAPE  ' } ) está em duplicidade com o grupo 8
//	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '001', 'NSY_SPE   ' } ) está em duplicidade com o grupo 8
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '002', 'NSY_CMOIN1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '002', 'NSY_DMOIN1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '002', 'NSY_SAV1  ' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '002', 'NSY_SV1   ' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '002', 'NSY_V1DATA' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '002', 'NSY_V1INVL' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '002', 'NSY_V1SOMA' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '002', 'NSY_V1VLR ' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '002', 'NSY_V1VLRA' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '003', 'NSY_CMOCON' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '003', 'NSY_DMOCON' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '003', 'NSY_DTCONT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '003', 'NSY_INECON' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '003', 'NSY_SLCONA' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '003', 'NSY_SLCONT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '003', 'NSY_SOMCON' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '003', 'NSY_VLCONA' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '003', 'NSY_VLCONT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '004', 'NSY_CMOIN2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '004', 'NSY_DMOIN2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '004', 'NSY_SAV2  ' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '004', 'NSY_SV2   ' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '004', 'NSY_V2DATA' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '004', 'NSY_V2INVL' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '004', 'NSY_V2SOMA' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '004', 'NSY_V2VLR ' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '004', 'NSY_V2VLRA' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '005', 'NSY_CMOTRI' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '005', 'NSY_DMOTRI' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '005', 'NSY_SATR  ' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '005', 'NSY_STR   ' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '005', 'NSY_TRDATA' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '005', 'NSY_TRVLR ' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '005', 'NSY_DTMUTR' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '005', 'NSY_PERMUT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '005', 'NSY_TRINVL' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '005', 'NSY_TRSOMA' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '005', 'NSY_TRVLRA' } )
	aAdd( aDadosNUY, { cFilTab, 'NT0', '          ', '001', 'NT0_COD   ' } )
	aAdd( aDadosNUY, { cFilTab, 'NT0', '          ', '001', 'NT0_NOME  ' } )
	aAdd( aDadosNUY, { cFilTab, 'NT2', '          ', '001', 'NT2_CCLIEN' } )
	aAdd( aDadosNUY, { cFilTab, 'NT2', '          ', '001', 'NT2_DCASO ' } )
	aAdd( aDadosNUY, { cFilTab, 'NT2', '          ', '001', 'NT2_DCLIEN' } )
	aAdd( aDadosNUY, { cFilTab, 'NT2', '          ', '001', 'NT2_DSITUA' } )
	aAdd( aDadosNUY, { cFilTab, 'NT2', '          ', '001', 'NT2_DTDIST' } )
	aAdd( aDadosNUY, { cFilTab, 'NT2', '          ', '001', 'NT2_LCLIEN' } )
	aAdd( aDadosNUY, { cFilTab, 'NT2', '          ', '001', 'NT2_NUMCAS' } )
	aAdd( aDadosNUY, { cFilTab, 'NT2', '          ', '001', 'NT2_NUMPRO' } )
	aAdd( aDadosNUY, { cFilTab, 'NT2', '          ', '001', 'NT2_PATIVO' } )
	aAdd( aDadosNUY, { cFilTab, 'NT2', '          ', '001', 'NT2_PPASSI' } )
	aAdd( aDadosNUY, { cFilTab, 'NT3', '          ', '001', 'NT3_CCLIEN' } )
	aAdd( aDadosNUY, { cFilTab, 'NT3', '          ', '001', 'NT3_DCASO ' } )
	aAdd( aDadosNUY, { cFilTab, 'NT3', '          ', '001', 'NT3_DCLIEN' } )
	aAdd( aDadosNUY, { cFilTab, 'NT3', '          ', '001', 'NT3_DSITUA' } )
	aAdd( aDadosNUY, { cFilTab, 'NT3', '          ', '001', 'NT3_DTDIST' } )
	aAdd( aDadosNUY, { cFilTab, 'NT3', '          ', '001', 'NT3_LCLIEN' } )
	aAdd( aDadosNUY, { cFilTab, 'NT3', '          ', '001', 'NT3_NUMCAS' } )
	aAdd( aDadosNUY, { cFilTab, 'NT3', '          ', '001', 'NT3_NUMPRO' } )
	aAdd( aDadosNUY, { cFilTab, 'NT3', '          ', '001', 'NT3_PATIVO' } )
	aAdd( aDadosNUY, { cFilTab, 'NT3', '          ', '001', 'NT3_PPASSI' } )
	aAdd( aDadosNUY, { cFilTab, 'NT4', '          ', '001', 'NT4_CCLIEN' } )
	aAdd( aDadosNUY, { cFilTab, 'NT4', '          ', '001', 'NT4_DCASO ' } )
	aAdd( aDadosNUY, { cFilTab, 'NT4', '          ', '001', 'NT4_DCLIEN' } )
	aAdd( aDadosNUY, { cFilTab, 'NT4', '          ', '001', 'NT4_DSITUA' } )
	aAdd( aDadosNUY, { cFilTab, 'NT4', '          ', '001', 'NT4_DTDIST' } )
	aAdd( aDadosNUY, { cFilTab, 'NT4', '          ', '001', 'NT4_LCLIEN' } )
	aAdd( aDadosNUY, { cFilTab, 'NT4', '          ', '001', 'NT4_NUMCAS' } )
	aAdd( aDadosNUY, { cFilTab, 'NT4', '          ', '001', 'NT4_NUMPRO' } )
	aAdd( aDadosNUY, { cFilTab, 'NT4', '          ', '001', 'NT4_PATIVO' } )
	aAdd( aDadosNUY, { cFilTab, 'NT4', '          ', '001', 'NT4_PPASSI' } )
	aAdd( aDadosNUY, { cFilTab, 'NTA', '          ', '001', 'NTA_CCLIEN' } )
	aAdd( aDadosNUY, { cFilTab, 'NTA', '          ', '001', 'NTA_DCASO ' } )
	aAdd( aDadosNUY, { cFilTab, 'NTA', '          ', '001', 'NTA_DCLIEN' } )
	aAdd( aDadosNUY, { cFilTab, 'NTA', '          ', '001', 'NTA_DSITUA' } )
	aAdd( aDadosNUY, { cFilTab, 'NTA', '          ', '001', 'NTA_DTDIST' } )
	aAdd( aDadosNUY, { cFilTab, 'NTA', '          ', '001', 'NTA_LCLIEN' } )
	aAdd( aDadosNUY, { cFilTab, 'NTA', '          ', '001', 'NTA_NUMCAS' } )
	aAdd( aDadosNUY, { cFilTab, 'NTA', '          ', '001', 'NTA_NUMPRO' } )
	aAdd( aDadosNUY, { cFilTab, 'NTA', '          ', '001', 'NTA_PATIVO' } )
	aAdd( aDadosNUY, { cFilTab, 'NTA', '          ', '001', 'NTA_PPASSI' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_CPART1' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_DPART1' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_CESCRI' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_DESCRI' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_TPHORA' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_DAREAJ' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_DTPLAN' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_DESPAD' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_VLHORA' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_EXITO ' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_VIRTUA' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_CIDIO ' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_DIDIO ' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_DSPDIS' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_CTABH ' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_DTABH ' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_CTABS ' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_DTABS ' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_OBSFAT' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_REDFAT' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_LANTS ' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_LANDSP' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_LANTAB' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_ENCDES' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_ENCHON' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_ENCTAB' } )
	If ( NVE->( FieldPos( "NVE_SIGLA5" )) > 0 )
		aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_SIGLA5' } )
		aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_CPART5' } )
		aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_DPART5' } )
	EndIf
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '001', 'NSY_DTJURO' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '001', 'NSY_PERMUL' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '002', 'NSY_DTJUR1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '002', 'NSY_PERMU1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '003', 'NSY_DTJURC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '003', 'NSY_PERMUC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '004', 'NSY_DTJUR2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '004', 'NSY_PERMU2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '005', 'NSY_DTJURT' } )
	aAdd( aDadosNUY, { cFilTab, 'NVK', '          ', '001', 'NVK_CCORR1' } )
	aAdd( aDadosNUY, { cFilTab, 'NVK', '          ', '001', 'NVK_CLOJA1' } )
	aAdd( aDadosNUY, { cFilTab, 'NVK', '          ', '001', 'NVK_DCORR1' } )
	aAdd( aDadosNUY, { cFilTab, 'NVK', '          ', '002', 'NVK_CCORR2' } )
	aAdd( aDadosNUY, { cFilTab, 'NVK', '          ', '002', 'NVK_CLOJA2' } )
	aAdd( aDadosNUY, { cFilTab, 'NVK', '          ', '002', 'NVK_DCORR2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '002', 'NSY_CFCOR1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '002', 'NSY_DFCOR1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '001', 'NSY_CCOMON' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '001', 'NSY_DCOMON' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '003', 'NSY_CFCORC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '003', 'NSY_DFCORC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '004', 'NSY_CFCOR2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '004', 'NSY_DFCOR2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '005', 'NSY_CFCORT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '005', 'NSY_DFCORT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '001', 'NSY_DTMULT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '002', 'NSY_DTMUL1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '003', 'NSY_DTMULC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '004', 'NSY_DTMUL2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '010', 'NSY_DTMUT1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '001', 'NSY_MULATU' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '002', 'NSY_MULAT1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '005', 'NSY_VLRMUT' } )
	aAdd( aDadosNUY, { cFilTab, 'NVE', '          ', '001', 'NVE_SIGLA1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '006', 'NSY_CALMUL' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '006', 'NSY_DTAMUL' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '006', 'NSY_DTINCM' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '006', 'NSY_CMOEMU' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '006', 'NSY_SIMBMM' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '006', 'NSY_VLRMUL' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '006', 'NSY_MUATUA' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '007', 'NSY_CJUROS' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '007', 'NSY_DTJURJ' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '007', 'NSY_DTINJU' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '007', 'NSY_CMOEJU' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '007', 'NSY_SIMBMJ' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '007', 'NSY_VLRJUR' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '007', 'NSY_JURATU' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '008', 'NSY_SPE'    } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '008', 'NSY_SAPE'   } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '008', 'NSY_TOTPED' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '008', 'NSY_TOPEAT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '006', 'NSY_CFCMUL' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '006', 'NSY_DFCMUL' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '007', 'NSY_FCJURO' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '007', 'NSY_DFCJUR' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '009', 'NSY_CCLIEN' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '009', 'NSY_LCLIEN' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '009', 'NSY_DCLIEN' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '009', 'NSY_NUMCAS' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '009', 'NSY_DCASO'  } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '009', 'NSY_PATIVO' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '009', 'NSY_PPASSI' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '009', 'NSY_DSITUA' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '009', 'NSY_NUMPRO' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '009', 'NSY_DTDIST' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '010', 'NSY_CAMUL1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '010', 'NSY_CFJUR1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '010', 'NSY_DFCMU1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '010', 'NSY_DTINC1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '010', 'NSY_CMOEM1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '010', 'NSY_SIMBM1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '010', 'NSY_VLRMU1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '010', 'NSY_MUATU1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '011', 'NSY_CJURO1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '011', 'NSY_FCJUR1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '011', 'NSY_DFCJU1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '011', 'NSY_DTJU1'  } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '011', 'NSY_DTINJ1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '011', 'NSY_CMOEJ1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '011', 'NSY_SIMBJ1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '011', 'NSY_VLRJU1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '011', 'NSY_JUATU1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '012', 'NSY_TOTOR1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '012', 'NSY_TOTAT1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '013', 'NSY_CAMUL2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '013', 'NSY_CFMUL2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '013', 'NSY_DFCMU2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '013', 'NSY_DTMUT2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '013', 'NSY_DTINC2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '013', 'NSY_CMOEM2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '013', 'NSY_SIMBM2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '004', 'NSY_MULAT2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '014', 'NSY_CJURO2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '014', 'NSY_FCJUR2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '014', 'NSY_DFCJU2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '014', 'NSY_DTJU2'  } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '014', 'NSY_DTINJ2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '014', 'NSY_CMOEJ2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '014', 'NSY_SIMBJ2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '015', 'NSY_TOTOR2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '015', 'NSY_TOTAT2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '015', 'NSY_SV2'    } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '015', 'NSY_SAV2'   } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '012', 'NSY_SV1'    } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '012', 'NSY_SAV1'   } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '016', 'NSY_CAMULT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '016', 'NSY_CFMULT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '016', 'NSY_DFCMUT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '016', 'NSY_DTMUTT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '016', 'NSY_DTINCT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '016', 'NSY_CMOEMT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '016', 'NSY_SIMBMT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '016', 'NSY_VLRMT'  } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '016', 'NSY_MUATT'  } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '017', 'NSY_CJUROT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '017', 'NSY_FCJURT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '017', 'NSY_FCJURT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '017', 'NSY_DFCJUT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '017', 'NSY_DTJUT'  } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '017', 'NSY_DTINJT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '017', 'NSY_CMOEJT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '017', 'NSY_SIMBJT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '017', 'NSY_VLRJUT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '017', 'NSY_JUATUT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '018', 'NSY_TOTORT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '018', 'NSY_TOTATT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '018', 'NSY_STR'    } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '018', 'NSY_SATR'   } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '019', 'NSY_CAMULC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '019', 'NSY_CFMULC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '019', 'NSY_DFCMUC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '019', 'NSY_DTMUTC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '019', 'NSY_DTINCC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '019', 'NSY_CMOEMC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '019', 'NSY_SIMBMC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '019', 'NSY_VLRMUC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '019', 'NSY_MUATC'  } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '020', 'NSY_CJUROC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '020', 'NSY_FCJURC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '020', 'NSY_DFCJUC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '020', 'NSY_DTJUC'  } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '020', 'NSY_DTINJC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '020', 'NSY_CMOEJC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '020', 'NSY_SIMBJC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '020', 'NSY_JUATUC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '020', 'NSY_CLRJUC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '021', 'NSY_TOTORC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '021', 'NSY_TOTATC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '021', 'NSY_SLCONT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '021', 'NSY_SLCONA' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '001', 'NSY_CCORPE' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '001', 'NSY_CJURPE' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '006', 'NSY_CCORMP' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '006', 'NSY_CJURMP' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '007', 'NSY_CCORJP' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '007', 'NSY_CJURJP' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '002', 'NSY_CCORP1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '002', 'NSY_CJURP1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '003', 'NSY_CCORPC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '003', 'NSY_CJURPC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '004', 'NSY_CCORP2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '004', 'NSY_CJURP2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '005', 'NSY_CCORPT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '005', 'NSY_CJURPT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '010', 'NSY_CCORM1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '010', 'NSY_CJURM1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '011', 'NSY_CCORJ1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '011', 'NSY_CJURJ1' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '013', 'NSY_CCORM2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '013', 'NSY_CJURM2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '014', 'NSY_CCORJ2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '014', 'NSY_CJURJ2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '016', 'NSY_CCORMT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '016', 'NSY_CJURMT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '017', 'NSY_CCORJT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '017', 'NSY_CJURJT' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '019', 'NSY_CCORMC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '019', 'NSY_CJURMC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '003', 'NSY_MULATC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '020', 'NSY_CCORJC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '020', 'NSY_CJURJC' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '013', 'NSY_MUATU2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '013', 'NSY_VLRMU2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '014', 'NSY_VLRJU2' } )
	aAdd( aDadosNUY, { cFilTab, 'NSY', '          ', '014', 'NSY_JUATU2' } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '001', 'NWU_DTFIMP' } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '001', 'NWU_DTINIO' } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '001', 'NWU_DTINIP' } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '001', 'NWU_DTPROT' } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '001', 'NWU_DTRENI' } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '001', 'NWU_DTVENO' } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '001', 'NWU_NUM'    } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '001', 'NWU_PRAZOT' } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '001', 'NWU_PRAZOR' } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '001', 'NWU_PRAZOM' } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '001', 'NWU_TPPRA'  } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '002', 'NWU_DTSTAT' } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '002', 'NWU_STATUS' } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '003', 'NWU_DTSTSA' } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '003', 'NWU_STATSA' } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '004', 'NWU_DTSTSC' } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '004', 'NWU_STATSC' } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '005', 'NWU_DTSTSG' } )
	aAdd( aDadosNUY, { cFilTab, 'NWU', '          ', '005', 'NWU_STTUSC' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '001', 'NZ1_PEVLRA' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '002', 'NZ1_V1VLRA' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '003', 'NZ1_VLCONA' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '004', 'NZ1_V2VLRA' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '005', 'NZ1_TRVLRA' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '002', 'NZ1_CFCOR1' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '002', 'NZ1_DFCOR1' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '001', 'NZ1_CCOMON' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '001', 'NZ1_DCOMON' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '003', 'NZ1_CFCORC' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '003', 'NZ1_DFCORC' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '004', 'NZ1_CFCOR2' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '004', 'NZ1_DFCOR2' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '005', 'NZ1_CFCORT' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '005', 'NZ1_DFCORT' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '001', 'NZ1_MULATU' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '002', 'NZ1_MULAT1' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '005', 'NZ1_VLRMUT' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '006', 'NZ1_MUATUA' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '007', 'NZ1_JURATU' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '006', 'NZ1_CFCMUL' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '006', 'NZ1_DFCMUL' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '007', 'NZ1_FCJURO' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '007', 'NZ1_DFCJUR' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '010', 'NZ1_CFJUR1' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '010', 'NZ1_DFJUR1' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '010', 'NZ1_MUATU1' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '011', 'NZ1_FCJUR1' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '011', 'NZ1_DFCJU1' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '011', 'NZ1_JUATU1' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '013', 'NZ1_CFMUL2' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '013', 'NZ1_DFMUL2' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '004', 'NZ1_MULAT2' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '014', 'NZ1_FCJUR2' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '014', 'NZ1_DFCJU2' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '016', 'NZ1_CFMULT' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '016', 'NZ1_DFMULT' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '016', 'NZ1_MUATT'  } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '017', 'NZ1_FCJURT' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '017', 'NZ1_DFCJUT' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '017', 'NZ1_JUATUT' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '019', 'NZ1_CFMULC' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '019', 'NZ1_DFMULC' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '019', 'NZ1_MUATC'  } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '020', 'NZ1_FCJURC' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '020', 'NZ1_DFCJUC' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '020', 'NZ1_JUATUC' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '001', 'NZ1_CCORPE' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '001', 'NZ1_CJURPE' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '006', 'NZ1_CCORMP' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '006', 'NZ1_CJURMP' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '007', 'NZ1_CCORJP' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '007', 'NZ1_CJURJP' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '002', 'NZ1_CCORP1' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '002', 'NZ1_CJURP1' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '003', 'NZ1_CCORPC' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '003', 'NZ1_CJURPC' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '004', 'NZ1_CCORP2' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '004', 'NZ1_CJURP2' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '005', 'NZ1_CCORPT' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '005', 'NZ1_CJURPT' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '010', 'NZ1_CCORM1' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '010', 'NZ1_CJURM1' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '011', 'NZ1_CCORJ1' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '011', 'NZ1_CJURJ1' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '013', 'NZ1_CCORM2' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '013', 'NZ1_CJURM2' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '014', 'NZ1_CCORJ2' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '014', 'NZ1_CJURJ2' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '016', 'NZ1_CCORMT' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '016', 'NZ1_CJURMT' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '017', 'NZ1_CCORJT' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '017', 'NZ1_CJURJT' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '019', 'NZ1_CCORMC' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '019', 'NZ1_CJURMC' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '003', 'NZ1_MULATC' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '020', 'NZ1_CCORJC' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '020', 'NZ1_CJURJC' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '013', 'NZ1_MUATU2' } )
	aAdd( aDadosNUY, { cFilTab, 'NZ1', '          ', '014', 'NZ1_JUATU2' } )
	aAdd( aDadosNUY, { cFilTab, 'NUF', '          ', '001', 'NUF_CESCR'  } )
	aAdd( aDadosNUY, { cFilTab, 'NUF', '          ', '001', 'NUF_CFATU'  } )
	aAdd( aDadosNUY, { cFilTab, 'NUF', '          ', '001', 'NUF_DTEMIF' } )
	aAdd( aDadosNUY, { cFilTab, 'NUF', '          ', '001', 'NUF_DTVENF' } )
	aAdd( aDadosNUY, { cFilTab, 'NUF', '          ', '001', 'NUF_CMOEDA' } )
	aAdd( aDadosNUY, { cFilTab, 'NUF', '          ', '001', 'NUF_DMOEDA' } )
	aAdd( aDadosNUY, { cFilTab, 'NUF', '          ', '001', 'NUF_VLFATH' } )
	aAdd( aDadosNUY, { cFilTab, 'NUF', '          ', '001', 'NUF_VLFATD' } )
	aAdd( aDadosNUY, { cFilTab, 'NUF', '          ', '001', 'NUF_VLACRE' } )
	aAdd( aDadosNUY, { cFilTab, 'NUF', '          ', '001', 'NUF_VLDESC' } )
	aAdd( aDadosNUY, { cFilTab, 'NUF', '          ', '001', 'NUF_DREFIH' } )
	aAdd( aDadosNUY, { cFilTab, 'NUF', '          ', '001', 'NUF_DREFFH' } )
	aAdd( aDadosNUY, { cFilTab, 'NUF', '          ', '001', 'NUF_DREFID' } )
	aAdd( aDadosNUY, { cFilTab, 'NUF', '          ', '001', 'NUF_DREFFD' } )
	aAdd( aDadosNUY, { cFilTab, 'NUF', '          ', '001', 'NUF_DREFIT' } )
	aAdd( aDadosNUY, { cFilTab, 'NUF', '          ', '001', 'NUF_DREFFT' } )
	aAdd( aDadosNUY, { cFilTab, 'NUF', '          ', '001', 'NUF_PERFAT' } )

EndIf

For nReg := 1 To Len( aDadosNUY )

	//Valida se a tabela é a informada para não precisar passar pelo array inteiro.
	If cTabela == aDadosNUY[nReg][2] .And. aScan( aCriadas, { | aX | aX[1] == aDadosNUY[nReg][1] .AND. aX[2] == aDadosNUY[nReg][2] .AND. aX[3] == aDadosNUY[nReg][3] } ) > 0
		cChave := ''
		For nI := 1 To Len( aChave )
			cChave += aDadosNUY[nReg][aScan( aStruct, { | x | x == aChave[nI] } ) ]
		Next

		( cAlias )->( dbSetOrder( 1 ) )
		If !( cAlias )->( dbSeek ( cChave ) )
			RecLock( cAlias, .T. )
			For nI := 1 To Len( aStruct )
				( cAlias )->( FieldPut( FieldPos( aStruct[nI] ) , aDadosNUY[nReg][nI] ) )
			Next
			MsUnLock()
		EndIf
	EndIf


Next

RestArea( aAreaSX2 )
RestArea( aArea )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurLoadAsJ
Cria registros das tabelas de agrupamento de campos conforme parametros

@param 	cTabela     Tabela de referencia
@param 	cFunction 	Nome da Funcao referente as legendas. Se nao For especificado pega as definiçoes cadastradas com o
nome da funcao em branco para a tabela.

@author André Spirigoni Pinto
@since 31/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurLoadAsJ()
Local aArea     := GetArea()
Local aAreaSX2  := SX2->( GetArea() )
Local aAreaNT9  := NT9->( GetArea() )
Local aStruct   := {}
Local aDadosNYB := {}
Local aDadosNYC := {}
Local aApagaNYC := {}
Local aDadosNZ6 := {}
Local aDadosNVJ := {}
Local aDadosNUZ := {}
Local aChave    := {}
Local cChave    := ''
Local nReg      := 0
Local nI        := 0
Local lRet      := .T.
Local cAlias    := 'NYB'
Local aCriadas  := {}
Local cFilTab   := xFilial( cAlias )
Local lVazio    := .T.
Local cQuery    := ""
Local cAliasQry := GetNextAlias() 

cQuery := " SELECT * "
cQuery += 		" FROM " + RetSqlName("NYB") + " NYB "
cQuery += " WHERE NYB.NYB_FILIAL  = '" + xFilial("NYB") + "' " + CRLF
cQuery +=    "	AND NYB.D_E_L_E_T_ = ' ' " + CRLF

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
(cAliasQry)->( dbGoTop() )

If !(cAliasQry)->( EOF())
	lVazio := .F.
EndIf

(cAliasQry)->( dbCloseArea())

SX2->( dbSetOrder( 1 ) )
SX2->( dbSeek( cAlias ) )
aChave := StrToArray( SX2->X2_UNICO, '+' )

aAdd( aStruct, 'NYB_FILIAL' )
aAdd( aStruct, 'NYB_COD' )
aAdd( aStruct, 'NYB_DESC' )
aAdd( aStruct, 'NYB_CORIG' )

If lVazio
	ProcRegua(8)
	IncProc(STR0046)//'Criando Assuntos Juridicos'
EndIf

If Len( aDadosNYB ) == 0

	aAdd( aDadosNYB, { cFilTab, '001', STR0035, '' } )//'Contencioso'
	aAdd( aDadosNYB, { cFilTab, '002', STR0036, '' } )//'Criminal' 
	aAdd( aDadosNYB, { cFilTab, '003', STR0037, '' } )//'Administrativo' 
	aAdd( aDadosNYB, { cFilTab, '004', STR0038, '' } )//'Cade'
	aAdd( aDadosNYB, { cFilTab, '005', STR0039, '' } )//'Consultivo'
	aAdd( aDadosNYB, { cFilTab, '006', STR0040, '' } )//'Contratos'
	aAdd( aDadosNYB, { cFilTab, '007', STR0041, '' } )//'Procurações'
	aAdd( aDadosNYB, { cFilTab, '008', STR0042, '' } )//'Societário'	
	aAdd( aDadosNYB, { cFilTab, '009', STR0043, '' } )//'Ofícios'
	aAdd( aDadosNYB, { cFilTab, '010', STR0044, '' } )//'Licitações'
	aAdd( aDadosNYB, { cFilTab, '011', STR0045, '' } )//'Marcas e Patentes'
	aAdd( aDadosNYB, { cFilTab, '012', STR0095, '' } )//'Despesas'

EndIf

For nReg := 1 To Len( aDadosNYB )

	If aDadosNYB[nReg][1] == xFilial( 'NYB' )

		cChave := ''
		For nI := 1 To Len( aChave )
			cChave += aDadosNYB[nReg][aScan( aStruct, { | x | x == aChave[nI] } ) ]
		Next

		( cAlias )->( dbSetOrder( 1 ) )
		If !( cAlias )->( dbSeek ( cChave ) )
			RecLock( cAlias, .T.  )
			For nI := 1 To Len( aStruct )
				( cAlias )->( FieldPut( FieldPos( aStruct[nI] ) , aDadosNYB[nReg][nI] ) )
			Next
			MsUnLock()
		EndIf

	EndIf

Next

If lVazio
	IncProc(STR0047)//'Finalizando criação de assuntos juridicos'
	IncProc(STR0048)//'Adicionando Guias'
EndIf

// Tabelas
aStruct  := {}
aChave   := {}
cChave   := ''
cAlias   := 'NYC'
cFilTab  := xFilial( cAlias )

SX2->( dbSeek( cAlias ) )
aChave := StrToArray( SX2->X2_UNICO, '+' )

aAdd( aStruct, 'NYC_FILIAL' )
aAdd( aStruct, 'NYC_CTPASJ' )
aAdd( aStruct, 'NYC_TABELA' )
aAdd( aStruct, 'NYC_DTABEL' )

If Len( aDadosNYC ) == 0
	aAdd( aDadosNYC, { cFilTab, '001', 'NUQ', AllTrim( INFOSX2( 'NUQ', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '001', 'NT9', AllTrim( INFOSX2( 'NT9', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '001', 'NYP', AllTrim( INFOSX2( 'NYP', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '002', 'NUQ', AllTrim( INFOSX2( 'NUQ', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '002', 'NT9', AllTrim( INFOSX2( 'NT9', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '003', 'NUQ', AllTrim( INFOSX2( 'NUQ', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '003', 'NT9', AllTrim( INFOSX2( 'NT9', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '003', 'NYP', AllTrim( INFOSX2( 'NYP', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '004', 'NUQ', AllTrim( INFOSX2( 'NUQ', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '004', 'NT9', AllTrim( INFOSX2( 'NT9', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '004', 'NYP', AllTrim( INFOSX2( 'NYP', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '006', 'NXY', AllTrim( INFOSX2( 'NXY', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '006', 'NT9', AllTrim( INFOSX2( 'NT9', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '007', 'NT9', AllTrim( INFOSX2( 'NT9', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '008', 'NYJ', AllTrim( INFOSX2( 'NYJ', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '008', 'NT9', AllTrim( INFOSX2( 'NT9', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '009', 'NUQ', AllTrim( INFOSX2( 'NUQ', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '009', 'NT9', AllTrim( INFOSX2( 'NT9', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '010', 'NXY', AllTrim( INFOSX2( 'NXY', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '010', 'NT9', AllTrim( INFOSX2( 'NT9', 'X2_NOME' ) ) } )
	aAdd( aDadosNYC, { cFilTab, '011', 'NT9', AllTrim( INFOSX2( 'NT9', 'X2_NOME' ) ) } )
EndIf

aApagaNYC := {}

If Len( aApagaNYC ) == 0
	aAdd( aApagaNYC, { cFilTab, '008', 'NUQ', AllTrim( INFOSX2( 'NUQ', 'X2_NOME' ) ) } )
Endif

//Apaga itens antigos que devem ser apagados
For nReg := 1 To Len( aApagaNYC )

	cChave := ''
	For nI := 1 To Len( aChave )
		cChave += aApagaNYC[nReg][aScan( aStruct, { | x | x == aChave[nI] } ) ]
	Next

	( cAlias )->( dbSetOrder( 1 ) )
	If ( cAlias )->( dbSeek ( cChave ) )
		RecLock( cAlias, .F. )
		dbDelete()
		MsUnLock()
	EndIf

Next

For nReg := 1 To Len( aDadosNYC )

	cChave := ''
	For nI := 1 To Len( aChave )
		cChave += aDadosNYC[nReg][aScan( aStruct, { | x | x == aChave[nI] } ) ]
	Next

	( cAlias )->( dbSetOrder( 1 ) )
	If !( cAlias )->( dbSeek ( cChave ) )
		RecLock( cAlias, .T. )
		For nI := 1 To Len( aStruct )
			( cAlias )->( FieldPut( FieldPos( aStruct[nI] ) , aDadosNYC[nReg][nI] ) )
		Next
		MsUnLock()
	EndIf

Next

// Tabelas
aStruct  := {}
aChave   := {}
cChave   := ''
cAlias   := 'NZ6'
cFilTab  := xFilial( cAlias )

SX2->( dbSeek( cAlias ) )
aChave := StrToArray( SX2->X2_UNICO, '+' )

aAdd( aStruct, 'NZ6_FILIAL' )
aAdd( aStruct, 'NZ6_TIPOAS' )
aAdd( aStruct, 'NZ6_CPARAM' )
aAdd( aStruct, 'NZ6_CONTEU' )
aAdd( aStruct, 'NZ6_TIPO'	)

//Incluir parametro MV_JNUMCNJ apenas onde tem a tabela NUQ
nReg := 1 
While nReg > 0
 	nReg := AscanX(aDadosNYC, {|x| x[3] == "NUQ"}, nReg)
	
	If nReg > 0
		Aadd( aDadosNZ6, {cFilTab, aDadosNYC[nReg][2], "MV_JNUMCNJ", "2", "C"} )
		Aadd( aDadosNZ6, {cFilTab, aDadosNYC[nReg][2], "MV_JANDAUT", "2", "C"} )
		Aadd( aDadosNZ6, {cFilTab, aDadosNYC[nReg][2], "MV_JTPANAU", "1", "C"} )
		Aadd( aDadosNZ6, {cFilTab, aDadosNYC[nReg][2], "MV_JATOAUT", "" , "C"} )
		Aadd( aDadosNZ6, {cFilTab, aDadosNYC[nReg][2], "MV_JANDEXC", "1", "C"} )
		Aadd( aDadosNZ6, {cFilTab, aDadosNYC[nReg][2], "MV_JAJUENC", "" , "C"} )
		
		
		nReg++	
	EndIf
EndDo

For nI := 1 to Len(aDadosNYB)
	If Empty(AllTrim(JurgetDados('NZ6',1,xFilial('NZ6')+aDadosNYB[nI][2]+"MV_JPESPEC","NZ6_TIPOAS")))
		Aadd( aDadosNZ6, {cFilTab, aDadosNYB[nI][2], "MV_JPESPEC", "2", "C"} )
	EndIf
	If aDadosNYB[nI][2] $ "006|007|008" .And. Empty(AllTrim(JurgetDados('NZ6',1,xFilial('NZ6')+aDadosNYB[nI][2]+"MV_JAREAC","NZ6_TIPOAS"))) // Somente para contratos, procurações e societário
		Aadd( aDadosNZ6, {cFilTab, aDadosNYB[nI][2], "MV_JAREAC", "", "C"} )
	EndIf
	
	If aDadosNYB[nI][2] $ "001|002|003|004|009"
		Aadd( aDadosNZ6, {cFilTab, aDadosNYB[nI][2], "MV_JVLRCO" , SuperGetMV("MV_JVLRCO" ,, "1"), "C"} )
		Aadd( aDadosNZ6, {cFilTab, aDadosNYB[nI][2], "MV_JVLPROV", SuperGetMV("MV_JVLPROV",, "1"), "C"} )
	EndIF
	
Next

For nReg := 1 To Len( aDadosNZ6 )

	cChave := ''
	For nI := 1 To Len( aChave )
		cChave += aDadosNZ6[nReg][aScan( aStruct, { | x | x == aChave[nI] } ) ]
	Next

	( cAlias )->( dbSetOrder( 1 ) )
	If !( cAlias )->( dbSeek ( cChave ) )
		RecLock( cAlias, .T. )
		For nI := 1 To Len( aStruct )
			( cAlias )->( FieldPut( FieldPos( aStruct[nI] ) , aDadosNZ6[nReg][nI] ) )
		Next
		MsUnLock()
	EndIf
Next nReg

If lVazio

	IncProc(STR0049)//'Finalizando guias'
	IncProc(STR0050)//'Vinculando Pesquisas aos assuntos jurídicos'

	// Pesquisas
	aStruct  := {}
	aChave   := {}
	cChave   := ''
	cAlias   := 'NVJ'
	cFilTab  := xFilial( cAlias )
	
	SX2->( dbSeek( cAlias ) )
	aChave := StrToArray( SX2->X2_UNICO, '+' )
	
	aAdd( aStruct, 'NVJ_FILIAL' )
	aAdd( aStruct, 'NVJ_CASJUR' )
	aAdd( aStruct, 'NVJ_CPESQ'  )
	
	If Len( aDadosNVJ ) == 0
		//aAdd( aDadosNVJ, { cFilTab, '001', JurGetDados("NVG", 5, xFilial("NVG") + STR0035, "NVG_CPESQ" ) } )//'Contencioso'
		aAdd( aDadosNVJ, { cFilTab, '001', '001' } )//'Contencioso'
		aAdd( aDadosNVJ, { cFilTab, '001', '002' } )//'Contencioso-Fup'
		aAdd( aDadosNVJ, { cFilTab, '002', '003' } )//'Criminal'
		aAdd( aDadosNVJ, { cFilTab, '002', '004' } )//'Criminal-Fup'
		aAdd( aDadosNVJ, { cFilTab, '003', '005' } )//'Administrativo'
		aAdd( aDadosNVJ, { cFilTab, '003', '006' } )//'Administrativo-Fup'
		aAdd( aDadosNVJ, { cFilTab, '004', '007' } )//'Cade'
		aAdd( aDadosNVJ, { cFilTab, '004', '008' } )//'Cade-Fup'
		aAdd( aDadosNVJ, { cFilTab, '005', '009' } )//'Consultivo'
		aAdd( aDadosNVJ, { cFilTab, '005', '010' } )//'Consultivo-Fup'
		aAdd( aDadosNVJ, { cFilTab, '006', '011' } )//'Contratos'
		aAdd( aDadosNVJ, { cFilTab, '006', '012' } )//'Contratos-Fup'
		aAdd( aDadosNVJ, { cFilTab, '007', '013' } )//'Procurações'
		aAdd( aDadosNVJ, { cFilTab, '007', '014' } )//'Procurações-Fup'
		aAdd( aDadosNVJ, { cFilTab, '008', '015' } )//'Societário'
		aAdd( aDadosNVJ, { cFilTab, '008', '016' } )//'Societário-Fup'
		aAdd( aDadosNVJ, { cFilTab, '009', '017' } )//'Ofícios'
		aAdd( aDadosNVJ, { cFilTab, '009', '018' } )//'Ofícios-Fup'
		aAdd( aDadosNVJ, { cFilTab, '010', '019' } )//'Licitações'
		aAdd( aDadosNVJ, { cFilTab, '010', '020' } )//'Licitações-Fup'
		aAdd( aDadosNVJ, { cFilTab, '011', '021' } )//'Marcas e Patentes'
		aAdd( aDadosNVJ, { cFilTab, '011', '022' } )//'Marcas e Patentes-Fup'
		
		aAdd( aDadosNVJ, { cFilTab, '001', '023' } )//'Contencioso-Desp'
		aAdd( aDadosNVJ, { cFilTab, '002', '024' } )//'Criminal-Desp'
		aAdd( aDadosNVJ, { cFilTab, '003', '025' } )//'Administrativo-Desp'
		aAdd( aDadosNVJ, { cFilTab, '004', '026' } )//'Cade-Desp'
		aAdd( aDadosNVJ, { cFilTab, '005', '027' } )//'Consultivo-Desp'
		aAdd( aDadosNVJ, { cFilTab, '006', '028' } )//'Contratos-Desp'
		aAdd( aDadosNVJ, { cFilTab, '007', '029' } )//'Procurações-Desp'
		aAdd( aDadosNVJ, { cFilTab, '008', '030' } )//'Societário-Desp'
		aAdd( aDadosNVJ, { cFilTab, '009', '031' } )//'Ofícios-Desp'
		aAdd( aDadosNVJ, { cFilTab, '010', '032' } )//'Licitações-Desp'
		aAdd( aDadosNVJ, { cFilTab, '011', '033' } )//'Marcas e Patentes-Desp'
	EndIf
	
	For nReg := 1 To Len( aDadosNVJ )
	
		cChave := ''
		For nI := 1 To Len( aChave )
			cChave += aDadosNVJ[nReg][aScan( aStruct, { | x | x == aChave[nI] } ) ]
		Next
	
		( cAlias )->( dbSetOrder( 1 ) )
		If !( cAlias )->( dbSeek ( cChave ) )
			RecLock( cAlias, .T. )
			For nI := 1 To Len( aStruct )
				( cAlias )->( FieldPut( FieldPos( aStruct[nI] ) , aDadosNVJ[nReg][nI] ) )
			Next
			MsUnLock()
		EndIf
	
	Next
	
	J160CarIni() // Carga inicial de grid de pesquisa.
	
	IncProc(STR0051)//'Concluindo vínculo'
	
	IncProc(STR0052)//'Adicionando Campos'
	
	// Campos
	aStruct  := {}
	aChave   := {}
	cChave   := ''
	cAlias   := 'NUZ'
	cFilTab  := xFilial( cAlias )
	
	SX2->( dbSeek( cAlias ) )
	aChave := StrToArray( SX2->X2_UNICO, '+' )
	
	aAdd( aStruct, 'NUZ_FILIAL' )
	aAdd( aStruct, 'NUZ_CAMPO' )
	aAdd( aStruct, 'NUZ_DESCPO' )
	aAdd( aStruct, 'NUZ_CTAJUR' )
	
	If Len( aDadosNUZ ) == 0

		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CAREAJ', RetTitle( 'NSZ_CAREAJ' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DAREAJ', RetTitle( 'NSZ_DAREAJ' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CESCRI', STR0065                 , '001' } ) //'Cód Unidade'
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DESCRI', STR0066                 , '001' } ) //'Unidade'
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CFCORR', STR0071				  , '001' } ) //"Correção"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DFCORR', STR0071				  , '001' } ) //"Correção"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOCAU', STR0072				  , '001' } ) //"Moeda Causa"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOCAU', STR0072				  , '001' } ) //"Moeda Causa"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOENC', RetTitle( 'NSZ_CMOENC' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOENC', RetTitle( 'NSZ_DMOENC' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOENV', STR0073				  , '001' } ) //"Moeda Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOENV', STR0073				  , '001' } ) //"Moeda Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOPRO', STR0074				  , '001' } ) //"Moeda Provisão"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOPRO', STR0074				  , '001' } ) //"Moeda Provisão"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_COBJET', RetTitle( 'NSZ_COBJET' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DOBJET', RetTitle( 'NSZ_DOBJET' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SIGLA1', STR0067                 , '001' } ) //'Sigla Resp'
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DPART1', STR0068                 , '001' } ) //'Responsável'
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SIGLA2', RetTitle( 'NSZ_SIGLA2' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DPART2', RetTitle( 'NSZ_DPART2' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SIGLA3', RetTitle( 'NSZ_SIGLA3' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DPART3', RetTitle( 'NSZ_DPART3' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CPROGN', STR0075				  , '001' } ) //"Prognóstico"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DPROGN', STR0075				  , '001' } ) //"Prognóstico"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CRITO' , RetTitle( 'NSZ_CRITO' ) , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DRITO' , RetTitle( 'NSZ_DRITO' ) , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETALH', RetTitle( 'NSZ_DETALH' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETENC', RetTitle( 'NSZ_DETENC' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTCAUS', STR0076				  , '001' } ) //"Data Valor Causa"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTENCE', RetTitle( 'NSZ_DTENCE' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTENVO', STR0077				  , '001' } ) //"Data Valor Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTPROV', STR0078				  , '001' } ) //"Data Valor Provisão"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTULAT', STR0079				  , '001' } ) //"Última Atualização Valores"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_JUSTIF', STR0087				  , '001' } ) //"Justificativa Valor Envolvido"				
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_LITISC', RetTitle( 'NSZ_LITISC' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NUMCAS', RetTitle( 'NSZ_NUMCAS' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_OBSERV', RetTitle( 'NSZ_OBSERV' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SITUAC', RetTitle( 'NSZ_SITUAC' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VACAUS', STR0080				  , '001' } ) //"Valor Causa Atual"	
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VAENVO', STR0081				  , '001' } ) //"Valor Envolvido Atual"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VAPROV', STR0082				  , '001' } ) //"Valor Provisão Atual"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VCPROV', STR0083				  , '001' } ) //"Correção Provisão"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VJPROV', STR0084				  , '001' } ) //"Juros Provisão"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VLCAUS', RetTitle( 'NSZ_VLCAUS' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VLENVO', STR0085				  , '001' } ) //"Valor Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VLPROV', STR0086				  , '001' } ) //"Valor Provisão"
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CAJURI', RetTitle( 'NT9_CAJURI' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CEMPCL', RetTitle( 'NT9_CEMPCL' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_LOJACL', RetTitle( 'NT9_LOJACL' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CFORNE', RetTitle( 'NT9_CFORNE' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_LFORNE', RetTitle( 'NT9_LFORNE' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CGC'   , RetTitle( 'NT9_CGC' )   , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_COD'   , RetTitle( 'NT9_COD' )   , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CTPENV', RetTitle( 'NT9_CTPENV' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DTPENV', RetTitle( 'NT9_DTPENV' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_NOME'  , RetTitle( 'NT9_NOME' )  , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_OBSERV', RetTitle( 'NT9_OBSERV' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_PRINCI', RetTitle( 'NT9_PRINCI' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TFORNE', RetTitle( 'NT9_TFORNE' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TIPOCL', RetTitle( 'NT9_TIPOCL' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TIPOEN', RetTitle( 'NT9_TIPOEN' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TIPOP' , RetTitle( 'NT9_TIPOP' ) , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DTADM' , RetTitle( 'NT9_DTADM' ) , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DTDEMI', RetTitle( 'NT9_DTDEMI' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CCRGDP', RetTitle( 'NT9_CCRGDP' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DCRGDP', RetTitle( 'NT9_DCRGDP' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CCGECL', RetTitle( 'NT9_CCGECL' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DCGECL', RetTitle( 'NT9_DCGECL' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_ENDECL', RetTitle( 'NT9_ENDECL' ), '001' } )
		
		DbSelectArea("NT9")
		If ColumnPos('NT9_MATRIC') > 0
			aAdd( aDadosNUZ, { cFilTab, 'NT9_MATRIC', RetTitle( 'NT9_MATRIC' ), '001' } )
		EndIf
		If ColumnPos('NT9_CDPENV') > 0
			aAdd( aDadosNUZ, { cFilTab, 'NT9_CDPENV', RetTitle( 'NT9_CDPENV' ), '001' } )
			aAdd( aDadosNUZ, { cFilTab, 'NT9_DDPENV', RetTitle( 'NT9_DDPENV' ), '001' } )
		EndIf
		
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CADVOG', RetTitle( 'NUQ_CADVOG' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DADVOG', RetTitle( 'NUQ_DADVOG' ), '001' } )		
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_ESTADO', RetTitle( 'NUQ_ESTADO' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CCOMAR', RetTitle( 'NUQ_CCOMAR' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DCOMAR', RetTitle( 'NUQ_DCOMAR' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CCORRE', RetTitle( 'NUQ_CCORRE' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_LCORRE', RetTitle( 'NUQ_LCORRE' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DCORRE', RetTitle( 'NUQ_DCORRE' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CDECIS', RetTitle( 'NUQ_CDECIS' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DDECIS', RetTitle( 'NUQ_DDECIS' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DTDECI', RetTitle( 'NUQ_DTDECI' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CLOC2N', RetTitle( 'NUQ_CLOC2N' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DLOC2N', RetTitle( 'NUQ_DLOC2N' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CLOC3N', RetTitle( 'NUQ_CLOC3N' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DLOC3N', RetTitle( 'NUQ_DLOC3N' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CNATUR', RetTitle( 'NUQ_CNATUR' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DNATUR', RetTitle( 'NUQ_DNATUR' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CTIPAC', RetTitle( 'NUQ_CTIPAC' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DTIPAC', RetTitle( 'NUQ_DTIPAC' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DTDIST', RetTitle( 'NUQ_DTDIST' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DTEXEC', RetTitle( 'NUQ_DTEXEC' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_EXECUC', RetTitle( 'NUQ_EXECUC' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_INSATU', RetTitle( 'NUQ_INSATU' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_INSTAN', RetTitle( 'NUQ_INSTAN' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_NUMPRO', RetTitle( 'NUQ_NUMPRO' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_OBSERV', RetTitle( 'NUQ_OBSERV' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_NUMANT', RetTitle( 'NUQ_NUMANT' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_DATA',   RetTitle( 'NYP_DATA'   ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_CMOEDA', RetTitle( 'NYP_CMOEDA' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_VALOR',  RetTitle( 'NYP_VALOR'  ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_DATALI', RetTitle( 'NYP_DATALI' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_TIPO',   RetTitle( 'NYP_TIPO'   ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_CSTATU', RetTitle( 'NYP_CSTATU' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_DATAIN', RetTitle( 'NYP_DATAIN' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_USUIN',  RetTitle( 'NYP_USUIN'  ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_DATALT', RetTitle( 'NYP_DATALT' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_USUAL',  RetTitle( 'NYP_USUAL'  ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CODENT', RetTitle( 'NT9_CODENT' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_ENTIDA', RetTitle( 'NT9_ENTIDA' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_ENTIDA', RetTitle( 'NT9_ENTIDA' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DENTID', RetTitle( 'NT9_DENTID' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CATO'  , RetTitle( 'NT4_CATO' )  , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DATO'  , RetTitle( 'NT4_DATO' )  , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CFASE' , RetTitle( 'NT4_CFASE' ) , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DFASE' , RetTitle( 'NT4_DFASE' ) , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CPERIT', RetTitle( 'NT4_CPERIT' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DPERIT', RetTitle( 'NT4_DPERIT' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DTINCL', RetTitle( 'NT4_DTINCL' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_USUINC', RetTitle( 'NT4_USUINC' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DTALTE', RetTitle( 'NT4_DTALTE' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_USUALT', RetTitle( 'NT4_USUALT' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_HORA'  , RetTitle( 'NTA_HORA' )  , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DRESUL', RetTitle( 'NTA_DRESUL' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_CPREPO', RetTitle( 'NTA_CPREPO' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DPREPO', RetTitle( 'NTA_DPREPO' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_CATO'  , RetTitle( 'NTA_CATO' )  , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DATO'  , RetTitle( 'NTA_DATO' )  , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_CFASE' , RetTitle( 'NTA_CFASE' ) , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DFASE' , RetTitle( 'NTA_DFASE' ) , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DTORIG', RetTitle( 'NTA_DTORIG' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DTALT' , RetTitle( 'NTA_DTALT' ) , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_USUALT', RetTitle( 'NTA_USUALT' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_USUCON', RetTitle( 'NTA_USUCON' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DTCON' , RetTitle( 'NTA_DTCON' ) , '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_CADVCR', RetTitle( 'NTA_CADVCR' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DADVCR', RetTitle( 'NTA_DADVCR' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DTLIMT', RetTitle( 'NTA_DTLIMT' ), '001' } )

		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CCLIEN', RetTitle( 'NSZ_CCLIEN' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_LCLIEN', RetTitle( 'NSZ_LCLIEN' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NUMCAS', RetTitle( 'NSZ_NUMCAS' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CESCRI', RetTitle( 'NSZ_CESCRI' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DESCRI', RetTitle( 'NSZ_DESCRI' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CFCORR', STR0071				  , '002' } ) //"Correção"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DFCORR', STR0071				  , '002' } ) //"Correção"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOCAU', STR0072				  , '002' } ) //"Moeda Causa"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOCAU', STR0072				  , '002' } ) //"Moeda Causa"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOENC', RetTitle( 'NSZ_CMOENC' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOENC', RetTitle( 'NSZ_DMOENC' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOENV', STR0073				  , '002' } ) //"Moeda Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOENV', STR0073				  , '002' } ) //"Moeda Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_COBJET', RetTitle( 'NSZ_COBJET' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DOBJET', RetTitle( 'NSZ_DOBJET' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CPROGN', STR0075				  , '002' } ) //"Prognóstico"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DPROGN', STR0075				  , '002' } ) //"Prognóstico"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETALH', RetTitle( 'NSZ_DETALH' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETENC', RetTitle( 'NSZ_DETENC' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTCAUS', STR0076				  , '002' } ) //"Data Valor Causa"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTENCE', RetTitle( 'NSZ_DTENCE' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTENVO', STR0077				  , '002' } ) //"Data Valor Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTINCL', RetTitle( 'NSZ_DTINCL' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTULAT', STR0079				  , '002' } ) //"Última Atualização Valores"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_FLAG01', RetTitle( 'NSZ_FLAG01' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_FLAG02', RetTitle( 'NSZ_FLAG02' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_JUSTIF', STR0087				  , '002' } ) //"Justificativa Valor Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_LITISC', RetTitle( 'NSZ_LITISC' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NUMERO', RetTitle( 'NSZ_NUMERO' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_PERMUL', RetTitle( 'NSZ_PERMUL' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SAPE'  , STR0088				  , '002' } ) //"Saldo Pedido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_TIPOAS', RetTitle( 'NSZ_TIPOAS' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTIPAS', RetTitle( 'NSZ_DTIPAS' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_USUENC', RetTitle( 'NSZ_USUENC' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VACAUS', STR0080				  , '002' } ) //"Valor Causa Atual"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VAENVO', STR0081				  , '002' } ) //"Valor Envolvido Atual"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VLCAUS', RetTitle( 'NSZ_VLCAUS' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VLENVO', STR0085				  , '002' } ) //"Valor Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VLINES', RetTitle( 'NSZ_VLINES' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CEMPCL', RetTitle( 'NT9_CEMPCL' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_LOJACL', RetTitle( 'NT9_LOJACL' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_ESTADO', RetTitle( 'NUQ_ESTADO' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CCOMAR', RetTitle( 'NUQ_CCOMAR' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DCOMAR', RetTitle( 'NUQ_DCOMAR' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CLOC2N', RetTitle( 'NUQ_CLOC2N' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DLOC2N', RetTitle( 'NUQ_DLOC2N' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CLOC3N', RetTitle( 'NUQ_CLOC3N' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DLOC3N', RetTitle( 'NUQ_DLOC3N' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_NUMANT', RetTitle( 'NUQ_NUMANT' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CODENT', RetTitle( 'NT9_CODENT' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_ENTIDA', RetTitle( 'NT9_ENTIDA' ), '002' } )		
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DENTID', RetTitle( 'NT9_DENTID' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CATO'  , RetTitle( 'NT4_CATO' )  , '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DATO'  , RetTitle( 'NT4_DATO' )  , '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CFASE' , RetTitle( 'NT4_CFASE' ) , '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DFASE' , RetTitle( 'NT4_DFASE' ) , '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CPERIT', RetTitle( 'NT4_CPERIT' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DPERIT', RetTitle( 'NT4_DPERIT' ), '002' } )				

		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CCLIEN', RetTitle( 'NSZ_CCLIEN' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_LCLIEN', RetTitle( 'NSZ_LCLIEN' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NUMCAS', RetTitle( 'NSZ_NUMCAS' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CESCRI', RetTitle( 'NSZ_CESCRI' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DESCRI', RetTitle( 'NSZ_DESCRI' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CFCORR', STR0071				  , '003' } ) //"Correção"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DFCORR', STR0071				  , '003' } ) //"Correção"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOCAU', STR0072				  , '003' } ) //"Moeda Causa"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOCAU', STR0072				  , '003' } ) //"Moeda Causa"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOENC', RetTitle( 'NSZ_CMOENC' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOENC', RetTitle( 'NSZ_DMOENC' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOENV', STR0073				  , '003' } ) //"Moeda Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOENV', STR0073				  , '003' } ) //"Moeda Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_COBJET', RetTitle( 'NSZ_COBJET' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DOBJET', RetTitle( 'NSZ_DOBJET' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CPROGN', STR0075				  , '003' } ) //"Prognóstico"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DPROGN', STR0075				  , '003' } ) //"Prognóstico"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETALH', RetTitle( 'NSZ_DETALH' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETENC', RetTitle( 'NSZ_DETENC' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTCAUS', STR0076				  , '003' } ) //"Data Valor Causa"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTENCE', RetTitle( 'NSZ_DTENCE' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTENVO', STR0077				  , '003' } ) //"Data Valor Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTINCL', RetTitle( 'NSZ_DTINCL' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTULAT', STR0079				  , '003' } ) //"Última Atualização Valores"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_FLAG01', RetTitle( 'NSZ_FLAG01' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_FLAG02', RetTitle( 'NSZ_FLAG02' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_JUSTIF', STR0087				  , '003' } ) //"Justificativa Valor Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_LITISC', RetTitle( 'NSZ_LITISC' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_PERMUL', RetTitle( 'NSZ_PERMUL' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SAPE'  , STR0088				  , '003' } ) //"Saldo Pedido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_TIPOAS', RetTitle( 'NSZ_TIPOAS' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTIPAS', RetTitle( 'NSZ_DTIPAS' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_USUENC', RetTitle( 'NSZ_USUENC' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VACAUS', STR0080				  , '003' } ) //"Valor Causa Atual"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VAENVO', STR0081				  , '003' } ) //"Valor Envolvido Atual"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VLCAUS', RetTitle( 'NSZ_VLCAUS' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VLENVO', STR0085				  , '003' } ) //"Valor Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VLINES', RetTitle( 'NSZ_VLINES' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_COD'   , RetTitle( 'NSZ_COD' )   , '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTENTR', RetTitle( 'NSZ_DTENTR' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_FILIAL', RetTitle( 'NSZ_FILIAL' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_INSEST', RetTitle( 'NSZ_INSEST' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_INSMUN', RetTitle( 'NSZ_INSMUN' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_USUINC', RetTitle( 'NSZ_USUINC' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_DATA'  , RetTitle( 'NYP_DATA'   ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_CMOEDA', RetTitle( 'NYP_CMOEDA' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_VALOR' , RetTitle( 'NYP_VALOR'  ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_DATALI', RetTitle( 'NYP_DATALI' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_TIPO'  , RetTitle( 'NYP_TIPO'   ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_CSTATU', RetTitle( 'NYP_CSTATU' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_DATAIN', RetTitle( 'NYP_DATAIN' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_USUIN' , RetTitle( 'NYP_USUIN'  ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_DATALT', RetTitle( 'NYP_DATALT' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_USUAL' , RetTitle( 'NYP_USUAL'  ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CODENT', RetTitle( 'NT9_CODENT' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_ENTIDA', RetTitle( 'NT9_ENTIDA' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CEMPCL', RetTitle( 'NT9_CEMPCL' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_LOJACL', RetTitle( 'NT9_LOJACL' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_ESTADO', RetTitle( 'NUQ_ESTADO' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CCOMAR', RetTitle( 'NUQ_CCOMAR' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DCOMAR', RetTitle( 'NUQ_DCOMAR' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CLOC2N', RetTitle( 'NUQ_CLOC2N' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DLOC2N', RetTitle( 'NUQ_DLOC2N' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CLOC3N', RetTitle( 'NUQ_CLOC3N' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DLOC3N', RetTitle( 'NUQ_DLOC3N' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_NUMANT', RetTitle( 'NUQ_NUMANT' ), '003' } )				
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DENTID', RetTitle( 'NT9_DENTID' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CATO'  , RetTitle( 'NT4_CATO' )  , '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DATO'  , RetTitle( 'NT4_DATO' )  , '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CFASE' , RetTitle( 'NT4_CFASE' ) , '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DFASE' , RetTitle( 'NT4_DFASE' ) , '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CPERIT', RetTitle( 'NT4_CPERIT' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DPERIT', RetTitle( 'NT4_DPERIT' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CAJURI', RetTitle( 'NT9_CAJURI' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TIPOCL', RetTitle( 'NT9_TIPOCL' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_PRINCI', RetTitle( 'NT9_PRINCI' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TIPOEN', RetTitle( 'NT9_TIPOEN' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CTPENV', RetTitle( 'NT9_CTPENV' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TIPOP' , RetTitle( 'NT9_TIPOP' ) , '003' } )					

		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CCLIEN', RetTitle( 'NSZ_CCLIEN' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_LCLIEN', RetTitle( 'NSZ_LCLIEN' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NUMCAS', RetTitle( 'NSZ_NUMCAS' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CESCRI', RetTitle( 'NSZ_CESCRI' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DESCRI', RetTitle( 'NSZ_DESCRI' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CFCORR', STR0071				  , '004' } ) //"Correção"	
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DFCORR', STR0071				  , '004' } ) //"Correção"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOCAU', STR0072				  , '004' } ) //"Moeda Causa"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOCAU', STR0072				  , '004' } ) //"Moeda Causa"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOENC', RetTitle( 'NSZ_CMOENC' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOENC', RetTitle( 'NSZ_DMOENC' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOENV', STR0073				  , '004' } ) //"Moeda Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOENV', STR0073				  , '004' } ) //"Moeda Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CPROGN', STR0075				  , '004' } ) //"Prognóstico"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DPROGN', STR0075				  , '004' } ) //"Prognóstico"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETALH', RetTitle( 'NSZ_DETALH' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETENC', RetTitle( 'NSZ_DETENC' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTCAUS', STR0076				  , '004' } ) //"Data Valor Causa"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTENCE', RetTitle( 'NSZ_DTENCE' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTENVO', STR0077				  , '004' } ) //"Data Valor Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTINCL', RetTitle( 'NSZ_DTINCL' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTULAT', STR0079				  , '004' } ) //"Última Atualização Valores"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_FLAG01', RetTitle( 'NSZ_FLAG01' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_FLAG02', RetTitle( 'NSZ_FLAG02' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_JUSTIF', STR0087				  , '004' } ) //"Justificativa Valor Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_PERMUL', RetTitle( 'NSZ_PERMUL' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SAPE'  , STR0088				  , '004' } ) //"Saldo Pedido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_TIPOAS', RetTitle( 'NSZ_TIPOAS' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTIPAS', RetTitle( 'NSZ_DTIPAS' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_USUENC', RetTitle( 'NSZ_USUENC' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VACAUS', STR0080				  , '004' } ) //"Valor Causa Atual"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VAENVO', STR0081				  , '004' } ) //"Valor Envolvido Atual"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VLCAUS', RetTitle( 'NSZ_VLCAUS' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VLENVO', STR0085				  , '004' } ) //"Valor Envolvido"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VLINES', RetTitle( 'NSZ_VLINES' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_COD'   , RetTitle( 'NSZ_COD' )   , '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_USUINC', RetTitle( 'NSZ_USUINC' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_DATA'  , RetTitle( 'NYP_DATA'   ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_CMOEDA', RetTitle( 'NYP_CMOEDA' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_VALOR' , RetTitle( 'NYP_VALOR'  ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_DATALI', RetTitle( 'NYP_DATALI' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_TIPO'  , RetTitle( 'NYP_TIPO'   ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_CSTATU', RetTitle( 'NYP_CSTATU' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_DATAIN', RetTitle( 'NYP_DATAIN' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_USUIN' , RetTitle( 'NYP_USUIN'  ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_DATALT', RetTitle( 'NYP_DATALT' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYP_USUAL' , RetTitle( 'NYP_USUAL'  ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CEMPCL', RetTitle( 'NT9_CEMPCL' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_LOJACL', RetTitle( 'NT9_LOJACL' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_ESTADO', RetTitle( 'NUQ_ESTADO' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CCOMAR', RetTitle( 'NUQ_CCOMAR' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DCOMAR', RetTitle( 'NUQ_DCOMAR' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CLOC2N', RetTitle( 'NUQ_CLOC2N' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DLOC2N', RetTitle( 'NUQ_DLOC2N' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CLOC3N', RetTitle( 'NUQ_CLOC3N' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DLOC3N', RetTitle( 'NUQ_DLOC3N' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_NUMANT', RetTitle( 'NUQ_NUMANT' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CODENT', RetTitle( 'NT9_CODENT' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_ENTIDA', RetTitle( 'NT9_ENTIDA' ), '004' } )		
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DENTID', RetTitle( 'NT9_DENTID' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CATO'  , RetTitle( 'NT4_CATO' )  , '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DATO'  , RetTitle( 'NT4_DATO' )  , '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CFASE' , RetTitle( 'NT4_CFASE' ) , '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DFASE' , RetTitle( 'NT4_DFASE' ) , '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CPERIT', RetTitle( 'NT4_CPERIT' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DPERIT', RetTitle( 'NT4_DPERIT' ), '004' } )				

		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CAREAJ', RetTitle( 'NSZ_CAREAJ' ), '005' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DAREAJ', RetTitle( 'NSZ_DAREAJ' ), '005' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CESCRI', RetTitle( 'NSZ_CESCRI' ), '005' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DESCRI', RetTitle( 'NSZ_DESCRI' ), '005' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOENC', RetTitle( 'NSZ_CMOENC' ), '005' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOENC', RetTitle( 'NSZ_DMOENC' ), '005' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SIGLA1', RetTitle( 'NSZ_SIGLA1' ), '005' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DPART1', RetTitle( 'NSZ_DPART1' ), '005' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SIGLA2', RetTitle( 'NSZ_SIGLA2' ), '005' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DPART2', RetTitle( 'NSZ_DPART2' ), '005' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETALH', RetTitle( 'NSZ_DETALH' ), '005' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETENC', RetTitle( 'NSZ_DETENC' ), '005' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTENCE', RetTitle( 'NSZ_DTENCE' ), '005' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTENTR', RetTitle( 'NSZ_DTENTR' ), '005' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NUMCAS', RetTitle( 'NSZ_NUMCAS' ), '005' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SOLICI', RetTitle( 'NSZ_SOLICI' ), '005' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CEMPCL', RetTitle( 'NT9_CEMPCL' ), '005' } )
		
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CESCRI', STR0065                 , '006' } ) //'Cód Unidade'
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DESCRI', STR0066                 , '006' } ) //'Unidade'
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SIGLA1', STR0067                 , '006' } ) //'Sigla Resp'
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DPART1', STR0068                 , '006' } ) //'Responsável'
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CFCORR', STR0071				  , '006' } ) //"Correção"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DFCORR', STR0071				  , '006' } ) //"Correção"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOENC', RetTitle( 'NSZ_CMOENC' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOENC', RetTitle( 'NSZ_DMOENC' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_COD'   , RetTitle( 'NSZ_COD' )   , '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETALH', RetTitle( 'NSZ_DETALH' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETENC', RetTitle( 'NSZ_DETENC' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTADIT', RetTitle( 'NSZ_DTADIT' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTENCE', RetTitle( 'NSZ_DTENCE' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTINVI', RetTitle( 'NSZ_DTINVI' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTTMVI', RetTitle( 'NSZ_DTTMVI' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CDPSOL', RetTitle( 'NSZ_CDPSOL' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DDPSOL', RetTitle( 'NSZ_DDPSOL' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_FPGTO' , RetTitle( 'NSZ_OBSERV' ), '006' } ) // Campo de forma de pagamento teve seu título alterado através dos aceleradores para OBSERVAÇÕES
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NUMCAS', RetTitle( 'NSZ_NUMCAS' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_OBSERV', RetTitle( 'NSZ_OBSERV' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_OBSMUL', RetTitle( 'NSZ_OBSMUL' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_RENOVA', RetTitle( 'NSZ_RENOVA' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_RESCIS', RetTitle( 'NSZ_RESCIS' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SOLICI', RetTitle( 'NSZ_SOLICI' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CODCON', RetTitle( 'NSZ_CODCON' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DESCON', RetTitle( 'NSZ_DESCON' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_IDENTI', RetTitle( 'NSZ_IDENTI' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_ESTADO', RetTitle( 'NSZ_ESTADO' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMUNIC', RetTitle( 'NSZ_CMUNIC' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMUNIC', RetTitle( 'NSZ_DMUNIC' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_MULTA' , RetTitle( 'NSZ_MULTA' ) , '006' } )
		DbSelectArea("NSZ")
		If ColumnPos('NSZ_DTCONT') > 0 .And. ColumnPos('NSZ_CMOCON') > 0 .And. ColumnPos('NSZ_VACONT') > 0
			aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTCONT', STR0089			  , '006' } ) //"Data Valor Contrato"
			aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOCON', STR0090			  , '006' } ) //"Moeda Contrato"
			aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOCON', STR0090			  , '006' } ) //"Moeda Contrato"
			aAdd( aDadosNUZ, { cFilTab, 'NSZ_VACONT', STR0091			  , '006' } ) //"Valor Contrato Atual"
			aAdd( aDadosNUZ, { cFilTab, 'NSZ_VLCONT', STR0092			  , '006' } ) //"Valor Contrato"
			aAdd( aDadosNUZ, { cFilTab, 'NSZ_MULCON', STR0093			  , '006' } ) //"% Multa Contrato"
			aAdd( aDadosNUZ, { cFilTab, 'NSZ_CCPCON', STR0094			  , '006' } ) //"Condição Pagamento Contrato"
			aAdd( aDadosNUZ, { cFilTab, 'NSZ_DCPCON', STR0094			  , '006' } ) //"Condição Pagamento Contrato"
		EndIf
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NUMCON', RetTitle( 'NSZ_NUMCON' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CEMPCL', RetTitle( 'NT9_CEMPCL' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_LOJACL', RetTitle( 'NT9_LOJACL' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CFORNE', RetTitle( 'NT9_CFORNE' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_LFORNE', RetTitle( 'NT9_LFORNE' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TFORNE', RetTitle( 'NT9_TFORNE' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CGC'   , RetTitle( 'NT9_CGC' )   , '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CTPENV', RetTitle( 'NT9_CTPENV' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DTPENV', RetTitle( 'NT9_DTPENV' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_ENDECL', RetTitle( 'NT9_ENDECL' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_NOME'  , RetTitle( 'NT9_NOME' )  , '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TIPOCL', RetTitle( 'NT9_TIPOCL' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TIPOP' , RetTitle( 'NT9_TIPOP' ) , '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CODENT', RetTitle( 'NT9_CODENT' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_ENTIDA', RetTitle( 'NT9_ENTIDA' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DENTID', RetTitle( 'NT9_DENTID' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DDD'   , RetTitle( 'NT9_DDD' )   , '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TELEFO', RetTitle( 'NT9_TELEFO' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_EMAIL' , RetTitle( 'NT9_EMAIL' ) , '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_OBSERV', RetTitle( 'NT9_OBSERV' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CATO'  , STR0069                 , '006' } ) //'Cód Tp Andam'
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DATO'  , STR0070                 , '006' } ) //'Tp Andamento'
		aAdd( aDadosNUZ, { cFilTab, 'NTA_HORA'  , RetTitle( 'NTA_HORA' )  , '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DRESUL', RetTitle( 'NTA_DRESUL' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DTORIG', RetTitle( 'NTA_DTORIG' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DTALT' , RetTitle( 'NTA_DTALT' ) , '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_USUALT', RetTitle( 'NTA_USUALT' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_USUCON', RetTitle( 'NTA_USUCON' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DTCON' , RetTitle( 'NTA_DTCON' ) , '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NXY_OBJETO', RetTitle( 'NXY_OBJETO' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NXY_CTIPO' , RetTitle( 'NXY_CTIPO' ) , '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NXY_DTIPO' , RetTitle( 'NXY_DTIPO' ) , '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NXY_NUMCON', RetTitle( 'NXY_NUMCON' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NXY_ADITIV', RetTitle( 'NXY_ADITIV' ), '006' } )
		aAdd( aDadosNUZ, { cFilTab, 'NXY_DTASSI', RetTitle( 'NXY_DTASSI' ), '006' } )

		DbSelectArea("NXY")
		If ColumnPos('NXY_DTINVI') > 0 .And. ColumnPos('NXY_DTTMVI') > 0
			aAdd( aDadosNUZ, { cFilTab, 'NXY_DTINVI', RetTitle( 'NXY_DTINVI' ), '006' } )
			aAdd( aDadosNUZ, { cFilTab, 'NXY_DTTMVI', RetTitle( 'NXY_DTTMVI' ), '006' } )
		EndIf
		If ColumnPos('NXY_CFCORR') > 0 .And. ColumnPos('NXY_DTVLAD') > 0 .And. ColumnPos('NXY_CMOADI') > 0 .And. ;
		   ColumnPos('NXY_VLADIT') > 0 .And. ColumnPos('NXY_VAADIT') > 0 .And. ColumnPos('NXY_DTULAT') > 0
			aAdd( aDadosNUZ, { cFilTab, 'NXY_CFCORR', RetTitle( 'NXY_CFCORR' ), '006' } )
			aAdd( aDadosNUZ, { cFilTab, 'NXY_DFCORR', RetTitle( 'NXY_DFCORR' ), '006' } )
			aAdd( aDadosNUZ, { cFilTab, 'NXY_DTVLAD', RetTitle( 'NXY_DTVLAD' ), '006' } )
			aAdd( aDadosNUZ, { cFilTab, 'NXY_CMOADI', RetTitle( 'NXY_CMOADI' ), '006' } )
			aAdd( aDadosNUZ, { cFilTab, 'NXY_DMOADI', RetTitle( 'NXY_DMOADI' ), '006' } )
			aAdd( aDadosNUZ, { cFilTab, 'NXY_VLADIT', RetTitle( 'NXY_VLADIT' ), '006' } )
			aAdd( aDadosNUZ, { cFilTab, 'NXY_VAADIT', RetTitle( 'NXY_VAADIT' ), '006' } )
			aAdd( aDadosNUZ, { cFilTab, 'NXY_DTULAT', RetTitle( 'NXY_DTULAT' ), '006' } )
		EndIf
		
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CESCRI', STR0065                 , '007' } ) //'Cód Unidade'
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DESCRI', STR0066                 , '007' } ) //'Unidade'
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SIGLA1', STR0067                 , '007' } ) //'Sigla Resp'
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DPART1', STR0068                 , '007' } ) //'Responsável'
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTINVI', RetTitle( 'NSZ_DTINVI' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTTMVI', RetTitle( 'NSZ_DTTMVI' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_TPPROC', RetTitle( 'NSZ_TPPROC' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CSBPRO', RetTitle( 'NSZ_CSBPRO' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DSBPRO', RetTitle( 'NSZ_DSBPRO' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_PODER' , RetTitle( 'NSZ_PODER' ) , '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTASSI', RetTitle( 'NSZ_DTASSI' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOENC', RetTitle( 'NSZ_CMOENC' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOENC', RetTitle( 'NSZ_DMOENC' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SIGLA1', RetTitle( 'NSZ_SIGLA1' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DPART1', RetTitle( 'NSZ_DPART1' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SIGLA2', RetTitle( 'NSZ_SIGLA2' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DPART2', RetTitle( 'NSZ_DPART2' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETALH', RetTitle( 'NSZ_DETALH' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETENC', RetTitle( 'NSZ_DETENC' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTENCE', RetTitle( 'NSZ_DTENCE' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTLANC', RetTitle( 'NSZ_DTENTR' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NUMCAS', RetTitle( 'NSZ_NUMCAS' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SOLICI', RetTitle( 'NSZ_SOLICI' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CEMPCL', RetTitle( 'NT9_CEMPCL' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_LOJACL', RetTitle( 'NT9_LOJACL' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CFORNE', RetTitle( 'NT9_CFORNE' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_LFORNE', RetTitle( 'NT9_LFORNE' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TFORNE', RetTitle( 'NT9_TFORNE' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CGC'   , RetTitle( 'NT9_CGC' )   , '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_EMAIL' , RetTitle( 'NT9_EMAIL' ) , '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_NOME'  , RetTitle( 'NT9_NOME' )  , '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DDD'   , RetTitle( 'NT9_DDD' )   , '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TELEFO', RetTitle( 'NT9_TELEFO' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TIPOP' , RetTitle( 'NT9_TIPOP' ) , '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CODENT', RetTitle( 'NT9_CODENT' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_ENTIDA', RetTitle( 'NT9_ENTIDA' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DENTID', RetTitle( 'NT9_DENTID' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_HORA'  , RetTitle( 'NTA_HORA' )  , '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DRESUL', RetTitle( 'NTA_DRESUL' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DTORIG', RetTitle( 'NTA_DTORIG' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DTALT' , RetTitle( 'NTA_DTALT' ) , '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_USUALT', RetTitle( 'NTA_USUALT' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_USUCON', RetTitle( 'NTA_USUCON' ), '007' } )
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DTCON' , RetTitle( 'NTA_DTCON' ) , '007' } )

		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CESCRI', STR0065                 , '008' } ) //'Cód Unidade'
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DESCRI', STR0066                 , '008' } ) //'Unidade'
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SIGLA1', STR0067                 , '008' } ) //'Sigla Resp'
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DPART1', STR0068                 , '008' } ) //'Responsável'
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DPART1', RetTitle( 'NSZ_DPART1' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_ALTPOS', RetTitle( 'NSZ_ALTPOS' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_ALVARA', RetTitle( 'NSZ_ALVARA' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_BAIRRO', RetTitle( 'NSZ_BAIRRO' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CEP'   , RetTitle( 'NSZ_CEP' )   , '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOCAP', RetTitle( 'NSZ_CMOCAP' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOCAP', RetTitle( 'NSZ_DMOCAP' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOENC', RetTitle( 'NSZ_CMOENC' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOENC', RetTitle( 'NSZ_DMOENC' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMUNIC', RetTitle( 'NSZ_CMUNIC' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMUNIC', RetTitle( 'NSZ_DMUNIC' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CNAE'  , RetTitle( 'NSZ_CNAE' )  , '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_COMPLE', RetTitle( 'NSZ_COMPLE' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CTPSOC', RetTitle( 'NSZ_CTPSOC' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTPSOC', RetTitle( 'NSZ_DTPSOC' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DENOM' , RetTitle( 'NSZ_DENOM' ) , '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DESALT', RetTitle( 'NSZ_DESALT' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETENC', RetTitle( 'NSZ_DETENC' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTCAPI', RetTitle( 'NSZ_DTCAPI' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTCONS', RetTitle( 'NSZ_DTCONS' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTENCE', RetTitle( 'NSZ_DTENCE' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTENTR', RetTitle( 'NSZ_DTENTR' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_ESTADO', RetTitle( 'NSZ_ESTADO' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_INSEST', RetTitle( 'NSZ_INSEST' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_INSMUN', RetTitle( 'NSZ_INSMUN' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CCLIEN', RetTitle( 'NSZ_CCLIEN' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_LCLIEN', RetTitle( 'NSZ_LCLIEN' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_LOGNUM', RetTitle( 'NSZ_LOGNUM' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_LOGRAD', RetTitle( 'NSZ_LOGRAD' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NIRE'  , RetTitle( 'NSZ_NIRE' )  , '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NOMEFT', RetTitle( 'NSZ_NOMEFT' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NUMCAS', RetTitle( 'NSZ_NUMCAS' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_OBJSOC', RetTitle( 'NSZ_OBJSOC' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_ULTCON', RetTitle( 'NSZ_ULTCON' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VLACAO', RetTitle( 'NSZ_VLACAO' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_VLCAPI', RetTitle( 'NSZ_VLCAPI' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CEMPCL', RetTitle( 'NT9_CEMPCL' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_LOJACL', RetTitle( 'NT9_LOJACL' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_NOME'  , RetTitle( 'NT9_NOME' )  , '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CGC'   , RetTitle( 'NT9_CGC' )   , '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CNACIO', RetTitle( 'NT9_CNACIO' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DNACIO', RetTitle( 'NT9_DNACIO' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CSITUA', RetTitle( 'NT9_CSITUA' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DSITUA', RetTitle( 'NT9_DSITUA' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CTPENV', RetTitle( 'NT9_CTPENV' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DTPENV', RetTitle( 'NT9_DTPENV' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DDD'   , RetTitle( 'NT9_DDD' )   , '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DTENTR', RetTitle( 'NT9_DTENTR' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DTSAID', RetTitle( 'NT9_DTSAID' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_EMAIL' , RetTitle( 'NT9_EMAIL' ) , '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_OBSERV', RetTitle( 'NT9_OBSERV' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_PERCAC', RetTitle( 'NT9_PERCAC' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_PRECO' , RetTitle( 'NT9_PRECO' ) , '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_PRINCI', RetTitle( 'NT9_PRINCI' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_RG'    , RetTitle( 'NT9_RG' )    , '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TELEFO', RetTitle( 'NT9_TELEFO' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TIPOCL', RetTitle( 'NT9_TIPOCL' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_ALVARA', RetTitle( 'NYJ_ALVARA' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_BAIRRO', RetTitle( 'NYJ_BAIRRO' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_CCLIEN', RetTitle( 'NYJ_CCLIEN' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_LCLIEN', RetTitle( 'NYJ_LCLIEN' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_DCLIEN', RetTitle( 'NYJ_DCLIEN' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_CEP'   , RetTitle( 'NYJ_CEP' )   , '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_CMUNIC', RetTitle( 'NYJ_CMUNIC' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_DMUNIC', RetTitle( 'NYJ_DMUNIC' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_CNAE'  , RetTitle( 'NYJ_CNAE' )  , '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_COD'   , RetTitle( 'NYJ_COD' )   , '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_COMPLE', RetTitle( 'NYJ_COMPLE' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_CTPSOC', RetTitle( 'NYJ_CTPSOC' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_DTPSOC', RetTitle( 'NYJ_DTPSOC' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_DENOM' , RetTitle( 'NYJ_DENOM' ) , '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_DTCONS', RetTitle( 'NYJ_DTCONS' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_ESTADO', RetTitle( 'NYJ_ESTADO' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_INSEST', RetTitle( 'NYJ_INSEST' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_INSMUN', RetTitle( 'NYJ_INSMUN' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_LOGNUM', RetTitle( 'NYJ_LOGNUM' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_LOGRAD', RetTitle( 'NYJ_LOGRAD' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_NIRE'  , RetTitle( 'NYJ_NIRE' )  , '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NYJ_NOMEFT', RetTitle( 'NYJ_NOMEFT' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CODENT', RetTitle( 'NT9_CODENT' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_ENTIDA', RetTitle( 'NT9_ENTIDA' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DENTID', RetTitle( 'NT9_DENTID' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CATO'  , RetTitle( 'NT4_CATO' )  , '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DATO'  , RetTitle( 'NT4_DATO' )  , '008' } )
		
		DbSelectArea("NT4")
		If ColumnPos('NT4_CONVOC') > 0 .And. ColumnPos('NT4_NUMARQ') > 0 .And. ;
		   ColumnPos('NT4_DTARQ') > 0 .And. ColumnPos('NT4_ATOPUB') > 0 .And. ColumnPos('NT4_LIVSOC') > 0
			aAdd( aDadosNUZ, { cFilTab, 'NT4_CONVOC', RetTitle( 'NT4_CONVOC' ), '008' } )
			aAdd( aDadosNUZ, { cFilTab, 'NT4_NUMARQ', RetTitle( 'NT4_NUMARQ' ), '008' } )
			aAdd( aDadosNUZ, { cFilTab, 'NT4_DTARQ' , RetTitle( 'NT4_DTARQ' ) , '008' } )
			aAdd( aDadosNUZ, { cFilTab, 'NT4_ATOPUB', RetTitle( 'NT4_ATOPUB' ), '008' } )
			aAdd( aDadosNUZ, { cFilTab, 'NT4_LIVSOC', RetTitle( 'NT4_LIVSOC' ), '008' } )
		EndIf
		
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CCLIEN', RetTitle( 'NSZ_CCLIEN' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_LCLIEN', RetTitle( 'NSZ_LCLIEN' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CESCRI', RetTitle( 'NSZ_CESCRI' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DESCRI', RetTitle( 'NSZ_DESCRI' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOENC', RetTitle( 'NSZ_CMOENC' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOENC', RetTitle( 'NSZ_DMOENC' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETENC', RetTitle( 'NSZ_DETENC' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTULAT', STR0079				  , '009' } ) //"Última Atualização Valores"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NUMCAS', RetTitle( 'NSZ_NUMCAS' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SITUAC', RetTitle( 'NSZ_SITUAC' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CEMPCL', RetTitle( 'NT9_CEMPCL' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_LOJACL', RetTitle( 'NT9_LOJACL' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CFORNE', RetTitle( 'NT9_CFORNE' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_LFORNE', RetTitle( 'NT9_LFORNE' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CGC'   , RetTitle( 'NT9_CGC' )   , '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_NOME'  , RetTitle( 'NT9_NOME' )  , '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_OBSERV', RetTitle( 'NT9_OBSERV' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TFORNE', RetTitle( 'NT9_TFORNE' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CAJURI', RetTitle( 'NUQ_CAJURI' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_ESTADO', RetTitle( 'NUQ_ESTADO' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CCOMAR', RetTitle( 'NUQ_CCOMAR' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DCOMAR', RetTitle( 'NUQ_DCOMAR' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CLOC2N', RetTitle( 'NUQ_CLOC2N' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DLOC2N', RetTitle( 'NUQ_DLOC2N' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_CLOC3N', RetTitle( 'NUQ_CLOC3N' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_DLOC3N', RetTitle( 'NUQ_DLOC3N' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_COD'   , RetTitle( 'NUQ_COD' )   , '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_INSATU', RetTitle( 'NUQ_INSATU' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_INSTAN', RetTitle( 'NUQ_INSTAN' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_NUMPRO', RetTitle( 'NUQ_NUMPRO' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NUQ_NUMANT', RetTitle( 'NUQ_NUMANT' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CODENT', RetTitle( 'NT9_CODENT' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_ENTIDA', RetTitle( 'NT9_ENTIDA' ), '009' } )		
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DENTID', RetTitle( 'NT9_DENTID' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CATO'  , RetTitle( 'NT4_CATO' )  , '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DATO'  , RetTitle( 'NT4_DATO' )  , '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CFASE' , RetTitle( 'NT4_CFASE' ) , '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DFASE' , RetTitle( 'NT4_DFASE' ) , '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CPERIT', RetTitle( 'NT4_CPERIT' ), '009' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_DPERIT', RetTitle( 'NT4_DPERIT' ), '009' } )				

		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CCRIJU', RetTitle( 'NSZ_CCRIJU' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DCRIJU', RetTitle( 'NSZ_DCRIJU' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMODLI', RetTitle( 'NSZ_CMODLI' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMODLI', RetTitle( 'NSZ_DMODLI' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOENC', RetTitle( 'NSZ_CMOENC' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOENC', RetTitle( 'NSZ_DMOENC' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETENC', RetTitle( 'NSZ_DETENC' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTENCE', RetTitle( 'NSZ_DETENC' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOLIC', RetTitle( 'NSZ_CMOLIC' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOLIC', RetTitle( 'NSZ_DMOLIC' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CODRES', RetTitle( 'NSZ_CODRES' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NOMRES', RetTitle( 'NSZ_NOMRES' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETALH', RetTitle( 'NSZ_DETALH' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTCONC', RetTitle( 'NSZ_DTCONC' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTLICI', RetTitle( 'NSZ_DTLICI' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NUMLIC', RetTitle( 'NSZ_NUMLIC' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_OBSERV', RetTitle( 'NSZ_OBSERV' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SIGRES', RetTitle( 'NSZ_SIGRES' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CEMPCL', RetTitle( 'NT9_CEMPCL' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_LOJACL', RetTitle( 'NT9_LOJACL' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CGC'   , RetTitle( 'NT9_CGC' )   , '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CTPENV', RetTitle( 'NT9_CTPENV' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DTPENV', RetTitle( 'NT9_DTPENV' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_NOME'  , RetTitle( 'NT9_NOME' )  , '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_TIPOP' , RetTitle( 'NT9_TIPOP' ) , '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CODENT', RetTitle( 'NT9_CODENT' ), '010' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_ENTIDA', RetTitle( 'NT9_ENTIDA' ), '010' } )		
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DENTID', RetTitle( 'NT9_DENTID' ), '010' } )				
	
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_BITMAP', RetTitle( 'NSZ_BITMAP' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CCLASS', RetTitle( 'NSZ_CCLASS' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DCLASS', RetTitle( 'NSZ_DCLASS' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CCLIEN', RetTitle( 'NSZ_CCLIEN' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_LCLIEN', RetTitle( 'NSZ_LCLIEN' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CMOENC', RetTitle( 'NSZ_CMOENC' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DMOENC', RetTitle( 'NSZ_DMOENC' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CNATMA', RetTitle( 'NSZ_CNATMA' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DNATMA', RetTitle( 'NSZ_DNATMA' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CREGIO', RetTitle( 'NSZ_CREGIO' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DREGIO', RetTitle( 'NSZ_DREGIO' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CSITMA', RetTitle( 'NSZ_CSITMA' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DSITMA', RetTitle( 'NSZ_DSITMA' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_CTIPMA', RetTitle( 'NSZ_CTIPMA' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTIPMA', RetTitle( 'NSZ_DTIPMA' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DETENC', RetTitle( 'NSZ_DETENC' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTEMIS', RetTitle( 'NSZ_DTEMIS' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTENCE', RetTitle( 'NSZ_DTENCE' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTPROR', RetTitle( 'NSZ_DTPROR' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTSITU', RetTitle( 'NSZ_DTSITU' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTSOLI', RetTitle( 'NSZ_DTSOLI' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_DTULAT', STR0079				  , '011' } ) //"Última Atualização Valores"
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_ESPECI', RetTitle( 'NSZ_ESPECI' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_JUSTPR', RetTitle( 'NSZ_JUSTPR' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NOMEMA', RetTitle( 'NSZ_NOMEMA' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NUMCAS', RetTitle( 'NSZ_NUMCAS' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_NUMPED', RetTitle( 'NSZ_NUMPED' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_OBSERV', RetTitle( 'NSZ_OBSERV' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SITREL', RetTitle( 'NSZ_SITREL' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_SOLICI', RetTitle( 'NSZ_SOLICI' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NSZ_USUINC', RetTitle( 'NSZ_USUINC' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CEMPCL', RetTitle( 'NT9_CEMPCL' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_LOJACL', RetTitle( 'NT9_LOJACL' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_NOME'  , RetTitle( 'NT9_NOME' )  , '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_CODENT', RetTitle( 'NT9_CODENT' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_ENTIDA', RetTitle( 'NT9_ENTIDA' ), '011' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT9_DENTID', RetTitle( 'NT9_DENTID' ), '011' } )
		
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CINSTA', RetTitle( 'NT4_CINSTA' ), '001' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CINSTA', RetTitle( 'NT4_CINSTA' ), '002' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CINSTA', RetTitle( 'NT4_CINSTA' ), '003' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CINSTA', RetTitle( 'NT4_CINSTA' ), '004' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CINSTA', RetTitle( 'NT4_CINSTA' ), '009' } )
		
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CADITI', RetTitle( 'NT4_CADITI' ), '006' } )
		
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CCONCE', RetTitle( 'NT4_CCONCE' ), '008' } )
		aAdd( aDadosNUZ, { cFilTab, 'NT4_CUNIDA', RetTitle( 'NT4_CUNIDA' ), '008' } )

		aAdd( aDadosNUZ, { cFilTab, 'NTA_DESC'  , JA160X3Des( 'NTA_DESC' ), '001' } ) // "Descrição"
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DESC'  , JA160X3Des( 'NTA_DESC' ), '002' } ) // "Descrição"
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DESC'  , JA160X3Des( 'NTA_DESC' ), '003' } ) // "Descrição"
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DESC'  , JA160X3Des( 'NTA_DESC' ), '004' } ) // "Descrição"
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DESC'  , JA160X3Des( 'NTA_DESC' ), '005' } ) // "Descrição"
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DESC'  , JA160X3Des( 'NTA_DESC' ), '006' } ) // "Descrição"
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DESC'  , JA160X3Des( 'NTA_DESC' ), '007' } ) // "Descrição"
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DESC'  , JA160X3Des( 'NTA_DESC' ), '008' } ) // "Descrição"
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DESC'  , JA160X3Des( 'NTA_DESC' ), '009' } ) // "Descrição"
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DESC'  , JA160X3Des( 'NTA_DESC' ), '010' } ) // "Descrição"
		aAdd( aDadosNUZ, { cFilTab, 'NTA_DESC'  , JA160X3Des( 'NTA_DESC' ), '011' } ) // "Descrição"
	
		If Len(TamSX3('NUQ_TLOC3N')) > 0
			aAdd( aDadosNUZ, { cFilTab, 'NUQ_TLOC3N', RetTitle( 'NUQ_TLOC3N' ), '001' } )
			aAdd( aDadosNUZ, { cFilTab, 'NUQ_TLOC3N', RetTitle( 'NUQ_TLOC3N' ), '002' } )
			aAdd( aDadosNUZ, { cFilTab, 'NUQ_TLOC3N', RetTitle( 'NUQ_TLOC3N' ), '003' } )
			aAdd( aDadosNUZ, { cFilTab, 'NUQ_TLOC3N', RetTitle( 'NUQ_TLOC3N' ), '004' } )
			aAdd( aDadosNUZ, { cFilTab, 'NUQ_TLOC3N', RetTitle( 'NUQ_TLOC3N' ), '009' } )
		EndIf
	
	EndIf
	
	For nReg := 1 To Len( aDadosNUZ )
	
		cChave := ''
		For nI := 1 To Len( aChave )
			cChave += aDadosNUZ[nReg][aScan( aStruct, { | x | x == aChave[nI] } ) ]
		Next
	
		( cAlias )->( dbSetOrder( 1 ) )
		If !( cAlias )->( dbSeek ( cChave ) )
			RecLock( cAlias, .T. )
			For nI := 1 To Len( aStruct )
				( cAlias )->( FieldPut( FieldPos( aStruct[nI] ) , aDadosNUZ[nReg][nI] ) )
			Next
			MsUnLock()
		EndIf
	
	Next

//  Carga Inicial Prognóstico	
	JA006CFG()

//  Carga Inicial Tipo de Envolvidos	
	JA009CFG()

//  Carga Inicial Tipo de Follow-Up	
	JA021CFG()

//  Carga Inicial Tipo de Garantia	
	JA024CFG()

//  Carga Inicial Tipo de Despesa
	JA087CFG()

//  Carga Inicial Tipo de Ação 
	JA022Ws()
	
//  Carga Inicial Comarcas CNJ
	JA005CFG()

	IncProc(STR0053)//'Finalizando'

EndIf

RestArea( aAreaNT9 )
RestArea( aAreaSX2 )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurCpoPesq
Cria os campos e pesquisas do padrão

@author Jorge Luis Branco Martins Junior
@since 03/04/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurCpoPesq()
Local aArea     := GetArea()
Local aAreaSX2  := SX2->( GetArea() )
Local aAreaNTA  := NTA->( GetArea() )
Local aAreaNTE  := NTE->( GetArea() )
Local aAreaNSZ  := NSZ->( GetArea() )
Local aStruct   := {}
Local aDadosNVH := {}
Local aDadosNVG := {}
Local aChave    := {}
Local aCriadas  := {}
Local nReg      := 0
Local nI        := 0
Local lRet      := .T.
Local lVazio    := .T.
Local lNTECajuri:= .F.
Local cChave    := ''
Local cCPesq    := ''
Local cAlias    := 'NVH'
Local cFilTab   := xFilial( cAlias )
Local cTabNSY   := RetSqlName('NSY')
Local cTabNSZ   := RetSqlName('NSZ')
Local cTabNT3   := RetSqlName('NT3')
Local cTabNT4   := RetSqlName('NT4')
Local cTabNT9   := RetSqlName('NT9')
Local cTabNTA   := RetSqlName('NTA')
Local cTabNTE   := RetSqlName('NTE')
Local cTabNUQ   := RetSqlName('NUQ')
Local cTabNYJ   := RetSqlName('NYJ')
Local cFilNVH   := xFilial("NVH")
Local nTam      := 0
Local cQuery    := ""
Local cAliasQry 

	ProcRegua(4)
	IncProc(STR0054)//'Gerando campos de pesquisa'

	//Config Campos Pesquisa
	SX2->( dbSetOrder( 1 ) )
	SX2->( dbSeek( cAlias ) )
	aChave := StrToArray( SX2->X2_UNICO, '+' )
	
	aAdd( aStruct, 'NVH_FILIAL' )
	aAdd( aStruct, 'NVH_COD'    )
	aAdd( aStruct, 'NVH_DESC'   )
	aAdd( aStruct, 'NVH_TABELA' )
	aAdd( aStruct, 'NVH_CAMPO'  )
	aAdd( aStruct, 'NVH_WHERE'  )
	aAdd( aStruct, 'NVH_PROPRI' )
	aAdd( aStruct, 'NVH_F3DIF'  )
	aAdd( aStruct, 'NVH_F3CONS' )
	aAdd( aStruct, 'NVH_RETF3'  )
	aAdd( aStruct, 'NVH_F3MULT' )
	aAdd( aStruct, 'NVH_TPPESQ' )

	IncProc(STR0054)//'Gerando campos de pesquisa'
	
	If Len( aDadosNVH ) == 0
		//                 FILIAL   COD    DESC                      TABELA   CAMPO         WHERE                    PROPRI   F3DIF   F3CONS   RETF3   F3MULT   TPPESQ
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_COD" )   , cTabNSZ, "NSZ_COD"   , J163Where("NSZ_COD")   , .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CCLIEN" ), cTabNSZ, "NSZ_CCLIEN", J163Where("NSZ_CCLIEN"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_LCLIEN" ), cTabNSZ, "NSZ_LCLIEN", J163Where("NSZ_LCLIEN"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_NUMCAS" ), cTabNSZ, "NSZ_NUMCAS", J163Where("NSZ_NUMCAS"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CESCRI" ), cTabNSZ, "NSZ_CESCRI", J163Where("NSZ_CESCRI"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CAREAJ" ), cTabNSZ, "NSZ_CAREAJ", J163Where("NSZ_CAREAJ"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_COBJET" ), cTabNSZ, "NSZ_COBJET", J163Where("NSZ_COBJET"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CPROGN" ), cTabNSZ, "NSZ_CPROGN", J163Where("NSZ_CPROGN"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CRITO" ) , cTabNSZ, "NSZ_CRITO" , J163Where("NSZ_CRITO") , .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_DETALH" ), cTabNSZ, "NSZ_DETALH", J163Where("NSZ_DETALH"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_DTENCE" ), cTabNSZ, "NSZ_DTENCE", J163Where("NSZ_DTENCE"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_DTENTR" ), cTabNSZ, "NSZ_DTENTR", J163Where("NSZ_DTENTR"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_DTINCL" ), cTabNSZ, "NSZ_DTINCL", J163Where("NSZ_DTINCL"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NUQ_DTDIST" ), cTabNUQ, "NUQ_DTDIST", J163Where("NUQ_DTDIST"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_USUINC" ), cTabNSZ, "NSZ_USUINC", J163Where("NSZ_USUINC"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_LITISC" ), cTabNSZ, "NSZ_LITISC", J163Where("NSZ_LITISC"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_SIGLA1" ), cTabNSZ, "NSZ_SIGLA1", J163Where("NSZ_SIGLA1"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_SIGLA2" ), cTabNSZ, "NSZ_SIGLA2", J163Where("NSZ_SIGLA2"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_SITUAC" ), cTabNSZ, "NSZ_SITUAC", J163Where("NSZ_SITUAC"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_VLCAUS" ), cTabNSZ, "NSZ_VLCAUS", J163Where("NSZ_VLCAUS"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NT9_CEMPCL" ), cTabNT9, "NT9_CEMPCL", J163Where("NT9_CEMPCL"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NT9_NOME" )  , cTabNT9, "NT9_NOME"  , J163Where("NT9_NOME")  , .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NUQ_CCOMAR" ), cTabNUQ, "NUQ_CCOMAR", J163Where("NUQ_CCOMAR"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NUQ_CDECIS" ), cTabNUQ, "NUQ_CDECIS", J163Where("NUQ_CDECIS"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NUQ_CLOC2N" ), cTabNUQ, "NUQ_CLOC2N", J163Where("NUQ_CLOC2N"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NUQ_CLOC3N" ), cTabNUQ, "NUQ_CLOC3N", J163Where("NUQ_CLOC3N"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NUQ_CNATUR" ), cTabNUQ, "NUQ_CNATUR", J163Where("NUQ_CNATUR"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NUQ_CTIPAC" ), cTabNUQ, "NUQ_CTIPAC", J163Where("NUQ_CTIPAC"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NUQ_INSATU" ), cTabNUQ, "NUQ_INSATU", J163Where("NUQ_INSATU"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NUQ_INSTAN" ), cTabNUQ, "NUQ_INSTAN", J163Where("NUQ_INSTAN"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NUQ_CCORRE" ), cTabNUQ, "NUQ_CCORRE", J163Where("NUQ_CCORRE"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NUQ_LCORRE" ), cTabNUQ, "NUQ_LCORRE", J163Where("NUQ_LCORRE"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NUQ_NUMPRO" ), cTabNUQ, "NUQ_NUMPRO", J163Where("NUQ_NUMPRO"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSY_CPEVLR" ), cTabNSY, "NSY_CPEVLR", J163Where("NSY_CPEVLR"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CGRCLI" ), cTabNSZ, "NSZ_CGRCLI", J163Where("NSZ_CGRCLI"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_NUMERO" ), cTabNSZ, "NSZ_NUMERO", J163Where("NSZ_NUMERO"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NT4_CJZREL" ), cTabNT4, "NT4_CJZREL", J163Where("NT4_CJZREL"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NT4_CJZREV" ), cTabNT4, "NT4_CJZREV", J163Where("NT4_CJZREV"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NT4_CJZVOG" ), cTabNT4, "NT4_CJZVOG", J163Where("NT4_CJZVOG"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NT4_CPERIT" ), cTabNT4, "NT4_CPERIT", J163Where("NT4_CPERIT"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_INSEST" ), cTabNSZ, "NSZ_INSEST", J163Where("NSZ_INSEST"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_INSMUN" ), cTabNSZ, "NSZ_INSMUN", J163Where("NSZ_INSMUN"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_SOLICI" ), cTabNSZ, "NSZ_SOLICI", J163Where("NSZ_SOLICI"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CDPSOL" ), cTabNSZ, "NSZ_CDPSOL", J163Where("NSZ_CDPSOL"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_DTEMIS" ), cTabNSZ, "NSZ_DTEMIS", J163Where("NSZ_DTEMIS"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CTPSOC" ), cTabNSZ, "NSZ_CTPSOC", J163Where("NSZ_CTPSOC"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CAREAN" ), cTabNSZ, "NSZ_CAREAN", J163Where("NSZ_CAREAN"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CODCON" ), cTabNSZ, "NSZ_CODCON", J163Where("NSZ_CODCON"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CDPSOL" ), cTabNSZ, "NSZ_CDPSOL", J163Where("NSZ_CDPSOL"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_DTADIT" ), cTabNSZ, "NSZ_DTADIT", J163Where("NSZ_DTADIT"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_DTASSI" ), cTabNSZ, "NSZ_DTASSI", J163Where("NSZ_DTASSI"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_DTINVI" ), cTabNSZ, "NSZ_DTINVI", J163Where("NSZ_DTINVI"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_DTTMVI" ), cTabNSZ, "NSZ_DTTMVI", J163Where("NSZ_DTTMVI"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_IDENTI" ), cTabNSZ, "NSZ_IDENTI", J163Where("NSZ_IDENTI"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_NUMREG" ), cTabNSZ, "NSZ_NUMREG", J163Where("NSZ_NUMREG"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_REGULA" ), cTabNSZ, "NSZ_REGULA", J163Where("NSZ_REGULA"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_RENOVA" ), cTabNSZ, "NSZ_RENOVA", J163Where("NSZ_RENOVA"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NT9_CTPENV" ), cTabNT9, "NT9_CTPENV", J163Where("NT9_CTPENV"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_SUBEST" ), cTabNSZ, "NSZ_SUBEST", J163Where("NSZ_SUBEST"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_TPPROC" ), cTabNSZ, "NSZ_TPPROC", J163Where("NSZ_TPPROC"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CSBPRO" ), cTabNSZ, "NSZ_CSBPRO", J163Where("NSZ_CSBPRO"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_ALTPOS" ), cTabNSZ, "NSZ_ALTPOS", J163Where("NSZ_ALTPOS"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_ALVARA" ), cTabNSZ, "NSZ_ALVARA", J163Where("NSZ_ALVARA"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NT9_CGC" )   , cTabNT9, "NT9_CGC"   , J163Where("NT9_CGC")   , .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NT9_DTENTR" ), cTabNT9, "NT9_DTENTR", J163Where("NT9_DTENTR"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NT9_DTSAID" ), cTabNT9, "NT9_DTSAID", J163Where("NT9_DTSAID"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NYJ_CNAE" )  , cTabNYJ, "NYJ_CNAE"  , J163Where("NYJ_CNAE")  , .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NYJ_DTENCE" ), cTabNYJ, "NYJ_DTENCE", J163Where("NYJ_DTENCE"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NYJ_INSEST" ), cTabNYJ, "NYJ_INSEST", J163Where("NYJ_INSEST"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NYJ_INSMUN" ), cTabNYJ, "NYJ_INSMUN", J163Where("NYJ_INSMUN"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NYJ_NIRE" )  , cTabNYJ, "NYJ_NIRE"  , J163Where("NYJ_NIRE")  , .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NYJ_VLCAPI" ), cTabNYJ, "NYJ_VLCAPI", J163Where("NYJ_VLCAPI"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NT9_TIPOP" ) , cTabNT9, "NT9_TIPOP" , J163Where("NT9_TIPOP") , .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_NUMLIC" ), cTabNSZ, "NSZ_NUMLIC", J163Where("NSZ_NUMLIC"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CCRIJU" ), cTabNSZ, "NSZ_CCRIJU", J163Where("NSZ_CCRIJU"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CMODLI" ), cTabNSZ, "NSZ_CMODLI", J163Where("NSZ_CMODLI"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_DTLICI" ), cTabNSZ, "NSZ_DTLICI", J163Where("NSZ_DTLICI"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_DTCERT" ), cTabNSZ, "NSZ_DTCERT", J163Where("NSZ_DTCERT"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CTIPMA" ), cTabNSZ, "NSZ_CTIPMA", J163Where("NSZ_CTIPMA"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_NOMEMA" ), cTabNSZ, "NSZ_NOMEMA", J163Where("NSZ_NOMEMA"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CSITMA" ), cTabNSZ, "NSZ_CSITMA", J163Where("NSZ_CSITMA"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CNATMA" ), cTabNSZ, "NSZ_CNATMA", J163Where("NSZ_CNATMA"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CREGIO" ), cTabNSZ, "NSZ_CREGIO", J163Where("NSZ_CREGIO"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CCLASS" ), cTabNSZ, "NSZ_CCLASS", J163Where("NSZ_CCLASS"), .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		
		DbSelectArea("NSZ")
		If ColumnPos('NSZ_CODWF') > 0
			aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CODWF" ),  cTabNSZ, "NSZ_CODWF",  J163Where("NSZ_CODWF"),  .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		EndIf
		
		DbSelectArea("NTE")
		lNTECajuri := ColumnPos("NTE_CAJURI") > 0
		//Campo ira existir no release 12.1.9
		If lNTECajuri
			aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NTE_SIGLA" ) , cTabNTE, "NTE_SIGLA" , J163Where("NTE_SIGLA") , .F.    , .F.  ,  ''     , ''   , .F.     , '1'} )
		EndIf

		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NTA_CTIPO" ) , cTabNTA, "NTA_CTIPO" , J163Where("NTA_CTIPO") , .F.    , .F.  ,  ''     , ''   , .F.     , '2'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_NUMERO" ), cTabNSZ, "NSZ_NUMERO", J163Where("NSZ_NUMERO"), .F.    , .F.  ,  ''     , ''   , .F.     , '2'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CCLIEN" ), cTabNSZ, "NSZ_CCLIEN", J163Where("NSZ_CCLIEN"), .F.    , .F.  ,  ''     , ''   , .F.     , '2'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_LCLIEN" ), cTabNSZ, "NSZ_LCLIEN", J163Where("NSZ_LCLIEN"), .F.    , .F.  ,  ''     , ''   , .F.     , '2'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_NUMCAS" ), cTabNSZ, "NSZ_NUMCAS", J163Where("NSZ_NUMCAS"), .F.    , .F.  ,  ''     , ''   , .F.     , '2'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_TIPOAS" ), cTabNSZ, "NSZ_TIPOAS", J163Where("NSZ_TIPOAS"), .F.    , .F.  ,  ''     , ''   , .F.     , '2'} )
		aAdd( aDadosNVH, { cFilTab,      , STR0058                 , cTabNTA, "NTA_DTFLWP", J163Where("NTA_DTFLWP", 1), .F.    , .F.  ,  ''     , ''   , .F.     , '2'} )
		aAdd( aDadosNVH, { cFilTab,      , STR0059                 , cTabNTA, "NTA_DTFLWP", J163Where("NTA_DTFLWP", 2), .F.    , .F.  ,  ''     , ''   , .F.     , '2'} )
		
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NUQ_CCORRE" ), cTabNUQ, "NUQ_CCORRE", J163Where("NUQ_CCORRE"), .F.    , .F.  ,  ''     , ''   , .F.     , '2'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NUQ_LCORRE" ), cTabNUQ, "NUQ_LCORRE", J163Where("NUQ_LCORRE"), .F.    , .F.  ,  ''     , ''   , .F.     , '2'} )
		
		DbSelectArea("NTA")
		If ColumnPos('NTA_CODWF') > 0
			aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NTA_CODWF" ),  cTabNTA, "NTA_CODWF",  J163Where("NTA_CODWF"),     .F.    , .F.  ,  ''     , ''   , .F.     , '2'} )
		EndIf
		
		//Campo ira existir no release 12.1.9
		If lNTECajuri
			aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NTE_SIGLA" ) , cTabNTE, "NTE_SIGLA" , J163Where("NTE_SIGLA")		, .F.    , .F.  ,  ''     , ''   , .F.     , '2'} )
		EndIf
		//aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NTA_DTFLWP" ), cTabNTA, "NTA_DTFLWP", J163Where("NTA_DTFLWP", 1), .F.    , .F.  ,  ''     , ''   , .F.     , '2'} )
		//aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NTA_DTFLWP" ), cTabNTA, "NTA_DTFLWP", J163Where("NTA_DTFLWP", 2), .F.    , .F.  ,  ''     , ''   , .F.     , '2'} )

		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NT3_CTPDES" ), cTabNT3, "NT3_CTPDES", J163Where("NT3_CTPDES"), .F.    , .F.  ,  ''     , ''   , .F.     , '5'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NT3_DATA" )  , cTabNT3, "NT3_DATA"  , J163Where("NT3_DATA")  , .F.    , .F.  ,  ''     , ''   , .F.     , '5'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_CCLIEN" ), cTabNSZ, "NSZ_CCLIEN", J163Where("NSZ_CCLIEN"), .F.    , .F.  ,  ''     , ''   , .F.     , '5'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_LCLIEN" ), cTabNSZ, "NSZ_LCLIEN", J163Where("NSZ_LCLIEN"), .F.    , .F.  ,  ''     , ''   , .F.     , '5'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NSZ_NUMCAS" ), cTabNSZ, "NSZ_NUMCAS", J163Where("NSZ_NUMCAS"), .F.    , .F.  ,  ''     , ''   , .F.     , '5'} )
		aAdd( aDadosNVH, { cFilTab,      , RetTitle( "NUQ_NUMPRO" ), cTabNUQ, "NUQ_NUMPRO", J163Where("NUQ_NUMPRO"), .F.    , .F.  ,  ''     , ''   , .F.     , '5'} )

	EndIf
	
	IncProc(STR0054)//'Gerando campos de pesquisa'
	
	For nReg := 1 To Len( aDadosNVH )
	
		If aDadosNVH[nReg][1] == xFilial( 'NVH' )
	
			aDadosNVH[nReg][2] := GetSXENUM( 'NVH', 'NVH_COD' )

			cChave := ''
			For nI := 1 To Len( aChave )
				cChave += aDadosNVH[nReg][aScan( aStruct, { | x | x == aChave[nI] } ) ]
			Next
	
			( cAlias )->( dbSetOrder( 1 ) )
			If !( cAlias )->( dbSeek ( cChave ) )
				RecLock( cAlias, .T.  )
				For nI := 1 To Len( aStruct )
					( cAlias )->( FieldPut( FieldPos( aStruct[nI] ) , aDadosNVH[nReg][nI] ) )
				Next
				MsUnLock()
				If __lSX8
					ConfirmSX8()
				Else
					RollBackSX8()						 
				EndIf
			Else
				RollBackSX8()
			EndIf

		EndIf
	
	Next
	
	IncProc(STR0054)//'Gerando campos de pesquisa'
	
	ProcRegua(14)
	IncProc(STR0055)//'Gerando pesquisas'
	
	// Layout Campos Pesquisa
	aStruct  := {}
	aChave   := {}
	cChave   := ''
	cAlias   := 'NVG'
	cFilTab  := xFilial( cAlias )
	
	SX2->( dbSeek( cAlias ) )
	aChave := StrToArray( SX2->X2_UNICO, '+' )
	
	aAdd( aStruct, 'NVG_FILIAL' )
	aAdd( aStruct, 'NVG_COD'    )
	aAdd( aStruct, 'NVG_CPESQ'  )
	aAdd( aStruct, 'NVG_DESC'   )
	aAdd( aStruct, 'NVG_CCAMPO' )
	aAdd( aStruct, 'NVG_SUGEST' )
	aAdd( aStruct, 'NVG_VISIVE' )
	aAdd( aStruct, 'NVG_ENABLE' )
	aAdd( aStruct, 'NVG_TPPESQ' )
	
	IncProc(STR0055)//'Gerando pesquisas'
	
	If Len( aDadosNVG ) == 0
	
		nTam   := Len(SX3->X3_CAMPO)

		cCPesq := JA163NewCPq()
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_COD"   , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CESCRI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CAREAJ", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_COBJET", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CPROGN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CRITO" , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DETALH", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTENCE", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTENTR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTINCL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_DTDIST", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_USUINC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LITISC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SIGLA1", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SIGLA2", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SITUAC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_VLCAUS", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_CEMPCL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_NOME"  , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CCOMAR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CDECIS", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CLOC2N", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CLOC3N", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CNATUR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CTIPAC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_INSATU", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_INSTAN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CCORRE", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_LCORRE", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_NUMPRO", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035, JurGetDados("NVH", 3, cFilNVH + Padr("NSY_CPEVLR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contencioso'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')

		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NTA_CTIPO" , nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMERO", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_TIPOAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0058                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0059                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contencioso'

		If lNTECajuri .And. !Empty(AllTrim(JurGetDados("NVH", 3, cFilNVH + Padr("NTE_SIGLA" , nTam) + "2", "NVH_COD" )))
			aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NTE_SIGLA" , nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contencioso'
		EndIf
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CCORRE", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contencioso'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_LCORRE", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contencioso'

		IncProc(STR0055)//'Gerando pesquisas'
		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CESCRI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CGRCLI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_COBJET", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DETALH", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTENCE", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTENTR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_DTDIST", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LITISC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMERO", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SITUAC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NT4_CJZREL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NT4_CJZREV", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NT4_CJZVOG", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NT4_CPERIT", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_NOME"  , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CCOMAR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CCORRE", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_LCORRE", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CDECIS", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CLOC2N", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CLOC3N", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CNATUR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CTIPAC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_INSATU", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_INSTAN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_NUMPRO", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Criminal'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')

		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NTA_CTIPO" , nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMERO", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_TIPOAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0058                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Criminal'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0059                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Criminal'

		IncProc(STR0055)//'Gerando pesquisas'
		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSY_CPEVLR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CESCRI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CGRCLI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_COBJET", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DETALH", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTENCE", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTENTR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTINCL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_DTDIST", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_INSEST", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_INSMUN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LITISC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SIGLA1", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SIGLA2", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SITUAC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SOLICI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_CEMPCL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_NOME"  , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CCOMAR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CCORRE", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_LCORRE", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CDECIS", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CLOC2N", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CLOC3N", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CTIPAC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_INSATU", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_INSTAN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_NUMPRO", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Administrativo'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')

		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NTA_CTIPO" , nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMERO", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_TIPOAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0058                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Administrativo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0059                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Administrativo'

		IncProc(STR0055)//'Gerando pesquisas'
		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CESCRI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CGRCLI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DETALH", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTENCE", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTENTR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SITUAC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_NOME"  , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CCOMAR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CDECIS", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CLOC2N", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CLOC3N", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_INSATU", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_INSTAN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_NUMPRO", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Cade'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NTA_CTIPO" , nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMERO", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_TIPOAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0058                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Cade'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0059                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Cade'

		IncProc(STR0055)//'Gerando pesquisas'
		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_COD"   , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CAREAJ", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CESCRI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CDPSOL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTEMIS", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTENTR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTINCL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SIGLA1", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SIGLA2", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SITUAC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CTPSOC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CAREAN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SOLICI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Consultivo'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')

		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NTA_CTIPO" , nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMERO", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_TIPOAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0058                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Consultivo'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0059                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Consultivo'

		IncProc(STR0055)//'Gerando pesquisas'
		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_COD"   , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CODCON", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CDPSOL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CESCRI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DETALH", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTADIT", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTASSI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTENCE", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTENTR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTINVI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTTMVI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_IDENTI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMREG", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_REGULA", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_RENOVA", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SIGLA1", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SIGLA2", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SITUAC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SOLICI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_CEMPCL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_NOME"  , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Contratos'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')

		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NTA_CTIPO" , nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMERO", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_TIPOAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0058                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contratos'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0059                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Contratos'

		IncProc(STR0055)//'Gerando pesquisas'
		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_COD"   , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTASSI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTINCL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMERO", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CESCRI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DETALH", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SIGLA1", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SIGLA2", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SITUAC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SOLICI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_CEMPCL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_CTPENV", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_NOME"  , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SUBEST", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_TPPROC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CTPSOC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CSBPRO", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Procurações'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')

		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NTA_CTIPO" , nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMERO", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_TIPOAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0058                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Procurações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0059                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Procurações'

		IncProc(STR0055)//'Gerando pesquisas'
		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_ALTPOS", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_ALVARA", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CESCRI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_COD"   , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CTPSOC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTENCE", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTENTR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTINCL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_INSEST", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_INSMUN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SIGLA1", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SIGLA2", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SITUAC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_CEMPCL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_CGC"   , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_CTPENV", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_NOME"  , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_DTENTR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_DTSAID", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NYJ_CNAE"  , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NYJ_DTENCE", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NYJ_INSEST", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NYJ_INSMUN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NYJ_NIRE"  , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042, JurGetDados("NVH", 3, cFilNVH + Padr("NYJ_VLCAPI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Societário'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')

		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NTA_CTIPO" , nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMERO", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_TIPOAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0058                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Societário'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0059                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Societário'

		IncProc(STR0055)//'Gerando pesquisas'
		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CESCRI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_COD"   , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTENCE", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTENTR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTINCL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SIGLA1", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SIGLA2", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SITUAC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_CEMPCL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_NOME"  , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_TIPOP" , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CCOMAR", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_CCORRE", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_LCORRE", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Ofícios'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')

		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NTA_CTIPO" , nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMERO", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_TIPOAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0058                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Ofícios'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0059                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Ofícios'

		IncProc(STR0055)//'Gerando pesquisas'
		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_CEMPCL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Licitações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CESCRI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Licitações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SITUAC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Licitações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_NOME"  , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Licitações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMLIC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Licitações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCRIJU", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Licitações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CMODLI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Licitações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTLICI", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Licitações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTCERT", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Licitações'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')

		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NTA_CTIPO" , nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Licitações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMERO", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Licitações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Licitações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Licitações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Licitações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_TIPOAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Licitações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0058                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Licitações'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0059                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Licitações'

		IncProc(STR0055)//'Gerando pesquisas'
		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045, JurGetDados("NVH", 3, cFilNVH + Padr("NT9_CEMPCL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_DTINCL", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SIGLA1", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SIGLA2", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CTIPMA", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NOMEMA", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CSITMA", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_SITUAC", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_COD"   , nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CNATMA", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CREGIO", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLASS", nTam) + "1", "NVH_COD" ), ''     , .T.    , .T.    , '1' } ) //'Marcas e Patentes'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')

		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NTA_CTIPO" , nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMERO", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045+'-'+STR0057, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_TIPOAS", nTam) + "2", "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0058                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Marcas e Patentes'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045+'-'+STR0057, JurGetDados("NVH", 2, cFilNVH + STR0059                       , "NVH_COD" ), ''     , .T.    , .T.    , '2' } ) //'Marcas e Patentes'

		IncProc(STR0055+"..."+STR0095)//'Gerando pesquisas'
		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_CTPDES", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Contencioso-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_DATA"  , nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Contencioso-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Contencioso-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Contencioso-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Contencioso-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0035+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_NUMPRO", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Contencioso-Despesas'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_CTPDES", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Criminal-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_DATA"  , nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Criminal-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Criminal-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Criminal-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Criminal-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0036+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_NUMPRO", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Criminal-Despesas'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_CTPDES", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Administrativo-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_DATA"  , nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Administrativo-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Administrativo-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Administrativo-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Administrativo-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0037+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_NUMPRO", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Administrativo-Despesas'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_CTPDES", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Cade-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_DATA"  , nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Cade-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Cade-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Cade-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Cade-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0038+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_NUMPRO", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Cade-Despesas'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_CTPDES", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Consultivo-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_DATA"  , nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Consultivo-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Consultivo-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Consultivo-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Consultivo-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0039+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_NUMPRO", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Consultivo-Despesas'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_CTPDES", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Contratos-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_DATA"  , nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Contratos-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Contratos-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Contratos-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Contratos-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0040+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_NUMPRO", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Contratos-Despesas'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_CTPDES", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Procurações-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_DATA"  , nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Procurações-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Procurações-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Procurações-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Procurações-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0041+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_NUMPRO", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Procurações-Despesas'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_CTPDES", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Societário-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_DATA"  , nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Societário-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Societário-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Societário-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Societário-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0042+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_NUMPRO", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Societário-Despesas'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_CTPDES", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Ofícios-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_DATA"  , nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Ofícios-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Ofícios-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Ofícios-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Ofícios-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0043+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_NUMPRO", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Ofícios-Despesas'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_CTPDES", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Licitações-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_DATA"  , nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Licitações-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Licitações-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Licitações-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Licitações-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0044+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_NUMPRO", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Licitações-Despesas'

		cCPesq := PadL( ( Val(cCPesq) + 1),3,'0')
		//                 FILIAL   COD    CPESQ   DESC     CCAMPO                                                                       SUGEST   VISIVE   ENABLE   TPPESQ
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_CTPDES", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Marcas e Patentes-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NT3_DATA"  , nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Marcas e Patentes-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_CCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Marcas e Patentes-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_LCLIEN", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Marcas e Patentes-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NSZ_NUMCAS", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Marcas e Patentes-Despesas'
		aAdd( aDadosNVG, { cFilTab,      , cCPesq, STR0045+'-'+STR0095, JurGetDados("NVH", 3, cFilNVH + Padr("NUQ_NUMPRO", nTam) + "5", "NVH_COD" ), ''     , .T.    , .T.    , '5' } ) //'Marcas e Patentes-Despesas'

	EndIf
	
	IncProc(STR0055)//'Gerando pesquisas'
	
	For nReg := 1 To Len( aDadosNVG )
	
		aDadosNVG[nReg][2] := GetSXENUM( 'NVG', 'NVG_COD' )
	
		cChave := ''
		For nI := 1 To Len( aChave )
			cChave += aDadosNVG[nReg][aScan( aStruct, { | x | x == aChave[nI] } ) ]
		Next

		( cAlias )->( dbSetOrder( 1 ) )
		If !( cAlias )->( dbSeek ( cChave ) )
			RecLock( cAlias, .T. )
			For nI := 1 To Len( aStruct )
				( cAlias )->( FieldPut( FieldPos( aStruct[nI] ) , aDadosNVG[nReg][nI] ) )
			Next
			MsUnLock()
			If __lSX8
				ConfirmSX8()
			Else
				RollBackSX8()						 
			EndIf
		Else
			RollBackSX8()
		EndIf
	
	Next
	
	IncProc(STR0055)//'Gerando pesquisas'
	
	ProcRegua(0)
	IncProc(STR0056)//'Finalizando geração de pesquisas'

RestArea( aAreaNSZ )
RestArea( aAreaNTE )
RestArea( aAreaNTA )
RestArea( aAreaSX2 )
RestArea( aArea )
Return lRet
