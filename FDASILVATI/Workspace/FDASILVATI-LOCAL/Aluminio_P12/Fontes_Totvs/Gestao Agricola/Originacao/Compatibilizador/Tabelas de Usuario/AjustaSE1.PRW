#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaSE1()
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
/*Inicio da gravacao dos campos da tabela SE1*/
cAlias := "SE1"
cOrdem := "00"
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. X3_ARQUIVO = cAlias
		If AllTrim(X3_CAMPO) == "E1_CTROG"  .or. ;
		   AllTrim(X3_CAMPO) == "E1_ARMFIX" .or. ;
		   AllTrim(X3_CAMPO) == "E1_CODSAF" 
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
		Else
			if X3_ORDEM > cOrdem
			   cOrdem := X3_ORDEM
			Endif   
		EndIf
		dbSkip()
	EndDo
EndIf

cOrdem := Soma1(cOrdem)
cCampo := "E1_CTROG"
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "E1_CTROG"
    X3_TIPO    := "C"
    X3_TAMANHO := 6
    X3_TITULO  := "Ctr. Orig."
    X3_DESCRIC := "Contrato Originacao"
    X3_F3      := "NJR002"
    X3_VALID   := "Vazio().Or.ExistCpo('NJR')"
    X3_BROWSE  := "N"
    X3_CONTEXT := "R"
    X3_PROPRI  := "U"
    X3_USADO   := cUsadoOpc
    X3_RESERV  := cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
 cOrdem := Soma1(cOrdem)
 cCampo := "E1_ARMFIX"
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "E1_ARMFIX"
    X3_TIPO    := "C"
    X3_TAMANHO := 3
    X3_TITULO  := "Fix. Ctr."
    X3_DESCRIC := "Fixacao do Contrato"
    X3_BROWSE  := "N"
    X3_CONTEXT := "R"
    X3_PROPRI  := "U"
    X3_USADO   := cUsadoOpc
    X3_RESERV  := cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := Soma1(cOrdem)
cCampo := "E1_CODSAF"
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "E1_CODSAF"
    X3_TIPO    := "C"
    X3_TAMANHO := 15
    X3_TITULO  := "Cod. Safra"
    X3_DESCRIC := "Codigo da Safra"
    X3_F3      := "NJU"
    X3_VALID   := "Vazio().Or.ExistCpo('NJU')"
    X3_BROWSE  := "N"
    X3_PROPRI  := "U"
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
