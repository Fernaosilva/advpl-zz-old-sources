#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNJ2()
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
	cAlias := "NJ2"
	cOrdem := "0"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. INDICE = cAlias
			If PROPRI <> "U"
				If RLock()
					dbDelete()
					dbUnLock()
				Endif
			EndIf
			dbSkip()
		EndDo
	EndIf
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		INDICE    := cAlias
		ORDEM     := cOrdem
		CHAVE     := "NJ2_FILIAL+NJ2_TIPRES"
		DESCRICAO := "Codigo"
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
	Local cAlias   := ""
	Local cTabela  := ""
	Local cModo    := ""
	Local cModoUn  := ""
	Local cModoEmp := ""
	
	/*==============================================================================*/
	cAlias   := "NJ2"
	cTabela  := cAlias + cGrupo + "0"
	cModo    := "C"
	cModoUn  := "C"
	cModoEmp := "C"
	dbGoTop()
	If dbSeek(cAlias)
		cModo    := X2_MODO
		cModoUn  := X2_MODOUN
		cModoEmp := X2_MODOEMP
		If RLock()
			dbDelete()
			dbUnLock()
		EndIf
	EndIf
	dbAppend()
		X2_CHAVE   := cAlias
		X2_ARQUIVO := cTabela
		X2_NOME    := "Tipos de Reserva"
		X2_MODO    := cModo
		X2_MODOUN  := cModoUn
		X2_MODOEMP := cModoEmp
		X2_UNICO   := "NJ2_FILIAL+NJ2_TIPRES"
	dbUnLock()
	If lApagarCB; TCDelFile(cTabela); EndIf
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
	Local cUsadoNao  := "" //String que servira para cadastrar um campo como "USADO" em campos fora de uso
	Local cReservNao := "" //String que servira para cadastrar um campo como "Reservado" em campos fora de uso
	Local cUsadoKey  := "" //String que servira para cadastrar um campo como "USADO" em campos chave
	Local cReservKey := "" //String que servira para cadastrar um campo como "Reservado" em campos chave
	Local cUsadoObr  := "" //String que servira para cadastrar um campo como "USADO" em campos obrigatorios
	Local cReservObr := "" //String que servira para cadastrar um campo como "Reservado" em campos obrigatorios
	Local cUsadoOpc  := "" //String que servira para cadastrar um campo como "USADO" em campos opcionais
	Local cReservOpc := "" //String que servira para cadastrar um campo como "Reservado" em campos opcionais
	Local cAlias     := ""
	Local cOrdem     := "" 
	
	Locate for X3_CAMPO = "A1_FILIAL"
		cUsadoNao  := X3_USADO
		cReservNao := X3_RESERV
	Locate for X3_CAMPO = "A1_COD"
		cUsadoKey  := X3_USADO
		cReservKey := X3_RESERV
	Locate for X3_CAMPO = "A1_NOME"
		cUsadoObr  := X3_USADO
		cReservObr := X3_RESERV
	Locate for X3_CAMPO = "A1_BAIRRO"
		cUsadoOpc  := X3_USADO
		cReservOpc := X3_RESERV
	
	__SetX31Mode( .f. )
	
	/*==============================================================================*/
	cAlias := "NJ2"
	cOrdem := "00" 
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. X3_ARQUIVO = cAlias
			If X3_PROPRI <> "U"
				If RLock()
					dbDelete()
					dbUnLock()
				Endif
			EndIf
			dbSkip()
		EndDo
	EndIf
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ2_FILIAL"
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
		X3_CAMPO   := "NJ2_TIPRES"
		X3_TIPO    := "C"
		X3_PROPRI  := "S"
		X3_TAMANHO := 3
		X3_PICTURE := "@!"
		X3_TITULO  := "Codigo"
		X3_DESCRIC := "Codigo do Tipo da Reserva"
		X3_VALID   := "ExistChav('NJ2',M->NJ2_TIPRES)"
		X3_BROWSE  := "S"
		X3_FOLDER  := "1"
		X3_USADO   := cUsadoKey
		X3_RESERV  := cReservKey
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ2_DESCRI"
		X3_TIPO    := "C"
		X3_TAMANHO := 40
		X3_PICTURE := "@!"
		X3_TITULO  := "Descricao"
		X3_DESCRIC := "Descricao do Tipo da Reserva"
		X3_BROWSE  := "S"
		X3_PROPRI  := "S"
		X3_FOLDER  := "1"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
   cOrdem := Soma1(cOrdem)
   dbAppend()
    	X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ2_CODTER"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSX3("A1_COD")[1]
		X3_PICTURE := "@!"
		X3_TITULO  := "Cod.Ter."
		X3_DESCRIC := "Codigo do Terceiro"
		X3_F3      := "NJ0"
		X3_GRPSXG	 :="001"
		X3_BROWSE  := "S"
		X3_PROPRI  := "S"
		X3_FOLDER  := "1"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ2_LOJTER"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSX3("A1_LOJA")[1]
		X3_PICTURE := "@!"
		X3_TITULO  := "Loj.Ter."
		X3_DESCRIC := "Loja do Terceiro"
		X3_VALID   := "Vazio().Or.ExistCpo('NJ0',M->NJ2_CODTER+M->NJ2_LOJTER)"
		X3_TRIGGER := "S"
		X3_PROPRI  := "S"
		X3_GRPSXG	 :="002"
		X3_BROWSE  := "S"
		X3_FOLDER  := "1"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ2_NOMTER"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSX3( "A1_NOME" )[1]
		X3_PICTURE := "@!"
		X3_TITULO  := "Nome"
		X3_DESCRIC := "Nome do Terceiro"
		X3_VISUAL  := "V"
		X3_BROWSE  := "S"
		X3_PROPRI  := "S"
		X3_FOLDER  := "1"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ2_NLJTER"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSX3( "A1_NREDUZ" )[1]
		X3_PICTURE := "@!"
		X3_TITULO  := "N. Loja"
		X3_DESCRIC := "Nome da Loja do Terceiro"
		X3_VISUAL  := "V"
		X3_BROWSE  := "S"
		X3_PROPRI  := "S"
		X3_FOLDER  := "1"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ2_WRRANT"
		X3_TIPO    := "C"
		X3_TAMANHO := 1
		X3_PICTURE := "@!"
		X3_TITULO  := "Warrant"
		X3_DESCRIC := "Considera Warrant"
		X3_BROWSE  := "S"
		X3_PROPRI  := "S"
		X3_FOLDER  := "1"
		X3_VALID   := 'Pertence("01")'
		X3_RELACAO := 'If(inclui,"0",NJ2->NJ2_WRRANT)' 
		X3_CBOX		 := '0=Não;1=Sim'
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	
	/*==============================================================================*/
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
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX7()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NJ2_"
dbGoTop()
While .Not. Eof()
	If cAlias = Substr( X7_CAMPO, 1, 4 )
		If X7_PROPRI <> "U"
			If RLock()
				dbDelete()
				dbUnLock()
			Endif
		EndIf
	EndIf
	dbSkip()
EndDo
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJ2_LOJTER"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NJ2_NOMTER"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+M->NJ2_CODTER+M->NJ2_LOJTER"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJ2_LOJTER"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NJ2_NLJTER"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
Return( Nil )


/** {Protheus.doc} AjustaSXA
Função para compatibilizar o dicionario de grupos dos campos da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSXA()
	Local cAlias := ""
	Local cOrdem := ""
	
	/*==============================================================================*/
	cAlias := "NJ2"
	cOrdem := "0" 
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. XA_ALIAS = cAlias
			If XA_PROPRI <> "U"
				If RLock()
					dbDelete()
					dbUnLock()
				Endif
			EndIf
			dbSkip()
		EndDo
	EndIf
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		XA_ALIAS   := cAlias
		XA_ORDEM   := cOrdem
		XA_DESCRIC := "Principal"
		XA_PROPRI  := "S"
	dbUnLock()
	/*==============================================================================*/
Return( Nil )


/** {Protheus.doc} AjustaSXB
Função para compatibilizar o dicionario de consulta padrao da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSXB()
	Local cAlias := ""
	
	/*==============================================================================*/
	cAlias := "NJ2   "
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
	/*==============================================================================*/
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "1"
		XB_SEQ    := "01"
		XB_COLUNA := "DB"
		XB_DESCRI := "Tipo de Movimento"
		XB_CONTEM := "NJ2"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "2"
		XB_SEQ    := "01"
		XB_COLUNA := "01"
		XB_DESCRI := "Codigo"
		XB_CONTEM := ""
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "3"
		XB_SEQ    := "01"
		XB_COLUNA := "01"
		XB_DESCRI := "Cadastrar Novo"
		XB_CONTEM := "01"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "01"
		XB_DESCRI := "Codigo"
		XB_CONTEM := "NJ2_TIPRES"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "02"
		XB_DESCRI := "Descricao"
		XB_CONTEM := "NJ2_DESCRI"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "5"
		XB_SEQ    := "01"
		XB_COLUNA := "01"
		XB_DESCRI := ""
		XB_CONTEM := "NJ2->NJ2_TIPRES"
	dbUnLock()
	/*==============================================================================*/
Return( Nil )