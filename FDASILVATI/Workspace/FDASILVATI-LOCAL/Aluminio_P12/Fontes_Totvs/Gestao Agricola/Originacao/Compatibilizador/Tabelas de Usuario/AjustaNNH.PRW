#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNNH()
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
/*Inicio da gravacao dos campos da tabela NNH*/
cAlias := "NNH"
cOrdem := "00"
cCampo := "NNH_CODPRO"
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
    X3_TAMANHO := TamSX3( "B1_COD" )[ 1 ]
    X3_PICTURE := "@!"
    X3_TITULO  := "Cod.Prod."
    X3_DESCRIC := "Codigo do Produto"
    X3_F3      := "SB1"    
    X3_VALID   := "ExistCpo('SB1', M->NNH_CODPRO)"
    X3_VISUAL  := ""
    X3_TRIGGER := "S"
    X3_BROWSE  := "N"
    X3_FOLDER  := "2"
    X3_GRPSXG  := "030"
    X3_USADO   := cUsadoOpc
    X3_RESERV  := cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := "00"
cCampo := "NNH_DESPRO"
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
    X3_TAMANHO := TamSX3( "B1_DESC" )[ 1 ]
    X3_PICTURE := "@!"
    X3_TITULO  := "Des.Prod."
    X3_DESCRIC := "Descricao do Produto"
    X3_INIBRW  := "POSICIONE('SB1',1,XFILIAL('SB1')+NNH->NNH_CODPRO,'B1_DESC')"
    X3_RELACAO := "IF(!INCLUI,POSICIONE('SB1',1,XFILIAL('SB1')+NNH->NNH_CODPRO,'B1_DESC'),' ')"
    X3_CONTEXT := "V"
    X3_VISUAL  := "V"
    X3_BROWSE  := "N"
    X3_FOLDER  := "2"
    X3_USADO   := cUsadoOpc
    X3_RESERV  := cReservopc
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := "00"
cCampo := "NNH_UM1PRO"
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
    X3_PICTURE := "@!"
    X3_TITULO  := "Unid.Med."
    X3_DESCRIC := "Unidade de Medida do Produto"
    X3_F3      := "SAH"
    X3_VALID   := "ExistCpo('SAH')"
    X3_VISUAL  := "V"
    X3_BROWSE  := "N"
    X3_FOLDER  := "2"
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

/** {Protheus.doc} AjustaSX7
Função para compatibilizar o dicionario de gatilhos da tabela

@param:     Nil
@author:    Inovação - Agroindústria
@since:     08/06/2010
@Uso:       SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX7()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NNH_"
dbGoTop()
While .Not. Eof()
    If X7_CAMPO $ "NNH_SAFRA|NNH_CODPRO"  .And. X7_PROPRI <> "U"
        If RLock()
            dbDelete()
            dbUnLock()
        EndIf
    EndIf
    dbSkip()
EndDo
/*==============================================================================*/
dbAppend()
    X7_CAMPO   := "NNH_SAFRA"
    X7_SEQUENC := "001"
    X7_REGRA   := "NN1->NN1_CODPRO"
    X7_CDOMIN  := "NNH_CODPRO"
    X7_TIPO    := "P"
    X7_SEEK    := "S"
    X7_ALIAS   := "NN1"
    X7_ORDEM   := 1
    X7_CHAVE   := "xFilial('NN1')+M->NNH_SAFRA"
    X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
    X7_CAMPO   := "NNH_SAFRA"
    X7_SEQUENC := "002"
    X7_REGRA   := "SB1->B1_DESC"
    X7_CDOMIN  := "NNH_DESPRO"
    X7_TIPO    := "P"
    X7_SEEK    := "S"
    X7_ALIAS   := "SB1"
    X7_ORDEM   := 1
    X7_CHAVE   := "xFilial('SB1')+M->NNH_CODPRO"
    X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
    X7_CAMPO   := "NNH_SAFRA"
    X7_SEQUENC := "003"
    X7_REGRA   := "SB1->B1_UM"
    X7_CDOMIN  := "NNH_UM1PRO"
    X7_TIPO    := "P"
    X7_SEEK    := "N"
    X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
    X7_CAMPO   := "NNH_CODPRO"
    X7_SEQUENC := "001"
    X7_REGRA   := "SB1->B1_DESC"
    X7_CDOMIN  := "NNH_DESPRO"
    X7_TIPO    := "P"
    X7_SEEK    := "S"
    X7_ALIAS   := "SB1"
    X7_ORDEM   := 1
    X7_CHAVE   := "xFilial('SB1')+M->NNH_CODPRO"
    X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )
