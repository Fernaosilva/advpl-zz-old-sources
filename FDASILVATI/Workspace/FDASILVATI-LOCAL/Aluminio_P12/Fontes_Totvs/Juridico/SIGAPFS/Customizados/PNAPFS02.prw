#Include "rwmake.ch"
#Include "topconn.ch"
#Include "protheus.ch"

Static nDESPAD := 0  //Variแvel de controle da altera็ใo de desconto linear do contrato

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ PNAPFS02 บ Autor ณ Emerson Custodio    บ Data ณ 01/10/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ponto de entrada na rotina de contratos.                    บฑฑ
ฑฑบ          ณ - Replica para todos os casos (tabela NVE) relacionados no  บฑฑ
ฑฑบ          ณ   contrato, o novo tipo de honorแrio.                       บฑฑ
ฑฑบ          ณ - Carrega na tabela de Integra็ใo PINE os casos do contrato บฑฑ
ฑฑบ          ณ   com o novo tipo de honorแrio.                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10 - Pinheiro Neto Advogados                              บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function JURA096()
////////////
//DECLARA VARIAVEL
////////////
Local aAREATU := GetArea()
Local cIDPONT := ""
Local cIDFORM := ""
Local cQRYSEL := ""
Local cQRYUPD := ""
Local cQRYINS := ""
Local cSIGLAH := ""
Local cTABINT := GetMV("PFS02_CASO",.F.,"")
Local cQuery  := ""
Local cQryRes := ""
Local cSqlErr := ""
Local cMsgErr := ""
Local nSqlRet := 0
Local lRet    := .T.
Local oIDOBJE := Nil
Local lRETORN := .T.
Local nI      := 0
Local lCasNov := .F.
Local oObjNUT := Nil
Local aParam  := {}
Local cMsg    := ''
Local cCasos  := ''
Local cRodap  := ''


////////////
//INICIA ROTINA
////////////
If ParamIXB <> Nil
	aParam := aClone(ParamIxb)
	oIDOBJE := ParamIXB[1]
	cIDPONT := ParamIXB[2]
	cIDFORM := ParamIXB[3]
	
	Do Case 
		Case cIdPont == 'MODELVLDACTIVE'
			nDESPAD := NT0->NT0_DESPAD //Carrega a variแvel de controle da altera็ใo de desconto linear do contrato com o valor inicial
		
		Case (cIdPont == 'MODELCOMMITNTTS' .And. cIdForm == 'JURA096' .And. oIDOBJE:nOperation != 5) .Or. ;//Apos gravacao do modelo, fora da transacao
			(cIdPont == "MODELCANCEL" .And. oIDOBJE:nOperation != 3 ) //Apos cancelar e nao e inclusao
	
			NT1->(DbSetOrder(2)) //NT1_FILIAL+NT1_CCONTR+NT1_PARC
			If NT1->(DbSeek(xFilial("NT1")+M->NT0_COD))
				Do While NT1->(!Eof()) .And. NT1->(NT1_FILIAL+NT1_CCONTR) == xFilial("NT1")+M->NT0_COD
					If Empty(NT1->NT1__CPART) .Or. Empty(NT1->NT1_CTPFTU)
						RecLock('NT1',.F.)
						If Empty(NT1->NT1__CPART)
							NT1->NT1__CPART := M->NT0_CPARAL
						EndIf
						If Empty(NT1->NT1_CTPFTU)
							NT1->NT1_CTPFTU := M->NT0__CTPFT
						EndIf
						NT1->(MsUnlock())
					EndIf
					NT1->(DbSkip())
				EndDo
			EndIf
			
			//Atualizacao de desconto linear e tipo de honorแrio 
			cQuery := "Select NVE.R_E_C_N_O_ NVERECNO "
			cQuery += " From " + RetSqlName('NVE') +" NVE,"
			cQuery +=     " " + RetSqlName('NUT') +" NUT"
			cQuery += " Where NVE.NVE_FILIAL = '" + xFilial('NVE') + "'"
			cQuery +=   " And NUT.NUT_FILIAL = '" + xFilial('NUT') + "'"
			cQuery +=   " And NUT_CCONTR = '" + M->NT0_COD + "'"
			cQuery +=   " And NUT.NUT_CCLIEN = NVE.NVE_CCLIEN"
			cQuery +=   " And NUT.NUT_CLOJA = NVE.NVE_LCLIEN"
			cQuery +=   " And NUT.NUT_CCASO = NVE.NVE_NUMCAS"
			cQuery +=   " And NUT.D_E_L_E_T_ = ' '"
			cQuery +=   " And NVE.D_E_L_E_T_ = ' '"
			
			cQuery  := ChangeQuery(cQuery)
			cQryRes := GetNextAlias()
			
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQryRes,.T.,.T.)
			
			cMsg   := "O valor de percentual de desconto dos casos a baixo nใo podem ser diferentes do percentual de desconto do contrato: "+CRLF
	   		cRodap := "O valor de desconto de "+Transform(M->NT0_DESPAD,"@E 9,999.99999999")+" do contrato foi copiado automaticamente para os casos."
			
			Do While !(cQryRes)->(EOF())
				NVE->(DbGoto((cQryRes)->NVERECNO))
				
				If NVE->NVE_DESPAD != M->NT0_DESPAD  //Atualiza o desconto
					If nDESPAD != NVE->NVE_DESPAD  //Nใo exibe a mensagem se o desconto do caso era igual ao desconto do contrato 
						cCasos += "Caso "+NVE->NVE_NUMCAS+ ", desconto: "+ Transform(NVE->NVE_DESPAD,"@E 9,999.99999999")+CRLF
					EndIf
					RecLock('NVE',.F.)
					NVE->NVE_DESPAD := M->NT0_DESPAD
					NVE->(MsUnlock())
				EndIf
		
				(cQryRes)->(DbSkip())
			EndDo
			
			(cQryRes)->(dbCloseArea())
			
			If !Empty(cCasos)
				cMsg := cMsg + cCasos + CRLF
				cMsg := cMsg + cRodap
				JurErrLog(cMsg, 'PNAPFS02')
			EndIf
			
			nDESPAD := M->NT0_DESPAD //Atualiza o valor de desconto na variแvel de controle da altera็ใo de desconto linear do contrato
		
		Case cIDPONT == "MODELCOMMITTTS" .And. oIDOBJE:nOperation != 5 // Ap๓s a grava็ใo do contrato.
			
			/*
			Ap๓s a grava็ใo da tabela do formulแrio.
			Parโmetros Recebidos:
			1     O        Objeto do formulแrio ou do modelo, conforme o caso
			2     C        ID do local de execu็ใo do ponto de entrada
			3     C        ID do formulแrio    Admin
			4     L        Se .T. indica novo registro (Inclusใo) se .F. registro jแ existente (Altera็ใo / Exclusใo)
			Retorno:
			Nใo espera retorno
			*/
						
			If cIDFORM == 'JURA096'
				oObjNUT := oIDOBJE:GetModel('NUTDETAIL')
				
				For nI := 1 To oObjNUT:GetQtdLine()
					If oObjNUT:IsFieldUpdated('NUT_CCASO', nI)
						lCasNov	:= .T.
						Exit
					EndIf
				Next

			EndIf
			
			If cIDFORM == 'JURA096' .AND. (oIDOBJE:IsFieldUpdated('NT0MASTER','NT0_CTPHON') .Or. lCasNov)
				If Empty(cTABINT)  															//CASO PARAMETRO NAO ESTEJA CONFIGURADO...
					MsgAlert("Integra็ใo PINE nใo executada. Configure o parโmetro PFS02_CASO.","ATENวรO")
				Else
					////////////
					//SELECIONA CASOS DO CONTRATO ATUAL INDICANDO SE O MESMO POSSUI COBRANCA DE HONORARIO. INDICA TAMBEM SE O CASO POSSUI COBRANCA DE HONORARIO EM OUTRO CONTRATO
					////////////
					
					cQRYSEL := "SELECT NUT.NUT_FILIAL, NUT.NUT_CCONTR, NUT.NUT_CCASO, NT0.NT0_CGRPCL, NUT.NUT_CCLIEN, NUT.NUT_CLOJA, "
					cQRYSEL +=         " CASE WHEN (NRA.NRA_NCOBRA = '2' AND (NRA.NRA_COBRAH = '1' OR NRA.NRA_COBRAF = '1')) THEN 'S' ELSE 'N' END AS ATUALCOBRA, "	//INDICA SE O CONTRATO ATUAL DO CASO COBRA HONORARIO
					cQRYSEL +=         " CASE WHEN (TMP.NUT_CCASO IS NULL) THEN 'N' ELSE 'S' END AS OUTROCOBRA "													//INDICA SE O CASO ESTA RELACIONADO A OUTRO CONTRATO QUE POSSUI COBRANCA DE HONORARIO
					cQRYSEL +=         " FROM " + RetSQLTab("NT0,NRA,NUT")
					cQRYSEL +=         " LEFT JOIN (SELECT DISTINCT TMPNUT.NUT_CCASO "
					cQRYSEL +=         " FROM " + RetSQLName("NUT") + " TMPNUT, "
					cQRYSEL +=              " " + RetSQLName("NT0") + " TMPNT0, "
					cQRYSEL +=              " " + RetSQLName("NRA") + " TMPNRA "
					cQRYSEL +=                     " WHERE TMPNUT.D_E_L_E_T_  = ' ' "
					cQRYSEL +=                       " AND TMPNT0.D_E_L_E_T_  = ' ' "
					cQRYSEL +=                       " AND TMPNRA.D_E_L_E_T_  = ' ' "
					cQRYSEL +=                       " AND TMPNUT.NUT_FILIAL  = '" + xFilial("NUT") + "' "
					cQRYSEL +=                       " AND TMPNT0.NT0_FILIAL  = '" + xFilial("NT0") + "' "
					cQRYSEL +=                       " AND TMPNRA.NRA_FILIAL  = '" + xFilial("NRA") + "' "
					cQRYSEL +=                       " AND TMPNUT.NUT_CCONTR  = TMPNT0.NT0_COD "
					cQRYSEL +=                       " AND TMPNT0.NT0_CTPHON  = TMPNRA.NRA_COD "
					cQRYSEL +=                       " AND TMPNT0.NT0_ATIVO   = '1' "
					cQRYSEL +=                       " AND TMPNT0.NT0_CTPHON <> '" + M->NT0_CTPHON + "' "
					cQRYSEL +=                       " AND TMPNUT.NUT_CCONTR <> '" + M->NT0_COD + "' "
					cQRYSEL +=                       " AND TMPNUT.NUT_CCASO  IN (SELECT TMP2NUT.NUT_CCASO "
					cQRYSEL +=                                                   " FROM " + RetSQLName("NUT") + " TMP2NUT "
					cQRYSEL +=                                                  " WHERE TMP2NUT.D_E_L_E_T_ = ' ' "
					cQRYSEL +=                                                    " AND TMP2NUT.NUT_FILIAL = '" + xFilial("NUT") + "' "
					cQRYSEL +=                                                    " AND TMP2NUT.NUT_CCONTR = '" + M->NT0_COD + "') "	//SELECIONA TODOS OS CASOS DO CONTRATO
					cQRYSEL +=                                                    " AND TMPNRA.NRA_NCOBRA  = '2' "
					cQRYSEL +=                                                    " AND (TMPNRA.NRA_COBRAH = '1' OR TMPNRA.NRA_COBRAF = '1')) TMP "					//SELECIONA OS MESMOS CASOS EXISTENTES EM OUTROS CONTRATOS, DESDE QUE ATIVOS E COM COBRANCA DE HONORARIO
					cQRYSEL +=              " ON TMP.NUT_CCASO = NUT.NUT_CCASO "
					cQRYSEL +=           " WHERE " + RetSQLCond("NT0,NRA,NUT") + " "
					cQRYSEL +=             " AND NUT.NUT_CCONTR = NT0.NT0_COD "
					cQRYSEL +=             " AND NT0.NT0_CTPHON = NRA.NRA_COD "
					cQRYSEL +=             " AND NUT.NUT_CCONTR = '" + M->NT0_COD + "' "
					cQRYSEL +=           " ORDER BY NUT.NUT_FILIAL, NUT.NUT_CCONTR, NUT.NUT_CCASO "
					
					TCQuery ChangeQuery(cQRYSEL) New Alias "QRYTMP"
					
					////////////
					//EXECUTA INTEGRACAO PARA OS REGISTROS SELECIONADOS
					////////////
					DbSelectArea("QRYTMP")													//SELECIONA TABELA DE CASOS DO CONTRATO
					QRYTMP->(DbGoTop())														//POSICIONA NO PRIMEIRO REGISTRO
				
					
					Do While QRYTMP->(!Eof())												//EXECUTA PARA TODOS OS REGISTRO SELECIONADOS...
						If QRYTMP->ATUALCOBRA == 'S' .Or. QRYTMP->OUTROCOBRA == 'N'			//CASO O CONTRATO PRINCIPAL POSSUA COBRANCA OU O OUTROS NAO COBREM...
							If QRYTMP->ATUALCOBRA == 'S' .And. QRYTMP->OUTROCOBRA == 'S'	//CASO O CONTRATO PRINCIPAL POSSUA COBRANCA E O OUTRO TAMBEM...
								If !(MsgYesNo("O caso " + AllTrim(QRYTMP->NUT_CCASO) + " existe em outro contrato com cobranca de honorario. Deseja integra-lo com o sistema PINE?","ATENวรO"))
									QRYTMP->(DbSkip())										//AVANCA REGISTRO
									Loop													//REINICIA DOWHILE
								EndIf
							EndIf
							
							////////////
							//REPLICA TIPO DE HONORARIO DO CONTRATO PARA O CASO
							//////////// 					
							NVE->(DbSetOrder(1)) // NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS
							If NVE->(DbSeek(xFilial("NVE")+QRYTMP->NUT_CCLIEN+QRYTMP->NUT_CLOJA+QRYTMP->NUT_CCASO))

								If NVE->NVE_CTPHON != M->NT0_CTPHON //Atualiza o tipo de honorแrio  Trata a SM PFS127
									AtuHonCas( NVE->(Recno()) , M->NT0_CTPHON)
								EndIf

							EndIf
							// FIM DA REPLICA TIPO DE HONORARIO DO CONTRATO PARA O CASO   
							
							////////////
							//RETORNA SIGLA DO NOVO TIPO DE HONORARIO
							////////////
							cSIGLAH := GetAdvFVal("NRA","NRA_SIGLA",xFilial("NRA") + M->NT0_CTPHON,1,"")
							
							////////////
							//ENVIA PARA TABELA DE INTEGRACAO DO PINE CASO COM NOVO TIPO DE HONORARIO
							////////////
							cQRYINS := "INSERT INTO " + cTABINT + " "
							cQRYINS += "       ( EMPRESA, FILIAL, COD_CONTRATO, CASO, COD_GRP_CLI, COD_CLIENTE, COD_EMPRESA, "
							cQRYINS += "         TIPO_HONOR, SIGLA_TIPO_HON, "
							cQRYINS += "         DATA_GRAVACAO, HORA_GRAVACAO, STATUS ) "
							cQRYINS += "VALUES ( '" + cEmpAnt + "', "
							cQRYINS += "         '" + QRYTMP->NUT_FILIAL + "', "
							cQRYINS += "         '" + QRYTMP->NUT_CCONTR + "', "
							cQRYINS += "         '" + QRYTMP->NUT_CCASO  + "', "
							cQRYINS += "         '" + QRYTMP->NT0_CGRPCL + "', "
							cQRYINS += "         '" + QRYTMP->NUT_CCLIEN + "', "
							cQRYINS += "         '" + QRYTMP->NUT_CLOJA  + "', "
							cQRYINS += "         '" + M->NT0_CTPHON + "', "
							cQRYINS += "         '" + cSIGLAH + "', "
							cQRYINS += "         '" + DtoS(Date()) + "', "
							cQRYINS += "         '" + Time() + "', "
							cQRYINS += "         '0' ) "
							
							If TCSQLExec(cQRYINS) < 0
								ConOut("[" + DtoC(Date()) + " " + Time() + "] Integracao SIGAPFS->PINE - Falha carregar casos com a nova definicao de tipo de honorario para a tabela de integracao: " + TCSQLError())
								
								AutoGrLog("Id Contrato............: [" + QRYTMP->NUT_CCONTR + "]")
								AutoGrLog("Id Caso................: [" + QRYTMP->NUT_CCASO + "]")
								AutoGrLog("Id Cliente / Loja......: [" + QRYTMP->NUT_CCLIEN + "/" + QRYTMP->NUT_CLOJA + "]")
								AutoGrLog("Cod Honorario Atribuido: [" + M->NT0_CTPHON + "]")
								AutoGrLog("Cod Honorario Anterior.: [" + NT0->NT0_CTPHON + "]")
								AutoGrLog("Mensagem (Erro)........: [Nao foi possivel grava na tabela de integracao os Casos com o novo tipo de honorario.]")
								AutoGrLog("Mensagem (Solu็ใo).....: [Verifique o parametro da rotina e execute novamente a alteracao do Contrato.]")
								
								cDIRLOG := GetMV("PFS01_LOGD",.F.,"\")
								cARQLOG := "jura096_" + cNumEmp + "_" + DtoS(Date()) + StrTran(Time(),":") + "_" + NomeAutoLog()
								MostraErro(cDIRLOG,cARQLOG)	//GRAVA ERRORLOG EM DISCO
								
								U_ENVIAMSG(cDIRLOG,cARQLOG,cTABINT) //ENVIA ERRORLOG POR E-MAIL (FUNCAO DO FONTE PNAPFS01)
							EndIf

						EndIf
						
						QRYTMP->(DbSkip())	//AVANCA REGISTRO
					EndDo

					QRYTMP->(DbCloseArea())	//ENCERRA TABELA TEMPORARIA
				EndIf
			EndIf
			// Transfer๊ncia dos pontos de entrada do fonte JUR096.PRW para este fonte.
		Case cIdPont == "BUTTONBAR"
			/*
			Para a inclusใo de bot๕es na ControlBar.
			Para criar os bot๕es deve-se retornar um array bi-dimensional com a seguinte estrutura de cada item:
			1     C        Titulo para o botใo
			2     C        Nome do Bitmap para exibi็ใo
			3     B        CodeBlock a ser executado
			4     C        ToolTip (Opcional)
			Parโmetros Recebidos:
			1     O        Objeto do formulแrio ou do modelo, conforme o caso
			2     C        ID do local de execu็ใo do ponto de entrada
			3     C        ID do formulแrio
			Retorno:
			Requer um array de retorno com estrutura pr้ definida
			*/

			U_JA70ModNFonte(.F.,"JURA096") // Indica que o modelo de dados da tabela NVE estแ sendo rodado no fonte JURA096.
			
			If cIdForm == 'JURA096'
				lRETORN := { {'Comprovantes', 'BPMSREC', { || U_AJR096CP() }, 'Comprovantes' } }
			EndIf

		Case cIdPont == 'MODELCOMMITTTS' // Ap๓s a grava็ใo total do modelo e dentro da transa็ใo.
			/*
			Ap๓s a grava็ใo total do modelo e dentro da transa็ใo.
			Parโmetros Recebidos:
			1     O        Objeto do formulแrio ou do modelo, conforme o caso
			2     C        ID do local de execu็ใo do ponto de entrada
			3     C        ID do formulแrio
			Retorno:
			Nใo espera retorno
			*/

		Case cIdPont == 'FORMCANCEL'
			/*
			No cancelamento do botใo.
			Parโmetros Recebidos:
			1     O        Objeto do formulแrio ou do modelo, conforme o caso
			2     C        ID do local de execu็ใo do ponto de entrada
			3     C        ID do formulแrio
			Retorno:
			Requer um retorno l๓gico
			*/

			U_JA70ModNFonte(.F.,"") // Indica que o modelo de dados da tabela NVE NรO estแ mais sendo rodado no fonte JURA096.

		Case cIdPont == "FORMCOMMITTTSPRE" // Antes da grava็ใo da tabela do formulแrio.
			/*
			Antes da grava็ใo da tabela do formulแrio.
			Parโmetros Recebidos:
			1     O        Objeto do formulแrio ou do modelo, conforme o caso
			2     C        ID do local de execu็ใo do ponto de entrada
			3     C        ID do formulแrio
			4     L        Se .T. indica novo registro (Inclusใo) se .F. registro jแ existente (Altera็ใo / Exclusใo)
			Retorno:
			Nใo espera retorno
			*/

	EndCase
	
EndIf

RestArea(aAREATU)  //RESTAURA AREA PADRAO

Return(lRETORN)
 


////////////////////////////////////////////////////
//PROGRAMA: SETPFS02 (ROTINA EXECUTADA PELO FONTE PNAPFS01/U_SETPFS01)
//OBJETIVO: AJUSTAR OS PARAMETROS RELACIONADOS A INTEGRACAO SIGAPFS -> PINE
////////////
User Function SETPFS02()
////////////
//DECLARA VARIAVEL
////////////
Local cIDCASO := PadR(GetMV("PFS02_CASO",.F.,""),50) //[BASE DE DADOS].[USUARIO].[TABELA] - TIPO DE HONORARIO DO CASO

Private lRETORN := .F.
Private oSCR002 := Nil

////////////
//MONTA TELA DE PARAMETRIZACAO DA ROTINA
////////////
@001,001 To 115,410 Dialog oSCR002 Title "Integra็ใo SIGAPFS -> PINE (Parโmetro)"

@005,005 To 033,200 Label "Base/Tabela Destino PINE" Pixel Of oSCR002
@015,075 MSGet cIDCASO Valid !Empty(cIDCASO) Size 120,010 Pixel Of oSCR002
@018,010 Say "Tipo Honorแrio dos Casos:" Pixel Of oSCR002

@039,006 Button "&Cancelar"  Size 030,012 Pixel Action (lRETORN := .F.,Close(oSCR002))
@039,169 Button "C&onfirmar" Size 030,012 Pixel Action (lRETORN := .T.,Close(oSCR002))

Activate Dialog oSCR002 Centered

////////////
//GRAVA PARAMETRO (SX6)
////////////
If lRETORN
	PutMV("PFS02_CASO",cIDCASO)
EndIf

Return()


//-------------------------------------------------------------------
/*/{Protheus.doc} AtuHonCas
Verifica se houve altera็ใo no tipo de honrario do caso e ajusta o hist๓rico.
Trata a SM PFS127. 

@author Totvs
@since 10/08/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuHonCas(nNVEReno, cTpHon)
Local aArea     := (GetArea())
Local aAreaNVE  := NVE->(GetArea())
Local aAreaNUU  := NUU->(GetArea())
Local lJurHst2  := SuperGetMV( 'MV_JURHS2',, .F. )
Local cAnoMesAn := AnoMes(MsSomaMes(MsDate(),IIf(lJurHst2,-2,-1)))
Local cAnoMesAb := AnoMes(MsSomaMes(MsDate(),IIf(lJurHst2,-1, 0)))
Local aStrcNUU  := NUU->(DbStruct())
Local aNUUAbre  := {}
Local nI        := 0

NVE->(DbGoto(nNVEReno))

RecLock('NVE',.F.) //Grava o novo tipo de honorario no caso
NVE->NVE_CTPHON := cTpHon
NVE->(MsUnlock())
NVE->(DbCommit())

NUU->(DbSetOrder(1)) // NUU_FILIAL+NUU_CCLIEN+NUU_CLOJA+NUU_CCASO+NUU_AMINI+NUU_AMFIM
If NUU->(DbSeek(xFilial("NVE")+ NVE->(NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS)))
	Do While NUU->(!Eof()) .And. NUU->(NUU_FILIAL+NUU_CCLIEN+NUU_CLOJA+NUU_CCASO) == xFilial("NVE")+ NVE->(NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS) //localiza o historico aberto para alterar ou encerrar
		If Empty(NUU->NUU_AMFIM) //Se o anome estแ vazio o periodo esta em aberto
			If NUU->NUU_AMINI == cAnoMesAb //Se o hist๓rico esta no m๊s em aberto, entใo serแ alterado
				RecLock('NUU',.F.)
				NUU->NUU_CTPHON := cTpHon
				NUU->(MsUnlock())
			Else //O Historico nใo ้ o corrente e serแ fechado para abertura de um novo
				RecLock('NUU',.F.)
				NUU->NUU_AMFIM := cAnoMesAn
				NUU->(MsUnlock())
				
				For nI := 1 To Len(aStrcNUU)
					Do Case
						Case aStrcNUU[nI][1] == 'NUU_AMINI'
							Aadd(aNUUAbre, {aStrcNUU[nI][1], cAnoMesAb }  )
						Case aStrcNUU[nI][1] == 'NUU_AMFIM'
							Aadd(aNUUAbre, {aStrcNUU[nI][1], ''        }  )
						Case aStrcNUU[nI][1] == 'NUU_CTPHON'
							Aadd(aNUUAbre, {aStrcNUU[nI][1], cTpHon    }  )
						OtherWise //Copia o restante dos campos
							Aadd(aNUUAbre, {aStrcNUU[nI][1], NUU->&(aStrcNUU[nI][1]) }  ) //copiando as informa็oes restantes para gravar no novo historico
					EndCase
				Next nI
				
			EndIf
			Exit
		EndIf
		NUU->(DbSkip())
	EndDo
	
	If Len(aNUUAbre) > 0
		RecLock('NUU',.T.)
		For nI := 1 To Len(aNUUAbre) //abre um novo periodo no historico com novo tipo de honorแrio
			NUU->(FieldPut(FieldPos(aNUUAbre[nI][1]), aNUUAbre[nI][2]))
		Next nI
		NUU->(MsUnlock())
	EndIf	

EndIf

RestArea(aAreaNVE)
RestArea(aAreaNUU)
RestArea(aArea)

Return()

