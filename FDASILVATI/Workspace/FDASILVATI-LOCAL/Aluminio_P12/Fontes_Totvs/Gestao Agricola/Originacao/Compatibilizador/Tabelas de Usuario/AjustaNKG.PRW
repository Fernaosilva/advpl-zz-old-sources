#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNKG()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Fernanda Vieira
@since: 	23/10/2014
@Uso: 		SIGAAGR - Originação de Grãos, em substituição pela tabela NNT
*/
Static Function AjustaSIX()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NKG"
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
	CHAVE     := "NKG_FILIAL+NKG_CODCTR+NKG_ITEMOV"
	DESCRICAO := "Contrato+Item"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKG_FILIAL+NKG_CODROM+NKG_ITEROM"
	DESCRICAO := "Romaneio+Item"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKG_FILIAL+NKG_CODDEV+NKG_LOJDEV"
	DESCRICAO := "Ent.Dev.+Loj.Dev."
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKG_FILIAL+NKG_FECSER"
	DESCRICAO := "FechamentoServico"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKG_FILIAL+NKG_DOCNUM+NKG_DOCSER+NKG_CODENT+NKG_LOJENT"
	DESCRICAO := "Documento+Serie+Entidade+Loja"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/


Return( Nil )


/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Fernanda Vieira
@since: 	23/10/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX2()
Local cAlias  := ""
Local cTabela := ""
Local cModo	:= "E"
Local cModoUN := "E"
Local cModoEMP:= "E"

/*==============================================================================*/
cAlias  := "NKG"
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
	X2_NOME    := "Movimentos Serviços do Contrato"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUN
	X2_MODOEMP := cModoEMP
	X2_UNICO   := "NKG_FILIAL+NKG_CODCTR+NKG_ITEMOV"
dbUnLock()
If lApagarMV
	TCDelFile(cTabela)
EndIf
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Fernanda Vieira
@since: 	23/10/2014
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
cAlias := "NKG"
cOrdem := "00" 
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. X3_ARQUIVO = cAlias
		If X3_PROPRI <> "U"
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
	X3_CAMPO   := "NKG_FILIAL"
	X3_TIPO    := "C"
	X3_TAMANHO := FwSizeFilial()
	X3_TITULO  := "Filial"
	X3_DESCRIC := "Filial"
	X3_GRPSXG  := "033"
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
	X3_CAMPO   := "NKG_CODCTR"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Contrato"
	X3_DESCRIC := "Codigo do Contrato"
	X3_F3      := "NJR"
	X3_VALID   := "ExistCpo('NJ0')"
	X3_TRIGGER := "S"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cUsadoKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKG_DESCTR"
	X3_TIPO    := "C"
	X3_TAMANHO := 40
	X3_PICTURE := "@!"
	X3_TITULO  := "Desc.Contr."
	X3_DESCRIC := "Descricao do Contrato"
	X3_RELACAO := "If (Inclui,' ',Posicione('NJR',1,xFilial('NJR')+NKG->NKG_CODCTR,'NJR_DESCRI'))"
	X3_INIBRW  := "Posicione('NJR',1,xFilial('NJR')+NKG->NKG_CODCTR,'NJR_DESCRI')"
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
	X3_CAMPO   := "NKG_ITEMOV"
	X3_TIPO    := "C"
	X3_TAMANHO := 8
	X3_PICTURE := "@!"
	X3_TITULO  := "Seq.Mov."
	X3_DESCRIC := "Item de Sequencia"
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
	X3_CAMPO   := "NKG_CODROM"
	X3_TIPO    := "C"
	X3_TAMANHO := 10
	X3_PICTURE := "@!"
	X3_TITULO  := "Romaneio"
	X3_DESCRIC := "Codigo do Romaneio"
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
	X3_CAMPO   := "NKG_ITEROM"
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
	X3_CAMPO   := "NKG_CODDEV"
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
	X3_CAMPO   := "NKG_LOJDEV"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_LOJA" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Loj.Dev."
	X3_DESCRIC := "Loja da Entidade Devedora"
	X3_VALID   := "ExistCpo('NJ0',FwFldGet('NKG_CODDEV')+FwFldGet('NKG_LOJDEV'))"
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
	X3_CAMPO   := "NKG_NOMDEV"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NOME" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Nome Dev."
	X3_DESCRIC := "Nome da Entidade"
	X3_RELACAO := "If (Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NKG->NKG_CODDEV+NKG->NKG_LOJDEV,'NJ0_NOME'))"
	X3_INIBRW  := "Posicione('NJ0',1,xFilial('NJ0')+NKG->NKG_CODDEV+NKG->NKG_LOJDEV,'NJ0_NOME')"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_CONTEXT := "V"
	X3_VISUAL  := "V"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKG_NLJDEV"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NREDUZ" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "N. Loja"
	X3_DESCRIC := "Nome da Loja da Entidade"
	X3_RELACAO := "If (Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NKG->NKG_CODDEV+NKG->NKG_LOJDEV,'NJ0_NOMLOJ'))"
	X3_INIBRW  := "Posicione('NJ0',1,xFilial('NJ0')+NKG->NKG_CODDEV+NKG->NKG_LOJDEV,'NJ0_NOMLOJ')"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_CONTEXT := "V"
	X3_VISUAL  := "V"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKG_CODENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_COD" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Ent."
	X3_DESCRIC := "Codigo da Entidade"
	X3_F3      := "NJ0"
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
	X3_CAMPO   := "NKG_LOJENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_LOJA" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Loj.Ent."
	X3_DESCRIC := "Loja da Entidade"
	X3_VALID   := "ExistCpo('NJ0',FwFldGet('NKG_CODENT')+FwFldGet('NKG_LOJENT'))"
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
	X3_CAMPO   := "NKG_NOMENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NOME" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Nome Ent."
	X3_DESCRIC := "Nome da Entidade"
	X3_RELACAO := "If (Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NKG->NKG_CODENT+NKG->NKG_LOJENT,'NJ0_NOME'))"
	X3_INIBRW  := "Posicione('NJ0',1,xFilial('NJ0')+NKG->NKG_CODENT+NKG->NKG_LOJENT,'NJ0_NOME')"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_CONTEXT := "V"
	X3_VISUAL  := "V"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKG_NLJENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NREDUZ" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "N. Loja"
	X3_DESCRIC := "Nome da Loja da Entidade"
	X3_RELACAO := "If (Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NKG->NKG_CODENT+NKG->NKG_LOJENT,'NJ0_NOMLOJ'))"
	X3_INIBRW  := "Posicione('NJ0',1,xFilial('NJ0')+NKG->NKG_CODENT+NKG->NKG_LOJENT,'NJ0_NOMLOJ')"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_CONTEXT := "V"
	X3_VISUAL  := "V"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKG_CODSAF"
	X3_TIPO    := "C"
	X3_TAMANHO := 15
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Safra"
	X3_DESCRIC := "Safra"
	X3_F3      := "NJU"
	X3_VALID   := "ExistCpo('NJU', M->NKG_CODSAF)"
	X3_TRIGGER := "S"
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
	X3_CAMPO   := "NKG_CODPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "B1_COD" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Prod."
	X3_DESCRIC := "Codigo do Produto"
	X3_F3      := "SB1"    
	X3_VALID   := "ExistCpo('SB1', M->NKG_CODPRO)"
	X3_GRPSXG	 :="030"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKG_DESPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "B1_DESC" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Des.Prod."
	X3_DESCRIC := "Descricao do Produto"
	X3_RELACAO := "If (Inclui,' ',Posicione('SB1',1,xFilial('SB1')+NKG->NKG_CODPRO,'B1_DESC'))"
	X3_INIBRW  := "Posicione('SB1',1,xFilial('SB1')+NKG->NKG_CODPRO,'B1_DESC')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_CONTEXT := "V"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservopc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKG_UM1PRO"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_PICTURE := "@!"
	X3_TITULO  := "Unid.Med."
	X3_DESCRIC := "Unidade de Medida do Produto"
	X3_F3      := "SAH"
	X3_VALID   := "ExistCpo('SAH')"
	X3_RELACAO := "If (Inclui,' ',Posicione('SB1',1,xFilial('SB1')+NKG->NKG_CODPRO,'B1_UM'))"
	X3_INIBRW  := "Posicione('SB1',1,xFilial('SB1')+NKG->NKG_CODPRO,'B1_UM')"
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
	X3_CAMPO   := "NKG_DOCSER" 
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
	X3_CAMPO   := "NKG_DOCNUM" 
	X3_TIPO    := "C"
	X3_TAMANHO := 9
	X3_TITULO  := "Documento"
	X3_DESCRIC := "Numero do Documento Fiscal"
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
	X3_CAMPO   := "NKG_DOCEMI"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Transação"
	X3_DESCRIC := "Data de Transação"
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
	X3_CAMPO   := "NKG_SERORI" 
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Ser.Orig."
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
	X3_CAMPO   := "NKG_NFORI" 
	X3_TIPO    := "C"
	X3_TAMANHO := 9
	X3_TITULO  := "Doc.Orig."
	X3_DESCRIC := "Numero do Documento Fiscal"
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
	X3_CAMPO   := "NKG_DATCAL"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Dt.Cálculo"
	X3_DESCRIC := "Data Cálculo Serviço"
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
       X3_CAMPO   := "NKG_CODTSE"
       X3_TIPO    := "C"
       X3_TAMANHO := 6
       X3_PICTURE := "@!"
       X3_TITULO  := "Tab.Serviço"
       X3_DESCRIC := "Código da Tabela de Serviço"
       X3_VALID   := "Vazio().or.ExistCpo('NKP',M->NKP_CODTSE)"
       X3_F3      := "NKP"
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
	X3_CAMPO   := "NKG_ITETSE"
	X3_TIPO    := "C"
	X3_PROPRI  := "S"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Seq.Serv."
	X3_DESCRIC := "Sequencia Tabela de Serviços"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKG_CODDES"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Despesa"
	X3_DESCRIC := "Codigo do Tipo da Despesa"
	X3_F3      := "NJT"
	X3_VALID   := "ExistCpo('NJT')"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKG_DESDES"
	X3_TIPO    := "C"
	X3_TAMANHO := 40
	X3_PICTURE := "@!"
	X3_TITULO  := "Descricao"
	X3_DESCRIC := "Descricao do Tipo da Despesa"
	X3_INIBRW  := "POSICIONE('NJT',1,XFILIAL('NJT')+NKG->NKG_CODDES,'NJT_DESCRI')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NJT',1,XFILIAL('NJT')+NKG->NKG_CODDES,'NJT_DESCRI'),' ')"
	X3_CONTEXT := "V"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NKG_FATGER"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Fato Gerador"
	X3_DESCRIC := "Fato Gerador"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('012')"
	X3_CBOX    := "0=Entrada;1=Saída;2=Saldo"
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
	X3_CAMPO   := "NKG_PERCOB"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Per.Cobrança"
	X3_DESCRIC := "Periodicidade Cobrança"
	X3_RELACAO := "'0'"
	X3_VALID   := "Pertence('012')"
	X3_CBOX    := "0=Diário;1=Quinzenal;2=Mensal"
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
	X3_CAMPO   := "NKG_DATINI"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Dt.Ini."
	X3_DESCRIC := "Data Início"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NKG_DATFIM"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Dt.Fin."
	X3_DESCRIC := "Data Final"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NKG_QTDPER"
	X3_TIPO    := "N"
	X3_TAMANHO := 9
	X3_DECIMAL := 5
	X3_PICTURE := "@E 999.99999"
	X3_TITULO  := "Qtd.Per."
	X3_DESCRIC := "Quantidade Períodos"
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
	X3_CAMPO   := "NKG_PERRET"
	X3_TIPO    := "N"
	X3_TAMANHO := 9
	X3_DECIMAL := 5
	X3_PICTURE := "@E 999.99999"
	X3_TITULO  := "% Ret"
	X3_DESCRIC := "Percentual de Retenção"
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
	X3_CAMPO   := "NKG_TIPRET"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Tip.Ret."
	X3_DESCRIC := "Tipo Retenção"
	X3_RELACAO := "'0'"
	X3_VALID   := "Pertence('01')"
	X3_CBOX    := "0=Quebra Técnica;1=Cobrança"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NKG_VALTAR"
	X3_TIPO    := "N"
	X3_TAMANHO := 15
	X3_DECIMAL := 5
	X3_PICTURE := "@E 999,999,999.99999"
	X3_TITULO  := "Val.Tarifa"
	X3_DESCRIC := "Valor Tarifa"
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
	X3_CAMPO   := "NKG_UMTAR"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_PICTURE := "@!"
	X3_TITULO  := "UM Tar."
	X3_DESCRIC := "Unidade de Medida Tarifa"
	X3_F3      := "SAH"
	X3_VALID   := "ExistCpo('SAH')"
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
	X3_CAMPO   := "NKG_QTDBAS"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd. Base"
	X3_DESCRIC := "Quantidade Base Cálculo"
	X3_VISUAL  := "A"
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
	X3_CAMPO   := "NKG_VLTARC"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Val.Ser.Calc."
	X3_DESCRIC := "Valor Calculado Serviço"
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
	X3_CAMPO   := "NKG_VALSER"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Val.Serviço"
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
	X3_CAMPO   := "NKG_QTRETC"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Ret.Calc."
	X3_DESCRIC := "Quantidade Calculada Retenção"
	X3_VISUAL  := "A"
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
	X3_CAMPO   := "NKG_QTDRET"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Reten."
	X3_DESCRIC := "Quantidade Retenção"
	X3_VISUAL  := "A"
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
	X3_CAMPO   := "NKG_QTDAJU"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Valor Ajuste"
	X3_DESCRIC := "Valor/Quantidade Ajuste"
	X3_VISUAL  := "A"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NKG_OBSAJU"
	X3_TIPO    := "C"
	X3_TAMANHO := 128
	X3_PICTURE := "@!"
	X3_TITULO  := "Obs.Ajuste"
	X3_DESCRIC := "Observacao Ajuste"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKG_APROV"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Avaliação"
	X3_DESCRIC := "Avaliação"
	X3_RELACAO := "'0'"
	X3_VALID   := "Pertence('01')"
	X3_CBOX    := "0=Pendente;1=Aprovado" 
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
	X3_CAMPO   := "NKG_STATUS"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Status"
	X3_DESCRIC := "Status da Tarifa"
	X3_RELACAO := "'0'"
	X3_VALID   := "Pertence('012349')"
	X3_CBOX    := "0=Pendente;1=Atualizado;2=Confirmado;3=Bonificado;4=Negoc.Pend.;9=Simulado" 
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
	X3_CAMPO   := "NKG_FECSER"
	X3_TIPO    := "C"
	X3_TAMANHO := 8
	X3_PICTURE := "@!"
	X3_TITULO  := "Fech.Ser."
	X3_DESCRIC := "Número Fechamento Serviços"
	X3_VISUAL  := "V"
	X3_VALID   := "ExistCpo('NKS')"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "3"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKG_NFSER"
	X3_TIPO    := "C"
	X3_TAMANHO := 9
	X3_TITULO  := "Doc.Serv."
	X3_DESCRIC := "Numero do Documento Fiscal Serviço"
	X3_RELACAO := "If (Inclui,' ',Posicione('NKS',1,xFilial('NKS')+NKG->NKG_FECSER,'NKS_DOCNUM'))"
	X3_INIBRW  := "Posicione('NKS',1,xFilial('NKS')+NKG->NKG_FECSER,'NKS_DOCNUM')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "3"
	X3_CONTEXT := "V"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservopc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKG_SNFSER"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_TITULO  := "Ser.Doc.Serv."
	X3_DESCRIC := "Serie do Documento Fiscal Serviço"
	X3_RELACAO := "If (Inclui,' ',Posicione('NKS',1,xFilial('NKS')+NKG->NKG_FECSER,'NKS_DOCSER'))"
	X3_INIBRW  := "Posicione('NKS',1,xFilial('NKS')+NKG->NKG_FECSER,'NKS_DOCSER')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "3"
	X3_CONTEXT := "V"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservopc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKG_ROMRET"
	X3_TIPO    := "C"
	X3_TAMANHO := 10
	X3_TITULO  := "Rom. Ret"
	X3_DESCRIC := "Codigo do Romaneio Retorno"
	X3_RELACAO := "If (Inclui,' ',Posicione('NKS',1,xFilial('NKS')+NKG->NKG_FECSER,'NKS_CODROM'))"
	X3_INIBRW  := "Posicione('NKS',1,xFilial('NKS')+NKG->NKG_FECSER,'NKS_CODROM')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "3"
	X3_CONTEXT := "V"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservopc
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
@author: 	Equipe Agroindústria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX7()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NKG_"
dbGoTop()
While .Not. Eof()
	If cAlias = Substr( X7_CAMPO, 1, 4 )
		If X7_PROPRI <> "U"
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
		ENDIF
	EndIf
	dbSkip()
EndDo

/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_CODENT"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NKG_NOMENT"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+M->NKG_CODENT+M->NKG_LOJENT"
	X7_CONDIC  := ".Not.Empty(M->NKG_LOJENT)"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_CODENT"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NJR_NLJENT"
	X7_CONDIC  := ".Not.Empty(M->NJR_LOJENT)"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_LOJENT"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NKG_NOMENT"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+M->NKG_CODENT+M->NKG_LOJENT"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_LOJENT"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NKG_NLJENT"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/

/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_CODDEV"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NKG_NOMDEV"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+M->NKG_CODDEV+M->NKG_LOJDEV"
	X7_CONDIC  := ".Not.Empty(M->NKG_LOJDEV)"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_CODDEV"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NKG_NLJDEV"
	X7_CONDIC  := ".Not.Empty(M->NKG_LOJDEV)"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_LOJDEV"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NKG_NOMDEV"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+M->NKG_CODDEV+M->NKG_LOJDEV"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_LOJDEV"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NKG_NLJDEV"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/

/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_CODCTR"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJR->NJR_CODENT"
	X7_CDOMIN  := "NKG_CODENT"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJR"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJR')+FwFldGet('NKG_CODCTR')"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_CODCTR"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJR->NJR_LOJENT"
	X7_CDOMIN  := "NKG_LOJENT"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJR"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJR')+FwFldGet('NKG_CODCTR')"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_CODCTR"
	X7_SEQUENC := "003"
	X7_REGRA   := "NJR->NJR_DESCRI"
	X7_CDOMIN  := "NKG_DESCTR"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJR"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJR')+FwFldGet('NKG_CODCTR')"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_LOJENT"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NKG_NOMENT"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+FwFldGet('NKG_CODENT')+FwFldGet('NKG_LOJENT')"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_LOJENT"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NKG_NLJENT"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_LOJENT"
	X7_SEQUENC := "003"
	X7_REGRA   := "Space(TamSX3('NKG_CODCTR')[1])"
	X7_CDOMIN  := "NKG_CODCTR"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_CODPRO"
	X7_SEQUENC := "001"
	X7_REGRA   := "SB1->B1_DESC"
	X7_CDOMIN  := "NKG_DESPRO"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "SB1"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('SB1')+M->NKG_CODPRO"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_CODPRO"
	X7_SEQUENC := "002"
	X7_REGRA   := "SB1->B1_UM"
	X7_CDOMIN  := "NKG_UM1PRO"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_QTDFIS"
	X7_SEQUENC := "001"
	X7_REGRA   := "FwFldGet('NKG_QTDFIS')*FwFldGet('NKG_VLRUNI')"
	X7_CDOMIN  := "NKG_VLRTOT"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKG_VLRUNI"
	X7_SEQUENC := "001"
	X7_REGRA   := "FwFldGet('NKG_QTDFIS')*FwFldGet('NKG_VLRUNI')"
	X7_CDOMIN  := "NKG_VLRTOT"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )

/** {Protheus.doc} AjustaSXA
Função para compatibilizar o dicionario de grupos dos campos da tabela

@param: 	Nil
@author: 	Fernanda
@since: 	30/12/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSXA()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NKG"
cOrdem := "0" 
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. XA_ALIAS = cAlias
		If XA_PROPRI <> "U"
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
		ENDIF 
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
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Cobrança"
	XA_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Confirmação"
	XA_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )

