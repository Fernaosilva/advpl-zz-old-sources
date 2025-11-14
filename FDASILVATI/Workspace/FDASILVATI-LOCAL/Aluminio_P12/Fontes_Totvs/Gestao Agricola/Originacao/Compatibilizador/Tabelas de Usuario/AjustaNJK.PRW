#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNJK()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL
/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSIX()
	Local cAlias := ""
	Local cOrdem := ""

	/*==============================================================================*/
	cAlias := "NJK"
	cOrdem := "0"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. INDICE = cAlias
			If PROPRI <> "U"
				If RLock()
					dbDelete()
					dbUnLock()
				EndIf
			EndIF
			dbSkip()
		EndDo
	EndIf
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJK_FILIAL+NJK_CODROM+NJK_ITEM+NJK_TPCLAS"
	DESCRICAO := "Codigo+Item"
	PROPRI    := "S"
	SHOWPESQ  := "S"
	dbUnLock()
	/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX2()
	Local cAlias  := ""
	Local cTabela := ""

	/*==============================================================================*/
	cAlias  := "NJK"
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
	X2_NOME    := "Classificacoes do Romaneio"
	X2_MODO    := "E"
	X2_MODOUN  := "E"
	X2_MODOEMP := "E"
	X2_UNICO   := "NJK_FILIAL+NJK_CODROM+NJK_ITEM"
	dbUnLock()
	If lApagarMV
		TCDelFile(cTabela)
	EndIf
	/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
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
	cAlias := "NJK"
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
	X3_CAMPO   := "NJK_FILIAL"
	X3_TIPO    := "C"
	X3_TAMANHO := FwSizeFilial()
	X3_TITULO  := "Filial"
	X3_DESCRIC := "Filial"
	X3_GRPSXG  := "033"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoNao
	X3_RESERV  := cReservNao
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJK_CODROM"
	X3_TIPO    := "C"
	X3_TAMANHO := 10
	X3_PICTURE := "@!"
	X3_TITULO  := "Codigo"
	X3_DESCRIC := "Codigo do Romaneio"
	X3_F3      := "NJJ"
	X3_VALID   := "ExistCpo('NJJ')"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJK_ITEM"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Item"
	X3_DESCRIC := "Item Sequencial"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO  := cAlias
	X3_ORDEM	:= cOrdem
	X3_CAMPO	:= "NJK_TPCLAS"
	X3_TIPO		:= "C"
	X3_TAMANHO	:= 1
	X3_TITULO	:= "Class"
	X3_DESCRI	:= "Tipo Classificação"
	X3_RELACAO  := "'1'"
	X3_PICTURE	:= "@!"
	X3_VALID    := "Pertence('12')"
	X3_FOLDER   := ""
	X3_BROWSE   := "S"
	X3_VISUAL   := "A"
	X3_CONTEXT  := "R"
	X3_PROPRI   := "S"
	X3_CBOX	    := "1=Física;2=Fiscal"
	X3_USADO    := cUsadoOpc
	X3_RESERV   := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJK_CODDES"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.I.T.D."
	X3_DESCRIC := "Codigo do Desconto"
	X3_F3      := "NNH"
	X3_VALID   := "ExistCpo('NNH')"
	X3_VISUAL  := "V"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJK_DESDES"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NNH_DESCRI" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Des.I.T.D."
	X3_DESCRIC := "Descricao do Desconto"
	X3_INIBRW  := "POSICIONE('NNH',1,XFILIAL('NNH')+NJK->NJK_CODDES,'NNH_DESCRI')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NNH',1,XFILIAL('NNH')+NJK->NJK_CODDES,'NNH_DESCRI'),' ')"
	X3_VISUAL  := "V"
	X3_CONTEXT := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJK_BASDES"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999,999,999.99"
	X3_TITULO  := "Peso Base"
	X3_DESCRIC := "Peso Base para Classificação"
	X3_VALID   := "Positivo()"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJK_OBRGT"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Obrigatório"
	X3_DESCRIC := "Desconto Obrigatório"
	X3_RELACAO := "'2'"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R"
	X3_CBOX    := "1=Sim;2=Não"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_PICTURE := "@!"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJK_PERDES"
	X3_TIPO    := "N"
	X3_TAMANHO := 8
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999.99"
	X3_TITULO  := "Resultado"
	X3_DESCRIC := "Resultado de Classificacao"
	X3_VALID   := 'OGA250DES().AND.OGA250ATUG().AND.OGA250PER()'
	X3_F3      := "NNKC"
	X3_TRIGGER := "S"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJK_READES"
	X3_TIPO    := "N"
	X3_TAMANHO := 5
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99.99"
	X3_TITULO  := "% Desc"
	X3_DESCRIC := "Percentual de Desconto"
	X3_VALID   := "(M->NJK_PERDES>=0.And.M->NJK_PERDES<=100)"
	X3_TRIGGER := "S"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJK_QTDDES"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qt Descontada"
	X3_DESCRIC := "Quantidade Descontada"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJK_DESRES"
	X3_TIPO    := "C"
	X3_TAMANHO := 40
	X3_TITULO  := "Des Resultado"
	X3_DESCRIC := "Descrição Resultado"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_PICTURE	:= "@!"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJK_RESINF"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Res.Info.?"
	X3_DESCRIC := "Resultado Informado?"
	X3_RELACAO := "'2'"
	X3_BROWSE  := "N"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R"
	X3_CBOX    := "1=Informado;2=Não Informado"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_PICTURE := "@!"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	TcInternal( 25, "CLOB" )
	X31UpdTable( cAlias )
	If __GetX31Error()
		Alert( __GetX31Trace() )
	EndIf
	TcInternal( 25, "OFF" )
	/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX7
Função para compatibilizar o dicionario de gatilhos da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX7()
	Local cAlias := ""

	/*==============================================================================*/
	cAlias := "NJK_"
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
	X7_CAMPO    := "NJK_CODDES"
	X7_SEQUENC  := "001"
	X7_REGRA    := "NNH->NNH_DESCRI"
	X7_CDOMIN   := "NJK_DESDES"
	X7_TIPO     := "P"
	X7_SEEK     := "S"
	X7_ALIAS    := "NNH"
	X7_ORDEM    := 1
	X7_CHAVE    := "xFilial('NNH')+M->NJK_CODDES"
	X7_PROPRI   := "S"
	dbUnLock()
	/*==============================================================================*/

Return( Nil )