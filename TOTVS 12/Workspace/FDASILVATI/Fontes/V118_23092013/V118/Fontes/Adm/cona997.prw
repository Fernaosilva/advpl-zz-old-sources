#Include "CONA997.Ch"
#Include "PROTHEUS.Ch"
#Define CRLF CHR(13)+CHR(10)

// 17/08/2009 -- Filial com mais de 2 caracteres

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ CONA997  ³ Autor ³ Marcos S. Lobo        ³ Data ³ 08.10.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Geracao de arquivos p/ importação no SINCO Contabeis.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CONA997(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACON/SIGAFIS                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CONA997()
Local aSays		:={}
Local aButtons	:={}
Local nOpca 	:= 0
Local aPergs 	:= {}
Local lParsOk	:= .F.
Local lCancel	:= .F.
Local cStartPath := ""

Private cCadastro := STR0001 //"Arquivos SINCO Contabeis"

aAdd(aPergs,{"Data Inicial ?"		,"De Fecha ?" 		,"Initial Date ?" ,"mv_ch1","D",8 ,0,0,"G","","mv_par01",""			,""			,""         ,""          ,"",""			 ,""				,""			   ,"","","","","","","","","","","","","","","","","","","S","",;
					{"Preencha com a Data Inicial para ","a geração dos arquivos.",".CON99701"},;
					{"Preencha com a Data Inicial para ","a geração dos arquivos.",".CON99701"},;
					{"Fill with the initial date to the","files generation."	  ,".CON99701"}})

aAdd(aPergs,{"Data Final ?" 		,"A Fecha ?" 		,"Final Date ?" 	,"mv_ch2","D",8 ,0,0,"G","","mv_par02",""			,""			,""         ,""          ,"",""			 ,""				,""			   ,"","","","","","","","","","","","","","","","","","","S","",;
					{"Preencha com a Data Final para ","a geração dos arquivos.",".CON99702"},;
					{"Preencha com a Data Final para ","a geração dos arquivos.",".CON99702"},;
					{"Fill with the final date to the","files generation."	  	,".CON99702"}})

aAdd(aPergs,{"Gera Cadastros ?"		,"Genera Archivos ?"		,"Generate Files ?"		  ,"mv_ch3","C",5 ,0,0,"G","","mv_par03",""		,""			,""         ,"11111"     ,""			,""			 	,"","","","","","","","","","","","","","","","","","","","","S","",;
					{"CADASTROS - Use 1 para gerar o arquivo", " ou 2 para não gerar.","5 posições relacionadas aos arquivos:" ,"1ª Plano de Contas (CONTAS.TXT)","2ª Plano de Contas Diario Aux. (CONTASDA.TXT)","3ª Centros de Custo (CCUSTOS.TXT)","4ª Centros de Despesa (CDESPESA.TXT)","5ª Históricos Padroes (HISTORIC.TXT)", ".CON99705"},;
					{"Archivos - Use 1 para generar el archivo", " o 2 para no generar.","5 posiciones que correspondem a los archivos:" ,"1ª Plano de Contas","2ª Plano de Contas Auxiliar","3ª Centros de Custo","4ª Centros de Despesa","5ª Históricos Padroes", ".CON99705"},;
					{"ARCHIVES - Use 1 to generate archive", " or 2 to do not generate.","5 positions related to the archives:" ,"1ª Plano de Contas","2ª Plano de Contas Auxiliar","3ª Centros de Custo","4ª Centros de Despesa","5ª Históricos Padroes", ".CON99705"}})

aAdd(aPergs,{"Gera Lançamentos ?"	,"Genera Assientos ?"		,"Generate Entries ?"	  ,"mv_ch4","C",2 ,0,0,"G","","mv_par04",""		,""			,""         ,"11"		,""				,""	 			,"","","","","","","","","","","","","","","","","","","","","S","",;
					{"LANCAMENTOS - Use 1 para gerar o arquivo", " ou 2 para não gerar." ,"2 posições relacionadas aos arquivos:" ,"1ª Diario Geral (LANCTOS.TXT)","2ª Diario Auxiliar (LANCTSDA.TXT)", ".CON99706"},;
					{"ASSIENTOS - Use 1 para generar el archivo", " o 2 para no generar.","2 posiciones que correspondem a los archivos:" , "1ª Diario General","2ª Diario Auxiliar", ".CON99706"},;
					{"ENTRIES - Use 1 to generate archive", " or 2 to do not generate."  ,"2 positions related to the archives:" ,"1ª General Diary","2ª Auxiliary Diary",".CON99706"}})

aAdd(aPergs,{"Gera Saldos ?"		,"Genera Saldos ?"			,"Generate Balances ?"	  ,"mv_ch5","C",2 ,0,0,"G","","mv_par05",""		,""			,""         ,"11"		,""				,""			   ,"","","","","","","","","","","","","","","","","","","","","S","",;
					{"SALDOS - Use 1 para gerar o arquivo", " ou 2 para não gerar." ,"2 posições relacionadas aos arquivos:" ,"1ª Saldos Diario Geral (SALDOS.TXT)","2ª Saldos Diario Auxiliar (SALDOSDA.TXT)", ".CON99707"},;
					{"SALDOS - Use 1 para generar el archivo", " o 2 para no generar.","2 posiciones que correspondem a los archivos:" , "1ª Saldos Diario General","2ª Saldos Diario Auxiliar", ".CON99707"},;
					{"BALANCES - Use 1 to generate archive", " or 2 to do not generate."  ,"2 positions related to the archives:" ,"1ª General Diary Balances","2ª Auxiliary Diary Balances",".CON99707"}})                                                                                     

aAdd(aPergs,{"Diretorio p/ Geração ?","Directorio p/ Geração?" 	,"Generation Directory ?" ,"mv_ch6","C",40,0,0,"G","","mv_par06",""			,""			,"",""          ,""					,""			   ,"","","","","","","","","","","","","","","","","","","","","S",""})

aAdd(aPergs,{"Classif. C.Custo Lancto.?","Classif. C.Costo Assiento?","Classif. Cost Center Entries ?"  ,"mv_ch7","N",1 ,0,0,"C","","mv_par07","Custo/Producao","Costo/Produccion","Cost/Production","","","C.Despesa","C.Gasto","Expense Center","","","Conf.Cadastro","Cons.Archivo","By Archive","","","Não","No","No","","","","","","","","","S","",;
					{"CLASSIFICACAO SINCO","CUSTO/PRODUÇÃO, serao gerados na coluna ","de c.custo/produção.","C.DESPESA, serão gerados na coluna de "  ,"C. Despesa." ,"CONF.CADASTRO, serão gerados conf. o "   ,"cadastro, ver campo CTT_CSINCO.","NÃO, não gera c.custo no arq.lancamentos",".CON99709"},;
					{"CLASSIFICACAO SINCO","CUSTO/PRODUÇÃO, serao gerados na coluna ","de c.custo/produção.","C.DESPESA, serão gerados na coluna de "  ,"C. Despesa." ,"CONF.CADASTRO, serão gerados conf. o "   ,"cadastro, ver campo CTT_CSINCO.","NÃO, não gera c.custo no arq.lancamentos",".CON99709"},;
					{"CLASSIFICACAO SINCO","CUSTO/PRODUÇÃO, serao gerados na coluna ","de c.custo/produção.","C.DESPESA, serão gerados na coluna de "  ,"C. Despesa." ,"CONF.CADASTRO, serão gerados conf. o "   ,"cadastro, ver campo CTT_CSINCO.","NÃO, não gera c.custo no arq.lancamentos",".CON99709"}})

aAdd(aPergs,{"Formato do Lay-Out ?","Lay-Out?" 	,"Lay-Out ?" 			  				  ,"mv_ch8","N",1 ,0,0,"C","","mv_par08","PORT. COFIS","PORT. COFIS","PORT. COFIS","","","ADE COFIS","ADE COFIS","ADE COFIS","","","","","","","","","","","","","","","","","","","S",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros             ³
//³ mv_par01 // Data Inicial						 ³
//³ mv_par02 // Data Final                           ³
//³ mv_par03 // Gera Cadastros ?                     ³
//³ mv_par04 // Gera Lancamentos ?                   ³
//³ mv_par05 // Gera Saldos ?  		                 ³
//³ mv_par06 // Diretorio para Geração ?             ³
//³ mv_par07 // Classif. do Centro de Custo ?        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSx1("CON997", aPergs)
pergunte("CON997",.F.)

AADD(aSays,STR0002 ) //"Este programa faz a geracao dos arquivos para "
AADD(aSays,STR0003 ) //"importacao no sistema SINCO Contabeis."

AADD(aButtons, { 5,.T.,{|| Pergunte("CON997",.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( CTBOk(), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	While !lParsOk				
		If Empty(mv_par01) .or. Empty(mv_par02)  .or. Year(mv_par01) < Val(GetMv("MV_EXERC1")) .or. Year(mv_par02) > Val(GetMv("MV_EXERC1"))+1 .or. ( Year(mv_par02) > Val(GetMv("MV_EXERC1")) .and. Month(mv_par02) > 5 )
			MsgInfo(STR0008,STR0009)///"Preencha as datas !"#"Data em branco."
		Else
			lParsOk := .T.		
		EndIf
		If !lParsOk
			If !Pergunte("CON997",.T.)
				lCancel := .T.
				Exit
			EndIf
		EndIf
	EndDo
	If !lCancel						/// SE NÃO CANCELOU A TELA DE PERGUNTAS...
		lParsOk := .F.
		While !lParsOk				
			If Empty(mv_par06)
				cStartPath := GetSrvProfString("Startpath","")
				If MsgYesNo(STR0010+cStartPath+" ?",STR0011)///"Utiliza diretorio "#"Diretorio em branco."
					mv_par06 := cStartPath
					lParsOk := .T.
				Else
					mv_par06 := cGetFile("\", STR0016,,,,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY/*128+GETF_NETWORKDRIVE*/)//"Selecione o Diretorio p/ Gerar os Arquivos"
					If Empty(mv_par06)
						lParsOk := .F.			
					Else
						If MsgYesNo(STR0012+CHR(13)+mv_par06+CHR(13)+STR0021)
							lParsOk := .T.			
						Else
							lParsOk := .F.			
						EndIf
					EndIf
				Endif
			Else
				lParsOk := .T.
			EndIf
			If !lParsOk
				If !Pergunte("CON997",.T.)
					lCancel := .T.
					Exit
				EndIf
			EndIf
		EndDo
		If !Right(mv_par06,1) $ "\/"
			mv_par06 := ALLTRIM(mv_par06)+"\"
		EndIf
	EndIf
	mv_par06 := ALLTRIM(mv_par06)
	If !lCancel				/// SE NÃO CANCELOU A TELA DE PERGUNTAS...
		If SI3->(FieldPos("I3_CSINCO")) == 0 .and. mv_par07 == 3
	   		MsgInfo(STR0023+CHR(13)+STR0024+CHR(13)+STR0025,STR0026)///"Verifique a existência do campo I3_CSINCO (Char 1), "#"com opcoes: 0=C.Custo/Producao;1=C.Despesa"#"Classifique os Centros de Custo no cadastro#"Campo I3_CSINCO não encontrado no SI3."
			Return
		Endif

		dbSelectArea("SX3")					/// VALIDA A EXISTÊNCIA DO CAMPO I1_DTEXIS
		dbSetOrder(2)
		If !dbSeek("I1_DTEXIS",.F.)
			MsgAlert(STR0027,STR0028)
			Return
		ElseIf !X3USO(SX3->X3_USADO) .or. SX3->X3_TIPO <> "D"
			MsgAlert(STR0029,STR0030)
			Return
		EndIf

		dbSelectArea("SX3")					/// VALIDA A EXISTÊNCIA DO CAMPO I1_DTEXIS
		dbSetOrder(2)
		If !dbSeek("I3_DTEXIS",.F.)
			MsgAlert(STR0031,STR0032)
			Return
		ElseIf !X3USO(SX3->X3_USADO) .or. SX3->X3_TIPO <> "D"
			MsgAlert(STR0033,STR0030)
			Return
		EndIf
			
		If mv_par08 == 1
			Processa({|| CON997Lay1(mv_par01,mv_par02,mv_par03,mv_par04,mv_par05,mv_par06,mv_par07)} , STR0034)
		Else
			Processa({|| CON997Lay2(mv_par01,mv_par02,mv_par03,mv_par04,mv_par05,mv_par06,mv_par07)} , STR0034)		
		EndIf
	EndIf
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CON997Lay1³ Autor ³ Marcos S. Lobo        ³ Data ³ 08.10.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Process. geração dos arquivos SINCO Contabeis PORT COFIS	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CON997Lay1()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CONA997                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 1 dDtIni	 - Data Inicial para geração dos arquivos.		  ³±±
±±³          ³ 2 dDtFim	 - Data Final para geração dos arquivos.		  ³±±
±±³          ³ 3 cPlan	 - Geração dos cadastros (1=Gera / 2=Não Gera)	  ³±±
±±³          ³ 4 cLanc	 - Geração dos lancamentos  (1=Gera / 2=Não Gera) ³±±
±±³          ³ 5 cSald	 - Geração dos saldos  (1=Gera / 2=Não Gera)	  ³±±
±±³          ³ 6 cDir	 - Diretorio para a geração dos arquivosNenhum	  ³±±
±±³          ³ 7 nCusto	 - Trata C.Custo 1=Custo/2=Despes/3=Cadastro/4=Nao³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CON997Lay1(dDtIni,dDtFim,cPlan,cLanc,cSald,cDir,nCusto)

Local nHdl
Local nArq2Ger 		:= 1
Local aPlanArqs := {}
Local aLancArqs := {}
Local aSaldArqs := {}
Local nPart := 2
Local cFilSI2	:= ""
Local cFilSI1	:= ""
Local cFilSI8	:= ""
Local cFilSI3	:= ""
Local cValor	:= ""
Local nMovDeb	:= 0
Local nMovCrd	:= 0
Local lGravou 	:= .F.
Local nDC		:= 1
Local nPerATU	:= 1

Local nPeriodI	:= 1
Local nPeriodF	:= 1
Local nAnoI		:= 0
Local nAnoF		:= 0

Local nExerc1 	:= val(GetMv("MV_EXERC1"))

DEFAULT dDtIni	:= FirstDay(dDataBase)									/// Data Inicial para geração dos arquivos
DEFAULT dDtFim	:= LastDay(CTOD("01/12/"+STRZERO(YEAR(dDataBase),4)))	/// Data Final para geração dos arquivos
DEFAULT cPlan	:= "11111"												/// Flags para a geração dos cadastros
DEFAULT cLanc	:= "11"													/// Flags para a geração dos lancamentos
DEFAULT cSald	:= "11"													/// Flags para a geração dos saldos
DEFAULT cDir	:= ""													/// Diretorio para a geração dos arquivos
DEFAULT nCusto	:= 4													/// Tratamento para a coluna do C.Custo (DEFAULT NAO GERA)

nAnoI	 := Year(dDtIni)
nAnoF	 := Year(dDtFim)
nPeriodI := If(Year(dDtIni)>nExerc1,Month(dDtIni)+12,Month(dDtIni))
nPeriodF := If(Year(dDtFim)>nExerc1,Month(dDtFim)+12,Month(dDtFim))

cPlan := ALLTRIM(cPlan)
cLanc := ALLTRIM(cLanc)
cSald := ALLTRIM(cSald)

aAdd(aPlanArqs,{cDir+"CONTAS.TXT"	,0})
aAdd(aPlanArqs,{cDir+"CONTASDA.TXT"	,0})
aAdd(aPlanArqs,{cDir+"CCUSTOS.TXT"	,0})
aAdd(aPlanArqs,{cDir+"CDESPESA.TXT" ,0})
aAdd(aPlanArqs,{cDir+"HISTORIC.TXT"	,0})

For nArq2Ger := 1 to Len(aPlanArqs)
	If Substr(cPlan,nArq2Ger,1) == "1"
		IF File(aPlanArqs[nArq2Ger][1])
			IF !MsgYesNo( STR0013 + aPlanArqs[nArq2Ger][1] + "?" , STR0014 ) //"Sobregravar "###"Arquivo já existe!"
				For nArq2Ger := 1 to Len(aPlanArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
					If aPlanArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
						fClose(aPlanArqs[nArq2Ger][2])
					EndIf
				Next
				Return
			Endif
		Endif
		nHdl := fCreate(aPlanArqs[nArq2Ger][1])
		If nHdl == -1
			For nArq2Ger := 1 to Len(aPlanArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
				If aPlanArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
					fClose(aPlanArqs[nArq2Ger][2])
				EndIf
			Next
			ApMsgAlert(STR0015 + Str(fError(),2)) //"Erro na criação do arquivo - ERRO Nº "
			Return
		Else
			aPlanArqs[nArq2Ger][2] := nHdl
		EndIf
	EndIf
Next

aAdd(aLancArqs,{cDir+"LANCTOS.TXT"	,0})
aAdd(aLancArqs,{cDir+"LANCTSDA.TXT"	,0})
For nArq2Ger := 1 to Len(aLancArqs)
	If Substr(cLanc,nArq2Ger,1) == "1"
		IF File(aLancArqs[nArq2Ger][1])
			IF !MsgYesNo( STR0013 + aLancArqs[nArq2Ger][1] + "?" , STR0014 ) //"Sobregravar "###"Arquivo já existe!"
				For nArq2Ger := 1 to Len(aPlanArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
					If aPlanArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
						fClose(aPlanArqs[nArq2Ger][2])
					EndIf
				Next
				For nArq2Ger := 1 to Len(aLancArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
					If aLancArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
						fClose(aLancArqs[nArq2Ger][2])
					EndIf
				Next
				Return
			Endif
		Endif
		nHdl := fCreate(aLancArqs[nArq2Ger][1])
		If nHdl == -1
			For nArq2Ger := 1 to Len(aPlanArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
				If aPlanArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
					fClose(aPlanArqs[nArq2Ger][2])
				EndIf
			Next
			For nArq2Ger := 1 to Len(aLancArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
				If aLancArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
					fClose(aLancArqs[nArq2Ger][2])
				EndIf
			Next
			ApMsgAlert(STR0015 + Str(fError(),2)) //"Erro na criação do arquivo - ERRO Nº "
			Return
		Else
			aLancArqs[nArq2Ger][2] := nHdl
		EndIf
	EndIf
Next

aAdd(aSaldArqs,{cDir+"SALDOS.TXT"	,0})
aAdd(aSaldArqs,{cDir+"SALDOSDA.TXT"	,0})
For nArq2Ger := 1 to Len(aSaldArqs)
	If Substr(cSald,nArq2Ger,1) == "1"
		IF File(aSaldArqs[nArq2Ger][1])
			IF !MsgYesNo( STR0013 + aSaldArqs[nArq2Ger][1] + "?" , STR0014 ) //"Sobregravar "###"Arquivo já existe!"
				For nArq2Ger := 1 to Len(aPlanArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
					If aPlanArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
						fClose(aPlanArqs[nArq2Ger][2])
					EndIf
				Next
				For nArq2Ger := 1 to Len(aLancArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
					If aLancArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
						fClose(aLancArqs[nArq2Ger][2])
					EndIf
				Next
				For nArq2Ger := 1 to Len(aSaldArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
					If aSaldArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
						fClose(aSaldArqs[nArq2Ger][2])
					EndIf
				Next
				Return
			Endif
		Endif
		nHdl := fCreate(aSaldArqs[nArq2Ger][1])
		If nHdl == -1
			For nArq2Ger := 1 to Len(aPlanArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
				If aPlanArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
					fClose(aPlanArqs[nArq2Ger][2])
				EndIf
			Next
			For nArq2Ger := 1 to Len(aLancArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
				If aLancArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
					fClose(aLancArqs[nArq2Ger][2])
				EndIf
			Next
			For nArq2Ger := 1 to Len(aSaldArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
				If aSaldArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
					fClose(aSaldArqs[nArq2Ger][2])
				EndIf
			Next
			ApMsgAlert(STR0015 + Str(fError(),2)) //"Erro na criação do arquivo - ERRO Nº "
			Return
		Else
			aSaldArqs[nArq2Ger][2] := nHdl
		EndIf
	EndIf
Next

If aSaldArqs[1][2] > 0 .or. aSaldArqs[2][2] > 0 .or. aPlanArqs[1][2] > 0 .or. aPlanArqs[2][2] > 0
	DbSelectArea("SI1")
	cFilSI1 := xFilial("SI1")
	dbSetOrder(1)												//// ORDENADO PELA CLASSE DA CONTA
	ProcRegua(RecCount())
	MsSeek(cFilSI1,.T.)										//// LOCALIZA A PRIMEIRA ANALITICA
	While SI1->(!Eof()) .and. SI1->I1_FILIAL == cFilSI1 
		IncProc(STR0017+ALLTRIM(SI1->I1_CODIGO))///"Gerando Plano/Saldos da conta: "

		/// GRAVA A CONTA SINTETICA NO PLANO DE CONTAS DO DIARIO GERAL (CADASTRO)
		If aPlanArqs[1][2] > 0 .and. SI1->I1_CLASSE == "S"
			cCampo := STRZERO(DAY(SI1->I1_DTEXIS),2)+STRZERO(MONTH(SI1->I1_DTEXIS),2)+STRZERO(YEAR(SI1->I1_DTEXIS),4)			/// DATA DE INICIO DE EXISTENCIA DA CONTA
			cCampo += "001"										/// CODIGO DA TABELA
			cCampo += PADR(SI1->I1_CODIGO,28)					/// CODIGO DA CONTA CONTABIL
			cCampo += PADR(SI1->I1_DESC,45)					/// DESCRICAO DA CONTA
			If aPlanArqs[1][2] > 0
				fWrite(aPlanArqs[1][2],cCampo+CRLF)	
			EndIf
		EndIf
        
        If SI1->I1_CLASSE <> "A"				/// CONTAS SINTETICAS VÃO SOMENTE NO ARQ. PLANO DE CONTAS DO DIARIO GERAL
        	SI1->(dbSkip())
        	Loop
        EndIf
        
		//// VALIDA PELAS DATA INICIAIS E FINAIS SE HOUVE MOVIMENTAÇÃO NO PERIODO
		nSaldoAnt := Saldo(SI1->I1_CODIGO,nPeriodI,1,nAnoI)
		nSaldoAtu := Saldo(SI1->I1_CODIGO,nPeriodF,1,nAnoF)
		nMovDeb := 0
		nMovCrd := 0
		For nPerATU	:= nPeriodI to nPeriodF
			nMovDeb += &("SI1->I1_DEBM"+ALLTRIM(STRZERO(nPerATU,2)))
			nMovCrd += &("SI1->I1_CRDM"+ALLTRIM(STRZERO(nPerATU,2)))
		Next         
		                
		If nSaldoATU == 0 .and. nMovDeb == 0 .and. nMovCrd == 0 	//// SE NÃO HOUVE MOVIMENTO E NÃO TEM SALDO NA CONTA
			dbSelectArea("SI1")
			SI1->(dbSkip())										/// PASSA PARA O PROXIMO
			Loop
		EndIf
        
		If aPlanArqs[1][2] > 0 .or. aPlanArqs[2][2] > 0
			/// SE TEM MOVIMENTO NO PERIODO GERA A CONTA CONTABIL (CADASTRO)
			cCampo := STRZERO(DAY(SI1->I1_DTEXIS),2)+STRZERO(MONTH(SI1->I1_DTEXIS),2)+STRZERO(YEAR(SI1->I1_DTEXIS),4)			/// DATA DE INICIO DE EXISTENCIA DA CONTA
			cCampo += "001"										/// CODIGO DA TABELA
			cCampo += PADR(SI1->I1_CODIGO,28)					/// CODIGO DA CONTA CONTABIL
			cCampo += PADR(SI1->I1_DESC,45)					/// DESCRICAO DA CONTA
			If aPlanArqs[1][2] > 0
				fWrite(aPlanArqs[1][2],cCampo+CRLF)	
			EndIf		
			If aPlanArqs[2][2] > 0
				fWrite(aPlanArqs[2][2],cCampo+CRLF)	
			EndIf		
		EndIf
	                                
		If aSaldArqs[1][2] > 0 .or. aSaldArqs[2][2] > 0 
			/// EFETUA O CALCULO DE SALDO MES A MES PARA A GERAÇÃO NO ARQUIVO DE SALDOS
			dDataFAtu	:= LastDay(dDTini)
			nAnoFAtu	:= Year(dDataFAtu)
			nMesFAtu	:= Month(dDataFAtu)
			nSaldoAnt	:= Saldo(SI1->I1_CODIGO,Month(dDtIni)-1,1)
			nPerATU		:= Month(dDtIni)
			If nPerATU == 1
				nSaldoAnt	:= SI1->I1_SALANT
			Else
				nSaldoAnt   := Saldo(SI1->I1_CODIGO,nPerATU-1,1,Year(dDtIni))
			EndIf
			nSaldoAtu   := 0
			For nPerATU := nPeriodI to nPeriodF
				dDataIAtu := FirstDay(dDataFAtu)

				nSaldoATU  := Saldo(SI1->I1_CODIGO,nPerATU,1,Year(dDataIAtu))
				nMovDeb := &("SI1->I1_DEBM"+ALLTRIM(STRZERO(nPerATU,2)))
				nMovCrd := &("SI1->I1_CRDM"+ALLTRIM(STRZERO(nPerATU,2)))
	            
				cCampo := STRZERO(DAY(dDataIAtu),2)+STRZERO(MONTH(dDataIAtu),2)+STRZERO(YEAR(dDataIAtu),4)				/// USA A DATA DO PARAMETRO
				cCampo += PADR(SI1->I1_CODIGO,28)					/// CODIGO DA CONTA CONTABIL
				
				cValor := STRZERO(ABS(nSaldoAnt),17,2)
				cValor := "0"+Left(cValor,14)+Right(cValor,2)				
				
				cCampo += cValor									/// SALDO INICIAL SEM SINAL E SEM VIRGULA 2 DECIMAIS
				If nSaldoAnt > 0									/// SINAL RELATIVO AO SALDO INICIAL
					cCampo += "C"
				Else
					cCampo += "D"		
				EndIf
				
				cValor := STRZERO(ABS(nMovDeb),17,2)
				cValor := "0"+Left(cValor,14)+Right(cValor,2)		
				cCampo += cValor									/// MOVIMENTO À DEBITO
		
				cValor := STRZERO(ABS(nMovCrd),17,2)
				cValor := "0"+Left(cValor,14)+Right(cValor,2)		
				cCampo += cValor									/// MOVIMENTO À CREDITO
				
				cValor := STRZERO(ABS(nSaldoATU),17,2)
				cValor := "0"+Left(cValor,14)+Right(cValor,2)		
				cCampo += cValor									/// SALDO FINAL SEM SINAL E SEM VIRGULA 2 DECIMAIS		
				
				If nSaldoAtu > 0									/// SINAL RELATIVO AO SALDO INICIAL
					cCampo += "C"
				Else
					cCampo += "D"		
				EndIf		                             
		
				If aSaldArqs[1][2] > 0
					fWrite(aSaldArqs[1][2],cCampo+CRLF)	
				EndIf		
				If aSaldArqs[2][2] > 0
					fWrite(aSaldArqs[2][2],cCampo+CRLF)	
				EndIf		
				
				/// INCREMENTA OS CONTADORES DE MES E ANO
				If nMesFAtu >= 12
					nMesFAtu := 1
					nAnoFAtu++
				Else
					nMesFAtu++
				EndIf		
				dDataFAtu := LASTDAY(CTOD("01/"+STRZERO(nMesFAtu,2)+"/"+STRZERO(nAnoFAtu,4)))
				nSaldoAnt := nSaldoAtu
			Next
		EndIf

	    dbSelectArea("SI1")    	    
		DbSkip()
	EndDo
	If aPlanArqs[1][2] > 0
		FClose(aPlanArqs[1][2])
		lGravou := .T.					/// Indica que houve gravação de arquivo (para mensagem de conclusao).
	EndIf
	If aPlanArqs[2][2] > 0
		FClose(aPlanArqs[1][2])
		lGravou := .T.					/// Indica que houve gravação de arquivo (para mensagem de conclusao).
	EndIf
	If aSaldArqs[1][2] > 0
		FClose(aSaldArqs[1][2])
		lGravou := .T.					/// Indica que houve gravação de arquivo (para mensagem de conclusao).
	EndIf
	If aSaldArqs[2][2] > 0
		FClose(aSaldArqs[2][2])
		lGravou := .T.					/// Indica que houve gravação de arquivo (para mensagem de conclusao).
	EndIf
EndIf

If aPlanArqs[5][2] > 0
	dbSelectArea("SI8")
	cFilSI8 := xFilial("SI8")
	dbSetOrder(1)
	ProcRegua(RecCount())
	MsSeek(cFilSI8,.T.)
	While SI8->(!Eof()) .and. SI8->I8_FILIAL = cFilSI8
		IncProc(STR0018+SI8->I8_COD)//"Gerando Historico Padrao: "
		cCampo := STRZERO(DAY(dDtIni),2)+STRZERO(MONTH(dDtIni),2)+STRZERO(YEAR(dDtIni),4)				/// USA A DATA DO PARAMETRO
		cCampo += "005"
		cCampo += PADR(SI8->I8_COD,28)
		cCampo += PADR(SI8->I8_DESC,45)
		If aPlanArqs[5][2] > 0
			fWrite(aPlanArqs[5][2],cCampo+CRLF)	
		EndIf		
		dbSkip()
	EndDo
	If aPlanArqs[5][2] > 0
		FClose(aPlanArqs[5][2])
		lGravou := .T.					/// Indica que houve gravação de arquivo (para mensagem de conclusao).
	EndIf
EndIf			
            
dbSelectArea("SI3")
cFilSI3 := xFilial("SI3")
If (aPlanArqs[3][2] > 0 .or. aPlanArqs[4][2] > 0 ) .and. nCusto <> 4
	dbSetOrder(1)
	ProcRegua(RecCount())
	dbSeek(cFilSI3,.T.)
	While SI3->(!Eof()) .and. SI3->I3_FILIAL == cFilSI3 
		IncProc(STR0019+SI3->I3_CUSTO)
		
		If (!Empty(SI3->I3_MOEDA) .AND. SI3->I3_MOEDA <> "1") .or. !Empty(SI3->I3_CONTA)
			SI3->(dbSkip())
			Loop
		EndIf
		
		cCampo := STRZERO(DAY(SI3->I3_DTEXIS),2)+STRZERO(MONTH(SI3->I3_DTEXIS),2)+STRZERO(YEAR(SI3->I3_DTEXIS),4)			/// DATA DE INICIO DE EXISTENCIA DA CONTA
		cCampo += "003"										/// CODIGO DA TABELA
		cCampo += PADR(SI3->I3_CUSTO,28)					/// CODIGO DA CONTA CONTABIL
		cCampo += PADR(SI3->I3_DESC,45)					/// DESCRICAO DA CONTA
		
		
		If nCusto == 3						/// SE FOR CLASS. C.CUSTO CONF. CADASTRO
			If SI3->I3_CSINCO $ " 0"
				If aPlanArqs[3][2] > 0
					fWrite(aPlanArqs[3][2],cCampo+CRLF)	
				EndIf		
			Else
				If aPlanArqs[4][2] > 0
					cCampo := Left(cCampo,8)+"004"+Right(cCampo,73)
					fWrite(aPlanArqs[4][2],cCampo+CRLF)	
				EndIf					
			EndIf		
		ElseIf nCusto == 1					/// SE FOR GERAR COMO C.CUSTO / PRODUCAO
			If aPlanArqs[3][2] > 0
				fWrite(aPlanArqs[3][2],cCampo+CRLF)	
			EndIf		
		ElseIf nCusto == 2 					/// SE FOR GERAR COMO C.DE DESPESAS
			If aPlanArqs[4][2] > 0
				cCampo := Left(cCampo,8)+"004"+Right(cCampo,73)
				fWrite(aPlanArqs[4][2],cCampo+CRLF)	
			EndIf		
		EndIf
	
		dbSelectArea("SI3")
		dbSkip()
	EndDo			

	If aPlanArqs[3][2] > 0
		FClose(aPlanArqs[3][2])
		lGravou := .T.					/// Indica que houve gravação de arquivo (para mensagem de conclusao).
	EndIf
	If aPlanArqs[4][2] > 0
		FClose(aPlanArqs[4][2])
		lGravou := .T.					/// Indica que houve gravação de arquivo (para mensagem de conclusao).
	EndIf
EndIf

If aLancArqs[1][2] > 0 .or. aLancArqs[2][2] > 0
	dbSelectArea("SI3")
	dbSetOrder(1)
	cFilSI2 := xFilial("SI2")
	dbSelectArea("SI2")
	dbSetOrder(3)
	MsSeek(cFilSI2+DTOS(dDtIni),.T.)
	dDataProc := SI2->I2_DATA
	ProcRegua(RecCount())
	IncProc(STR0020+DTOC(SI2->I2_DATA))
	While SI2->(!Eof()) .and. SI2->I2_FILIAL == cFilSI2 .and. SI2->I2_DATA <= dDtFim
		If dDataProc <> SI2->I2_DATA
			IncProc(STR0020+DTOC(SI2->I2_DATA))
			dDataProc := SI2->I2_DATA
		EndIf
		If SI2->I2_VALOR == 0 .or. !I2_DC$"DCX"
			SI2->(dbSkip())
			Loop
		EndIf		
		nPart := 2
		For nDC := 1 to nPart
			cCampo := STRZERO(DAY(SI2->I2_DATA),2)+STRZERO(MONTH(SI2->I2_DATA),2)+STRZERO(YEAR(SI2->I2_DATA),4)
			If SI2->I2_DC == "D"
				nDC := 1
				nPart := 1
			ElseIf SI2->I2_DC == "C"
				nDC := 2		
				nPart := 2
			EndIf
			
			If SI2->I2_DC $ "DX"
				If nDC == 1
					cCampo += PADR(SI2->I2_DEBITO,28)				/// CONTA DO LANCAMENTO (A DEBITO) PARTIDA SIMPLES DEVEDORA
					cCusto := SI2->I2_CCD
				Else
					cCampo += PADR(SI2->I2_CREDITO,28)				/// CONTA DO LANCAMENTO (A DEBITO) PARTIDA-DOBRADA (2ª LINHA)				
					cCusto := SI2->I2_CCC
				EndIf
			Else
				cCampo += PADR(SI2->I2_CREDITO,28)					/// CONTA DO LANCAMENTO (A CREDITO) PARTIDA SIMPLES CREDORA
				cCusto := SI2->I2_CCC
			EndIf
			cValor := STRZERO(ABS(SI2->I2_VALOR),17,2)
			cValor := "0"+Left(cValor,14)+Right(cValor,2)
			cCampo += cValor										/// VALOR DO MOVIMENTO SEM SINAL E SEM VIRGULA 2 DECIMAIS
			
			IF SI2->I2_DC $ "DX"
				If nDC == 1
					cCampo += "D"
					cCampo += PADR(SI2->I2_CREDITO,28)					/// CONTA DE CONTRA-PARTIDA (A CREDITO) PARTIDA SIMPLES DEVEDORA
				Else											
					cCampo += "C"
					cCampo += PADR(SI2->I2_DEBITO,28)					/// CONTA DE CONTRA-PARTIDA (A DEBITO) PARTIDA-DOBRADA (2ª LINHA)						
				EndIf
			Else
				cCampo += "C"		
				cCampo += PADR(SI2->I2_DEBITO,28)					/// CONTA DE CONTRA-PARTIDA (A DEBITO) - PARTIDA SIMPLES CREDORA
			EndIf
			cCampo += "   "										/// TIPO DE OPERAÇÃO (INDEFINIDO)
		    
			If nCusto == 3				/// Se deve gerar conforme a class. no cadastro.
				SI3->(MsSeek(cFilSI3+cCusto,.T.))
				If SI3->I3_CSINCO $ " 0"
					cCampo += PADR(cCusto,28)						/// CENTRO DE CUSTOS			
					cCampo += SPACE(28)								/// CENTRO DE DESPESAS
				Else
					cCampo += SPACE(28)								/// CENTRO DE CUSTOS
					cCampo += PADR(cCusto,28)						/// CENTRO DE DESPESAS
				EndIf
			ElseIf nCusto == 1			/// Se deve gerar como C.Custo/Producao
				cCampo += PADR(cCusto,28)						/// CENTRO DE CUSTOS
				cCampo += SPACE(28)									/// CENTRO DE DESPESAS
			ElseIf nCusto == 2			/// Se deve gerar como C.Despesas
				cCampo += SPACE(28)									/// CENTRO DE CUSTOS
				cCampo += PADR(cCusto,28)				/// CENTRO DE DESPESAS			
			Else
				cCampo += SPACE(56)						/// CENTRO DE CUSTOS e CENTRO DE DESPESAS EM BRANCO (NÃO GERA)
			EndIf
			
			cCampo += PADR(SI2->I2_HP,4)					/// CODIGO DO HISTORICO PADRAO
			cCampo += PADR(SI2->I2_HIST,45)					/// HISTORICO DO LANCAMENTO
			cCampo += PADR(SI2->I2_NUM,12)					/// CHAVE PARA IDENTIFICAR O LANCAMENTO	(LOTE+DOCUMENTO)	
			If aLancArqs[1][2] > 0
				fWrite(aLancArqs[1][2],cCampo+CRLF)	
			EndIf		
			If aLancArqs[2][2] > 0
				fWrite(aLancArqs[2][2],cCampo+CRLF)	
			EndIf		
			
			If nPart == 2 .and. nDC == 2
				Exit
			ElseIf nPart == 1 .and. nDC == 1
				Exit
			EndIf			
		Next
            
		dbSelectArea("SI2")
		dbSkip()
	EndDo

	If aLancArqs[1][2] > 0
		FClose(aLancArqs[1][2])
		lGravou := .T.					/// Indica que houve gravação de arquivo (para mensagem de conclusao).
	EndIf
	If aLancArqs[2][2] > 0
		FClose(aLancArqs[1][2])
		lGravou := .T.					/// Indica que houve gravação de arquivo (para mensagem de conclusao).
	EndIf
EndIf

For nArq2Ger := 1 to Len(aPlanArqs)									 /// RODA O ARRAY DOS ARQUIVOS DE CADASTRO
	If aPlanArqs[nArq2Ger][2] > 0 .and. File(aPlanArqs[nArq2Ger][1]) /// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
		fClose(aPlanArqs[nArq2Ger][2])								 /// SE AINDA ESTIVEREM ABERTOS
	EndIf
Next
For nArq2Ger := 1 to Len(aLancArqs)									///  RODA O ARRAY DOS ARQUIVOS DE LANCAMENTO
	If aLancArqs[nArq2Ger][2] > 0 .and. File(aLancArqs[nArq2Ger][1])/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
		fClose(aLancArqs[nArq2Ger][2])								/// SE AINDA ESTIVEREM ABERTOS
	EndIf
Next
For nArq2Ger := 1 to Len(aSaldArqs)									/// RODA O ARRAY DOS ARQUIVOS DE SALDO
	If aSaldArqs[nArq2Ger][2] > 0 .and. File(aPlanArqs[nArq2Ger][1])/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
		fClose(aSaldArqs[nArq2Ger][2])								/// SE AINDA ESTIVEREM ABERTOS
	EndIf
Next

If lGravou 
	MsgInfo(STR0022+CHR(13)+cDir)
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CON997Lay2³ Autor ³ Marcos S. Lobo        ³ Data ³ 22.10.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Process. geração dos arquivos SINCO Contabeis PORT COFIS	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CON997Lay2()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CONA997                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 1 dDtIni	 - Data Inicial para geração dos arquivos.		  ³±±
±±³          ³ 2 dDtFim	 - Data Final para geração dos arquivos.		  ³±±
±±³          ³ 3 cPlan	 - Geração dos cadastros (1=Gera / 2=Não Gera)	  ³±±
±±³          ³ 4 cLanc	 - Geração dos lancamentos  (1=Gera / 2=Não Gera) ³±±
±±³          ³ 5 cSald	 - Geração dos saldos  (1=Gera / 2=Não Gera)	  ³±±
±±³          ³ 6 cDir	 - Diretorio para a geração dos arquivosNenhum	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CON997Lay2(dDtIni,dDtFim,cPlan,cLanc,cSald,cDir,nCusto)

Local nHdl
Local nArq2Ger 		:= 1
Local nSaldo
Local aPlanArqs := {}
Local aLancArqs := {}
Local aSaldArqs := {}
Local nPart := 2
Local cFilSI2	:= ""
Local cFilSI1	:= ""
Local cFilSI3	:= ""
Local nTamCTDB	:= 0
Local nTamCTCR	:= 0
Local nTamSI1	:= 0

Local cValor	:= ""
Local nMovDeb	:= 0
Local nMovCrd	:= 0
Local lGravou 	:= .F.

Local cHistorico:= ""
Local nRecSI2	:= 0
Local nOrdSI2	:= 1
Local cKeySI2	:= ""
Local cEmpOri	:= ""
Local cFilOri	:= ""
Local cSeqLan	:= ""
Local nDC		:= 1
Local nPerATU	:= 1

Local nPeriodI	:= 1
Local nPeriodF	:= 1

Local nAnoI	 	:= 0
Local nAnoF	 	:= 0

Local nExerc1 	:= val(GetMv("MV_EXERC1"))

DEFAULT dDtIni	:= FirstDay(dDataBase)									/// Data Inicial para geração dos arquivos
DEFAULT dDtFim	:= LastDay(CTOD("01/12/"+STRZERO(YEAR(dDataBase),4)))	/// Data Final para geração dos arquivos
DEFAULT cPlan	:= "11111"												/// Flags para a geração dos cadastros
DEFAULT cLanc	:= "11"													/// Flags para a geração dos lancamentos
DEFAULT cSald	:= "11"													/// Flags para a geração dos saldos
DEFAULT cDir	:= ""													/// Diretorio para a geração dos arquivos
DEFAULT nCusto	:= 4													/// Tratamento para a coluna do C.Custo (DEFAULT NAO GERA)

nAnoI	 := Year(dDtIni)
nAnoF	 := Year(dDtFim)
nPeriodI := If(Year(dDtIni)>nExerc1,Month(dDtIni)+12,Month(dDtIni))
nPeriodF := If(Year(dDtFim)>nExerc1,Month(dDtFim)+12,Month(dDtFim))

cPlan := ALLTRIM(cPlan)
cLanc := ALLTRIM(cLanc)
cSald := ALLTRIM(cSald)

aAdd(aPlanArqs,{cDir+"CONTAS.TXT"	,0})
aAdd(aPlanArqs,{cDir+"CONTASDA.TXT"	,0})
aAdd(aPlanArqs,{cDir+"CCUSTOS.TXT"	,0})
aAdd(aPlanArqs,{cDir+"CDESPESA.TXT" ,0})

For nArq2Ger := 1 to Len(aPlanArqs)
	If Substr(cPlan,nArq2Ger,1) == "1"
		IF File(aPlanArqs[nArq2Ger][1])
			IF !MsgYesNo( STR0013 + aPlanArqs[nArq2Ger][1] + "?" , STR0014 ) //"Sobregravar "###"Arquivo já existe!"
				For nArq2Ger := 1 to Len(aPlanArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
					If aPlanArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
						fClose(aPlanArqs[nArq2Ger][2])
					EndIf
				Next
				Return
			Endif
		Endif
		nHdl := fCreate(aPlanArqs[nArq2Ger][1])
		If nHdl == -1
			For nArq2Ger := 1 to Len(aPlanArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
				If aPlanArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
					fClose(aPlanArqs[nArq2Ger][2])
				EndIf
			Next
			ApMsgAlert(STR0015 + Str(fError(),2)) //"Erro na criação do arquivo - ERRO Nº "
			Return
		Else
			aPlanArqs[nArq2Ger][2] := nHdl
		EndIf
	EndIf
Next

aAdd(aLancArqs,{cDir+"LANCTOS.TXT"	,0})
aAdd(aLancArqs,{cDir+"LANCTSDA.TXT"	,0})
For nArq2Ger := 1 to Len(aLancArqs)
	If Substr(cLanc,nArq2Ger,1) == "1"
		IF File(aLancArqs[nArq2Ger][1])
			IF !MsgYesNo( STR0013 + aLancArqs[nArq2Ger][1] + "?" , STR0014 ) //"Sobregravar "###"Arquivo já existe!"
				For nArq2Ger := 1 to Len(aPlanArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
					If aPlanArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
						fClose(aPlanArqs[nArq2Ger][2])
					EndIf
				Next
				For nArq2Ger := 1 to Len(aLancArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
					If aLancArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
						fClose(aLancArqs[nArq2Ger][2])
					EndIf
				Next
				Return
			Endif
		Endif
		nHdl := fCreate(aLancArqs[nArq2Ger][1])
		If nHdl == -1
			For nArq2Ger := 1 to Len(aPlanArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
				If aPlanArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
					fClose(aPlanArqs[nArq2Ger][2])
				EndIf
			Next
			For nArq2Ger := 1 to Len(aLancArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
				If aLancArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
					fClose(aLancArqs[nArq2Ger][2])
				EndIf
			Next
			ApMsgAlert(STR0015 + Str(fError(),2)) //"Erro na criação do arquivo - ERRO Nº "
			Return
		Else
			aLancArqs[nArq2Ger][2] := nHdl
		EndIf
	EndIf
Next

aAdd(aSaldArqs,{cDir+"SALDOS.TXT"	,0})
aAdd(aSaldArqs,{cDir+"SALDOSDA.TXT"	,0})
For nArq2Ger := 1 to Len(aSaldArqs)
	If Substr(cSald,nArq2Ger,1) == "1"
		IF File(aSaldArqs[nArq2Ger][1])
			IF !MsgYesNo( STR0013 + aSaldArqs[nArq2Ger][1] + "?" , STR0014 ) //"Sobregravar "###"Arquivo já existe!"
				For nArq2Ger := 1 to Len(aPlanArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
					If aPlanArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
						fClose(aPlanArqs[nArq2Ger][2])
					EndIf
				Next
				For nArq2Ger := 1 to Len(aLancArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
					If aLancArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
						fClose(aLancArqs[nArq2Ger][2])
					EndIf
				Next
				For nArq2Ger := 1 to Len(aSaldArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
					If aSaldArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
						fClose(aSaldArqs[nArq2Ger][2])
					EndIf
				Next
				Return
			Endif
		Endif
		nHdl := fCreate(aSaldArqs[nArq2Ger][1])
		If nHdl == -1
			For nArq2Ger := 1 to Len(aPlanArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
				If aPlanArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
					fClose(aPlanArqs[nArq2Ger][2])
				EndIf
			Next
			For nArq2Ger := 1 to Len(aLancArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
				If aLancArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
					fClose(aLancArqs[nArq2Ger][2])
				EndIf
			Next
			For nArq2Ger := 1 to Len(aSaldArqs)					/// SE CANCELAR A SOBREPOSICAO DOS ARQUIVOS
				If aSaldArqs[nArq2Ger][2] > 0					/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
					fClose(aSaldArqs[nArq2Ger][2])
				EndIf
			Next
			ApMsgAlert(STR0015 + Str(fError(),2)) //"Erro na criação do arquivo - ERRO Nº "
			Return
		Else
			aSaldArqs[nArq2Ger][2] := nHdl
		EndIf
	EndIf
Next

If aSaldArqs[1][2] > 0 .or. aSaldArqs[2][2] > 0 .or. aPlanArqs[1][2] > 0 .or. aPlanArqs[2][2] > 0
	DbSelectArea("SI1")
	cFilSI1 := xFilial("SI1")
	nTamSI1 := Len(SI1->I1_CODIGO)-1
	dbSetOrder(1)												//// ORDENADO PELA CLASSE DA CONTA
	ProcRegua(RecCount())
	MsSeek(cFilSI1,.T.)										//// LOCALIZA A PRIMEIRA ANALITICA
	While SI1->(!Eof()) .and. SI1->I1_FILIAL == cFilSI1 
		IncProc(STR0017+ALLTRIM(SI1->I1_CODIGO))///"Gerando Plano/Saldos da conta: "

		/// GRAVA A CONTA SINTETICA NO PLANO DE CONTAS DO DIARIO GERAL (CADASTRO)
		If aPlanArqs[1][2] > 0 .and. SI1->I1_CLASSE == "S"
			cCampo := STRZERO(DAY(SI1->I1_DTEXIS),2)+STRZERO(MONTH(SI1->I1_DTEXIS),2)+STRZERO(YEAR(SI1->I1_DTEXIS),4)			/// DATA DE INICIO DE EXISTENCIA DA CONTA
			cCampo += PADR(SI1->I1_CODIGO,28)					/// CODIGO DA CONTA CONTABIL
			cCampo += "S"										/// CLASSE DA CONTA (A=ANALITICA/S=SINTETICA)
			cCampo += PADR(SI1->I1_CTASUP,28)					/// CODIGO DA CONTA SUPERIOR
			cCampo += PADR(SI1->I1_DESC,45)					/// DESCRICAO DA CONTA
			If aPlanArqs[1][2] > 0
				fWrite(aPlanArqs[1][2],cCampo+CRLF)	
			EndIf
		EndIf
        
        If SI1->I1_CLASSE <> "A"				/// CONTAS SINTETICAS VÃO SOMENTE NO ARQ. PLANO DE CONTAS DO DIARIO GERAL
        	SI1->(dbSkip())
        	Loop
        EndIf
        
		//// VALIDA PELAS DATA INICIAIS E FINAIS SE HOUVE MOVIMENTAÇÃO NO PERIODO
		nSaldoAnt := Saldo(SI1->I1_CODIGO,nPeriodI,1,nAnoI)
		nSaldoAtu := Saldo(SI1->I1_CODIGO,nPeriodF,1,nAnoF)
		nMovDeb := 0
		nMovCrd := 0
		For nPerATU	:= nPeriodI to nPeriodF
			nMovDeb += &("SI1->I1_DEBM"+ALLTRIM(STRZERO(nPerATU,2)))
			nMovCrd += &("SI1->I1_CRDM"+ALLTRIM(STRZERO(nPerATU,2)))
		Next         
		                
		If nSaldoATU == 0 .and. nMovDeb == 0 .and. nMovCrd == 0 	//// SE NÃO HOUVE MOVIMENTO E NÃO TEM SALDO NA CONTA
			dbSelectArea("SI1")
			SI1->(dbSkip())										/// PASSA PARA O PROXIMO
			Loop
		EndIf

		If aPlanArqs[1][2] > 0 .or. aPlanArqs[2][2] > 0
			/// SE TEM MOVIMENTO NO PERIODO GERA A CONTA CONTABIL ANALITICA (CADASTRO)
			cCampo := STRZERO(DAY(SI1->I1_DTEXIS),2)+STRZERO(MONTH(SI1->I1_DTEXIS),2)+STRZERO(YEAR(SI1->I1_DTEXIS),4)			/// DATA DE INICIO DE EXISTENCIA DA CONTA
			cCampo += PADR(SI1->I1_CODIGO,28)					/// CODIGO DA CONTA CONTABIL
			cCampo += "A"										/// CLASSE DA CONTA (A=ANALITICA/S=SINTETICA)
			cCampo += PADR(SI1->I1_CTASUP,28)					/// CODIGO DA CONTA SUPERIOR
			cCampo += PADR(SI1->I1_DESC,45)					/// DESCRICAO DA CONTA
			If aPlanArqs[1][2] > 0
				fWrite(aPlanArqs[1][2],cCampo+CRLF)	
			EndIf		
			If aPlanArqs[2][2] > 0
				/// TRANSFORMA O CODIGO DA CONTA FORMADO POR 1º DIGITO DA CONTA + "0" + RESTANTE DA CONTA
				/// PARA PASSAR NA VALIDACAO DO PLANO DE CONTAS DO DIARIO AUXILIAR (NAO ACEITA CONTA TOTALIZADORA IGUAL A PROPRIA CONTA)
				cCampo := Left(cCampo,8)+Padr(Left(SI1->I1_CODIGO,1)+"0"+Right(SI1->I1_CODIGO,nTamSI1),28)+"A"+PADR(SI1->I1_CODIGO,28)+Right(cCampo,45)
				fWrite(aPlanArqs[2][2],cCampo+CRLF)
			EndIf		
		EndIf
	                                
		If aSaldArqs[1][2] > 0 .or. aSaldArqs[2][2] > 0 
			/// EFETUA O CALCULO DE SALDO MES A MES PARA A GERAÇÃO NO ARQUIVO DE SALDOS
			dDataFAtu	:= LastDay(dDTini)
			nAnoFAtu	:= Year(dDataFAtu)
			nMesFAtu	:= Month(dDataFAtu)

			nPerATU		:= Month(dDtIni)
			If nPerATU == 1
				nSaldoAnt	:= SI1->I1_SALANT
			Else
				nSaldoAnt   := Saldo(SI1->I1_CODIGO,nPerATU-1,1,Year(dDtIni))
			EndIf
			nSaldoAtu   := 0
			For nPerATU := nPeriodI to nPeriodF
				dDataIAtu := FirstDay(dDataFAtu)

				nSaldoATU  := Saldo(SI1->I1_CODIGO,nPerATU,1,Year(dDataIAtu))
				nMovDeb := &("SI1->I1_DEBM"+ALLTRIM(STRZERO(nPerATU,2)))
				nMovCrd := &("SI1->I1_CRDM"+ALLTRIM(STRZERO(nPerATU,2)))
           
				cCampo := STRZERO(DAY(dDataIAtu),2)+STRZERO(MONTH(dDataIAtu),2)+STRZERO(YEAR(dDataIAtu),4)				/// USA A DATA DO PARAMETRO
				cCampo += PADR(SI1->I1_CODIGO,28)					/// CODIGO DA CONTA CONTABIL
				cValor := STRZERO(ABS(nSaldoAnt),17,2)
				cValor := "0"+Left(cValor,14)+Right(cValor,2)
				cCampo += cValor									/// SALDO INICIAL SEM SINAL E SEM VIRGULA 2 DECIMAIS
				If nSaldoAnt > 0									/// SINAL RELATIVO AO SALDO INICIAL
					cCampo += "C"
				Else
					cCampo += "D"		
				EndIf
				cValor := STRZERO(ABS(nMovDeb),17,2)
				cValor := "0"+Left(cValor,14)+Right(cValor,2)		
				cCampo += cValor									/// MOVIMENTO À DEBITO
		
				cValor := STRZERO(ABS(nMovCrd),17,2)
				cValor := "0"+Left(cValor,14)+Right(cValor,2)		
				cCampo += cValor									/// MOVIMENTO À CREDITO
				
				cValor := STRZERO(ABS(nSaldoAtu),17,2)
				cValor := "0"+Left(cValor,14)+Right(cValor,2)		
				cCampo += cValor									/// SALDO FINAL SEM SINAL E SEM VIRGULA 2 DECIMAIS		
				If nSaldoAtu > 0									/// SINAL RELATIVO AO SALDO INICIAL
					cCampo += "C"
				Else
					cCampo += "D"		
				EndIf		                             
		             
				If aSaldArqs[1][2] > 0
					fWrite(aSaldArqs[1][2],cCampo+CRLF)	
				EndIf		
				If aSaldArqs[2][2] > 0
					/// TRANSFORMA O CODIGO DA CONTA FORMADO POR 1º DIGITO DA CONTA + "0" + RESTANTE DA CONTA
					/// PARA PASSAR NA VALIDACAO DO PLANO DE CONTAS DO DIARIO AUXILIAR (NAO ACEITA CONTA TOTALIZADORA IGUAL A PROPRIA CONTA)
					cCampo := Left(cCampo,8)+Padr(Left(SI1->I1_CODIGO,1)+"0"+Right(SI1->I1_CODIGO,nTamSI1),28)+Right(cCampo,70)
					fWrite(aSaldArqs[2][2],cCampo+CRLF)	
				EndIf		
				
				/// INCREMENTA OS CONTADORES DE MES E ANO
				If nMesFAtu >= 12
					nMesFAtu := 1
					nAnoFAtu++
				Else
					nMesFAtu++
				EndIf		
				dDataFAtu := LASTDAY(CTOD("01/"+STRZERO(nMesFAtu,2)+"/"+STRZERO(nAnoFAtu,4)))
				nSaldoAnt := nSaldoAtu
			Next
		EndIf

	    dbSelectArea("SI1")    	    
		DbSkip()
	EndDo
	If aPlanArqs[1][2] > 0
		FClose(aPlanArqs[1][2])
		lGravou := .T.					/// Indica que houve gravação de arquivo (para mensagem de conclusao).
	EndIf
	If aPlanArqs[2][2] > 0
		FClose(aPlanArqs[1][2])
		lGravou := .T.					/// Indica que houve gravação de arquivo (para mensagem de conclusao).
	EndIf
	If aSaldArqs[1][2] > 0
		FClose(aSaldArqs[1][2])
		lGravou := .T.					/// Indica que houve gravação de arquivo (para mensagem de conclusao).
	EndIf
	If aSaldArqs[2][2] > 0
		FClose(aSaldArqs[2][2])
		lGravou := .T.					/// Indica que houve gravação de arquivo (para mensagem de conclusao).
	EndIf
EndIf

dbSelectArea("SI3")
cFilSI3 := xFilial("SI3")
If (aPlanArqs[3][2] > 0 .or. aPlanArqs[4][2] > 0 ) .and. nCusto <> 4
	dbSetOrder(1)
	ProcRegua(RecCount())
	dbSeek(cFilSI3,.T.)
	While SI3->(!Eof()) .and. SI3->I3_FILIAL == cFilSI3 
		IncProc(STR0019+SI3->I3_CUSTO)

		If (!Empty(SI3->I3_MOEDA) .AND. SI3->I3_MOEDA <> "1") .or. !Empty(SI3->I3_CONTA)
			SI3->(dbSkip())
			Loop
		EndIf

		cCampo := STRZERO(DAY(SI3->I3_DTEXIS),2)+STRZERO(MONTH(SI3->I3_DTEXIS),2)+STRZERO(YEAR(SI3->I3_DTEXIS),4)			/// DATA DE INICIO DE EXISTENCIA DA CONTA
		cCampo += PADR(SI3->I3_CUSTO,28)					/// CODIGO DA CONTA CONTABIL
		cCampo += PADR(SI3->I3_DESC,45)					/// DESCRICAO DA CONTA
		
		If aPlanArqs[3][2] > 0
			fWrite(aPlanArqs[3][2],cCampo+CRLF)	
		EndIf		
		If aPlanArqs[4][2] > 0
			fWrite(aPlanArqs[4][2],cCampo+CRLF)	
		EndIf
	
		dbSelectArea("SI3")
		dbSkip()
	EndDo			
    
	If aPlanArqs[3][2] > 0
		FClose(aPlanArqs[3][2])
		lGravou := .T.					/// Indica que houve gravação de arquivo (para mensagem de conclusao).
	EndIf
	If aPlanArqs[4][2] > 0
		FClose(aPlanArqs[4][2])
		lGravou := .T.					/// Indica que houve gravação de arquivo (para mensagem de conclusao).
	EndIf
EndIf

If aLancArqs[1][2] > 0 .or. aLancArqs[2][2] > 0
	dbSelectArea("SI2")
	cFilSI2 := xFilial("SI2")
	nTamCTDB := Len(SI2->I2_DEBITO)-1
	nTamCTCR := Len(SI2->I2_CREDITO)-1
	dbSetOrder(3)
	MsSeek(cFilSI2+DTOS(dDtIni),.T.)
	dDataProc := SI2->I2_DATA
	ProcRegua(RecCount())
	IncProc(STR0020+DTOC(SI2->I2_DATA))
	While SI2->(!Eof()) .and. SI2->I2_FILIAL == cFilSI2 .and. SI2->I2_DATA <= dDtFim
		If dDataProc <> SI2->I2_DATA
			IncProc(STR0020+DTOC(SI2->I2_DATA))
			dDataProc := SI2->I2_DATA
		EndIf
		If SI2->I2_VALOR == 0 .or. !I2_DC$"DCX"
			SI2->(dbSkip())
			Loop
		EndIf		
		nPart := 2
		For nDC := 1 to nPart
			cCampo := STRZERO(DAY(SI2->I2_DATA),2)+STRZERO(MONTH(SI2->I2_DATA),2)+STRZERO(YEAR(SI2->I2_DATA),4)
			If SI2->I2_DC == "D"
				nDC := 1
				nPart := 1
			ElseIf SI2->I2_DC == "C"
				nDC := 2		
				nPart := 2
			EndIf
			
			cCampo2 := cCampo
			
			If SI2->I2_DC $ "DX"
				If nDC == 1
					cCampo	+= Padr(SI2->I2_DEBITO,28)
					cCampo2 += Padr(Left(SI2->I2_DEBITO,1)+"0"+Right(SI2->I2_DEBITO,nTamCTDB),28)	/// CONTA DO LANCAMENTO (A DEBITO) PARTIDA SIMPLES DEVEDORA												
					If nCusto <> 4
						cCampo += PADR(SI2->I2_CCD,28)					/// CENTRO DE CUSTOS/DESPESAS
						cCampo2 += PADR(SI2->I2_CCD,28)					/// CENTRO DE CUSTOS/DESPESAS
					Else
						cCampo += SPACE(28)								/// CASO NAO UTILIZE CENTRO DE CUSTO
						cCampo2 += SPACE(28)							/// CASO NAO UTILIZE CENTRO DE CUSTO
					EndIf
					//cCampo += Padr(Left(SI2->I2_CREDIT,1)+"0"+Right(SI2->I2_CREDIT,nTamCTCR),28)	/// CONTA DE CONTRA-PARTIDA (A CREDITO) PARTIDA SIMPLES DEVEDORA
					/// A VERSÃO 1.01 DO SINCO ESTA RECEBENDO A CONTRA PARTIDA COM A CONTA ORIGINAL DO PLANO DE CONTAS (NÃO DO AUXILIAR)
					cCampo += Padr(SI2->I2_CREDITO,28)
					cCampo2 += Padr(SI2->I2_CREDITO,28)
					cSinal	:= "D"
				Else
					cCampo += Padr(SI2->I2_CREDITO,28)
					cCampo2 += Padr(Left(SI2->I2_CREDITO,1)+"0"+Right(SI2->I2_CREDITO,nTamCTCR),28)	/// CONTA DO LANCAMENTO (A DEBITO) PARTIDA-DOBRADA (2ª LINHA)				
					If nCusto <> 4
						cCampo += PADR(SI2->I2_CCC,28)					/// CENTRO DE CUSTOS/DESPESAS
						cCampo2 += PADR(SI2->I2_CCC,28)				/// CENTRO DE CUSTOS/DESPESAS
					Else
						cCampo += SPACE(28)								/// CASO NAO UTILIZE CENTRO DE CUSTO
						cCampo2 += SPACE(28)							/// CASO NAO UTILIZE CENTRO DE CUSTO
					EndIf
					//cCampo += Padr(Left(SI2->I2_DEBITO,1)+"0"+Right(SI2->I2_DEBITO,nTamCTDB),28)/// CONTA DE CONTRA-PARTIDA (A DEBITO) PARTIDA-DOBRADA (2ª LINHA)						
					/// A VERSÃO 1.01 DO SINCO ESTA RECEBENDO A CONTRA PARTIDA COM A CONTA ORIGINAL DO PLANO DE CONTAS (NÃO DO AUXILIAR)
					cCampo += Padr(SI2->I2_DEBITO,28)
					cCampo2 += Padr(SI2->I2_DEBITO,28)					
					cSinal	:= "C"
				EndIf
			Else
				cCampo += Padr(SI2->I2_CREDITO,28)
				cCampo2 += Padr(Left(SI2->I2_CREDITO,1)+"0"+Right(SI2->I2_CREDITO,nTamCTCR),28)	/// CONTA DO LANCAMENTO (A CREDITO) PARTIDA SIMPLES CREDORA
				If nCusto <> 4
					cCampo += PADR(SI2->I2_CCC,28)					/// CENTRO DE CUSTOS/DESPESAS
					cCampo2 += PADR(SI2->I2_CCC,28)				/// CENTRO DE CUSTOS/DESPESAS
				Else
					cCampo += SPACE(28)								/// CASO NAO UTILIZE CENTRO DE CUSTO
					cCampo2 += SPACE(28)							/// CASO NAO UTILIZE CENTRO DE CUSTO
				EndIf
				//cCampo += Padr(Left(SI2->I2_DEBITO,1)+"0"+Right(SI2->I2_DEBITO,nTamCTDB),28)	/// CONTA DE CONTRA-PARTIDA (A DEBITO) - PARTIDA SIMPLES CREDORA
				/// A VERSÃO 1.01 DO SINCO ESTA RECEBENDO A CONTRA PARTIDA COM A CONTA ORIGINAL DO PLANO DE CONTAS (NÃO DO AUXILIAR)
				cCampo += Padr(SI2->I2_DEBITO,28)
				cCampo2 += Padr(SI2->I2_DEBITO,28)
				cSinal	:= "C"
			EndIf
	
			cValor := STRZERO(ABS(SI2->I2_VALOR),17,2)
			cValor := "0"+Left(cValor,14)+Right(cValor,2)
			cCampo += cValor										/// VALOR DO MOVIMENTO SEM SINAL E SEM VIRGULA 2 DECIMAIS
			cCampo2 += cValor										/// VALOR DO MOVIMENTO SEM SINAL E SEM VIRGULA 2 DECIMAIS
			
			cCampo += cSinal										/// SINAL DO LANCAMENTO (D=Debito/C=Credito)
			cCampo2 += cSinal										/// SINAL DO LANCAMENTO (D=Debito/C=Credito)
			
			cCampo += PADR(SI2->I2_NUM,12)				/// NUMERO DE ARQUIVAMENTO (DOC LASTREADOR OPERACAO)
			cCampo2 += PADR(SI2->I2_NUM,12)				/// NUMERO DE ARQUIVAMENTO (DOC LASTREADOR OPERACAO)			

			cCampo += PADR(SI2->I2_NUM,12)				/// CHAVE PARA IDENTIFICAR O LANCAMENTO	(LOTE+DOCUMENTO)
			cCampo2 += PADR(SI2->I2_NUM,12)				/// CHAVE PARA IDENTIFICAR O LANCAMENTO	(LOTE+DOCUMENTO)
			
			cHistorico 	:= SI2->I2_HIST
			
			//// BUSCA LANCAMENTOS DE COMPLEMENTO DE HISTORICO
			nRecSI2	:= SI2->(Recno())
			nOrdSI2 := SI2->(IndexOrd())

			cKeySI2	:= cFilSI2+SI2->(DTOS(I2_DATA)+I2_NUM)			
			cEmpOri := SI2->I2_EMPORIG 
			cFilOri := SI2->I2_FILORIG
			dbSelectArea("SI2")
			dbSkip()	
			While SI2->(!Eof()) .and. SI2->(I2_FILIAL+DTOS(I2_DATA)+I2_NUM) == cKeySI2
				IF SI2->I2_DC <> "-" .or. SI2->I2_EMPORIG <> cEmpOri .or. SI2->I2_FILORIG <> cFilOri
		 			SI2->(dbSkip())
		 			Loop    	
		 	    ElseIf SI2->I2_DC $ 'DCX'
		 	    	Exit
		 	    EndIf
				cHistorico += SI2->I2_HIST
				SI2->(dbSkip())
			EndDo     
			dbSelectArea("SI2")
			dbSetOrder(3)
			MsGoTo(nRecSI2)
				
			cCampo += PADR(cHistorico,150)						/// HISTORICO DO LANCAMENTO			
			cCampo2 += PADR(cHistorico,150)						/// HISTORICO DO LANCAMENTO			
			
			If aLancArqs[1][2] > 0
				fWrite(aLancArqs[1][2],cCampo+CRLF)	
			EndIf		
			If aLancArqs[2][2] > 0
				fWrite(aLancArqs[2][2],cCampo2+CRLF)	
			EndIf		
			
			If nPart == 2 .and. nDC == 2
				Exit
			ElseIf nPart == 1 .and. nDC == 1
				Exit
			EndIf			
		Next
        
		dbSelectArea("SI2")
		dbSkip()
	EndDo
	
	If aLancArqs[1][2] > 0
		FClose(aLancArqs[1][2])
		lGravou := .T.					/// Indica que houve gravação de arquivo (para mensagem de conclusao).
	EndIf
	If aLancArqs[2][2] > 0
		FClose(aLancArqs[1][2])
		lGravou := .T.					/// Indica que houve gravação de arquivo (para mensagem de conclusao).
	EndIf
EndIf

For nArq2Ger := 1 to Len(aPlanArqs)									 /// RODA O ARRAY DOS ARQUIVOS DE CADASTRO
	If aPlanArqs[nArq2Ger][2] > 0 .and. File(aPlanArqs[nArq2Ger][1]) /// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
		fClose(aPlanArqs[nArq2Ger][2])								 /// SE AINDA ESTIVEREM ABERTOS
	EndIf
Next
For nArq2Ger := 1 to Len(aLancArqs)									///  RODA O ARRAY DOS ARQUIVOS DE LANCAMENTO
	If aLancArqs[nArq2Ger][2] > 0 .and. File(aLancArqs[nArq2Ger][1])/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
		fClose(aLancArqs[nArq2Ger][2])								/// SE AINDA ESTIVEREM ABERTOS
	EndIf
Next
For nArq2Ger := 1 to Len(aSaldArqs)									/// RODA O ARRAY DOS ARQUIVOS DE SALDO
	If aSaldArqs[nArq2Ger][2] > 0 .and. File(aPlanArqs[nArq2Ger][1])/// FECHA OS ARQUIVOS ABERTOS ANTERIORMENTE
		fClose(aSaldArqs[nArq2Ger][2])								/// SE AINDA ESTIVEREM ABERTOS
	EndIf
Next

If lGravou 
	MsgInfo(STR0022+CHR(13)+cDir)
EndIf

Return Nil
