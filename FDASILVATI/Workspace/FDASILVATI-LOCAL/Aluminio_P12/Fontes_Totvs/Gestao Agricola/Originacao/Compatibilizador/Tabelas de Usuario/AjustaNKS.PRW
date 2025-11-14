#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNKS()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Bruna Rocio
@since: 	21/11/2014
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSIX()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NKS"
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
	CHAVE     := "NKS_FILIAL+NKS_FECSER"
	DESCRICAO := "Sequencia"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKS_FILIAL+NKS_CODROM+NKS_ITEROM"
	DESCRICAO := "Romaneio+Item"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKS_FILIAL+NKS_CODDEV+NKS_LOJDEV"
	DESCRICAO := "Ent.Dev.+Loj.Dev."
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKS_FILIAL+NKS_DOCNUM+NKS_DOCSER+NKS_CLIENT+NKS_LOJA"
	DESCRICAO := "Doc+Serie+Cliente+Loja"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/





Return( Nil )


/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Bruna Rocio
@since: 	21/11/2014
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX2()
Local cAlias  := ""
Local cTabela := ""
Local cModo	:= "E"
Local cModoUN := "E"
Local cModoEMP:= "E"

/*==============================================================================*/
cAlias  := "NKS"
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
	X2_NOME    := "Fechamento Serviços"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUN
	X2_MODOEMP := cModoEMP
	X2_UNICO   := "NKS_FILIAL+NKS_FECSER"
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
@since: 	21/11/2014
@Uso: 		SIGAARM - Originação de Grãos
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
Locate for X3_CAMPO = "A1_DDD"
cUsadoOpc  := X3_USADO
cReservOpc := X3_RESERV

__SetX31Mode( .f. )

/*==============================================================================*/
cAlias := "NKS"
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
	X3_CAMPO   := "NKS_FILIAL"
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
	X3_CAMPO   := "NKS_FECSER"
	X3_TIPO    := "C"
	X3_TAMANHO := 8
	X3_PICTURE := "@!"
	X3_TITULO  := "Fech.Ser."
	X3_DESCRIC := "Número Fechamento Serviços"
	X3_RELACAO := "GetSXENum('NKS','NKS_FECSER')"
	X3_VALID   := "ExistChav('NKS',M->NKS_FECSER)"
	X3_VALID   := ""
	X3_TRIGGER := "S"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cUsadoKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKS_CODDEV"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_COD" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Dev."
	X3_DESCRIC := "Codigo da Entidade Devedora"
	X3_F3      := "NJ0"
	X3_BROWSE  := "S"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "001"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cUsadoOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKS_NOMDEV"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NOME" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Nome"
	X3_DESCRIC := "Nome da Entidade"
	X3_RELACAO := "If (Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NKS->NKS_CODDEV+NKS->NKS_LOJDEV,'NJ0_NOME'))"
	X3_INIBRW  := "Posicione('NJ0',1,xFilial('NJ0')+NKS->NKS_CODDEV+NKS->NKS_LOJDEV,'NJ0_NOME')"
	X3_VISUAL  := "V"
	X3_CONTEXT := "V"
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
	X3_CAMPO   := "NKS_LOJDEV"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_LOJA" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Loj.Dev."
	X3_DESCRIC := "Loja da Entidade Devedora"
	X3_VALID   := "ExistCpo('NJ0',FwFldGet('NKS_CODDEV')+FwFldGet('NKS_LOJDEV'))"
	X3_TRIGGER := "S"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "002"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cUsadoOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKS_NLJDEV"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NREDUZ" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "N. Loja"
	X3_DESCRIC := "Nome da Loja da Entidade"
	X3_RELACAO := "If (Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NKS->NKS_CODDEV+NKS->NKS_LOJDEV,'NJ0_NOMLOJ'))"
	X3_INIBRW  := "Posicione('NJ0',1,xFilial('NJ0')+NKS->NKS_CODDEV+NKS->NKS_LOJDEV,'NJ0_NOMLOJ')"
	X3_VISUAL  := "V"
	X3_CONTEXT := "V"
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
	X3_CAMPO   := "NKS_DOCEMI"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Dt.Fechto"
	X3_DESCRIC := "Data Fechamento"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKS_STATUS"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Status"
	X3_DESCRIC := "Status do Fechamento"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('123')"
	X3_CBOX    := "1=Gerado;2=Cancelado;3=Vinculado" 
	X3_VISUAL  := 'V'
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
	X3_CAMPO   := "NKS_VALSER"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Val. Serviço"
	X3_DESCRIC := "Valor Serviço"
	X3_BROWSE  := "S"
	X3_FOLDER  := "2"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKS_QTDRET"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Reten."
	X3_DESCRIC := "Quantidade Retenção"
	X3_VISUAL  := "A"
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
	X3_CAMPO   := "NKS_DOCSER" 
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Serie"
	X3_DESCRIC := "Serie do Documento Fiscal"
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
	X3_CAMPO   := "NKS_DOCNUM" 
	X3_TIPO    := "C"
	X3_TAMANHO := 9
	X3_TITULO  := "Documento"
	X3_DESCRIC := "Numero do Documento Fiscal"
	X3_GRPSXG	 :="018"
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
	X3_CAMPO   := "NKS_PEDIDO"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Pedido"
	X3_DESCRIC := "Codigo do Pedido de Venda"
	X3_BROWSE  := "S"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NKS_CLIENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_COD" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cliente"
	X3_DESCRIC := "Codigo do Cliente"
	X3_BROWSE  := "N"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "001"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cUsadoOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKS_LOJA"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_LOJA" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Loja"
	X3_DESCRIC := "Loja do Cliente"
	X3_TRIGGER := "S"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "002"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cUsadoOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKS_TPFORM"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Form.Prop."
	X3_DESCRIC := "Tipo do Formulario"
	X3_RELACAO := "'1'"
	X3_CBOX    := "1=Sim;2=Nao"
	X3_VALID   := "Pertence('12')"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoNao
	X3_RESERV  := cReservNao
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKS_CODROM"
	X3_TIPO    := "C"
	X3_TAMANHO := 10
	X3_PICTURE := "@!"
	X3_TITULO  := "Romaneio"
	X3_DESCRIC := "Codigo do Romaneio Retorno Retenção"
	X3_VALID   := "ExistCpo('NJJ')"
	X3_F3      := "NJJ"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cUsadoOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKS_ITEROM"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_PICTURE := "@!"
	X3_TITULO  := "Seq.Rom."
	X3_DESCRIC := "Item de Sequencia"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cUsadoOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKS_TES" 
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "TES"
	X3_DESCRIC := "Cod. TES p/ Mov. Estoque"
	X3_F3      := "SF4"
	X3_VALID   := "Vazio().Or.ExistCpo('SF4')"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NKS_OBSNF"
	X3_TIPO    := "C"
	X3_TAMANHO := 128
	X3_TITULO  := "Obs.NF"
	X3_DESCRIC := "Observação NF"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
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
cAlias := "NKS_"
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
	X7_CAMPO   := "NKS_CODDEV"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NKS_NOMDEV"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+M->NKS_CODDEV+M->NKS_LOJDEV"
	X7_CONDIC  := ".Not.Empty(M->NKS_LOJDEV)"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKS_CODDEV"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NKS_NLJDEV"
	X7_CONDIC  := ".Not.Empty(M->NKS_LOJDEV)"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKS_LOJDEV"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NKS_NOMDEV"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+M->NKS_CODDEV+M->NKS_LOJDEV"
	X7_CONDIC  := ".Not.Empty(M->NKS_LOJDEV)"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKS_LOJDEV"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NKS_NLJDEV"
	X7_CONDIC  := ".Not.Empty(M->NKS_LOJDEV)"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/



Return( Nil )