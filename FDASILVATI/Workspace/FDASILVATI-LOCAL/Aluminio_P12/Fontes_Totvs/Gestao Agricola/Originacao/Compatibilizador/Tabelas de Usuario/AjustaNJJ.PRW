#INCLUDE "Protheus.ch"

Function AjustaNJJ()
/*DUMMY*/
Return NIL
/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Inovação - Agroindústria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSIX()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NJJ"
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
	CHAVE     := "NJJ_FILIAL+NJJ_CODROM"
	DESCRICAO := "Codigo"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJJ_FILIAL+NJJ_PLACA+NJJ_CODMOT"
	DESCRICAO := "Placa+Motorista"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    INDICE    := cAlias
    ORDEM     := cOrdem
    CHAVE     := "NJJ_FILIAL+NJJ_QPAREC"                                                                                                                                           "
    DESCRICAO := "Placa+Parecer de Qualidade"
    PROPRI    := "S"
    SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
Return( Nil )


/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Inovação - Agroindústria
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
cAlias  := "NJJ"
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
	X2_NOME    := "Romaneios"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUN
	X2_MODOEMP := cModoEMP
	X2_UNICO   := "NJJ_FILIAL+NJJ_CODROM"
dbUnLock()
If lApagarMV
	TCDelFile(cTabela)
EndIf
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Inovação - Agroindústria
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
cAlias := "NJJ"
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
	X3_CAMPO   := "NJJ_FILIAL"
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
	X3_CAMPO   := "NJJ_CODROM"
	X3_TIPO    := "C"
	X3_TAMANHO := 10
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Romaneio"
	X3_DESCRIC := "Codigo do Romaneio"
	X3_RELACAO := "GetSXENum('NJJ','NJJ_CODROM')"
	X3_VALID   := "ExistChav('NJJ',M->NJJ_CODROM)"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NJJ_TIPO"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Tipo"
	X3_DESCRIC := "Tipo do Romaneio"
	X3_RELACAO := ""
	X3_VALID   := "ExistCpo('SX5','K5'+M->NJJ_TIPO).And.OGA250ACTR()"
	X3_F3      := "K5"
	X3_TRIGGER := "S"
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
	X3_CAMPO   := "NJJ_DSTIPO"
	X3_TIPO    := "C"
	X3_TAMANHO := 30
	X3_TITULO  := "Desc. Tipo"
	X3_DESCRIC := "Descr. do Tipo Romaneio"
	X3_RELACAO := "IIF(!INCLUI,POSICIONE('SX5',1,XFILIAL('SX5')+'K5'+NJJ->NJJ_TIPO,'X5_DESCRI'),' ')"
	X3_VALID   := " "
	X3_F3      := " "
	X3_TRIGGER := " "
	X3_CONTEXT := "V"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_INIBRW  := "Posicione('SX5',1,xFilial('SX5')+'K5'+NJJ_TIPO,'X5_DESCRI')"                     
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cUsadoOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_PLACA"
	X3_TIPO    := "C"
	X3_TAMANHO := 8
	X3_PICTURE := "@!"
	X3_TITULO  := "Placa"
	X3_DESCRIC := "Placa do Veiculo"
	X3_F3      := "DA302"
	X3_VALID   := "Vazio().Or.ExistCpo('DA3',M->NJJ_PLACA,3)"
	X3_WHEN    := "INCLUI"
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
	X3_CAMPO   := "NJJ_CODTRA"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod. Transp."
	X3_DESCRIC := "Codigo da Transportadora"
	X3_F3      := "SA4"
	X3_VALID   := "Vazio().Or.ExistCpo('SA4')"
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
	X3_CAMPO   := "NJJ_NOMTRA"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A4_NOME" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Nome Transp."
	X3_DESCRIC := "Nome da Transportadora"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('SA4',1,XFILIAL('SA4')+NJJ->NJJ_CODTRA,'A4_NOME'),' ')"
	X3_INIBRW  := "POSICIONE('SA4',1,XFILIAL('SA4')+NJJ->NJJ_CODTRA,'A4_NOME')"
	X3_CONTEXT := "V"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NJJ_CODMOT"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Motoris."
	X3_DESCRIC := "Codigo do Motorista"
	X3_VALID   := "Vazio().Or.ExistCpo('DA4')"
	X3_F3      := "DA4"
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
	X3_CAMPO   := "NJJ_NOMMOT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "DA4_NOME" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Nome Motor."
	X3_DESCRIC := "Nome do Motorista"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('DA4',1,XFILIAL('DA4')+NJJ->NJJ_CODMOT,'DA4_NOME'),' ')"
	X3_INIBRW  := "POSICIONE('DA4',1,XFILIAL('DA4')+NJJ->NJJ_CODMOT,'DA4_NOME')"
	X3_CONTEXT := "V"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NJJ_CODENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_CODENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Entidade"
	X3_DESCRIC := "Codigo da Entidade"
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
	X3_CAMPO   := "NJJ_LOJENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_LOJENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Loj.Entidade"
	X3_DESCRIC := "Loja da Entidade"
	X3_VALID   := "ExistCpo('NJ0',FwFldGet('NJJ_CODENT')+FwFldGet('NJJ_LOJENT'))"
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
	X3_CAMPO   := "NJJ_NOMENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NOME" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Nome Entidad"
	X3_DESCRIC := "Nome da Entidade"
	X3_INIBRW  := "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJJ->NJJ_CODENT+NJJ->NJJ_LOJENT,'NJ0_NOME')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJJ->NJJ_CODENT+NJJ->NJJ_LOJENT,'NJ0_NOME'),' ')"
	X3_CONTEXT := "V"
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
	X3_CAMPO   := "NJJ_NLJENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NREDUZ" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Nome Loj.Ent"
	X3_DESCRIC := "Nome da Loja da Entidade"
	X3_INIBRW  := "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJJ->NJJ_CODENT+NJJ->NJJ_LOJENT,'NJ0_NOMLOJ')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJJ->NJJ_CODENT+NJJ->NJJ_LOJENT,'NJ0_NOMLOJ'),' ')"
	X3_CONTEXT := "V"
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
	X3_CAMPO   := "NJJ_ENTENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_CODENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Entid.Entrega"
	X3_DESCRIC := "Entidade de Entrega"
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
	X3_CAMPO   := "NJJ_ENTLOJ"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_LOJENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Loj.Ent.Entr"
	X3_DESCRIC := "Loja da Entidade de Entrega"
	X3_VALID   := "ExistCpo('NJ0',FwFldGet('NJJ_ENTENT')+FwFldGet('NJJ_ENTLOJ'))"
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
	X3_CAMPO   := "NJJ_ENTNOM"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NOME" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Nome Ent.Ent"
	X3_DESCRIC := "Nome da Entidade de Entrega"
	X3_INIBRW  := "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJJ->NJJ_ENTENT+NJJ->NJJ_ENTLOJ,'NJ0_NOME')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJJ->NJJ_ENTENT+NJJ->NJJ_ENTLOJ,'NJ0_NOME'),' ')"
	X3_CONTEXT := "V"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NJJ_ENTNLJ"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NREDUZ" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Nm.Lj.Ent.Ent"
	X3_DESCRIC := "Nome Loja Entidade Entrega"
	X3_INIBRW  := "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJJ->NJJ_ENTENT+NJJ->NJJ_ENTLOJ,'NJ0_NOMLOJ')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJJ->NJJ_ENTENT+NJJ->NJJ_ENTLOJ,'NJ0_NOMLOJ'),' ')"
	X3_CONTEXT := "V"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NJJ_TPFORM"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Form.Prop."
	X3_DESCRIC := "Formulario Proprio?"
	X3_RELACAO := "'1'"
	X3_CBOX    := "1=Sim;2=Nao"
	X3_VALID   := "Vazio().Or.Pertence('12')"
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
	X3_CAMPO   := "NJJ_DOCSER"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Serie NF"
	X3_DESCRIC := "Serie do Documento Fiscal"
	X3_WHEN    := "FwFldGet('NJJ_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"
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
	X3_CAMPO   := "NJJ_DOCNUM"
	X3_TIPO    := "C"
	X3_TAMANHO := 9
	X3_TITULO  := "Numero NF"
	X3_DESCRIC := "Numero do Documento Fiscal"
	X3_WHEN    := "FwFldGet('NJJ_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "018"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_DOCEMI"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Emissao NF"
	X3_DESCRIC := "Emissao do Documento Fiscal"
	X3_WHEN    := "FwFldGet('NJJ_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"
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
	X3_CAMPO   := "NJJ_DOCESP"
	X3_TIPO    := "C"
	X3_TAMANHO := 5
	X3_PICTURE := "@!"
	X3_TITULO  := "Especie NF"
	X3_DESCRIC := "Especie do Documento Fiscal"
	X3_F3      := "42"
	X3_VALID   := "Vazio().Or.ExistCpo('SX5','42'+FwFldGet('NJJ_DOCESP'))"
	X3_WHEN    := "FwFldGet('NJJ_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"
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
	X3_CAMPO   := "NJJ_CHVNFE"
	X3_TIPO    := "C"
	X3_TAMANHO := 44
	X3_PICTURE := "@!"
	X3_TITULO  := "Chave NFe"
	X3_DESCRIC := "Chave da NFe SEFAZ"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1" 
	X3_WHEN    := "FwFldGet('NJJ_DOCESP')='SPED'"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_QTDFIS"
	X3_TIPO    := "N"
	X3_TAMANHO := 11
	X3_DECIMAL := 4
	X3_PICTURE := "@E 999,999.9999"
	X3_TITULO  := "Qtd. Fiscal"
	X3_DESCRIC := "Quantidade Fiscal"
	X3_WHEN    := "FwFldGet('NJJ_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"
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
	X3_CAMPO   := "NJJ_VLRUNI"
	X3_TIPO    := TamSx3('D1_VUNIT')[3]
	X3_TAMANHO := TamSx3('D1_VUNIT')[1]
	X3_DECIMAL := TamSx3('D1_VUNIT')[2]
	X3_PICTURE := fGetMask('D1_VUNIT')
	X3_TITULO  := "Vlr. Unit."
	X3_DESCRIC := "Valor Unitario"
	X3_WHEN    := "FwFldGet('NJJ_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_USADO   := UsdVrUnOpc
	X3_RESERV  := ResVrUnOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_VLRTOT"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Vlr. Total"
	X3_DESCRIC := "Valor Total"
	X3_WHEN    := "FwFldGet('NJJ_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"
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
	X3_CAMPO   := "NJJ_TES" 
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "TES"
	X3_DESCRIC := "Cod. TES p/ Mov. Estoque"
	X3_F3      := "SF4"
	X3_VALID   := "Vazio().Or.ExistCpo('SF4')"
	X3_FOLDER  := "1"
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
	X3_CAMPO   := "NJJ_FRETE"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Valor Frete"
	X3_DESCRIC := "Valor Total Frete"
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
	X3_CAMPO   := "NJJ_SEGURO"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Valor Seguro"
	X3_DESCRIC := "Valor Total Seguro"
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
	X3_CAMPO   := "NJJ_DESPES"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Valor Despesa"
	X3_DESCRIC := "Valor Total Despesa"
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
	X3_CAMPO   := "NJJ_NFPSER"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Ser. NFP"
	X3_DESCRIC := "Serie da NF do Produtor"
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
	X3_CAMPO   := "NJJ_NFPNUM"
	X3_TIPO    := "C"
	X3_TAMANHO := 9
	X3_PICTURE := "@!"
	X3_TITULO  := "Num. NFP"
	X3_DESCRIC := "Numero da NF do Produtor"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "018"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_MSGNFS"
	X3_TIPO    := "C"
	X3_TAMANHO := 60
    X3_PICTURE := "@!"
	X3_TITULO  := "Mens.p/ Nota"
	X3_DESCRIC := "Mensagem do Documento Fiscal"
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
	X3_CAMPO   := "NJJ_OBS"
	X3_TIPO    := "C"
	X3_TAMANHO := 128
	X3_PICTURE := "@!"
	X3_TITULO  := "Observacao"
	X3_DESCRIC := "Observacao do Romaneio"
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
	X3_CAMPO   := "NJJ_TPFRETE"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "X"
	X3_TITULO  := "Tipo Frete"
	X3_DESCRIC := "Tipo do Frete"
	X3_RELACAO := "'C'"
	X3_CBOX    := "C=CIF;F=FOB;T=Por conta terceiros;S=Sem frete"
	X3_VALID   := "Vazio().Or.Pertence('CFTS')"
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
	X3_CAMPO   := "NJJ_CODSAF"
	X3_TIPO    := "C"
	X3_TAMANHO := 15
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod. Safra"
	X3_DESCRIC := "Safra do Romaneio"
	X3_F3      := "NJU"
	X3_VALID   := "ExistCpo('NJU', M->NJJ_CODSAF).And.OGA250ACTR()"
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
	X3_CAMPO   := "NJJ_CODPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "B1_COD" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod. Produto"
	X3_DESCRIC := "Codigo do Produto"
	X3_F3      := "SB1"    
	X3_VALID   := "Vazio().Or.ExistCpo('SB1', M->NJJ_CODPRO)"
	X3_VISUAL  := ""
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_GRPSXG  := "030"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_DESPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "B1_DESC" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Des. Produto"
	X3_DESCRIC := "Descricao do Produto"
	X3_INIBRW  := "POSICIONE('SB1',1,XFILIAL('SB1')+NJJ->NJJ_CODPRO,'B1_DESC')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('SB1',1,XFILIAL('SB1')+NJJ->NJJ_CODPRO,'B1_DESC'),' ')"
	X3_CONTEXT := "V"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservopc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_UM1PRO"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_PICTURE := "@!"
	X3_TITULO  := "Unid.Med."
	X3_DESCRIC := "Unidade de Medida do Produto"
	X3_F3      := "SAH"
	X3_VALID   := "Vazio().Or.ExistCpo('SAH')"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NJJ_LOCAL"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NNR_CODIGO" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Local"
	X3_DESCRIC := "Codigo do Local"
	X3_F3      := "NNR"    
	X3_VALID   := "Vazio().Or.ExistCpo('NNR', M->NJJ_LOCAL)"
	X3_VISUAL  := ""
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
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
	X3_CAMPO   := "NJJ_TABELA"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Tabela"
	X3_DESCRIC := "Tabela de Descontos"
	X3_F3      := "NNI"
	X3_VALID   := "OGA250VTAB()"
	X3_FOLDER  := "2"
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
	X3_CAMPO   := "NJJ_TKTCLA"
	X3_TIPO    := "C"
	X3_TAMANHO := 10
	X3_PICTURE := "@!"
	X3_TITULO  := "Ticket"
	X3_DESCRIC := "Ticket de Classificação"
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
	X3_CAMPO   := "NJJ_STSCLA"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Sts.Classif."
	X3_DESCRIC := "Status da Classificação"
	X3_RELACAO := "'0'"
	X3_VALID   := "Pertence('01')"
	X3_CBOX    := "0=Nao Classificado;1=Classificado"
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
	X3_CAMPO   := "NJJ_DATPS1"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Data Peso 1"
	X3_DESCRIC := "Data da Pesagem 1"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "3"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_HORPS1"
	X3_TIPO    := "C"
	X3_TAMANHO := 5
	X3_PICTURE := "99:99"
	X3_TITULO  := "Hora Peso 1"
	X3_DESCRIC := "Hora da Pesagem 1"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "3"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_PESO1"
	X3_TIPO    := "N"
	X3_TAMANHO := 11
	X3_DECIMAL := 4
	X3_PICTURE := "@E 999,999.9999"
	X3_TITULO  := "Pesagem 1"
	X3_DESCRIC := "Primeira Pesagem"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_FOLDER  := "3"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_MODPS1"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Mod. Pes. 1"
	X3_DESCRIC := "Modelo de Pesagem 1"
	X3_CBOX    := "A=Automatico;M=Manual"
	X3_VALID   := "Vazio().Or.Pertence('AM')"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_FOLDER  := "3"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_DATPS2"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Data Peso 2"
	X3_DESCRIC := "Data da Pesagem 2"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_FOLDER  := "3"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_HORPS2"
	X3_TIPO    := "C"
	X3_TAMANHO := 5
	X3_PICTURE := "99:99"
	X3_TITULO  := "Hora Peso 2"
	X3_DESCRIC := "Hora da Pesagem 2"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "3"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_PESO2"
	X3_TIPO    := "N"
	X3_TAMANHO := 11
	X3_DECIMAL := 4
	X3_PICTURE := "@E 999,999.9999"
	X3_TITULO  := "Pesagem 2"
	X3_DESCRIC := "Segunda Pesagem"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "3"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_MODPS2"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Mod. Pes. 2"
	X3_DESCRIC := "Modelo de Pesagem 2"
	X3_CBOX    := "A=Automatico;M=Manual"
	X3_VALID   := "Vazio().Or.Pertence('AM')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "3"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_PSSUBT"
	X3_TIPO    := "N"
	X3_TAMANHO := 11
	X3_DECIMAL := 4
	X3_PICTURE := "@E 999,999.9999"
	X3_TITULO  := "Peso Subtot."
	X3_DESCRIC := "Peso Subtotal"
	X3_WHEN    := " "
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "3"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_PSDESC"
	X3_TIPO    := "N"
	X3_TAMANHO := 11
	X3_DECIMAL := 4
	X3_PICTURE := "@E 999,999.9999"
	X3_TITULO  := "Peso Descont"
	X3_DESCRIC := "Peso Descontado"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "3"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_PSBASE"
	X3_TIPO    := "N"
	X3_TAMANHO := 11
	X3_DECIMAL := 4
	X3_PICTURE := "@E 999,999.9999"
	X3_TITULO  := "Peso Base"
	X3_DESCRIC := "Peso Base p/ Descontos Extras"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "3"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_PSEXTR"
	X3_TIPO    := "N"
	X3_TAMANHO := 11
	X3_DECIMAL := 4
	X3_PICTURE := "@E 999,999.9999"
	X3_TITULO  := "Peso D.Extr."
	X3_DESCRIC := "Peso Descontos Extras"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "3"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_PSLIQU"
	X3_TIPO    := "N"
	X3_TAMANHO := 11
	X3_DECIMAL := 4
	X3_PICTURE := "@E 999,999.9999"
	X3_TITULO  := "Peso Liquido"
	X3_DESCRIC := "Peso Liquido"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "3"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_STSPES"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Sts. Pesagem"
	X3_DESCRIC := "Status das Pesagens"
	X3_RELACAO := "'0'"
	X3_VALID   := "Pertence('012')"
	X3_CBOX    := "0=Sem Pesagem;1=Primeira Pesagem;2=Segunda Pesagem"
	X3_BROWSE  := "S"  
	X3_VISUAL  := "V"
	X3_FOLDER  := "3"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_STATUS"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Sts.Romaneio"
	X3_DESCRIC := "Status do Romaneio"
	X3_RELACAO := "'0'"
	X3_VALID   := "Pertence('01234')"
	X3_CBOX    := "0=Pendente;1=Completo;2=Atualizado;3=Confirmado;4=Cancelado"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "4"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_STAFIS"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Sts. Fiscal"
	X3_DESCRIC := "Status Fiscal"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('123')"
	X3_CBOX    := "1=Sem Fiscal;2=Com Fiscal;3=Gerencial"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "4"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_STACTR"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Sts. Contrat"
	X3_DESCRIC := "Status Contrato"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('12')"
	X3_CBOX    := "1=Sem CTR;2=Com CTR"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "4"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_FILREL"
	X3_TIPO    := "C"
	X3_TAMANHO := FwSizeFilial()
	X3_TITULO  := "Fil.Relacionada"
	X3_DESCRIC := "Filial Relacionada"
	X3_GRPSXG  := "033"
	X3_VISUAL  := " "
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "4"
	X3_WHEN    := "FwFldGet('NJJ_TIPENT')='2'"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_ROMREL"
	X3_TIPO    := "C"
	X3_TAMANHO := 10
	X3_PICTURE := "@!"
	X3_TITULO  := "Rom.Relacionado"
	X3_DESCRIC := "Romaneio Relacionado"
	X3_VISUAL  := " "
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "4"
	X3_WHEN    := "FwFldGet('NJJ_TIPENT')='2'"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_DATA"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Data Rom."
	X3_DESCRIC := "Data do Romaneio"
    X3_RELACAO := "dDataBase"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "4"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_DTRANS"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Data Transac"
	X3_DESCRIC := "Data da Transação"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "4"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_TIPENT"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Tipo Controle"
	X3_DESCRI  := "Tipo Controle Romaneio"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_CBOX    := "0=C/Pesagem;1=Terceiros;2=S/Pesagem;3=Retenção"
	X3_VALID   := "Pertence('0123')"
	X3_FOLDER  := "4"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_ROMORI"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_TITULO  := "Rom.Original"
	X3_DESCRI  := "Romaneio Original"
	X3_VISUAL  := ""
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
	X3_CAMPO   := "NJJ_TRSERV"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Transf.Serv.?"
	X3_DESCRIC := "Transfere Serviços?"
	X3_RELACAO := "'0'"
	X3_CBOX    := "0=Não;1=Tarifa Origem;2=Tarifa Destino"
	X3_VALID   := "Pertence('012')"
	X3_VISUAL  := " "
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "4"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJJ_CODCTR"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Contrato"
	X3_DESCRIC := "Codigo do Contrato"
	X3_F3      := "NJJ001"
	X3_VALID   := "Vazio().Or.(ExistCpo('NJR',M->NJJ_CODCTR) .and. OGA250CT1())"
	X3_FOLDER  := "1"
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
	X3_CAMPO   := "NJJ_CODAUT"   //NJP_ITEM
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_TITULO  := "Num.Aut."
	X3_DESCRIC := "Numero Autorizacao"
	X3_F3      := "NJJ002"
	X3_VALID   := "Vazio().Or.ExistCpo('NJP',M->NJJ_CODCTR+M->NJJ_CODAUT)"
	X3_FOLDER  := "1"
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
    X3_CAMPO   := "NJJ_DOCEST"   
    X3_TIPO    := "C"
    X3_TAMANHO := TamSX3( "D3_DOC" )[1]
    X3_TITULO  := "Doc.Mov."
    X3_DESCRIC := "Documento Movimentação"
    X3_FOLDER  := "1"
    X3_BROWSE  := "N"
    X3_VISUAL  := "V"
    X3_PROPRI  := "S"
    X3_USADO   := cUsadoOpc
    X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "NJJ_ORDCLT"   
    X3_TIPO    := "C"
    X3_TAMANHO := 10
    X3_TITULO  := "Ord Colheita"
    X3_DESCRIC := "Ordem de Colheita"
    X3_FOLDER  := "1"
    X3_BROWSE  := "N"
    X3_PROPRI  := "S"
    X3_WHEN    := "FwFldGet('NJJ_TIPO')='1'"
    X3_USADO   := cUsadoOpc
    X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "NJJ_QPAREC"   
    X3_TIPO    := "C"
    X3_TAMANHO := 6
    X3_TITULO  := "Id. Parecer"
    X3_DESCRIC := "Identificação Parecer"
    X3_PICTURE := "@!"
    X3_F3      := "NKJ"
    X3_VALID   := "Vazio() .Or. ExistChav('NKJ')"
    X3_FOLDER  := "1"
    X3_BROWSE  := "N"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R"    
    X3_PROPRI  := "S"
    X3_USADO   := cUsadoOpc
    X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "NJJ_QUSUAR"   
    X3_TIPO    := "C"
    X3_TAMANHO := 40
    X3_TITULO  := "Usuário"
    X3_DESCRIC := "Nome Usuário"
    X3_PICTURE := "@!"
    X3_FOLDER  := "1"
    X3_BROWSE  := "N"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R"    
    X3_PROPRI  := "S"
    X3_USADO   := cUsadoOpc
    X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO   := cAlias
	X3_ORDEM	 := cOrdem
	X3_CAMPO	 := "NJJ_LIBQLD"
	X3_TIPO		 := "C"
	X3_TAMANHO	 := 1
	X3_TITULO	 := "Libera Qld?"
	X3_DESCRI	 := "Libera Qualidade?"
	X3_PICTURE	 := "@!"
	X3_FOLDER    := "1"
	X3_BROWSE    := "N"
	X3_VISUAL    := "A"
	X3_CONTEXT   := "R"
	X3_PROPRI    := "S"
	X3_CBOX	     := "0=Nao se aplica;1=Aprovado;2=Reprovado;3=Requer Parecer"
	X3_USADO     := cUsadoOpc
	X3_RESERV    := cReservOpc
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
@author: 	Inovação - Agroindústria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX7()
Local cAlias  := ""
Local lTabPDR := .t.

/*==============================================================================*/
cAlias := "NJJ_"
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
	X7_CAMPO   := "NJJ_TIPO"
	X7_SEQUENC := "001"
	X7_REGRA   := "IIF(EMPTY(M->NJJ_CODSAF) .and. !Type('Ainipad')='U',aIniPad[1],M->NJJ_CODSAF)"
	X7_CDOMIN  := "NJJ_CODSAF"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
	X7_CONDIC  := "INCLUI"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_TIPO"
	X7_SEQUENC := "002"
	X7_REGRA   := "IIF(EMPTY(M->NJJ_CODPRO) .and. !Type('Ainipad')='U' ,aIniPad[2],M->NJJ_CODPRO)"
	X7_CDOMIN  := "NJJ_CODPRO"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
	X7_CONDIC  := "INCLUI"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_TIPO"
	X7_SEQUENC := "003"
	X7_REGRA   := "IIF(EMPTY(M->NJJ_TABELA) .and. !Type('Ainipad')='U',aIniPad[3],M->NJJ_TABELA)"
	X7_CDOMIN  := "NJJ_TABELA"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
	X7_CONDIC  := "INCLUI"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_TIPO"
	X7_SEQUENC := "004"
	X7_REGRA   := "IIF(EMPTY(M->NJJ_LOCAL) .and. !Type('Ainipad')='U' ,aIniPad[4],M->NJJ_LOCAL)"
	X7_CDOMIN  := "NJJ_LOCAL"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
	X7_CONDIC  := "INCLUI"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_CODTRA"
	X7_SEQUENC := "001"
	X7_REGRA   := "SA4->A4_NOME"
	X7_CDOMIN  := "NJJ_NOMTRA"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "SA4"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('SA4')+M->NJJ_CODTRA"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_CODMOT"
	X7_SEQUENC := "001"
	X7_REGRA   := "DA4->DA4_NOME"
	X7_CDOMIN  := "NJJ_NOMMOT"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "DA4"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('DA4')+M->NJJ_CODMOT"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_CODENT"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NJJ_NOMENT"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+FwFldGet('NJJ_CODENT')"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_CODENT"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NJJ_NLJENT"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_LOJENT"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NJJ_NOMENT"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+FwFldGet('NJJ_CODENT')+FwFldGet('NJJ_LOJENT')"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_LOJENT"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NJJ_NLJENT"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_ENTENT"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NJJ_ENTNOM"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+FwFldGet('NJJ_ENTENT')"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_ENTENT"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NJJ_ENTNLJ"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_ENTLOJ"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NJJ_ENTNOM"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+FwFldGet('NJJ_ENTENT')+FwFldGet('NJJ_ENTLOJ')"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_ENTLOJ"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NJJ_ENTNLJ"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_CODPRO"
	X7_SEQUENC := "001"
	X7_REGRA   := "SB1->B1_DESC"
	X7_CDOMIN  := "NJJ_DESPRO"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "SB1"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('SB1')+M->NJJ_CODPRO"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_CODPRO"
	X7_SEQUENC := "002"
	X7_REGRA   := "SB1->B1_UM"
	X7_CDOMIN  := "NJJ_UM1PRO"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_CODPRO"
	X7_SEQUENC := "003"
	X7_REGRA   := "NNI->NNI_CODIGO"
	X7_CDOMIN  := "NJJ_TABELA"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NNI"
	X7_ORDEM   := 3
	X7_CHAVE   := "xFilial('NNI')+FwFldGet('NJJ_CODPRO')+'1'"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_QTDFIS"
	X7_SEQUENC := "001"
	X7_REGRA   := "FwFldGet('NJJ_QTDFIS')*FwFldGet('NJJ_VLRUNI')"
	X7_CDOMIN  := "NJJ_VLRTOT"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJJ_VLRUNI"
	X7_SEQUENC := "001"
	X7_REGRA   := "FwFldGet('NJJ_QTDFIS')*FwFldGet('NJJ_VLRUNI')"
	X7_CDOMIN  := "NJJ_VLRTOT"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()

Return( Nil )


/** {Protheus.doc} AjustaSXA
Função para compatibilizar o dicionario de grupos dos campos da tabela

@param: 	Nil
@author: 	Inovação - Agroindústria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSXA()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NJJ"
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
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Analise"
	XA_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Pesagem"
	XA_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Controle"
	XA_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSXB
Função para compatibilizar o dicionario de consulta padrao da tabela

@param: 	Nil
@author: 	Inovação - Agroindústria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSXB()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NJJ   "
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
	XB_DESCRI := "Romaneio"
	XB_CONTEM := "NJJ"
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
	XB_DESCRI := "Codigo"
	XB_CONTEM := "NJJ_CODROM"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := "Placa"
	XB_CONTEM := "NJJ_PLACA"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "03"
	XB_DESCRI := "Data"
	XB_CONTEM := "NJJ_DATA"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo"
	XB_CONTEM := "NJJ->NJJ_CODROM"
dbUnLock()
/*==============================================================================*/
cAlias := "NJJ001"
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
	XB_COLUNA := "RE"
	XB_DESCRI := "Contratos"
	XB_CONTEM := ""
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Contratos"
	XB_CONTEM := "OGX010CT( OGX010TC(FwFldGet('NJJ_TIPO')))"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_CONTEM := "__cCodigo"
dbUnLock()
/*==============================================================================*/
cAlias := "NJJ002"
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
	XB_COLUNA := "RE"
	XB_DESCRI := "Autorizacao de Embarque"
	XB_CONTEM := ""
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Autorizacao de Embarque"
	XB_CONTEM := "OGX012AU(FwFldGet('NJJ_CODCTR'))"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_CONTEM := "__cCodigo"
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

