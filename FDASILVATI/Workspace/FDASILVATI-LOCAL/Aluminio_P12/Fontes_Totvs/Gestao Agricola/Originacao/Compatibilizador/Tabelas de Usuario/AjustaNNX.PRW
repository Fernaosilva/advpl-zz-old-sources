#INCLUDE "Protheus.ch"
/*
@param.: 	Nil
@author: 	Equipe Agroindústria
@since.: 	07/04/2016
@Uso...:	SIGAAGR - Originação de Grãos
*/

Function AjustaNNX()
	/*
	--- NÃO RETIRAR
	*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
	*/
Return NIL

/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param.: 	Nil
@author: 	Equipe Agroindústria
@since.: 	07/04/2016
@Uso...:	SIGAAGR - Originação de Grãos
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
	/*Inicio da gravacao dos campos da tabela NNX*/
	cAlias := "NNX"
	cOrdem := "00"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. X3_ARQUIVO = cAlias
			If AllTrim(X3_CAMPO) == "NNX_UMORIG"  .or. ;
					AllTrim(X3_CAMPO) == "NNX_UMDEST"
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

	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO 	:= cAlias
	X3_ORDEM   	:= cOrdem
	X3_CAMPO   	:= "NNX_UMORIG"
	X3_TIPO    	:= "C"
	X3_TAMANHO 	:= 2
	X3_PICTURE 	:= "@!"
	X3_TITULO  	:= "Unid. Orig."
	X3_DESCRIC 	:= "Unidade de Origem"
	X3_VALID   	:= "ExistCpo('SAH')"
	X3_F3      	:= "SAH"
	X3_BROWSE   := "S"
	X3_VISUAL   := "A"
	X3_CONTEXT  := "R"
	X3_PROPRI   := "S"	
	X3_USADO   	:= cUsadoObr
	X3_RESERV  	:= cReservObr
	X3_WHEN		:= "INCLUI"
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO  := cAlias
	X3_ORDEM    := cOrdem
	X3_CAMPO    := "NNX_UMDEST"
	X3_TIPO    	:= "C"
	X3_TAMANHO 	:= 2
	X3_PICTURE 	:= "@!"
	X3_TITULO  	:= "Unid. Dest."
	X3_DESCRIC 	:= "Unidade de Destino"
	X3_VALID   	:= "ExistCpo('SAH')"
	X3_F3      	:= "SAH"
	X3_BROWSE   := "S"
	X3_VISUAL   := "A"
	X3_CONTEXT  := "R"
	X3_PROPRI   := "S"	
	X3_USADO   	:= cUsadoObr
	X3_RESERV  	:= cReservObr
	X3_WHEN		:= "INCLUI"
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