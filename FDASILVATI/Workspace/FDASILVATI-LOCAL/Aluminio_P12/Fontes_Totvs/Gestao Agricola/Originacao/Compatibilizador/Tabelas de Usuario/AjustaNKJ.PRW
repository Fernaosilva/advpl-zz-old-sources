#INCLUDE "Protheus.ch"
/*
Tabela Parecer de Inspenção Entrada
@param.: 	Nil
@author: 	Ana Laura Olegini
@since.: 	14/12/2015
@Uso...: 	SIGAAGR - Originação de Grãos
*/
Function AjustaNKJ()
	/*
	---NÃO RETIRAR
	*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
	*/
Return NIL

/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices NKJ

@param: 	Nil
@author: 	Agroindustria
@since: 	14/12/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSIX()
	Local cAlias 	:= ""
	Local cOrdem 	:= ""
	/*==============================================================================*/
	cAlias := "NKJ"
	cOrdem := "0"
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
	CHAVE     := "NKJ_FILIAL+NKJ_PAREC"
	DESCRICAO := "Id.Parecer"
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
	cAlias  := "NKJ"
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
	X2_NOME    := "Parecer da Qualidade"
	X2_MODO    := "C"
	X2_MODOUN  := "C"
	X2_MODOEMP := "C"
	X2_UNICO   := "NKJ_FILIAL+NKJ_PAREC"
	dbUnLock()
	If lApagarMV
		TCDelFile(cTabela)
	EndIf
	/*==============================================================================*/
Return( Nil )

/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela NKJ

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
	/*Inicio da gravacao dos campos da tabela NKJ*/
	cAlias := "NKJ"
	cOrdem := "00"
	cCampo := "NKJ_FILIAL"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. X3_ARQUIVO = cAlias
			If AllTrim(X3_CAMPO) == cCampo
				cOrdem := X3_ORDEM
				If RLock()
					dbDelete()
					dbUnLock()
				EndIf
			Else
				cOrdem := Soma1(cOrdem)
			EndIf
			dbSkip()
		EndDo
	EndIf
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := cCampo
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
	cOrdem := "00"
	cCampo := "NKJ_PAREC"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. X3_ARQUIVO = cAlias
			If AllTrim(X3_CAMPO) == cCampo
				cOrdem := X3_ORDEM
				If RLock()
					dbDelete()
					dbUnLock()
				EndIf
			Else
				cOrdem := Soma1(cOrdem)
			EndIf
			dbSkip()
		EndDo
	EndIf
	dbAppend()
	X3_ARQUIVO	:= cAlias
	X3_ORDEM	:= cOrdem
	X3_CAMPO	:= cCampo
	X3_TIPO		:= "C"
	X3_TAMANHO	:= 6
	X3_TITULO	:= "Id. Parecer"
	X3_DESCRI	:= "Identificação Parecer"
	X3_PICTURE	:= "@!"
	X3_BROWSE   := "S"
	X3_VISUAL   := "A"
	X3_CONTEXT  := "R"
	X3_PROPRI   := "S"
	X3_USADO  	:= cUsadoChv
	X3_RESERV 	:= cReservChv
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := "00"
	cCampo := "NKJ_DESCRI"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. X3_ARQUIVO = cAlias
			If AllTrim(X3_CAMPO) == cCampo
				cOrdem := X3_ORDEM
				If RLock()
					dbDelete()
					dbUnLock()
				EndIf
			Else
				cOrdem := Soma1(cOrdem)
			EndIf
			dbSkip()
		EndDo
	EndIf
	dbAppend()
	X3_ARQUIVO	:= cAlias
	X3_ORDEM	:= cOrdem
	X3_CAMPO	:= cCampo
	X3_TIPO		:= "C"
	X3_TAMANHO	:= 40
	X3_TITULO	:= "Descrição"
	X3_DESCRI	:= "Descrição"
	X3_PICTURE	:= "@!"
	X3_BROWSE   := "S"
	X3_VISUAL   := "A"
	X3_CONTEXT  := "R"
	X3_PROPRI   := "S"
	X3_USADO    := cUsadoObr
	X3_RESERV   := cReservObr
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := "00"
	cCampo := "NKJ_NQAST"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. X3_ARQUIVO = cAlias
			If AllTrim(X3_CAMPO) == cCampo
				cOrdem := X3_ORDEM
				If RLock()
					dbDelete()
					dbUnLock()
				EndIf
			Else
				cOrdem := Soma1(cOrdem)
			EndIf
			dbSkip()
		EndDo
	EndIf
	dbAppend()
	X3_ARQUIVO	:= cAlias
	X3_ORDEM	:= cOrdem
	X3_CAMPO	:= cCampo
	X3_TIPO		:= "C"
	X3_TAMANHO	:= 1
	X3_TITULO	:= "Status NQA"
	X3_DESCRI	:= "Status Nível Qual. Aceit."
	X3_PICTURE	:= "@!"
	X3_BROWSE   := "S"
	X3_VISUAL   := "A"
	X3_CONTEXT  := "R"
	X3_PROPRI   := "S"
	X3_CBOX		:= "1=Abaixo;2=Mínima;3=Padrão;4=Superior"
	X3_USADO    := cUsadoObr
	X3_RESERV   := cReservObr
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cOrdem := "00"
	cCampo := "NKJ_LIBQLD"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. X3_ARQUIVO = cAlias
			If AllTrim(X3_CAMPO) == cCampo
				cOrdem := X3_ORDEM
				If RLock()
					dbDelete()
					dbUnLock()
				EndIf
			Else
				cOrdem := Soma1(cOrdem)
			EndIf
			dbSkip()
		EndDo
	EndIf
	dbAppend()
	X3_ARQUIVO	:= cAlias
	X3_ORDEM	:= cOrdem
	X3_CAMPO	:= cCampo
	X3_TIPO		:= "C"
	X3_TAMANHO	:= 1
	X3_TITULO	:= "Liberado?"
	X3_DESCRI	:= "Liberado?"
	X3_PICTURE	:= "@!"
	X3_BROWSE   := "S"
	X3_VISUAL   := "A"
	X3_CONTEXT  := "R"
	X3_PROPRI   := "S"
	X3_CBOX		:= "1=Sim;2=Não"
	X3_USADO    := cUsadoObr
	X3_RESERV   := cReservObr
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

/** {Protheus.doc} AjustaSXB
Função para compatibilizar o dicionario de consulta padrao da tabela

@param: 	Nil
@author: 	Agroindustria
@since: 	14/12/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSXB()
	Local cAlias := ""

	/*==============================================================================*/
	cAlias := "NKJ"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. XB_ALIAS = cAlias
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
			dbSkip()
		EndDo
	EndIf
	dbAppend()
	XB_ALIAS  	:= cAlias
	XB_TIPO   	:= "1"
	XB_SEQ    	:= "01"
	XB_COLUNA 	:= "DB"
	XB_DESCRI 	:= "Parecer da Qualidade"
	XB_DESCSPA 	:= "Parecer da Qualidade"
	XB_DESCENG 	:= "Parecer da Qualidade"
	XB_CONTEM 	:= "NKJ"
	dbUnLock()
	dbAppend()
	XB_ALIAS  	:= cAlias
	XB_TIPO   	:= "2"
	XB_SEQ    	:= "01"
	XB_COLUNA 	:= "01"
	XB_DESCRI 	:= "Id.Parecer"
	XB_DESCSPA 	:= "Id.Parecer"
	XB_DESCENG 	:= "Id.Parecer"	
	XB_CONTEM 	:= ""
	dbUnLock()
	dbAppend()
	XB_ALIAS  	:= cAlias
	XB_TIPO   	:= "3"
	XB_SEQ    	:= "01"
	XB_COLUNA 	:= "01"
	XB_DESCRI 	:= "Cadastra Novo "
	XB_DESCSPA 	:= "Incluye Nuevo"
	XB_DESCENG 	:= "Add New"	
	XB_CONTEM 	:= "01"
	dbUnLock()
	dbAppend()
	XB_ALIAS  	:= cAlias
	XB_TIPO   	:= "4"
	XB_SEQ    	:= "01"
	XB_COLUNA 	:= "01"
	XB_DESCRI 	:= "Id.Parecer"
	XB_DESCSPA 	:= "Id.Parecer"
	XB_DESCENG 	:= "Id.Parecer"	
	XB_CONTEM 	:= "NKJ_PAREC"
	dbUnLock()
	dbAppend()
	XB_ALIAS  	:= cAlias
	XB_TIPO   	:= "4"
	XB_SEQ    	:= "01"
	XB_COLUNA 	:= "02"
	XB_DESCRI 	:= "Descricao"
	XB_DESCSPA 	:= "Descricao"
	XB_DESCENG 	:= "Descricao"	
	XB_CONTEM 	:= "NKJ_DESCRI"
	dbUnLock()
	dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_CONTEM := "NKJ->NKJ_PAREC"
	dbUnLock()
	/*==============================================================================*/
Return( Nil )