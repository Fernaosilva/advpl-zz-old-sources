#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNNY()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL
/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSIX()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NNY"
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
	CHAVE     := "NNY_FILIAL+NNY_CODCTR+NNY_ITEM"
	DESCRICAO := "Codigo+Intervalo"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NNY_FILIAL+NNY_CODCTR+NNY_TIPENT"
	DESCRICAO := "Codigo+TipoEntrega"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX2()
Local cAlias  := ""
Local cTabela := ""
Local cModo	:= "E"
Local cModoUN := "E"
Local cModoEMP:= "E"

/*==============================================================================*/
cAlias  := "NNY"
cTabela := cAlias + cGrupo + "0"
dbGoTop()
If dbSeek(cAlias)
	cModo   := X2_MODO
	cModoUN := X2_MODOUN
	cModoEMP:= X2_MODOEMP

	If RLock()
		dbDelete()
		dbUnLock()
	EndIf
EndIf
dbAppend()
	X2_CHAVE   := cAlias
	X2_ARQUIVO := cTabela
	X2_NOME    := "Cadências do Contrato"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUN
	X2_MODOEMP := cModoEMP
	X2_UNICO   := "NNY_FILIAL+NNY_CODCTR+NNY_ITEM"
dbUnLock()
If lApagarMV
   	TCDelFile(cTabela)
EndIf
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX3()
Local cUsadoNao  := ""
Local cReservNao := ""
Local cUsadoKey  := ""
Local cReservKey := ""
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
cAlias := "NNY"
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
	X3_CAMPO   := "NNY_FILIAL"
	X3_TIPO    := "C"
	X3_PROPRI  := "S"
	X3_TAMANHO := FwSizeFilial()
	X3_TITULO  := "Filial"
	X3_DESCRIC := "Filial"
	X3_GRPSXG  := "033"
	X3_USADO   := cUsadoNao
	X3_RESERV  := cReservNao
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNY_CODCTR"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Codigo"
	X3_DESCRIC := "Codigo do Contrato"
	X3_F3      := "NJR"
	X3_VALID   := "OGA330VLD()"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNY_ITEM"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Intervalo"
	X3_DESCRIC := "Intervalo de Cadência"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNY_DATINI"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Dt.Inicial"
	X3_DESCRIC := "Data da Inicial"
	X3_RELACAO := "dDataBase"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNY_DATFIM"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Dt.Final"
	X3_DESCRIC := "Data Final"
	X3_RELACAO := "dDataBase"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNY_QTDINT"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PROPRI  := "S"
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd. Int."
	X3_DESCRIC := "Quantidade do Intevalo"
	X3_VALID   := "Positivo()"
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
	X3_CAMPO   := "NNY_ENTREG"
	X3_TIPO    := "C"
	X3_PROPRI  := "S"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Entregue"
	X3_DESCRIC := "Produto ja Entregue"
	X3_RELACAO := "'N'"
	X3_VALID   := "Pertence('NS')"
	X3_CBOX    := "N=Nao;S=Sim"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNY_ENTORI"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_CODENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Ent.ORIGEM"
	X3_DESCRIC := "Entidade de Origem"
	X3_F3      := "NJ0"
	X3_BROWSE  := "N"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "001"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNY_LOJORI"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_LOJENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Loj.Origem"
	X3_DESCRIC := "Loja de Origem"
	X3_VALID   := "ExistCpo('NJ0',FwFldGet('NNY_ENTORI')+FwFldGet('NNY_LOJORI'))"
	X3_TRIGGER := "S"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "002"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNY_ENTDES"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_CODENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Ent.Destino"
	X3_DESCRIC := "Entidade de Destino"
	X3_F3      := "NJ0"
	X3_BROWSE  := "N"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "001"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNY_LOJDES"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_LOJENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Loj.Destino"
	X3_DESCRIC := "Loja de Destino"
	X3_VALID   := "ExistCpo('NJ0',FwFldGet('NNY_ENTDES')+FwFldGet('NNY_LOJDES'))"
	X3_TRIGGER := "S"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "002"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNY_TIPENT"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Tipo Controle"
	X3_DESCRIC := "Tipo Controle Romaneio"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_CBOX    := "0=Físico;1=Terceiros"
	X3_VALID   := "Pertence('01')"
	X3_RELACAO := "0"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc	
dbUnLock()
/*==============================================================================*/

/*==============================================================================*/
TcInternal( 25, "CLOB" )
X31UpdTable( cAlias )
If __GetX31Error()
	Alert( __GetX31Trace() )
EndIf
TcInternal( 25, "OFF" )
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSXA
Função para compatibilizar o dicionario de grupos dos campos da tabela

@param: 	Nil
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSXA()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NNY"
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
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSXB()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NNY   "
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
	XB_ALIAS  := cAlias
	XB_TIPO   := "1"
	XB_SEQ    := "01"
	XB_COLUNA := "DB"
	XB_DESCRI := "Cadencias do Contrato"
	XB_CONTEM := "NNY"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo+Intervalo"
	XB_CONTEM := ""
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo"
	XB_CONTEM := "NNY_CODCTR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := "Intervalo"
	XB_CONTEM := "NNY_ITEM"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "03"
	XB_DESCRI := "Dat. Ini."
	XB_CONTEM := "NNY_DATINI"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "04"
	XB_DESCRI := "Dat. Fin."
	XB_CONTEM := "NNY_DATFIM"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "05"
	XB_DESCRI := "Quantidade"
	XB_CONTEM := "NNY_QTDINT"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Intervalo"
	XB_CONTEM := "NNY->NNY_ITEM"
dbUnLock()
/*==============================================================================*/

Return( Nil )