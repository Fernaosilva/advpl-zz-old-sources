#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function OGAjusSX5()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSX5
Função para compatibilizar o dicionario de tabelas para consulta

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX5()
Local cTabela	:= ""
Local cFilSX5	:= xFilial( "SX5" )

/*==============================================================================*/
cTabela 	:= "K5"
dbGoTop()
While .Not. Eof()
	If X5_TABELA = "00" .And. AllTrim( X5_CHAVE ) == cTabela
		RLock()
		dbDelete()
		dbUnLock()
	EndIf
	If X5_TABELA = cTabela
		RLock()
		dbDelete()
		dbUnLock()
	EndIf
	dbSkip()
EndDo
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := "00"
	X5_CHAVE  := cTabela
	X5_DESCRI := "Tipos de Movimento"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "1"
	X5_DESCRI := "(E) Entrada por Producao"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "2"
	X5_DESCRI := "(S) Remessa para Deposito"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "3"
	X5_DESCRI := "(E) Entrada para Deposito"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "4"
	X5_DESCRI := "(S) Saida por Venda"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "5"
	X5_DESCRI := "(E) Entrada por Compra"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "6"
	X5_DESCRI := "(S) Devolucao de Deposito"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "7"
	X5_DESCRI := "(E) Devolucao de Remessa"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "8"
	X5_DESCRI := "(S) Devolucao de Compra"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "9"
	X5_DESCRI := "(E) Devolucao de Venda"
dbUnLock()
/*==============================================================================*/

/*==============================================================================*/
cTabela 	:= "K2"
dbGoTop()
While .Not. Eof()
	If X5_TABELA = "00" .And. AllTrim( X5_CHAVE ) == cTabela
		RLock()
		dbDelete()
		dbUnLock()
	EndIf
	If X5_TABELA = cTabela
		RLock()
		dbDelete()
		dbUnLock()
	EndIf
	dbSkip()
EndDo
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := "00"
	X5_CHAVE  := cTabela
	X5_DESCRI := "Componentes de Serviços"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "001"
	X5_DESCRI := "Pesagens Avulsas"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "002"
	X5_DESCRI := "Classificações Avulsas"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "003"
	X5_DESCRI := "Comissionamento"
dbUnLock()

/*==============================================================================*/
cTabela 	:= "K7"
dbGoTop()
While .Not. Eof()
	If X5_TABELA = "00" .And. AllTrim( X5_CHAVE ) == cTabela
		RLock()
		dbDelete()
		dbUnLock()
	EndIf
	If X5_TABELA = cTabela
		RLock()
		dbDelete()
		dbUnLock()
	EndIf
	dbSkip()
EndDo
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := "00"
	X5_CHAVE  := cTabela
	X5_DESCRI := "Tipo de Histórico"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "3"
	X5_DESCRI := "INCLUIR"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "4"
	X5_DESCRI := "ALTERAR"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "5"
	X5_DESCRI := "EXCLUIR"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "A"
	X5_DESCRI := "APROVAÇÃO"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "B"
	X5_DESCRI := "REABRIR"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "C"
	X5_DESCRI := "CANCELAMENTO"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "E"
	X5_DESCRI := "ENCERRAR"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "F"
	X5_DESCRI := "FINALIZAR"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "N"
	X5_DESCRI := "CONFIRMAR"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "O"
	X5_DESCRI := "OUTROS"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "R"
	X5_DESCRI := "REJEIÇÃO"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "T"
	X5_DESCRI := "ATUALIZAR"
dbUnLock()

/*==============================================================================*/

/*==============================================================================*/
cTabela 	:= "05"
cChave		:= "OP    |OPA   |OR    |ORA   "
dbGoTop()
While .Not. Eof()
	If X5_TABELA = cTabela .And. X5_CHAVE $ cChave
		RLock()
		dbDelete()
		dbUnLock()
	EndIf
	dbSkip()
EndDo
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "OP "
	X5_DESCRI := "Ordem de Pagamento"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "OPA"
	X5_DESCRI := "Ordem de Pagamento Antecipado"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "OR "
	X5_DESCRI := "Ordem de Recebimento"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "ORA"
	X5_DESCRI := "Ordem de Recebimento Antecipado"
dbUnLock()
/*==============================================================================*/

/*==============================================================================*/
cTabela 	:= "E3"
cChave		:= "NJO"
dbGoTop()
While .Not. Eof()
	If X5_TABELA = cTabela .And. AllTrim( X5_CHAVE ) $ cChave
		RLock()
		dbDelete()
		dbUnLock()
	EndIf
	dbSkip()
EndDo
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "NJO"
	X5_DESCRI := "Autorização de Embarque/Desembarque de Contratos"
dbUnLock()
/*==============================================================================*/

/*==============================================================================*/
cTabela 	:= "K3"
dbGoTop()
While .Not. Eof()
	If X5_TABELA = "00" .And. AllTrim( X5_CHAVE ) == cTabela
		RLock()
		dbDelete()
		dbUnLock()
	EndIf
	If X5_TABELA = cTabela
		RLock()
		dbDelete()
		dbUnLock()
	EndIf
	dbSkip()
EndDo
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := "00"
	X5_CHAVE  := cTabela
	X5_DESCRI := "Status Calculo Serviço"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "0"
	X5_DESCRI := "Pendente"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "1"
	X5_DESCRI := "Atualizado"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "2"
	X5_DESCRI := "Confirmado"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "3"
	X5_DESCRI := "Bonificado"
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "4"
	X5_DESCRI := "Negoc.Pend."
dbUnLock()
dbAppend()
	X5_FILIAL := cFilSX5
	X5_TABELA := cTabela
	X5_CHAVE  := "9"
	X5_DESCRI := "Simulado"
dbUnLock()
/*==============================================================================*/

Return( Nil )