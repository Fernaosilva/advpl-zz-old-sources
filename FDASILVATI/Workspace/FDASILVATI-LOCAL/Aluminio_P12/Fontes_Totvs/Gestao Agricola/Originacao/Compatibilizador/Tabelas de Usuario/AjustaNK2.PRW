#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNK2()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL
/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Agroindustria
@since: 	30/06/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSIX()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NK2"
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
	CHAVE     := "NK2_FILIAL+NK2_CODIGO"
	DESCRICAO := "Ordem Trans."
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    INDICE    := cAlias
    ORDEM     := cOrdem
    CHAVE     := "NK2_FILIAL+NK2_SERNFT+NK2_NUMNFT"
    DESCRICAO := "Serie NFT+NF Transito"
    PROPRI    := "S"
    SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    INDICE    := cAlias
    ORDEM     := cOrdem
    CHAVE     := "NK2_FILIAL+NK2_PLACA+NK2_STATUS+NK2_CODIGO"
    DESCRICAO := "Ordem trans.+Item Ord.Tra"
    PROPRI    := "S"
    SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Agroindustria
@since: 	30/06/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX2()
Local cAlias   := ""
Local cTabela  := ""
Local cModo    := ""
Local cModoUn  := ""
Local cModoEmp := ""

/*==============================================================================*/
cAlias   := "NK2"
cTabela  := cAlias + cGrupo + "0"
cModo    := "E"
cModoUn  := "E"
cModoEmp := "E"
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
	X2_NOME    := "ORDENS DE TRANSITO"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUn
	X2_MODOEMP := cModoEmp
	X2_POSLGT  := "1"
	X2_UNICO   := "NK2_FILIAL+NK2_CODIGO"
dbUnLock()
If lApagarCB; TCDelFile(cTabela); EndIf
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Agroindustria
@since: 	30/06/2015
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
Locate for X3_CAMPO = "A1_BAIRRO"
cUsadoOpc  := X3_USADO
cReservOpc := X3_RESERV

__SetX31Mode( .f. )

/*==============================================================================*/
cAlias := "NK2"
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
    X3_CAMPO   := "NK2_FILIAL"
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
    X3_CAMPO   := "NK2_CODIGO"
    X3_TIPO    := "C"
    X3_TAMANHO := 6
    X3_PICTURE := "@!"
    X3_TITULO  := "Ordem Trans"
    X3_DESCRIC := "Ordem de Transito"
    X3_RELACAO := "GETSXENUM('NK2','NK2_CODIGO')"
    X3_VALID   := ""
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
    X3_CAMPO   := "NK2_CODCTR"
    X3_TIPO    := "C"
    X3_TAMANHO := 6
    X3_PICTURE := "@!"
    X3_TITULO  := "Contrato"
    X3_DESCRIC := "Codigo do Contrato"
    X3_F3      := "NJR"
    X3_VALID   := ""
    X3_TRIGGER := "S"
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
    X3_CAMPO   := "NK2_DATINC"
    X3_TIPO    := "D"
    X3_TAMANHO := 8
    X3_TITULO  := "Dat.Inclusao"
    X3_DESCRIC := "Data de Inclusao"
    X3_RELACAO := "dDataBase"
    X3_VISUAL  := "V"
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
    X3_CAMPO   := "NK2_STATUS"
    X3_TIPO    := "C"
    X3_TAMANHO := 1
    X3_TITULO  := "Status"
    X3_DESCRIC := "Status"
    X3_RELACAO := "'1'"
    X3_VALID   := "Pertence('12345')"
    X3_CBOX    := "1=Ordem de Transito; 2=NFT Emitida; 3=Romaneio Vinculado; 4= NFT Estornada; 5=Ordem Cancelada"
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
    X3_CAMPO   := "NK2_CODSAF"
    X3_TIPO    := "C"
    X3_TAMANHO := 15
    X3_PICTURE := "@!"
    X3_TITULO  := "Cod. Safra"
    X3_DESCRIC := "Cod. Safra"
    X3_F3      := "NJU"
    X3_VALID   := "ExistCpo('NJU', M->NK2_CODSAF).And.OGA245SAF(FWFLDGET('NK2_CODSAF'),FWFLDGET('NK2_CODCTR'))"
    X3_TRIGGER := ""
    X3_PROPRI  := "S"
    X3_BROWSE  := "S"
    X3_FOLDER  := "1"
    X3_VISUAL  := "R"
    X3_CONTEXT := "A"
    X3_USADO   := cUsadoObr
    X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "NK2_CODENT"
    X3_TIPO    := "C"
    X3_TAMANHO := TamSX3( "NJ0_CODENT" )[1]
    X3_PICTURE := "@!"
    X3_TITULO  := "Cod.Entidade"
    X3_DESCRIC := "Codigo da Entidade"
    X3_F3      := "NJ0"
    X3_BROWSE  := "S"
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
    X3_CAMPO   := "NK2_LOJENT"
    X3_TIPO    := "C"
    X3_TAMANHO := TamSX3( "NJ0_LOJENT" )[1]
    X3_PICTURE := "@!"
    X3_TITULO  := "Lj. Entidade"
    X3_DESCRIC := "Loja da Entidade"
    X3_VALID   := "ExistCpo('NJ0',FwFldGet('NK2_CODENT')+FwFldGet('NK2_LOJENT'))"
    X3_TRIGGER := "S"
    X3_BROWSE  := "S"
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
    X3_CAMPO   := "NK2_NOMENT"
    X3_TIPO    := "C"
    X3_TAMANHO := TamSX3( "A1_NOME" )[1]
    X3_PICTURE := "@!"
    X3_TITULO  := "Nome Entidad"
    X3_DESCRIC := "Nome da Entidade"
    X3_INIBRW  := "POSICIONE('NJ0',1,XFILIAL('NJ0')+NK2->NK2_CODENT+NK2->NK2_LOJENT,'NJ0_NOME')"
    X3_RELACAO := "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NK2->NK2_CODENT+NK2->NK2_LOJENT,'NJ0_NOME'),' ')"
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
    X3_CAMPO   := "NK2_PLACA"
    X3_TIPO    := "C"
    X3_TAMANHO := 8
    X3_PICTURE := "@!"
    X3_TITULO  := "Placa"
    X3_DESCRIC := "Placa do Veiculo"
    X3_F3      := "DA302"
    X3_VALID   := ""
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
    X3_CAMPO   := "NK2_CODMOT"
    X3_TIPO    := "C"
    X3_TAMANHO := TamSX3("DA4_COD")[1] 
    X3_PICTURE := "@!"
    X3_TITULO  := "Cod.Motoris."
    X3_DESCRIC := "Codigo do Motorista"
    X3_VALID   := ""
    X3_F3      := "DA4"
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
    X3_CAMPO   := "NK2_NOMMOT"
    X3_TIPO    := "C"
    X3_TAMANHO := TamSX3( "DA4_NOME" )[1]
    X3_PICTURE := "@!"
    X3_TITULO  := "Nome Motoris"
    X3_DESCRIC := "Nome do Motorista"
    X3_RELACAO := "IF(!INCLUI,POSICIONE('DA4',1,XFILIAL('DA4')+NK2->NK2_CODMOT,'DA4_NOME'),' ')"
    X3_INIBRW  := "POSICIONE('DA4',1,XFILIAL('DA4')+NK2->NK2_CODMOT,'DA4_NOME')"
    X3_VISUAL  := "V"
    X3_PROPRI  := "S"
    X3_BROWSE  := "S"
    X3_CONTEXT := "V"
    X3_FOLDER  := "1"
    X3_USADO   := cUsadoOpc
    X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "NK2_CODTRA"
    X3_TIPO    := "C"
    X3_TAMANHO := TamSX3("A4_COD")[1]
    X3_PICTURE := "@!"
    X3_TITULO  := "Cod. Transp."
    X3_DESCRIC := "Codigo da Transportadora"
    X3_F3      := "SA4"
    X3_VALID   := ""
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
    X3_CAMPO   := "NK2_NOMTRA"
    X3_TIPO    := "C"
    X3_TAMANHO := TamSX3( "A4_NOME" )[1]
    X3_PICTURE := "@!"
    X3_TITULO  := "Nome Transp."
    X3_DESCRIC := "Nome da Transportador"
    X3_RELACAO := "IF(!INCLUI,POSICIONE('SA4',1,XFILIAL('SA4')+NK2->NK2_CODTRA,'A4_NOME'),' ')"
    X3_INIBRW  := "POSICIONE('SA4',1,XFILIAL('SA4')+NK2->NK2_CODTRA,'A4_NOME')"
    X3_CONTEXT := "V"
    X3_VISUAL  := "V"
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
    X3_CAMPO   := "NK2_OBS"
    X3_TIPO    := "C"
    X3_TAMANHO := 200
    X3_PICTURE := "@!"
    X3_TITULO  := "Observacao"
    X3_DESCRIC := "Observacao"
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
    X3_CAMPO   := "NK2_NUMNFT" 
    X3_TIPO    := "C"
    X3_TAMANHO := 9
    X3_TITULO  := "NF Transito"
    X3_DESCRIC := "NF de Transito"
    X3_PICTURE := "@!"
    X3_BROWSE  := "S"
    X3_VISUAL  := "V"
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
    X3_CAMPO   := "NK2_SERNFT" 
    X3_TIPO    := "C"
    X3_TAMANHO := 3
    X3_PICTURE := "@!"
    X3_TITULO  := "Serie NFT"
    X3_DESCRIC := "Serie da NF de Transito"
    X3_BROWSE  := "S"
    X3_PROPRI  := "S"
    X3_VISUAL  := "V"
    X3_FOLDER  := "2"
    X3_USADO   := cUsadoOpc
    X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "NK2_DATNFT"
    X3_TIPO    := "D"
    X3_TAMANHO := 8
    X3_TITULO  := "Data NFT"
    X3_DESCRIC := "Data da NF de Transito"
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
    X3_CAMPO   := "NK2_ROMANE"
    X3_TIPO    := "C"
    X3_TAMANHO := 6
    X3_PICTURE := "@!"
    X3_TITULO  := "Romaneio Ent"
    X3_DESCRIC := "Romaneio de Entrada"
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
    X3_CAMPO   := "NK2_NUMNFE" 
    X3_TIPO    := "C"
    X3_TAMANHO := 9
    X3_PICTURE := "@!"
    X3_TITULO  := "NF Entrada"
    X3_DESCRIC := "NF de Entrada"
    X3_BROWSE  := "S"
    X3_PROPRI  := "S"
    X3_INIBRW  := 'POSICIONE("NJM",1,XFILIAL("NJM")+NK2->NK2_ROMANE,"NJM_DOCNUM")'
    X3_RELACAO := 'IIF(!INCLUI,POSICIONE("NJM",1,XFILIAL("NJM")+NK2->NK2_ROMANE,"NJM_DOCNUM")," ")' 
    X3_GRPSXG  := "018"
    X3_CONTEXT := "V"
    X3_VISUAL  := "V"
    X3_FOLDER  := "2"
    X3_USADO   := cUsadoOpc
    X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "NK2_SERNFE" 
    X3_TIPO    := "C"
    X3_TAMANHO := 3
    X3_PICTURE := "@!"
    X3_TITULO  := "Serie NF Ent"
    X3_DESCRIC := "Serie da NF de Entrada"
    X3_BROWSE  := "S"
    X3_PROPRI  := "S"
    X3_INIBRW  := 'POSICIONE("NJM",1,XFILIAL("NJM")+NK2->NK2_ROMANE,"NJM_DOCSER")'
    X3_RELACAO := 'IIF(!INCLUI,POSICIONE("NJM",1,XFILIAL("NJM")+NK2->NK2_ROMANE,"NJM_DOCSER")," ")' 
    X3_CONTEXT := "V"
    X3_VISUAL  := "V"
    X3_FOLDER  := "2"
    X3_USADO   := cUsadoOpc
    X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "NK2_NUENFT"
    X3_TIPO    := "C"
    X3_TAMANHO := 9
    X3_PICTURE := "@!"
    X3_TITULO  := "NF Estorno T"
    X3_DESCRIC := "NF de Estorno de Transito"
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
    X3_CAMPO   := "NK2_SEENFT"
    X3_TIPO    := "C"
    X3_TAMANHO := 3
    X3_PICTURE := "@!"
    X3_TITULO  := "Ser. Est.NFT"
    X3_DESCRIC := "Serie NF Estorno Transito"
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
    X3_CAMPO   := "NK2_DTENFT"
    X3_TIPO    := "D"
    X3_TAMANHO := 8
    X3_PICTURE := "@!"
    X3_TITULO  := "Dt. Est. NFT"
    X3_DESCRIC := "Data NF Estorno Transito"
    X3_VISUAL  := "V"
    X3_BROWSE  := "S"
    X3_PROPRI  := "S"
    X3_FOLDER  := "2"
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


/** {Protheus.doc} AjustaSXA
Função para compatibilizar o dicionario de grupos dos campos da tabela

@param: 	Nil
@author: 	Agroindustria
@since: 	30/06/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSXA()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NK2"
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
	XA_DESCRIC := "Ordem de Transito"
	XA_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    XA_ALIAS   := cAlias
    XA_ORDEM   := cOrdem
    XA_DESCRIC := "Integracao"
    XA_PROPRI  := "S"
dbUnLock()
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
cAlias := "NK2_"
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
    X7_CAMPO   := "NK2_CODCTR"
    X7_SEQUENC := "001"
    X7_REGRA   := "NJR->NJR_CODENT"
    X7_CDOMIN  := "NK2_CODENT"
    X7_TIPO    := "P"
    X7_SEEK    := "S"
    X7_ALIAS   := "NJR"
    X7_ORDEM   := 1
    X7_CHAVE   := 'XFILIAL("NJR")+M->NK2_CODCTR'
    X7_PROPRI  := "S"
    X7_CONDIC  := ""
dbUnLock()
/*==============================================================================*/
dbAppend()
    X7_CAMPO   := "NK2_CODCTR"
    X7_SEQUENC := "002"
    X7_REGRA   := "NJR->NJR_LOJENT"
    X7_CDOMIN  := "NK2_LOJENT"
    X7_TIPO    := "P"
    X7_SEEK    := "S"
    X7_ALIAS   := "NJR"
    X7_ORDEM   := 1
    X7_CHAVE   := 'XFILIAL("NJR")+M->NK2_CODCTR'
    X7_PROPRI  := "S"
    X7_CONDIC  := ""
dbUnLock()
/*==============================================================================*/
dbAppend()
    X7_CAMPO   := "NK2_CODCTR"
    X7_SEQUENC := "003"
    X7_REGRA   := "Posicione('NJ0',1,xFilial('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOME')"
    X7_CDOMIN  := "NK2_NOMENT"
    X7_TIPO    := "P"
    X7_SEEK    := "S"
    X7_ALIAS   := "NJR"
    X7_ORDEM   := 1
    X7_CHAVE   := 'XFILIAL("NJR")+M->NK2_CODCTR'
    X7_PROPRI  := "S"
    X7_CONDIC  := ""
dbUnLock()
/*==============================================================================*/
dbAppend()
    X7_CAMPO   := "NK2_CODCTR"
    X7_SEQUENC := "004"
    X7_REGRA   := "NJR->NJR_CODSAF"
    X7_CDOMIN  := "NK2_CODSAF"
    X7_TIPO    := "P"
    X7_SEEK    := "S"
    X7_ALIAS   := "NJR"
    X7_ORDEM   := 1
    X7_CHAVE   := 'XFILIAL("NJR")+M->NK2_CODCTR'
    X7_PROPRI  := "S"
    X7_CONDIC  := ""
dbUnLock()
/*==============================================================================*/
dbAppend()
    X7_CAMPO   := "NK2_CODENT"
    X7_SEQUENC := "001"
    X7_REGRA   := "NJ0->NJ0_NOME"
    X7_CDOMIN  := "NK2_NOMENT"
    X7_TIPO    := "P"
    X7_SEEK    := "S"
    X7_ALIAS   := "NJ0"
    X7_ORDEM   := 1
    X7_CHAVE   := 'XFILIAL("NJ0")+M->NK2_CODENT'
    X7_PROPRI  := "S"
    X7_CONDIC  := ""
dbUnLock()
/*==============================================================================*/
dbAppend()
    X7_CAMPO   := "NK2_CODMOT"
    X7_SEQUENC := "001"
    X7_REGRA   := "DA4->DA4_NOME"
    X7_CDOMIN  := "NK2_NOMMOT"
    X7_TIPO    := "P"
    X7_SEEK    := "S"
    X7_ALIAS   := "DA4"
    X7_ORDEM   := 1
    X7_CHAVE   := 'XFILIAL("DA4")+M->NK2_CODMOT'
    X7_PROPRI  := "S"
    X7_CONDIC  := ""
dbUnLock()
/*==============================================================================*/
dbAppend()
    X7_CAMPO   := "NK2_CODTRA"
    X7_SEQUENC := "001"
    X7_REGRA   := "SA4->A4_NOME"
    X7_CDOMIN  := "NK2_NOMTRA"
    X7_TIPO    := "P"
    X7_SEEK    := "S"
    X7_ALIAS   := "SA4"
    X7_ORDEM   := 1
    X7_CHAVE   := 'XFILIAL("SA4")+M->NK2_CODTRA'
    X7_PROPRI  := "S"
    X7_CONDIC  := ""
dbUnLock()
/*==============================================================================*/
dbAppend()
    X7_CAMPO   := "NK2_LOJENT"
    X7_SEQUENC := "001"
    X7_REGRA   := "NJ0->NJ0_NOME"
    X7_CDOMIN  := "NK2_NOMENT"
    X7_TIPO    := "P"
    X7_SEEK    := "S"
    X7_ALIAS   := "NJ0"
    X7_ORDEM   := 1
    X7_CHAVE   := 'XFILIAL("NJ0")+M->NK2_CODENT+M->NK2_LOJENT'
    X7_PROPRI  := "S"
    X7_CONDIC  := ""
dbUnLock()
/*==============================================================================*/
dbAppend()
    X7_CAMPO   := "NK2_PLACA"
    X7_SEQUENC := "001"
    X7_REGRA   := "DA3->DA3_MOTORI"
    X7_CDOMIN  := "NK2_CODMOT"
    X7_TIPO    := "P"
    X7_SEEK    := "S"
    X7_ALIAS   := "DA3"
    X7_ORDEM   := 3
    X7_CHAVE   := 'XFILIAL("DA3")+M->NK2_PLACA'
    X7_PROPRI  := "S"
    X7_CONDIC  := ""
dbUnLock()


Return( Nil )











