#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNN8()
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
cAlias := "NN8"
cOrdem := "0"
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. INDICE = cAlias
		If RLock()
			dbDelete()
			dbUnLock()
		EndIf
		dbSkip()
	EndDo
EndIf
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NN8_FILIAL+NN8_CODCTR+NN8_ITEMFX"
	DESCRICAO := "Codigo+Item"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NN8_FILIAL+NN8_CODCTR+NN8_TIPOFX+NN8_ITEMFX"
	DESCRICAO := "Codigo+Tipo Fix.+Item"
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
cAlias  := "NN8"
cTabela := cAlias + cGrupo + "0"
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
	X2_NOME    := "Fixação do Contrato"
	X2_MODO    := "E"
	X2_MODOUN  := "E"
	X2_MODOEMP := "E"
	X2_UNICO   := "NN8_FILIAL+NN8_CODCTR+NN8_ITEMFX"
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
	Local cUsadoChv	 := ""
	Local cReservChv := ""
	Local cUsadoObr  := ""
	Local cReservObr := ""
	Local cUsadoOpc  := ""
	Local cReservOpc := ""
    Local UsdVrUnObr := ""
    Local ResVrUnObr := ""
    Local UsdVrUnOpc := ""
    Local ResVrUnOpc := ""	
	Local cAlias     := ""
	Local cOrdem     := ""

	Locate for X3_CAMPO = "A1_FILIAL"
	cUsadoNao  		:= X3_USADO
	cReservNao 		:= X3_RESERV
	Locate for X3_CAMPO = "A1_COD"
	cUsadochv 		:= X3_USADO
	cReservchv 		:= X3_RESERV
	Locate for X3_CAMPO = "A1_NOME"
	cUsadoObr  		:= X3_USADO
	cReservObr 		:= X3_RESERV
	Locate for X3_CAMPO = "A1_BAIRRO"
	cUsadoOpc  		:= X3_USADO
	cReservOpc 		:= X3_RESERV
    Locate for X3_CAMPO = "D1_VUNIT"   // utilizado para vrs. unitarios Obrigatorios Permite alterar tamanho decimal
    UsdVrUnObr  	:= X3_USADO
	ResVrUnObr 		:= X3_RESERV
    Locate for X3_CAMPO = "B1_PRV1"   // utilizado para vrs. unitarios Opcionais Permite alterar tamanho e decimal
    UsdVrUnOpc  	:= X3_USADO
	ResVrUnOpc 		:= X3_RESERV	

__SetX31Mode( .f. )

/*==============================================================================*/
cAlias := "NN8"
cOrdem := "00" 
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. X3_ARQUIVO = cAlias
		IF X3_PROPRI <> "U"
			If RLock()
				dbDelete()
				dbUnLock()
			EndIF
		EndIf
		dbSkip()
	EndDo
EndIf
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_FILIAL"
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
	X3_CAMPO   := "NN8_CODCTR"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Contrato"
	X3_DESCRIC := "Codigo do Contrato"
	X3_F3      := "NJR"
	X3_VALID   := "ExistCpo('NJR')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "0"
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_ITEMFX"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Fixacao"
	X3_DESCRIC := "Item de Fixacao"
	X3_VALID   := "ExistChav('NN8',M->NN8_CODCTR+M->NN8_ITEMFX)"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "0"
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_TIPOFX"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Tipo Fix."
	X3_DESCRIC := "Tipo da Fixação"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('01')"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_CBOX    := "0=Prevista;1=Firme"
	X3_FOLDER  := "0"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_STATUS"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Status"
	X3_DESCRIC := "Status da Fixação"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('0123')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_CBOX    := "0=Prevista;1=Aberta;2=Parcial;3=Fechada"
	X3_FOLDER  := "0"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_DATA"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Data"
	X3_DESCRIC := "Data da Fixação"
	X3_RELACAO := "dDataBase"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "0"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_DATINI"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Dt.Ini.Ent."
	X3_DESCRIC := "Data Inicio Entrega"
	X3_RELACAO := " "
	X3_VISUAL  := " "
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "0"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_DATFIN"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Dt.Fin.Ent."
	X3_DESCRIC := "Data Final Entrega"
	X3_RELACAO := " "
	X3_VISUAL  := " "
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "0"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_QTDFIX"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd. Fixada"
	X3_DESCRIC := "Quantidade Fixada"
	X3_VALID   := "Positivo()"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "0"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_QTDENT"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Entregue"
	X3_DESCRIC := "Qtde Entregue da Fixacao"
	X3_VALID   := "Positivo()"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "V"
	X3_FOLDER  := "0"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_QTENAF"
	X3_TIPO    := 'N'
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Ent. a Fixar"
	X3_DESCRIC := "QT. Entrega a Fixar"
	x3_RELACAO := 'Og430IniEV()'
	X3_VALID   := "Positivo()"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "V"
	X3_CONTEXT := "V"
	X3_FOLDER  := "0"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_QTDRES"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd. Reservada"
	X3_DESCRIC := "Quantidade Reservada"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoNao
	X3_RESERV  := cReservNao
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_CODIDX"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Indice"
	X3_DESCRIC := "Indice de Mercado"
	X3_VALID   := "ExistCpo('NK0')"
	X3_F3      := "NK0"
	X3_WHEN    := "INCLUI"
	X3_TRIGGER := "S"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "0"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_MOEDA"
	X3_TIPO    := "N"
	X3_TAMANHO := 2
	X3_DECIMAL := 0
	X3_PICTURE := "@E 99"
	X3_TITULO  := "Moeda"
	X3_DESCRIC := "Codigo da Moeda"
	X3_RELACAO := "1"
	X3_VALID   := "OGX010Moed(M->NN8_MOEDA)"
	X3_WHEN    := "Empty(FwFldGet('NN8_CODIDX'))"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "0"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_TXMOED"
	X3_TIPO    := "N"
	X3_TAMANHO := 10
	X3_DECIMAL := 6
	X3_PICTURE := "@E 999.999999"
	X3_TITULO  := "Tx. Moeda"
	X3_DESCRIC := "Taxa da Moeda"
	X3_WHEN    := "Empty(FwFldGet('NN8_CODIDX')).And.FwFldGet('NN8_MOEDA')<>1"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "0"
	X3_USADO   := UsdVrUnOpc
	X3_RESERV  := ResVrUnOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_VLRUNI"
	X3_TIPO    := TamSx3('D1_VUNIT')[3]
	X3_TAMANHO := TamSx3('D1_VUNIT')[1]
	X3_DECIMAL := TamSx3('D1_VUNIT')[2]
	X3_PICTURE := fGetMask('D1_VUNIT')	
	X3_TITULO  := "Vlr. Unit."
	X3_DESCRIC := "Valor Unit. na Moeda 1"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "0"
	X3_USADO   := UsdVrUnOpc
	X3_RESERV  := ResVrUnOpc
	dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_VALUNI"
	X3_TIPO    := TamSx3('D1_VUNIT')[3]
	X3_TAMANHO := TamSx3('D1_VUNIT')[1]
	X3_DECIMAL := TamSx3('D1_VUNIT')[2]
	X3_PICTURE := fGetMask('D1_VUNIT')	
	X3_TITULO  := "Val. Unit."
	X3_DESCRIC := "Valor Unitario da Fixacao"
	X3_BROWSE  := "S"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_FOLDER  := "0"
	X3_USADO   := UsdVrUnOpc
	X3_RESERV  := ResVrUnOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_VLRTOT"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Vlr. Total"
	X3_DESCRIC := "Valor Total na Moeda 1"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "0"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_VLRLQT"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]	
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]	
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_TITULO  := "Vlr.Lq.Total"
	X3_DESCRIC := "Vr. Liq. S/Impostos Moeda 1"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "0"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_VALTOT"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Val. Total"
	X3_DESCRIC := "Total da Fixação"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_FOLDER  := "0"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := 'NN8_VALLQT'
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]	
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]	
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_TITULO  := "Total Fix.Lq"	
	X3_DESCRIC := "Total Fix. Liq.S/Imposto'
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "0"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_VLENT"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Val. Tot. Ent"
	X3_DESCRIC := "Valor Total Entregue"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_FOLDER  := "0"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_VLRLIQ"
	X3_TIPO    := TamSx3('D1_VUNIT')[3]
	X3_TAMANHO := TamSx3('D1_VUNIT')[1]
	X3_DECIMAL := TamSx3('D1_VUNIT')[2]
	X3_PICTURE := fGetMask('D1_VUNIT')	
	X3_TITULO  := "Vlr. Liqu."
	X3_DESCRIC := "Valor Liquido na Moeda 1"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "0"
	X3_USADO   := UsdVrUnOpc
	X3_RESERV  := ResVrUnOpc
	dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_VALLIQ"
	X3_TIPO    := TamSx3('D1_VUNIT')[3]
	X3_TAMANHO := TamSx3('D1_VUNIT')[1]
	X3_DECIMAL := TamSx3('D1_VUNIT')[2]
	X3_PICTURE := fGetMask('D1_VUNIT')	
	X3_TITULO  := "Val. Liqu."
	X3_DESCRIC := "Valor Liquido da Fixação"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "0"
	X3_USADO   := UsdVrUnOpc
	X3_RESERV  := ResVrUnOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_QTDFIN"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd. Financ."
	X3_DESCRIC := "Quantidade Financeira"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_VISUAL  := "V"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_VLRFIN"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Vr.Fxd.OP/OR""
	X3_DESCRIC := "Vr. Fxdo em OP/OR"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_VISUAL  := "V"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_FREFIN"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]	
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]	
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]	
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_TITULO  := "Fre.Em.OP/OR"
	X3_DESCRIC := "Vr. Frete em OP/OR       "
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_VISUAL  := "V"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_SEGFIN"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]	
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]	
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]	
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_TITULO  := "Seg.Em.OP/OR"
	X3_DESCRIC := "Vr. Seguro em OP/OR       "
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_VISUAL  := "V"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_DSPFIN"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]	
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]	
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]	
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_TITULO  := "DSP.Em.OP/OR"
	X3_DESCRIC := "Vr. Despesa em OP/OR     "
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_VISUAL  := "V"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN8_DTPAGTO"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "DT.Pagto.Prv"
	X3_DESCRIC := "DT. Prevista para Pagto."
	X3_RELACAO := "dDataBase"
	X3_VISUAL  := "A"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "0"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cUsadoOPC
dbUnLock()
/*==============================================================================*/
TcInternal( 25, "CLOB" )
X31UpdTable( cAlias )
If __GetX31Error()
	Alert( __GetX31Trace() )
EndIf
TcInternal( 25, "OFF" )
/*==============================================================================*/

Return( .t. )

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
cAlias := "NN8_"
dbGoTop()
While .Not. Eof()
	If cAlias = Substr( X7_CAMPO, 1, 4 )
		If X7_PROPRI <> "U"
			If RLock()
				dbDelete()
				dbUnLock()
			EndIF
		EndIf
	EndIf
	dbSkip()
EndDo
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
cAlias := "NN8"
cOrdem := "0" 
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. XA_ALIAS = cAlias
		If XA_PROPRI <> "U"
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
		EndIf
		dbSkip()
	EndDo
EndIf
/*==============================================================================
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Principal"
	XA_PROPRI  := "S"
dbUnLock()
/*==============================================================================
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Valores"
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
cAlias := "NN8   "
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
	XB_DESCRI := "Fixacoes do Contrato"
	XB_CONTEM := "NN8"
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
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Contrato"
	XB_CONTEM := "NN8_CODCTR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := "Fixacao"
	XB_CONTEM := "NN8_ITEMFX"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Fixacao"
	XB_CONTEM := "NN8->NN8_ITEMFX"
dbUnLock()
/*==============================================================================*/

/*==============================================================================*/
cAlias := "NN8001"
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
	XB_DESCRI := "Fixacoes do Contrato"
	XB_CONTEM := "NN8"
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
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Contrato"
	XB_CONTEM := "NN8_CODCTR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := "Fixacao"
	XB_CONTEM := "NN8_ITEMFX"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "03"
	XB_DESCRI := "Qtd.Fix."
	XB_CONTEM := "NN8_QTDFIX"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "07"
	XB_DESCRI := "Qtd.Ent."
	XB_CONTEM := "NN8_QTDENT"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Fixacao"
	XB_CONTEM := "NN8->NN8_ITEMFX"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "6"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := ""
	XB_CONTEM := "NN8->NN8_CODCTR=FwFldGet('NN5_CODCTR')"
dbUnLock()
/*==============================================================================*/

Return( Nil )



Static Function fgetMask(cCampo)

	Local aAreaAtu	:= GetArea()
	Local aAreaSX3 	:= SX3->(GetArea())

	Local cPicture	:= ''

	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))
	IF SX3->(dbSeek( cCampo ))
		cPicture := X3_PICTURE
	EndIF

	RestArea( aAreaSX3 )
	RestArea( aAreaAtu )

Return( cPicture )
