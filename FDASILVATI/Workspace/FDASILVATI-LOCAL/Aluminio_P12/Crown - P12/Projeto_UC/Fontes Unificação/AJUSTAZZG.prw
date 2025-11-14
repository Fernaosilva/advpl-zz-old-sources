#INCLUDE "Protheus.ch"

User Function AJUSTAZZG()

Processa({||ATU_ZZG('01','01')}, "Aguarde, ajustando cadastro ZZG" )

Return

Static Function ATU_ZZG()

//Variaveis locais
Local _nQtdReg := 0
Local _cCodLoj := ""
Local _cQuery :=  ""

//Valida se o alias esta em uso
If Select("DADOS") > 0
	DADOS->(dbCloseArea())
EndIf

//Query para buscar os dados
_cQuery := " SELECT * FROM SA1010 "
_cQuery += " WHERE A1_FILIAL = ' ' "
If cEmpAnt + cFilAnt == "0102"
	_cQuery += " AND A1_COD <> ' ' "
ElseIf cEmpAnt + cFilAnt == "0101"
	_cQuery += " AND A1_A_C0101 <> ' ' "
ElseIf cEmpAnt + cFilAnt == "0104"
	_cQuery += " AND A1_A_C0104 <> ' ' "
ElseIf cEmpAnt == "03"
	_cQuery += " AND A1_A_C0300 <> ' ' "
Else
	Return
EndIf
_cQuery += " AND D_E_L_E_T_ = ' ' "
_cQuery += " ORDER BY A1_COD "
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"DADOS",.T.,.T.)

//Abre o resultado da query
dbSelectArea("DADOS")
DADOS->(dbGotop())
dbEval( {|| _nQtdReg++ }) 
DADOS->(dbGoTop())

//Tamanho da regua de processamento
ProcRegua(_nQtdReg)

//Percorre o retorno da query
While DADOS->(!Eof())

	//Atualiza variavel
	If cEmpAnt + cFilAnt == "0102"
		_cCodLoj := DADOS->A1_COD + DADOS->A1_LOJA
	ElseIf cEmpAnt + cFilAnt == "0101"
		_cCodLoj := Alltrim(DADOS->A1_A_C0101)
	ElseIf cEmpAnt + cFilAnt == "0104"
		_cCodLoj := Alltrim(DADOS->A1_A_C0104)		
	ElseIf cEmpAnt == "03"
		_cCodLoj := Alltrim(DADOS->A1_A_C0300)		
	EndIf	

	IncProc( "Alterando Cliente: " + _cCodLoj)
	
	If cEmpAnt == "01" .AND. cFilAnt == "02"
	
		//PRIMEIRO APAGA O REGISTRO
		dbSelectArea("ZZG")
		dbSetOrder(1)
		If dbSeek( xFilial("ZZG") + DADOS->A1_COD + DADOS->A1_LOJA )
			Reclock("ZZG",.F.)
			ZZG->(dbDelete())
			ZZG->(MsUnlock())		
		EndIf
		
		Reclock("ZZG",.T.)
		ZZG->ZZG_FILIAL := xFilial("ZZG")
		ZZG->ZZG_A_CL   := DADOS->A1_COD
		ZZG->ZZG_A_LJ   := DADOS->A1_LOJA
		ZZG->ZZG_A_CTRI := DADOS->A1_A_CODCL //Cliente operacao triangular
		ZZG->ZZG_A_LJTR := DADOS->A1_A_LJCL
		ZZG->ZZG_A_TES4 := DADOS->A1_A_TESAL //Tes Aliquota oper.triangular
		ZZG->ZZG_A_TES5 := DADOS->A1_A_TESPA //Tes Pauta  oper.triangular
		ZZG->ZZG_A_TES6 := DADOS->A1_A_TESIS //Tes Isento oper.triangular
		ZZG->ZZG_A_TPFR := DADOS->A1_TPFRET  //Tipo de frete
		ZZG->ZZG_A_COND := DADOS->A1_COND    //Condicao de pagto
		ZZG->ZZG_A_TES1 := DADOS->A1_A_TES1  //Tes Aliquota tab.preco compartilhada
		ZZG->ZZG_A_TES2 := DADOS->A1_A_TES2  //Tes Pauta  tab.preco compartilhada
		ZZG->ZZG_A_TES3 := DADOS->A1_A_TES3  //Tes Isento tab.preco compartilhada
		ZZG->ZZG_A_EMB  := DADOS->A1_A_EMBAL //Se gera material de embalagem na NF
		ZZG->(MsUnlock())

	ElseIf cEmpAnt == "01"

		//PRIMEIRO APAGA O REGISTRO
		dbSelectArea("ZZG")
		dbSetOrder(1)
		If dbSeek( xFilial("ZZG") + DADOS->A1_COD + DADOS->A1_LOJA )
			Reclock("ZZG",.F.)
			ZZG->(dbDelete())
			ZZG->(MsUnlock())		
		EndIf

		//DEPOIS TROCA O CODIGO
		dbSelectArea("ZZG")
		dbSetOrder(1)
		If dbSeek( xFilial("ZZG") + _cCodLoj )
			Reclock("ZZG",.F.)
			ZZG->ZZG_A_CL := DADOS->A1_COD
			ZZG->ZZG_A_LJ := DADOS->A1_LOJA
			ZZG->(MsUnlock())
		EndIf
	
	Else

		//PRIMEIRO APAGA O REGISTRO PARA ESTANCIA
		dbSelectArea("ZZG")
		dbSetOrder(1)
		If dbSeek( "01" + DADOS->A1_COD + DADOS->A1_LOJA )
			Reclock("ZZG",.F.)
			ZZG->(dbDelete())
			ZZG->(MsUnlock())		
		EndIf
		
		//PRIMEIRO APAGA O REGISTRO PARA TERESINA
		dbSelectArea("ZZG")
		dbSetOrder(1)
		If dbSeek( "03" + DADOS->A1_COD + DADOS->A1_LOJA )
			Reclock("ZZG",.F.)
			ZZG->(dbDelete())
			ZZG->(MsUnlock())		
		EndIf		

		//DEPOIS TROCA O CODIGO EM ESTANCIA
		dbSelectArea("ZZG")
		dbSetOrder(1)
		If dbSeek( "01" + _cCodLoj )
			Reclock("ZZG",.F.)
			ZZG->ZZG_A_CL := DADOS->A1_COD
			ZZG->ZZG_A_LJ := DADOS->A1_LOJA
			ZZG->(MsUnlock())
		EndIf
		
		//DEPOIS TROCA O CODIGO EM TERESINA
		dbSelectArea("ZZG")
		dbSetOrder(1)
		If dbSeek( "03" + _cCodLoj )
			Reclock("ZZG",.F.)
			ZZG->ZZG_A_CL := DADOS->A1_COD
			ZZG->ZZG_A_LJ := DADOS->A1_LOJA
			ZZG->(MsUnlock())
		EndIf
	
	EndIf

	//Proximo cliente	
	dbSelectArea("DADOS")
	DADOS->(dbSkip())
	
End

//Valida se o alias esta em uso
If Select("DADOS") > 0
	DADOS->(dbCloseArea())
EndIf

Return