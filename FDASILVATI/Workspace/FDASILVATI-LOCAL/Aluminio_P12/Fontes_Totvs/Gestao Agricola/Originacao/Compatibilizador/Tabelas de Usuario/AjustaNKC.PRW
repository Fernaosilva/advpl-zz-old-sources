#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNKC()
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
cAlias := "NKC"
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

cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKC_FILIAL+NKC_CODCTR+NKC_ITEMFX+NKC_CODROM+NKC_ITEROM+NKC_ITEM"
	DESCRICAO := "Contrato+Fixacao+Romaneio+Item Roman.+Item Docto"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKC_FILIAL+NKC_CODCTR+NKC_CODROM+NKC_ITEROM+NKC_SERIE+NKC_DOCTO+DTOS(NKC_DATA)"
	DESCRICAO := "Contrato+Romaneio+Item Roman.+Serie+Nr. Docto+Dt. Docto+Dt. Docto"   
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKC_FILIAL+NKC_DOCTO+NKC_SERIE+NKC_FORCLI+NKC_LOJA+NKC_ITEM"
	DESCRICAO := "Nr. Docto+Serie+Forn.Cliente+Loja For/Cli+Item"   
	PROPRI    := "S"
	SHOWPESQ  := "S"
	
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
Local cAlias  := ""
Local cTabela := ""
Local cModo	:= "E"
Local cModoUN := "E"
Local cModoEMP:= "E"

/*==============================================================================*/
cAlias  := "NKC"
cTabela := cAlias+cGrupo+"0"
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
	X2_NOME    := "DOCTOS AJUSTE DIFS. NA FIXACAO"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUN
	X2_MODOEMP := cModoEMP
	X2_UNICO   := "NKC_FILIAL+NKC_CODCTR+NKC_ITEMFX+NKC_CODROM+NKC_ITEROM+NKC_ITEM"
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
	Local cUsadoKey  := ""
	Local cReservKey := ""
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
	cUsadoKey  		:= X3_USADO
	cReservKey 		:= X3_RESERV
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
cAlias := "NKC"
cOrdem := "00" 
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. X3_ARQUIVO = cAlias
		If .not. X3_PROPRI = "U"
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
	X3_CAMPO   := "NKC_FILIAL"
	X3_TIPO    := TamSx3('F1_FILIAL')[3]
	X3_TAMANHO := TamSx3('F1_FILIAL')[1]
	X3_DECIMAL := TamSx3('F1_FILIAL')[2]	
	X3_PICTURE := fGetMask('F1_FILIAL')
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
	X3_CAMPO   := "NKC_CODCTR"
	X3_TIPO    := TamSx3('NJR_CODCTR')[3]
	X3_TAMANHO := TamSx3('NJR_CODCTR')[1]
	X3_DECIMAL := TamSx3('NJR_CODCTR')[2]	
	X3_PICTURE := fGetMask('NJR_CODCTR')
	X3_TITULO  := "Contrato"
	X3_DESCRIC := "Codigo do Contrato"
	X3_F3      := "NJR"
	X3_VALID   := "ExistCpo('NJR')"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKC_ITEMFX"
	X3_TIPO    := TamSx3('NN8_ITEMFX')[3]
	X3_TAMANHO := TamSx3('NN8_ITEMFX')[1]
	X3_DECIMAL := TamSx3('NN8_ITEMFX')[2]	
	X3_PICTURE := fGetMask('NN8_ITEMFX')
	X3_TITULO  := "Fixação"
	X3_DESCRIC := "Fixação do Contrato"
	X3_F3      := "NN8"
	X3_VALID   := "ExistCpo('NN8',M->NKC_CODCTR+M->NKC_ITEMFX)"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKC_CODROM"
	X3_TIPO    := TamSx3('NJM_CODROM')[3]
	X3_TAMANHO := TamSx3('NJM_CODROM')[1]
	X3_DECIMAL := TamSx3('NJM_CODROM')[2]	
	X3_PICTURE := fGetMask('NJM_CODROM')
	X3_TITULO  := "Romaneio"
	X3_DESCRIC := "Romaneio"
//	X3_VALID   := "ExistCpo('NJI')"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKC_ITEROM"
	X3_TIPO    := TamSx3('NJM_ITEROM')[3]
	X3_TAMANHO := TamSx3('NJM_ITEROM')[1]
	X3_DECIMAL := TamSx3('NJM_ITEROM')[2]	
	X3_PICTURE := fGetMask('NJM_ITEROM')
	X3_TITULO  := "Item Roman."
	X3_DESCRIC := "Item do Romaneio"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKC_ITEM"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_DECIMAL := 0
	X3_PICTURE := "@!"
	X3_TITULO  := "Item"
	X3_DESCRIC := "Item Sequencial"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKC_PEDIDO" 
	X3_TIPO    := TamSx3('C5_NUM')[3]
	X3_TAMANHO := TamSx3('C5_NUM')[1]
	X3_DECIMAL := TamSx3('C5_NUM')[2]	
	X3_PICTURE := fGetMask('C5_NUM')
	X3_TITULO  := "Pedido"
	X3_DESCRIC := "Pedido de Venda ou Compra"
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
	X3_CAMPO   := "NKC_SERIE" 
	X3_TIPO    := TamSx3('F1_SERIE')[3]
	X3_TAMANHO := TamSx3('F1_SERIE')[1]
	X3_DECIMAL := TamSx3('F1_SERIE')[2]	
	X3_PICTURE := fGetMask('F1_SERIE')
	X3_TITULO  := "Serie"
	X3_DESCRIC := "Serie do Documento       "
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
	X3_CAMPO   := "NKC_DOCTO" 
	X3_TIPO    := TamSx3('F1_DOC')[3]
	X3_TAMANHO := TamSx3('F1_DOC')[1]
	X3_DECIMAL := TamSx3('F1_DOC')[2]	
	X3_PICTURE := fGetMask('F1_DOC')
	X3_TITULO  := "Nr. Docto"
	X3_DESCRIC := "Numero Documento"
	X3_GRPSXG	 :="018"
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
	X3_CAMPO   := "NKC_PREFIX" 
	X3_TIPO    := TamSx3('F1_PREFIXO')[3]
	X3_TAMANHO := TamSx3('F1_PREFIXO')[1]
	X3_DECIMAL := TamSx3('F1_PREFIXO')[2]	
	X3_PICTURE := fGetMask('F1_PREFIXO')
	X3_TITULO  := "Prefixo"
	X3_DESCRIC := "Prefixo"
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
	X3_CAMPO   := "NKC_FORMUL" 
	X3_TIPO    := TamSx3('F1_FORMUL')[3]
	X3_TAMANHO := TamSx3('F1_FORMUL')[1]
	X3_DECIMAL := TamSx3('F1_FORMUL')[2]	
	X3_PICTURE := fGetMask('F1_FORMUL')
	X3_TITULO  := "Form. Prop. "
	X3_DESCRIC := "Formulario Proprio"
	X3_VALID	 := 'Vazio().Or.Pertence("SN ")'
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
	X3_CAMPO   := "NKC_QTD"
	X3_TIPO    := TamSx3('D1_QUANT')[3]
	X3_TAMANHO := TamSx3('D1_QUANT')[1]
	X3_DECIMAL := TamSx3('D1_QUANT')[2]
	X3_PICTURE := fGetMask('D1_QUANT')
	X3_TITULO  := "Qtidade"
	X3_DESCRIC := "Qt. Documento"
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
	X3_CAMPO   := "NKC_VRUN"
	X3_TIPO    := TamSx3('D1_VUNIT')[3]
	X3_TAMANHO := TamSx3('D1_VUNIT')[1]
	X3_DECIMAL := TamSx3('D1_VUNIT')[2]
	X3_PICTURE := fGetMask('D1_VUNIT')
	X3_TITULO  := "Vr. Unitario"
	X3_DESCRIC := "Valor Unitario"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := UsdVrUnOpc
	X3_RESERV  := ResVrUnOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKC_VRTOT"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_TITULO  := "Vr.Total"
	X3_DESCRIC := "Valor Total              "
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
	X3_CAMPO   := "NKC_VRIMP"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_TITULO  := "Vr.Impostos "
	X3_DESCRIC := "Vr.Impostos "
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_VISUAL  := "V"
	X3_CONTEXT := "R"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKC_VRFIN"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_TITULO  := "Vr.Baixado"
	X3_DESCRIC := "Vr.do Tit. Em OP/OR"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_VISUAL  := "V"
	X3_CONTEXT := "R"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKC_DATA"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Dt. Docto"
	X3_DESCRIC := "Data do Docto"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKC_TPDOC" 
	X3_TIPO    := TamSx3('F1_TIPO')[3]
	X3_TAMANHO := TamSx3('F1_TIPO')[1]
	X3_PICTURE := fGetMask('F1_TIPO')
	X3_TITULO  := "Tp.Docto."
	X3_DESCRIC := "Tipo de Documento"
	X3_VALID	:= "Vazio().Or.Pertence('1/2')"
	X3_CBOX	 := '1=Nf. Entrada Compl.Prc;2=Nf. Saida Compl.Prc;'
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
	X3_CAMPO   := "NKC_FORCLI"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_TITULO  := "Forn.Cliente"
	X3_DESCRIC := "Fornecedor/Cliente"
	X3_PICTURE := '@!'
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R"
	X3_NIVEL   := 0
	X3_GRPSXG  := '001'
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	X3_ORTOGRA := "N"
	X3_IDXFLD  := "N"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKC_LOJA"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_TITULO  := "Loja For/Cli"
	X3_DESCRIC := "Loja Fornecedor/Cliente"
	X3_PICTURE := '@!'
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R"
	X3_NIVEL   := 0
	X3_GRPSXG  := '002'
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	X3_ORTOGRA := "N"
	X3_IDXFLD  := "N"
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
/*
cAlias := "NKC"
cOrdem := "0" 
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. XA_ALIAS = cAlias
		If RLock()
			dbDelete()
			dbUnLock()
		EndIf
		dbSkip()
	EndDo
EndIf
*/
/*==============================================================================*/
/*cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Principal"
	XA_PROPRI  := "S"
dbUnLock()
*/
/*==============================================================================*/

Return( Nil )


//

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


