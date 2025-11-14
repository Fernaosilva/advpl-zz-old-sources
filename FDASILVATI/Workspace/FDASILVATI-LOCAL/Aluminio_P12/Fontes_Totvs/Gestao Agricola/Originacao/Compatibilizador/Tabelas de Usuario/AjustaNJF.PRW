#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNJF()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Equipe AgroIndustria
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSIX()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NJF"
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
	CHAVE     := "NJF_FILIAL+NJF_CODAMO"
	DESCRICAO := "Codigo"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJF_FILIAL+NJF_PLACA+NJF_STATUS"
	DESCRICAO := "Placa+Status"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJF_FILIAL+NJF_CODCTR"
	DESCRICAO := "Contrato"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJF_FILIAL+NJF_TIPAMO"
	DESCRICAO := "Tipo Amostra"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJF_FILIAL+NJF_CODCTR+NJF_ITMAUT"
	DESCRICAO := "Contrato+Amostra"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
Return( Nil )


/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Equipe AgroIndustria
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX2()
Local cAlias  := ""
Local cTabela := ""
Local cModo	:= "E"
Local cModoUN := "E"
Local cModoEMP:= "E"

/*==============================================================================*/
cAlias  := "NJF"
cTabela := cAlias+cGrupo+"0"
dbGoTop()
If dbSeek(cAlias)
	cModo   := X2_MODO
	cModoUN := X2_MODOUN
	cModoEMP:= X2_MODOEMP

	If RLock()
		dbDelete()
		dbUnLock()
	EndIf

EndIf
dbAppend()
	X2_CHAVE   := cAlias
	X2_ARQUIVO := cTabela
	X2_NOME    := "Amostras Avulsas"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUN
	X2_MODOEMP := cModoEMP
	X2_UNICO   := "NJF_FILIAL+NJF_CODAMO"
dbUnLock()
If lApagarMV
	TCDelFile(cTabela)
EndIf
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Equipe AgroIndustria
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX3()
Local cUsadoNao  := ""
Local cReservNao := ""
Local cUsadoKey  := ""
Local cReservKey := ""
Local cUsadoObr  := ""
Local cReservObr := ""
Local cUsadoOpc  := ""
Local cReservOpc := ""
Local cAlias     := ""
Local cOrdem     := ""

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
cAlias := "NJF"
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
	X3_CAMPO   := "NJF_FILIAL"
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
	X3_CAMPO   := "NJF_CODAMO"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Codigo"
	X3_DESCRIC := "Codigo da Amostra"
	X3_RELACAO := "GetSXENum('NJF','NJF_CODAMO')"
	X3_VALID   := "ExistChav('NJF',M->NJF_CODAMO)"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJF_TIPAMO"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_TITULO  := "Tip. Amost."
	X3_DESCRIC := "Tipo da Amostra"
	X3_F3      := "NKI"
	X3_VALID   := "NaoVazio().AND.ExistChav('NKI',M->NJF_TIPAMO)"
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
	X3_CAMPO   := "NJF_DATA"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Data"
	X3_DESCRIC := "Data da Amostra"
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
	X3_CAMPO   := "NJF_CODCTR"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Contrato"
	X3_DESCRIC := "Codigo do Contrato"
	X3_VALID   := ""
	X3_F3      := "NJR"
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
	X3_CAMPO   := "NJF_DESCTR"
	X3_TIPO    := "C"
	X3_TAMANHO := 40
	X3_PICTURE := "@!"
	X3_TITULO  := "Descricao"
	X3_DESCRIC := "Descricao do Contrato"
	X3_RELACAO := "If(Inclui,' ',Posicione('NJR',1,xFilial('NJR')+NJF->NJF_CODCTR,'NJR_DESCRI'))"
	X3_INIBRW  := "Posicione('NJR',1,xFilial('NJR')+NJF->NJF_CODCTR,'NJR_DESCRI')"    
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
	X3_CAMPO   := "NJF_PLACA"
	X3_TIPO    := "C"
	X3_TAMANHO := 8
	X3_PICTURE := "@!"
	X3_TITULO  := "Placa"
	X3_DESCRIC := "Placa do Veiculo"
	X3_F3      := "DA302"
	X3_VALID   := "ExistCpo('DA3',M->NJF_PLACA,3)"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_WHEN    := "INCLUI"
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
	X3_CAMPO   := "NJF_CODENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_CODENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Ent."
	X3_DESCRIC := "Codigo da Entidade"
	X3_F3      := "NJ0"	
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "001"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJF_LOJENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_LOJENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Loj.Ent."
	X3_DESCRIC := "Loja da Entidade"
	X3_VALID   := "ExistCpo('NJ0',M->NJF_CODENT+M->NJF_LOJENT)"
	X3_TRIGGER := "S"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "002"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJF_NOMENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NOME" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Nome"
	X3_DESCRIC := "Nome da Entidade"
	X3_CONTEXT := "V"
	X3_BROWSE  := "N"
	X3_RELACAO := "If(Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NJF->(NJF_CODENT+NJF_LOJENT),'NJ0_NOME'))"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJF_NLJENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NREDUZ" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "N. Loja"
	X3_DESCRIC := "Nome da Loja da Entidade"
	X3_BROWSE  := "N"
	X3_RELACAO := "If(Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NJF->(NJF_CODENT+NJF_LOJENT),'NJ0_NOMLOJ'))"
	X3_CONTEXT := "V"	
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
	X3_CAMPO   := "NJF_TABELA"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Tabela"
	X3_DESCRIC := "Tabela de Descontos"
	X3_F3      := "NNI"
	X3_VALID   := "ExistCpo('NNI',M->NJF_TABELA)"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJF_CODSAF"
	X3_TIPO    := "C"
	X3_TAMANHO := 15
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod. Safra"
	X3_DESCRIC := "Safra da Amostra"
	X3_F3      := "NJU"
	X3_VALID   := "ExistCpo('NJU')"
	X3_BROWSE  := "S"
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
	X3_CAMPO   := "NJF_TALHAO"
	X3_TIPO    := "C"
	X3_TAMANHO := 10
	X3_PICTURE := "@!"
	X3_TITULO  := "Talhão"
	X3_DESCRIC := "Código do talhão"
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
	X3_CAMPO   := "NJF_CODPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "B1_COD" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Prod."
	X3_DESCRIC := "Codigo do Produto"
	X3_F3      := "SB1"    
	X3_VALID   := "ExistCpo('SB1', M->NJF_CODPRO)"
	X3_VISUAL  := ""
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "030"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJF_DESPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "B1_DESC" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Des.Prod."
	X3_DESCRIC := "Descricao do Produto"
	X3_RELACAO := "If(Inclui,' ',Posicione('SB1',1,xFilial('SB1')+NJF->NJF_CODPRO,'B1_DESC'))"                                                     
	X3_INIBRW  := "Posicione('SB1',1,xFilial('SB1')+NJF->NJF_CODPRO,'B1_DESC')"    
	X3_VISUAL  := "V"
	X3_CONTEXT := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservopc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJF_UM1PRO"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_PICTURE := "@!"
	X3_TITULO  := "Unid.Med."
	X3_DESCRIC := "Unidade de Medida do Produto"
	X3_F3      := "SAH"
	X3_VALID   := "ExistCpo('SAH')"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NJF_SEMENT"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"                                         
	X3_TITULO  := "Semente"
	X3_DESCRIC := "Produto para Semente"
	X3_RELACAO := "'2'"//
	X3_VALID   := "Pertence('12')"
	X3_CBOX    := "1=Sim;2=Nao"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_NIVEL   :=  1
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJF_QTDAMO"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_VALID   := "POSITIVO()"
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qt. Amostra"
	X3_DESCRIC := "Quantidade da Amostra"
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
	X3_CAMPO   := "NJF_UNIDAD"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_PICTURE := "@!"
	X3_TITULO  := "Unidade"
	X3_DESCRIC := "Unidade de medida"
	X3_VALID   := "ExistCpo('SAH')
	X3_F3      := "SAH"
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
	X3_CAMPO   := "NJF_TKTCLA"
	X3_TIPO    := "C"
	X3_TAMANHO := 10
	X3_PICTURE := "@!"
	X3_TITULO  := "Ticket"
	X3_DESCRIC := "Ticket de Classificação"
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
	X3_CAMPO   := "NJF_OBS"
	X3_TIPO    := "C"
	X3_TAMANHO := 254
	X3_PICTURE := "@!"
	X3_TITULO  := "Observacao"
	X3_DESCRIC := "Observacoes da Amostra"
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
	X3_CAMPO   := "NJF_STATUS"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Status"
	X3_DESCRIC := "Status da Amostra"
	X3_RELACAO := "'0'"
	X3_VALID   := "Pertence('012345')"
	X3_CBOX    := "0=Amostra;1=Classificada;2=Vinculada;3=Liberada;4=Reprovada;5=Cancelada"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoNao
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJF_ITMAUT"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_TITULO  := "Item Aut."
	X3_DESCRIC := "Item de Autorização"
	X3_F3      := "NJP"
	X3_VALID   := "ExistCpo('NJP')"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*================================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJF_QTDAUT"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_VALID   := "POSITIVO()"
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qt. Autoriz."
	X3_DESCRIC := "Quantidade da Autorizada"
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
	X3_CAMPO   := "NJF_TIPAUT"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Tip. Auto."
	X3_DESCRIC := "Tipo de Autorização"
	X3_CBOX    := "E=Entrada;S=Saida"
	X3_VALID   := "Pertence('ES')"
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
@author: 	Equipe AgroIndustria
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX7()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NJF_"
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
	X7_CAMPO   := "NJF_LOJENT"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NJF_NOMENT"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+M->NJF_CODENT+M->NJF_LOJENT"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJF_LOJENT"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NJF_NLJENT"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJF_CODPRO"
	X7_SEQUENC := "001"
	X7_REGRA   := "SB1->B1_DESC"
	X7_CDOMIN  := "NJF_DESPRO"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "SB1"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('SB1')+M->NJF_CODPRO"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJF_CODPRO"
	X7_SEQUENC := "002"
	X7_REGRA   := "SB1->B1_UM"
	X7_CDOMIN  := "NJF_UM1PRO"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJF_CODPRO"
	X7_SEQUENC := "003"
	X7_REGRA   := "IF(SB5->B5_SEMENTE == '1','1','2')"
	X7_CDOMIN  := "NJF_SEMENT"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "SB5"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('SB5')+M->NJF_CODPRO"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJF_CODCTR"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJR->NJR_DESCRI"
	X7_CDOMIN  := "NJF_DESCTR"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJR"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJR')+M->NJF_CODCTR"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJF_CODCTR"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJR->NJR_CODENT"
	X7_CDOMIN  := "NJF_CODENT"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_ALIAS   := "NJR"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJR')+M->NJF_CODCTR"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJF_CODCTR"
	X7_SEQUENC := "003"
	X7_REGRA   := "NJR->NJR_LOJENT"
	X7_CDOMIN  := "NJF_LOJENT"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_ALIAS   := "NJR"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJR')+M->NJF_CODCTR"
	X7_PROPRI  := "S"
dbUnLock()
Return( Nil )

/*==============================================================================*/

/** {Protheus.doc} AjustaSXA
Função para compatibilizar o dicionario de grupos dos campos da tabela

@param: 	Nil
@author: 	Equipe AgroIndustria
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSXA()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NJF"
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
@author: 	Equipe AgroIndustria
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSXB()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NJF   "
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
	XB_DESCRI := "Controle de Amostras"
	XB_CONTEM := "NJF"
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
	XB_CONTEM := "NJF_CODAMO"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "03"
	XB_DESCRI := "Produto"
	XB_CONTEM := "NJF_CODPRO"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "04"
	XB_DESCRI := "Safra"
	XB_CONTEM := "NJF_CODSAF"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "04"
	XB_DESCRI := "Contrato"
	XB_CONTEM := "NJF_CODCTR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := ""
	XB_CONTEM := "NJF->NJF_CODAMO"
dbUnLock()
/*==============================================================================*/

/*==============================================================================*/
cAlias := "NJF001"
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
	XB_DESCRI := "Controle de Amostras"
	XB_CONTEM := "NJF"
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
	XB_CONTEM := "NJF_CODAMO"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "03"
	XB_DESCRI := "Produto"
	XB_CONTEM := "NJF_CODPRO"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "04"
	XB_DESCRI := "Safra"
	XB_CONTEM := "NJF_CODSAF"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "04"
	XB_DESCRI := "Contrato"
	XB_CONTEM := "NJF_CODCTR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := ""
	XB_CONTEM := "NJF->NJF_CODAMO"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "6"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := ""
	XB_CONTEM := "NJF_STATUS<>'3'"
dbUnLock()

/*==============================================================================*/

Return( Nil )
