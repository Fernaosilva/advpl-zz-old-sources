#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNN5()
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
cAlias := "NN5"
cOrdem := "0"
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. INDICE = cAlias
		IF PROPRI <> "U"
			If RLock()
				dbDelete()
				dbUnLock()
			ENDIF
		EndIf
		dbSkip()
	EndDo
EndIf
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NN5_FILIAL+NN5_CODOPG"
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
Local cAlias  := ""
Local cTabela := ""

/*==============================================================================*/
cAlias  := "NN5"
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
	X2_NOME    := "Ordem Financeira"
	X2_MODO    := "E"
	X2_MODOUN  := "E"
	X2_MODOEMP := "E"
	X2_UNICO   := "NN5_FILIAL+NN5_CODOPG"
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
	Local cUsadoChv:= ""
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
	cUsadochv  		:= X3_USADO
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
cAlias := "NN5"
cOrdem := "00" 
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. X3_ARQUIVO = cAlias
		IF X3_PROPRI <> "U"
			If RLock()
				dbDelete()
				dbUnLock()
			ENDIF
		EndIf
		dbSkip()
	EndDo
EndIf
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_FILIAL"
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
	X3_CAMPO   := "NN5_CODOPG"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Codigo"
	X3_DESCRIC := "Codigo da Ordem Financeira"
	X3_RELACAO := "GetSXENum('NN5','NN5_CODOPG')"
	X3_VALID   := "ExistChave('NN5')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_DATA"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Data"
	X3_DESCRIC := "Data da Ordem Financeira"
	X3_RELACAO := "dDataBase"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_TIPO"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Tipo"
	X3_DESCRIC := "Tipo da Ordem Financeira"
	X3_VALID   := "Pertence('12')"
	X3_CBOX    := "1=Recebimento;2=Pagamento"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_FORMA"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Forma"
	X3_DESCRIC := "Forma da Ordem Financeira"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('12')"
	X3_CBOX    := "1=Normal;2=Antecipada"
	X3_TRIGGER := "S"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoNao		//NAO USADO PARA AGORA
	X3_RESERV  := cReservNao		//NAO USADO PARA AGORA
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_CODCTR"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Contrato"
	X3_DESCRIC := "Codigo do Contrato"
	//X3_VALID   := "ExistCpo('NJR')"
	//X3_F3      := "NJR"
	X3_TRIGGER := "S"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_VISUAL  := "V"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_CODFIX"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Fixacao"
	X3_DESCRIC := "Codigo da Fixação"
	//X3_F3      := "NN8001"
	//X3_VALID   := "ExistCpo('NN8',M->NN5_CODCTR+M->NN5_CODFIX)"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_VISUAL  := "V"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_MOEDA"
	X3_TIPO    := "N"
	X3_TAMANHO := 2
	X3_DECIMAL := 0
	X3_PICTURE := "@E 99"
	X3_TITULO  := "Moeda"
	X3_DESCRIC := "Codigo da Moeda"
	X3_RELACAO := "1"
	X3_VALID   := "OGX010Moed(M->NN5_MOEDA)"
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
	X3_CAMPO   := "NN5_DTEXEC"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Dt.Exec."
	X3_DESCRIC := "Data de Execucao"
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
	X3_CAMPO   := "NN5_QTDFIN"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd. P/R"
	X3_DESCRIC := "Quantidade para P/R"
	X3_VALID   := "Positivo()"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
/*cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_QTDRES"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd. P/R Res"
	X3_DESCRIC := "Quantidade para P/R de Reservas"
	X3_VALID   := "Positivo()"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()*/
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_VLRUNI"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 6
	X3_PICTURE := "@E 999,999.999999"
	X3_TITULO  := "Vr.Fix.Unit."
	X3_DESCRIC := "Valor Unitario"
	X3_TRIGGER := "S"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := UsdVrUnOpc
	X3_RESERV  := ResVrUnOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_VRFIXT"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_TITULO  := "Vr.Fix.Total"
	X3_DESCRIC := "Vr. Fixado Total      "
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOBR
	X3_RESERV  := cReservOBR
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_FRETE"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_TITULO  := "Vr.Ref.Frete"
	X3_DESCRIC := "Vr. OP/OR Ref. Frete"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_SEGURO"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_TITULO  := "Vr.Ref.Segu."
	X3_DESCRIC := "Vr. OP/OR Ref. Seguro"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_DESPES"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_TITULO  := "Vr.Ref.Desp."
	X3_DESCRIC := "Vr. OP/OR Ref.Despesa"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_VLRTOT"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999,999,999.99"
	X3_TITULO  := "Val.Total"
	X3_DESCRIC := "Valor Total"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_PERJUR"
	X3_TIPO    := "N"
	X3_TAMANHO := 8
	X3_DECIMAL := 4
	X3_PICTURE := "@E 999.9999"
	X3_TITULO  := "% Juros"
	X3_DESCRIC := "Percentual de Juros"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoNAO
	X3_RESERV  := cReservNAO
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_STATUS"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Status"
	X3_DESCRIC := "Status da Ordem Financeira"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('123')"
	X3_CBOX    := "1=Programada;2=Parciamente Executada;3=Totalmente Executada"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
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
	X3_CAMPO   := "NN5_CONPAG"
	X3_TIPO    := TamSx3('E4_CODIGO')[3]
	X3_TAMANHO := TamSx3('E4_CODIGO')[1]
	X3_PICTURE := fGetMask('E4_CODIGO')
	X3_TITULO  := "Cond. Pagto"
	X3_DESCRIC := "Condicao de pagto"
	X3_VALID   := "ExistCpo('SE4')"
	X3_F3		:= "SE4"   
	X3_VISUAL  := "A"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr

dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_TPLIQ"		
	X3_TIPO    := 'C'
	X3_TAMANHO := 1
	X3_PICTURE := '@!'
	X3_TITULO  := "TP.Liquidacao"
	X3_DESCRIC := "Tp.Sel.Tits.P/Liquidação"
//	X3_CBOX	 := 'Vazio Util. Ate o chamado TUDBDE DE 01/2016, 1=Atual'
	X3_VALID   := "VAZIO() .OR. PERTEMCE('1')"
	X3_F3		:= ""   
	//X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC

dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_VRACRE"
	X3_TIPO    := TamSx3('E1_ACRESC')[3]
	X3_TAMANHO := TamSx3('E1_ACRESC')[1]
	X3_DECIMAL := TamSx3('E1_ACRESC')[2]
	X3_PICTURE := fGetMask('E1_ACRESC')
	X3_TITULO  := "Vr. Acresc.."
	X3_DESCRIC := "Vr. Acrescimo da OP/OR"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NN5_VRDECR"
	X3_TIPO    := TamSx3('E1_DECRESC')[3]
	X3_TAMANHO := TamSx3('E1_DECRESC')[1]
	X3_DECIMAL := TamSx3('E1_DECRESC')[2]
	X3_PICTURE := fGetMask('E1_DECRESC')
	X3_TITULO  := "Vr. Decresc."
	X3_DESCRIC := "Vr. Derescimo da OP/OR"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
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
cAlias := "NN5_"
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
	X7_CAMPO   := "NN5_QTDPAG"
	X7_SEQUENC := "001"
	X7_REGRA   := "M->(NN5_QTDPAG*NN5_VLRUNI)"
	X7_CDOMIN  := "NN5_VLRTOT"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NN5_QTDPAG"
	X7_SEQUENC := "001"
	X7_REGRA   := "M->(NN5_QTDPAG*NN5_VLRUNI)"
	X7_CDOMIN  := "NN5_VLRTOT"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NN5_CODFIX"
	X7_SEQUENC := "001"
	X7_REGRA   := "NN8->(NN8_VLRUNI)"
	X7_CDOMIN  := "NN5_VLRUNI"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
   	X7_ALIAS   := "NN8"
   	X7_ORDEM   := 1
   	X7_CHAVE   := "xFilial('NN8')+M->NN5_CODCTR+M->NN5_CODFIX"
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
cAlias := "NN5"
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

