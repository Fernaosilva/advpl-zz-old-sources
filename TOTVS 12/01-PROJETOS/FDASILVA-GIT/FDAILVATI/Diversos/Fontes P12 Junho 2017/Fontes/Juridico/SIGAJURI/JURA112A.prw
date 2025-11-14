#INCLUDE "JURA112A.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "FWMBROWSE.CH"

#DEFINE COLSPAN	6		//Posição no array aCabecalho que identifica a quantidade de colunas que serão mescladas

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA112A
Relatório de auditoria - Analítico e Resumido 

@author Jorge Luis Branco Martins Junior
@since 20/08/15
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA112A()
Local lRet    := .F.
Local aArea   := GetArea()
Local oDtCorte

	DEFINE MSDIALOG oDlg TITLE STR0001 FROM 233,200 TO 350,510 PIXEL // Relatório de Auditoria

	oDtCorte := TJurPnlCampo():New(02,16,50,20,oDlg,STR0002,'NSZ_DTINCL',{|| },{|| },,,,,)//"Data de corte"	
	
	@ 035,016 Button STR0003 Size 050,015 PIXEL OF oDlg  Action ( Processa({|lRet| lRet := J112ARelat(oDtCorte:Valor)}), oDlg:End() )		//Auditoria
	@ 035,095 Button STR0019 Size 050,015 PIXEL OF oDlg  Action oDlg:End() //"Sair"
	
	ACTIVATE MSDIALOG oDlg CENTERED 

	RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J112ARelat
Rotina de inclusão na contabilidade e relatório de conferencia contabil

@author Jorge Luis Branco Martins Junior
@since 28/06/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J112ARelat(dDataCorte)
Local aArea      := GetArea()
Local lRet       := .T.
Local lContem    := .F.
Local lDataCt    := .F.
Local cAliasA    := GetNextAlias()
Local cQuery     := ""
Local aCodigos   := {}
Local aTabelas   := {}
Local aCabecalho := {}
Local aDados     := {}
Local nN         := 0
Local nCt        := 0
Local nPartic    := 0
Local cLinha     := ""
Local cNomeCam   := ""
Local cTitCampo  := ""
Local cDescCab   := ""
Local cTipo      := ""
Local cCabec
Local cArq
Local cExtens    := "Arquivo XLS | *.xls"
Local nHdl
Local aCabResumo := {}
Local aProvavel  := {}
Local aPossivel  := {}
Local aSemProvi	 := {}
Local cArqResumo := ""
Local cMesAnoAtu := MesExtenso( Month(dDataBase) ) 	+ "/" + cValToChar( Year(dDataBase) )
Local cMesAnoDtC := ""
Local cArqTmp	 := ""
Local cArqTmpRes := ""
Local cTmp 		 := ""
Local cTmpRes 	 := ""
Local cDirDest   := ""

Default dDataCorte := Date() 

If Empty(dDataCorte)
	dDataCorte := Date()
EndIf

cMesAnoDtC := MesExtenso( Month(dDataCorte) ) + "/" + cValToChar( Year(dDataCorte) )

ProcRegua(0)
IncProc(STR0089)	//"Selecionando Registros"

// 1 - Descrição 
// 2 - Campo
// 3 - Descrição cabeçalho
// 4 - Tipo
// 5 - Particulares de identificação (Exemplo: NT2_VALOR tem Embargo e Recurso)
//------------------- Cabecalho do Relatorio Excel na variavel auxiliar ---------------------
aadd(aCabecalho, {STR0004, '0'              , STR0005, '' , 0, 17	})  //'Status' - 'Assuntos Jurídicos'
aadd(aCabecalho, {STR0026, 'CAJURI'         , ''     , '' , 0, 0	})  //"Código Assunto Jurídico"
aadd(aCabecalho, {STR0027, 'NUMPRO'         , ''     , '' , 0, 0	})  //"Número Processo"
aadd(aCabecalho, {STR0006, 'ENVOLVIDO'      , ''     , '' , 0, 0	})  //"Envolvidos"
aadd(aCabecalho, {STR0007, 'COMARCA'        , ''     , '' , 0, 0	})  //'Comarca'
aadd(aCabecalho, {STR0008, 'FORO'           , ''     , '' , 0, 0	})  //'Foro'
aadd(aCabecalho, {STR0009, 'VARA'           , ''     , '' , 0, 0	})  //'Vara'
aadd(aCabecalho, {STR0010, 'VALORCAUSA'     , ''     , 'N', 0, 0	})  //'Valor da Causa'
aadd(aCabecalho, {STR0011, 'VALORENV'       , ''     , 'N', 0, 0	})  //'Valor Envolvido'
aadd(aCabecalho, {STR0012, 'EMBARGO'        , ''     , 'N', 1, 0	})  //"Embargos"
aadd(aCabecalho, {STR0013, 'RECURSO'        , ''     , 'N', 2, 0	})  //"Recursos"
aadd(aCabecalho, {STR0014, 'SALDO'          , ''     , 'N', 0, 0	})  //'Saldo das Garantias'
aadd(aCabecalho, {STR0015, 'DESPESAS'       , ''     , 'N', 0, 0	})  //'Despesas Jurídicas'
aadd(aCabecalho, {STR0087, 'DTINCL'         , ''     , 'D', 0, 0	})  //"Data de Inclusão"
aadd(aCabecalho, {STR0088, 'DTREAB'         , ''     , 'D', 0, 0	})  //"Data de Reabertura"
aadd(aCabecalho, {STR0016, 'DTENCE'         , ''     , 'D', 0, 0	})  //"Data de Encerramento"
aadd(aCabecalho, {STR0017, 'JUSTIF'         , ''     , '' , 0, 0	})  //'Motivo do Encerramento'

aadd(aCabecalho, {STR0028, 'PROGNATUAL'     , STR0033 + " - " + cMesAnoAtu	, '' , 1, 5	}) //'Prognóstico' - 'Mês Atual'
aadd(aCabecalho, {STR0029, 'VLPROV'         , ''     						, 'N', 1, 0 }) //'Valor de Provisão'
aadd(aCabecalho, {STR0030, 'VJPROV'         , ''     						, 'N', 1, 0	}) //'Valor de Juros'
aadd(aCabecalho, {STR0031, 'VCPROV'         , ''     						, 'N', 1, 0	}) //'Valor de Correção'
aadd(aCabecalho, {STR0032, 'NSZ_VAPROV'     , ''     						, 'N', 1, 0	}) //'Valor Atualizado'

aadd(aCabecalho, {STR0028, 'PROGNDATACORTE' , STR0034 + " - " + cMesAnoDtC	, '' , 2, 6	}) //'Prognóstico' - 'Data Corte' 
aadd(aCabecalho, {STR0035, 'DDATACORTE'     , ''     						, 'D', 2, 0	}) //'Referência'
aadd(aCabecalho, {STR0029, 'PRODATACORTE'   , ''     						, 'N', 2, 0	}) //'Valor de Provisão'
aadd(aCabecalho, {STR0030, 'JURDATACORTE'   , ''     						, 'N', 2, 0	}) //'Valor de Juros'
aadd(aCabecalho, {STR0031, 'CORDATACORTE'   , ''     						, 'N', 2, 0	}) //'Valor de Correção'
aadd(aCabecalho, {STR0032, 'NSZ_VAPROV'     , ''     						, 'N', 2, 0	}) //'Valor Atualizado'

aadd(aCabecalho, {STR0028, 'PROGNDATACORTE' , STR0036, '' , 3, 6	}) //'Prognóstico' - 'Diferença entre Mês Atual e Data Corte'
aadd(aCabecalho, {STR0029, 'DIFPRODTCORTE'  , ''     , 'N', 3, 0	}) //'Valor de Provisão'
aadd(aCabecalho, {STR0030, 'DIFJURDTCORTE'  , ''     , 'N', 3, 0	}) //'Valor de Juros'
aadd(aCabecalho, {STR0031, 'DIFCORDTCORTE'  , ''     , 'N', 3, 0	}) //'Valor de Correção'
aadd(aCabecalho, {STR0032, 'NSZ_VAPROV'     , ''     , 'N', 3, 0	}) //'Valor Atualizado'
aadd(aCabecalho, {STR0037, '1'              , ''     , '' , 3, 0	}) //'Tipo de Movimentação'

aadd(aCabecalho, {STR0028, 'PROGNDATAINI'   , STR0038, '' , 5, 6	}) // 'Prognóstico' - 'Registro Inícial'
aadd(aCabecalho, {STR0039, 'DDATAINI'       , ''     , 'D', 5, 0	}) //'Data do Registro'
aadd(aCabecalho, {STR0029, 'PRODATAINI'     , ''     , 'N', 5, 0	}) //'Valor de Provisão'
aadd(aCabecalho, {STR0030, 'JURDATAINI'     , ''     , 'N', 5, 0	}) //'Valor de Juros'
aadd(aCabecalho, {STR0031, 'CORDATAINI'     , ''     , 'N', 5, 0	}) //'Valor de Correção'
aadd(aCabecalho, {STR0032, 'NSZ_VAPROV'     , ''     , 'N', 5, 0	}) //'Valor Atualizado'

aadd(aCabecalho, {STR0028, 'PROGNDATAINI'   , STR0040, '' , 4, 6	}) // 'Prognóstico' - 'Diferença entre Mês Atual e Registro Inicial'
aadd(aCabecalho, {STR0029, 'DIFPRODTINI'    , ''     , 'N', 4, 0	}) //'Valor de Provisão'
aadd(aCabecalho, {STR0030, 'DIFJURDTINI'    , ''     , 'N', 4, 0	}) //'Valor de Juros'
aadd(aCabecalho, {STR0031, 'DIFCORDTINI'    , ''     , 'N', 4, 0	}) //'Valor de Correção'
aadd(aCabecalho, {STR0032, 'NSZ_VAPROV'     , ''     , 'N', 4, 0	}) //'Valor Atualizado'
aadd(aCabecalho, {STR0037, '2'              , ''     , '' , 4, 0	}) //'Tipo de Movimentação'

Aadd(aCabResumo, {STR0041, "C"} )//"Status das Alterações"	
Aadd(aCabResumo, {STR0042, "N"} )//"Quantidade"
Aadd(aCabResumo, {STR0043, "N"} )//"Provisão Anterior"
Aadd(aCabResumo, {STR0044, "N"} )//"Provisão Atual"
Aadd(aCabResumo, {STR0045, "N"} )//"Alterações Contabilidade" -> Diferenca entre a provisão anterior e a atual

Aadd(aProvavel, {STR0046, 0, 0, 0, 0} )//"Remoto\Possível para Provável"
Aadd(aProvavel, {STR0047, 0, 0, 0, 0} )//"Provável para Remoto\Possível"
Aadd(aProvavel, {STR0048, 0, 0, 0, 0} )//"Aumento da Provisão"	
Aadd(aProvavel, {STR0049, 0, 0, 0, 0} )//"Apenas Atualização do Valor"
Aadd(aProvavel, {STR0050, 0, 0, 0, 0} )//"Redução da Provisão"
Aadd(aProvavel, {STR0051, 0, 0, 0, 0} )//"Encerramento do Processo"
Aadd(aProvavel, {STR0052, 0, 0, 0, 0} )//"Reabertura do Processo"
Aadd(aProvavel, {STR0053, 0, 0, 0, 0} )//"Casos Novos"
Aadd(aProvavel, {STR0054, 0, 0, 0, 0} )//"Sem Provisão"
Aadd(aProvavel, {STR0055, 0, 0, 0, 0} )//"Sem Alterações/Atualizações"
Aadd(aProvavel, {STR0056, 0, 0, 0, 0} )//"Total"

Aadd(aPossivel, {STR0057, 0, 0, 0, 0} )//"Possível para Provável\Remoto"
Aadd(aPossivel, {STR0058, 0, 0, 0, 0} )//"Remoto\Provável para Possível"
Aadd(aPossivel, {STR0048, 0, 0, 0, 0} )//"Aumento da Provisão"
Aadd(aPossivel, {STR0049, 0, 0, 0, 0} )//"Apenas Atualização do Valor"
Aadd(aPossivel, {STR0050, 0, 0, 0, 0} )//"Redução da Provisão"
Aadd(aPossivel, {STR0051, 0, 0, 0, 0} )//"Encerramento do Processo"
Aadd(aPossivel, {STR0052, 0, 0, 0, 0} )//"Reabertura do Processo"
Aadd(aPossivel, {STR0053, 0, 0, 0, 0} )//"Casos Novos"
Aadd(aPossivel, {STR0054, 0, 0, 0, 0} )//"Sem Provisão"
Aadd(aPossivel, {STR0055, 0, 0, 0, 0} )//"Sem Alterações/Atualizações"
Aadd(aPossivel, {STR0056, 0, 0, 0, 0} )//"Total"

Aadd(aSemProvi, {STR0049, 0, 0, 0, 0} )//"Apenas Atualização do Valor"
Aadd(aSemProvi, {STR0051, 0, 0, 0, 0} )//"Encerramento do Processo"
Aadd(aSemProvi, {STR0052, 0, 0, 0, 0} )//"Reabertura do Processo"
Aadd(aSemProvi, {STR0053, 0, 0, 0, 0} )//"Casos Novos"
Aadd(aSemProvi, {STR0054, 0, 0, 0, 0} )//"Sem Provisão"
Aadd(aSemProvi, {STR0055, 0, 0, 0, 0} )//"Sem Alterações/Atualizações"
Aadd(aSemProvi, {STR0056, 0, 0, 0, 0} )//"Total"

//-------------------------------------------------------------------------------------------

	If lRet
		cQuery := "SELECT NV3_CAJURI CAJURI, NSZ_CFCORR CFCORR, NSZ_FILIAL FILIAL FROM "+RetSqlName("NV3")+" NV3 "+ CRLF
		cQuery +=   " LEFT JOIN "+RetSqlName("NSZ")+" NSZ "+ CRLF
		cQuery +=      " ON NV3_CAJURI = NSZ_COD "+ CRLF
		cQuery +=     " AND NSZ_FILIAL = '" + xFilial("NSZ") + "' "+ CRLF
		cQuery +=     " AND NSZ.D_E_L_E_T_ = ' ' "+ CRLF
		cQuery += " WHERE NV3_FILIAL = '" + xFilial("NV3") + "' and NV3.D_E_L_E_T_ = ' ' GROUP BY NV3_CAJURI, NSZ_CFCORR, NSZ_FILIAL "
	
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasA,.T.,.T.)
		(cAliasA)->( dbGoTop() )
		
		If !(cAliasA)->( EOF() )
			While !(cAliasA)->( EOF() )
				If !EMPTY(ALLTRIM((cAliasA)->CFCORR))
					aAdd(aCodigos,{(cAliasA)->CAJURI,(cAliasA)->FILIAL})
				EndIf
				(cAliasA)->( dbSkip() )
			End

			(cAliasA)->( dbcloseArea() )
			aAdd(aTabelas,'NSZ')
	
			If Len(aCodigos) >= 1
				lRet := JURA002( aCodigos, aTabelas )
			EndIf

			If !lRet
				MsgAlert(STR0018)//Houve erro na correção de valores	 		
			EndIf
		Else
			(cAliasA)->( dbcloseArea() )
		EndIf
	EndIf

	If lRet
		IncProc(STR0089)	//"Selecionando Registros"
		cAliasA := GetNextAlias()
		cQuery := J112AQuery(dDataCorte)
		cQuery := ChangeQuery(cQuery)
					
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasA,.T.,.T.)
		
		If !(cAliasA)->( EOF() )
			lContem := .T.
		Else
			(cAliasA)->( dbcloseArea() )
		EndIf
	EndIf

	If lRet .And. lContem
		cArq := StrTran(Lower(cGetFile(cExtens,STR0020,,'C:\',.F.))+".xls",".xls.xls",".xls")
		
		If cArq <> ".xls"
		
			IncProc(STR0090)	//"Gerando Arquivo"
			
			//Carrega arquivo de resumo
			cArqResumo := SubStr( cArq, 1, At(".xls", cArq) - 1 ) + "_" +STR0065+ ".xls" //"Resumido"
			
			//Arquivo temporario
			cArqTmp	   := JurTimeStamp(1) + "_JURA112A.xls"
			cArqTmpRes := JurTimeStamp(1) + "_JURA112A_" + STR0065 + ".xls"	//"Resumido"
			
			//Diretorio e arquivo temporario
			cTmp 	:= "\SPOOL\" + cArqTmp
			cTmpRes := "\SPOOL\" + cArqTmpRes
			 
			//Diretorio de destino 
			cDirDest := SubStr(cArq, 1, Rat("\", cArq))
			
			FErase(cArq)
			FErase(cArqResumo)
			FErase(cTmp)
			FErase(cTmpRes)
			nHdl := FCreate(cTmp)
			
			If nHdl < 0
				JurMsgErro(STR0021 + cTmp + STR0022)	//O arquivo -  não pode ser criado
				Return Nil
			Endif
					
			cCabec := JA112Formt( (cAliasA)->(LastRec()) + 2, Len(aCabecalho), STR0059 )//"Analítico"
		
			If FWrite(nHdl, cCabec, Len(cCabec)) <> Len(cCabec)
				JurMsgErro(STR0023)
			EndIf		
			
			cCabec:= "<tr height=34 style='mso-height-source:userset;height:25.5pt'>"
			
			If FWrite(nHdl, cCabec, Len(cCabec)) <> Len(cCabec)
				JurMsgErro(STR0023)
			EndIf
			
			//Títulos das colunas
			For nCt:= 1 to Len(aCabecalho)
				
				If aCabecalho[nCt][COLSPAN] > 0
				
					cCabec:= " <td colspan='" +cValToChar(aCabecalho[nCt][COLSPAN])+ "' class=xl38 x:str='" +AllTrim(aCabecalho[nCt][3])+;
							 "'><span style='mso-spacerun: yes'> </span>" +AllTrim(aCabecalho[nCt][3])+" </td>"
					
					If FWrite(nHdl, cCabec, Len(cCabec)) <> Len(cCabec)
						If !JurMsgErro(STR0023)
							Exit
						EndIf
					EndIf
				
				EndIf

			Next
			
			cCabec:= "<tr height=34 style='mso-height-source:userset;height:25.5pt'>"
			
			If FWrite(nHdl, cCabec, Len(cCabec)) <> Len(cCabec)
				JurMsgErro(STR0023)
			EndIf
			
			//Títulos das colunas
			For nCt:=1 to Len(aCabecalho)
				cCabec:= " <td class=xl28 x:str='" +AllTrim(aCabecalho[nCt][1])+;
				"'><span style='mso-spacerun: yes'> </span>" +AllTrim(aCabecalho[nCt][1])+" </td>"
				
				If FWrite(nHdl, cCabec, Len(cCabec)) <> Len(cCabec)
					If !JurMsgErro(STR0023)
						Exit
					EndIf
				EndIf
			Next

			While !(cAliasA)->( Eof() )
			
				//Area da linha de TOTAL
				cLinha := "<tr height=34 style='mso-height-source:userset;height:25.5pt'>"
				If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
					If !JurMsgErro(STR0024)
						Return
					EndIf
				EndIf

				If nN == 0
					TcSetField( cAliasA, (cAliasA)->('DTINCL'), 'D', 8, 0 )
					TcSetField( cAliasA, (cAliasA)->('DTENCE'), 'D', 8, 0 )
					TcSetField( cAliasA, (cAliasA)->('DDATACORTE'), 'D', 8, 0 )
					TcSetField( cAliasA, (cAliasA)->('DDATAINI'), 'D', 8, 0 )
					TcSetField( cAliasA, (cAliasA)->('DTREAB'), 'D', 8, 0 )
					nN := 1
				EndIf

				nCt := 0

				For nCt := 1 to Len(aCabecalho)

					cNomeCam  := AllTrim(aCabecalho[nCt][1])
					cTitCampo := AllTrim(aCabecalho[nCt][2])
					cDescCab  := AllTrim(aCabecalho[nCt][3])
					cTipo     := AllTrim(aCabecalho[nCt][4])
					nPartic   := aCabecalho[nCt][5]

					// INDICA OS VALORES PARA CAMPOS DE STATUS E TIPO DE MOVIENTAÇÕES
					If cTitCampo == '0' // Status do Processo
						cVlrCampo := J112AStatus('0', cAliasA, dDataCorte)
					ElseIf cTitCampo == '1' // Tipo de Movimentação ocorrida no processo entre a data de corte e data atual
						cVlrCampo := J112AStatus('1', cAliasA, dDataCorte)
					ElseIf cTitCampo == '2' // Tipo de Movimentação ocorrida no processo entre a data inicial do processo e data atual
						cVlrCampo := J112AStatus('2', cAliasA, dDataCorte)
					ElseIf cTitCampo $ 'PROGNATUAL|PROGNDATACORTE|PROGNDATAINI'
						cProgn := AllTrim((cAliasA)->(&(cTitCampo)))
						If cProgn == '1'
							cVlrCampo := STR0060 //Provável
						ElseIf cProgn == '2'
							cVlrCampo := STR0061 //'Possível'
						ElseIf cProgn == '3'
							cVlrCampo := STR0062 //'Remoto'
						Else
							cVlrCampo := STR0063 //'Sem Prognóstico'
						EndIf
					ElseIf cTitCampo $ 'DIFPRODTCORTE|DIFJURDTCORTE|DIFCORDTCORTE|DIFPRODTINI|DIFJURDTINI|DIFCORDTINI'
						aDados    := J112ADifVal(cAliasA, cTitCampo, dDataCorte)
						cVlrCampo := aDados[1]
						lDataCt   := aDados[2] //Indica que a data de corte é menor que a data de encerramento, e que os valores a serem exibidos serão os de antes do encerramento
					ElseIf cTitCampo <> 'NSZ_VAPROV'
						cVlrCampo := Nil
						cVlrCampo := (cAliasA)->(&(cTitCampo))
					EndIf

					// VERIFICA O TIPO DO CAMPO PARA FORMATACAO
					If cTipo == 'D'
						cClasse := " <td class=xl44>"
					ElseIf cTipo == 'N'
						cClasse := " <td class=xl41 x:num="
					ElseIf cTitCampo == '2'
						cClasse := " <td width=200  style='mso-width-source:userset' class=xl46>"
					Else
						cClasse := " <td class=xl46>"
					EndIf

					If cTitCampo == 'NSZ_VAPROV'
						Do Case
							Case nPartic == 1 //Soma dos valores atuais
								cLinha := cClasse + cValToChar ( (cAliasA)->(&('VLPROV') ) + (cAliasA)->(&('VJPROV') ) + (cAliasA)->(&('VCPROV') ) ) + "></td>"
							Case nPartic == 2 //Soma dos valores na data de corte
								cLinha := cClasse + cValToChar ( (cAliasA)->(&('PRODATACORTE') ) + (cAliasA)->(&('JURDATACORTE') ) + (cAliasA)->(&('CORDATACORTE') ) ) + "></td>"
							Case nPartic == 3 //Soma dos valores de diferença entre data de corte e valores atuais
								If !Empty((cAliasA)->(&('DTENCE') ))
									cLinha := cClasse + cValToChar ( '0' ) + "</td>"
								Else
									If lDataCt
										cLinha := cClasse + cValToChar ( (cAliasA)->(&('PRODATACORTE') ) + (cAliasA)->(&('JURDATACORTE') ) + (cAliasA)->(&('CORDATACORTE') ) ) + "></td>"
									Else
										cLinha := cClasse + cValToChar ( (cAliasA)->(&('DIFPRODTCORTE') ) + (cAliasA)->(&('DIFJURDTCORTE') ) + (cAliasA)->(&('DIFCORDTCORTE') ) ) + "></td>"
									EndIf
								EndIf
							Case nPartic == 4 //Soma dos valores de diferença entre data inicial e valores atuais
								If !Empty((cAliasA)->(&('DTENCE') ))
									cLinha := cClasse + cValToChar ( '0' ) + "</td>"
								Else
									If lDataCt
										cLinha := cClasse + cValToChar ( (cAliasA)->(&('PRODATAINI') ) + (cAliasA)->(&('JURDATAINI') ) + (cAliasA)->(&('CORDATAINI') ) ) + "></td>"
									Else
										cLinha := cClasse + cValToChar ( (cAliasA)->(&('DIFPRODTINI') ) + (cAliasA)->(&('DIFJURDTINI') ) + (cAliasA)->(&('DIFCORDTINI') ) ) + "></td>"
									EndIf
								EndIf
							Case nPartic == 5 //Soma dos valores na data inicial
								cLinha := cClasse + cValToChar ( (cAliasA)->(&('PRODATAINI') ) + (cAliasA)->(&('JURDATAINI') ) + (cAliasA)->(&('CORDATAINI') ) ) + "></td>"
						End Case
					ElseIf cTipo == 'N'
						cLinha := cClasse + cValToChar ( cVlrCampo ) + "></td>"
					Else
						cLinha := cClasse + cValToChar ( cVlrCampo ) + "</td>"
					EndIf

					If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
						If !JurMsgErro(STR0024)
							Exit
						EndIf
					EndIf
				Next

				//------------------------------------
				//Carrega valores para gerar o resumo
				//------------------------------------
				AtuResumo( 	@aProvavel					, @aPossivel 				, (cAliasA)->DTREAB 		, (cAliasA)->DTENCE			,;
							(cAliasA)->PROGNATUAL		, (cAliasA)->VLPROV	 		, (cAliasA)->VCPROV 		, (cAliasA)->VJPROV			,;
							(cAliasA)->PROGNDATACORTE	, (cAliasA)->PRODATACORTE	, (cAliasA)->CORDATACORTE	, (cAliasA)->JURDATACORTE	,;
							(cAliasA)->SITUAC			, (cAliasA)->SITUACDTCORTE	, @aSemProvi)

				(cAliasA)->( dbSkip() )

				cLinha := "</tr>"
				
				If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
					If !JurMsgErro(STR0024)
						Return
					EndIf
				EndIf

			End
			
		(cAliasA)->( dbCloseArea() )
			
		RestArea(aArea)
			
		FClose(nHdl)

		//------------------------------------
		//Grava arquivo de resumo
		//------------------------------------
		IncProc(STR0090 + " " + STR0065)	//"Gerando Arquivo"		//"Resumido"
		lRet := GerArqRes(cTmpRes, aCabResumo, aProvavel, aPossivel, aSemProvi)		
		
		If !lRet
			JurMsgErro( I18N(STR0064, {cArq, cArqResumo}) ) //Não foi gerado algum dos arquivos. Analítico: #1 ou Resumido: #2.
		Else
		
			//Copia o arquivo para destino local
			CpyS2T( cTmp, cDirDest )
			FRename(cDirDest + cArqTmp, cArq) 
			FErase(cTmp)
			
			//Copia o arquivo resumido para destino local
			CpyS2T( cTmpRes, cDirDest )
			FRename(cDirDest + cArqTmpRes, cArqResumo) 
			FErase(cTmpRes)
		
			//Abre arquivo analítico
			If J112AbreArq(cArq, STR0059) //"Analítico"

				//Abre arquivo resumido			
				J112AbreArq(cArqResumo, STR0065)//"Resumido"
			EndIf

		EndIf

	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J112AQuery
Query para criação dos relatórios analítico e resumido 

@author Jorge Luis Branco Martins Junior
@since 20/08/15
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J112AQuery(dData)
Local cQuery     := ''
Local cDataCorte := ''
Local cAssJur    := "('001','003'"

Default dData := Date()

If TCGETDB() == 'ORACLE' .Or. TCGETDB() == 'DB2'
	cConcat := "||"
	else
	cConcat := "+"
EndIf  
cDataCorte := DToS(dData) 

cAssJur += J112AAJurF()

cQuery := " SELECT DISTINCT NSZ.NSZ_COD CAJURI, " + CRLF 
cQuery +=          " ISNULL(NSZ.NSZ_VLPROV,0) VLPROV, " + CRLF
cQuery +=          " ISNULL(NSZ.NSZ_VCPROV,0) VCPROV, " + CRLF
cQuery +=          " ISNULL(NSZ.NSZ_VJPROV,0) VJPROV, " + CRLF
cQuery +=          " ISNULL(NUQ.NUQ_NUMPRO,' ') NUMPRO, " + CRLF
cQuery +=          " ISNULL(NSZ.NSZ_DTPROV,' ') DATAMOVATUAL, " + CRLF
cQuery +=          " ISNULL(NQ7.NQ7_TIPO,' ') PROGNATUAL, " + CRLF
cQuery +=          " ISNULL(NSZ.NSZ_VLCAUS,0) VALORCAUSA, " + CRLF
cQuery +=          " ISNULL(NSZ.NSZ_VACAUS,0) VALORATUCAUSA, " + CRLF
cQuery +=          " ISNULL(NSZ.NSZ_VLENVO,0) VALORENV, " + CRLF
cQuery +=          " NSZ.NSZ_DTINCL DTINCL, " + CRLF
cQuery +=          " NSZ.NSZ_DTENCE DTENCE, " + CRLF
cQuery +=          " NSZ.NSZ_DTREAB DTREAB, " + CRLF
cQuery +=          " NSZ.NSZ_SITUAC SITUAC, " + CRLF
cQuery +=          " ISNULL((SELECT SUM(NT2.NT2_VALOR) VALOR FROM " + RetSqlName("NT2") + " NT2 WHERE NT2.D_E_L_E_T_ = ' ' AND NT2.NT2_CAJURI = NSZ.NSZ_COD AND NT2.NT2_FILIAL = '" + xFilial("NT2") + "' AND NT2.NT2_EMBREC = '1'), 0) EMBARGO, " + CRLF
cQuery +=          " ISNULL((SELECT SUM(NT2.NT2_VALOR) VALOR FROM " + RetSqlName("NT2") + " NT2 WHERE NT2.D_E_L_E_T_ = ' ' AND NT2.NT2_CAJURI = NSZ.NSZ_COD AND NT2.NT2_FILIAL = '" + xFilial("NT2") + "' AND NT2.NT2_EMBREC = '2'), 0) RECURSO, " + CRLF
cQuery +=          " ( (SELECT ISNULL( SUM(NT2.NT2_VALOR), 0) VALOR FROM " + RetSqlName("NT2") + " NT2 WHERE NT2.D_E_L_E_T_ = ' ' AND NT2.NT2_CAJURI = NSZ.NSZ_COD AND NT2.NT2_FILIAL = '" + xFilial("NT2") + "' AND NT2.NT2_MOVFIN = '1')	-	(SELECT ISNULL( SUM(NT2.NT2_VALOR), 0) VALOR FROM " + RetSqlName("NT2") + " NT2 WHERE NT2.D_E_L_E_T_ = ' ' AND NT2.NT2_CAJURI = NSZ.NSZ_COD AND NT2.NT2_FILIAL = '" + xFilial("NT2") + "' AND NT2.NT2_MOVFIN = '2')) SALDO, " + CRLF
cQuery +=          " ISNULL((SELECT SUM(NT3.NT3_VALOR) VALOR FROM " + RetSqlName("NT3") + " NT3 WHERE NT3.D_E_L_E_T_ = ' ' AND NT3.NT3_CAJURI = NSZ.NSZ_COD AND NT3.NT3_FILIAL = '" + xFilial("NT3") + "'),0) DESPESAS, " + CRLF
cQuery +=          " ISNULL(NQI.NQI_DESC,' ') JUSTIF, " + CRLF 
cQuery +=          " ISNULL(NQ6.NQ6_DESC,' ') COMARCA, " + CRLF
cQuery +=          " ISNULL(NQC.NQC_DESC,' ') FORO, " + CRLF
cQuery +=          " ISNULL(NQE.NQE_DESC,' ') VARA, " + CRLF
cQuery +=          " ISNULL( ( SELECT RTRIM(NT9_NOME) NOMEA FROM " + RetSqlName("NT9") + " NT9A WHERE D_E_L_E_T_ = ' ' AND NT9_FILIAL = '" + xFilial("NT9") + "' AND NT9_CAJURI = NSZ.NSZ_COD AND NT9_PRINCI = '1' AND NT9_TIPOEN = '1'),'') " + cConcat + CRLF 
cQuery +=          " ISNULL( ' / '" + cConcat + "( SELECT RTRIM(NT9_NOME) NOMEB FROM " + RetSqlName("NT9") + " NT9B WHERE D_E_L_E_T_ = ' ' AND NT9_FILIAL = '" + xFilial("NT9") + "' AND NT9_CAJURI = NSZ.NSZ_COD AND NT9_PRINCI = '1' AND NT9_TIPOEN = '2'),'')" + cConcat + CRLF 
cQuery +=          " ISNULL( ' / '" + cConcat + "( SELECT RTRIM(NT9_NOME) NOMEC FROM " + RetSqlName("NT9") + " NT9C WHERE D_E_L_E_T_ = ' ' AND NT9_FILIAL = '" + xFilial("NT9") + "' AND NT9_CAJURI = NSZ.NSZ_COD AND NT9_PRINCI = '1' AND NT9_TIPOEN = '3'),'') ENVOLVIDO, " + CRLF
cQuery +=          " ISNULL(VLRDTCORTE.PROVISAO,0) PRODATACORTE, " + CRLF
cQuery +=          " ISNULL(VLRDTCORTE.CORRECAO,0) CORDATACORTE, " + CRLF
cQuery +=          " ISNULL(VLRDTCORTE.JUROS,0)    JURDATACORTE, " + CRLF
cQuery +=          " ISNULL(VLRDTCORTE.DATAMOV,'') DDATACORTE, " + CRLF
cQuery +=          " ISNULL(VLRDTCORTE.PROGNOSTICO,'') PROGNDATACORTE, " + CRLF
cQuery +=          " ISNULL(VLRDTCORTE.SITUAC,'')  SITUACDTCORTE, " + CRLF
cQuery +=          " ISNULL(NSZ.NSZ_VLPROV - VLRDTCORTE.PROVISAO,0) DIFPRODTCORTE, " + CRLF
cQuery +=          " ISNULL(NSZ.NSZ_VCPROV - VLRDTCORTE.CORRECAO,0) DIFCORDTCORTE, " + CRLF
cQuery +=          " ISNULL(NSZ.NSZ_VJPROV - VLRDTCORTE.JUROS,0)    DIFJURDTCORTE, " + CRLF
cQuery +=          " ISNULL(VLRDTINI.DATAMOV,'') DDATAINI, " + CRLF
cQuery +=          " ISNULL(VLRDTINI.PROGNOSTICO ,'') PROGNDATAINI, " + CRLF
cQuery +=          " ISNULL(VLRDTINI.PROVISAO,0)   PRODATAINI, " + CRLF
cQuery +=          " ISNULL(VLRDTINI.CORRECAO,0)   CORDATAINI, " + CRLF
cQuery +=          " ISNULL(VLRDTINI.JUROS,0)      JURDATAINI, " + CRLF
cQuery +=          " ISNULL(VLRDTINI.SITUAC ,'')   SITUACDTINI, " + CRLF
cQuery +=          " ISNULL(NSZ.NSZ_VLPROV - VLRDTINI.PROVISAO,0)   DIFPRODTINI, " + CRLF
cQuery +=          " ISNULL(NSZ.NSZ_VCPROV - VLRDTINI.CORRECAO,0)   DIFCORDTINI, " + CRLF
cQuery +=          " ISNULL(NSZ.NSZ_VJPROV - VLRDTINI.JUROS,0)      DIFJURDTINI " + CRLF

cQuery += " FROM " + RetSqlName("NSZ") + " NSZ " + CRLF

cQuery +=     " LEFT JOIN " + RetSqlName("NQ7") + " NQ7 ON ( " + CRLF
cQuery +=          " NSZ.NSZ_CPROGN = NQ7.NQ7_COD AND " + CRLF
cQuery +=          " NQ7.D_E_L_E_T_ = ' ' AND " + CRLF
cQuery +=          " NQ7.NQ7_FILIAL = '" + xFilial("NQ7") + "' ) " + CRLF

cQuery +=     " LEFT JOIN " + RetSqlName("NQI") + " NQI ON ( " + CRLF
cQuery +=          " NSZ.NSZ_CMOENC = NQI.NQI_COD AND " + CRLF
cQuery +=          " NQI.D_E_L_E_T_ = ' ' AND " + CRLF
cQuery +=          " NQI.NQI_FILIAL = '" + xFilial("NQI") + "' ) " + CRLF

cQuery +=     " LEFT JOIN " + RetSqlName("NUQ") + " NUQ ON ( " + CRLF
cQuery +=          " NSZ.NSZ_COD = NUQ.NUQ_CAJURI AND " + CRLF
cQuery +=          " NUQ.NUQ_INSATU = '1' AND " + CRLF
cQuery +=          " NUQ.D_E_L_E_T_ = ' ' AND " + CRLF
cQuery +=          " NUQ.NUQ_FILIAL = '" + xFilial("NUQ") + "' ) " + CRLF

cQuery +=     " LEFT JOIN " + RetSqlName("NQ6") + " NQ6 ON ( " + CRLF
cQuery +=          " NQ6.NQ6_COD = NUQ.NUQ_CCOMAR AND " + CRLF
cQuery +=          " NQ6.NQ6_FILIAL = '" + xFilial("NQ6") + "' AND " + CRLF
cQuery +=          " NQ6.D_E_L_E_T_ = ' ' ) " + CRLF
	 	
cQuery +=     " LEFT JOIN " + RetSqlName("NQC") + " NQC ON ( " + CRLF
cQuery +=          " NQC.NQC_COD = NUQ.NUQ_CLOC2N AND " + CRLF
cQuery +=          " NQC.NQC_CCOMAR = NUQ.NUQ_CCOMAR AND " + CRLF 
cQuery +=          " NQC.NQC_FILIAL = '" + xFilial("NQC") + "' AND " + CRLF
cQuery +=          " NQC.D_E_L_E_T_ = ' ' ) " + CRLF

cQuery +=     " LEFT JOIN " + RetSqlName("NQE") + " NQE ON ( " + CRLF
cQuery +=          " NQE.NQE_COD = NUQ.NUQ_CLOC3N AND " + CRLF
cQuery +=          " NQE.NQE_CLOC2N = NUQ.NUQ_CLOC2N AND " + CRLF
cQuery +=          " NQE.NQE_FILIAL = '" + xFilial("NQE") + "' AND " + CRLF
cQuery +=          " NQE.D_E_L_E_T_ = ' '  ) " + CRLF

cQuery +=     " LEFT JOIN " + RetSqlName("NV3") + " NV3 ON ( " + CRLF
cQuery +=          " NV3.NV3_CAJURI = NSZ.NSZ_COD AND " + CRLF
cQuery +=          " NV3.NV3_FILIAL = '" + xFilial("NV3") + "' AND " + CRLF
cQuery +=          " ( NV3.NV3_TIPOL = '1' OR NV3.NV3_TIPOL = '4' OR NV3.NV3_TIPOL = '6' ) AND " + CRLF
cQuery +=          " NV3.D_E_L_E_T_ = ' '  ) " + CRLF

cQuery +=     " LEFT JOIN ( " + CRLF
cQuery +=                 " SELECT DISTINCT MAX(NV3.NV3_DATAUL) DATAMOV, NV3.NV3_PROGN PROGNOSTICO, NV3.NV3_CAJURI CAJURI, NV3.NV3_SITPRO SITUAC, " + CRLF
cQuery +=                                 " ISNULL((SELECT SUM(NV3.NV3_VALOR) VALOR FROM " + RetSqlName("NV3") + " NV3 WHERE NV3.D_E_L_E_T_ = '' AND NV3.NV3_DATAUL <= '"+ cDataCorte + "' AND NV3.NV3_CAJURI = NSZ.NSZ_COD AND NV3.NV3_FILIAL = '" + xFilial("NV3") + "' AND NV3.NV3_TIPOM = '1' AND NV3.NV3_TIPOL = '4' AND NV3.NV3_LA = 'S' ),0) - ISNULL((SELECT SUM(NV3.NV3_VALOR) VALOR FROM " + RetSqlName("NV3") + " NV3 WHERE NV3.D_E_L_E_T_ = '' AND NV3.NV3_DATAUL <= '"+ cDataCorte + "' AND NV3.NV3_CAJURI = NSZ.NSZ_COD AND NV3.NV3_FILIAL = '" + xFilial("NV3") + "' AND NV3.NV3_TIPOM = '1' AND NV3.NV3_TIPOL = '6' AND NV3.NV3_LA = 'S' ),0) PROVISAO, " + CRLF 
cQuery +=                                 " ISNULL((SELECT SUM(NV3.NV3_VALOR) VALOR FROM " + RetSqlName("NV3") + " NV3 WHERE NV3.D_E_L_E_T_ = '' AND NV3.NV3_DATAUL <= '"+ cDataCorte + "' AND NV3.NV3_CAJURI = NSZ.NSZ_COD AND NV3.NV3_FILIAL = '" + xFilial("NV3") + "' AND NV3.NV3_TIPOM = '2' AND NV3.NV3_TIPOL = '4' AND NV3.NV3_LA = 'S' ),0) - ISNULL((SELECT SUM(NV3.NV3_VALOR) VALOR FROM " + RetSqlName("NV3") + " NV3 WHERE NV3.D_E_L_E_T_ = '' AND NV3.NV3_DATAUL <= '"+ cDataCorte + "' AND NV3.NV3_CAJURI = NSZ.NSZ_COD AND NV3.NV3_FILIAL = '" + xFilial("NV3") + "' AND NV3.NV3_TIPOM = '2' AND NV3.NV3_TIPOL = '6' AND NV3.NV3_LA = 'S' ),0) CORRECAO, " + CRLF
cQuery +=                                 " ISNULL((SELECT SUM(NV3.NV3_VALOR) VALOR FROM " + RetSqlName("NV3") + " NV3 WHERE NV3.D_E_L_E_T_ = '' AND NV3.NV3_DATAUL <= '"+ cDataCorte + "' AND NV3.NV3_CAJURI = NSZ.NSZ_COD AND NV3.NV3_FILIAL = '" + xFilial("NV3") + "' AND NV3.NV3_TIPOM = '3' AND NV3.NV3_TIPOL = '4' AND NV3.NV3_LA = 'S' ),0) - ISNULL((SELECT SUM(NV3.NV3_VALOR) VALOR FROM " + RetSqlName("NV3") + " NV3 WHERE NV3.D_E_L_E_T_ = '' AND NV3.NV3_DATAUL <= '"+ cDataCorte + "' AND NV3.NV3_CAJURI = NSZ.NSZ_COD AND NV3.NV3_FILIAL = '" + xFilial("NV3") + "' AND NV3.NV3_TIPOM = '3' AND NV3.NV3_TIPOL = '6' AND NV3.NV3_LA = 'S' ),0) JUROS " + CRLF

cQuery +=                    " FROM " + RetSqlName("NV3") + " NV3 " + CRLF
cQuery +=                        " INNER JOIN " + RetSqlName("NSZ") + " NSZ ON ( " + CRLF
cQuery +=                              " NV3.NV3_CAJURI = NSZ.NSZ_COD AND " + CRLF
cQuery +=                              " NSZ.NSZ_FILIAL = '" + xFilial("NSZ") + "' AND " + CRLF
cQuery +=                              " NSZ.D_E_L_E_T_ = ' '  ) " + CRLF
cQuery +=                    " WHERE NV3.D_E_L_E_T_ = ' ' AND " + CRLF
cQuery +=                          " NV3.NV3_FILIAL = '" + xFilial("NV3") + "' AND " + CRLF
cQuery +=                          " NV3.NV3_LA = 'S' AND " + CRLF
cQuery +=                          " NV3.NV3_DATAUL <= '"+ cDataCorte + "' AND " + CRLF 
cQuery +=                          " (NV3.NV3_TIPOL = '4' OR NV3.NV3_TIPOL = '6' ) " + CRLF 
cQuery +=                          " GROUP BY NSZ_COD,NV3_PROGN,NV3_CAJURI,NV3_SITPRO ) VLRDTCORTE " + CRLF 
cQuery +=                          " ON ( " + CRLF
cQuery +=          " NSZ.NSZ_COD = VLRDTCORTE.CAJURI ) " + CRLF

cQuery +=     " LEFT JOIN ( " + CRLF
cQuery +=                 " SELECT DISTINCT NV3.NV3_DATAUL DATAMOV, NV3.NV3_PROGN PROGNOSTICO, NV3.NV3_DATAUL DATANV3, NV3.NV3_CAJURI CAJURI, NV3.NV3_SITPRO SITUAC, " + CRLF
cQuery +=                                 " ISNULL(SUM(NV3A.NV3_VALOR),0) PROVISAO, " + CRLF
cQuery +=                                 " ISNULL(SUM(NV3B.NV3_VALOR),0) JUROS, " + CRLF
cQuery +=                                 " ISNULL(SUM(NV3C.NV3_VALOR),0) CORRECAO " + CRLF
cQuery +=                    " FROM " + RetSqlName("NV3") + " NV3 " + CRLF
cQuery +=                        " INNER JOIN " + RetSqlName("NSZ") + " NSZ ON ( " + CRLF
cQuery +=                              " NV3.NV3_CAJURI = NSZ.NSZ_COD AND " + CRLF
cQuery +=                              " NSZ.NSZ_FILIAL = '" + xFilial("NSZ") + "' AND " + CRLF
cQuery +=                              " NSZ.D_E_L_E_T_ = ' ' ) " + CRLF
cQuery +=                        " LEFT JOIN " + RetSqlName("NV3") + " NV3A ON ( " + CRLF
cQuery +=                              " NV3A.D_E_L_E_T_ = '' AND " + CRLF
cQuery +=                              " NV3A.NV3_CAJURI = NSZ.NSZ_COD AND " + CRLF
cQuery +=                              " NV3A.NV3_FILIAL = '" + xFilial("NV3") + "' AND " + CRLF
cQuery +=                              " NV3A.NV3_CODLAN = '' AND " + CRLF
cQuery +=                              " NV3A.NV3_TIPOM = '1' AND " + CRLF	//Valor de provisão
cQuery +=                              " NV3A.NV3_TIPOL = '4' AND " + CRLF	//Provisão positiva
cQuery +=                              " NV3A.NV3_LA = 'S' AND " + CRLF
cQuery +=                              " NV3A.NV3_DATAUL = NV3.NV3_DATAUL) " + CRLF
cQuery +=                        " LEFT JOIN " + RetSqlName("NV3") + " NV3B ON ( " + CRLF
cQuery +=                              " NV3B.D_E_L_E_T_ = '' AND " + CRLF
cQuery +=                              " NV3B.NV3_CAJURI = NSZ.NSZ_COD AND " + CRLF
cQuery +=                              " NV3B.NV3_FILIAL = '" + xFilial("NV3") + "' AND " + CRLF
cQuery +=                              " NV3B.NV3_CODLAN = '' AND " + CRLF
cQuery +=                              " NV3B.NV3_TIPOM = '2' AND " + CRLF	//Correção da provisão
cQuery +=                              " NV3B.NV3_TIPOL = '4' AND " + CRLF	//Provisão positiva
cQuery +=                              " NV3B.NV3_LA = 'S' AND " + CRLF
cQuery +=                              " NV3B.NV3_DATAUL = NV3.NV3_DATAUL) " + CRLF
cQuery +=                        " LEFT JOIN " + RetSqlName("NV3") + " NV3C ON ( " + CRLF
cQuery +=                              " NV3C.D_E_L_E_T_ = '' AND " + CRLF
cQuery +=                              " NV3C.NV3_CAJURI = NSZ.NSZ_COD AND " + CRLF
cQuery +=                              " NV3C.NV3_FILIAL = '" + xFilial("NV3") + "' AND " + CRLF
cQuery +=                              " NV3C.NV3_CODLAN = '' AND " + CRLF
cQuery +=                              " NV3C.NV3_TIPOM = '3' AND " + CRLF	//Juros da provisão
cQuery +=                              " NV3C.NV3_TIPOL = '4' AND " + CRLF	//Provisão positiva
cQuery +=                              " NV3C.NV3_LA = 'S' AND " + CRLF
cQuery +=                              " NV3C.NV3_DATAUL = NV3.NV3_DATAUL) " + CRLF
cQuery +=                    " WHERE NV3.D_E_L_E_T_ = ' ' AND " + CRLF
cQuery +=                          " NV3.NV3_FILIAL = '" + xFilial("NV3") + "' AND " + CRLF 
cQuery +=                          " NV3.NV3_LA = 'S' AND " + CRLF
cQuery +=                          " NV3.NV3_TIPOL = '4'AND " + CRLF	//Provisão positiva
cQuery +=                          " NV3.NV3_DATAUL = ( " + CRLF
cQuery +=                                               " SELECT MIN(NV3.NV3_DATAUL) FROM " + RetSqlName("NV3") + " NV3 " + CRLF
cQuery +=                                                     " WHERE NV3.D_E_L_E_T_ = '' AND " + CRLF
cQuery +=                                                           " NV3.NV3_CAJURI = NSZ.NSZ_COD AND " + CRLF
cQuery +=                                                           " NV3.NV3_FILIAL = '" + xFilial("NV3") + "' AND " + CRLF
cQuery +=                                                           " NV3.NV3_TIPOM = '1' AND " + CRLF	//Valor de provisão
cQuery +=                                                           " NV3.NV3_TIPOL = '4' AND " + CRLF	//Provisão positiva
cQuery +=                                                           " NV3.NV3_LA = 'S' ) " + CRLF
cQuery +=                    " GROUP BY NSZ.NSZ_COD, NV3.NV3_CAJURI, NV3.NV3_DATA, NV3.NV3_PROGN, NV3.NV3_DATAUL, NV3.NV3_SITPRO ) VLRDTINI " + CRLF
cQuery +=                " ON (  " + CRLF
cQuery +=          " NSZ.NSZ_COD = VLRDTINI.CAJURI ) " + CRLF

cQuery += " WHERE NSZ.D_E_L_E_T_ = ' ' AND NSZ.NSZ_FILIAL = '" + xFilial("NSZ") + "' AND NSZ.NSZ_TIPOAS IN " + cAssJur

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} J112AStatus
Indica os Status e tipos de movimentações para campos que não são
preenchidos pela query principal 

@author Jorge Luis Branco Martins Junior
@since 20/08/15
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J112AStatus(cTitCampo, cAliasA, dDataCorte)
Local cVlrCampo := ''

If cTitCampo == '0' // Status do Processo
	If Empty((cAliasA)->(&('DTENCE') ) ) .And. Empty((cAliasA)->(&('DTREAB') ) ) .And. (cAliasA)->(&('DIFPRODTINI') ) == 0 .And. ;
	   (cAliasA)->(&('VLPROV') ) == 0
		cVlrCampo := STR0054 //'Sem provisão'
	ElseIf Empty((cAliasA)->(&('DTENCE') ) ) .And. Empty((cAliasA)->(&('DTREAB') ) ) .And. ( Month((cAliasA)->(&('DTINCL') )) == Month(Date()) .And. ;
	   Year((cAliasA)->(&('DTINCL') )) == Year(Date()) )
		cVlrCampo := STR0053 //'Casos Novos'
	ElseIf (cAliasA)->(&('DTINCL') ) < Date() .And. Empty((cAliasA)->(&('DTENCE') ) ) .And. ;
	   ( (cAliasA)->(&('VLPROV') ) <> 0 .Or. (cAliasA)->(&('PRODATAINI') ) <> 0 )
		cVlrCampo := STR0066 //'Andamento Estoque'
	ElseIf !Empty((cAliasA)->(&('DTENCE') ) ) .And. !(Month((cAliasA)->(&('DTINCL') )) == Month((cAliasA)->(&('DTENCE') )) .And. Year((cAliasA)->(&('DTINCL') )) == Year((cAliasA)->(&('DTENCE') )))
		If !Empty(dDataCorte) .And. Month((cAliasA)->(&('DTENCE') )) == Month(dDataCorte) .And. Year((cAliasA)->(&('DTENCE') )) == Year(dDataCorte) 
			cVlrCampo := STR0067 //'Encerrados no mês'
		ElseIf Month((cAliasA)->(&('DTENCE') )) == Month(Date()) .And. Year((cAliasA)->(&('DTENCE') )) == Year(Date()) 
			cVlrCampo := STR0067 //'Encerrados no mês'
		ElseIf !Empty((cAliasA)->(&('DTENCE') ) )
			cVlrCampo := STR0068 //'Encerrados'
		EndIf
	ElseIf !Empty((cAliasA)->(&('DTREAB') ) ) 
		If !Empty(dDataCorte) .And. Month((cAliasA)->(&('DTREAB') )) == Month(dDataCorte) .And. Year((cAliasA)->(&('DTREAB') )) == Year(dDataCorte)
			cVlrCampo := STR0091	//'Reabertos no Mês de Corte'
		ElseIf Month((cAliasA)->(&('DTREAB') )) == Month(Date()) .And. Year((cAliasA)->(&('DTREAB') )) == Year(Date())
			cVlrCampo := STR0092	//'Reabertos no Mês Atual'
		Else
			cVlrCampo := STR0069 //'Reabertos'
		EndIf
	ElseIf !Empty((cAliasA)->(&('DTENCE') ) ) .And. Month((cAliasA)->(&('DTINCL') )) == Month((cAliasA)->(&('DTENCE') )) .And. Year((cAliasA)->(&('DTINCL') )) == Year((cAliasA)->(&('DTENCE') ))
		cVlrCampo := STR0070 //'Novo encerrado'
	EndIf
				
ElseIf cTitCampo == '1' // Tipo de Movimentação ocorrida no processo entre a data de corte e data atual
	If AllTrim((cAliasA)->(&('PROGNDATACORTE') )) == AllTrim((cAliasA)->(&('PROGNATUAL') )) .And. (cAliasA)->(&('DIFPRODTCORTE') ) > 0
		cVlrCampo := STR0048 //'Aumento de Provisão'
	ElseIf AllTrim((cAliasA)->(&('PROGNDATACORTE') )) == AllTrim((cAliasA)->(&('PROGNATUAL') )) .And. (cAliasA)->(&('DIFPRODTCORTE') ) < 0
		cVlrCampo := STR0050 //'Redução de Provisão'
	ElseIf AllTrim((cAliasA)->(&('PROGNDATACORTE') )) == AllTrim((cAliasA)->(&('PROGNATUAL') )) .And. (cAliasA)->(&('DIFPRODTCORTE') ) == 0 .And. ((cAliasA)->(&('DIFCORDTCORTE') ) > 0 .Or. (cAliasA)->(&('DIFJURDTCORTE') ) > 0)
		cVlrCampo := STR0049 //'Apenas atualização de valor'
	ElseIf !Empty((cAliasA)->(&('DTENCE') )) .And. AllTrim((cAliasA)->(&('SITUACDTCORTE') )) == '1' 
		cVlrCampo := STR0068 //'Encerrados'
	ElseIf !Empty((cAliasA)->(&('DTREAB') )) .And. AllTrim((cAliasA)->(&('SITUACDTCORTE') )) == '2' 
		cVlrCampo := STR0069 //'Reabertos'
	ElseIf Month((cAliasA)->(&('DTINCL') )) == Month(dDataCorte) .And. Empty((cAliasA)->(&('DTENCE') )) .And. Year((cAliasA)->(&('DTINCL') )) == Year(dDataCorte)
		cVlrCampo := STR0053 //'Casos Novos'
	ElseIf AllTrim((cAliasA)->(&('PROGNDATACORTE') )) <> '1' .And. AllTrim((cAliasA)->(&('PROGNATUAL') )) == '1'
		cVlrCampo := STR0046 //'Remoto/Possível para Provável'
	ElseIf AllTrim((cAliasA)->(&('PROGNDATACORTE') )) == '1' .And. AllTrim((cAliasA)->(&('PROGNATUAL') )) <> '1'
		cVlrCampo := STR0047 //'Provável para Remoto/Possível'
	ElseIf (cAliasA)->(&('DIFPRODTCORTE') ) == 0 .And. Empty((cAliasA)->(&('DTENCE') )) .And. AllTrim((cAliasA)->(&('PROGNDATACORTE') )) == AllTrim((cAliasA)->(&('PROGNATUAL') )) 
		cVlrCampo := STR0055 //'Sem alteração/atualização'
	Else
		cVlrCampo := STR0054 //'Sem provisão'
	EndIf
ElseIf cTitCampo == '2' // Tipo de Movimentação ocorrida no processo entre a data inicial do processo e data atual
	If AllTrim((cAliasA)->(&('PROGNDATAINI') )) == AllTrim((cAliasA)->(&('PROGNATUAL') )) .And. (cAliasA)->(&('DIFPRODTINI') ) > 0
		cVlrCampo := STR0048 //'Aumento de Provisão'
	ElseIf AllTrim((cAliasA)->(&('PROGNDATAINI') )) == AllTrim((cAliasA)->(&('PROGNATUAL') )) .And. (cAliasA)->(&('DIFPRODTINI') ) < 0
		cVlrCampo := STR0050 //'Redução de Provisão'
	ElseIf AllTrim((cAliasA)->(&('PROGNDATAINI') )) == AllTrim((cAliasA)->(&('PROGNATUAL') )) .And. (cAliasA)->(&('DIFPRODTINI') ) == 0 .And. ((cAliasA)->(&('DIFCORDTINI') ) > 0 .Or. (cAliasA)->(&('DIFJURDTINI') ) > 0)
		cVlrCampo := STR0049 //'Apenas atualização de valor'
	ElseIf !Empty((cAliasA)->(&('DTENCE') )) .And. AllTrim((cAliasA)->(&('SITUACDTINI') )) == '1'
		cVlrCampo := STR0068 //'Encerrados'
	ElseIf !Empty((cAliasA)->(&('DTREAB') )) .And. AllTrim((cAliasA)->(&('SITUACDTINI') )) == '2'
		cVlrCampo := STR0069 //'Reabertos'
	ElseIf Month((cAliasA)->(&('DTINCL') )) == Month(Date()) .And. Empty((cAliasA)->(&('DTENCE') )) .And. Year((cAliasA)->(&('DTINCL') )) == Year(Date())
		cVlrCampo := STR0053 //'Casos Novos'
	ElseIf AllTrim((cAliasA)->(&('PROGNDATAINI') )) <> '1' .And. AllTrim((cAliasA)->(&('PROGNATUAL') )) == '1'
		cVlrCampo := STR0046 //'Remoto/Possível para Provável'
	ElseIf AllTrim((cAliasA)->(&('PROGNDATAINI') )) == '1' .And. AllTrim((cAliasA)->(&('PROGNATUAL') )) <> '1'
		cVlrCampo := STR0047 //'Provável para Remoto/Possível'
	ElseIf (cAliasA)->(&('DIFPRODTINI') ) == 0 .And. Empty((cAliasA)->(&('DTENCE') )) .And. AllTrim((cAliasA)->(&('PROGNDATAINI') )) == AllTrim((cAliasA)->(&('PROGNATUAL') )) 
		cVlrCampo := STR0055 //'Sem alteração/atualização'
	Else
		cVlrCampo := STR0054 //'Sem provisão'
	EndIf
EndIf

Return cVlrCampo

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuResumo
Atualiza os valores dos arrays de resumo.

@param	aProvavel	- Array que sera atualizado com a soma dos processo que estao com sua provisao como provavel
@param	aPossivel	- Array que sera atualizado com a soma dos processo que estao com sua provisao como possivel
@param	cDtReabert	- Data da reabertura do processo
@param	cDtEncerra	- Data do encerramento do processo
@param	cProgAtual	- 1=Provavel\2=Possivel\3=Remoto
@param	nVlProAtu	- Valor de provisao atual
@param	nVlCorrAtu	- Valor de correcao atual
@param	nVlJurAtu	- Valor de juros atual
@param	cProgDtCor	- 1=Provavel\2=Possivel\3=Remoto 
@param	nVlProDtCor	- Valor de proviscao da data de corte
@param	nVlCorDtCor	- Valor de correcao da data de corte
@param	nVlJurDtCor	- Valor de juros da data de corte
@param  cSituaAtua	- Situacao atual do processo
@param  cSituaDtCor	- Situacao da data de corte
@param  aSemProvi	- Array que sera atualizado com a soma dos processo que estao sem provisão

@author Rafael Tenorio da Costa
@since 07/08/15
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuResumo( 	aProvavel	, aPossivel	 , cDtReabert , cDtEncerra	,;
							cProgAtual	, nVlProAtu	 , nVlCorrAtu , nVlJurAtu	,;
							cProgDtCor	, nVlProDtCor, nVlCorDtCor, nVlJurDtCor	,;
							cSituaAtua	, cSituaDtCor, aSemProvi)

	Local aArea		:= GetArea()
	Local nStatus	:= 0
	Local nPosTotal	:= 0
	
	cProgAtual := AllTrim( cProgAtual ) 
	cProgDtCor := AllTrim( cProgDtCor )
	
	//Prognostico Provavel		
	If cProgAtual == "1" .Or. cProgDtCor == "1"
						   
		Do Case
			
			//Remoto\Possivel para Provavel
			//Case cProgDtCor <> "1" .And. cProgAtual == "1" .And. nVlProAtu > 0 .And. nVlProDtCor > 0
			Case cProgDtCor <> "1" .And. cProgAtual == "1" .And. nVlProAtu > 0 .And. nVlProDtCor == nVlProAtu 
				nStatus := 1
				
			//Provavel para Remoto\Possivel
			//Case cProgDtCor == "1" .And. cProgAtual <> "1" .And. nVlProAtu > 0 .And. nVlProDtCor > 0
			Case cProgDtCor == "1" .And. cProgAtual <> "1" .And. nVlProAtu > 0 .And. nVlProDtCor == nVlProAtu 
				nStatus := 2
			
			//Aumento de Provisao
			Case nVlProAtu > nVlProDtCor .And. nVlProDtCor > 0
				nStatus := 3
				
			//Apenas Atualizacao do Valor
			//Case nVlCorrAtu <> nVlCorDtCor .Or. nVlJurAtu <> nVlJurDtCor
			Case (nVlCorrAtu <> nVlCorDtCor .Or. nVlJurAtu <> nVlJurDtCor) .And. nVlProAtu == nVlProDtCor
				nStatus := 4
				
			//Reduçao de Provisao
			Case nVlProAtu < nVlProDtCor .And. nVlProDtCor > 0
				nStatus := 5
				
			//Encerramento do Processo
			//Case !Empty( cDtEncerra ) .And. cSituaAtua == "2"
			Case (!Empty( cDtEncerra ) .And. cSituaAtua == "2") .Or. (cSituaDtCor == "1" .And. cSituaAtua == "2")
				nStatus := 6

			//Reabertura do Processo
			//Case !Empty( cDtReabert ) .And. cSituaAtua == "1"
			Case (!Empty( cDtReabert ) .And. cSituaAtua == "1") .Or. (cSituaDtCor == "2" .And. cSituaAtua == "1")
				nStatus := 7 

			//Casos Novo
			//Case nVlProDtCor == 0
			Case nVlProAtu > 0 .And. nVlProDtCor == 0
				nStatus := 8
				
			//Sem Provisao
			//Case nVlProAtu == 0
			Case nVlProAtu == 0 .And. nVlProDtCor == 0
				nStatus := 9	
			
			//Sem Alterações/Atualização
			OtherWise
				nStatus := 10	

		End Case
	
		//Atualiza valores do prognostico provavel		
		aProvavel[nStatus][2] += 1							//Quantidade
		aProvavel[nStatus][3] += nVlProDtCor				//Provisao anterior
		aProvavel[nStatus][4] += nVlProAtu 					//Provisao atual
		aProvavel[nStatus][5] += (nVlProAtu - nVlProDtCor)	//Alteracao contabilidade
		
		//Atualiza total de valores do prognostico provavel
		nPosTotal := Len(aProvavel)		
		aProvavel[nPosTotal][2] += 1							//Quantidade
		aProvavel[nPosTotal][3] += nVlProDtCor					//Provisao anterior
		aProvavel[nPosTotal][4] += nVlProAtu 					//Provisao atual
		aProvavel[nPosTotal][5] += (nVlProAtu - nVlProDtCor)	//Alteracao contabilidade	
			
	//Prognostico Possivel		
	ElseIf cProgAtual == "2" .Or. cProgDtCor == "2"

		Do Case
			
			//Remoto\Provavel para Possivel
			Case cProgDtCor <> "2" .And. cProgAtual == "2" .And. nVlProAtu > 0 .And. nVlProDtCor == nVlProAtu 
				nStatus := 1
				
			//Possivel para Remoto\Provavel
			Case cProgDtCor == "2" .And. cProgAtual <> "2" .And. nVlProAtu > 0 .And. nVlProDtCor == nVlProAtu 
				nStatus := 2
			
			//Aumento de Provisao
			Case nVlProAtu > nVlProDtCor .And. nVlProDtCor > 0
				nStatus := 3
				
			//Apenas Atualizacao do Valor
			Case (nVlCorrAtu <> nVlCorDtCor .Or. nVlJurAtu <> nVlJurDtCor) .And. nVlProAtu == nVlProDtCor
				nStatus := 4
				
			//Reduçao de Provisao
			Case nVlProAtu < nVlProDtCor .And. nVlProDtCor > 0
				nStatus := 5
				
			//Encerramento do Processo
			//Case !Empty( cDtEncerra ) .And. cSituaAtua == "2"
			Case (!Empty( cDtEncerra ) .And. cSituaAtua == "2") .Or. (cSituaDtCor == "1" .And. cSituaAtua == "2")
				nStatus := 6

			//Reabertura do Processo
			Case (!Empty( cDtReabert ) .And. cSituaAtua == "1") .Or. (cSituaDtCor == "2" .And. cSituaAtua == "1")
				nStatus := 7 

			//Casos Novo
			Case nVlProAtu > 0 .And. nVlProDtCor == 0
				nStatus := 8
				
			//Sem Provisao
			Case nVlProAtu == 0 .And. nVlProDtCor == 0
				nStatus := 9	
			
			//Sem Alterações/Atualização
			OtherWise
				nStatus := 10
			
		End Case
	
		//Atualiza valores do prognostico possivel		
		aPossivel[nStatus][2] += 1							//Quantidade
		aPossivel[nStatus][3] += nVlProDtCor				//Provisao anterior
		aPossivel[nStatus][4] += nVlProAtu 					//Provisao atual
		aPossivel[nStatus][5] += (nVlProAtu - nVlProDtCor)	//Alteracao contabilidade
		
		//Atualiza total de valores do prognostico possivel
		nPosTotal := Len(aPossivel)		
		aPossivel[nPosTotal][2] += 1							//Quantidade
		aPossivel[nPosTotal][3] += nVlProDtCor					//Provisao anterior
		aPossivel[nPosTotal][4] += nVlProAtu 					//Provisao atual
		aPossivel[nPosTotal][5] += (nVlProAtu - nVlProDtCor)	//Alteracao contabilidade

	Else
	
		Do Case
			
			//Apenas Atualizacao do Valor
			Case (nVlCorrAtu <> nVlCorDtCor .Or. nVlJurAtu <> nVlJurDtCor) .And. nVlProAtu == nVlProDtCor
				nStatus := 1
				
			//Encerramento do Processo
			Case (!Empty( cDtEncerra ) .And. cSituaAtua == "2") .Or. (cSituaDtCor == "1" .And. cSituaAtua == "2")
				nStatus := 2

			//Reabertura do Processo
			Case (!Empty( cDtReabert ) .And. cSituaAtua == "1") .Or. (cSituaDtCor == "2" .And. cSituaAtua == "1")
				nStatus := 3 

			//Casos Novo
			Case nVlProAtu > 0 .And. nVlProDtCor == 0
				nStatus := 4
				
			//Sem Provisao
			Case nVlProAtu == 0 .And. nVlProDtCor == 0
				nStatus := 5	
			
			//Sem Alterações/Atualização
			OtherWise
				nStatus := 6
			
		End Case
	
		//Atualiza valores do prognostico possivel		
		aSemProvi[nStatus][2] += 1							//Quantidade
		aSemProvi[nStatus][3] += nVlProDtCor				//Provisao anterior
		aSemProvi[nStatus][4] += nVlProAtu 					//Provisao atual
		aSemProvi[nStatus][5] += (nVlProAtu - nVlProDtCor)	//Alteracao contabilidade
		
		//Atualiza total de valores do prognostico possivel
		nPosTotal := Len(aSemProvi)		
		aSemProvi[nPosTotal][2] += 1							//Quantidade
		aSemProvi[nPosTotal][3] += nVlProDtCor					//Provisao anterior
		aSemProvi[nPosTotal][4] += nVlProAtu 					//Provisao atual
		aSemProvi[nPosTotal][5] += (nVlProAtu - nVlProDtCor)	//Alteracao contabilidade
	
	EndIf		

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} GerArqRes
Gera o arquivo com o resumo do relatorio.

@param  cArq		- Nome e caminho do arquivo que sera gerado
@param	aCabResumo	- Array com as colunas de cabeçalho do relatorio
@param	aProvavel	- Array que sera atualizado com a soma dos processo que estao com sua provisao como provavel
@param	aPossivel	- Array que sera atualizado com a soma dos processo que estao com sua provisao como possivel
@param	aSemProvi	- Array que sera atualizado com a soma dos processo que estao sem provisão

@return cArqResumo	- Nome do arquivo de resumo que gerado

@author Rafael Tenorio da Costa
@since 14/08/15
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerArqRes(cTmpRes, aCabResumo, aProvavel, aPossivel, aSemProvi)

	Local lRetorno	:= .T.
	Local aArea		:= GetArea()
	Local nHdl		:= 0
	Local cCabec	:= ""
	Local cPulaLinha:= ""
	Local nLinhas	:= Len(aProvavel) + Len(aPossivel) + Len(aSemProvi) + 3
	Local nColunas	:= Len(aCabResumo)
	
	//Cria arquivo
	FErase(cTmpRes)
	nHdl := FCreate(cTmpRes)
	If nHdl < 0
	
		JurMsgErro(STR0014 + cTmpRes + STR0015)	//"O arquivo " # " não pode ser criado"
		lRetorno := .F.			
	Else
	
		//Cria informacoes necessarias no cabecalho do xml				
		cCabec := JA112Formt(nLinhas, nColunas, STR0065, .T.) //"Resumido"
		If FWrite(nHdl, cCabec, Len(cCabec)) <> Len(cCabec)
		
			JurMsgErro(STR0023)		//"Erro ao gerar cabeçalho do arquivo"
			lRetorno := .F.				
		Else
	
			//Escreve dados provaveis do resumo		
			If ( lRetorno := EscArqRes(nHdl, aCabResumo, aProvavel, STR0093) )	//"Prognóstico Provável"
			
				//Pula linha antes de escrever proximo bloco
				cPulaLinha 	:= "<tr height=34 style='mso-height-source:userset;height:25.5pt'>"
				cPulaLinha 	+= "</tr>"
				
				If FWrite(nHdl, cPulaLinha, Len(cPulaLinha)) <> Len(cPulaLinha)
		
					JurMsgErro(STR0024)		//"Erro ao gerar linha do arquivo"
					lRetorno := .F.				
				Else
				
					//Escreve dados possiveis do resumo		
					If ( lRetorno := EscArqRes(nHdl, aCabResumo, aPossivel, STR0094) )	//"Prognóstico Possível"
					
						//Pula linha antes de escrever proximo bloco
						cPulaLinha 	:= "<tr height=34 style='mso-height-source:userset;height:25.5pt'>"
						cPulaLinha 	+= "</tr>"
						
						If FWrite(nHdl, cPulaLinha, Len(cPulaLinha)) <> Len(cPulaLinha)
				
							JurMsgErro(STR0024)		//"Erro ao gerar linha do arquivo"
							lRetorno := .F.				
						Else
						
							//Escreve dados sem provisao do resumo		
							lRetorno := EscArqRes(nHdl, aCabResumo, aSemProvi, STR0095)		//"Sem Prognóstico"
						EndIf
					EndIf
					
				EndIf	
			EndIf
		EndIf
	
		//Fecha Arquivo
		If lRetorno		
			lRetorno := FClose(nHdl)
		EndIf	
	EndIf
	
	//Apresenta mensagem de erro do arquivo
	If !lRetorno
		JurMsgErro(STR0071 +  J112ErrArq( fError() ) ) //"Erro: "
	EndIf
		
	RestArea(aArea)
	
Return lRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} EscArqRes
Escreve os blocos de provisao Provavel e Possivel.

@param	nHdl		- Codigo do arquivo que foi criado para gravar o relatorio
@param	aCabResumo	- Array com as colunas de cabeçalho do relatorio
@param	aProvisao	- Array que contera os registros que serao gravados da provisao Provavel ou Possivel

@return lRetorno	- Define se foi gerado corretamente o bloco

@author Rafael Tenorio da Costa
@since 17/08/15
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function EscArqRes( nHdl, aCabResumo, aProvisao, cTitulo )

	Local lRetorno	:= .T.
	Local cCabec 	:= ""
	Local nCont		:= 0
	Local cLinha	:= ""
	Local nCab		:= 0
	Local cVlrCampo	:= ""
	Local cTipo		:= ""
	Local cClasse	:= ""
	
	//Inicializa titulo do bloco
	cCabec:= "<tr height=34 style='mso-height-source:userset;height:25.5pt'>"
	If FWrite(nHdl, cCabec, Len(cCabec)) <> Len(cCabec)
		JurMsgErro(STR0023)		//"Erro ao gerar cabeçalho do arquivo"
		lRetorno := .F.
	EndIf
	
	//Carrega titulo
	cCabec:= " <td colspan='5' class=xl38 x:str='" + cTitulo + "'><span style='mso-spacerun: yes'> </span>" + cTitulo + " </td>"
	If lRetorno .And. FWrite(nHdl, cCabec, Len(cCabec)) <> Len(cCabec)
		JurMsgErro(STR0023)		//"Erro ao gerar cabeçalho do arquivo"
		lRetorno := .F.
	EndIf
 	
	//Finaliza linha de titulo
	cCabec := "</tr>"
	If lRetorno .And. FWrite(nHdl, cCabec, Len(cCabec)) <> Len(cCabec)
		JurMsgErro(STR0023)		//"Erro ao gerar cabeçalho do arquivo"
		lRetorno := .F.
	EndIf
	
	//Inicializa linha de titulos das colunas
	cCabec:= "<tr height=34 style='mso-height-source:userset;height:25.5pt'>"
	If lRetorno .And. FWrite(nHdl, cCabec, Len(cCabec)) <> Len(cCabec)
		JurMsgErro(STR0023)		//"Erro ao gerar cabeçalho do arquivo"
		lRetorno := .F.
	EndIf
	
	If lRetorno
	
		//Carrega linha de títulos das colunas
		For nCont:=1 to Len(aCabResumo)
			cCabec:= " <td class=xl28 x:str='" + AllTrim(aCabResumo[nCont][1]) +;
					 "'><span style='mso-spacerun: yes'> </span>" + AllTrim(aCabResumo[nCont][1]) + " </td>"
			
			If FWrite(nHdl, cCabec, Len(cCabec)) <> Len(cCabec)
				If !JurMsgErro(STR0023)		//"Erro ao gerar cabeçalho do arquivo"
					lRetorno := .F.
					Exit
				EndIf
			EndIf
		Next nCont	 
		
		//Finaliza linha de titulos
		If lRetorno
			cCabec := "</tr>"
			If FWrite(nHdl, cCabec, Len(cCabec)) <> Len(cCabec)
				If !JurMsgErro(STR0023)		//"Erro ao gerar cabeçalho do arquivo"
					lRetorno := .F.
				EndIf
			EndIf
		EndIf
		
		If lRetorno
		
			//Carrega valores provaveis
			For nCont:=1 To Len(aProvisao)
			
				//Inicializa linha de registros
				cLinha := "<tr height=34 style='mso-height-source:userset;height:25.5pt'>"
				If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
					If !JurMsgErro(STR0024)		//"Erro ao gerar linha do arquivo"
						lRetorno := .F.
						Exit
					EndIf
				EndIf
		
				If lRetorno
				
					//Carrega campos da linha
					For nCab := 1 to Len(aCabResumo)
					
						cVlrCampo	:= aProvisao[nCont][nCab]
						cTipo 		:= AllTrim( aCabResumo[nCab][2] )
			
						//Carrega o conteudo do campo
						If cTipo == "D"
							cClasse		:= " <td class=x144>"
							cVlrCampo	:= DtoS( cVlrCampo ) 
						ElseIf cTipo == "N"
							cClasse 	:= " <td class=xl41 x:num="
							cVlrCampo	:= cValToChar( cVlrCampo )
						Else
							cClasse		:= " <td class=xl46>"
							cVlrCampo	:= AllTrim( cVlrCampo )
						EndIf
						
						//Grava ultima linha do registro
						If nCont == Len(aProvisao)
						
							If cTipo == "N"
								cLinha := " <td class=xl28 x:num='" + cVlrCampo + "'>"
							Else
								cLinha := " <td class=xl28 x:str='" + cVlrCampo + "'>"
							EndIf	
							cLinha += "<span style='mso-spacerun: yes'> </span>" + cVlrCampo + " </td>"
							
						//Grava linha do registro
						Else
							cLinha := cClasse + cVlrCampo + "</td>"
						EndIf
						
						If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
							If !JurMsgErro(STR0024)		//"Erro ao gerar linha do arquivo"
								Exit
							EndIf
						EndIf
					Next nCab
				
					//Finaliza linha do registro
					If lRetorno
						cLinha := "</tr>"
						If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
							If !JurMsgErro(STR0024)		//"Erro ao gerar linha do arquivo"
								lRetorno := .F.
								Exit
							EndIf
						EndIf
					EndIf
					
				EndIf
			Next nCont
		EndIf
	EndIf
	
Return lRetorno		

//-------------------------------------------------------------------
/*/{Protheus.doc} J112ErrArq
Retorna a descricao do erro que ocorreu na geracao do arquivo.

@param	nErro		- Codigo do erro retornado pela funcao FError()
@return cMsgErro	- Descricao do erro

@author Rafael Tenorio da Costa
@since 17/08/15
@version 1.0
/*/
//-------------------------------------------------------------------
Function J112ErrArq( nErro )

	Local cMsgErro := ""
	
	Do Case
	
		Case nErro == 0	
			cMsgErro := STR0072 //"Operação bem-sucedida."
		Case nErro == 2	
			cMsgErro := STR0073 //"Arquivo não encontrado."
		Case nErro == 3	
			cMsgErro := STR0074 //"Diretório não encontrado."
		Case nErro == 4	
			cMsgErro := STR0075 //"Muitos arquivos foram abertos. Verifique o parâmetro FILES."
		Case nErro == 5	
			cMsgErro := STR0076 //"Impossível acessar o arquivo."
		Case nErro == 6	
			cMsgErro := STR0077 //"Número de manipulação de arquivo inválido."
		Case nErro == 8	
			cMsgErro := STR0078 //"Memória insuficiente."
		Case nErro == 15
			cMsgErro := STR0079 //"Acionador (Drive) de discos inválido."
		Case nErro == 19	
			cMsgErro := STR0080 //"Tentativa de gravar sobre um disco protegido contra escrita."
		Case nErro == 21
			cMsgErro := STR0081 //"Acionador (Drive) de discos inoperante."
		Case nErro == 23
			cMsgErro := STR0082 //"Erro de dados no disco."
		Case nErro == 29
			cMsgErro := STR0083 //"Erro de gravação no disco."
		Case nErro == 30
			cMsgErro := STR0084 //"Erro de leitura no disco."
		Case nErro == 32
			cMsgErro := STR0085 //"Violação de compartilhamento."
		Case nErro == 33
			cMsgErro := STR0086 //"Violação de bloqueio."
			
	End Case
	
Return cMsgErro

//-------------------------------------------------------------------
/*/{Protheus.doc} J112ADifVal
Indica se o valor deve ser o de antes do encerramento do processo
caso a data de corte seja menor que a data de encerramento

@param cAliasA    - Alias da query
@param cTitCampo  - Titulo do campo atual
@param dDataCorte - Data do corte

@return cVlrCampo - Valor a ser usado
@return lRet - Indica se a data do corte é menor que a data de encerramento

@author Jorge Luis Branco Martins Junior
@since 28/08/15
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J112ADifVal(cAliasA, cTitCampo, dDataCorte)
Local cVlrCampo := ""
Local lRet      := .F.

If !Empty((cAliasA)->(&('DTENCE') ))
	If (cAliasA)->(&('DTENCE') ) > dDataCorte
		lRet := .T.
		If cTitCampo == 'DIFPRODTCORTE'
			cVlrCampo := (cAliasA)->(&('PRODATACORTE') )
		ElseIf cTitCampo == 'DIFJURDTCORTE'
			cVlrCampo := (cAliasA)->(&('JURDATACORTE') )
		ElseIf cTitCampo == 'DIFCORDTCORTE'
			cVlrCampo := (cAliasA)->(&('CORDATACORTE') )
		EndIf
	Else
		If cTitCampo $ 'DIFPRODTCORTE|DIFJURDTCORTE|DIFCORDTCORTE'
			cVlrCampo := 0
		EndIf
	EndIf

	If cTitCampo == 'DIFPRODTINI'
		cVlrCampo := 0
	ElseIf cTitCampo == 'DIFJURDTINI'
		cVlrCampo := 0
	ElseIf cTitCampo == 'DIFCORDTINI'
		cVlrCampo := 0
	EndIf
Else
	cVlrCampo := (cAliasA)->(&(cTitCampo))
EndIf 

Return {cVlrCampo, lRet}

//-------------------------------------------------------------------
/*/{Protheus.doc} J112AAJurF
Função que retorna os tipos filhos dos perfis contencioso e adm

@Return Códigos dos assuntos jurídicos 

@author Jorge Luis Branco Martins Junior
@since 28/08/15
@version 1.0
/*/
//-------------------------------------------------------------------
Function J112AAJurF()
Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()
Local cRet := ""
Local cQuery := ""

cQuery := "SELECT NYB.NYB_COD " + CRLF
cQuery += " FROM "+RetSqlName("NYB")+" NYB " + CRLF
cQuery +=  " WHERE " + CRLF
cQuery +=  " NYB.NYB_FILIAL = '" + xFilial("NYB") + "' "+ CRLF
cQuery +=  " AND NYB.D_E_L_E_T_ = ' ' "+ CRLF
cQuery +=  " AND (NYB.NYB_CORIG = '001' OR NYB.NYB_CORIG = '003')" 

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
(cAliasQry)->( dbGoTop() )

While !(cAliasQry)->( EOF())

	cRet += ",'" + (cAliasQry)->NYB_COD + "'"
	(cAliasQry)->(DbSkip())

End

cRet += ')'

(cAliasQry)->(dbCloseArea())
RestArea(aArea)

Return cRet 