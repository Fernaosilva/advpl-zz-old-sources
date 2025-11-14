#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaSB5()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Agroindustria
@since: 	30/06/2015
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
/*Inicio da gravacao dos campos da tabela SBZ*/
cAlias := "SB5"
cOrdem := "00"
cCampo := "B5_UMPRC"   // Unidade de medida para fixacao de preço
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
    X3_TAMANHO := 2
    X3_DECIMAL := 0
    X3_PICTURE := "@!"
    X3_TITULO  := "UM. Preço"
    X3_DESCRI  := "Unidade de Medido de Preço"
    X3_VALID   := "ExistCpo('SAH')"
    x3_F3      := "SAH"
    X3_BROWSE  := "N"
    X3_PROPRI  := "S"
    X3_VISUAL  := "A"
    X3_CONTEXT := "R"
    X3_FOLDER  := '8'
    X3_USADO   := cUsadoOpc
    X3_RESERV  := cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
TcInternal( 25, 'CLOB' )
X31UpdTable( cAlias )
If __GetX31Error()
    Alert( __GetX31Trace() )
EndIf
TcInternal( 25, 'OFF' )
/*==============================================================================*/

Return( Nil )
