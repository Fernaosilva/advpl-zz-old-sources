#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNKB()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL
/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Inovação - Agroindústria
@since: 	05/05/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSIX()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NKB"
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
	CHAVE     := "NKB_FILIAL+NKB_CTRCOM+NKB_SEQCDC+NKB_CTRVND+NKB_SEQCDV"
	DESCRICAO := "Cod+CtrC+Seq+CtrV+Seq"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKB_FILIAL+NKB_ENTLOC+NKB_LOJLOC"
	DESCRICAO := "Cod+CtrC+Entidade+Loja"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKB_FILIAL+NKB_CTRVND+NKB_SEQCDV"
	DESCRICAO := "Cod+CtrV+Seq"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
Return( Nil )

/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Bruna Rocio
@since: 	05/05/2015
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX2()
Local cAlias  := ""
Local cTabela := ""
Local cModo	:= "E" 
Local cModoUN := "E" 
Local cModoEMP:= "E" 

/*==============================================================================*/
cAlias  := "NKB"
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
/*==============================================================================*/
dbAppend()
	X2_CHAVE   := cAlias
	X2_ARQUIVO := cTabela
	X2_NOME    := "Relacionamento Cadência"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUN
	X2_MODOEMP := cModoEMP
	X2_UNICO   := "NKB_FILIAL+NKB_CTRCOM+NKB_SEQCDC+NKB_CTRVND+NKB_SEQCDV"
dbUnLock()
If lApagarMV
   	TCDelFile(cTabela)
EndIf
/*==============================================================================*/

Return( Nil )

/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Bruna Rocio
@since: 	05/05/2015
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
cAlias := "NKB"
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
	X3_CAMPO   := "NKB_FILIAL"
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
	X3_CAMPO   := "NKB_CTRCOM"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJR_CODCTR" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Ctr.Compra"
	X3_DESCRIC := "Codigo do Contrato Compra"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKB_SEQCDC"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Intervalo"
	X3_DESCRIC := "Intervalo de Cadência"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKB_DSCTRC"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJR_DESCRI" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Des.Compra"
	X3_DESCRIC := "Desc. Ctr. Compra"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_RELACAO := "POSICIONE('NJR', 1, XFILIAL('NJR')+M->NKB_CTRCOM, 'NJR_DESCRI')"
	X3_VISUAL  := "V"
	X3_CONTEXT := "V"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKB_CTRVND"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJR_CODCTR" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Ctr.Venda"
	X3_DESCRIC := "Codigo do Contrato Venda"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKB_SEQCDV"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Intervalo"
	X3_DESCRIC := "Intervalo de Cadência"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKB_DSCTRV"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJR_DESCRI" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Des.Venda"
	X3_DESCRIC := "Desc. Ctr. Venda"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_RELACAO := "POSICIONE('NJR', 1,xFILIAL('NJR')+M->NKB_CTRVND, 'NJR_DESCRI')"
	X3_VISUAL  := "V"
	X3_CONTEXT := "V"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKB_QTDADE"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PROPRI  := "S"
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Cad."
	X3_DESCRIC := "Quantidade Cadência"
	X3_VALID   := "Positivo()"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NKB_PRAZOC"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Prazo C"
	X3_DESCRIC := "Prazo Compra"
	X3_RELACAO := "dDataBase"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NKB_PRAZOV"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Prazo V"
	X3_DESCRIC := "Prazo Venda"
	X3_RELACAO := "dDataBase"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NKB_ENTLOC"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_CODENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Ent.Local"
	X3_DESCRIC := "Entidade Local"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NKB_LOJLOC"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_LOJENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Loj.Local"
	X3_DESCRIC := "Loja Local"
	X3_VALID   := "ExistCpo('NJ0',M->NKB_ENTDES+M->NKB_LOJDES)"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NKB_CODSAF"
	X3_TIPO    := "C"
	X3_TAMANHO := 15
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Safra"
	X3_DESCRIC := "Codigo da Safra"
	X3_F3      := "NJU"
	X3_VALID   := "ExistCpo('NJU')"
	X3_TRIGGER := "S"
	X3_VISUAL  := "V"
	X3_CONTEXT := "V"
	X3_RELACAO := "POSICIONE('NJR', 1,xFILIAL('NJR')+M->NKB_CTRVND, 'NJR_CODSAF')"
	X3_PROPRI  := "S"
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
	X3_CAMPO   := "NKB_CODPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "B1_COD" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Produto"
	X3_DESCRIC := "Codigo do Produto"
	X3_F3      := "SB1"
	X3_VALID   := "" 
	X3_VISUAL  := "V"
	X3_CONTEXT := "V" 
	X3_RELACAO := "POSICIONE('NJR', 1,xFILIAL('NJR')+M->NKB_CTRVND, 'NJR_CODPRO')"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "030"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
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


/** {Protheus.doc} AjustaSXA
Função para compatibilizar o dicionario de grupos dos campos da tabela

@param: 	Nil
@author: 	Bruna Rocio
@since: 	05/05/2015
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSXA()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NKB"
cOrdem := "0" 
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. XA_ALIAS = cAlias
		If XA_PROPRI  <> "U"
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
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Principal"
	XA_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )
