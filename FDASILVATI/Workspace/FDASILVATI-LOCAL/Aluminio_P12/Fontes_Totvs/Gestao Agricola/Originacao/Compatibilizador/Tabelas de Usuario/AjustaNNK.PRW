#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNNK()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices NNK

@param: 	Nil
@author: 	Agroindustria
@since: 	22/09/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSIX()

Local cAlias 	:= ""
Local cOrdem 	:= ""

/*==============================================================================*/
cAlias := "NNK"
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
	CHAVE     := "NNK_FILIAL+NNK_CODTAB+NNK_CODDES+NNK_SEQ"
	DESCRICAO := "Cod Tabela + Cod Desconto + Sequencia"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NNK_FILIAL+NNK_CODTAB+NNK_CODDES+STR(NNK_PERFIM)"     // indice 2
	DESCRICAO := "Tabela + Desconto + PercFim"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )

/*==============================================================================*/

/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela NNK

@param: 	Nil
@author: 	Agroindustria
@since: 	22/09/2015
@Uso: 		SIGAAGR - Originação de Grãos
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
Local cCampo     := ""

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
/*Inicio da gravacao dos campos da tabela NNK*/
/*------------------------------------------------------------------------------*/
cAlias := "NNK"
cOrdem := "00"
cCampo := "NNK_PERINI"
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. X3_ARQUIVO = cAlias
		If AllTrim(X3_CAMPO) == cCampo
			cOrdem := X3_ORDEM
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
		Else
			cOrdem := Soma1(cOrdem)
		EndIf
		dbSkip()
	EndDo
EndIf
dbAppend()
	X3_ARQUIVO	:= cAlias
	X3_ORDEM	:= cOrdem
	X3_CAMPO	:= cCampo
	X3_TIPO		:= "N"
	X3_TAMANHO	:= 8
	X3_DECIMAL  := 2
	X3_TITULO	:= "Inicial"
	X3_DESCRI	:= "Valor Inicial"
	X3_PICTURE	:= '@E 99,999.99'	
	X3_VALID    := 'AGRA035DES()'
	X3_PROPRI   := "S"
	X3_BROWSE	:= "S"
	X3_CONTEXT	:= "R"
	X3_VISUAL   := "A"	
	X3_USADO  	:= cUsadoOpc
	X3_RESERV 	:= cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := "00"
cCampo := "NNK_PERFIM"
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. X3_ARQUIVO = cAlias
		If AllTrim(X3_CAMPO) == cCampo
			cOrdem := X3_ORDEM
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
		Else
			cOrdem := Soma1(cOrdem)
		EndIf
		dbSkip()
	EndDo
EndIf
dbAppend()
	X3_ARQUIVO	:= cAlias
	X3_ORDEM	:= cOrdem
	X3_CAMPO	:= cCampo
	X3_TIPO		:= "N"
	X3_TAMANHO	:= 8
	X3_DECIMAL  := 2
	X3_TITULO	:= "Final"
	X3_DESCRI	:= "Valor Final"
	X3_PICTURE	:= '@E 99,999.99'	
	X3_VALID    := 'AGRA035DES()'
	X3_PROPRI   := "S"
	X3_BROWSE	:= "S"
	X3_CONTEXT	:= "R"
	X3_VISUAL   := "A"	
	X3_USADO  	:= cUsadoOpc
	X3_RESERV 	:= cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := "00"
cCampo := "NNK_DESRES"
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. X3_ARQUIVO = cAlias
		If AllTrim(X3_CAMPO) == cCampo
			cOrdem := X3_ORDEM
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
		Else
			cOrdem := Soma1(cOrdem)
		EndIf
		dbSkip()
	EndDo
EndIf
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := cCampo
	X3_TIPO    := "C"
	X3_TAMANHO := 40	
	X3_TITULO  := "Des Resultado"
	X3_DESCRIC := "Descrição Resultado"
	X3_VISUAL  := "A"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_PICTURE	:= "@!"	
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := "00"
cCampo := "NNK_TABALT"
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. X3_ARQUIVO = cAlias
		If AllTrim(X3_CAMPO) == cCampo
			cOrdem := X3_ORDEM
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
		Else
			cOrdem := Soma1(cOrdem)
		EndIf
		dbSkip()
	EndDo
EndIf
dbAppend()
	X3_ARQUIVO	:= cAlias
	X3_ORDEM	:= cOrdem
	X3_CAMPO	:= cCampo
	X3_TIPO	:= "C"
	X3_TAMANHO	:= 6
	X3_TITULO	:= "Tabela Alt"
	X3_DESCRI	:= "Tabela Alternativa"
	X3_PICTURE	:= "@!"	
	X3_F3		:= "NNI"
	X3_VALID   := "Vazio().or.ExistCpo('NNI') .and. AGRA035GAT()"
	X3_BROWSE	:= "N"
	X3_CONTEXT	:= "R"	
	X3_USADO  	:= cUsadoOpc
	X3_RESERV 	:= cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := "00"
cCampo := "NNK_PROALT"
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. X3_ARQUIVO = cAlias
		If AllTrim(X3_CAMPO) == cCampo
			cOrdem := X3_ORDEM
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
		Else
			cOrdem := Soma1(cOrdem)
		EndIf
		dbSkip()
	EndDo
EndIf
dbAppend()
	X3_ARQUIVO	:= cAlias
	X3_ORDEM	:= cOrdem
	X3_CAMPO	:= cCampo
	X3_TIPO		:= "C"
	X3_TAMANHO	:= 15
	X3_TITULO	:= "Produto Alt"
	X3_DESCRI	:= "Produto Alternativo"
	X3_PICTURE	:= "@!"	
	X3_BROWSE	:= "N"
	X3_VISUAL	:= "A"
	X3_CONTEXT	:= "R"
	X3_F3		:= "SB1"
	X3_VALID   	:= "Vazio().or.ExistCpo('SB1') .and. AGRA035PRAT()"	
	X3_RELACAO	:= "Posicione('NNI',1,xFilial('NNI')+NNK->NNK_TABALT,'NNI_CODPRO')" 
	x3_WHEN		:= "If(type('lNNKPROALT')!='U',lNNKPROALT,.T.)"
	X3_USADO  	:= cUsadoOpc
	X3_RESERV 	:= cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := "00"
cCampo := "NNK_TIPRES"
dbGoTop()
If dbSeek(cAlias)
      While .Not. Eof() .And. X3_ARQUIVO = cAlias
            If AllTrim(X3_CAMPO) == cCampo
                  cOrdem := X3_ORDEM
                  If RLock()
                        dbDelete()
                        dbUnLock()
                  EndIf
            Else
                  cOrdem := Soma1(cOrdem)
            EndIf
            dbSkip()
      EndDo
EndIf
dbAppend()
      X3_ARQUIVO := cAlias
      X3_ORDEM   := cOrdem
      X3_CAMPO   := cCampo
      X3_TIPO    := "C"
      X3_TAMANHO := 3
      X3_TITULO  := "Tip.Res."
      X3_DESCRIC := "Tipo da Reserva"
      X3_F3      := "NJ2"
      X3_VALID   := "Vazio().Or.ExistCpo('NJ2')"
      X3_TRIGGER := "S"
      X3_BROWSE  := "S"
      X3_PROPRI  := "S"
      X3_FOLDER  := "1"
      X3_USADO   := cUsadoOpc
      X3_RESERV  := cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := "00"
cCampo := "NNK_TIPDES"
dbGoTop()
If dbSeek(cAlias)
      While .Not. Eof() .And. X3_ARQUIVO = cAlias
            If AllTrim(X3_CAMPO) == cCampo
                  cOrdem := X3_ORDEM
                  If RLock()
                        dbDelete()
                        dbUnLock()
                  EndIf
            Else
                  cOrdem := Soma1(cOrdem)
            EndIf
            dbSkip()
      EndDo
EndIf
dbAppend()
      X3_ARQUIVO := cAlias
      X3_ORDEM   := cOrdem
      X3_CAMPO   := cCampo
      X3_TIPO    := "C"
      X3_TAMANHO := 30
      X3_PICTURE := "@!"
      X3_TITULO  := "Desc.Res."
      X3_DESCRIC := "Descrição do Tipo da Reserva"
      X3_VISUAL  := "V"
      X3_BROWSE  := "S"
      X3_PROPRI  := "S"
      X3_FOLDER  := "1"
      X3_USADO   := cUsadoOpc
      X3_RESERV  := cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := "00"
cCampo := "NNK_PERRET"
dbGoTop()
If dbSeek(cAlias)
      While .Not. Eof() .And. X3_ARQUIVO = cAlias
            If AllTrim(X3_CAMPO) == cCampo
                  cOrdem := X3_ORDEM
                  If RLock()
                        dbDelete()
                        dbUnLock()
                  EndIf
            Else
                  cOrdem := Soma1(cOrdem)
            EndIf
            dbSkip()
      EndDo
EndIf
dbAppend()
      X3_ARQUIVO := cAlias
      X3_ORDEM   := cOrdem
      X3_CAMPO   := cCampo
      X3_TIPO    := "N"
      X3_TAMANHO := 5
      X3_DECIMAL := 2
      X3_PICTURE := "@E 99.99"
      X3_TITULO  := "% Retenção"
      X3_DESCRIC := "Percentual Retenção"
      X3_VALID   := "Positivo()"     // vai reter automático quando o resultado da análise tiver um percentual > 0 e um tipo de reserva
      X3_BROWSE  := "S"
      X3_USADO   := cUsadoOpc
      X3_RESERV  := cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
/*------------------------------------------------------------------------------*/
TcInternal( 25, 'CLOB' )
X31UpdTable( cAlias )
If __GetX31Error()
	Alert( __GetX31Trace() )
EndIf
TcInternal( 25, 'OFF' )
/*==============================================================================*/

Return( Nil )

/** {Protheus.doc} AjustaSX7
Função para compatibilizar o dicionario de gatilhos da tabela NNK

@param: 	Nil
@author: 	Inovação - Agroindústria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX7()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NNK_"
dbGoTop()
While .Not. Eof()
	If X7_CAMPO $ "NNK_TIPRES"  .And. X7_PROPRI = "S" 
		If RLock()
			dbDelete()
			dbUnLock()
		EndIf
	EndIf
	dbSkip()
EndDo
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NNK_TIPRES"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ2->NJ2_DESCRI"
	X7_CDOMIN  := "NNK_TIPDES"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ2"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ2')+M->NNK_TIPRES"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )

/** {Protheus.doc} AjustaSXB
Função para compatibilizar o dicionario de consulta padrao da tabela NNK

@param: 	Nil
@author: 	Inovação - Agroindústria
@since: 	01/06/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSXB()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NNKC"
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
      XB_DESCRI := "SubItens Tab Classif"
      XB_CONTEM := ""
dbUnLock()
dbAppend()
      XB_ALIAS  := cAlias
      XB_TIPO   := "2"
      XB_SEQ    := "01"
      XB_COLUNA := "01"
      XB_DESCRI := "SubItens Tab Classif"
      XB_CONTEM := "OGA250NNKF3(FwFldGet('NJJ_TABELA'),FwFldGet('NJK_CODDES'))"
dbUnLock()
dbAppend()
      XB_ALIAS  := cAlias
      XB_TIPO   := "5"
      XB_SEQ    := "01"
      XB_CONTEM := "__nResOGA250"
dbUnLock()
/*==============================================================================*/

Return( Nil )

