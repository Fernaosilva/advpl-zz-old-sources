#INCLUDE 'JURXFUN.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'JURXLOAD.CH'

Static aDadosNTY := {} // Dados de Legendas
Static aDadosNTZ := {} // Dados de Regras de Preenchimento
Static aDadosNVX := {} // Dados de Agrupamento Cabeçalho
Static aDadosNUX := {} // Dados de Agrupamento Agrupamentos
Static aDadosNUY := {} // Dados de Agrupamento Campos dos Agrupamentos


//-------------------------------------------------------------------
/*/{Protheus.doc} JurLoadLeg
Cria registros da tabela de legendas conforme parametros

@param 	cTabela     Tabela de referencia
@param 	cFunction 	Nome da Funcao referente as legendas. Se nao For especificado pega as definiçoes cadastradas com o
nome da funcao em branco para a tabela.

@author Ernani Forastieri
@since 01/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurLoadLeg( cTabela, cFuncao )
Local aArea      := GetArea()
Local aStruct    := {}
Local aChave     := {}
Local cChave     := ''
Local nReg       := 0
Local nI         := 0
Local lRet       := .T.
Local cAlias     := 'NTY'

ParamType 0 Var cTabela  As Character Optional Default Alias()
ParamType 1 Var cFuncao  As Character Optional Default ''

cFuncao := IIf( Empty( cFuncao ) , Space( 10 ) , cFuncao )

aChave := {"NTY_FILIAL","NTY_TABELA","NTY_FUNCAO","NTY_SEQ"}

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

	aAdd( aDadosNTY, { '  ', 'NSU', '          ', '001', 'NSU_FIMVGN > DATE() .OR. EMPTY(NSU_FIMVGN)                                                          ', 'GREEN          ', STR0023, STR0023, STR0023, 'S' } ) //"Ativo                                             "###"Ativo                                             "###"Ativo                                             "
    aAdd( aDadosNTY, { '  ', 'NSU', '          ', '002', 'NSU_FIMVGN <= DATE()                                                                                ', 'RED            ', STR0024, STR0024, STR0024, 'S' } ) //"Encerrado                                         "###"Encerrado                                         "###"Encerrado                                         "	
	aAdd( aDadosNTY, { '  ', 'NQL', '          ', '001', "!EMPTY( POSICIONE('NUM', 3 , XFILIAL('NUM') + 'NQL' + NQL->NQL_COD,'NUM_DOC'))                      ", 'RED            ', STR0001, STR0001, STR0001, 'S' } ) //"Há anexo(s)                                       "###"Há anexo(s)                                       "###"Há anexo(s)                                       "
	aAdd( aDadosNTY, { '  ', 'NQL', '          ', '002', "EMPTY( POSICIONE('NUM', 3 , XFILIAL('NUM') + 'NQL' + NQL->NQL_COD,'NUM_DOC'))                       ", 'GREEN          ', STR0002, STR0002, STR0002, 'S' } ) //"Não há anexo(s)                                   "###"Não há anexo(s)                                   "###"Não há anexo(s)                                   "
	aAdd( aDadosNTY, { '  ', 'NSY', '          ', '001', "!EMPTY( POSICIONE( 'NUM', 3, XFILIAL('NUM') + 'NSY' + NSY->NSY_COD, 'NUM_DOC') )                    ", 'GREEN          ', STR0003, STR0003, STR0003, 'S' } ) //"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "
	aAdd( aDadosNTY, { '  ', 'NSY', '          ', '002', 'EMPTY( NUM->NUM_DOC )                                                                               ', 'RED            ', STR0004, STR0004, STR0004, 'S' } ) //"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "
	aAdd( aDadosNTY, { '  ', 'NT2', '          ', '001', "!EMPTY( POSICIONE( 'NUM', 3, XFILIAL('NUM') + 'NT2' + NT2->NT2_COD, 'NUM_DOC') )                    ", 'RED            ', STR0002, STR0002, STR0002, 'S' } ) //"Não Há Anexo(s)                                   "###"Não Há Anexo(s)                                   "###"Não Há Anexo(s)                                   "
	aAdd( aDadosNTY, { '  ', 'NT2', '          ', '002', 'EMPTY( NUM->NUM_DOC )                                                                               ', 'GREEN          ', STR0003, STR0003, STR0003, 'S' } ) //"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "
	aAdd( aDadosNTY, { '  ', 'NT3', '          ', '001', "!EMPTY( POSICIONE( 'NUM', 3, XFILIAL('NUM') + 'NT3' + NT3->NT3_COD, 'NUM_DOC') )                    ", 'GREEN          ', STR0003, STR0003, STR0003, 'S' } ) //"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "
	aAdd( aDadosNTY, { '  ', 'NT3', '          ', '002', 'EMPTY( NUM->NUM_DOC )                                                                               ', 'RED            ', STR0004, STR0004, STR0004, 'S' } ) //"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "
	aAdd( aDadosNTY, { '  ', 'NT4', '          ', '001', "!EMPTY( POSICIONE('NUM', 3 , XFILIAL('NUM') + 'NT4' + NT4->NT4_COD,'NUM_DOC'))                      ", 'RED            ', STR0003, STR0003, STR0003, 'S' } ) //"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "
	aAdd( aDadosNTY, { '  ', 'NT4', '          ', '002', "EMPTY( POSICIONE('NUM', 3 , XFILIAL('NUM') + 'NT4' + NT4->NT4_COD,'NUM_DOC'))                       ", 'GREEN          ', STR0004, STR0004, STR0004, 'S' } ) //"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "
	aAdd( aDadosNTY, { '  ', 'NTA', '          ', '001', "Posicione('NQN', 1 , xFilial('NQN') + NTA->NTA_CRESUL , 'NQN_TIPO') == '2'                          ", 'GREEN          ', STR0005, STR0005, STR0005, 'S' } ) //"Efetuado                                          "###"Efetuado                                          "###"Efetuado                                          "
	aAdd( aDadosNTY, { '  ', 'NTA', '          ', '002', "(Posicione('NQN',1,xFilial('NQN')+NTA->NTA_CRESUL,'NQN_TIPO')=='1').AND.(NTA->NTA_DTFLWP<DATE())    ", 'RED            ', STR0006, STR0006, STR0006, 'S' } ) //"Pendente - Em Atraso                              "###"Pendente - Em Atraso                              "###"Pendente - Em Atraso                              "
	aAdd( aDadosNTY, { '  ', 'NTA', '          ', '003', "Posicione('NQN', 1 , xFilial('NQN') + NTA->NTA_CRESUL , 'NQN_TIPO') == '3'                          ", 'GRAY           ', STR0007, STR0007, STR0007, 'S' } ) //"Cancelado                                         "###"Cancelado                                         "###"Cancelado                                         "
	aAdd( aDadosNTY, { '  ', 'NTA', '          ', '004', 'JUR106PEN()                                                                                         ', 'YELLOW         ', STR0008, STR0008, STR0008, 'S' } ) //"Pendente - Em Andamento                           "###"Pendente - Em Andamento                           "###"Pendente - Em Andamento                           "
	aAdd( aDadosNTY, { '  ', 'NTA', '          ', '005', 'JUR106REAG()                                                                                        ', 'BLUE           ', STR0009, STR0009, STR0009, 'S' } ) //"Reagendado                                        "###"Reagendado                                        "###"Reagendado                                        "
	aAdd( aDadosNTY, { '  ', 'NUP', '          ', '001', "!EMPTY( POSICIONE('NUM', 3 , XFILIAL('NUM') + 'NUP' + NUP->NUP_COD,'NUM_DOC') )                     ", 'GREEN          ', STR0003, STR0003, STR0003, 'S' } ) //"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "###"Ha Anexo(s)                                       "
	aAdd( aDadosNTY, { '  ', 'NUP', '          ', '002', 'EMPTY( NUM->NUM_DOC )                                                                               ', 'RED            ', STR0004, STR0004, STR0004, 'S' } ) //"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "###"Nao Ha Anexo(s)                                   "
	aAdd( aDadosNTY, { '  ', 'NUZ', '          ', '001', 'NUZ_USAPRO=="1".AND.NUZ_USACAS=="1"                                                                 ', 'GREEN          ', STR0010, STR0010, STR0010, 'S' } ) //"Usado Processo/Caso                               "###"Usado Processo/Caso                               "###"Usado Processo/Caso                               "
	aAdd( aDadosNTY, { '  ', 'NUZ', '          ', '002', 'NUZ_USAPRO=="1".AND.NUZ_USACAS=="2"                                                                 ', 'YELLOW         ', STR0011, STR0011, STR0011, 'S' } ) //"Usado Processo                                    "###"Usado Processo                                    "###"Usado Processo                                    "
	aAdd( aDadosNTY, { '  ', 'NUZ', '          ', '003', 'NUZ_USAPRO=="2".AND.NUZ_USACAS=="1"                                                                 ', 'BLUE           ', STR0012, STR0012, STR0012, 'S' } ) //"Usado Caso                                        "###"Usado Caso                                        "###"Usado Caso                                        "
	aAdd( aDadosNTY, { '  ', 'NUZ', '          ', '004', 'NUZ_USAPRO=="2".AND.NUZ_USACAS=="2"                                                                 ', 'GRAY           ', STR0013, STR0013, STR0013, 'S' } ) //"Nao Usado                                         "###"Nao Usado                                         "###"Nao Usado                                         "
	aAdd( aDadosNTY, { '  ', 'NTY', '          ', '001', 'NTY_PROPRI == "S"                                                                                   ', 'BLUE           ', STR0014, STR0015, STR0015, 'S' } ) //"Legenda Padrão                                    "###"Não Permite Alteração                             "###"Não Permite Alteração                             "
	aAdd( aDadosNTY, { '  ', 'NTY', '          ', '002', 'NTY_PROPRI <> "S"                                                                                   ', 'YELLOW         ', STR0016, STR0017, STR0017, 'S' } ) //"Legenda Customizada                               "###"Permite Alteração                                 "###"Permite Alteração                                 "
	aAdd( aDadosNTY, { '  ', 'NTZ', '          ', '001', 'NTZ_PROPRI == "S"                                                                                   ', 'RED            ', STR0015, STR0015, STR0015, 'S' } ) //"Não Permite Alteração                             "###"Não Permite Alteração                             "###"Não Permite Alteração                             "
	aAdd( aDadosNTY, { '  ', 'NTZ', '          ', '002', 'NTZ_PROPRI <> "S"                                                                                   ', 'GREEN          ', STR0017, STR0017, STR0017, 'S' } ) //"Permite Alteração                                 "###"Permite Alteração                                 "###"Permite Alteração                                 "
	aAdd( aDadosNTY, { '  ', 'NX0', '          ', '001', 'NX0_SITUAC == "1"                                                                                   ', 'GREEN          ', 'Conferência', 'Conferência', 'Conferência', 'S' } )  
	aAdd( aDadosNTY, { '  ', 'NX0', '          ', '002', 'NX0_SITUAC == "2"                                                                                   ', 'RED            ', 'Análise', 'Análise', 'Análise', 'S' } )  
	aAdd( aDadosNTY, { '  ', 'NX0', '          ', '003', 'NX0_SITUAC == "3"                                                                                   ', 'YELLOW         ', 'Alterada', 'Alterada', 'Alterada', 'S' } )  
	aAdd( aDadosNTY, { '  ', 'NX0', '          ', '004', 'NX0_SITUAC == "4"                                                                                   ', 'ORANGE         ', 'Emitir Fatura', 'Emitir Fatura', 'Emitir Fatura', 'S' } )  
	aAdd( aDadosNTY, { '  ', 'NX0', '          ', '005', 'NX0_SITUAC == "5"                                                                                   ', 'BLUE           ', 'Emitir Minuta', 'Emitir Minuta', 'Emitir Minuta', 'S' } )  
	aAdd( aDadosNTY, { '  ', 'NX0', '          ', '006', 'NX0_SITUAC == "6"                                                                                   ', 'GRAY           ', 'Minuta Emitida', 'Minuta Emitida', 'Minuta Emitida', 'S' } )  
	aAdd( aDadosNTY, { '  ', 'NX0', '          ', '007', 'NX0_SITUAC == "7"                                                                                   ', 'BROWN          ', 'Minuta Cancelada', 'Minuta Cancelada', 'Minuta Cancelada', 'S' } )  
	aAdd( aDadosNTY, { '  ', 'NX0', '          ', '008', 'NX0_SITUAC == "8"                                                                                   ', 'BLACK          ', 'Pré-Fatura Substituída', 'Pré-Fatura Substituída', 'Pré-Fatura Substituída', 'S' } )  	
	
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
Local aStruct    := {}
Local aDadosNTZ  := {}
Local aChave     := {}
Local cChave     := ''
Local nReg       := 0
Local nI         := 0
Local lRet       := .T.
Local cAlias     := 'NTZ'

ParamType 0 Var cTabela  As Character Optional Default Alias()
ParamType 1 Var cFuncao  As Character Optional Default ''

cFuncao := IIf( Empty( cFuncao ) , Space( 10 ) , cFuncao )

aChave := {"NTZ_FILIAL","NTZ_ORIGEM","NTZ_DESTIN","NTZ_FUNCAO"}                                          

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

	aAdd( aDadosNTZ, { '  ', 'NSZ_CAREAJ', 'NSZ_CSUBAR', '1', '          ', 'NSZ', 'NSZ', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NSZ_LCLIEN', 'NSZ_NUMCAS', '1', '          ', 'NSZ', 'NSZ', 'GetMV("MV_JCASO1",, "1") == "1"    ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NT2_CAGENC', 'NT2_CCONTA', '3', '          ', 'NT2', 'NT2', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NT2_CBANCO', 'NT2_CAGENC', '3', '          ', 'NT2', 'NT2', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NT9_TIPOP ', 'NT9_CGC   ', '3', '          ', 'NT9', 'NT9', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NT9_TIPOEN', 'NT9_CTPENV', '1', '          ', 'NT9', 'NT9', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NUH_CAGENC', 'NUH_CCONTA', '3', '          ', 'NUH', 'NUH', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NUH_CBANCO', 'NUH_CAGENC', '3', '          ', 'NUH', 'NUH', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NUQ_CCOMAR', 'NUQ_CLOC2N', '1', '          ', 'NUQ', 'NUQ', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NUQ_INSTAN', 'NUQ_CLOC2N', '1', '          ', 'NUQ', 'NUQ', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NUQ_CCORRE', 'NUQ_CADVOG', '1', '          ', 'NUQ', 'NUQ', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NUQ_CLOC2N', 'NUQ_CLOC3N', '3', '          ', 'NUQ', 'NUQ', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NUQ_CNATUR', 'NUQ_CTIPAC', '1', '          ', 'NUQ', 'NUQ', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NUH_CAGENC', 'NUH_CCONTA', '3', '          ', 'NUH', 'NUH', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NUH_CBANCO', 'NUH_CAGENC', '3', '          ', 'NUH', 'NUH', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NUE_CCLIEN', 'NUE_CLOJA' , '3', '          ', 'NUE', 'NUE', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NUE_CLOJA ', 'NUE_CCASO' , '3', '          ', 'NUE', 'NUE', 'GetMV("MV_JCASO1",, "1") == "1"    ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NUE_CCASO ', 'NUE_CATIVI', '3', '          ', 'NUE', 'NUE', '                                        ', 'S' } )
	aAdd( aDadosNTZ, { '  ', 'NUE_CFASE ', 'NUE_CTAREF', '3', '          ', 'NUE', 'NUE', '                                        ', 'S' } )
EndIf

For nReg := 1 To Len( aDadosNTZ )
	
	If aDadosNTZ[nReg][1] == xFilial( 'NTY' ) .AND. aDadosNTZ[nReg][7] == cTabela .AND. aDadosNTZ[nReg][5] == cFuncao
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
Local aStruct    := {}
Local aDadosNVX  := {}
Local aChave     := {}
Local cChave     := ''
Local nReg       := 0
Local nI         := 0
Local lRet       := .T.
Local cAlias     := 'NVX'
Local aCriadas   := {}

ParamType 0 Var cTabela  As Character Optional Default Alias()
ParamType 1 Var cFuncao  As Character Optional Default ''

cFuncao := IIf( Empty( cFuncao ) , Space( 10 ) , cFuncao )

aChave := {"NVX_FILIAL","NVX_TABELA","NVX_FUNCAO"}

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
	aAdd( aDadosNVX, { '  ', 'NSY', '          ', STR0018, STR0018, STR0018, '1', '1', 'S' } ) //"Dados Gerais                            "###"Dados Gerais                            "###"Dados Gerais                            "
	aAdd( aDadosNVX, { '  ', 'NT0', '          ', STR0018, STR0018, STR0018, '1', '1', 'S' } ) //"Dados Gerais                            "###"Dados Gerais                            "###"Dados Gerais                            "
	aAdd( aDadosNVX, { '  ', 'NT2', '          ', STR0019, STR0019, STR0019, '1', '1', 'S' } ) //"Dados Garantia / Alvará                 "###"Dados Garantia / Alvará                 "###"Dados Garantia / Alvará                 "
	aAdd( aDadosNVX, { '  ', 'NT3', '          ', STR0020, STR0020, STR0020, '1', '1', 'S' } ) //"Dados Despesa Jurídica                  "###"Dados Despesa Jurídica                  "###"Dados Despesa Jurídica                  "
	aAdd( aDadosNVX, { '  ', 'NT4', '          ', STR0021, STR0021, STR0021, '1', '1', 'S' } ) //"Dados do Andamento                      "###"Dados do Andamento                      "###"Dados do Andamento                      "
	aAdd( aDadosNVX, { '  ', 'NTA', '          ', STR0022, STR0022, STR0022, '1', '1', 'S' } ) //"Dados do Follow-up                      "###"Dados do Follow-up                      "###"Dados do Follow-up                      "
	aAdd( aDadosNVX, { '  ', 'NVE', '          ', STR0018, STR0018, STR0018, '1', '1', 'S' } ) //"Dados Gerais                            "###"Dados Gerais                            "###"Dados Gerais                            "
EndIf

For nReg := 1 To Len( aDadosNVX )
	
	If aDadosNVX[nReg][1] == xFilial( 'NTY' ) .AND. aDadosNVX[nReg][2] == cTabela .AND. aDadosNVX[nReg][3] == cFuncao
		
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

aChave := {"NUX_FILIAL"+"NUX_TABELA"+"NUX_FUNCAO"+"NUX_CODGRP"}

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
	aAdd( aDadosNUX, { '  ', 'NSY', '          ', '001', 'Pedido                                  ', '01', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { '  ', 'NSY', '          ', '002', '1ª Instancia                            ', '02', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { '  ', 'NSY', '          ', '003', 'Contingência                            ', '03', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { '  ', 'NSY', '          ', '004', '2ª Instancia                            ', '04', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { '  ', 'NSY', '          ', '005', 'Tribunal Superior                       ', '05', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { '  ', 'NT0', '          ', '001', 'teste1                                  ', '01', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { '  ', 'NT2', '          ', '001', 'Dados do Assunto Jurídico               ', '01', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { '  ', 'NT3', '          ', '001', 'Dados do Assunto Jurídico               ', '01', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { '  ', 'NT4', '          ', '001', 'Dados do Assunto Jurídico               ', '01', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { '  ', 'NTA', '          ', '001', 'Dados do Assunto Jurídico               ', '01', '                                        ', '                                        ', '1' } )
	aAdd( aDadosNUX, { '  ', 'NVE', '          ', '001', 'Dados do caso                           ', '01', '                                        ', '                                        ', '1' } )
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

aChave := {"NUY_FILIAL","NUY_TABELA","NUY_FUNCAO","NUY_CODGRP","NUY_CAMPO"}

aAdd( aStruct, 'NUY_FILIAL' )
aAdd( aStruct, 'NUY_TABELA' )
aAdd( aStruct, 'NUY_FUNCAO' )
aAdd( aStruct, 'NUY_CODGRP' )
aAdd( aStruct, 'NUY_CAMPO' )

If Len(  aDadosNUY ) == 0
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '001', 'NSY_CMOPED' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '001', 'NSY_DMOPED' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '001', 'NSY_PEDATA' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '001', 'NSY_PEINVL' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '001', 'NSY_PESOMA' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '001', 'NSY_PEVLR ' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '001', 'NSY_PEVLRA' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '001', 'NSY_SAPE  ' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '001', 'NSY_SPE   ' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '002', 'NSY_CMOIN1' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '002', 'NSY_DMOIN1' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '002', 'NSY_SAV1  ' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '002', 'NSY_SV1   ' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '002', 'NSY_V1DATA' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '002', 'NSY_V1INVL' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '002', 'NSY_V1SOMA' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '002', 'NSY_V1VLR ' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '002', 'NSY_V1VLRA' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '003', 'NSY_CMOCON' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '003', 'NSY_DMOCON' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '003', 'NSY_DTCONT' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '003', 'NSY_INECON' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '003', 'NSY_SLCONA' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '003', 'NSY_SLCONT' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '003', 'NSY_SOMCON' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '003', 'NSY_VLCONA' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '003', 'NSY_VLCONT' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '004', 'NSY_CMOIN2' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '004', 'NSY_DMOIN2' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '004', 'NSY_SAV2  ' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '004', 'NSY_SV2   ' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '004', 'NSY_V2DATA' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '004', 'NSY_V2INVL' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '004', 'NSY_V2SOMA' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '004', 'NSY_V2VLR ' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '004', 'NSY_V2VLRA' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '005', 'NSY_CMOTRI' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '005', 'NSY_DMOTRI' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '005', 'NSY_SATR  ' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '005', 'NSY_STR   ' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '005', 'NSY_TRDATA' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '005', 'NSY_TRINVL' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '005', 'NSY_TRSOMA' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '005', 'NSY_TRVLR ' } )
	aAdd( aDadosNUY, { '  ', 'NSY', '          ', '005', 'NSY_TRVLRA' } )
	aAdd( aDadosNUY, { '  ', 'NT0', '          ', '001', 'NT0_COD   ' } )
	aAdd( aDadosNUY, { '  ', 'NT0', '          ', '001', 'NT0_NOME  ' } )
	aAdd( aDadosNUY, { '  ', 'NT2', '          ', '001', 'NT2_CCLIEN' } )
	aAdd( aDadosNUY, { '  ', 'NT2', '          ', '001', 'NT2_DCASO ' } )
	aAdd( aDadosNUY, { '  ', 'NT2', '          ', '001', 'NT2_DCLIEN' } )
	aAdd( aDadosNUY, { '  ', 'NT2', '          ', '001', 'NT2_DSITUA' } )
	aAdd( aDadosNUY, { '  ', 'NT2', '          ', '001', 'NT2_DTDIST' } )
	aAdd( aDadosNUY, { '  ', 'NT2', '          ', '001', 'NT2_LCLIEN' } )
	aAdd( aDadosNUY, { '  ', 'NT2', '          ', '001', 'NT2_NUMCAS' } )
	aAdd( aDadosNUY, { '  ', 'NT2', '          ', '001', 'NT2_NUMPRO' } )
	aAdd( aDadosNUY, { '  ', 'NT2', '          ', '001', 'NT2_PATIVO' } )
	aAdd( aDadosNUY, { '  ', 'NT2', '          ', '001', 'NT2_PPASSI' } )
	aAdd( aDadosNUY, { '  ', 'NT3', '          ', '001', 'NT3_CCLIEN' } )
	aAdd( aDadosNUY, { '  ', 'NT3', '          ', '001', 'NT3_DCASO ' } )
	aAdd( aDadosNUY, { '  ', 'NT3', '          ', '001', 'NT3_DCLIEN' } )
	aAdd( aDadosNUY, { '  ', 'NT3', '          ', '001', 'NT3_DSITUA' } )
	aAdd( aDadosNUY, { '  ', 'NT3', '          ', '001', 'NT3_DTDIST' } )
	aAdd( aDadosNUY, { '  ', 'NT3', '          ', '001', 'NT3_LCLIEN' } )
	aAdd( aDadosNUY, { '  ', 'NT3', '          ', '001', 'NT3_NUMCAS' } )
	aAdd( aDadosNUY, { '  ', 'NT3', '          ', '001', 'NT3_NUMPRO' } )
	aAdd( aDadosNUY, { '  ', 'NT3', '          ', '001', 'NT3_PATIVO' } )
	aAdd( aDadosNUY, { '  ', 'NT3', '          ', '001', 'NT3_PPASSI' } )
	aAdd( aDadosNUY, { '  ', 'NT4', '          ', '001', 'NT4_CCLIEN' } )
	aAdd( aDadosNUY, { '  ', 'NT4', '          ', '001', 'NT4_DCASO ' } )
	aAdd( aDadosNUY, { '  ', 'NT4', '          ', '001', 'NT4_DCLIEN' } )
	aAdd( aDadosNUY, { '  ', 'NT4', '          ', '001', 'NT4_DSITUA' } )
	aAdd( aDadosNUY, { '  ', 'NT4', '          ', '001', 'NT4_DTDIST' } )
	aAdd( aDadosNUY, { '  ', 'NT4', '          ', '001', 'NT4_LCLIEN' } )
	aAdd( aDadosNUY, { '  ', 'NT4', '          ', '001', 'NT4_NUMCAS' } )
	aAdd( aDadosNUY, { '  ', 'NT4', '          ', '001', 'NT4_NUMPRO' } )
	aAdd( aDadosNUY, { '  ', 'NT4', '          ', '001', 'NT4_PATIVO' } )
	aAdd( aDadosNUY, { '  ', 'NT4', '          ', '001', 'NT4_PPASSI' } )
	aAdd( aDadosNUY, { '  ', 'NTA', '          ', '001', 'NTA_CCLIEN' } )
	aAdd( aDadosNUY, { '  ', 'NTA', '          ', '001', 'NTA_DCASO ' } )
	aAdd( aDadosNUY, { '  ', 'NTA', '          ', '001', 'NTA_DCLIEN' } )
	aAdd( aDadosNUY, { '  ', 'NTA', '          ', '001', 'NTA_DSITUA' } )
	aAdd( aDadosNUY, { '  ', 'NTA', '          ', '001', 'NTA_DTDIST' } )
	aAdd( aDadosNUY, { '  ', 'NTA', '          ', '001', 'NTA_LCLIEN' } )
	aAdd( aDadosNUY, { '  ', 'NTA', '          ', '001', 'NTA_NUMCAS' } )
	aAdd( aDadosNUY, { '  ', 'NTA', '          ', '001', 'NTA_NUMPRO' } )
	aAdd( aDadosNUY, { '  ', 'NTA', '          ', '001', 'NTA_PATIVO' } )
	aAdd( aDadosNUY, { '  ', 'NTA', '          ', '001', 'NTA_PPASSI' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_CPART1' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_DPART1' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_CESCRI' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_DESCRI' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_TPHORA' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_DAREAJ' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_DTPLAN' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_DESPAD' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_VLHORA' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_EXITO ' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_VIRTUA' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_CIDIO ' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_DIDIO ' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_DSPDIS' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_CTABH ' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_DTABH ' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_CTABS ' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_DTABS ' } )
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_OBSFAT' } )	
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_REDFAT' } )	
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_LANTS ' } )	
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_LANDSP' } )	
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_LANTAB' } )	
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_ENCDES' } )		
	aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_ENCHON' } )	
  aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_ENCTAB' } )	
  aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_TPERCD' } )	
  aAdd( aDadosNUY, { '  ', 'NVE', '          ', '001', 'NVE_LITIS ' } )	  
	                                                                     
EndIf

For nReg := 1 To Len( aDadosNUY )
	
	If aScan( aCriadas, { | aX | aX[1] == aDadosNUY[nReg][1] .AND. aX[2] == aDadosNUY[nReg][2] .AND. aX[3] == aDadosNUY[nReg][3] } ) > 0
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

RestArea( aArea )
Return lRet