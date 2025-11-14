#INCLUDE "TMSA962.CH"
#Include "PROTHEUS.CH"
#DEFINE USADO CHR(0)+CHR(0)+CHR(1)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSA962  ³ Autor ³Valdemar Roberto Mognon³ Data ³23.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Simulado dos Novos Clientes                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS (Modulo de Transporte)                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA962()
	Local cTitulo   	:= STR0001 //"Simulado dos Novos Clientes"
	Local cDesc1    	:= STR0002 //"Calcula os documentos para impressao do simulado"
	Local cDesc2    	:= STR0003 //"dos novos clientes, conforme LayOut Selecionado."
	Local cDesc3  		:= ""
	Local cPerg	 	 	:= "TMA962"
	Local aSays     	:= {}
	Local aButtons  	:= {}
	Local nOpca		 	:= 0
	Local cAliasQry 	:= GetNextAlias()
	Local lForm     	:= .F.
	Local cQuery    	:= ""
	Local cArquivo  	:= "newcli" + PswRet()[1][1] + ".par"
	Local cBuffer   	:= ""
	Local nHandle  	 	:= 0
	Local cAliasTRB 	:= "NEWCLI" + PswRet()[1][1]
	Local nJobHan   	:= 0
	Local bProcesso     := {|oSelf| TMSA962Qry(oSelf,cAliasTRB,lForm,nHandle,cArquivo) }
	Local oTProces
	Private lVersao101	:= GetRpoRelease() >= "R1.1"
	Private aJobs   	:= {}
	Private lJob    	:= .T.


	PutHelp("PTMSA96201",{"Informe a Tabela de Frete / Tipo da ","Tabela de Frete / Serviço ..."}		,{"Enter Freight Table / Freight Table ","Type / Service ..."} 			,{"Informe Tabla de flete / Tipo de tabla"," de flete / Servicio ..."}		,.F.)
	PutHelp("PTMSA96202",{"Não existe preço cadastrado para a ","Tabela de Informada ..."}					,{"No price registered for the table ","entered ..."} 						,{"No existe precio registrado para la ","tabla de informada ..."}			,.F.)
	PutHelp("PTMSA96203",{"Não será permitido utilizar tabelas de"," frete a Pagar ..."}					,{"No freight payable tables allowed to"," be used"} 							,{"No se permitirá utilizar tablas de ","flete a pagar ..."}					,.F.)
	PutHelp("PTMSA96204",{"Parâmetro MV_PESCOB (Componente Peso ","Cobrado) não esta preenchido ..."}	,{"Parameter MV_PESCOB (Charged Weight"," Component) incomplete ..."}	,{"Parámetro MV_PESCOB (Componente Peso ","Cobrado) no esta rellenado ..."},.F.)
	PutHelp("PTMSA96205",{"Não foi encontrado nenhum registro ","para processamento ..."}					,{"No record for processing found ..."} 											,{"No se encontró ningún registro para"," procesar ..."}							,.F.)
	PutHelp("PTMSA96206",{"Serviço não encontrado no Contrato ","do Cliente Base ..."}						,{"Service not found in the Contract ","of Base Client"} 					,{"Servicio no encontrado en el Contrato"," del Cliente Base ..."}			,.F.)
	PutHelp("PTMSA96207",{"Ja existe um usuario emitindo este"," relatorio com sua senha"}					,{"There is alredy another user printing"," this report with your password"}			   ,{"Existe outro usuario emitindo este"," relatorio com su clave"}		             		,.F.)

	PutSx1Help("P.TMA96201.",{"Indique o código do novo cliente."}				,{"Enter code of the new client."} 					,{"Indique el código del nuevo cliente."})
	PutSx1Help("P.TMA96202.",{"Indique a loja do novo cliente."}				,{"Enter store of the new client."} 				,{"Indique la tienda del nuevo cliente."})
	PutSx1Help("P.TMA96203.",{"Indique o nome do novo cliente."}				,{"Enter name of the new client."} 					,{"Indique el nombre del nuevo cliente."})
	PutSx1Help("P.TMA96204.",{"Selecione a data inicial."}						,{"Select initial date."} 								,{"Seleccione la fecha inicial."})
	PutSx1Help("P.TMA96205.",{"Selecione a data final."}							,{"Select final date."} 								,{"Seleccione la fecha final."})
	PutSx1Help("P.TMA96206.",{"Selecione o arquivo texto."}						,{"Select text file."} 									,{"Seleccione el archivo texto."})
	PutSx1Help("P.TMA96207.",{"Selecione o cliente base do contrato."}		,{"Select base client of the contract."} 			,{"Seleccione el cliente base del contrato."})
	PutSx1Help("P.TMA96208.",{"Selecione a loja base do contrato."}			,{"Select base store of the contract."} 			,{"Seleccione la tienda base del contrato."})
	PutSx1Help("P.TMA96209.",{"Selecione o tipo de transporte."}				,{"Select transportation type."} 					,{"Seleccione el tipo de transporte."})
	PutSx1Help("P.TMA96210.",{"Selecione o tipo de documento."}					,{"Select document type."} 							,{"Seleccione el tipo de documento."})
	PutSx1Help("P.TMA96211.",{"Selecione o tipo de frete."}						,{"Select freight type."} 								,{"Seleccione el tipo de flete."})
	PutSx1Help("P.TMA96212.",{"Selecione a filial de origem."}					,{"Select origin branch."} 							,{"Seleccione la sucursal de origen."})
	PutSx1Help("P.TMA96213.",{"Indique se o frete terá imposto."}				,{"Enter if freight will have tax."} 				,{"Indique si el flete tendrá impuesto."})
	PutSx1Help("P.TMA96214.",{"Selecione a tabela de frete."}					,{"Select freight table."} 							,{"Seleccione la tabla de flete."})
	PutSx1Help("P.TMA96215.",{"Selecione o tipo da tabela de frete."}			,{"Select freight table type."} 						,{"Seleccione el tipo de tabla de flete."})
	PutSx1Help("P.TMA96216.",{"Selecione o produto para calculo."}				,{"Select product for calculation."} 				,{"Seleccione el producto para cálculo."})
	PutSx1Help("P.TMA96217.",{"Selecione o serviço para calculo."}				,{"Select service for calculation."} 				,{"Seleccione el servicio para cálculo."})
	PutSx1Help("P.TMA96218.",{"Selecione a tabela padrão."}						,{"Select the standard table."} 						,{"Seleccione la tabla estándar."})
	PutSx1Help("P.TMA96219.",{"Selecione o tipo da tabela padrão."}			,{"Select the type of standard table."} 			,{"Seleccione el tipo de tabla estándar."})
	PutSx1Help("P.TMA96220.",{"Selecione o produto padrão."}						,{"Select the standard product."} 					,{"Seleccione el producto estándar."})
	PutSx1Help("P.TMA96221.",{"Selecione o serviço padrão."}						,{"Select the standard service."} 					,{"Seleccione el servicio estándar."})
	PutSx1Help("P.TMA96222.",{"Indique se utilizara o ajuste do cliente."}	,{"Enter if client adjustment will be used."}	,{"Indique si utilizará el ajuste de cliente."})
	PutSx1Help("P.TMA96223.",{"Selecione o tipo de relatório."}					,{"Select report type."} 								,{"Seleccione el tipo de informe."})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas selecionadas                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³mv_par01 - Cod Novo Cliente:                                           ³
//³mv_par02 - Loja Novo Cliente:                                          ³
//³mv_par03 - Nome Novo Cliente :                                         ³
//³mv_par04 - Data Proc De:                                               ³
//³mv_par05 - Data Proc Ate:                                              ³
//³mv_par06 - Arquivo Proc:                                               ³
//³mv_par07 - Base Cliente:                                               ³
//³mv_par08 - Loja Base Cliente:                                          ³
//³mv_par09 - Tipo Transporte :                                           ³
//³mv_par10 - Documento : (CTRC/Nota Fiscal/Ambos)                        ³
//³mv_par11 - Tipo Frete : (CIF/FOB/Ambos)                                ³
//³mv_par12 - Filial Origem                                               ³
//³mv_par13 - Com Imposto ? (S/N)                                         ³
//³mv_par14 - Tab Frete Simulado :                                        ³
//³mv_par15 - Tipo Tab Simulado :                                         ³
//³mv_par16 - Produto Simulado :                                          ³
//³mv_par17 - Servico Simulado :                                          ³
//³mv_par18 - Tab Frete Padrao :                                          ³
//³mv_par19 - Tipo Tab Padrao :                                           ³
//³mv_par20 - Produto Padrao :                                            ³
//³mv_par21 - Servico Padrao :                                            ³
//³mv_par22 - Calcula por Ajuste ? (S/N)                                  ³
//³mv_par23 - Tipo Relatorio:  Composicao Faixa                           ³
//³                            Resumo Cliente                             ³
//³		           			    Fil. Negociacao / Cliente                 ³
//³				     		   	 Fil. Negociacao / UF Calculo             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	PutSx1(cPerg,"01","Cod Novo Cliente ?"		,"Cod Novo Cliente ?"		,"New client code ?"				,"mv_ch1","C",6,0,,"G","","","001","","mv_par01")
	PutSx1(cPerg,"02","Loja Novo Cliente ?"	,"Loja Novo Cliente ?"		,"New client store ?"			,"mv_ch2","C",2,0,,"G","","","002","","mv_par02")
	PutSx1(cPerg,"03","Nome Novo Cliente ?"	,"Nome Novo Cliente ?"		,"New client name ?"				,"mv_ch3","C",40,0,,"G","","","","","mv_par03")
	PutSx1(cPerg,"04","Data Proc De ?"			,"Data Proc De ?"				,"From proc. date ?"				,"mv_ch4","D",8,0,,"G","","","","","mv_par04")
	PutSx1(cPerg,"05","Data Proc Ate ?"			,"Data Proc Ate ?"			,"To proc. date ?"				,"mv_ch5","D",8,0,,"G","","","","","mv_par05")
	PutSx1(cPerg,"06","Arquivo Proc ?"			,"Arquivo Proc ?"				,"Proc. file ?"					,"mv_ch6","C",12,0,,"G","","","","","mv_par06")
	PutSx1(cPerg,"07","Base Cliente ?"			,"Base Cliente ?"				,"Client base ?"					,"mv_ch7","C",6,0,,"G","","SA1","001","","mv_par07")
	PutSx1(cPerg,"08","Loja Base Cliente ?"	,"Loja Base Cliente ?"		,"Client base store ?"			,"mv_ch8","C",2,0,,"G","","","002","","mv_par08")
	PutSx1(cPerg,"09","Tipo Transporte ?"		,"Tipo Transporte ?"			,"Transportation type ?"		,"mv_ch9","C",1,0,,"G","","DLG","","","mv_par09")
	PutSx1(cPerg,"10","Documento ?"				,"Documento ?"					,"Document ?"						,"mv_cha","N",1,0,1,"C","","","","","mv_par10","Conhecimento","Conhecimento","Bill of lading","","Nota Fiscal","Factura","Invoice","Ambos","Ambos","Both")
	PutSx1(cPerg,"11","Tipo Frete ?"				,"Tipo Frete ?"				,"Freight type ?"					,"mv_chb","C",1,0,1,"C","","","","","mv_par11","CIF","CIF","CIF","","FOB","FOB","FOB","Ambos","Ambos","Both")
	PutSx1(cPerg,"12","Filial Origem ?"			,"Filial Origem ?"			,"Origin branch ?"				,"mv_chc","C",2,0,,"G","","DLB","","","mv_par12")
	PutSx1(cPerg,"13","Com Imposto ?"			,"Com Imposto ?"				,"Tax included ?"					,"mv_chd","N",1,0,1,"C","","","","","mv_par13","Sim","Sí","Yes","","Não","No","No")
	PutSx1(cPerg,"14","Tab Frete Simulado ?"	,"¿Tab Flete Simulado ?"	,"Sim.Freight Table ?"			,"mv_che","C",4,0,,"G","","DLI","","","mv_par14")
	PutSx1(cPerg,"15","Tipo Tab Simulado ?"	,"¿Tipo Tab Simulado ?"		,"Sim.Table Type ?"				,"mv_chf","C",2,0,,"G","","","","","mv_par15")
	PutSx1(cPerg,"16","Produto Simulado ?"		,"¿Producto Simulado ?"		,"Sim.Product ?"					,"mv_chg","C",15,0,,"G","","SB1","","","mv_par16")
	PutSx1(cPerg,"17","Serviço Simulado ?"		,"¿Servicio Simulado ?"		,"Sim.Service ?"					,"mv_chh","C",3,0,,"G","TMSA962Vld(1)","DLJ","012","","mv_par17")
	PutSx1(cPerg,"18","Tab Frete Padrão ?"		,"¿Tab Flete Estándar ?"	,"Standard Freight Table ?"	,"mv_chi","C",4,0,,"G","","DLI","","","mv_par18")
	PutSx1(cPerg,"19","Tipo Tab Padrão ?"		,"¿Tipo Tab Estándar ?"		,"Standard Table Type ?"		,"mv_chj","C",2,0,,"G","","","","","mv_par19")
	PutSx1(cPerg,"20","Produto Padrão ?"		,"¿Producto Estándar ?"		,"Standard Product ?"			,"mv_chk","C",15,0,,"G","","SB1","","","mv_par20")
	PutSx1(cPerg,"21","Serviço Tab Padrão ?"	,"¿Servicio Tab Estándar ?","Standard Table Serv. ?"		,"mv_chl","C",3,0,,"G","TMSA962Vld(2)","DLJ","012","","mv_par21")
	PutSx1(cPerg,"22","Calcula por Ajuste ?"	,"Calcula por Ajuste ?"		,"Calculate by adjustment ?"	,"mv_chm","N",1,0,1,"C","","","","","mv_par22","Sim","Sí","Yes","","Não","No","No")
	PutSx1(cPerg,"23","Tipo de Relatório ?"	,"Tipo Relatorio ?"			,"Report type ?"					,"mv_chn","N",1,0,1,"C","","","","","mv_par23","Compos.por Faixa","Compos.por Intervalo","Compos.by Range","","Resumo Cliente","Resumen Cliente","Customer Summary","Fil.Neg.por Cliente","Suc.Neg.por Cliente","B.Branch by Customer","Fil.Neg.por UF Calculo","Suc.Neg.por Prov.Calculo","B.Branch by State of Calculation")

	Pergunte(cPerg,.F.)

	If ( nJobHan := TmsLock(cAliasTRB,.T.,.F.) ) == -1
		Help(' ',1,'TMSA96207' )  //-- "Apenas uma conexao do simulado por usuario e permitida"
	Return .F.
	EndIf

	If TCCanOpen( cAliasTRB )
		If MsgYesNo(STR0006) // "Existe um processamento do simulado pendente, deseja finaliza-lo?"
			If File(cArquivo)
				lForm := .T.
				FT_FUse(cArquivo)
				FT_FGoTop()
				DbSelectArea("SX1")
				DbSetOrder(1)
				DbSeek(cPerg)
				While !Eof() .And. SX1->X1_GRUPO == cPerg
					Reclock("SX1",.F.)
					If X1_GSC == "C"
						cBuffer       := FT_FReadLn()
						cBuffer       := Substr(cBuffer,At("=",cBuffer)+1,1)
						SX1->X1_PRESEL:= Val(cBuffer)
					Else
						cBuffer       := FT_FReadLn()
						cBuffer       := AllTrim( Substr(cBuffer,At("=",cBuffer)+1,60) )
						SX1->X1_CNT01 := cBuffer
					EndIf
					SX1->(MsUnlock())
					FT_FSKIP()
					SX1->(DbSkip())
				EndDo
			Else
				lForm := .F.
			EndIf
		Else
			TcDelFile(cAliasTRB)
		EndIf
	EndIf

	If File(cArquivo)
		Ferase(cArquivo)
	EndIf
	nHandle := FCreate(cArquivo, 0)
	DbSelectArea("SX1")
	DbSetOrder(1)
	DbSeek(cPerg)
	While !Eof() .And. SX1->X1_GRUPO == cPerg
		If X1_GSC == "C"
			cBuffer := AllTrim( SX1->X1_VARIAVL ) + "=" + AllTrim( Str(SX1->X1_PRESEL)) + "   " + CHR(13)+ CHR(10)
		Else
			cBuffer := AllTrim( SX1->X1_VARIAVL ) + "=" + SX1->X1_CNT01 + "   " + CHR(13)+ CHR(10)
		EndIf
		Fwrite(nHandle,cBuffer,Len(cBuffer))
		SX1->(DbSkip())
	EndDo
	
	oTProces := tNewProcess():New( "TMSA962" , STR0001, bProcesso , STR0002, "TMA962",,,,,.T.,.T.  )
	oTProces:SaveLog(OemToAnsi(STR0007))


	TmsUnLock(nJobHan)
	Tm960Apaga("newcli")
Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA962Qry³ Autor ³Valdemar Roberto Mognon³ Data ³23.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa Query                          			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSA962Qry()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA962                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSA962Qry(oSelf,cAliasTRB,lForm,nHandle,cArquivo)
	Local cQuery    := ''
	Local cQueryCnt := ''
	Local cDocTMS   := ''
	Local	cCatTab   := ''
	Local cPesCob   := SuperGetMV("MV_PESCOB",NIL,"")
	Local cAliasQry := GetNextAlias()
	Local nQtdTot   := 0
	Local nNumJobs  := 0
	Local nX        := 0
	Local nRecno    := 0
	Local cAliasTmp := GetNextAlias()
	Local cWhere    := ''
	Private lJob    := .T.
	Private nDivJob := 0
	If Empty(mv_par14) .Or. Empty(mv_par15) .Or. Empty(mv_par17)
		Help(' ',1,'TMSA96201' )  // "Informe a Tabela de Frete / Tipo da Tab. Frete / Servico ..."
	Return .F.
	EndIf

	DT0->(dbSetOrder(1))
	If !DT0->(MsSeek(xFilial('DT0') + mv_par14 + mv_par15))
		Help(' ',1,'TMSA96202' )  // "Nao existe preco cadastrado para a Tabela de Informada ..."
	Return .F.
	EndIf

	cCatTab := Posicione('DTL',1, xFilial('DTL') + mv_par14 + mv_par15,'DTL_CATTAB')
	If cCatTab ==  StrZero(2,Len(DT0->DT0_CATTAB))
		Help(' ',1,'TMSA96203' )  // "Nao sera permitido utilizar tabelas de frete a Pagar ..."
	Return .F.
	EndIf

	If mv_par23 == 1 .And. Empty(cPesCob)
		Help(' ',1,'TMSA96204' )  // "Parametro MV_PESCOB (Componente Peso Cobrado) nao esta preenchido ..."
	Return .F.
	EndIf

	cQuery    := "SELECT DEF_FILDOC FILDOC,DEF_DOC DOC,DEF_SERIE SERIE,DEF_TIPFRE TIPFRE,DEF_PESO PESO,DEF_PESOM3 PESOM3,DEF_PESCOB PESCOB,DEF_VALMER VALMER,"
	cQuery    += "' ' CLICAL,' ' LOJCAL,DEF_CLITXT CLIREM,DEF_LOJTXT LOJREM,' ' CLIDES,' ' LOJDES,' ' CLIDEV,' ' LOJDEV,' ' CLIDPC,' ' LOJDPC,DEF_CDRORI CDRORI,"
	cQuery    += "DEF_CDRDES CDRDES,DEF_FILDOC FILNEG,DEF_FILDES FILDES,DEF_QTDVOL QTDVOL,DEF_DOCTMS DOCTMS,DEF_TIPTRA TIPTRA,DEF_DATPRO DATEMI,DEF_CDRCAL CDRCAL,"
	cQuery    += "DEF_SERTMS SERTMS,' ' NCONTR,' ' TABFRE,' ' TIPTAB,' ' SERVIC,' ' CNPJPAI,' ' CODPAI,' ' LOJPAI, R_E_C_N_O_ RECNODT6 "
	cQuery    += "  FROM " + RetSqlName("DEF") + " DEF "

	cWhere    := " WHERE DEF_FILIAL = '" + xFilial("DEF") + "'"
	cWhere    += "   AND DEF_CLITXT = '" + mv_par01 + "'"
	cWhere    += "   AND DEF_LOJTXT = '" + mv_par02 + "'"
	cWhere    += "   AND DEF_FILDOC = '" + mv_par12 + "'"
	If Empty(mv_par06) //-- Se o arquivo estiver em branco pesquisa a data
		cWhere += "   AND DEF_DATPRO BETWEEN '" + Dtos(mv_par04) + "' AND '" + Dtos(mv_par05) + "'"
	Else //-- Senao vale o arquivo
		cWhere += "   AND DEF_ARQPRO = '" + mv_par06 + "'"
	EndIf
	cWhere += "   AND DEF_TIPTRA ='" + mv_par09 + "'"
	If mv_par10 <> 3 //-- Se Documento de transporte for diferente de 'Ambos' (CTRC/Nota Fiscal)
		cDocTMS := Iif(mv_par10 == 1,'2','5')
		cWhere += "   AND DEF_DOCTMS ='" + cDocTMS + "'"
	EndIf
	cWhere   += " AND D_E_L_E_T_  = ' '"
	cQuery   += cWhere
	cQueryCnt+= cQuery

	If lForm
		cQuery += " AND NOT EXISTS( SELECT '1' FROM " + cAliasTRB
		cQuery += " TEMP WHERE DEF.R_E_C_N_O_ = TEMP.R_E_C_N_O_ ) "
	EndIf
	cQuery += " ORDER BY CLIREM,LOJREM"

	cQueryCnt := ChangeQuery(cQueryCnt)
	cQuery    := ChangeQuery(cQuery)
	dbUseArea(.T.,'TOPCONN',TCGENQRY(,,"SELECT COUNT(*) NUMREG FROM ( " + cQueryCnt + " ) QRY " ),cAliasQry,.T.,.T.)

	nQtdTot := (cAliasQry)->NUMREG

	If lForm
	//Este comando vai verificar se as informacoes que estao na temporaria continua validas
	//caso nao estejam, vai apagar da temporaria
		cQueryCnt := " SELECT COUNT(*) RegCount FROM " + cAliasTRB
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQueryCnt),cAliasTmp,.T.,.T.)
		If (cAliasTmp)->(!Eof())
			nRecno := (cAliasTmp)->RegCount
		EndIf
		(cAliasTmp)->(dbCloseArea())
	EndIf

	(cAliasQry)->( dbCloseArea() )
	If nQtdTot < 10
		lJob := .F.
	ElseIf nQtdTot >= 10 .And. nQtdTot <= 20000
		nNumJobs := 2
	ElseIf nQtdTot > 20000 .And. nQtdTot <= 40000
		nNumJobs := 3
	ElseIf nQtdTot > 40000 .And. nQtdTot <= 60000
		nNumJobs := 4
	ElseIf nQtdTot > 60000 .And. nQtdTot <= 80000
		nNumJobs := 5
	ElseIf nQtdTot > 80000
		nNumJobs := 6
	EndIf

	If lJob
		nDivJob := Round( nQtdTot / nNumJobs,0 )
		nJob    := nDivJob
		For nX := 1 To nNumJobs
			nJob := ( nDivJob * (nX - 1) )
			Aadd(aJobs,{ nX ,nJob ,.F.  } )
		Next nX
	Else
		nDivJob := nQtdTot
	EndIf

	If nQtdTot == 0
		Help(' ',1,'TMSA96205' )  // "Nao foi encontrado nenhum registro para processamento ..."
	Else
		TMSA960Trb(cAliasQry, mv_par04, mv_par05, 1, mv_par11, mv_par07, mv_par08,4, mv_par13, mv_par14, mv_par15, ;
			mv_par16, mv_par17, mv_par18, mv_par19, mv_par20, mv_par21, mv_par22, mv_par23, mv_par01, mv_par02, ;
			mv_par03,nRecno,cAliasTRB,lForm,cArquivo,nHandle,cQuery,nQtdTot)
	EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA962Vld³ Autor ³Valdemar Roberto Mognon³ Data ³23.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao do SX1                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSA962Vld()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA962                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA962Vld(nAcao)
	Local lRet     := .T.
	Local aContrat := {}
	Local cCliGen  := SuperGetMV("MV_CLIGEN",NIL,"")

	Default nAcao := 1

//-- Verifica se o servico informado, existe no Contrato do Cliente informado no campo 'Base Cliente'
	If nAcao == 1
		aContrat := TMSContrat(mv_par07,mv_par08,,mv_par17,.F.,AllTrim(Str(mv_par11)))
	Else
		aContrat := TMSContrat(Left(Alltrim(cCliGen),Len(DTC->DTC_CLIREM)),;
			Right(Alltrim(cCliGen),Len(DTC->DTC_LOJREM)),,;
			mv_par21,.F.,AllTrim(Str(mv_par11)))
	EndIf

	If Len(aContrat) == 0
		Help(' ',1,'TMSA96206' )  // "Servico nao encontrado no Contrato do Cliente Base ..."
		lRet := .F.
	EndIf

Return lRet
