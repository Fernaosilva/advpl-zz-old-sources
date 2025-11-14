#Include 'Protheus.ch'
/*{Protheus.doc}
Função de compatibilização do release incremental.
Serão chamadas todas as funções compiladas referentes aos módulos cadastrados do Protheus
Será sempre considerado prefixo "RUP_" acrescido do nome padrão do módulo sem o prefixo SIGA.

@param  cVersion   - Versão do Protheus
@param  cMode      - Modo de execução. 1=Por grupo de empresas / 2=Por grupo de empresas + filial (filial completa)
@param  cRelStart  - Release de partida  Ex: 002
@param  cRelFinish - Release de chegada Ex: 005
@param  cLocaliz   - Localização (país). Ex: BRA*/

Function RUP_AGR( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )
	// Regra geral : só executar atualização quando release de partida diferente do release de chegada
	// A decisão, no entanto, cabe ao desenvolvedor
	// A decisão de executar ou não pode estar condicionada a outros fatores


	Conout('RUP_AGR - Verificando necessidade de atualizacao...')
	Conout('Versao: ' + cVersion + ' / Modo: ' + cMode + ' / Release Inicial: ' + cRelStart + ' Release Final:  ' + cRelFinish)

	If cVersion == '12' .And. cRelStart = "016" .And. cRelFinish = "017"	
		//Ajustes para 12.1.14 em diante
		//Correção de índice
		AjustaSIX()

		//Correção dos gatilhos
		AjustaSX7()

		//Correção perguntas
		AjustaSX1()

		//Correção relacionamento
		AjustaXXA()

		// Correção de campo
		AjustaSX3()

		//Carga de dados 
		CriaDadosTable('')
	EndIf


	//Chamada para ajustes da SQUAD Exportacao
	RUP_EXP(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)

	//Chamada para ajustes da SQUAD Comercial
	RUP_CMC()

	//Chamada para ajustes da SQUAD Beneficiamento
	RUP_UBS()

Return  Nil

Static Function CriaDadosTable(CTable)

return Nil

Static Function AjustaXXA()

	dbSelectArea("XXA")
	XXA->(dbSetOrder(1))

	If XXA->(dbSeek("DXL_SAFRA002"))
		IF XXA_CDOM == "DXL_CODPRO"
			conout("[RUP_AGR] Alterando o  XXA_CDOM do campo DXL_SAFRA002.")
			XXA->( RecLock("XXA",.F.) )
			XXA->( dbDelete() )
			XXA->( MsUnLock() )
		Endif
	Endif

	// ajustar mensagem divergencia para NPE_SAFRA
	If !XXA->(dbSeek("NPE_SAFRA001"))
		conout("[RUP_AGR] Alterando o  XXA_CDOM do campo NPE_SAFRA001.")
		XXA->( RecLock("XXA",.T.) )
		XXA->XXA_DOM := "NPE_SAFRA"
		XXA->XXA_CDOM := "NPE_LOTE"
		XXA->XXA_SEQUEN := "001"
		XXA->XXA_DESCRI := "Preencha a safra para editar o lote"
		XXA->XXA_TYPE := "3"
		XXA->( MsUnLock() )
	Endif
return Nil


Static Function AjustaSIX()
	Local lIndCri := .F.
	// Tabela NJH
	conout("[RUP_AGR] Alterando SIX tabela Tabela NJH.")

	DbSelectArea("SIX")
	DbSetOrder(1)
	DbSeek("NJH1")

	if(SIX->(Eof()))
		RecLock("SIX",.T.)
		SIX->CHAVE := "NJH_FILIAL+NJH_CODPAV"
		MsUnLock()

		lIndCri := .T.
	elseif( SIX->CHAVE != "NJH_FILIAL+NJH_CODPAV" )
		RecLock("SIX",.F.)
		SIX->CHAVE := "NJH_FILIAL+NJH_CODPAV"
		MsUnLock()
		lIndCri := .T.
	endif

	if( lIndCri )
		NJH->(dbCloseArea())
		TcInternal( 60, RetSqlName("NJH") + "|" + RetSqlName("NJH") + "1" )
		dbSelectArea("NJH")
	endif
return Nil

Static Function AjustaSX7()

	// Alterar regra DXQ_BLOCO-001 de oGa280GrTr() para oGa280GtTr() 		
	DbSelectArea("SX7")
	DbSetOrder(1)
	If SX7->(dbSeek('DXQ_BLOCO'+'001'))
		RecLock("SX7", .F. )
		If X7_REGRA <> "oGa280GtTr()"
			Replace X7_REGRA With "oGa280GtTr()"
		endif
		If X7_CHAVE <> "xFilial('DXD')+FwFldGet('DXP_SAFRA')+M->DXQ_BLOCO"
			Replace X7_CHAVE With "xFilial('DXD')+FwFldGet('DXP_SAFRA')+M->DXQ_BLOCO"
		EndIf
	endif
	MsUnLock()

	DbSelectArea("SX7")
	DbSetOrder(1)
	if SX7->(dbSeek('DXQ_BLOCO'+'002'))
		RecLock("SX7", .F. )
		If X7_SEEK <> "N"
			Replace X7_SEEK With "N"
		elseIf X7_ALIAS <> " "
			Replace X7_ALIAS With " "
		elseIf X7_ORDEM <> "N"
			Replace X7_ORDEM With "0"
		elseIf X7_CHAVE <> " "
			Replace X7_CHAVE With "xFilial(" "
		EndIf
	endif
	MsUnLock()

	// DXS 		
	DbSelectArea("SX7")
	DbSetOrder(1)
	DbSeek('DXS_CODCTP'+'001')
	RecLock("SX7", .F. )
	If X7_REGRA <> "ADA->(ADA_MENNOT)"
		Replace X7_REGRA With "ADA->(ADA_MENNOT)"
	elseIf X7_CDOMIN <> "DXS_MENNOT"
		Replace X7_CDOMIN With "DXS_MENNOT"
	EndIf
	MsUnLock()

	// NJR	 		
	DbSelectArea("SX7")
	DbSetOrder(1)
	DbSeek('NJR_CODPRO'+'003')
	RecLock("SX7", .F. )
	If X7_REGRA <> "oGa280GrTr()"
		Replace X7_REGRA With "oGa280GrTr()"
	EndIf
	MsUnLock()

	// NJR	 		
	DbSelectArea("SX7")
	DbSetOrder(1)
	DbSeek('NJR_CODPRO'+'003')
	RecLock("SX7", .F. )
	If X7_REGRA <> "oGa280GrTr()"
		Replace X7_REGRA With "oGa280GrTr()"
	EndIf
	MsUnLock()

	// NJV	 		
	DbSelectArea("SX7")
	DbSetOrder(1)
	DbSeek('NJV_CODSPD'+'002')
	RecLock("SX7", .F. )
	If X7_REGRA <> "SB1->B1_UM"
		Replace X7_REGRA With "SB1->B1_UM"
	EndIf
	MsUnLock()

	// NKF	 		
	DbSelectArea("SX7")
	DbSetOrder(1)
	DbSeek('NKF_CODUSU'+'001')
	RecLock("SX7", .F. )
	If X7_CHAVE <> "UsrRetName(M->NKF_CODUSU)"
		Replace X7_CHAVE With "UsrRetName(M->NKF_CODUSU)"
	EndIf
	MsUnLock()

	// NN5	 		
	DbSelectArea("SX7")
	DbSetOrder(1)
	DbSeek('NN5_CONPAG'+'001')
	RecLock("SX7", .F. )
	If X7_REGRA <> "M->(NN5_QTDFIN*NN5_VLRUNI)"
		Replace X7_REGRA With "M->(NN5_QTDFIN*NN5_VLRUNI)"
	EndIf
	MsUnLock()

	// NN7	   
	DbSelectArea("SX7")
	DbSetOrder(1)
	if SX7->(dbSeek('NN7_LOJFAV'+'001'))
		RecLock("SX7", .F. )
		If X7_REGRA <> "NJ0->NJ0_NOME"
			Replace X7_REGRA With "NJ0->NJ0_NOME"
		elseIf X7_ALIAS <> "NJ0"
			Replace X7_ALIAS With "NJ0"
		elseIf X7_CHAVE <> "xFilial('NJ0')+M->NN7_CODFAV+M->NN7_LOJFAV"
			Replace X7_CHAVE With "xFilial('NJ0')+M->NN7_CODFAV+M->NN7_LOJFAV"
		EndIf
	endif
	MsUnLock()

	DbSelectArea("SX7")
	DbSetOrder(1)
	DbSeek('NN7_LOJFAV'+'002')
	RecLock("SX7", .F. )
	If X7_REGRA <> "NJ0->NJ0_NOMLOJ"
		Replace X7_REGRA With "NJ0->NJ0_NOMLOJ"
	EndIf
	MsUnLock()

	// Exclusão do gatilho DX0_FARDAO - variedade .
	dbSelectArea("SX7")
	dbSetOrder(1)
	If SX7->(dbSeek("DX0_FARDAO004"))
		If SX7->X7_PROPRI == "S" .And. AllTrim(SX7->X7_CDOMIN) == "DX0_CODVAR"
			RecLock("SX7",.F.)
			SX7->(dbDelete())
			SX7->(MsUnlock())
		EndIf
	EndIf

	// Exclusão do gatilho DXJ_CODVAR  .
	dbSelectArea("SX7")
	dbSetOrder(1)
	If SX7->(dbSeek("DXJ_CODVAR001"))
		If SX7->X7_PROPRI == "S" .And. AllTrim(SX7->X7_CDOMIN) == "DX0_DESCVR"
			RecLock("SX7",.F.)
			SX7->(dbDelete())
			SX7->(MsUnlock())
		EndIf
	EndIf

	// Exclusão do gatilho safra - produto.
	dbSelectArea("SX7")
	dbSetOrder(1)
	If SX7->(dbSeek("DXL_SAFRA001"))
		If SX7->X7_PROPRI == "S" .And. AllTrim(SX7->X7_CDOMIN) == "DXL_CODPRO"
			RecLock("SX7",.F.)
			SX7->(dbDelete())
			SX7->(MsUnlock())
		EndIf
	EndIf

	// Exclusão do gatilho DX0_CODCTS - observacao.
	dbSelectArea("SX7")
	dbSetOrder(1)
	If SX7->(dbSeek("DXS_CODCTP002"))
		If SX7->X7_PROPRI == "S" .And. AllTrim(SX7->X7_CDOMIN) == "DXS_OBS"
			RecLock("SX7",.F.)
			SX7->(dbDelete())
			SX7->(MsUnlock())
		EndIf
	EndIf

	// Exclusão do gatilho DX0_CODCTS - observacao.
	dbSelectArea("SX7")
	dbSetOrder(1)
	If SX7->(dbSeek("DXS_CODCTP003"))
		If SX7->X7_PROPRI == "S" .And. AllTrim(SX7->X7_CDOMIN) == "DXS_MENNOT"
			RecLock("SX7",.F.)
			SX7->(dbDelete())
			SX7->(MsUnlock())
		EndIf
	EndIf

	// Exclusão do gatilho DX0_FARDAO - variedade .
	dbSelectArea("SX7")
	dbSetOrder(1)
	If SX7->(dbSeek("DX0_FARDAO004"))
		If SX7->X7_PROPRI == "S" .And. AllTrim(SX7->X7_CDOMIN) == "DX0_CODVAR"
			RecLock("SX7",.F.)
			SX7->(dbDelete())
			SX7->(MsUnlock())
		EndIf
	EndIf

	// Exclusão do gatilho safra - produto .
	dbSelectArea("SX7")
	dbSetOrder(1)
	If SX7->(dbSeek("NN3_SAFRA001"))
		If SX7->X7_PROPRI == "S" .And. AllTrim(SX7->X7_CDOMIN) == "NN3_CODPRO"
			RecLock("SX7",.F.)
			SX7->(dbDelete())
			SX7->(MsUnlock())
		EndIf
	EndIf
	// Exclusão do gatilho safra  - unidade de medida do produto .
	dbSelectArea("SX7")
	dbSetOrder(1)
	If SX7->(dbSeek("NN3_SAFRA002"))
		If SX7->X7_PROPRI == "S" .And. AllTrim(SX7->X7_CDOMIN) == "NN3_UM1PRO"
			RecLock("SX7",.F.)
			SX7->(dbDelete())
			SX7->(MsUnlock())
		EndIf
	EndIf

	// Exclusão do gatilho NP6_PDCOD - conta .
	dbSelectArea("SX7")
	dbSetOrder(1)
	If SX7->(dbSeek("NP6_PDCOD003"))
		If SX7->X7_PROPRI == "S" .And. AllTrim(SX7->X7_CDOMIN) == "NP6_CONTA"
			RecLock("SX7",.F.)
			SX7->(dbDelete())
			SX7->(MsUnlock())
		EndIf
	EndIf

	// Exclusão do gatilho NPG_CLIORI - nome destino.
	dbSelectArea("SX7")
	dbSetOrder(1)
	If SX7->(dbSeek("NPG_CLIORI003"))
		If SX7->X7_PROPRI == "S" .And. AllTrim(SX7->X7_CDOMIN) == "NPG_NOMDES"
			RecLock("SX7",.F.)
			SX7->(dbDelete())
			SX7->(MsUnlock())
		EndIf
	EndIf

return Nil

Static Function AjustaSX1()
	SX1->(DbSetOrder(1)) // X1_GRUPO+X1_ORDEM
	If SX1->(DbSeek(PadR('AGRA840F11',Len(SX1->X1_GRUPO))+'01'))
		conout("[RUP_AGR] Excluindo o campo 'safra duipicado?' do pergunte AGRA840F11.")
		RecLock('SX1',.F.)
		SX1->(DbDelete())
		SX1->(MsUnlock())
	EndIf
	If SX1->(DbSeek(PadR('AGRA840F11',Len(SX1->X1_GRUPO))+'02'))
		conout("[RUP_AGR] Excluindo o campo 'Produto duipicado?' do pergunte AGRA840F11.")
		RecLock('SX1',.F.)
		SX1->(DbDelete())
		SX1->(MsUnlock())
	EndIf
	If SX1->(DbSeek(PadR('AGRA840F11',Len(SX1->X1_GRUPO))+'03'))
		conout("[RUP_AGR] Excluindo o campo 'Localduipicado?' do pergunte AGRA840F11.")
		RecLock('SX1',.F.)
		SX1->(DbDelete())
		SX1->(MsUnlock())
	EndIf
	If SX1->(DbSeek(PadR('AGRA840F11',Len(SX1->X1_GRUPO))+'04'))
		conout("[RUP_AGR] Excluindo o campo 'Armazem duipicado?' do pergunte AGRA840F11.")
		RecLock('SX1',.F.)
		SX1->(DbDelete())
		SX1->(MsUnlock())
	EndIf

return Nil


Static Function AjustaSX3()
	//Atualiza tamanho 	
	DbSelectArea("SX3")
	SX3->(dbSetOrder(2))

	If SX3->(dbSeek('DXK_TALHAO'))
		RecLock("SX3")
		SX3->X3_TAMANHO := 10
		MSUnlock("SX3")
		conout("[RUP_AGR] Alterando a propriedade tamanho para DXK_TALHAO .")
	EndIf

	If SX3->(dbSeek("NJJ_PESO1"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NJJ_PESO1 .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 11
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NJJ_PESO2"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NJJ_PESO2 .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 11
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NJJ_PSBASE"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NJJ_PSBASE .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 11
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NJJ_PSDESC"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NJJ_PSDESC .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 11
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NJJ_PSEXTR"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NJJ_PSEXTR .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 11
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NJJ_PSLIQU"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NJJ_PSLIQU .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 11
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NJJ_PSSUBT"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NJJ_PSSUBT .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 11
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NJJ_QTDFIS"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NJJ_QTDFIS .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 11
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NJM_QTDFCO"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NJM_QTDFCO .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 11
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NJM_QTDFIS"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NJM_QTDFIS .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 11
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NK3_PRECO"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NK3_PRECO .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 16
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NN4_TALHAO"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NN4_TALHAO .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 10
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NNP_TALHAO"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NNP_TALHAO .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 10
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NP1_TALHAO"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NP1_TALHAO .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 10
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NP5_TALHAO"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NP5_TALHAO .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 10
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NPA_TALHAO"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NPA_TALHAO .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 10
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NPO_TALHAO"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NPO_TALHAO .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 10
		MSUnlock("SX3")
	EndIf
	If SX3->(dbSeek("NPP_PERDES"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NPP_PERDES .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 8
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NPS_PERDES"))
		conout("[RUP_AGR] Alterando a propriedade tamanho para NPS_PERDES .")
		RecLock("SX3")
		SX3->X3_TAMANHO := 8
		MSUnlock("SX3")
	EndIf

	// 	contexto
	If SX3->(dbSeek("NNJ_CODDES"))
		conout("[RUP_AGR] Alterando a propriedade contexto para NNJ_CODDES .")
		RecLock("SX3")
		SX3->X3_CONTEXT := 'R'
		MSUnlock("SX3")
	EndIf

	If SX3->(dbSeek("NNJ_DESDES"))
		conout("[RUP_AGR] Alterando a propriedade contexto para NNJ_DESDES .")
		RecLock("SX3")
		SX3->X3_CONTEXT := 'R'
		MSUnlock("SX3")
	EndIf

	//DECIMAL
	if SX3->(dbSeek('NJJ_PESO1'))
		conout("[RUP_AGR] Alterando a propriedade DECIMAL do campo NJJ_PESO1 .")
		RecLock("SX3")
		SX3->X3_DECIMAL := 4
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NJJ_PESO2'))
		conout("[RUP_AGR] Alterando a propriedade DECIMAL do campo NJJ_PESO2 .")
		RecLock("SX3")
		SX3->X3_DECIMAL := 4
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NJJ_PSBASE'))
		conout("[RUP_AGR] Alterando a propriedade DECIMAL do campo PSBASE .")
		RecLock("SX3")
		SX3->X3_DECIMAL := 4
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NJJ_PSDESC'))
		conout("[RUP_AGR] Alterando a propriedade DECIMAL do campo PSDESC .")
		RecLock("SX3")
		SX3->X3_DECIMAL := 4
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NJJ_PSEXTR'))
		conout("[RUP_AGR] Alterando a propriedade DECIMAL do campo PSEXTR .")
		RecLock("SX3")
		SX3->X3_DECIMAL := 4
		MSUnlock("SX3")
	EndIf

	if SX3->(dbSeek('NJJ_PSLIQU'))
		conout("[RUP_AGR] Alterando a propriedade DECIMAL do campo NJJ_PSLIQU .")
		RecLock("SX3")
		SX3->X3_DECIMAL := 4
		MSUnlock("SX3")
	EndIf

	if SX3->(dbSeek('NJJ_PSSUBT'))
		conout("[RUP_AGR] Alterando a propriedade DECIMAL do campo NJJ_PSSUBT.")
		RecLock("SX3")
		SX3->X3_DECIMAL := 4
		MSUnlock("SX3")
	EndIf

	if SX3->(dbSeek('NJJ_QTDFIS'))
		conout("[RUP_AGR] Alterando a propriedade DECIMAL do campo NJJ_QTDFIS .")
		RecLock("SX3")
		SX3->X3_DECIMAL := 4
		MSUnlock("SX3")
	EndIf

	if SX3->(dbSeek('NJM_QTDFCO'))
		conout("[RUP_AGR] Alterando a propriedade DECIMAL do campo NJM_QTDFCO .")
		RecLock("SX3")
		SX3->X3_DECIMAL := 4
		MSUnlock("SX3")
	EndIf

	if SX3->(dbSeek('NJM_QTDFIS'))
		conout("[RUP_AGR] Alterando a propriedade DECIMAL do campo NJM_QTDFIS .")
		RecLock("SX3")
		SX3->X3_DECIMAL := 4
		MSUnlock("SX3")
	EndIf

	//f3
	if SX3->(dbSeek('DXC_TM'))
		conout("[RUP_AGR] Alterando a propriedade f3 do campo DXC_TM.")
		RecLock("SX3")
		SX3->X3_F3 := 'SF5DES'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('DXN_CLIENT'))
		conout("[RUP_AGR] Alterando a propriedade f3 do campo DXN_CLIENT.")
		RecLock("SX3")
		SX3->X3_F3 := 'DXDNN1'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('DXQ_BLOCO'))
		conout("[RUP_AGR] Alterando a propriedade f3 do campo DXQ_BLOCO.")
		RecLock("SX3")
		SX3->X3_F3 := ' '
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NJM_OPEFIS'))
		conout("[RUP_AGR] Alterando a propriedade f3 do campo NJM_OPEFIS.")
		RecLock("SX3")
		SX3->X3_F3 := ' '
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NJR_OPEFIS'))
		conout("[RUP_AGR] Alterando a propriedade f3 do campo NJR_OPEFIS.")
		RecLock("SX3")
		SX3->X3_F3 := ' '
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NJX_OPEFIS'))
		conout("[RUP_AGR] Alterando a propriedade f3 do campo NJX_OPEFIS.")
		RecLock("SX3")
		SX3->X3_F3 := ' '
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NN7_CODFAV'))
		conout("[RUP_AGR] Alterando a propriedade f3 do campo NN7_CODFAV.")
		RecLock("SX3")
		SX3->X3_F3 := 'NJ0'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NNK_PROALT'))
		conout("[RUP_AGR] Alterando a propriedade f3 do campo NNK_PROALT.")
		RecLock("SX3")
		SX3->X3_F3 := 'SB1'
		MSUnlock("SX3")
	EndIf
	//inibrowse	
	if SX3->(dbSeek('DX8_MUN'))
		conout("[RUP_AGR] Alterando a propriedade ini-browse do campo DX8_MUN.")
		RecLock("SX3")
		SX3->X3_INIBRW := 'POSICIONE("CC2",1,xFilial("CC2")+DX8->DX8_EST+DX8->DX8_COD_MU,"CC2_MUN")'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('DXX_NOMUSU'))
		conout("[RUP_AGR] Alterando a propriedade ini-browse do campo DXX_NOMUSU.")
		RecLock("SX3")
		SX3->X3_INIBRW := 'USRRETNAME(DXX->DXX_CODUSU)'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NK8_DESCRI'))
		conout("[RUP_AGR] Alterando a propriedade ini-browse do campo NK8_DESCRI .")
		RecLock("SX3")
		SX3->X3_INIBRW := "POSICIONE('NK0',1,XFILIAL('NK0')+NK8->NK8_CODIDX,'NK0_DESCRI')"
		MSUnlock("SX3")
	EndIf

	if SX3->(dbSeek('NL0_CODSFP'))
		conout("[RUP_AGR] Alterando a propriedade ini-browse do campo NL0_CODSFP.")
		RecLock("SX3")
		SX3->X3_INIBRW := "IIF(INCLUI,'',POSICIONE('NJU',1,XFILIAL('NJU')+NL0->NL0_CODSAF,'NJU_CODSAF'))"
		MSUnlock("SX3")
	EndIf

	if SX3->(dbSeek('NN7_NLJFAV'))
		conout("[RUP_AGR] Alterando a propriedade ini-browse do campo NN7_NLJFAV.")
		RecLock("SX3")
		SX3->X3_INIBRW := "POSICIONE('NJ0',1,XFILIAL('NJ0')+ NN7->(NN7_CODFAV+NN7_LOJFAV),'NJ0_NOMLOJ')"
		MSUnlock("SX3")
	EndIf

	if SX3->(dbSeek('NN7_NOMFAV'))
		conout("[RUP_AGR] Alterando a propriedade ini-browse do campo NN7_NOMFAV.")
		RecLock("SX3")
		SX3->X3_INIBRW := "POSICIONE('NJ0',1,XFILIAL('NJ0')+ NN7->(NN7_CODFAV+NN7_LOJFAV),'NJ0_NOME')"
		MSUnlock("SX3")
	EndIf

	//PICTURE
	if SX3->(dbSeek('NJJ_PESO1'))
		conout("[RUP_AGR] Alterando a propriedade PICTURE do campo NJJ_PESO1.")
		RecLock("SX3")
		SX3->X3_PICTURE := '@E 999,999.9999'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NJJ_PESO2'))
		conout("[RUP_AGR] Alterando a propriedade PICTURE do campo NJJ_PESO2.")
		RecLock("SX3")
		SX3->X3_PICTURE := '@E 999,999.9999'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NJJ_PSBASE'))
		conout("[RUP_AGR] Alterando a propriedade PICTURE do campo NJJ_PSBASE.")
		RecLock("SX3")
		SX3->X3_PICTURE := '@E 999,999.9999'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NJJ_PSDESC'))
		conout("[RUP_AGR] Alterando a propriedade PICTURE do campo NJJ_PSDESC.")
		RecLock("SX3")
		SX3->X3_PICTURE := '@E 999,999.9999'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NJJ_PSEXTR'))
		conout("[RUP_AGR] Alterando a propriedade PICTURE do campo NJJ_PSEXTR.")
		RecLock("SX3")
		SX3->X3_PICTURE := '@E 999,999.9999'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NJJ_PSLIQU'))
		conout("[RUP_AGR] Alterando a propriedade PICTURE do campo NJJ_PSLIQU.")
		RecLock("SX3")
		SX3->X3_PICTURE := '@E 999,999.9999'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NJJ_PSSUBT'))
		conout("[RUP_AGR] Alterando a propriedade PICTURE do campo NJJ_PSSUBT.")
		RecLock("SX3")
		SX3->X3_PICTURE := '@E 999,999.9999'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NJJ_QTDFIS'))
		conout("[RUP_AGR] Alterando a propriedade PICTURE do campo NJJ_QTDFIS.")
		RecLock("SX3")
		SX3->X3_PICTURE := '@E 999,999.9999'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NJM_QTDFCO'))
		conout("[RUP_AGR] Alterando a propriedade PICTURE do campo NJM_QTDFCO.")
		RecLock("SX3")
		SX3->X3_PICTURE := '@E 999,999.9999'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NJM_QTDFIS'))
		conout("[RUP_AGR] Alterando a propriedade PICTURE do campo NJM_QTDFIS.")
		RecLock("SX3")
		SX3->X3_PICTURE := '@E 999,999.9999'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NK3_PRECO'))
		conout("[RUP_AGR] Alterando a propriedade PICTURE do campo NK3_PRECO.")
		RecLock("SX3")
		SX3->X3_PICTURE := '@E 9,999,999,999,999.99'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NN0_DVAGE'))
		conout("[RUP_AGR] Alterando a propriedade PICTURE do campo NN0_DVAGE.")
		RecLock("SX3")
		SX3->X3_PICTURE := '@!'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NN0_DVCTA'))
		conout("[RUP_AGR] Alterando a propriedade PICTURE do campo NN0_DVCTA.")
		RecLock("SX3")
		SX3->X3_PICTURE := '@!'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NN7_NOMFAV'))
		conout("[RUP_AGR] Alterando a propriedade PICTURE do campo NN7_NOMFAV.")
		RecLock("SX3")
		SX3->X3_PICTURE := '@!'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NPP_PERDES'))
		conout("[RUP_AGR] Alterando a propriedade PICTURE do campo NPP_PERDES.")
		RecLock("SX3")
		SX3->X3_PICTURE := '@E 99,999.99'
		MSUnlock("SX3")
	EndIf
	if SX3->(dbSeek('NPS_PERDES'))
		conout("[RUP_AGR] Alterando a propriedade PICTURE do campo NPS_PERDES.")
		RecLock("SX3")
		SX3->X3_PICTURE := '@E 99,999.99'
		MSUnlock("SX3")
	EndIf

	//relacao
	If SX3->(DbSeek("DX8_MUN"))
		conout("[RUP_AGR] Alterando o inicializador padrao do campo DX8_MUN.")
		RecLock("SX3")
		SX3->X3_RELACAO := "POSICIONE('CC2',1,xFilial('CC2')+DX8->DX8_EST+DX8->DX8_COD_MU,'CC2_MUN')"
		SX3->(MsUnlock())
	EndIf

	If SX3->(DbSeek("DXE_DESCPR"))
		conout("[RUP_AGR] Alterando o inicializador padrao do campo DXE_DESCPR.")
		RecLock("SX3")
		SX3->X3_RELACAO := 'If(!INCLUI,Posicione("SB1",1,xFilial("SB1")+DXE->DXE_CODPRO,"B1_DESC"),"")'
		SX3->(MsUnlock())
	EndIf

	If SX3->(DbSeek("DXX_NOMUSU"))
		conout("[RUP_AGR] Alterando o inicializador padrao do campo DXX_NOMUSU.")
		RecLock("SX3")
		SX3->X3_RELACAO := "IF(!INCLUI,USRRETNAME(DXX->DXX_CODUSU),'')"
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NJF_SEMENT"))
		conout("[RUP_AGR] Alterando o inicializador padrao do campo NJF_SEMENT.")
		RecLock("SX3")
		SX3->X3_RELACAO := "'2'"
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NJF_STATUS"))
		conout("[RUP_AGR] Alterando o inicializador padrao do campo NJF_STATUS.")
		RecLock("SX3")
		SX3->X3_RELACAO := " "
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NJK_OBRGT"))
		conout("[RUP_AGR] Alterando o inicializador padrao do campo NJK_OBRGT.")
		RecLock("SX3")
		SX3->X3_RELACAO := "'2'"
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NJK_RESINF"))
		conout("[RUP_AGR] Alterando o inicializador padrao do campo NJK_RESINF.")
		RecLock("SX3")
		SX3->X3_RELACAO := "'2'"
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NK8_ATIVO"))
		conout("[RUP_AGR] Alterando o inicializador padrao do campo NK8_ATIVO.")
		RecLock("SX3")
		SX3->X3_RELACAO := "'S'"
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NK8_DESCRI"))
		conout("[RUP_AGR] Alterando o inicializador padrao do campo NK8_DESCRI.")
		RecLock("SX3")
		SX3->X3_RELACAO := "POSICIONE('NK0',1,XFILIAL('NK0')+NK8->NK8_CODIDX,'NK0_DESCRI')"
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NL0_ESPECI"))
		conout("[RUP_AGR] Alterando o inicializador padrao do campo NL0_ESPECI.")
		RecLock("SX3")
		SX3->X3_RELACAO := "IIF(INCLUI,'',POSICIONE('SB1',1,XFILIAL('SB1')+NL0->NL0_PROD,'B1_ESPECIE'))"
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NN7_NLJFAV"))
		conout("[RUP_AGR] Alterando o inicializador padrao do campo NN7_NLJFAV.")
		RecLock("SX3")
		SX3->X3_RELACAO := "IF(INCLUI,' ',POSICIONE('NJ0',1,XFILIAL('NJ0')+ NN7->(NN7_CODFAV+NN7_LOJFAV),'NJ0_NOMLOJ'))"
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NN7_NOMFAV"))
		conout("[RUP_AGR] Alterando o inicializador padrao do campo NN7_NOMFAV.")
		RecLock("SX3")
		SX3->X3_RELACAO := "IF(INCLUI,' ',POSICIONE('NJ0',1,XFILIAL('NJ0')+ NN7->(NN7_CODFAV+NN7_LOJFAV),'NJ0_NOME'))"
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NNJ_OBRGT"))
		conout("[RUP_AGR] Alterando o inicializador padrao do campo NNJ_OBRGT.")
		RecLock("SX3")
		SX3->X3_RELACAO := "'2'"
		SX3->(MsUnlock())
	EndIf

	If SX3->(DbSeek("NNK_PROALT"))
		conout("[RUP_AGR] Alterando o inicializador padrao do campo NNK_PROALT.")
		RecLock("SX3")
		SX3->X3_RELACAO := ""
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NPM_STATUS"))
		conout("[RUP_AGR] Alterando o inicializador padrao do campo NPM_STATUS.")
		RecLock("SX3")
		SX3->X3_RELACAO := "'6'"
		SX3->(MsUnlock())
	EndIf

	//X3_TITULO	
	If SX3->(DbSeek("DXN_CLIENT"))
		conout("[RUP_AGR] Alterando o titulo do campo DXN_CLIENT.")
		RecLock("SX3")
		SX3->X3_TITULO := "Cliente"
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NJU_DESCRI"))
		conout("[RUP_AGR] Alterando o titulo do campo NJU_DESCRI.")
		RecLock("SX3")
		SX3->X3_TITULO := "Descricao"
		SX3->(MsUnlock())
	EndIf

	//X3_TRIGGER
	If SX3->(DbSeek("DXJ_CODVAR"))
		conout("[RUP_AGR] Alterando o X3_TRIGGER do campo DXJ_CODVAR.")
		RecLock("SX3")
		SX3->X3_TRIGGER := "''"
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("DXL_SAFRA"))
		conout("[RUP_AGR] Alterando o X3_TRIGGER do campo DXL_SAFRA.")
		RecLock("SX3")
		SX3->X3_TRIGGER := "'' "
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NN3_SAFRA"))
		conout("[RUP_AGR] Alterando o X3_TRIGGER do campo NN3_SAFRA.")
		RecLock("SX3")
		SX3->X3_TRIGGER := "'' "
		SX3->(MsUnlock())
	EndIf

	//X3_VALID
	If SX3->(DbSeek("DXS_CODCTP"))
		conout("[RUP_AGR] Alterando o X3_VALID do campo DXS_CODCTP.")
		RecLock("SX3")
		SX3->X3_VALID := "Vazio() .Or. (ExistCPO('ADA') .And. AGRA750CPO())"
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NJF_SEMENT"))
		conout("[RUP_AGR] Alterando o X3_VALID do campo NJF_SEMENT.")
		RecLock("SX3")
		SX3->X3_VALID := "Pertence('12')"
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NN0_CODBCO"))
		conout("[RUP_AGR] Alterando o X3_VALID do campo NN0_CODBCO.")
		RecLock("SX3")
		SX3->X3_VALID := " "
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NN6_CODBCO"))
		conout("[RUP_AGR] Alterando o X3_VALID do campo NN6_CODBCO.")
		RecLock("SX3")
		SX3->X3_VALID := "ExistCpo('SX5','K6'+M->NN6_CODBCO)"
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NN7_LOJFAV"))
		conout("[RUP_AGR] Alterando o X3_VALID do campo NN7_LOJFAV.")
		RecLock("SX3")
		SX3->X3_VALID := "ExistCpo('NJ0',FWFldGet('NN7_CODFAV')+FWFldGet('NN7_LOJFAV'))"
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NNG_CODBCO"))
		conout("[RUP_AGR] Alterando o X3_VALID do campo NNG_CODBCO.")
		RecLock("SX3")
		SX3->X3_VALID := "ExistCpo('SX5','K6'+FwFldGet('NNG_CODBCO'))"
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NNG_CODFAV"))
		conout("[RUP_AGR] Alterando o X3_VALID do campo NNG_CODFAV.")
		RecLock("SX3")
		SX3->X3_VALID := "Vazio() .Or. ExistCpo('SA2')"
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("NNG_LOJFAV"))
		conout("[RUP_AGR] Alterando o X3_VALID do campo NNG_LOJFAV.")
		RecLock("SX3")
		SX3->X3_VALID := "ExistCpo('SA2',NNG->(NNG_CODFAV+NNG_LOJFAV))"
		SX3->(MsUnlock())
	EndIf
	//X3_VISUAL
	if SX3->(DbSeek("DXL_CODPRO"))
		conout("[RUP_AGR] Alterando o X3_VISUAL do campo DXL_CODPRO.")
		RecLock("SX3")
		SX3->X3_VISUAL := "A"
		SX3->(MsUnlock())
	EndIf
	if SX3->(DbSeek("NN7_CODFAV"))
		conout("[RUP_AGR] Alterando o X3_VISUAL do campo NN7_CODFAV.")
		RecLock("SX3")
		SX3->X3_VISUAL := "A"
		SX3->(MsUnlock())
	EndIf
	if SX3->(DbSeek("NN7_LOJFAV"))
		conout("[RUP_AGR] Alterando o X3_VISUAL do campo NN7_LOJFAV.")
		RecLock("SX3")
		SX3->X3_VISUAL := "A"
		SX3->(MsUnlock())
	EndIf

	//reserv
	if SX3->(DbSeek("DXB_ROTINA"))
		conout("[RUP_AGR] Alterando o X3_RESERV do campo DXB_ROTINA.")
		RecLock("SX3")
		SX3->X3_RESERV := "×À"
		SX3->(MsUnlock())
	EndIf
	conout("[RUP_AGR] fim da EXECUCAO.")	

Return  Nil