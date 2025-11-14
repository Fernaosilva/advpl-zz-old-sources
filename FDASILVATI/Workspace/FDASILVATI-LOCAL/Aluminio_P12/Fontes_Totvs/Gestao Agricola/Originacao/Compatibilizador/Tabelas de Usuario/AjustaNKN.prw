#Include 'Protheus.ch'

/*
Tabela Simulação de Componentes de Preço
@param.: 	Nil
@author: 	Equipe Agroindústria
@since.: 	12/04/2016
@Uso...: 	SIGAAGR - Originação de Grãos
*/
Function AjustaNKN()
	/*
	---NÃO RETIRAR
	*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
	*/
Return NIL

/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices NKN

@param: 	Nil
@author: 	Agroindustria
@since: 	14/12/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSIX()
	Local cAlias 	:= ""
	Local cOrdem 	:= ""
	/*==============================================================================*/
	cAlias := "NKN"
	cOrdem := "01"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. INDICE = cAlias
			If PROPRI <> "U"
				If RLock()
					dbDelete()
					dbUnLock()
				EndIf
			EndIf
			dbSkip()
		EndDo
	EndIf
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKN_FILIAL+NKN_CODSIM"
	DESCRICAO := "Código Sim."
	PROPRI    := "S"
	SHOWPESQ  := "S"
	dbUnLock()
	/*==============================================================================*/
Return( Nil )

/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Agroindustria
@since: 	14/12/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX2()
	Local cAlias  := ""
	Local cTabela := ""
	/*==============================================================================*/
	cAlias  := "NKN"
	cTabela := cAlias+cGrupo+"0"
	dbGoTop()
	If dbSeek(cAlias)
		If RLock()
			dbDelete()
			dbUnLock()
		EndIf
	EndIf
	dbAppend()
	X2_CHAVE   := cAlias
	X2_ARQUIVO := cTabela
	X2_NOME    := "Simulação Composição de Preço "
	X2_MODO    := "C"
	X2_MODOUN  := "C"
	X2_MODOEMP := "C"
	X2_UNICO   := "NKN_FILIAL+NKN_CODSIM"
	dbUnLock()
	If lApagarMV
		TCDelFile(cTabela)
	EndIf
	/*==============================================================================*/
Return( Nil )

/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela NKN

@param: 	Nil
@author: 	Agroindustria
@since: 	14/12/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX3()
	Local cUsadoNao  := ""
	Local cReservNao := ""
	Local cUsadoChv  := ""
	Local cReservChv := ""
	Local cUsadoObr  := ""
	Local cReservObr := ""
	Local cUsadoOpc  := ""
	Local cReservOpc := ""
	Local cAlias     := ""
	Local cOrdem     := ""
	Local cCampo     := ""

	Locate for X3_CAMPO = "A1_FILIAL"
	cUsadoNao  := X3_USADO
	cReservNao := X3_RESERV
	Locate for X3_CAMPO = "A1_COD"
	cUsadoChv  := X3_USADO
	cReservChv := X3_RESERV
	Locate for X3_CAMPO = "A1_NOME"
	cUsadoObr  := X3_USADO
	cReservObr := X3_RESERV
	Locate for X3_CAMPO = "A1_BAIRRO"
	cUsadoOpc  := X3_USADO
	cReservOpc := X3_RESERV

	__SetX31Mode( .f. )

	/*==============================================================================*/
	/*Inicio da gravacao dos campos da tabela NKN*/
	/*==============================================================================*/
	cAlias := "NKN"
	cOrdem := "00" 
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. X3_ARQUIVO = cAlias
			If X3_PROPRI <> "U"
				If RLock()
					dbDelete()
					dbUnLock()
				EndIf
			EndIf
			dbSkip()
		EndDo
	EndIf
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NKN_FILIAL"
		X3_TIPO    := "C"
		X3_TAMANHO := 2
		X3_TITULO  := "Filial"
		X3_DESCRIC := "Filial"
		X3_BROWSE  := "N"
		X3_VISUAL  := "A"
		X3_CONTEXT := "R"
		X3_PROPRI  := "S"
		X3_GRPSXG  := "033"
		X3_USADO   := cUsadoNao
		X3_RESERV  := cReservNao
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO	:= cAlias
		X3_ORDEM	:= cOrdem
		X3_CAMPO	:= "NKN_CODSIM"
		X3_TIPO		:= "C"
		X3_TAMANHO	:= 6
		X3_TITULO	:= "Código Sim."
		X3_DESCRIC	:= "Código da Simulação"
		X3_PICTURE	:= "@!"
		X3_VALID    := "ExistChav('NKN',M->NKN_CODSIM)" 
		X3_RELACAO  := "GetSXENum('NKN','NKN_CODSIM')"
		X3_BROWSE   := "S"
		X3_VISUAL   := "A"
		X3_CONTEXT  := "R"
		X3_PROPRI   := "S"
		X3_USADO  	:= cUsadoChv
		X3_RESERV 	:= cReservChv
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO	:= cAlias
		X3_ORDEM	:= cOrdem
		X3_CAMPO	:= "NKN_DESSIM"
		X3_TIPO		:= "C"
		X3_TAMANHO	:= 40
		X3_TITULO	:= "Descrição"
		X3_DESCRIC	:= "Descrição Simulação"
		X3_PICTURE	:= "@!"
		X3_BROWSE   := "S"
		X3_VISUAL   := "A"
		X3_CONTEXT  := "R"
		X3_PROPRI   := "S"
		X3_USADO    := cUsadoObr
		X3_RESERV   := cReservObr
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO	:= cAlias
		X3_ORDEM	:= cOrdem
		X3_CAMPO	:= "NKN_CODPRO"
		X3_TIPO		:= "C"
		X3_TAMANHO	:= 15
		X3_TITULO	:= "Cód.Produto"
		X3_DESCRIC	:= "Código do Produto"
		X3_PICTURE	:= "@!"
		X3_F3		:= "SB1"
		X3_BROWSE   := "S"
		X3_VISUAL   := "A"
		X3_CONTEXT  := "R"
		X3_PROPRI   := "S"
		X3_GRPSXG	:= "030"
		X3_TRIGGER  := "S"
		X3_USADO    := cUsadoObr
		X3_RESERV   := cReservObr
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO	:= cAlias
		X3_ORDEM	:= cOrdem
		X3_CAMPO	:= "NKN_DESPRO"
		X3_TIPO		:= "C"
		X3_TAMANHO	:= 30	
		X3_TITULO	:= "Des. Produto"
		X3_DESCRIC	:= "Descrição do Produto"
		X3_PICTURE	:= "@!"
		X3_RELACAO 	:= "If (Inclui,' ',Posicione('SB1',1,xFilial('SB1')+NKN->NKN_CODPRO,'B1_DESC'))"
		X3_INIBRW	:= "Posicione('SB1',1,xFilial('SB1')+NKN->NKN_CODPRO,'B1_DESC')"
		X3_BROWSE   := "S"
		X3_VISUAL   := "V"
		X3_CONTEXT  := "V"
		X3_PROPRI   := "S"
		X3_USADO    := cUsadoOpc
		X3_RESERV   := cReservOpc
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO	:= cAlias
		X3_ORDEM	:= cOrdem
		X3_CAMPO	:= "NKN_UM1PRO"
		X3_TIPO		:= "C"
		X3_TAMANHO	:= 2
		X3_TITULO	:= "Unid.Medida"
		X3_DESCRIC	:= "Unidade Medida Produto"
		X3_PICTURE	:= "@!"
		X3_VALID	:= "ExistCpo('SAH')"
		X3_F3		:= "SAH"
		X3_BROWSE   := "S"
		X3_VISUAL   := "V"
		X3_CONTEXT  := "R"
		X3_PROPRI   := "S"
		X3_USADO    := cUsadoOpc
		X3_RESERV   := cReservOpc
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO	:= cAlias
		X3_ORDEM	:= cOrdem
		X3_CAMPO	:= "NKN_UM1PRE"
		X3_TIPO		:= "C"
		X3_TAMANHO	:= 2
		X3_TITULO	:= "Und.Med.Pre."
		X3_DESCRIC	:= "Unidade Medida Preço"
		X3_PICTURE	:= "@!"
		X3_VALID	:= "ExistCpo('SAH')"
		X3_F3		:= "SAH"
		X3_BROWSE   := "S"
		X3_VISUAL   := "V"
		X3_CONTEXT  := "R"
		X3_PROPRI   := "S"
		X3_USADO    := cUsadoOpc
		X3_RESERV   := cReservOpc
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO	:= cAlias
		X3_ORDEM	:= cOrdem
		X3_CAMPO	:= "NKN_QTDSIM"
		X3_TIPO		:= "N"
		X3_TAMANHO	:= 12
		X3_DECIMAL	:= 2
		X3_TITULO	:= "Quantidade"
		X3_DESCRIC	:= "Quantidade da Simulação"
		X3_PICTURE	:= "@E 999,999,999.99"
		X3_VALID	:= "Positivo()"
		X3_BROWSE   := "S"
		X3_VISUAL   := "A"
		X3_CONTEXT  := "R"
		X3_PROPRI   := "S"
		X3_USADO    := cUsadoObr
		X3_RESERV   := cReservObr
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO	:= cAlias
		X3_ORDEM	:= cOrdem
		X3_CAMPO	:= "NKN_DATINI"
		X3_TIPO		:= "D"
		X3_TAMANHO	:= 8
		X3_TITULO	:= "Entrega Ini."
		X3_DESCRIC	:= "Data Entrega Inicial"
		X3_BROWSE   := "S"
		X3_VISUAL   := "A"
		X3_CONTEXT  := "R"
		X3_PROPRI   := "S"
		X3_USADO    := cUsadoObr
		X3_RESERV   := cReservObr
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO	:= cAlias
		X3_ORDEM	:= cOrdem
		X3_CAMPO	:= "NKN_DATFIM"
		X3_TIPO		:= "D"
		X3_TAMANHO	:= 8
		X3_TITULO	:= "Entrega Fim"
		X3_DESCRIC	:= "Data Entrega Final"
		X3_BROWSE   := "S"
		X3_VISUAL   := "A"
		X3_CONTEXT  := "R"
		X3_PROPRI   := "S"
		X3_USADO    := cUsadoObr
		X3_RESERV   := cReservObr
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO	:= cAlias
		X3_ORDEM	:= cOrdem
		X3_CAMPO	:= "NKN_MOEDA"
		X3_TIPO		:= "N"
		X3_TAMANHO	:= 2
		X3_DECIMAL	:= 0
		X3_TITULO	:= "Moeda"
		X3_DESCRIC	:= "Código da Moeda"
		X3_PICTURE	:= "@E 99"
		X3_RELACAO	:= "1"
		X3_VALID	:= "OGX010Moed(M->NKN_MOEDA)"
		X3_BROWSE   := "S"
		X3_VISUAL   := "A"
		X3_CONTEXT  := "R"
		X3_PROPRI   := "S"
		X3_USADO    := cUsadoObr
		X3_RESERV   := cReservObr
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO	:= cAlias
		X3_ORDEM	:= cOrdem
		X3_CAMPO	:= "NKN_TIPSIM"
		X3_TIPO		:= "C"
		X3_TAMANHO	:= 1
		X3_TITULO	:= "Tipo Sim."
		X3_DESCRIC	:= "Tipo da Simulação"
		X3_PICTURE	:= "@!"
		X3_VALID    := "Pertence('12')" 
		X3_BROWSE   := "N"
		X3_VISUAL   := "A"
		X3_CONTEXT  := "R"
		X3_PROPRI   := "S"
		X3_CBOX		:= "1=Compra;2=Venda"
		X3_USADO  	:= cUsadoObr
		X3_RESERV 	:= cReservObr
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO	:= cAlias
		X3_ORDEM	:= cOrdem
		X3_CAMPO	:= "NKN_UNCUM1"
		X3_TIPO		:= "N"
		X3_TAMANHO	:= 14
		X3_DECIMAL	:= 6
		X3_TITULO	:= "Un.Calc.UM1"
		X3_DESCRIC	:= "Vr. Un. Calc. Um1"
		X3_PICTURE	:= "@E 9,999,999.999999"
		X3_BROWSE   := "N"
		X3_VISUAL   := "V"
		X3_CONTEXT  := "R"
		X3_PROPRI   := "S"
		X3_USADO    := cUsadoOpc
		X3_RESERV   := cReservOpc
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO	:= cAlias
		X3_ORDEM	:= cOrdem
		X3_CAMPO	:= "NKN_UNCUMP"
		X3_TIPO		:= "N"
		X3_TAMANHO	:= 14
		X3_DECIMAL	:= 6
		X3_TITULO	:= "Un.Calc.UMP"
		X3_DESCRIC	:= "Vr.Un. Calc. Um Preço"
		X3_PICTURE	:= "@E 9,999,999.999999"
		X3_BROWSE   := "N"
		X3_VISUAL   := "V"
		X3_CONTEXT  := "R"
		X3_PROPRI   := "S"
		X3_USADO    := cUsadoOpc
		X3_RESERV   := cReservOpc
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO	:= cAlias
		X3_ORDEM	:= cOrdem
		X3_CAMPO	:= "NKN_TOCUM1"
		X3_TIPO		:= "N"
		X3_TAMANHO	:= 14
		X3_DECIMAL	:= 2
		X3_TITULO	:= "Total Calc."
		X3_DESCRIC	:= "Total Calculado"
		X3_PICTURE	:= "@E 99,999,999,999.99"
		X3_BROWSE   := "N"
		X3_VISUAL   := "V"
		X3_CONTEXT  := "R"
		X3_PROPRI   := "S"
		X3_USADO    := cUsadoOpc
		X3_RESERV   := cReservOpc
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO	:= cAlias
		X3_ORDEM	:= cOrdem
		X3_CAMPO	:= "NKN_UNPUM1"
		X3_TIPO		:= "N"
		X3_TAMANHO	:= 14
		X3_DECIMAL	:= 6
		X3_TITULO	:= "Un.Prop.UM1"
		X3_DESCRIC	:= "Vr. Un. Proposto um1"
		X3_PICTURE	:= "@E 9,999,999.999999"
		X3_BROWSE   := "N"
		X3_VISUAL   := "V"
		X3_CONTEXT  := "R"
		X3_PROPRI   := "S"
		X3_USADO    := cUsadoOpc
		X3_RESERV   := cReservOpc
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO	:= cAlias
		X3_ORDEM	:= cOrdem
		X3_CAMPO	:= "NKN_UNPUMP"
		X3_TIPO		:= "N"
		X3_TAMANHO	:= 14
		X3_DECIMAL	:= 6
		X3_TITULO	:= "Un.Prop.UMP"
		X3_DESCRIC	:= "Vr.Un. Prop. Um Preço"
		X3_PICTURE	:= "@E 9,999,999.999999"
		X3_BROWSE   := "N"
		X3_VISUAL   := "V"
		X3_CONTEXT  := "R"
		X3_PROPRI   := "S"
		X3_USADO    := cUsadoOpc
		X3_RESERV   := cReservOpc
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO	:= cAlias
		X3_ORDEM	:= cOrdem
		X3_CAMPO	:= "NKN_TOPUM1"
		X3_TIPO		:= "N"
		X3_TAMANHO	:= 14
		X3_DECIMAL	:= 2
		X3_TITULO	:= "Total Prop."
		X3_DESCRIC	:= "Total Proposto"
		X3_PICTURE	:= "@E 99,999,999,999.99"
		X3_BROWSE   := "N"
		X3_VISUAL   := "V"
		X3_CONTEXT  := "R"
		X3_PROPRI   := "S"
		X3_USADO    := cUsadoOpc
		X3_RESERV   := cReservOpc
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	TcInternal( 25, 'CLOB' )
	X31UpdTable( cAlias )
	If __GetX31Error()
		Alert( __GetX31Trace() )
	EndIf
	TcInternal( 25, 'OFF' )
	/*==============================================================================*/
Return( Nil )

/** {Protheus.doc} AjustaSX7
Função para compatibilizar o dicionario de gatilhos da tabela

@param: 	Nil
@author: 	Inovação - Agroindústria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX7()
	Local cAlias  := ""
	Local lTabPDR := .t.
	
	/*==============================================================================*/
	cAlias := "NKN_"
	dbGoTop()
	While .Not. Eof()
		If cAlias = Substr( X7_CAMPO, 1, 4 )
			If X7_PROPRI <> "U"
				If RLock()
					dbDelete()
					dbUnLock()
				EndIf
			EndIf
		EndIf
		dbSkip()
	EndDo
	/*==============================================================================*/
	dbAppend()
		X7_CAMPO   := 'NKN_CODPRO'
		X7_SEQUENC := '001'
		X7_REGRA   := 'SB1->B1_DESC'
		X7_CDOMIN  := 'NKN_DESPRO'
		X7_TIPO    := 'X'
		X7_SEEK    := 'S'
		X7_ALIAS   := 'SB1'
		X7_ORDEM   := 1
		X7_CHAVE   := 'xFilial("SB1")+M->NKN_CODPRO'
		X7_PROPRI  := 'S'
	dbUnLock()
	/*==============================================================================*/
	dbAppend()
		X7_CAMPO   := 'NKN_CODPRO'
		X7_SEQUENC := '002'
		X7_REGRA   := 'SB1->B1_UM'
		X7_CDOMIN  := 'NKN_UM1PRO'
		X7_TIPO    := 'X'
		X7_SEEK    := 'S'
		X7_ALIAS   := 'SB1'
		X7_ORDEM   := 1
		X7_CHAVE   := 'xFilial("SB1")+M->NKN_CODPRO'
		X7_PROPRI  := 'S'
	dbUnLock()
	/*==============================================================================*/
	dbAppend()
		X7_CAMPO   := 'NKN_CODPRO'
		X7_SEQUENC := '003'
		X7_REGRA   := 'SB5->B5_UMPRC'
		X7_CDOMIN  := 'NKN_UM1PRE'
		X7_TIPO    := 'X'
		X7_SEEK    := 'S'
		X7_ALIAS   := 'SB5'
		X7_ORDEM   := 1	
		X7_CHAVE   := 'xFilial("SB5")+M->NKN_CODPRO'			
		X7_PROPRI  := 'S'
	dbUnLock()
	/*==============================================================================*/
Return( Nil )