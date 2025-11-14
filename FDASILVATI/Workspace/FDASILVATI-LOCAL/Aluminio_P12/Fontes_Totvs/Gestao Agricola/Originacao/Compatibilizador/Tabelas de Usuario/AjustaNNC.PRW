#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNNC()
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
cAlias := "NNC"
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
	CHAVE     := "NNC_FILIAL+NNC_CODCTR+NNC_ITEMFX+NNC_CODROM+NNC_ITEROM"
	DESCRICAO := "Contrato+Fixacao+Romaneio+Item Roman."
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NNC_FILIAL+NNC_CODCTR+NNC_CODROM+NNC_ITEROM"     
	DESCRICAO := "Contrato+Romaneio+Item Roman.+Fixacao"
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
Local cModo	:= "E"
Local cModoUN := "E"
Local cModoEMP:= "E"

/*==============================================================================*/
cAlias  := "NNC"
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
	X2_NOME    := "Fixação x Entregas"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUN
	X2_MODOEMP := cModoEMP
	X2_UNICO   := "NNC_FILIAL+NNC_CODCTR+NNC_ITEMFX+NNC_CODROM+NNC_ITEROM"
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
cAlias := "NNC"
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
	X3_CAMPO   := "NNC_FILIAL"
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
	X3_CAMPO   := "NNC_CODCTR"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Contrato"
	X3_DESCRIC := "Codigo do Contrato"
	X3_F3      := "NJR"
	X3_VALID   := "ExistCpo('NJR')"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNC_ITEMFX"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Fixação"
	X3_DESCRIC := "Fixação do Contrato"
	X3_F3      := "NN8"
	X3_VALID   := "ExistCpo('NN8',M->NNC_CODCTR+M->NNC_ITEMFX)"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNC_CODROM"
	X3_TIPO    := "C"
	X3_TAMANHO := 10
	X3_PICTURE := "@!"
	X3_TITULO  := "Romaneio"
	X3_DESCRIC := "Romaneio"
	X3_VALID   := "ExistCpo('NJI')"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO	:= cAlias
	X3_ORDEM  	:= cOrdem
	X3_CAMPO  	:= "NNC_ITEROM"
	X3_TIPO   	:= TamSx3('NJM_ITEROM')[3]
	X3_TAMANHO	:= TamSx3('NJM_ITEROM')[1]
	X3_DECIMAL	:= TamSx3('NJM_ITEROM')[2]
	X3_PICTURE	:=  fGetMask('NJM_ITEROM')
	X3_TITULO	:= "Item Roman."
	X3_DESCRIC	:= "Item do Romaneio"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)		
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNC_QTDENT"
	X3_TIPO    := TamSx3('D1_QUANT')[3]
	X3_TAMANHO := TamSx3('D1_QUANT')[1]
	X3_DECIMAL := TamSx3('D1_QUANT')[2]
	X3_PICTURE := fGetMask('D1_QUANT')
	X3_TITULO  := "Qtd.Entregue"
	X3_DESCRIC := "Quantidade Entr."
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
	X3_CAMPO   := "NNC_QTDRES"
	X3_TIPO    := TamSx3('D1_QUANT')[3]
	X3_TAMANHO := TamSx3('D1_QUANT')[1]
	X3_DECIMAL := TamSx3('D1_QUANT')[2]
	X3_PICTURE := fGetMask('D1_QUANT')
	X3_TITULO  := "Qtd. Reser."
	X3_DESCRIC := "Quantidade Reservada"
	X3_VISUAL  := "V"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoNAO
	X3_RESERV  := cReservNAO
dbUnLock()
/*==============================================================================*/

cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNC_NUMDOC"
	X3_TIPO    := TamSx3('F1_DOC')[3]
	X3_TAMANHO := TamSx3('F1_DOC')[1]
	X3_DECIMAL := TamSx3('F1_DOC')[2]	
	X3_PICTURE := fGetMask('F1_DOC')
	X3_TITULO  := "Docto"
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
	X3_CAMPO   := "NNC_SERDOC" 
	X3_TIPO    := TamSx3('F1_SERIE')[3]
	X3_TAMANHO := TamSx3('F1_SERIE')[1]
	X3_DECIMAL := TamSx3('F1_SERIE')[2]	
	X3_PICTURE := fGetMask('F1_SERIE')
	X3_TITULO  := "Serie"
	X3_DESCRIC := "Serie NF Romaneio"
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
	X3_CAMPO   := "NNC_FORMUL"
	X3_TIPO    := TamSx3('F1_FORMUL')[3]
	X3_TAMANHO := TamSx3('F1_FORMUL')[1]
	X3_DECIMAL := TamSx3('F1_FORMUL')[2]	
	X3_PICTURE := fGetMask('F1_FORMUL')
	X3_TITULO  := "Form. Prop. "
	X3_DESCRIC := "Formulario Proprio"
	X3_VALID	 := 'Vazio().Or.Pertence("SN ")'
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNC_DOCVUN"
	X3_TIPO    := TamSx3('D1_VUNIT')[3]
	X3_TAMANHO := TamSx3('D1_VUNIT')[1]
	X3_DECIMAL := TamSx3('D1_VUNIT')[2]
	X3_PICTURE := fGetMask('D1_VUNIT')
	X3_TITULO  := "Vr.Un.Doc"
	X3_DESCRIC := "Vr. Unit. Nota Fiscal    "
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_USADO   := UsdVrUnOpc
	X3_RESERV  := ResVrUnOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNC_VLENT"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_TITULO  := "Val. Tot. Ent"
	X3_DESCRIC := "Valor Total Entregue"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNC_VLIMPE"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Vr.Imp.Entr."
	X3_DESCRIC :=  "Vr. Imposto na Entrega"	
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNC_QTDFIX"
	X3_TIPO    := TamSx3('D1_QUANT')[3]
	X3_TAMANHO := TamSx3('D1_QUANT')[1]
	X3_DECIMAL := TamSx3('D1_QUANT')[2]
	X3_PICTURE := fGetMask('D1_QUANT')
	X3_TITULO  := "Qtd. Fix."
	X3_DESCRIC := "Quantidade Fixada"
	X3_VISUAL  := "V"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNC_VLFIXB"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Vlr. Fix."
	X3_DESCRIC := "Valor ref. a fixação"
	X3_VISUAL  := "V"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := 'NNC_VRENPF'	
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Vr/Ent.Parc."
	X3_DESCRIC :=  "Vr. Entrega usado na fixacao"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNC_VLIMPF"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Vr.Imp.Parc."
	X3_DESCRIC :=  "Vr. Imp. Considerado"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNC_VLNFFR"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Vr. Frete"
	X3_DESCRIC :=  "Vr. Frete Docto"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNC_VLNFSE"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Vr. Seguro"
	X3_DESCRIC :=  "Vr. Seguro Docto"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNC_VLNFDA"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Vr. D.Acess."
	X3_DESCRIC :=  "Vr. Desp. Acessorias"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNC_VLFRET"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Vr.Fret.Fix."
	X3_DESCRIC :=  "Vr.Frete Qt.Fixada"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNC_VLSEGU"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Vr.Segur.Fix"
	X3_DESCRIC :=  "Vr. Seguro Qt.Fixada"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNC_VLDESP"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Vr.Despe.Fix"
	X3_DESCRIC :=  "Vr. D.Aces.Qt.fixada"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/

cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNC_VLCMPL"
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Vr.Complem."
	X3_DESCRIC := "Vr. Complementado      "	
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := 'NNC_VLIMPC'
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Vr.Imp.Cmpl."
	X3_DESCRIC := "Vr. Imposto Complemento"	
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := 'NNC_VLFBAJ'
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Vr.Fix.Ajus."
	X3_DESCRIC := "Vr. Fix.Bruto Ajustado"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := 'NNC_VRFIN'
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Vr.Fix.Liqd."
	X3_DESCRIC := "Vr.Fixado  Em OP/OR"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := 'NNC_FREFIN'
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Frete Liqd."
	X3_DESCRIC := "Vr. Frete Em OP/OR "
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := 'NNC_SEGFIN'
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Seguro Liqd."
	X3_DESCRIC := "Vr. Seguro Em OP/OR "
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := 'NNC_DSPFIN'
	X3_TIPO    := TamSx3('D1_TOTAL')[3]
	X3_TAMANHO := TamSx3('D1_TOTAL')[1]
	X3_DECIMAL := TamSx3('D1_TOTAL')[2]
	X3_PICTURE := fGetMask('D1_TOTAL')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Despes/Liqd."
	X3_DESCRIC := "Vr. Seguro Em OP/OR "
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := 'NNC_DECFIN'
	X3_TIPO    := TamSx3('E1_DECRESC')[3]
	X3_TAMANHO := TamSx3('E1_DECRESC')[1]
	X3_DECIMAL := TamSx3('E1_DECRESC')[2]
	X3_PICTURE := fGetMask('E1_DECRESC')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Decres. Fin."
	X3_DESCRIC := "Decrescimo Financeiro"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := 'NNC_ACRFIN'
	X3_TIPO    := TamSx3('E1_ACRESC')[3]
	X3_TAMANHO := TamSx3('E1_ACRESC')[1]
	X3_DECIMAL := TamSx3('E1_ACRESC')[2]
	X3_PICTURE := fGetMask('E1_ACRESC')
	X3_CONTEXT := 'R'
	X3_TITULO  := "Acresc. Fin."
	X3_DESCRIC := "Acrescimo Financeiro"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := 'NNC_STATUS'
	X3_TIPO    := 'C'
	X3_TAMANHO := 1
	X3_DECIMAL := 0
	X3_PICTURE := '@!'
	X3_CONTEXT := 'R'
	X3_TITULO  := "Status Fiscal"
	X3_DESCRIC := "Status Fiscal"
	X3_CBOX	   := "#OG430STAT(nil,3)" //Retorna a lista de possiveis status
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoNAO
	X3_RESERV  := cReservNAO
	X3_PYME		:= 'N'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := 'NNC_OK'
	X3_TIPO    := 'C'
	X3_TAMANHO := 4
	X3_DECIMAL := 0
	X3_PICTURE := '@C' 
	X3_CONTEXT := 'R'
	X3_TITULO  := "Ident. Selec"
	X3_DESCRIC := "Identificador de Selecao"
	X3_CBOX	   := ""
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoNAO
	X3_RESERV  := cReservNAO
	X3_PYME		:= 'N'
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
cAlias := "NNC"
cOrdem := "0" 
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. XA_ALIAS = cAlias
		If .not. XA_PROPRI = "U"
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



// -- Retorna a Picture do Campo Tentei PesqPict,X3Picture() e n. funcionaram --//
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

