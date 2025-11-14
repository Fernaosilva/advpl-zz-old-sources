#INCLUDE "protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function OGAjusSX1()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSX1
Função para compatibilizar o dicionario de perguntas para rotinas e relatórios

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX1()
Local cPergunta := ""
Local cOrdem	:= ""

/*==============================================================================*/
cPergunta 	:= "OGA050001"
cOrdem 		:= "00"
dbGotop()
If dbSeek( cPergunta )
	While .Not. Eof() .And. X1_GRUPO = cPergunta
		If RLock()
			dbDelete()
			dbUnLock()
		EndIf	
		dbSkip()
	EndDo
EndIf
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Balança            ?"
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "C"
	X1_TAMANHO := 6
	X1_GSC     := "G"
	X1_VALID   := "ExistCpo('DX5')"
	X1_VAR01   := "mv_par" + cOrdem
	X1_F3      := "DX5"
dbUnLock()
/*==============================================================================*/

/*==============================================================================*/
cPergunta 	:= "OGA2500001"
cOrdem 		:= "00"
dbGotop()
If dbSeek( cPergunta )
	While .Not. Eof() .And. X1_GRUPO = cPergunta
		If RLock()
			dbDelete()
			dbUnLock()
		EndIf	
		dbSkip()
	EndDo
EndIf
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Safra            ?"
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "C"
	X1_TAMANHO := 15
	X1_GSC     := "G"
	X1_VALID   := "ExistCpo('NJU')"
	X1_VAR01   := "mv_par" + cOrdem
	X1_F3      := "NJU"
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Produto            ?"
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "C"
	X1_TAMANHO := 15
	X1_GSC     := "G"
	X1_VALID   := "ExistCpo('SB1')"
	X1_VAR01   := "mv_par" + cOrdem
	X1_F3      := "SB1"
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Tabela            ?"
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "C"
	X1_TAMANHO := 6
	X1_GSC     := "G"
	X1_VALID   := "ExistCpo('NNI')"
	X1_VAR01   := "mv_par" + cOrdem
	X1_F3      := "NNI"
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Local            ?"
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "C"
	X1_TAMANHO := 6
	X1_GSC     := "G"
	X1_VAR01   := "mv_par" + cOrdem
dbUnLock()
/*==============================================================================*/

/*==============================================================================*/
cPergunta 	:= "OGR160001"
cOrdem 		:= "00"
dbGotop()
If dbSeek( cPergunta )
	While .Not. Eof() .And. X1_GRUPO = cPergunta
		If RLock()
			dbDelete()
			dbUnLock()
		EndIf	
		dbSkip()
	EndDo
EndIf
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Entidade           ?"
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "C"
	X1_TAMANHO := TamSX3("A1_COD")[1]
	X1_GSC     := "G"
	X1_VAR01   := "mv_par" + cOrdem
	X1_F3      := "NJ0"
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Loja               ?"
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "C"
	X1_TAMANHO := TamSX3("A1_LOJA")[1]
	X1_GSC     := "G"
	X1_VAR01   := "mv_par" + cOrdem
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Safra              ?"
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "C"
	X1_TAMANHO := 15
	X1_GSC     := "G"
	X1_VAR01   := "mv_par" + cOrdem
	X1_F3      := "NJU"
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Saldo              ?"
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "N"
	X1_TAMANHO := 1
	X1_GSC     := "C"
	X1_VAR01   := "mv_par" + cOrdem
	X1_DEF01   := "Fisico"
	X1_DEF02   := "Fiscal"
	X1_DEF03   := "Fisico+Fiscal"
dbUnLock()
/*==============================================================================*/

/*==============================================================================*/
cPergunta 	:= "OGA385001"
cOrdem 		:= "00"
dbGotop()
If dbSeek( cPergunta )
	While .Not. Eof() .And. X1_GRUPO = cPergunta
		If RLock()
			dbDelete()
			dbUnLock()
		EndIf	
		dbSkip()
	EndDo
EndIf
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Entidade De?"
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "C"
	X1_TAMANHO := TamSX3("A1_COD")[1]
	X1_GSC     := "G"
	X1_VAR01   := "mv_par" + cOrdem
	X1_F3      := "NJ0_1"
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Entidade Ate?"
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "C"
	X1_TAMANHO := TamSX3("A1_COD")[1]
	X1_GSC     := "G"
	X1_VAR01   := "mv_par" + cOrdem
	X1_F3      := "NJ0_1"
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Nome Entidade De?"
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "C"
	X1_TAMANHO := 40
	X1_GSC     := "G"
	X1_VAR01   := "mv_par" + cOrdem
	X1_F3      := "NJ0_2"
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Nome Entidade Ate?"
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "C"
	X1_TAMANHO := 40
	X1_GSC     := "G"
	X1_VAR01   := "mv_par" + cOrdem
	X1_F3      := "NJ0_2"
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Loja De?"
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "C"
	X1_TAMANHO := TamSX3("A1_LOJA")[1]
	X1_GSC     := "G"
	X1_VAR01   := "mv_par" + cOrdem
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Loja Ate?"
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "C"
	X1_TAMANHO := TamSX3("A1_LOJA")[1]
	X1_GSC     := "G"
	X1_VAR01   := "mv_par" + cOrdem
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Classe: "
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "N"
	X1_TAMANHO := 1
	X1_GSC     := "C"
	X1_VAR01   := "mv_par" + cOrdem
	X1_DEF01   := "Proprio"
	X1_DEF02   := "Cooperado"
	X1_DEF03   := "Terceiro"
	X1_DEF04   := "Todos"
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Associado a outro Modelo? "
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "N"
	X1_TAMANHO := 1
	X1_GSC     := "C"
	X1_VAR01   := "mv_par" + cOrdem
	X1_DEF01   := "Não"
	X1_DEF02   := "Sim"
	X1_DEF03   := "Ambos"
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Liminar de Funrural? "
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "N"
	X1_TAMANHO := 1
	X1_GSC     := "C"
	X1_VAR01   := "mv_par" + cOrdem
	X1_DEF01   := "Não"
	X1_DEF02   := "Sim"
	X1_DEF03   := "Ambos"
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Entidade Associada De?"
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "C"
	X1_TAMANHO := TamSX3("A1_COD")[1]
	X1_GSC     := "G"
	X1_VAR01   := "mv_par" + cOrdem
	X1_F3      := "NJ0_1"
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X1_GRUPO   := cPergunta
	X1_ORDEM   := cOrdem
	X1_PERGUNT := "Entidade Associada Ate?"
	X1_VARIAVL := "mv_ch" + cOrdem
	X1_TIPO    := "C"
	X1_TAMANHO := TamSX3("A1_COD")[1]
	X1_GSC     := "G"
	X1_VAR01   := "mv_par" + cOrdem
	X1_F3      := "NJ0_1"
dbUnLock()
/*==============================================================================*/

Return( Nil )