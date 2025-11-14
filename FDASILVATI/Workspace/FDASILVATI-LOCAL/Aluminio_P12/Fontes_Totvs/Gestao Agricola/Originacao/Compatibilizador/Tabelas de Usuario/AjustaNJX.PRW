#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNJX()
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
cAlias := "NJX"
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
	CHAVE     := "NJX_FILIAL+NJX_CODMOD"
	DESCRICAO := "Codigo"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJX_FILIAL+NJX_CODSAF+NJX_CODPRO+NJX_TIPO+NJX_CODMOD"
	DESCRICAO := "Safra+Cod.Pro.+Cod.Esp.+Tipo+Codigo"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJX_FILIAL+NJX_MODAL+NJX_CODPRO" 
	DESCRICAO := "Modalidade+Produto"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJX_FILIAL+NJX_TIPO+NJX_CODTSE" //"NJX_FILIAL+NJX_TIPO+NJX_CODTSE"
	DESCRICAO := "Tipo+Tab.Serviço"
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
Local cAlias   := ""
Local cTabela  := ""
Local cModo    := ""
Local cModoUn  := ""
Local cModoEmp := ""

/*==============================================================================*/
cAlias   := "NJX"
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
	X2_NOME    := "Modelo de Contrato"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUn
	X2_MODOEMP := cModoEmp
	X2_UNICO   := "NJX_FILIAL+NJX_CODMOD"
dbUnLock()
If lApagarCB; TCDelFile( cTabela ); EndIf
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
	Local cUsadokey  := ""
	Local cReservkey := ""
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
	cUsadokey  		:= X3_USADO
	cReservkey 		:= X3_RESERV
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
cAlias := "NJX"
cOrdem := "00" 
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. X3_ARQUIVO = cAlias
		If X3_PROPRI <> "U"
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
		Endif
		dbSkip()
	EndDo
EndIf
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJX_FILIAL"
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
	X3_CAMPO   := "NJX_CODMOD"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Codigo"
	X3_DESCRIC := "Codigo do Modelo"
	X3_VALID   := "ExistChav('NJX',M->NJX_CODMOD)"
	X3_RELACAO := "GetSXENum('NJX','NJX_CODMOD')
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
	X3_CAMPO   := "NJX_DESCRI"
	X3_TIPO    := "C"
	X3_TAMANHO := 40
	X3_PICTURE := "@!"
	X3_TITULO  := "Descrição"
	X3_DESCRIC := "Descrição do Modelo"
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
	X3_CAMPO   := "NJX_TIPO"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Tipo"
	X3_DESCRIC := "Tipo do Contrato"
	X3_VALID   := "Pertence('1234')"
	X3_CBOX    := "1=Compra;2=Venda;3=Armazenagem De 3;4=Armazenagem Em 3"	
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_WHEN    := "INCLUI"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()

/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJX_OPETRI"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Triangular"
	X3_DESCRIC := "Operacao Triangular"
	X3_RELACAO := "'2'"
	X3_CBOX    := "1=Sim;2=Nao"
	X3_VALID   := "Pertence('12')"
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
	X3_CAMPO   := "NJX_OPEFUT"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Op.Ven.Fut."
	X3_DESCRIC := "Operacao Venda Futura"
	X3_RELACAO := "'2'"
	X3_CBOX    := "1=Sim;2=Nao"
	X3_VALID   := "Pertence('12')"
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
	X3_CAMPO   := "NJX_CODSAF"
	X3_TIPO    := "C"
	X3_TAMANHO := 15
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod. Safra"
	X3_DESCRIC := "Codigo da Safra"
	X3_TRIGGER := "S"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_F3      := "NJU"
	X3_VALID   := "ExistCpo('NJU')"
	X3_WHEN    := "INCLUI"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJX_CODPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "B1_COD" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Prod."
	X3_DESCRIC := "Codigo do Produto"
	X3_F3      := "SB1"
	X3_VALID   := "ExistCpo('SB1', M->NJX_CODPRO)"
	X3_VISUAL  := ""
	X3_TRIGGER := "S"	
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
	X3_CAMPO   := "NJX_DESPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "B1_DESC" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Des.Prod."
	X3_DESCRIC := "Descricao do Produto"
	X3_INIBRW  := "POSICIONE('SB1',1,XFILIAL('SB1')+NJX->NJX_CODPRO,'B1_DESC')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('SB1',1,XFILIAL('SB1')+NJX->NJX_CODPRO,'B1_DESC'),' ')"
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
	X3_CAMPO   := "NJX_UM1PRO"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_PICTURE := "@!"
	X3_TITULO  := "Unid.Med."
	X3_DESCRIC := "Unidade de Medida do Produto"
	X3_F3      := "SAH"
	X3_VALID   := "ExistCpo('SAH')"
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
	X3_CAMPO   := "NJX_TABELA"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Tabela"
	X3_DESCRIC := "Tabela de Descontos"
	X3_F3      := "NNI"
	X3_VALID   := "ExistCpo('NNI',M->NJX_TABELA)"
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
	X3_CAMPO   := "NJX_OPEFIS"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_TITULO  := "Oper.Fis."
	X3_DESCRIC := "Codigo Operacao Fiscal"
	X3_F3      := "DJ"
	X3_VALID   := "ExistCpo('SX5','DJ'+M->NJX_OPEFIS)"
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
	X3_CAMPO   := "NJX_TESEST"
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
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJX_TESFIN"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "TES Fin."
	X3_DESCRIC := "Cod. TES p/ Mov. Financeira"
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
	X3_CAMPO   := "NJX_TIPEMB"
	X3_TIPO    := "C"
	X3_TAMANHO := 15
	X3_PICTURE := "@!"
	X3_TITULO  := "Tipo Emb."
	X3_DESCRIC := "Tipo de Embalagem"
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
	X3_CAMPO   := "NJX_MSGNFS"
	X3_TIPO    := "C"
	X3_TAMANHO := 60
	X3_PICTURE := "@!"
	X3_TITULO  := "Msg. p/ NFs"
	X3_DESCRIC := ""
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
	X3_CAMPO   := "NJX_TPFRET"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "X"
	X3_TITULO  := "Tp. Frete"
	X3_DESCRIC := "Tipo do Frete"
	X3_RELACAO := "'C'"
	X3_CBOX    := "C=CIF;F=FOB;T=Por conta terceiros;S=Sem frete"
	X3_VALID   := "Pertence('CFTS')"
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
	X3_CAMPO   := "NJX_CODIDX"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Indice"
	X3_DESCRIC := "Indice de Mercado"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_F3      := "NK0"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJX_VLRBAS"
	X3_TIPO    := TamSx3('D1_VUNIT')[3]
	X3_TAMANHO := TamSx3('D1_VUNIT')[1]
	X3_DECIMAL := TamSx3('D1_VUNIT')[2]	
	X3_PICTURE := fGetSx3('D1_VUNIT','X3_PICTURE')
	X3_TITULO  := "Val.Base"
	X3_DESCRIC := "Valor Unitario Base"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := UsdVrUnObr
	X3_RESERV  := ResVrUnObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
   X3_ARQUIVO := cAlias
   X3_ORDEM   := cOrdem
   X3_CAMPO   := 'NJX_UMPRC'
   X3_TIPO    := "C"
   X3_TAMANHO := 2
   X3_PICTURE := "@!"
   X3_TITULO  := "UM. Preço"
   X3_DESCRI  := "Unidade de Medida de Preço"
   X3_F3      := "SAH"
   X3_VALID   := ""
   X3_BROWSE  := "N"
   X3_PROPRI  := "S"
   X3_VISUAL  := "V"
   X3_CONTEXT := "R"
   X3_FOLDER  := '1'
   X3_USADO   := cUsadoOpc
   X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJX_TRANSF"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Transfer.?"
	X3_DESCRIC := "Contrato de Transferencia"
	X3_RELACAO := "'2'"
	X3_VALID   := "Pertence('12')"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_CBOX    := "1=Sim;2=Nao"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)  
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJX_TESQTE"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "TES Q.Tec"
	X3_DESCRIC := "TES Ret. Q. Técnica"
	X3_F3      := "SF4"
	X3_VALID   := "Vazio().Or.ExistCpo('SF4')"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)  
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJX_TESRSI"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "TES Ret. Simb"
	X3_DESCRIC := "TES Ret. Simbolico"
	X3_F3      := "SF4"
	X3_VALID   := "Vazio().Or.ExistCpo('SF4')"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
       X3_ARQUIVO := cAlias
       X3_ORDEM   := cOrdem
       X3_CAMPO   := "NJX_CODTSE"
       X3_TIPO    := "C"
       X3_TAMANHO := 6
       X3_PICTURE := "@!"
       X3_TITULO  := "Tab.Serviço"
       X3_DESCRIC := "Código da Tabela de Serviço"
       X3_VALID   := "Vazio().Or.ExistCpo('NKP',M->NJX_CODTSE)"
       X3_F3      := "NKP"
       X3_WHEN    := "M->NJX_TIPO = '3'"
       X3_BROWSE  := "S"
       X3_PROPRI  := "S"
       X3_FOLDER  := "1"
       X3_TRIGGER := "S"
       X3_USADO   := cUsadoOpc
       X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
       X3_ARQUIVO := cAlias
       X3_ORDEM   := cOrdem
       X3_CAMPO   := "NJX_DESTSE"
       X3_TIPO    := "C"
       X3_TAMANHO := 40
       X3_PICTURE := "@!"
       X3_TITULO  := "Descricao"
       X3_DESCRIC := "Descricao da Tabela de Serviços"
       X3_RELACAO := "IF(!INCLUI,POSICIONE('NKP',1,XFILIAL('NKP')+NJX->NJX_CODTSE,'NKP_DESTSE'),' ')"
       X3_VISUAL  := "V"
       X3_CONTEXT := "V"
       X3_BROWSE  := "N"
       X3_PROPRI  := "S"
       X3_FOLDER  := "1"
       X3_USADO   := cUsadoOpc
       X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
       X3_ARQUIVO := cAlias
       X3_ORDEM   := cOrdem
       X3_CAMPO   := "NJX_MODAL"
       X3_TIPO    := "C"
       X3_TAMANHO := 6
       X3_PICTURE := "@!"
       X3_TITULO  := "Modalidade"
       X3_DESCRIC := "Modalidade do Contrato"
       X3_VALID   := "Vazio().Or.ExistCpo('NK5',M->NJX_MODAL)"
       X3_F3      := "NK5"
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
       X3_CAMPO   := "NJX_DESMOD"
       X3_TIPO    := "C"
       X3_TAMANHO := 25
       X3_PICTURE := "@!"
       X3_TITULO  := "Desc.Modal"
       X3_DESCRIC := "Descricao da Modalidade do Contrato"
       X3_RELACAO := "IF(!INCLUI,POSICIONE('NK5',1,XFILIAL('NK5')+NJX->NJX_MODAL,'NK5_DESMOD'),' ')"
       X3_VISUAL  := "V"
       X3_CONTEXT := "V"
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
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX7()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NJX_"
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
	X7_CAMPO   := "NJX_CODPRO"
	X7_SEQUENC := "001"
	X7_REGRA   := "SB1->B1_DESC"
	X7_CDOMIN  := "NJX_DESPRO"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "SB1"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('SB1')+M->NJX_CODPRO"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJX_CODPRO"
	X7_SEQUENC := "002"
	X7_REGRA   := "SB1->B1_UM"
	X7_CDOMIN  := "NJX_UM1PRO"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
       X7_CAMPO   := "NJX_CODTSE"
       X7_SEQUENC := "001"
       X7_REGRA   := "NKP->NKP_DESTSE"
       X7_CDOMIN  := "NJX_DESTSE"
       X7_TIPO    := "P"
       X7_SEEK    := "S"
       X7_ALIAS   := "NKP"
       X7_ORDEM   := 1
       X7_CHAVE   := "xFilial('NKP')+M->NJX_CODTSE"
       X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
       X7_CAMPO   := "NJX_MODAL"
       X7_SEQUENC := "001"
       X7_REGRA   := "NK5->NK5_DESMOD"
       X7_CDOMIN  := "NJX_DESMOD"
       X7_TIPO    := "P"
       X7_SEEK    := "S"
       X7_ALIAS   := "NK5"
       X7_ORDEM   := 1
       X7_CHAVE   := "xFilial('NK5')+M->NJX_MODAL"
       X7_PROPRI  := "S"
dbUnLock()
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
cAlias := "NJX"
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
cAlias := "NJX   "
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
	XB_DESCRI := "Modelos de Contrato"
	XB_CONTEM := "NJX"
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
	XB_CONTEM := "NJX_CODMOD"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := "Descricao"
	XB_CONTEM := "NJX_DESCRI"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := ""
	XB_CONTEM := "NJX->NJX_CODMOD"
dbUnLock()
/*==============================================================================*/

Return( Nil )

//Retorna o Vr. de Um campo da SX3,
//do Campo de referencia;
// Ex. preciso retornar o S3_usado do Cpo d1_cod
//Chamada da funcao fGetSx3('D1_COD', 'X3_USADO')

Static Function fgetSX3(cCpoRef, cCpoSX3Ret)
	Local aAreaAtu	:= GetArea()
	Local aAreaSX3 	:= SX3->(GetArea())
	Local xValor

	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))
	IF SX3->(dbSeek( cCpoRef ))
		xValor := &(cCpoSX3Ret)
	EndIF

	RestArea( aAreaSX3 )
	RestArea( aAreaAtu )

Return( xValor )

