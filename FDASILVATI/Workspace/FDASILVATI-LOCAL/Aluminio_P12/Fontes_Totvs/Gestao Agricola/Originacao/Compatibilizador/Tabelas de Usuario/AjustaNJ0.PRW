#INCLUDE "Protheus.ch" 
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNJ0()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 	SIGAAGR - Originação de Grãos
*/
Static Function AjustaSIX()
	Local cAlias := ""
	Local cOrdem := ""
	
	/*==============================================================================*/
	cAlias := "NJ0"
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
		CHAVE     := "NJ0_FILIAL+NJ0_CODENT+NJ0_LOJENT"
		DESCRICAO := "Codigo"
		PROPRI    := "S"
		SHOWPESQ  := "S"
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		INDICE    := cAlias
		ORDEM     := cOrdem
		CHAVE     := "NJ0_FILIAL+NJ0_NOME"
		DESCRICAO := "Nome"
		PROPRI    := "S"
		SHOWPESQ  := "S"
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		INDICE    := cAlias
		ORDEM     := cOrdem
		CHAVE     := "NJ0_FILIAL+NJ0_CODFOR+NJ0_LOJFOR"
		DESCRICAO := "Cod.For.+Loj.For."
		PROPRI    := "S"
		SHOWPESQ  := "S"
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		INDICE    := cAlias
		ORDEM     := cOrdem
		CHAVE     := "NJ0_FILIAL+NJ0_CODCLI+NJ0_LOJCLI"
		DESCRICAO := "Cod.Cli.+Loj.Cli."
		PROPRI    := "S"
		SHOWPESQ  := "S"
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		INDICE    := cAlias
		ORDEM     := cOrdem
		CHAVE     := "NJ0_FILIAL+NJ0_CODCRP"
		DESCRICAO := "Emp./Fil."
		PROPRI    := "S"
		SHOWPESQ  := "S"
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		INDICE    := cAlias
		ORDEM     := cOrdem
		CHAVE     := "NJ0_FILIAL+NJ0_CLASSE"
		DESCRICAO := "Classe"
		PROPRI    := "S"
		SHOWPESQ  := "S"
	dbUnLock()

Return( Nil )


/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 	SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX2()
	Local cAlias   := ""
	Local cTabela  := ""
	Local cModo    := ""
	Local cModoUn  := ""
	Local cModoEmp := ""

	/*==============================================================================*/
	cAlias   := "NJ0"
	cTabela  := cAlias + cGrupo + "0"
	cModo    := "C"
	cModoUn  := "C"
	cModoEmp := "C"
	dbGoTop()
	If dbSeek( cAlias )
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
		X2_NOME    := "Entidades"
		X2_MODO    := cModo
		X2_MODOUN  := cModoUn
		X2_MODOEMP := cModoEmp
		X2_UNICO   := "NJ0_FILIAL+NJ0_CODENT+NJ0_LOJENT"
		X2_SYSOBJ  := "OGA010" 	/*Chamar o respectivo programa para manutenção de dados*/
	dbUnLock()
	If lApagarCB; TCDelFile( cTabela ); EndIf
	/*==============================================================================*/
Return( Nil )


/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 	SIGAAGR - Originação de Grãos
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

	Locate for X3_CAMPO = "A1_FILIAL"
		cUsadoNao  := X3_USADO
		cReservNao := X3_RESERV
	Locate for X3_CAMPO = "A1_COD"
		cUsadoChv  := X3_USADO
		cReservChv := X3_RESERV
	Locate for X3_CAMPO = "A1_NOME"
		cUsadoObr  := X3_USADO
		cReservObr := X3_RESERV
	Locate for X3_CAMPO = "A1_BAIRRO"  //"A1_DDD" - retirado, pois o A1_DDD não permite alterar a sequencia do campo
		cUsadoOpc  := X3_USADO
		cReservOpc := X3_RESERV
		
	__SetX31Mode( .f. )
	
	/*==============================================================================*/
	cAlias := "NJ0"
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
		X3_CAMPO   := "NJ0_FILIAL"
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
		X3_CAMPO   := "NJ0_CGC"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSX3( "A1_CGC" )[1]
		X3_PICTURE := "@R 99.999.999/9999-99"
		X3_TITULO  := "CNPJ/CPF"
		X3_DESCRIC := "CNPJ/CPF da Entidade"
		X3_BROWSE  := "S"
		X3_PROPRI  := "S"
		X3_FOLDER  := " "
		X3_VALID   := "Vazio() .Or. CGC(M->NJ0_CGC)"
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_INSCR"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSX3( "A1_INSCR" )[1]
		X3_PICTURE := "@!"
		X3_TITULO  := "Ins. Estad."
		X3_DESCRIC := "Inscricao Estadual"
		X3_BROWSE  := "S"
		X3_PROPRI  := "S"
		X3_FOLDER  := " "
		X3_VALID   := " "
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()	
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_CODENT"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSX3( "A1_COD" )[1]
		X3_PICTURE := "@!"
		X3_TITULO  := "Codigo"
		X3_DESCRIC := "Codigo da Entidade"
		X3_BROWSE  := "S"
		X3_PROPRI  := "S"
		X3_FOLDER  := " "
		X3_GRPSXG  := "001"
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoChv
		X3_RESERV  := cReservChv
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_LOJENT"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSX3( "A1_LOJA" )[1]
		X3_PICTURE := "@!"
		X3_TITULO  := "Loja"
		X3_DESCRIC := "Loja da Entidade"
		X3_VALID   := "ExistChav('NJ0',M->NJ0_CODENT+M->NJ0_LOJENT)"
		X3_BROWSE  := "S"
		X3_FOLDER  := " "
		X3_GRPSXG  := "002"
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoChv
		X3_RESERV  := cReservChv
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_NOME"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSX3( "A1_NOME" )[1]
		X3_PICTURE := "@!"
		X3_TITULO  := "Nome"
		X3_DESCRIC := "Nome da Entidade"
		X3_BROWSE  := "S"
		X3_FOLDER  := " "
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoObr
		X3_RESERV  := cReservObr
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_NOMLOJ"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSX3( "A1_NREDUZ" )[1]
		X3_PICTURE := "@!"
		X3_TITULO  := "Nome Loja"
		X3_DESCRIC := "Nome da Loja"
		X3_BROWSE  := "S"
		X3_FOLDER  := " "
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoObr
		X3_RESERV  := cReservObr
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_CLASSE"
		X3_TIPO    := "C"
		X3_TAMANHO := 1
		X3_PICTURE := "@!"
		X3_TITULO  := "Classe"
		X3_DESCRIC := "Classe da Entidade"
		X3_RELACAO := "'3'"
		X3_VALID   := "Pertence('123')"
		X3_CBOX    := "1=Proprio;2=Cooperado;3=Terceiro"
		X3_BROWSE  := "S"
		X3_FOLDER  := " "
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_ITVDAP"
		X3_TIPO    := "C"
		X3_TAMANHO := 1
		X3_PICTURE := "@!"
		X3_TITULO  := "Incent. DAP"
		X3_DESCRIC := "Possui o Incentivo DAP"
		X3_RELACAO := "'2'"
		X3_CBOX    := "1=Sim;2=Nao"
		X3_VALID   := "Pertence('12')"
		X3_BROWSE  := "N"
		X3_FOLDER  := " "
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_DTVDAP"
		X3_TIPO    := "D"
		X3_TAMANHO := 8
		X3_TITULO  := "Dt.Vcto. DAP"
		X3_DESCRIC := "Data Vencimento DAP"
	//	X3_RELACAO := "dDataBase"
	//	X3_VALID   := "FwFldGet('NJ0_DTVDAP')>=dDataBase"
		X3_BROWSE  := "S"
		X3_FOLDER  := " "
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_NUMDAP"
		X3_TIPO    := "C"
		X3_TAMANHO := 30
		X3_PICTURE := "@!"
		X3_TITULO  := "Numero DAP"
		X3_DESCRIC := "Numero Cadastro DAP"
		X3_BROWSE  := "S"
		X3_FOLDER  := " "
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_CODCRP"
		X3_TIPO    := "C"
		X3_TAMANHO := FwSizeFilial()
		X3_PICTURE := "@!"
		X3_TITULO  := "Emp/Fil"
		X3_DESCRIC := "Codigo da Empresa e Filial de Correspondencia"
		X3_F3      := "SM0"
		X3_VALID   := "Vazio().Or.ExistCpo('SM0',cEmpAnt+FwFldGet('NJ0_CODCRP'))"
		X3_WHEN    := "FwFldGet('NJ0_CLASSE')='1'"
		X3_TRIGGER := "S"
		X3_BROWSE  := "N"
		X3_FOLDER  := " "
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_EMPCRP"
		X3_TIPO    := "C"
		X3_TAMANHO := 20
		X3_PICTURE := "@!"
		X3_TITULO  := "Emp.Crp."
		X3_DESCRIC := "Nome da Empresa de Correspondencia"
		X3_VISUAL  := "V"
		X3_CONTEXT := "V"
		X3_BROWSE  := "N"
		X3_TRIGGER := "S"
		X3_FOLDER  := " "
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_FILCRP"
		X3_TIPO    := "C"
		X3_TAMANHO := 20
		X3_PICTURE := "@!"
		X3_TITULO  := "Fil.Crp."
		X3_DESCRIC := "Nome da Filial de Correspondencia"
		X3_VISUAL  := "V"
		X3_CONTEXT := "V"
		X3_BROWSE  := "N"
		X3_TRIGGER := "S"
		X3_FOLDER  := " "
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_ATIVO"
		X3_TIPO    := "C"
		X3_TAMANHO := 1
		X3_PICTURE := "@!"
		X3_TITULO  := "Cad. Ativo?"
		X3_DESCRIC := "Cadastro Ativo?"
		X3_RELACAO := "'1'"
		X3_VALID   := "Pertence('12')"
		X3_CBOX    := "1=Ativo;2=Inativo"
		X3_BROWSE  := "S"
		X3_FOLDER  := " "
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	Ordem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_CODFOR"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSx3("A2_COD")[1]
		X3_PICTURE := "@!"
		X3_TITULO  := "Cod. Fornec."
		X3_DESCRIC := "Codigo do Fornecedor"
		X3_F3      := "FOR"
		X3_BROWSE  := "N"
		X3_FOLDER  := " "
		X3_GRPSXG  := "001"
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_LOJFOR"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSx3("A2_LOJA")[1]
		X3_PICTURE := "@!"
		X3_TITULO  := "Loja Fornec."
		X3_DESCRIC := "Loja do Fornecedor"
		X3_VALID   := "Vazio().Or.ExistCpo('SA2',M->NJ0_CODFOR+M->NJ0_LOJFOR)"
		X3_TRIGGER := "S"
		X3_BROWSE  := "N"
		X3_FOLDER  := " "
		X3_GRPSXG  := "002"
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_NOMFOR"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSx3("A2_NOME")[1]
		X3_PICTURE := "@!"
		X3_TITULO  := "Nome Fornec."
		X3_DESCRIC := "Nome do Fornecedor"
		X3_BROWSE  := "S"
		X3_VISUAL  := "V"
		X3_CONTEXT := "V"
		X3_RELACAO := "IF(!INCLUI,POSICIONE('SA2',1,XFILIAL('SA2')+FWFLDGET('NJ0_CODFOR')+FWFLDGET('NJ0_LOJFOR'),'A2_NOME'),' ')"
		X3_INIBRW  := "POSICIONE('SA2',1,XFILIAL('SA2')+NJ0->NJ0_CODFOR+NJ0->NJ0_LOJFOR,'A2_NOME')"
		X3_FOLDER  := " "
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_NLJFOR"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSx3("A2_NREDUZ")[1]
		X3_PICTURE := "@!"
		X3_TITULO  := "N.Lj.For."
		X3_DESCRIC := "Nome da Loja do Fornecedor"
		X3_BROWSE  := "S"
		X3_VISUAL  := "V"
		X3_CONTEXT := "V"
		X3_RELACAO := "IF(!INCLUI,POSICIONE('SA2',1,XFILIAL('SA2')+FWFLDGET('NJ0_CODFOR')+FWFLDGET('NJ0_LOJFOR'),'A2_NREDUZ'),' ')"
		X3_INIBRW  := "POSICIONE('SA2',1,XFILIAL('SA2')+NJ0->NJ0_CODFOR+NJ0->NJ0_LOJFOR,'A2_NREDUZ')"
		X3_FOLDER  := " "
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_CODCLI"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSx3("A1_COD")[1]
		X3_PICTURE := "@!"
		X3_TITULO  := "Cod. Cliente"
		X3_DESCRIC := "Codigo do Cliente"
		X3_F3      := "SA1"
		X3_BROWSE  := "N"
		X3_FOLDER  := " "
		X3_GRPSXG  := "001"
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_LOJCLI"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSx3("A1_LOJA")[1]
		X3_PICTURE := "@!"
		X3_TITULO  := "Loja Cliente"
		X3_DESCRIC := "Loja do Cliente"
		X3_VALID   := "Vazio().Or.ExistCpo('SA1',M->NJ0_CODCLI+M->NJ0_LOJCLI)"
		X3_TRIGGER := "S"
		X3_BROWSE  := "N"
		X3_FOLDER  := " "
		X3_GRPSXG  := "002"
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_NOMCLI"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSx3("A1_NOME")[1]
		X3_PICTURE := "@!"
		X3_TITULO  := "Nome Cliente"
		X3_DESCRIC := "Nome do Cliente"
		X3_BROWSE  := "S"
		X3_VISUAL  := "V"
		X3_CONTEXT := "V"
		X3_RELACAO := "IF(!INCLUI,POSICIONE('SA1',1,XFILIAL('SA1')+FWFLDGET('NJ0_CODCLI')+FWFLDGET('NJ0_LOJCLI'),'A1_NOME'),' ')"
		X3_INIBRW  := "POSICIONE('SA1',1,XFILIAL('SA1')+NJ0->NJ0_CODCLI+NJ0->NJ0_LOJCLI,'A1_NOME')"
		X3_FOLDER  := " "
		X3_PROPRI  := "S"
		X3_USADO   := cUsadoOpc
		X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "NJ0_NLJCLI"
		X3_TIPO    := "C"
		X3_TAMANHO := TamSx3("A1_NREDUZ")[1]
		X3_PICTURE := "@!"
		X3_TITULO  := "N.Lj.Cli."
		X3_DESCRIC := "Nome da Loja do Cliente"
		X3_BROWSE  := "S"
		X3_VISUAL  := "V"
		X3_CONTEXT := "V"
		X3_RELACAO := "IF(!INCLUI,POSICIONE('SA1',1,XFILIAL('SA1')+FWFLDGET('NJ0_CODCLI')+FWFLDGET('NJ0_LOJCLI'),'A1_NREDUZ'),' ')"
		X3_INIBRW  := "POSICIONE('SA1',1,XFILIAL('SA1')+NJ0->NJ0_CODCLI+NJ0->NJ0_LOJCLI,'A1_NREDUZ')"
		X3_FOLDER  := " "
		X3_PROPRI  := "S"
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
@Uso: 	SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX7()
	Local cAlias := ""

	/*==============================================================================*/
	cAlias := "NJ0_"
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
		X7_CAMPO   := "NJ0_CODCRP"
		X7_SEQUENC := "001"
		X7_REGRA   := "SM0->M0_NOME"
		X7_CDOMIN  := "NJ0_EMPCRP"
		X7_TIPO    := "P"
		X7_SEEK    := "S"
		X7_ALIAS   := "SM0"
		X7_ORDEM   := 1
		X7_CHAVE   := "cEmpAnt+FwFldGet('NJ0_CODCRP')"
		X7_PROPRI  := "S"
	dbUnLock()
	/*==============================================================================*/
	dbAppend()
		X7_CAMPO   := "NJ0_CODCRP"
		X7_SEQUENC := "002"
		X7_REGRA   := "SM0->M0_FILIAL"
		X7_CDOMIN  := "NJ0_FILCRP"
		X7_TIPO    := "P"
		X7_SEEK    := "N"
		X7_PROPRI  := "S"
	dbUnLock()
	/*==============================================================================*/
	dbAppend()
		X7_CAMPO   := "NJ0_LOJFOR"
		X7_SEQUENC := "001"
		X7_REGRA   := "SA2->A2_NOME"
		X7_CDOMIN  := "NJ0_NOMFOR"
		X7_TIPO    := "P"
		X7_SEEK    := "S"
		X7_ALIAS   := "SA2"
		X7_ORDEM   := 1
		X7_CHAVE   := "xFilial('SA2')+M->NJ0_CODFOR+M->NJ0_LOJFOR"
		X7_PROPRI  := "S"
	dbUnLock()
	/*==============================================================================*/
	dbAppend()
		X7_CAMPO   := "NJ0_LOJFOR"
		X7_SEQUENC := "002"
		X7_REGRA   := "SA2->A2_NREDUZ"
		X7_CDOMIN  := "NJ0_NLJFOR"
		X7_TIPO    := "P"
		X7_SEEK    := "N"
		X7_PROPRI  := "S"
	dbUnLock()
	/*==============================================================================*/
	dbAppend()
		X7_CAMPO   := "NJ0_LOJCLI"
		X7_SEQUENC := "001"
		X7_REGRA   := "SA1->A1_NOME"
		X7_CDOMIN  := "NJ0_NOMCLI"
		X7_TIPO    := "P"
		X7_SEEK    := "S"
		X7_ALIAS   := "SA1"
		X7_ORDEM   := 1
		X7_CHAVE   := "xFilial('SA1')+M->NJ0_CODCLI+M->NJ0_LOJCLI"
		X7_PROPRI  := "S"
	dbUnLock()
	/*==============================================================================*/
	dbAppend()
		X7_CAMPO   := "NJ0_LOJCLI"
		X7_SEQUENC := "002"
		X7_REGRA   := "SA1->A1_NREDUZ"
		X7_CDOMIN  := "NJ0_NLJCLI"
		X7_TIPO    := "P"
		X7_SEEK    := "N"
		X7_PROPRI  := "S"
	dbUnLock()
	/*==============================================================================*/
Return( Nil )


/** {Protheus.doc} AjustaSX9
Função para compatibilizar o dicionario de relacionamento da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 	SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX9()

	Local cAlias	:= "NJ0"
	Local cItem	:= "000"
	/*==============================================================================*/
	dbGoTop()
	If dbSeek( cAlias )
		While .Not. Eof() .And. X9_DOM = cAlias .And. AllTrim( X9_PROPRI ) = "S"
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
			dbSkip()
		EndDo
	EndIf
	/*==============================================================================*/
Return( Nil )


/** {Protheus.doc} AjustaSXA
Função para compatibilizar o dicionario de grupos dos campos da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 	SIGAAGR - Originação de Grãos
*/
Static Function AjustaSXA()
	
	Local cAlias := ""
	Local cOrdem := ""
	/*==============================================================================*/
	cAlias := "NJ0"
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
Return( Nil )


/** {Protheus.doc} AjustaSXB
Função para compatibilizar o dicionario de consulta padrao da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 	SIGAAGR - Originação de Grãos
*/
Static Function AjustaSXB()
	Local cAlias := ""

	/*==============================================================================*/
	cAlias := "NJ0   "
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
		XB_DESCRI := "Cadastro de Entidade"
		XB_CONTEM := "NJ0"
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
		XB_CONTEM := "NJ0_CODENT"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "02"
		XB_DESCRI := "Loja"
		XB_CONTEM := "NJ0_LOJENT"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "03"
		XB_DESCRI := "Nome"
		XB_CONTEM := "NJ0_NOME"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "04"
		XB_DESCRI := "N. Loja"
		XB_CONTEM := "NJ0_NOMLOJ"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "05"
		XB_DESCRI := "Classe"
		XB_CONTEM := "NJ0_CLASSE"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "06"
		XB_DESCRI := "CNPJ/CPF"
		XB_CONTEM := "Posicione('SA1',1,xFilial('SA1')+NJ0_CODCLI+NJ0_LOJCLI,'A1_CGC')"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "07"
		XB_DESCRI := "IE"
		XB_CONTEM := "Posicione('SA1',1,xFilial('SA1')+NJ0_CODCLI+NJ0_LOJCLI,'A1_INSCR')"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "2"
		XB_SEQ    := "02"
		XB_COLUNA := "02"
		XB_DESCRI := "Nome"
		XB_CONTEM := ""
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "01"
		XB_DESCRI := "Codigo"
		XB_CONTEM := "NJ0_CODENT"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "01"
		XB_DESCRI := "Loja"
		XB_CONTEM := "NJ0_LOJENT"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "02"
		XB_DESCRI := "Nome"
		XB_CONTEM := "NJ0_NOME"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "03"
		XB_DESCRI := "N. Loja"
		XB_CONTEM := "NJ0_NOMLOJ"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "04"
		XB_DESCRI := "Classe"
		XB_CONTEM := "NJ0_CLASSE"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "05"
		XB_DESCRI := "CNPJ/CPF"
		XB_CONTEM := "Posicione('SA1',1,xFilial('SA1')+NJ0_CODCLI+NJ0_LOJCLI,'A1_CGC')"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "06"
		XB_DESCRI := "IE"
		XB_CONTEM := "Posicione('SA1',1,xFilial('SA1')+NJ0_CODCLI+NJ0_LOJCLI,'A1_INSCR')"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "5"
		XB_SEQ    := "01"
		XB_DESCRI := "Codigo"
		XB_CONTEM := "NJ0->NJ0_CODENT"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "5"
		XB_SEQ    := "02"
		XB_DESCRI := "Loja"
		XB_CONTEM := "NJ0->NJ0_LOJENT"
	dbUnLock()
	/*==============================================================================*/
	cAlias := "NJ0_1 "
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
		XB_DESCRI := "Cadastro de Entidade"
		XB_CONTEM := "NJ0"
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
		XB_CONTEM := "NJ0_CODENT"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "02"
		XB_DESCRI := "Loja"
		XB_CONTEM := "NJ0_LOJENT"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "03"
		XB_DESCRI := "Nome"
		XB_CONTEM := "NJ0_NOME"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "04"
		XB_DESCRI := "N. Loja"
		XB_CONTEM := "NJ0_NOMLOJ"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "05"
		XB_DESCRI := "Classe"
		XB_CONTEM := "NJ0_CLASSE"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "06"
		XB_DESCRI := "CNPJ/CPF"
		XB_CONTEM := "Posicione('SA1',1,xFilial('SA1')+NJ0_CODCLI+NJ0_LOJCLI,'A1_CGC')"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "07"
		XB_DESCRI := "IE"
		XB_CONTEM := "Posicione('SA1',1,xFilial('SA1')+NJ0_CODCLI+NJ0_LOJCLI,'A1_INSCR')"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "2"
		XB_SEQ    := "02"
		XB_COLUNA := "02"
		XB_DESCRI := "Nome"
		XB_CONTEM := ""
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "01"
		XB_DESCRI := "Codigo"
		XB_CONTEM := "NJ0_CODENT"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "01"
		XB_DESCRI := "Loja"
		XB_CONTEM := "NJ0_LOJENT"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "02"
		XB_DESCRI := "Nome"
		XB_CONTEM := "NJ0_NOME"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "03"
		XB_DESCRI := "N. Loja"
		XB_CONTEM := "NJ0_NOMLOJ"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "04"
		XB_DESCRI := "Classe"
		XB_CONTEM := "NJ0_CLASSE"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "05"
		XB_DESCRI := "CNPJ/CPF"
		XB_CONTEM := "Posicione('SA1',1,xFilial('SA1')+NJ0_CODCLI+NJ0_LOJCLI,'A1_CGC')"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "06"
		XB_DESCRI := "IE"
		XB_CONTEM := "Posicione('SA1',1,xFilial('SA1')+NJ0_CODCLI+NJ0_LOJCLI,'A1_INSCR')"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "5"
		XB_SEQ    := "01"
		XB_DESCRI := "Codigo"
		XB_CONTEM := "NJ0->NJ0_CODENT"
	dbUnLock()
	/*==============================================================================*/
	cAlias := "NJ0_2 "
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
		XB_DESCRI := "Cadastro de Entidade"
		XB_CONTEM := "NJ0"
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
		XB_CONTEM := "NJ0_CODENT"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "02"
		XB_DESCRI := "Loja"
		XB_CONTEM := "NJ0_LOJENT"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "03"
		XB_DESCRI := "Nome"
		XB_CONTEM := "NJ0_NOME"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "04"
		XB_DESCRI := "N. Loja"
		XB_CONTEM := "NJ0_NOMLOJ"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "05"
		XB_DESCRI := "Classe"
		XB_CONTEM := "NJ0_CLASSE"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "06"
		XB_DESCRI := "CNPJ/CPF"
		XB_CONTEM := "Posicione('SA1',1,xFilial('SA1')+NJ0_CODCLI+NJ0_LOJCLI,'A1_CGC')"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "07"
		XB_DESCRI := "IE"
		XB_CONTEM := "Posicione('SA1',1,xFilial('SA1')+NJ0_CODCLI+NJ0_LOJCLI,'A1_INSCR')"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "2"
		XB_SEQ    := "02"
		XB_COLUNA := "02"
		XB_DESCRI := "Nome"
		XB_CONTEM := ""
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "01"
		XB_DESCRI := "Codigo"
		XB_CONTEM := "NJ0_CODENT"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "01"
		XB_DESCRI := "Loja"
		XB_CONTEM := "NJ0_LOJENT"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "02"
		XB_DESCRI := "Nome"
		XB_CONTEM := "NJ0_NOME"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "03"
		XB_DESCRI := "N. Loja"
		XB_CONTEM := "NJ0_NOMLOJ"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "04"
		XB_DESCRI := "Classe"
		XB_CONTEM := "NJ0_CLASSE"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "05"
		XB_DESCRI := "CNPJ/CPF"
		XB_CONTEM := "Posicione('SA1',1,xFilial('SA1')+NJ0_CODCLI+NJ0_LOJCLI,'A1_CGC')"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "02"
		XB_COLUNA := "06"
		XB_DESCRI := "IE"
		XB_CONTEM := "Posicione('SA1',1,xFilial('SA1')+NJ0_CODCLI+NJ0_LOJCLI,'A1_INSCR')"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "5"
		XB_SEQ    := "01"
		XB_DESCRI := "Nome"
		XB_CONTEM := "NJ0_NOME"
	dbUnLock()
	/*==============================================================================*/
Return( Nil )