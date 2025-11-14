 #INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNKQ()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Fernanda Vieira
@since: 	10/10/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSIX()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NKQ"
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
	CHAVE     := "NKQ_FILIAL+NKQ_CODTSE+NKQ_ITETSE"
	DESCRICAO := "Codigo+Item"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKQ_FILIAL+NKQ_CODTSE+NKQ_ATIVO+NKQ_ORDEM"
	DESCRICAO := "Codigo+Ativo+Ordem"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )

/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Fernanda Vieira
@since: 	10/10/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/


Static Function AjustaSX2()
Local cAlias   := ""
Local cTabela  := ""
Local cModo    := ""
Local cModoUn  := ""
Local cModoEmp := ""

/*==============================================================================*/
cAlias   := "NKQ"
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
	X2_NOME    := "Itens da Tabela de Serviços"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUn
	X2_MODOEMP := cModoEmp
	X2_UNICO   := "NKQ_FILIAL+NKQ_CODTSE+NKQ_ITETSE"
dbUnLock()
If lApagarCB; TCDelFile(cTabela); EndIf
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Fernanda Vieira
@since: 	10/10/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX3()
Local cUsadoNao  	:= "" 
Local cReservNao 	:= "" 
Local cUsadoKey  	:= "" 
Local cReservKey 	:= "" 
Local cUsadoObr  	:= "" 
Local cReservObr 	:= "" 
Local cUsadoOpc  	:= "" 
Local cReservOpc 	:= "" 
Local cAlias		:= ""
Local cOrdem		:= "" 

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
cAlias := "NKQ"
cOrdem := "00" 
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. X3_ARQUIVO = cAlias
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
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKQ_FILIAL"
	X3_TIPO    := "C"
	X3_TAMANHO := FwSizeFilial()
	X3_TITULO  := "Filial"
	X3_DESCRIC  := "Filial"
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
	X3_CAMPO   := "NKQ_CODTSE"
	X3_TIPO    := "C"
	X3_TAMANHO := 4
	X3_PICTURE := "@!"
	X3_TITULO  := "Tab.Serviço"
	X3_DESCRIC := "Codigo da Tabela Serviços"
	X3_VISUAL  := "V"
	X3_VALID   := "ExistCpo('NKP')"
	X3_RELACAO := "NKP->NKP_CODTSE"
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
	X3_CAMPO   := "NKQ_ITETSE"
	X3_TIPO    := "C"
	X3_PROPRI  := "S"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Sequencia"
	X3_DESCRIC := "Sequencia Tabela de Serviços"
	X3_RELACAO := ""
	X3_VISUAL  := ""
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKQ_ORDEM"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_PICTURE := "@!"
	X3_TITULO  := "Ord.Cálculo"
	X3_DESCRIC := "Ordem Cálculo"
	X3_VISUAL  := ""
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
	X3_CAMPO   := "NKQ_CODDES"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Despesa"
	X3_DESCRIC  := "Codigo do Tipo da Despesa"
	X3_F3      := "NJT"
	X3_VALID   := "ExistCpo('NJT')"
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
	X3_CAMPO   := "NKQ_DESDES"
	X3_TIPO    := "C"
	X3_TAMANHO := 40
	X3_PICTURE := "@!"
	X3_TITULO  := "Descricao"
	X3_DESCRIC := "Descricao do Tipo da Despesa"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NJT',1,XFILIAL('NJT')+NKQ->NKQ_CODDES,'NJT_DESCRI'),' ')"
	X3_INIBRW  := "POSICIONE('NJT',1,XFILIAL('NJT')+NKQ->NKQ_CODDES,'NJT_DESCRI')"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NKQ_FATGER"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Fato Gerador"
	X3_DESCRIC := "Fato Gerador"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('012')"
	X3_CBOX    := "0=Entrada;1=Saída;2=Saldo"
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
	X3_CAMPO   := "NKQ_FATMUL"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Fat.Multipl"
	X3_DESCRIC := "Fator Multiplicador Tarifa"
	X3_RELACAO := "'0'"
	X3_VALID   := "Pertence('01')"
	X3_CBOX    := "0=Peso;1=Unidade"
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
	X3_CAMPO   := "NKQ_TIPPES"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Tipo Peso"
	X3_DESCRIC  := "Tipo Peso"
	X3_RELACAO := "'0'"
	X3_VALID   := "Pertence('01')"
	X3_CBOX    := "0=Líquido;1=Bruto"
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
	X3_CAMPO   := "NKQ_CONFIS"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Contr Físico"
	X3_DESCRIC  := "Inside sobre Tipo de Controle Físico"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('01')"
	X3_CBOX    := "0=Não;1=Sim"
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
	X3_CAMPO   := "NKQ_CONSIM"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Contr Simbol"
	X3_DESCRIC := "Inside sobre Tipo de Controle Simbólico"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('01')"
	X3_CBOX    := "0=Não;1=Sim"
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
	X3_CAMPO   := "NKQ_ATIVO"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Ativo"
	X3_DESCRIC := "Ativo"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('01')"
	X3_CBOX    := "0=Não;1=Sim"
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
	X3_CAMPO   := "NKQ_DIACAR"
	X3_TIPO    := "N"
	X3_TAMANHO := 3
	X3_DECIMAL := 0
	X3_PICTURE := "@E 999"
	X3_TITULO  := "Dias Carenc"
	X3_DESCRIC := "Dias Carência"
	X3_WHEN    := "M->NKQ_FATGER='1'.Or.M->NKQ_FATGER='2'"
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
	X3_CAMPO   := "NKQ_TIPCAR"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Tip.Carenc"
	X3_DESCRIC := "Tipo Carência"
	X3_WHEN    := "M->NKQ_FATGER='1'.Or.M->NKQ_FATGER='2'"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('01')"
	X3_CBOX    := "0=Primeira Entrega;1=Cada Entrega"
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
	X3_CAMPO   := "NKQ_TIPCOB"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Tip.Cobrança"
	X3_DESCRIC := "Tipo Cobrança"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('01')"
	X3_CBOX    := "0=Valor;1=Retenção"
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
	X3_CAMPO   := "NKQ_PERRET"
	X3_TIPO    := "N"
	X3_TAMANHO := 9
	X3_DECIMAL := 5
	X3_PICTURE := "@E 999.99999"
	X3_TITULO  := "Perc Ret"
	X3_DESCRIC := "Percentual de Retenção"
	X3_WHEN    := "M->NKQ_TIPCOB='1'"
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
	X3_CAMPO   := "NKQ_TIPRET"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Tip.Ret."
	X3_DESCRIC := "Tipo Retenção"
	X3_WHEN    := "M->NKQ_TIPCOB='1'"
	X3_RELACAO := "'0'"
	X3_VALID   := "Pertence('01')"
	X3_CBOX    := "0=Quebra Técnica;1=Cobrança"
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
	X3_CAMPO   := "NKQ_DESCPE"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Descto.Per."
	X3_DESCRIC := "Desconta Período"
	X3_WHEN    := "M->NKQ_TIPCOB='1'"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('01')"
	X3_CBOX    := "0=Não;1=Sim"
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
	X3_CAMPO   := "NKQ_VALTAR"
	X3_TIPO    := "N"
	X3_TAMANHO := 15
	X3_DECIMAL := 5
	X3_PICTURE := "@E 999,999,999.99999"
	X3_TITULO  := "Valor Tarifa"
	X3_DESCRIC := "Valor Tarifa"
	X3_WHEN    := "M->NKQ_TIPCOB='0'"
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
	X3_CAMPO   := "NKQ_UMTAR"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_PICTURE := "@!"
	X3_TITULO  := "Unid.Med."
	X3_DESCRIC := "Unidade de Medida Tarifa"
	X3_F3      := "SAH"
	X3_VALID   := "ExistCpo('SAH')"
	X3_WHEN    := "M->NKQ_TIPCOB='0'"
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
	X3_CAMPO   := "NKQ_PERCOB"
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
	X3_CAMPO   := "NKQ_FATMPE"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Fat.Mult.Per."
	X3_DESCRIC := "Fator Multiplicador Período"
	X3_RELACAO := "'0'"
	X3_VALID   := "Pertence('01')"
	X3_CBOX    := "0=Qt.Períodos;1=Unidade"
	X3_WHEN    := "M->NKQ_FATGER='1'.Or.M->NKQ_FATGER='2'"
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
	X3_CAMPO   := "NKQ_PEPARC"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Cob.Per.Par."
	X3_DESCRIC := "Cobrança Período Parcial"
	X3_RELACAO := "'0'"
	X3_VALID   := "Pertence('012')"
	X3_CBOX    := "0=Livre;1=Cheia;2=Proporcional"
	X3_WHEN    := "M->NKQ_FATGER >= '1' .AND. M->NKQ_FATMPE = '0'"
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
	X3_CAMPO   := "NKQ_APROV"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Aprovação"
	X3_DESCRIC := "Aprovação"
	X3_RELACAO := "'0'"
	X3_VALID   := "Pertence('01')"
	X3_CBOX    := "0=Automática;1=Manual"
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
	X3_CAMPO   := "NKQ_COTCAR"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Cont Caren"
	X3_DESCRIC := "Contagem Carencia"
	X3_RELACAO := "'0'"
	X3_VALID   := "Pertence('01')"
	X3_CBOX    := "0=Dias Corridos;1=Quinzenal"
	X3_WHEN    := "M->NKQ_FATGER='1'.Or.M->NKQ_FATGER='2'"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_PROPRI  := "S"
	X3_TRIGGER := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/

TcInternal( 25, 'CLOB' )
X31UpdTable( cAlias )
If __GetX31Error()
	Alert( __GetX31Trace() )
EndIf
TcInternal( 25, 'OFF' )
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
Local cAlias  := ""
Local lTabPDR := .t.

/*==============================================================================*/
cAlias := "NKQ_"
dbGoTop()
While .Not. Eof()
	If cAlias = Substr( X7_CAMPO, 1, 4 )
		If RLock()
			dbDelete()
			dbUnLock()
		EndIf
	EndIf
	dbSkip()
EndDo
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKQ_CODDES"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJT->NJT_DESCRI"
	X7_CDOMIN  := "NKQ_DESDES"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJT"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJT')+M->NKQ_CODDES"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKQ_COTCAR"
	X7_SEQUENC := "001"
	X7_REGRA   := "IIF(M->NKQ_COTCAR=='1',15,M->NKQ_DIACAR)"
	X7_CDOMIN  := "NKQ_DIACAR"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_ALIAS   := ""
	X7_ORDEM   := 1
	X7_CHAVE   := ""
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )

/** {Protheus.doc} AjustaSXA
Função para compatibilizar o dicionario de grupos dos campos da tabela

@param: 	Nil
@author: 	Fernando Pereira Leite
@since: 	07/11/2013
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSXA()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NKQ"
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

Return( Nil )


/** {Protheus.doc} AjustaSXB
Função para compatibilizar o dicionario de consulta padrao da tabela

@param: 	Nil
@author: 	Fernanda Vieira
@since: 	10/10/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSXB()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NKQ   "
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
/*==============================================================================*/
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "1"
	XB_SEQ    := "01"
	XB_COLUNA := "DB"
	XB_DESCRI := "Tabela de Serviços"
	XB_CONTEM := "NKQ"
dbUnLock()

dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Cod Serv"
	XB_CONTEM := ""
dbUnLock()

dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := "Item"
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
	XB_CONTEM := "NKP_CODTSE"
dbUnLock()

dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := "Item"
	XB_CONTEM := "NKQ_ITETSE"
dbUnLock()

dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "03"
	XB_DESCRI := "Despesa"
	XB_CONTEM := "NKQ_DESDES"
dbUnLock()

dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := ""
	XB_CONTEM := "NKQ->NKP_CODTSE"
dbUnLock()

dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := ""
	XB_CONTEM := "NKQ->NKP_ITETSE"
dbUnLock()
/*==============================================================================*/

Return( Nil )



