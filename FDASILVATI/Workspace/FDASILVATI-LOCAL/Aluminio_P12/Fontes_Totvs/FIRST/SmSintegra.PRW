#Include "Protheus.ch" 
#Include "Sdic.ch" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SmSintegra³Autor ³ Rafael O. de Almeida  ³ Data ³ 08.02.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Sintegra.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Fiscal.                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SmSintegra()
Local	aAreaOld	:= GetArea()
Local	cNomPerg	:= "SINTEGRA"
Local	aParam		:= {}
Local	aVit		:= {}
Local  oReader
Local	cLinha		:= ""
Local	nX			:= 0
Local  nLine		:= 0
Local  cDirVitrine  := Alltrim(SuperGetMV("MV_SINTVIT"))
Private aCadFil	:= FWFilManut( cFilAnt )								// Array com dados da filial.
Private cFilEst	:= aCadFil[3][1][8]									// Estado
Private dDatIni	:= StoD("")
Private dDatFin	:= StoD("")
Private nFinali	:= 1
Private nTipDoc	:= 3
Private cFilIni	:= CriaVar("SD2","D2_FILIAL")
Private cFilFin	:= CriaVar("SD2","D2_FILIAL")
Private cDocIni	:= CriaVar("SD2","D2_DOC")
Private cDocFin	:= CriaVar("SD2","D2_DOC")
Private cSerIni	:= CriaVar("SD2","D2_SERIE")
Private cSerFin	:= CriaVar("SD2","D2_SERIE")
Private nIventa	:= 2
Private dDatFec	:= StoD("")
Private cNomArq	:= Space(20)
Private cDirArq	:= Space(80)
Private cArquivo50	:= ""
Private cArquivo51	:= ""
Private cArquivo53	:= ""
Private cArquivo54	:= ""
Private cArquivo70	:= ""
Private cArquivo71	:= ""   
Private cArquivo74	:= ""
Private cArquivo75	:= ""   
Private cArquivo76	:= ""   
Private cArquivo77	:= ""   
Private cArquivo91	:= ""
Private cArquivo92	:= ""
Private cArquivo93	:= ""
Private aStr881040	:= {}
Private cStr881040 	:= ""
Private nVitIni		:= 2
Private nLayoutPE   := 2

Static a60				:= {}
Static a75				:= {}
Static a90				:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega valores default para a tela de parametros             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aParam,{1,"Data Inicial:"			,dDatIni,""	 ,,"",,60,.T.})
aadd(aParam,{1,"Data Final:"			,dDatFin,""	 ,,"",,60,.T.})
aadd(aParam,{3,"Finalidade:"			,nFinali,{"Normal","Retif. Total","Retif. Adtv","Desfazimento"},60,,.F.})
aadd(aParam,{3,"Notas Fiscais:"			,nTipDoc,{"Entrada","Saída","Ambas"},60,,.F.})
aadd(aParam,{1,"Filial Inicial:"		,cFilIni,"@!",,"",,60,.F.})
aadd(aParam,{1,"Filial Final:"			,cFilFin,"@!",,"",,60,.F.})
aadd(aParam,{1,"NF Inicial:"			,cDocIni,"@!",,"",,60,.F.})
aadd(aParam,{1,"NF Final:"				,cDocFin,"@!",,"",,60,.F.})
aadd(aParam,{1,"Serie Inicial:"			,cSerIni,"@!",,"",,60,.F.})
aadd(aParam,{1,"Serie Final:"			,cSerFin,"@!",,"",,60,.F.})
aadd(aParam,{3,"Inventário:"			,nIventa,{"Sim","Não"},60,,.F.}) 
aadd(aParam,{1,"Data Fechamento:"		,dDatFec,""	 ,,"",,60,.T.})
aadd(aParam,{1,"Nome do arquivo:"		,cNomArq,"@!",,"",,60,.T.})
aadd(aParam,{6,"Diretório de destino"	,cDirArq,"@!",".T.",".T.",80,.T.,"*.*|*.*","Selecione o diretorio",0,"C:\",.T.,GETF_RETDIRECTORY,.T.})  
aadd(aParam,{3,"Export. Vitrine SPED:"  ,nVitIni,{"Sim","Não"},60,,.F.})
aadd(aParam,{3,"Layout SEF I para PE:"  ,nLayoutPE,{"Sim","Não"},60,,.F.})

aParam[01][03] := ParamLoad(cNomPerg,aParam,01,aParam[01][03]) 
aParam[02][03] := ParamLoad(cNomPerg,aParam,02,aParam[02][03])
aParam[03][03] := ParamLoad(cNomPerg,aParam,03,aParam[03][03])
aParam[04][03] := ParamLoad(cNomPerg,aParam,04,aParam[04][03])
aParam[05][03] := ParamLoad(cNomPerg,aParam,05,aParam[05][03])
aParam[06][03] := ParamLoad(cNomPerg,aParam,06,aParam[06][03])
aParam[07][03] := ParamLoad(cNomPerg,aParam,07,aParam[07][03])
aParam[08][03] := ParamLoad(cNomPerg,aParam,08,aParam[08][03]) 
aParam[09][03] := ParamLoad(cNomPerg,aParam,09,aParam[09][03])
aParam[10][03] := ParamLoad(cNomPerg,aParam,10,aParam[10][03])
aParam[11][03] := ParamLoad(cNomPerg,aParam,11,aParam[11][03])
aParam[12][03] := ParamLoad(cNomPerg,aParam,12,aParam[12][03])
aParam[13][03] := ParamLoad(cNomPerg,aParam,13,aParam[13][03])
aParam[14][03] := ParamLoad(cNomPerg,aParam,14,aParam[14][03])
aParam[15][03] := ParamLoad(cNomPerg,aParam,15,aParam[15][03])
aParam[16][03] := ParamLoad(cNomPerg,aParam,16,aParam[16][03])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a tela de parametros                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !ParamBox(aParam," Parâmetros " + IIf(nLayoutPE == 1 .And. cFilEst == "PE","SEF","SINTEGRA"),,,,,,,,cNomPerg,.T.,.T.)
	Return Nil
EndIf                                          

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva os parametros.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ParamSave(cNomPerg,aParam,"1")      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transfere os valores escolhidos nos paramentros para as       ³
//³variaveis usadas no programa.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dDatIni := ParamLoad(cNomPerg,aParam,01,aParam[01][03]) 
dDatFin := ParamLoad(cNomPerg,aParam,02,aParam[02][03])
nFinali := ParamLoad(cNomPerg,aParam,03,aParam[03][03])
nTipDoc := ParamLoad(cNomPerg,aParam,04,aParam[04][03])
cFilIni := ParamLoad(cNomPerg,aParam,05,aParam[05][03])
cFilFin := ParamLoad(cNomPerg,aParam,06,aParam[06][03])
cDocIni := ParamLoad(cNomPerg,aParam,07,aParam[07][03])
cDocFin := ParamLoad(cNomPerg,aParam,08,aParam[08][03]) 
cSerIni := ParamLoad(cNomPerg,aParam,09,aParam[09][03])
cSerFin := ParamLoad(cNomPerg,aParam,10,aParam[10][03])
nIventa := ParamLoad(cNomPerg,aParam,11,aParam[11][03])
dDatFec := ParamLoad(cNomPerg,aParam,12,aParam[12][03])
cNomArq := ParamLoad(cNomPerg,aParam,13,aParam[13][03])
cDirArq := ParamLoad(cNomPerg,aParam,14,aParam[14][03])
nVitIni	:= ParamLoad(cNomPerg,aParam,15,aParam[15][03])
nLayoutPE := ParamLoad(cNomPerg,aParam,16,aParam[16][03])

If Day(dDatFin) != Day(LastDay(dDatFin))
	Aviso("Atenção","Não é possível gerar movimentos parciais. Informe o último dia do mês " +;
		 StrZero(Month(dDatFin),2),{"Ok"})	
	Return Nil
Endif

If !(EMPTY(cDirVitrine))
	If RIGHT(cDirVitrine,1) != "\"
		cDirVitrine := cDirVitrine + "\"
	EndIF
	aVit := SINTEGRAList()
	aVit := ShowSet(aVit, {"Arquivo"}, "Seleção de Arquivos", 1)
	For nX := 1 TO LEN(aVit)
		oReader := BufferedReader():New(aVit[nX][1])
		While !oReader:EndOfStream()
			nLine++
			cLinha := oReader:ReadLine()
			If nLine == 1 .AND. LEFT(cLinha,2) == "10"
				If cgc(substr(cLinha,3,14)) .AND. ((substr(cLinha,3,14) == JustChars(AllTrim(FWFilManut( cFilAnt )[3][1][4]), "0123456789")) .OR. ;
					MsgYesNo("O arquivo: " + aVit[nX][1] + " possui o CNPJ: " + substr(cLinha,3,14) + " e a empresa corrente possui o CNPJ: " + JustChars(AllTrim(FWFilManut( cFilAnt )[3][1][4]), "0123456789") +;
								". Importar mesmo assim?"))
					If SUBSTR(cLinha,108,8) < DTOS(dDatIni)
						SmHELP(2, "DATARQ", "A data inicial do arquivo: " + aVit[nX][1] + " é menor que a data inicial (" + DTOC(dDatIni) + ") informada nos parâmetros",;
						 "O campo de data está preenchido no registro 10, na primeira linha. A data incial do arquivo é: " + SUBSTR(cLinha,114,2) + "/" + SUBSTR(cLinha,112,2) + "/" + SUBSTR(cLinha,108,4))
						 Exit
					ElseIF SUBSTR(cLinha,116,8) > DTOS(dDatFin)
						SmHELP(2, "DATARQ", "A data final do arquivo: " + aVit[nX][1] + " é maior que a data final (" + DTOC(dDatFin)  + ") informada nos parâmetros",;
						 "O campo de data está preenchido no registro 10, na primeira linha. A data final do arquivo é: " + SUBSTR(cLinha,122,2) + "/" + SUBSTR(cLinha,120,2) + "/" + SUBSTR(cLinha,116,4))
						 Exit
					EndIf
				Else
					SmHELP(2, "CGCARQ", "O CNPJ do arquivo não pode ser validado",;
					 "Verifique se o CNPJ correto está preenchido na primeira linha (registro 10) do arquivo: " + aVit[nX][1])
					 Exit
				EndIf
			ElseIf nLine == 1
				SmHELP(2, "CGCARQ", "O CNPJ do arquivo não pode ser validado",;
				 "Verifique se o CNPJ correto está preenchido na primeira linha (registro 10) do arquivo: " + aVit[nX][1])
				 Exit
			Else
				If LEFT(cLinha,2) == "60"
					AADD(a60 , cLinha)
				ElseIf LEFT(cLinha,2) == "75"
					AADD(a75 , cLinha)
				ElseIf LEFT(cLinha,2) == "90"
					AADD(a90 , cLinha)
				EndIf
			EndIf
		End
		oReader:Close()
		nLine := 0
	Next
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria os arquivos temporários.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({|lEnd|FStruTmp()})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega os arquivos temporários.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({|lEnd|FLoadTmp()})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o arquivo sintegra.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({|lEnd|FSintegra()})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apaga os arquivos temporários.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({|lEnd|FDelTmp()})
MsgInfo("Arquivo sintegra gerado.")
RestArea(aAreaOld)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FStruTmp ³Autor ³ Rafael O. de Almeida   ³ Data ³ 09.02.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria Estrutura dos arquivos temporários para montagem do     ³±±
±±³          ³ SINTEGRA.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmSintegra                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                       
Static Function FStruTmp()
Local	aStru		:= {}  

ProcRegua(6)
IncProc("Criando arquivos temporários...")          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do registro 50 do SINTEGRA.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStru := {}
Aadd(aStru,{"T50_FILIAL","C",04,0})// Filial
Aadd(aStru,{"T50_NUMDOC","C",06,0})// Número da NF
Aadd(aStru,{"T50_SERIE" ,"C",03,0})// Série da NF
Aadd(aStru,{"T50_TIPONF","C",01,0})// Entrada ou saída
Aadd(aStru,{"T50_ALQICM","N",05,2})// Alíquota de ICMS
Aadd(aStru,{"T50_CFOP"  ,"C",04,0})// CFOP
Aadd(aStru,{"T50_PESSOA","C",06,0})// Pessoa
Aadd(aStru,{"T50_REGIST","C",02,0})// Tipo do Registro
Aadd(aStru,{"T50_CODCGC","C",14,0})// CNPJ/CPF
Aadd(aStru,{"T50_CODIE" ,"C",14,0})// Inscrição Estadual
Aadd(aStru,{"T50_DATEMI","C",08,0})// Data de Emissão na saída ou de recebimento na entrada
Aadd(aStru,{"T50_NOMEST","C",02,0})// UF
Aadd(aStru,{"T50_MODELO","C",02,0})// Código do modelo da NF
Aadd(aStru,{"T50_EMITEN","C",01,0})// Emitente da Nota - P = Próprio/ T = Terceiros
Aadd(aStru,{"T50_VALTOT","N",13,2})// Valor Total
Aadd(aStru,{"T50_BCICMS","N",13,2})// Base de Cálculo de ICMS
Aadd(aStru,{"T50_VALICM","N",13,2})// Montante do imposto
Aadd(aStru,{"T50_ISENTA","N",13,2})// Valor amparado por isenção ou não incidência
Aadd(aStru,{"T50_OUTRAS","N",13,2})// Valor que não confira crédito ou débito de ICMS
Aadd(aStru,{"T50_SITUAC","C",01,0})// Situação da Nota Fiscal
Aadd(aStru,{"T50_RAZAO", "C",35,0})// Razao Social da Empresa
Aadd(aStru,{"T50_TIPO",  "C",35,0})// Tpo do Cliente 1 = Cliente 2= Fornecedor 3 = Ambos
Aadd(aStru,{"T50_NOMEP", "C",100,0})//Nome do participante
Aadd(aStru,{"T50_NUMNF"	,"C",09,0})//Numero da NF com 9 digitos
Aadd(aStru,{"T50_CHVNFE"	,"C",44,0})//Numero da NF com 9 digitos
Aadd(aStru,{"T50_NUMDI"	,"C",10,0})//Número do Documento Importação (DI)
Aadd(aStru,{"T50_CODDI"	,"C",01,0})//Codigo DI - 1 = Declaração Importação, 2 = Declaração Simplificada
Aadd(aStru,{"T50_VALPIS"	,"N",16,2})//Valor pago de PIS na Importação
Aadd(aStru,{"T50_VALCOF"	,"N",16,2})//Valor pago de COFINS na Importação
Aadd(aStru,{"T50_ACDRAW"	,"C",20,0})//Número do Ato Concessório do regime de Drawback

cArquivo50  := CriaTrab(aStru,.T.)
DbUseArea(.T.,,cArquivo50,"T50",.F.,.F.)
IndRegua("T50","T501","T50_FILIAL+T50_DATEMI+T50_NUMDOC+T50_SERIE+T50_TIPONF+Str(T50_ALQICM,5,2)+T50_CFOP+T50_PESSOA",,,OemToAnsi("Indexando Arquivo..."))
dbClearIndex()
dbSetIndex("T501"+OrdBagExt())

IncProc("Criando arquivos temporários...")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do registro 51 do SINTEGRA.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStru := {}                                       
Aadd(aStru,{"T51_FILIAL","C",04,0})// Filial
Aadd(aStru,{"T51_NUMDOC","C",06,0})// Número da NF
Aadd(aStru,{"T51_SERIE" ,"C",03,0})// Série da NF
Aadd(aStru,{"T51_TIPONF","C",01,0})// Entrada ou Saída
Aadd(aStru,{"T51_CFOP"  ,"C",04,0})// CFOP       
Aadd(aStru,{"T51_PESSOA","C",06,0})// Pessoa
Aadd(aStru,{"T51_REGIST","C",02,0})// Tipo do Registro
Aadd(aStru,{"T51_CODCGC","C",14,0})// CNPJ/CPF
Aadd(aStru,{"T51_CODIE" ,"C",14,0})// Inscrição Estadual
Aadd(aStru,{"T51_DATEMI","C",08,0})// Data de Emissão na saída ou de recebimento na entrada
Aadd(aStru,{"T51_NOMEST","C",02,0})// UF
Aadd(aStru,{"T51_VALTOT","N",13,2})// Valor total da nota
Aadd(aStru,{"T51_VALIPI","N",13,2})// Valor do IPI
Aadd(aStru,{"T51_ISENTA","N",13,2})// Valor amparado por isenção ou não incidência
Aadd(aStru,{"T51_OUTRAS","N",13,2})// Valor que não confira crédito ou débito de IPI
Aadd(aStru,{"T51_SITUAC","C",01,0})// Situação da Nota Fiscal
Aadd(aStru,{"T51_NUMNF"	,"C",09,0})//Numero da NF com 9 digitos

cArquivo51  := CriaTrab(aStru,.T.)
DbUseArea(.T.,,cArquivo51,"T51",.F.,.F.)
IndRegua("T51","T511","T51_FILIAL+T51_DATEMI+T51_NUMDOC+T51_SERIE+T51_TIPONF+T51_CFOP+T51_PESSOA",,,OemToAnsi("Indexando Arquivo..."))
dbClearIndex()
dbSetIndex("T511"+OrdBagExt())

IncProc("Criando arquivos temporários...")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do registro 53 do SINTEGRA.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStru := {}     
Aadd(aStru,{"T53_FILIAL","C",04,0})// Filial
Aadd(aStru,{"T53_NUMDOC","C",06,0})// Número da NF
Aadd(aStru,{"T53_SERIE" ,"C",03,0})// Série da NF
Aadd(aStru,{"T53_TIPONF","C",01,0})// Entrada ou Saída
Aadd(aStru,{"T53_CFOP"  ,"C",04,0})// CFOP       
Aadd(aStru,{"T53_PESSOA","C",03,0})// Pessoa     
Aadd(aStru,{"T53_REGIST","C",02,0})// Tipo do Registro
Aadd(aStru,{"T53_CODCGC","C",14,0})// CNPJ/CPF
Aadd(aStru,{"T53_CODIE" ,"C",14,0})// Inscrição Estadual
Aadd(aStru,{"T53_DATEMI","C",08,0})// Data de Emissão na saída ou de recebimento na entrada
Aadd(aStru,{"T53_NOMEST","C",02,0})// UF
Aadd(aStru,{"T53_MODELO","C",02,0})// Código do modelo da NF
Aadd(aStru,{"T53_EMITEN","C",01,0})// Emitente da Nota - P = Próprio/ T = Terceiros
Aadd(aStru,{"T53_BCICMS","N",13,2})// Base de Cálculo de ICMS
Aadd(aStru,{"T53_RETIDO","N",13,2})// ICMS Retido pelo substituto
Aadd(aStru,{"T53_DESPES","N",13,2})// Soma das despesas acessorias (frete,seguro e outras)
Aadd(aStru,{"T53_SITUAC","C",01,0})// Situação da Nota Fiscal
Aadd(aStru,{"T53_ANTECI","C",01,0})// Código da antecipação
Aadd(aStru,{"T53_NUMNF"	,"C",09,0})//Numero da NF com 9 digitos

cArquivo53  := CriaTrab(aStru,.T.)
DbUseArea(.T.,,cArquivo53,"T53",.F.,.F.)
IndRegua("T53","T531","T53_FILIAL+T53_DATEMI+T53_NUMDOC+T53_SERIE+T53_TIPONF+T53_CFOP+T53_PESSOA",,,OemToAnsi("Indexando Arquivo..."))
dbClearIndex()
dbSetIndex("T531"+OrdBagExt())
                                          
IncProc("Criando arquivos temporários...")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do registro 54 do SINTEGRA.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStru := {}     
Aadd(aStru,{"T54_FILIAL","C",04,0})// Filial
Aadd(aStru,{"T54_REGIST","C",02,0})// Tipo do Registro
Aadd(aStru,{"T54_CODCGC","C",14,0})// CNPJ/CPF
Aadd(aStru,{"T54_MODELO","C",02,0})// Código do modelo da NF
Aadd(aStru,{"T54_SERIE" ,"C",03,0})// Série da NF
Aadd(aStru,{"T54_NUMDOC","C",06,0})// Número da NF
Aadd(aStru,{"T54_CFOP"  ,"C",04,0})// CFOP            
Aadd(aStru,{"T54_NUITEM","C",03,0})// Número de ordem do item na nota fiscal
Aadd(aStru,{"T54_PRODUT","C",14,0})// Código do produto (14 Dígitos)
Aadd(aStru,{"T54_QUANTI","N",11,2})// Quantidade
Aadd(aStru,{"T54_VALPRO","N",12,2})// Valor do produto
Aadd(aStru,{"T54_DESCON","N",12,2})// Valor que não confira crédito ou débito de ICMS
Aadd(aStru,{"T54_BCICMS","N",12,2})// Base de Cálculo de ICMS
Aadd(aStru,{"T54_BICMST","N",12,2})// Base de Cálculo de ICMS - ST
Aadd(aStru,{"T54_BASIPI","N",16,2})// Base do IPI 
Aadd(aStru,{"T54_ALQIPI","N",06,2})// Aliquota do IPI
Aadd(aStru,{"T54_VALIPI","N",12,2})// Valor do IPI
Aadd(aStru,{"T54_ALQICM","N",05,2})// Alíquota de ICMS
Aadd(aStru,{"T54_PRDCMP","C",20,0})// Código do produto (20 Dígitos)
Aadd(aStru,{"T54_VALICM","N",16,2})// Valor de ICMS
Aadd(aStru,{"T54_CLAFIS","C",03,0})// Código da situação  tributária.
Aadd(aStru,{"T54_TIPONF","C",01,0})// Tipo de NF Entrada ou Saida
Aadd(aStru,{"T54_CODIE" ,"C",14,0})// Inscrição Estadual
Aadd(aStru,{"T54_DATEMI","C",08,0})// Data de Emissão na saída ou de recebimento na entrada
Aadd(aStru,{"T54_NOMEST","C",02,0})// UF
Aadd(aStru,{"T54_CONTA","C",20,0})// Conta analitica (cadastro de produto)
Aadd(aStru,{"T54_NUMNF"	,"C",09,0})//Numero da NF com 9 digitos
Aadd(aStru,{"T54_PESSOA","C",06,0})// Pessoa
Aadd(aStru,{"T54_XDOC","C",09,0})// Documento
Aadd(aStru,{"T54_VALFCP","N",16,2})//Valor total relativo ao Fundo de Combate a Pobreza da UF de destino
Aadd(aStru,{"T54_VICMDE","N",16,2})//Valor total do ICMS Interestadual para a UF de destino
Aadd(aStru,{"T54_VICMRE","N",16,2})//Valor total do ICMS Interestadual para a UF do remetente

cArquivo54  := CriaTrab(aStru,.T.)
DbUseArea(.T.,,cArquivo54,"T54",.F.,.F.)

IndRegua("T54","T541","T54_FILIAL+T54_DATEMI+T54_NUMDOC+T54_SERIE+T54_CODCGC",,,OemToAnsi("Indexando Arquivo..."))
dbClearIndex()
dbSetIndex("T541"+OrdBagExt())

IncProc("Criando arquivos temporários...")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do registro 74 do SINTEGRA.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStru := {}
Aadd(aStru,{"T74_REGIST","C",02,0})// Tipo do Registro
Aadd(aStru,{"T74_DIVENT","C",08,0})// Data do inventário
Aadd(aStru,{"T74_PRODUT","C",14,0})// Código do produto (14 Dígitos)
Aadd(aStru,{"T74_PRDCMP","C",20,0})// Código do produto (20 Dígitos)
Aadd(aStru,{"T74_QUANTI","N",13,2})// Quantidade
Aadd(aStru,{"T74_VALPRO","N",13,2})// Valor do produto
Aadd(aStru,{"T74_CODPOS","C",01,0})// Código de posse das mercadorias iventariadas
Aadd(aStru,{"T74_CGCPOS","C",14,0})// CNPJ/CPF do possuídor da mercadoria
Aadd(aStru,{"T74_IEPOS" ,"C",14,0})// Inscrição Estadual do possuídor da mercadoria
Aadd(aStru,{"T74_UFPOS" ,"C",02,0})// UF do possuidor da mercadoria
Aadd(aStru,{"T74_CONTA","C",20,0})// Conta analitica (cadastro de produto)

cArquivo74  := CriaTrab(aStru,.T.)
DbUseArea(.T.,,cArquivo74,"T74",.F.,.F.)

IncProc("Criando arquivos temporários...")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do registro 75 do SINTEGRA.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStru := {}
Aadd(aStru,{"T75_REGIST","C",02,0})// Tipo do Registro
Aadd(aStru,{"T75_DATINI","C",08,0})// Data Inicial
Aadd(aStru,{"T75_DATFIN","C",08,0})// Data Final
Aadd(aStru,{"T75_PRODUT","C",14,0})// Código do produto (14 Dígitos)
Aadd(aStru,{"T75_PRDCMP","C",20,0})// Código do produto (20 Dígitos)
Aadd(aStru,{"T75_CODNCM","C",08,0})// NCM
Aadd(aStru,{"T75_DESCRI","C",53,0})// Código do produto
Aadd(aStru,{"T75_CODUM" ,"C",08,0})// Unidade de medida
Aadd(aStru,{"T75_ALQIPI","N",05,2})// Alíquota de IPI
Aadd(aStru,{"T75_ALQICM","N",05,2})// Alíquota de ICMS
Aadd(aStru,{"T75_PRBICM","N",05,2})// Percentual de  Redução de Base de Cálculo do ICMS-ST
Aadd(aStru,{"T75_BICMST","N",14,2})// Base de Cálculo do ICMS-ST
Aadd(aStru,{"T75_CONTA","C",20,0})// Conta analitica (cadastro de produto)
Aadd(aStru,{"T75_CEST","C",9,0})// CEST (cadastro de produto)

cArquivo75  := CriaTrab(aStru,.T.)
DbUseArea(.T.,,cArquivo75,"T75",.F.,.F.)       
IndRegua("T75","T751","T75_PRODUT",,,OemToAnsi("Indexando Arquivo..."))
dbClearIndex()
dbSetIndex("T751"+OrdBagExt())

IncProc("Criando arquivos temporários...")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do registro 70 do SINTEGRA.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStru := {}     
Aadd(aStru,{"T70_REGIST","C",02,0})// Tipo do Registro
Aadd(aStru,{"T70_FILIAL","C",04,0})// Filial
Aadd(aStru,{"T70_CODCGC","C",14,0})// CNPJ/CPF da Transportadora
Aadd(aStru,{"T70_CODIE" ,"C",14,0})// Inscrição Estadual da Transportadora
Aadd(aStru,{"T70_DATEMI","C",08,0})// Data de Emissão na saída ou de recebimento na entrada
Aadd(aStru,{"T70_NOMEST","C",02,0})// UF
Aadd(aStru,{"T70_MODELO","C",02,0})// Código do modelo da NF
Aadd(aStru,{"T70_SERIE" ,"C",03,0})// Série da NF de Conhecimento de Frete
Aadd(aStru,{"T70_NUMDOC","C",06,0})// Número da NF de Conhecimento de Frete
Aadd(aStru,{"T70_CFOP"  ,"C",04,0})// CFOP
Aadd(aStru,{"T70_VALTOT","N",13,2})// Valor Total
Aadd(aStru,{"T70_BCICMS","N",14,2})// Base de Cálculo de ICMS
Aadd(aStru,{"T70_VALICM","N",14,2})// Montante do imposto
Aadd(aStru,{"T70_PRESTA","N",14,2})// Prestações Isentas ou Não-Tributadas
Aadd(aStru,{"T70_OUTRAS","N",14,2})// Outras
Aadd(aStru,{"T70_CIFOB", "C",01,0})// 1 - CIF/Emitente 2 - FOB
Aadd(aStru,{"T70_SITUAC","C",01,0})// Situação da Nota Fiscal
Aadd(aStru,{"T70_DATOPE","C",08,0})// Data da Operação
Aadd(aStru,{"T70_ALQICM","N",05,2})// Alíquota de ICMS
Aadd(aStru,{"T70_ISENTA","N",13,2})// Valor amparado por isenção ou não incidência

cArquivo70  := CriaTrab(aStru,.T.)
DbUseArea(.T.,,cArquivo70,"T70",.F.,.F.)
IndRegua("T70","T701","T70_FILIAL+T70_NUMDOC+T70_SERIE+T70_CFOP+T70_CODCGC",,,OemToAnsi("Indexando Arquivo..."))
dbClearIndex()
dbSetIndex("T701"+OrdBagExt())

IncProc("Criando arquivos temporários...")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do registro 91 do SINTEGRA.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStru := {}
Aadd(aStru,{"T91_REGIST","C",02,0})// Tipo do Registro
Aadd(aStru,{"T91_FILIAL","C",04,0})// Filial
Aadd(aStru,{"T91_CODCGC","C",18,0})// CNPJ/CPF do participante
Aadd(aStru,{"T91_NOME"  ,"C",100,0})// Nome do participante
Aadd(aStru,{"T91_CODIE" ,"C",20,0})// Inscrição Estadual da Transportadora
Aadd(aStru,{"T91_CODSUF","C",20,0})// Código do suframa
Aadd(aStru,{"T91_END"   ,"C",100,0})// Endereco do participante 
Aadd(aStru,{"T91_NUMERO","C",10,0})// Numero do endereco
Aadd(aStru,{"T91_COMP"	,"C",50,0})// Complemento do endereco
Aadd(aStru,{"T91_BAIRRO","C",50,0})// Bairro do participante
Aadd(aStru,{"T91_UF"    ,"C",02,0})// UF do participante
Aadd(aStru,{"T91_MUN"   ,"C",40,2})// Municipio
Aadd(aStru,{"T91_CEP"   ,"C",09,2})// CEP do participante
Aadd(aStru,{"T91_FONE"  ,"C",14,2})// Telefone do participante
Aadd(aStru,{"T91_FAX"   ,"C",14,2})// Fax do participante
Aadd(aStru,{"T91_EMAIL" ,"C",60,2})// Email 
Aadd(aStru,{"T91_CONTAT","C",30,0})// Contato do participante
Aadd(aStru,{"T91_CPAIS" ,"N",05,0})// Codigo do pais
Aadd(aStru,{"T91_CMUN"  ,"N",07,0})// Codigo do municipio

cArquivo91  := CriaTrab(aStru,.T.)
DbUseArea(.T.,,cArquivo91,"T91",.F.,.F.)
IndRegua("T91","T911","T91_FILIAL+T91_CODCGC",,,OemToAnsi("Indexando Arquivo..."))
dbClearIndex()
dbSetIndex("T911"+OrdBagExt())

IncProc("Criando arquivos temporários...")


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do registro 92 do SINTEGRA.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStru := {}     
Aadd(aStru,{"T92_REGIST","C",02,0})// Tipo do Registro
Aadd(aStru,{"T92_FILIAL","C",04,0})// Filial
Aadd(aStru,{"T92_CODCGC","C",18,0})// CNPJ/CPF do participante
Aadd(aStru,{"T92_DTNF"  ,"C",10,0})// Data da nota fiscal
Aadd(aStru,{"T92_MODDOC","C",02,0})// Modelo do documento
Aadd(aStru,{"T92_SERIE" ,"C",03,0})// Série da NF 
Aadd(aStru,{"T92_NUMERO","C",09,0})// Numero da NF
Aadd(aStru,{"T92_OBS"   ,"C",600,0})// Complemento do endereco

cArquivo92  := CriaTrab(aStru,.T.)
DbUseArea(.T.,,cArquivo92,"T92",.F.,.F.)
IndRegua("T92","T921","T92_FILIAL+T92_CODCGC+T92_NUMERO+T92_SERIE",,,OemToAnsi("Indexando Arquivo..."))
dbClearIndex()
dbSetIndex("T921"+OrdBagExt())

IncProc("Criando arquivos temporários...")


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do registro 93 do SINTEGRA.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStru := {}     
Aadd(aStru,{"T93_REGIST","C",02,0})// Tipo do Registro
Aadd(aStru,{"T93_FILIAL","C",04,0})// Filial
Aadd(aStru,{"T93_CODCGC","C",18,0})// CNPJ/CPF do participante
Aadd(aStru,{"T93_DTNF"  ,"C",10,0})// Data da nota fiscal
Aadd(aStru,{"T93_MODDOC","C",02,0})// Modelo do documento
Aadd(aStru,{"T93_SERIE" ,"C",03,0})// Série da NF 
Aadd(aStru,{"T93_NUMERO","C",09,0})// Numero da NF
Aadd(aStru,{"T93_OBS"   ,"C",600,0})// Complemento do endereco
Aadd(aStru,{"T93_TRSCGC","C",18,0})// CNPJ/CPF da Transportadora
Aadd(aStru,{"T93_PLACA" ,"C",08,0})// Placa do veiculo
Aadd(aStru,{"T93_UFPLAC","C",02,0})// UF do veiculo
Aadd(aStru,{"T93_QTDVOL","N",06,0})// Quantidade de volumes
Aadd(aStru,{"T93_PESBRU","N",15,3})// Peso bruto
Aadd(aStru,{"T93_PESLIQ","N",15,3})// Peso liquido
Aadd(aStru,{"T93_DTVENC","C",500,0})// Data de vencimento (formato: AAAAMMDD) OBS: Registro so pode se repetir 99 vezes
Aadd(aStru,{"T93_VALPRC","C",500,0})// Valor da parcela OBS: Registro so pode se repetir 99 vezes 

cArquivo93  := CriaTrab(aStru,.T.)
DbUseArea(.T.,,cArquivo93,"T93",.F.,.F.)
IndRegua("T93","T931","T93_FILIAL+T93_CODCGC+T93_NUMERO+T93_SERIE",,,OemToAnsi("Indexando Arquivo..."))
dbClearIndex()
dbSetIndex("T931"+OrdBagExt())

IncProc("Criando arquivos temporários...")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do registro 76 do SINTEGRA.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStru := {}
Aadd(aStru,{"T76_FILIAL","C",04,0})// Filial
Aadd(aStru,{"T76_REGIST","C",02,0})// Tipo do Registro
Aadd(aStru,{"T76_CODCGC","C",14,0})// CNPJ/CPF
Aadd(aStru,{"T76_CODIE" ,"C",14,0})// Inscrição Estadual
Aadd(aStru,{"T76_MODELO","C",02,0})// Código do modelo da NF
Aadd(aStru,{"T76_SERIE" ,"C",03,0})// Série da NF
Aadd(aStru,{"T76_SUBSER","C",01,0})// Sub Serie
Aadd(aStru,{"T76_NUMDOC","C",09,0})// Número da NF
Aadd(aStru,{"T76_CFOP"  ,"C",04,0})// CFOP
Aadd(aStru,{"T76_TIPREC","C",01,0})// Tipo Receita
Aadd(aStru,{"T76_DATEMI","C",08,0})// Data de Emissão na saída ou de recebimento na entrada
Aadd(aStru,{"T76_NOMEST","C",02,0})// UF
Aadd(aStru,{"T76_VALTOT","N",13,2})// Valor Total
Aadd(aStru,{"T76_BCICMS","N",13,2})// Base de Cálculo de ICMS
Aadd(aStru,{"T76_VALICM","N",13,2})// Montante do imposto
Aadd(aStru,{"T76_ISENTA","N",13,2})// Valor amparado por isenção ou não incidência
Aadd(aStru,{"T76_OUTRAS","N",13,2})// Valor que não confira crédito ou débito de ICMS
Aadd(aStru,{"T76_ALQICM","N",05,2})// Alíquota de ICMS
Aadd(aStru,{"T76_SITUAC","C",01,0})// Situação da Nota Fiscal

cArquivo76  := CriaTrab(aStru,.T.)
DbUseArea(.T.,,cArquivo76,"T76",.F.,.F.)
IndRegua("T76","T761","T76_FILIAL+T76_DATEMI+T76_NUMDOC+T76_SERIE+T76_CFOP",,,OemToAnsi("Indexando Arquivo..."))
dbClearIndex()
dbSetIndex("T761"+OrdBagExt())

IncProc("Criando arquivos temporários...")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do registro 54 do SINTEGRA.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStru := {}     
Aadd(aStru,{"T77_FILIAL","C",04,0})// Filial
Aadd(aStru,{"T77_REGIST","C",02,0})// Tipo do Registro
Aadd(aStru,{"T77_CODCGC","C",14,0})// CNPJ/CPF
Aadd(aStru,{"T77_MODELO","C",02,0})// Código do modelo da NF
Aadd(aStru,{"T77_SERIE" ,"C",03,0})// Série da NF
Aadd(aStru,{"T77_SUBSER" ,"C",01,0})// SubSérie da NF
Aadd(aStru,{"T77_NUMDOC","C",09,0})// Número da NF
Aadd(aStru,{"T77_CFOP"  ,"C",04,0})// CFOP            
Aadd(aStru,{"T77_TIPREC","C",01,0})// Tipo de Receita
Aadd(aStru,{"T77_NUITEM","C",03,0})// Número de ordem do item na nota fiscal
Aadd(aStru,{"T77_PRODUT","C",14,0})// Código do produto
Aadd(aStru,{"T77_QUANTI","N",11,2})// Quantidade
Aadd(aStru,{"T77_VALPRO","N",12,2})// Valor do produto
Aadd(aStru,{"T77_DESCON","N",12,2})// Valor que não confira crédito ou débito de ICMS
Aadd(aStru,{"T77_BCICMS","N",12,2})// Base de Cálculo de ICMS
Aadd(aStru,{"T77_ALQICM","N",05,2})// Alíquota de ICMS
Aadd(aStru,{"T77_CNPJMF","C",14,0})
Aadd(aStru,{"T77_CODTER","C",10,0})

cArquivo77  := CriaTrab(aStru,.T.)
DbUseArea(.T.,,cArquivo77,"T77",.F.,.F.)

IndRegua("T77","T771","T77_FILIAL+T77_NUMDOC+T77_SERIE+T77_CODCGC",,,OemToAnsi("Indexando Arquivo..."))
dbClearIndex()
dbSetIndex("T771"+OrdBagExt())

IncProc("Criando arquivos temporários...")




Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FLoadTmp ³Autor ³ Rafael O. de Almeida   ³ Data ³ 09.02.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega os arquivos temporários  para montagem do SINTEGRA.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmSintegra                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                       
Static Function FLoadTmp()
Static aT96			:= {}
Static aT70			:= {}
Local cArqR74		:= ""
Local cKeyR74		:= ""
Local cFilR74		:= ""
Local cProAtu		:= ""
Local nQInR74		:= 0
Local nVInR74		:= 0
Local cCodIeAux   := ""
Local cT54Produ	:= ""
Local cAlias 		:= ""
Local cPrefixo 		:= ""
Local nSeqItem      := 0
Local nValFrete     := 0
Local nValDespe     := 0
Local nValPisCof    := 0
Local nValBrut      := 0
Local nAliqICM      := 0
Local cSerie		:= ""
Local cFilter		:= ""
Local cTipoNF       := ""
Local cChvNfe		:= ""
Local cCodProd		:=GetMV("MV_SINCODP")
Local aEnd			:= ""
Local nPosi			:= 0
Local aUF			:= {}
Local lContinua		:= .F.
Local cVencVal		:= ""
Local cCNPJ			:= ""
Local cMenNF		:= ""
Local cChaveNF      := ""  
Local cVitSerie		:= ""
Local cUltChavDI	:= "" //Guarda ultima chave da SF3(usada para gerar registro da DI)
Local lMVALIQR50    :=	GetMV("MV_ALIQR50")
Local nRedBICM   := 0

aadd(aUF,{"RO","11"})
aadd(aUF,{"AC","12"})
aadd(aUF,{"AM","13"})
aadd(aUF,{"RR","14"})
aadd(aUF,{"PA","15"})
aadd(aUF,{"AP","16"})
aadd(aUF,{"TO","17"})
aadd(aUF,{"MA","21"})
aadd(aUF,{"PI","22"})
aadd(aUF,{"CE","23"})
aadd(aUF,{"RN","24"})
aadd(aUF,{"PB","25"})
aadd(aUF,{"PE","26"})
aadd(aUF,{"AL","27"})
aadd(aUF,{"MG","31"})
aadd(aUF,{"ES","32"})
aadd(aUF,{"RJ","33"})
aadd(aUF,{"SP","35"})
aadd(aUF,{"PR","41"})
aadd(aUF,{"SC","42"})
aadd(aUF,{"RS","43"})
aadd(aUF,{"MS","50"})
aadd(aUF,{"MT","51"})
aadd(aUF,{"GO","52"})
aadd(aUF,{"DF","53"})
aadd(aUF,{"SE","28"})
aadd(aUF,{"BA","29"})
aadd(aUF,{"EX","99"})

cDocIni := PadR(cDocIni,9)
cDocFin := PadR(cDocFin,9)

dbSelectArea("SA1")
dbSetOrder(1)   

dbSelectArea("SB1")
dbSetOrder(1)

dbSelectArea("SF1")
dbSetOrder(1)

dbSelectArea("SF2")
dbSetOrder(1)

dbSelectArea("SF8")
dbSetOrder(1)

dbSelectArea("SF3")                                                                 
dbSetOrder(1) 

cFilter :=	" F3_FILIAL 		>= '" + cFilIni 		+ "' .And. F3_FILIAL 		<= '" + cFilFin 		+ "' .And. "
cFilter += 	" Dtos(F3_ENTRADA)	>= '" + Dtos(dDatIni) 	+ "' .And. Dtos(F3_ENTRADA)	<= '" + Dtos(dDatFin) 	+ "' .And. " 
cFilter += 	" F3_NFISCAL 		>= '" + cDocIni 		+ "' .And. F3_NFISCAL 		<= '" + cDocFin			+ "' .And. "
cFilter += 	" F3_SERIE 			>= '" + cSerIni 		+ "' .And. F3_SERIE 		<= '" + cSerFin 		+ "' .And. "
cFilter +=	" F3_ESPECIE 		<> 'RPS  ' .And. F3_ESPECIE <> 'NFS  '  "

SF3->( dbSetFilter({|| &cFilter },cFilter)  ) 
SF3->( DbGoTop() )

dbSelectArea("SD1")	
dbSetOrder(1) // 'D1_FILIAL+D1_DOC+D1_SERIE+D1_PESSOA+D1_TIPO+D1_ITEM'                      

dbSelectArea("SD2")		
dbSetOrder(1) // 'D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO+D2_ITEM'

dbSelectArea("SE1")
DbSetOrder(1)

dbSelectArea("SE2")
DbSetOrder(1)

dbSelectArea("SF3")
dbSetOrder(1)

dbSelectArea("SF4")
dbSetOrder(1)

dbSelectArea("SWN")
dbSetOrder(1)

While SF3->(!Eof())

	IncProc("Carregando arquivos temporários...")          
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processa somente as entradas.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If nTipDoc == 2 .And. (Val(SF3->F3_CFO) < 5000)
		SF3->(dbSkip())                      
		Loop
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processa somente as saídas.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTipDoc == 1 .And. !(Val(SF3->F3_CFO) < 5000)
		SF3->(dbSkip())
		Loop
	EndIf
	
	dbSelectArea("SA1")
	If dbSeek(xFilial("SA1")+SF3->F3_CLIEFOR)
		If Val(DelChar(SA1->A1_CGC,{"/",".","-"})) = 0 .And. SA1->A1_EST != "EX"
			Aviso("Atenção","Encontrado CNPJ Inválido para o código " + SF3->F3_CLIEFOR + ". Verifique pois o arquivo gerado pode não ser exportado ao SINTEGRA/SEF",{"Ok"})
		EndIf   
	Endif
	cCodIeAux := DelChar(SA1->A1_INSCR,{"/",".","-"})

	If Val(SF3->F3_CFO) < 5000
		cAlias := "SD1"
		cPrefixo := "D1_"
		If SF1->( DbSeek(SF3->(F3_FILIAL + F3_NFISCAL + F3_SERIE + F3_CLIEFOR ) ))
			cTipoNF  := SF1->F1_TIPO
			nValBrut := SF1->F1_VALBRUT
			cChvNfe := SF1->F1_CHVNFE
		EndIf
		
		nRedBICM   := 0
		SD1->( DbSeek(SF3->(F3_FILIAL + F3_NFISCAL + F3_SERIE + F3_CLIEFOR ) ))
		If cTipoNF == "6"
			If EMPTY(SD1->D1_BASEICM)
				nAliqICM	:= 0
			Else
				nAliqICM  := SD1->D1_PICM
			EndIf
		EndIf
		nRedBICM := VerfRedIcm(SF3->F3_CFO, SF3->F3_ALIQICM)
		
	Else
		nRedBICM := 0
		cAlias := "SD2"
		cPrefixo := "D2_"
		
		If SF2->( DbSeek(SF3->(F3_FILIAL + F3_NFISCAL + F3_SERIE + F3_CLIEFOR ) ))
			cTipoNF  := SF2->F2_TIPO
			nValBrut := SF2->F2_VALBRUT
			cChvNfe := SF2->F2_CHVNFE
		EndIf
		
		If cTipoNF == "6"
			SD2->( DbSeek(SF3->(F3_FILIAL + F3_NFISCAL + F3_SERIE + F3_CLIEFOR) ))
			IF EMPTY(SD2->D2_BASEICM)
				nAliqICM    := 0
			Else
				nAliqICM    := SD2->D2_PICM
			EndIf
		EndIf
	Endif

	If !( AModNot(SF3->F3_ESPECIE) $ "07|08|09|10|11|57" ) .And. !(AModNot(SF3->F3_ESPECIE)$ "21|22" .And. Val(SF3->F3_CFO) >= 5000) //tipos de conhecimento de frete/nf transporte

		dbSelectArea("T50")
		RecLock("T50",.T.)

		T50->T50_FILIAL := SF3->F3_FILIAL
		T50->T50_NUMDOC := StrZero(Val(RetNf(SF3->F3_NFISCAL,6)),6)
		T50->T50_SERIE 	:= AcertSerie(SF3->F3_SERIE)
		T50->T50_TIPONF	:= Iif(Val(SF3->F3_CFO) < 5000,"E","S")
		If Empty(SF3->F3_DTCANC)
			If cTipoNF <> "6"
				T50->T50_ALQICM	:= SF3->F3_ALIQICM
			Else
				T50->T50_ALQICM	:= nAliqICM
			EndIf
		Else 
			T50->T50_ALQICM	:= 0
		Endif	
		T50->T50_CFOP	:= SF3->F3_CFO
		T50->T50_PESSOA	:= SF3->F3_CLIEFOR
		T50->T50_REGIST	:= "50"
		T50->T50_CODCGC	:= If(!Empty(SF3->F3_DTCANC),"00000000000000",StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14))
		T50->T50_CODIE	:= If(!Empty(SF3->F3_DTCANC),"",Iif(Empty(cCodIeAux),"ISENTO",cCodIeAux))
		T50->T50_DATEMI	:= Iif(Val(SF3->F3_CFO) < 5000,DtoS(SF3->F3_ENTRADA),DtoS(SF3->F3_EMISSAO))
		T50->T50_NOMEST	:= SA1->A1_EST
		T50->T50_MODELO	:= AModNot(SF3->F3_ESPECIE)
		T50->T50_EMITEN	:= Iif(AllTrim(SF3->F3_FORMUL)<>"N","P","T")
		If Empty(SF3->F3_DTCANC)
			T50->T50_VALTOT	:= SF3->F3_VALCONT
			If nLayoutPE == 1 .And. cFilEst = "PE"
					T50->T50_VALTOT := 0
			EndIf
						
			If cTipoNF <> "6"
				T50->T50_BCICMS	:= SF3->F3_BASEICM 
			Else
				T50->T50_BCICMS	:= (100*nValBrut)/nAliqICM
			EndIf
			T50->T50_VALICM := SF3->F3_VALICM
			T50->T50_ISENTA := Iif(nRedBICM > 0,nRedBICM,IIf(cTipoNF == "6",0,SF3->F3_ISENICM))//preenche com o valor da reducao ou com o valor SF3->F3_ISENICM
			//T50->T50_OUTRAS := SF3->F3_OUTRICM 
			If GETMV("MV_ESTADO")$"MG/RS"
				If cTipoNF == "6" .And. SF3->F3_OUTRICM>0
		 	    	T50->T50_OUTRAS +=	SF3->F3_OUTRICM
		 		Else	  
		 			T50->T50_OUTRAS +=	IIf(cTipoNF == "6",0,SF3->F3_OUTRICM) 		 			
					If GetMV("MV_SR54IPI") .AND. GETMV("MV_ESTADO") == "MG"
						//Legislação Tributária MG: TÍTULO V: Dos Livros Fiscais, Cap II - Do Registro de Saídas, Art. 173
						T50->T50_OUTRAS += SF3->F3_IPIOBS
					EndIf
		 		Endif	                                          
		 	Else
	 			T50->T50_OUTRAS +=	IIf(cTipoNF == "6",0,SF3->F3_OUTRICM)
		 	Endif
		EndIf
		T50->T50_SITUAC := Iif(Empty(SF3->F3_DTCANC),"N","S")
		T50->T50_RAZAO  := SA1->A1_NOME
		//Importacao Vitrine SPED
		If nVitIni == 1
			T50->T50_NOMEP	:= SA1->A1_NOME
			T50->T50_NUMNF	:= SF3->F3_NFISCAL
			T50->T50_CHVNFE   := cChvNfe
			
			//Documento Importação
			If SWN->( DbSeek(SF3->(F3_FILIAL + F3_NFISCAL + F3_SERIE + F3_CLIEFOR ) ))
				T50->T50_NUMDI	:= SWN->WN_NDI
				T50->T50_CODDI	:= "1"
				
				//Se for o primeiro registro 50, gera valor de PIS e Cofins, senão gera em branco.
				T50->T50_VALPIS	:= Iif(SF3->(F3_FILIAL + F3_NFISCAL + F3_SERIE + F3_CLIEFOR )==cUltChavDI,;
						0,SF1->F1_VALPIS) //Apenas preenchido para primeiro item da nota
				T50->T50_VALCOF	:= Iif(SF3->(F3_FILIAL + F3_NFISCAL + F3_SERIE + F3_CLIEFOR )==cUltChavDI,;
						0,SF1->F1_VALCOF) //Apenas preenchido para primeiro item da nota
				cUltChavDI:= SF3->(F3_FILIAL + F3_NFISCAL + F3_SERIE + F3_CLIEFOR)
				T50->T50_ACDRAW	:= ""		
			EndIf
		
		EndIf

		
		
		If nLayoutPE == 1 .And. cFilEst == "PE"
			If SA1->A1_CLIENTE = "S" .AND. SA1->A1_FORNEC = "S" 
				T50->T50_TIPO := "3"
			Elseif SA1->A1_CLIENTE = "S" .AND. SA1->A1_FORNEC = "N" 
				T50->T50_TIPO := "1"
			Else
				T50->T50_TIPO := "2"
			Endif
		Endif
	
		T50->(MsUnlock())  
		
		If nLayoutPE == 1 .And. cFilEst == "PE" .And. SA1->A1_EST <> "EX"
			// Para cada registro 50 deverá ser gerado um registro 88 10 40 corresopondente
		
			cStr881040 := "88"								 					// Reg 88 Tipo
			cStr881040 += "000000000"				  							// Reg 88 Sequencia reg 88 será substituido logo abaixo pelo se correto
			cStr881040 += "10"        	                          			 	// Reg 88 Sub Tipo
			cStr881040 += "40"		 											// Reg 88 Detalhe
			cStr881040 += T50->T50_CODCGC						 				// Reg 88 CNPJ
			cStr881040 += PadR(Alltrim(T50->T50_CODIE),14)		   			   	// Reg 88 IE
			cStr881040 += PadR(T50->T50_NOMEST,2)					  			// Reg 88 UF
			cStr881040 += PadR(T50->T50_RAZAO,35)		   		 				// Reg 88 Nome Empresarial
			cStr881040 += DTOS(dDatIni)				 				   			// Reg 88 Data Inicio  yyyymmdd
			cStr881040 += DTOS(dDatFin)				  							// Reg 88 Data Termino yyyymmdd
			cStr881040 += T50->T50_TIPO											// Reg 88 Situação do Participante
			
			If Ascan( aStr881040, {|x| x == cStr881040}) == 0
				aadd( aStr881040, cStr881040 ) 
			Endif
			
		Endif
		If SF3->F3_VALIPI > 0 .And. cTipoNF <> "6"
			dbSelectArea("T51")
			RecLock("T51",.T.)
			T51->T51_FILIAL	:= SF3->F3_FILIAL
			T51->T51_NUMDOC	:= StrZero(Val(RetNf(SF3->F3_NFISCAL,6)),6)
			T51->T51_SERIE	:= AcertSerie(SF3->F3_SERIE)	
			T51->T51_TIPONF	:= Iif(Val(SF3->F3_CFO) < 5000,"E","S")
			T51->T51_CFOP	:= SF3->F3_CFO
			T51->T51_PESSOA	:= SF3->F3_CLIEFOR
			T51->T51_REGIST	:= "51"
			T51->T51_CODCGC	:= If(!Empty(SF3->F3_DTCANC),"00000000000000",StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14))
			T51->T51_CODIE	:= If(!Empty(SF3->F3_DTCANC),"",Iif(Empty(cCodIeAux),"ISENTO",cCodIeAux))
			T51->T51_DATEMI	:= Iif(Val(SF3->F3_CFO) < 5000,DtoS(SF3->F3_ENTRADA),DtoS(SF3->F3_EMISSAO))
			T51->T51_NOMEST	:= SA1->A1_EST
			If Empty(SF3->F3_DTCANC)
				If cTipoNF <> "6"
					T51->T51_VALTOT	:= SF3->F3_VALCONT
				EndIf
				T51->T51_VALIPI	:= SF3->F3_VALIPI
				T51->T51_ISENTA	:= SF3->F3_ISENIPI
				T51->T51_OUTRAS	:= SF3->F3_OUTRIPI
			EndIf
			T51->T51_SITUAC	:= Iif(Empty(SF3->F3_DTCANC),"N","S")
			//Importação para o vitrine SPED
			If nVitIni == 1
				T51->T51_NUMNF	:= SF3->F3_NFISCAL
			EndIf
			T51->(MsUnlock())
		EndIf		 
		If SF3->F3_ICMSRET > 0
			dbSelectArea("T53")
			RecLock("T53",.T.)
			T53->T53_FILIAL	:= SF3->F3_FILIAL
			T53->T53_NUMDOC	:= StrZero(Val(RetNf(SF3->F3_NFISCAL,6)),6)
			T53->T53_SERIE	:= AcertSerie(SF3->F3_SERIE)
			T53->T53_TIPONF	:= Iif(Val(SF3->F3_CFO) < 5000,"E","S")
			T53->T53_CFOP	:= SF3->F3_CFO
			T53->T53_PESSOA	:= SF3->F3_CLIEFOR
			T53->T53_REGIST	:= "53"
			T53->T53_CODCGC	:= If(!Empty(SF3->F3_DTCANC),"00000000000000",StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14))
			T53->T53_CODIE	:= If(!Empty(SF3->F3_DTCANC),"",Iif(Empty(cCodIeAux),"ISENTO",cCodIeAux))
			T53->T53_DATEMI	:= Iif(Val(SF3->F3_CFO) < 5000,DtoS(SF3->F3_ENTRADA),DtoS(SF3->F3_EMISSAO))
			T53->T53_NOMEST	:= SA1->A1_EST
			T53->T53_MODELO	:= AModNot(SF3->F3_ESPECIE)
			T53->T53_EMITEN	:= Iif(AllTrim(SF3->F3_FORMUL)<>"N","P","T")
			If Empty(SF3->F3_DTCANC)
				T53->T53_BCICMS	:= SF3->F3_BASERET 
				T53->T53_RETIDO	:= SF3->F3_ICMSRET
				T53->T53_DESPES	:= SF3->F3_DESPESA
			EndIf
			T53->T53_SITUAC	:= Iif(Empty(SF3->F3_DTCANC),"N","S")
			T53->T53_ANTECI	:= ""//Código que identifica o tipo da antecipação tributária.
			//Importação para o vitrine SPED
			If nVitIni == 1
				T53->T53_NUMNF	:= SF3->F3_NFISCAL 
			EndIf
			T53->(MsUnlock())             
		EndIf
	
		If !( AModNot(SF3->F3_ESPECIE) $ "21|22" .And.  cFilEst <> "PE" ) 
		
			dbSelectArea((cAlias))
			(cAlias)->( dbSetOrder(1) )
			(cAlias)->(dbSeek(xFilial(cAlias) + SF3->(F3_NFISCAL + F3_SERIE + F3_CLIEFOR)))	
			
			If cChaveNF <> SF3->(F3_FILIAL+F3_NFISCAL + F3_SERIE + F3_CLIEFOR)
				nSeqItem   := 0 
			EndIf
			
			nValFrete  := 0
			nValDespe  := 0
			nValPisCof := 0
			
			dbSelectArea("T54")	     


			If Empty(SF3->F3_DTCANC) .And. !T54->(dbSeek(	SF3->F3_FILIAL + ;
				Iif(Val(SF3->F3_CFO) < 5000,DtoS(SF3->F3_ENTRADA),DtoS(SF3->F3_EMISSAO)) + ;
				StrZero(Val(RetNf(SF3->F3_NFISCAL ,6)),6) + ;
				AcertSerie(SF3->F3_SERIE) + ;
				StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14) ))
				
				cChaveNF   := xFilial(cAlias) + SF3->(F3_NFISCAL + F3_SERIE + F3_CLIEFOR)
				 		   						   	
				While	(cAlias)->(!Eof()) .And. ;
						(cAlias)->(&(cPrefixo+"FILIAL") + &(cPrefixo+"DOC") + &(cPrefixo+"SERIE")+ &(cPrefixo+"PESSOA")) ==;
						SF3->(F3_FILIAL + F3_NFISCAL + F3_SERIE + F3_CLIEFOR)
						
				  		nSeqItem ++
						
						RecLock("T54",.T.)
						T54->T54_FILIAL := (cAlias)->(&(cPrefixo+"FILIAL"))
						T54->T54_REGIST	:= "54"
						T54->T54_CODCGC	:= StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14)
						T54->T54_MODELO	:= AModNot(SF3->F3_ESPECIE)
						T54->T54_SERIE	:= AcertSerie((cAlias)->(&(cPrefixo+"SERIE")))
						T54->T54_NUMDOC	:= StrZero(Val(RetNf((cAlias)->(&(cPrefixo+"DOC")),6)),6)
						T54->T54_PESSOA	:= SA1->A1_PESSOA
						T54->T54_XDOC 	:= (cAlias)->(&(cPrefixo+"DOC"))
						T54->T54_CFOP	:= Left((cAlias)->(&(cPrefixo+"CFOP")),4)
						T54->T54_NUITEM	:= StrZero(nSeqItem,3)
						cT54Produ := AllTrim((cAlias)->&(cPrefixo+"CODPROD"))
						If (cCodProd=="1") // Tratamento do codigo do produto para o arquivo sintegra. (1=Para retirar primeiro caracter / 2=Para retirar ultimo caracter).
							T54->T54_PRODUT	:= Right(cT54Produ,14)
						Else
							T54->T54_PRODUT	:= Left(cT54Produ,14)
						EndIf
						T54->T54_PRDCMP := cT54Produ //Código de produto completo
						T54->T54_QUANTI	:= IIF((cAlias)->&(cPrefixo+"QUANT")>0,(cAlias)->&(cPrefixo+"QUANT"),1)//Solicitado pelo Acacio. 02/03/10
						If Empty(SF3->F3_DTCANC) //se a nota estiver cancelada não gera registro 54	
							If cTipoNF <> "6"
								T54->T54_VALPRO	:= (cAlias)->&(cPrefixo+"TOTAL")
								
								IF (Posicione("SF4",1,SD1->D1_TES,"F4_IPI") == "1") .And. (Posicione("SF4",1,SD1->D1_TES,"F4_LFIPI") $ "2|3");
								 .And. (GetMV("MV_SIMPLES") == "S" .And. GetMV("MV_SR54IPI") .And. (cAlias)=="SD1")
									T54->T54_VALPRO += (cAlias)->D1_VALIPI
								EndIf
								If cAlias == "SD1"
									//Para Entradas quando o cliente for do Simples Nacional não calcura o imposto 
									If !(GetMV("MV_SIMPLES") == "S" .And. Posicione("SF4",1,(cAlias)->&(cPrefixo+"TES"),"F4_LFICM") == "3")
										T54->T54_BCICMS	:= (cAlias)->&(cPrefixo+"BASEICM")
									EndIf
								Else
									T54->T54_BCICMS	:= (cAlias)->&(cPrefixo+"BASEICM")
								EndIf
							Else
								If EMPTY((cAlias)->&(cPrefixo+"BASEICM"))
									T54->T54_BCICMS	:= 0
								Else
									T54->T54_BCICMS	:= (100*(cAlias)->&(cPrefixo+"TOTAL"))/(cAlias)->&(cPrefixo+"PICM")
								EndIf
							EndIf
							T54->T54_DESCON	:= (cAlias)->&(cPrefixo+"VALDESC")
							If cAlias == "SD1"
								//Para Entradas quando o cliente for do Simples Nacional não calcura o imposto 
								If !(GetMV("MV_SIMPLES") == "S" .And. Posicione("SF4",1,(cAlias)->&(cPrefixo+"TES"),"F4_LFICM") == "3")
									T54->T54_BICMST	:= (cAlias)->&(cPrefixo+"BRICMS")
									If (POSICIONE("SF4",1,(cAlias)->&(cPrefixo+"TES"),"F4_LFICM") == "1")
										T54->T54_VALIPI	:= (cAlias)->&(cPrefixo+"VALIPI")
									Endif	
								EndIf
							Else
								T54->T54_BICMST	:= (cAlias)->&(cPrefixo+"BRICMS")
								T54->T54_VALIPI	:= (cAlias)->&(cPrefixo+"VALIPI")
							EndIf
						EndIf
						If lMVALIQR50 .And. (POSICIONE("SF4",1,(cAlias)->&(cPrefixo+"TES"),"F4_LFICM") $ "2|3")
							T54->T54_ALQICM := T50->T50_ALQICM
						Else
							IF EMPTY((cAlias)->&(cPrefixo+"BASEICM"))
								T54->T54_ALQICM	:= 0
							Else
								T54->T54_ALQICM	:= (cAlias)->&(cPrefixo+"PICM")
							EndIf
						Endif
						T54->T54_CLAFIS	:= FClassFis(	Iif(Val(SF3->F3_CFO) < 5000, "E", "S"),;
														(cAlias)->&(cPrefixo+"CODPROD"),;
														(cAlias)->&(cPrefixo+"DOC"),;
														(cAlias)->&(cPrefixo+"SERIE"),;
														(cAlias)->&(cPrefixo+"PESSOA"),;
														(cAlias)->&(cPrefixo+"ITEM"))
						T54->T54_TIPONF := Iif(Val((cAlias)->&(cPrefixo+"CFOP")) < 5000, "E", "S")
						T54->T54_CODIE	:= Iif(Empty(cCodIeAux),"ISENTO",cCodIeAux)
						T54->T54_DATEMI	:= Iif(Val(SF3->F3_CFO) < 5000,DtoS(SF3->F3_ENTRADA),DtoS(SF3->F3_EMISSAO))
						T54->T54_NOMEST	:= SA1->A1_EST
						//Importacao Vitrine SPED
						If nVitIni == 1
							T54->T54_BASIPI := (cAlias)->&(cPrefixo+"BASEIPI")
							If ((cAlias)->&(cPrefixo+"VALIPI") * 100) / (cAlias)->&(cPrefixo+"BASEIPI") > 99
								T54->T54_ALQIPI	:= ((cAlias)->&(cPrefixo+"IPI"))
							Else
								T54->T54_ALQIPI	:= ((cAlias)->&(cPrefixo+"VALIPI") * 100) / (cAlias)->&(cPrefixo+"BASEIPI")
							EndIf
							T54->T54_VALICM	:= (cAlias)->&(cPrefixo+"VALICM")
							T54->T54_CONTA	:= SB1->B1_CONTA
							T54->T54_NUMNF	:= SF3->F3_NFISCAL
							T54->T54_VALFCP	:= SF3->F3_BASEICM * (SD2->D2_PERFCP / 100)
							
							If SF2->F2_TIPO == "6"
								T54->T54_VICMDE := SD2->D2_VICMDES * (ICMSInPart() / 100)
								T54->T54_VICMRE := SD2->D2_VICMDES * ((100 - ICMSInPart()) / 100)
							Else
								T54->T54_VICMDE := (SD2->D2_VICMDES - SD2->D2_VALICM) * (ICMSInPart() / 100)
								T54->T54_VICMRE := (SD2->D2_VICMDES - SD2->D2_VALICM) * ((100 - ICMSInPart()) / 100)
							EndIf
							
						EndIf
						T54->(MsUnlock())
						nValFrete  += (cAlias)->&(cPrefixo+"FRETE")
						nValDespe  += (cAlias)->&(cPrefixo+"DESPESA")
						
						If ((cAlias)->&(cPrefixo+"VALPIS") +(cAlias)->&(cPrefixo+"VALCOF") ) > 0
							If SF4->( DbSeek(xFilial("SF4")+ (cAlias)->&(cPrefixo+"TES")) ) .And. SF4->F4_INPISCO == "1"
								nValPisCof += (cAlias)->&(cPrefixo+"VALPIS") +(cAlias)->&(cPrefixo+"VALCOF")
							EndIf
						EndIf
					//EndIf
							
					dbSelectArea("SB1")
					dbSeek( xFilial("SB1") + (cAlias)->&(cPrefixo+"CODPROD") )
					dbSelectArea("T75")
					
					If (cCodProd=="1") // Tratamento do codigo do produto para o arquivo sintegra. (1=Para retirar primeiro caracter / 2=Para retirar ultimo caracter).
					
						dbSeek(PadR(Right(AllTrim((cAlias)->&(cPrefixo+"CODPROD")),14),14))
			
						If T75->(Eof())
							RecLock("T75",.T.)                 
							T75->T75_REGIST := "75"
							T75->T75_DATINI := DtoS(dDatIni)
							T75->T75_DATFIN := DtoS(dDatFin)
							T75->T75_PRODUT := Right(AllTrim((cAlias)->&(cPrefixo+"CODPROD")),14)
							T75->T75_PRDCMP := AllTrim((cAlias)->&(cPrefixo+"CODPROD"))
							T75->T75_CODNCM := SB1->B1_NCM
							T75->T75_DESCRI := SB1->B1_DESCRI
							T75->T75_CODUM  := SB1->B1_CODUM
							T75->T75_ALQIPI := SB1->B1_IPI
							T75->T75_ALQICM := SB1->B1_PICM
							T75->T75_PRBICM := 0
							T75->T75_BICMST := 0
							//Importacao Vitrine SPED
							If nVitIni == 1
								T75->T75_CONTA	:= SB1->B1_CONTA
								T75->T75_CEST		:= SB1->B1_CEST
							EndIf
							T75->(MsUnlock())
						EndIf
					Else
						dbSeek(PadR(Left(AllTrim((cAlias)->&(cPrefixo+"CODPROD")),14),14))
			
						If T75->(Eof()) .Or. Right(AllTrim((cAlias)->&(cPrefixo+"CODPROD")),14) <> AllTrim(T75->T75_PRODUT)
							RecLock("T75",.T.)                 
							T75->T75_REGIST := "75"
							T75->T75_DATINI := DtoS(dDatIni)
							T75->T75_DATFIN := DtoS(dDatFin)
							T75->T75_PRODUT := Left(AllTrim((cAlias)->&(cPrefixo+"CODPROD")),14)
							T75->T75_CODNCM := SB1->B1_NCM
							T75->T75_DESCRI := SB1->B1_DESCRI
							T75->T75_CODUM	:= SB1->B1_CODUM
							T75->T75_ALQIPI := SB1->B1_IPI
							T75->T75_ALQICM := SB1->B1_PICM
							T75->T75_PRBICM := 0
							T75->T75_BICMST := 0
							//Importacao Vitrine SPED
							If nVitIni == 1
								T75->T75_CONTA	:= SB1->B1_CONTA
								T75->T75_CEST		:= SB1->B1_CEST
							EndIf
							T75->(MsUnlock())
						EndIf	   
					EndIf
					
					dbSelectArea((cAlias))
					dbSkip()
				Enddo
			
				If nValFrete > 0
			
					dbSelectArea("T54")
					dbSetOrder(1)
					//T54_FILIAL+T54_DATEMI+T54_NUMDOC+T54_SERIE+T54_NUITEM+T54_CFOP+T54_CODCGC"
	
					If dbSeek(	SF3->F3_FILIAL + ;
								Iif(Val(SF3->F3_CFO) < 5000,DtoS(SF3->F3_ENTRADA),DtoS(SF3->F3_EMISSAO)) + ;
								StrZero(Val(RetNf(SF3->F3_NFISCAL ,6)),6) + ;
							    AcertSerie(SF3->F3_SERIE) + ;
								"991" + ;
								Left(SF3->F3_CFO,4) + ;
							   	StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14) )
						RecLock("T54",.F.)                 
						T54->T54_DESCON	+= nValFrete
						MsUnlock()
					Else
						RecLock("T54",.T.)                 
						T54->T54_FILIAL := SF3->F3_FILIAL
						T54->T54_REGIST	:= "54"
						T54->T54_CODCGC	:= StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14)
						T54->T54_MODELO	:= AModNot(SF3->F3_ESPECIE)
						T54->T54_SERIE	:= AcertSerie(SF3->F3_SERIE)
						T54->T54_NUMDOC	:= StrZero(Val(RetNf(SF3->F3_NFISCAL ,6)),6)
						T54->T54_CFOP	    := Left(SF3->F3_CFO,4)
						T54->T54_NUITEM	:= "991"
						T54->T54_DESCON	:= nValFrete
						T54->T54_DATEMI	:= Iif(Val(SF3->F3_CFO) < 5000,DtoS(SF3->F3_ENTRADA),DtoS(SF3->F3_EMISSAO))
						If nVitIni == 1
							T54->T54_NUMNF	:= SF3->F3_NFISCAL
							T54->T54_VALFCP	:= SF3->F3_BASEICM * (SD2->D2_PERFCP / 100)
							
							If SF2->F2_TIPO == "6"
								T54->T54_VICMDE := SD2->D2_VICMDES * (ICMSInPart() / 100)
								T54->T54_VICMRE := SD2->D2_VICMDES * ((100 - ICMSInPart()) / 100)
							Else
								T54->T54_VICMDE := (SD2->D2_VICMDES - SD2->D2_VALICM) * (ICMSInPart() / 100)
								T54->T54_VICMRE := (SD2->D2_VICMDES - SD2->D2_VALICM) * ((100 - ICMSInPart()) / 100)
							EndIf
						EndIf
						MsUnlock()
					EndIf
				EndIf
				
				If nValDespe > 0
					dbSelectArea("T54")
					dbSetOrder(1)
					//T54_FILIAL+T54_DATEMI+T54_NUMDOC+T54_SERIE+T54_NUITEM+T54_CFOP+T54_CODCGC"
					
					If dbSeek(	SF3->F3_FILIAL + ;
								Iif(Val(SF3->F3_CFO) < 5000,DtoS(SF3->F3_ENTRADA),DtoS(SF3->F3_EMISSAO)) + ;
								StrZero(Val(RetNf(SF3->F3_NFISCAL ,6)),6) + ;
							    AcertSerie(SF3->F3_SERIE) + ;
								"999" + ;
								Left(SF3->F3_CFO,4) + ;
							   	StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14) )
						RecLock("T54",.F.)                 
						T54->T54_DESCON	+= nValDespe
						MsUnlock()
					Else
						RecLock("T54",.T.)                 
						T54->T54_FILIAL := SF3->F3_FILIAL
						T54->T54_REGIST	:= "54"
						T54->T54_CODCGC	:= StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14)
						T54->T54_MODELO	:= AModNot(SF3->F3_ESPECIE)
						T54->T54_SERIE	:= AcertSerie(SF3->F3_SERIE)
						T54->T54_NUMDOC	:= StrZero(Val(RetNf(SF3->F3_NFISCAL ,6)),6)
						T54->T54_CFOP	:= Left(SF3->F3_CFO,4)
						T54->T54_NUITEM	:= "999"
						T54->T54_DESCON	:= nValDespe
						T54->T54_DATEMI	:= Iif(Val(SF3->F3_CFO) < 5000,DtoS(SF3->F3_ENTRADA),DtoS(SF3->F3_EMISSAO))
						If nVitIni == 1
							T54->T54_NUMNF	:= SF3->F3_NFISCAL
							T54->T54_VALFCP	:= SF3->F3_BASEICM * (SD2->D2_PERFCP / 100)
							
							If SF2->F2_TIPO == "6"
								T54->T54_VICMDE := SD2->D2_VICMDES * (ICMSInPart() / 100)
								T54->T54_VICMRE := SD2->D2_VICMDES * ((100 - ICMSInPart()) / 100)
							Else
								T54->T54_VICMDE := (SD2->D2_VICMDES - SD2->D2_VALICM) * (ICMSInPart() / 100)
								T54->T54_VICMRE := (SD2->D2_VICMDES - SD2->D2_VALICM) * ((100 - ICMSInPart()) / 100)
							EndIf
						EndIf
						MsUnlock()
					EndIf
				EndIf
				
				If cTipoNF $ "3|6" // 3 - Complemento de Preço | 6 - Complemento de ICMS
					RecLock("T54",.T.)                 
					T54->T54_FILIAL := SF3->F3_FILIAL
					T54->T54_REGIST	:= "54"
					T54->T54_CODCGC	:= StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14)
					T54->T54_MODELO	:= AModNot(SF3->F3_ESPECIE)
					T54->T54_SERIE	:= AcertSerie(SF3->F3_SERIE)
					T54->T54_NUMDOC	:= StrZero(Val(RetNf(SF3->F3_NFISCAL ,6)),6)
					T54->T54_CFOP	:= Left(SF3->F3_CFO,4)
					T54->T54_NUITEM	:= "997"
					T54->T54_DESCON	:= IIF(cTipoNF $ "3",SF3->F3_VALCONT,SF3->F3_VALICM)
					T54->T54_DATEMI	:= Iif(Val(SF3->F3_CFO) < 5000,DtoS(SF3->F3_ENTRADA),DtoS(SF3->F3_EMISSAO))
					If nVitIni == 1
						T54->T54_NUMNF	:= SF3->F3_NFISCAL
						T54->T54_VALFCP	:= SF3->F3_BASEICM * (SD2->D2_PERFCP / 100)
							
							If SF2->F2_TIPO == "6"
								T54->T54_VICMDE := SD2->D2_VICMDES * (ICMSInPart() / 100)
								T54->T54_VICMRE := SD2->D2_VICMDES * ((100 - ICMSInPart()) / 100)
							Else
								T54->T54_VICMDE := (SD2->D2_VICMDES - SD2->D2_VALICM) * (ICMSInPart() / 100)
								T54->T54_VICMRE := (SD2->D2_VICMDES - SD2->D2_VALICM) * ((100 - ICMSInPart()) / 100)
							EndIf
					EndIf
					MsUnlock()
				EndIf
				     
					
				
				If nValPisCof > 0
					dbSelectArea("T54")
					dbSetOrder(1)
					//T54_FILIAL+T54_DATEMI+T54_NUMDOC+T54_SERIE+T54_NUITEM+T54_CFOP+T54_CODCGC"
					
					If dbSeek(	SF3->F3_FILIAL + ;
								Iif(Val(SF3->F3_CFO) < 5000,DtoS(SF3->F3_ENTRADA),DtoS(SF3->F3_EMISSAO)) + ;
								StrZero(Val(RetNf(SF3->F3_NFISCAL ,6)),6) + ;
							    AcertSerie(SF3->F3_SERIE) + ;
								"993" + ;
								Left(SF3->F3_CFO,4) + ;
							   	StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14) )
							RecLock("T54",.F.)                 
							T54->T54_DESCON	+= nValPisCof
							MsUnlock()
					Else
						RecLock("T54",.T.)                 
						T54->T54_FILIAL := SF3->F3_FILIAL
						T54->T54_REGIST	:= "54"
						T54->T54_CODCGC	:= StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14)
						T54->T54_MODELO	:= AModNot(SF3->F3_ESPECIE)
						T54->T54_SERIE	:= AcertSerie(SF3->F3_SERIE)
						T54->T54_NUMDOC	:= StrZero(Val(RetNf(SF3->F3_NFISCAL ,6)),6)
						T54->T54_CFOP	:= Left(SF3->F3_CFO,4)
						T54->T54_NUITEM	:= "993"
						T54->T54_DESCON	:= nValPisCof
						T54->T54_DATEMI	:= Iif(Val(SF3->F3_CFO) < 5000,DtoS(SF3->F3_ENTRADA),DtoS(SF3->F3_EMISSAO))
						If nVitIni == 1
							T54->T54_NUMNF	:= SF3->F3_NFISCAL
							T54->T54_VALFCP	:= SF3->F3_BASEICM * (SD2->D2_PERFCP / 100)
							
							If SF2->F2_TIPO == "6"
								T54->T54_VICMDE := SD2->D2_VICMDES * (ICMSInPart() / 100)
								T54->T54_VICMRE := SD2->D2_VICMDES * ((100 - ICMSInPart()) / 100)
							Else
								T54->T54_VICMDE := (SD2->D2_VICMDES - SD2->D2_VALICM) * (ICMSInPart() / 100)
								T54->T54_VICMRE := (SD2->D2_VICMDES - SD2->D2_VALICM) * ((100 - ICMSInPart()) / 100)
							EndIf
						EndIf
						MsUnlock()
					EndIf
				EndIf
			EndIf
		Endif
				
	Else 
        If AModNot(SF3->F3_ESPECIE) $ "21|22" .And. Val(SF3->F3_CFO) >= 5000
      		dbSelectArea("T76")
			dbSetOrder(1)
        	RecLock("T76", .T.)
        	T76->T76_FILIAL := SF3->F3_FILIAL
        	T76->T76_REGIST	:= "76"
        	T76->T76_CODCGC	:= If(!Empty(SF3->F3_DTCANC),"00000000000000",StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14))
        	T76->T76_CODIE	:= If(!Empty(SF3->F3_DTCANC),"",Iif(Empty(cCodIeAux),"ISENTO",cCodIeAux))
        	T76->T76_MODELO	:= AModNot(SF3->F3_ESPECIE)
        	T76->T76_SERIE 	:= AcertSerie(SF3->F3_SERIE)
        	T76->T76_SUBSER :=" "
        	T76->T76_NUMDOC := StrZero(Val(RetNf(SF3->F3_NFISCAL,9)),9)
        	T76->T76_CFOP	:= SF3->F3_CFO
        	T76->T76_TIPREC	:= "1"
			T76->T76_DATEMI	:= Iif(Val(SF3->F3_CFO) < 5000,DtoS(SF3->F3_ENTRADA),DtoS(SF3->F3_EMISSAO))
			T76->T76_NOMEST	:= SA1->A1_EST
		    If Empty(SF3->F3_DTCANC)
				T76->T76_VALTOT	:= SF3->F3_VALCONT
				If nLayoutPE == 1 .And. cFilEst == "PE"
						T76->T50_VALTOT := 0
				EndIf
				
				If cTipoNF <> "6"
					T76->T76_BCICMS	:= SF3->F3_BASEICM 
				Else
					T76->T76_BCICMS	:= (100*nValBrut)/nAliqICM
				EndIf
				
				T76->T76_VALICM := SF3->F3_VALICM
				T76->T76_ISENTA := IIf(cTipoNF == "6",0,SF3->F3_ISENICM)

				If GETMV("MV_ESTADO")$"MG/RS"
					If cTipoNF == "6" .And. SF3->F3_OUTRICM>0
		 	    		T76->T76_OUTRAS +=	SF3->F3_OUTRICM
			 		Else	  
			 			T76->T76_OUTRAS +=	IIf(cTipoNF == "6",0,SF3->F3_OUTRICM)
			 		Endif	                                          
		 		Else
	 				T76->T76_OUTRAS +=	IIf(cTipoNF == "6",0,SF3->F3_OUTRICM)
			 	Endif
			EndIf
		
			If Empty(SF3->F3_DTCANC)
				If cTipoNF <> "6"
					T76->T76_ALQICM	:= SF3->F3_ALIQICM
				Else
					T76->T76_ALQICM	:= nAliqICM
				EndIf
			Else 
				T76->T76_ALQICM	:= 0
			Endif	
		
			T76->T76_SITUAC := Iif(Empty(SF3->F3_DTCANC),"N","S")
	    	MsUnlock()
	    	
	    	If Val(SF3->F3_CFO) < 5000
				cAlias := "SD1"
				cPrefixo := "D1_"
			Else
				cAlias := "SD2"
				cPrefixo := "D2_"
			Endif	
			
			dbSelectArea((cAlias))
			(cAlias)->( dbSetOrder(1) )
			(cAlias)->(dbSeek(xFilial(cAlias) + SF3->(F3_NFISCAL + F3_SERIE)))	
			
			dbSelectArea("T77")
			dbSetOrder(1)         
			
			nSeqItem := 0
					   						   	
			While	(cAlias)->(!Eof()) .And. ;
					(cAlias)->(&(cPrefixo+"FILIAL") + &(cPrefixo+"DOC") + &(cPrefixo+"SERIE")) ==;
					SF3->(F3_FILIAL + F3_NFISCAL + F3_SERIE)
					
			  		nSeqItem ++
		
			    	RecLock("T77",.T.)                 
					T77->T77_FILIAL := (cAlias)->(&(cPrefixo+"FILIAL"))
					T77->T77_REGIST	:= "77"
					T77->T77_CODCGC	:= StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14)
					T77->T77_MODELO	:= AModNot(SF3->F3_ESPECIE)
					T77->T77_SERIE	:= AcertSerie((cAlias)->(&(cPrefixo+"SERIE")))
					T77->T77_SUBSER	:= " "
					T77->T77_NUMDOC	:= StrZero(Val(RetNf((cAlias)->(&(cPrefixo+"DOC")),9)),9)
					T77->T77_CFOP	:= Left((cAlias)->(&(cPrefixo+"CFOP")),4)
					T77->T77_TIPREC	:= "1"
					T77->T77_NUITEM	:= StrZero(nSeqItem,3)
					If (cCodProd=="1") // Tratamento do codigo do produto para o arquivo sintegra. (1=Para retirar primeiro caracter / 2=Para retirar ultimo caracter).
						T77->T77_PRODUT	:= Right(AllTrim((cAlias)->&(cPrefixo+"CODPROD")),14)
					Else
						T77->T77_PRODUT	:= Left(AllTrim((cAlias)->&(cPrefixo+"CODPROD")),14)
					EndIf
					T77->T77_QUANTI	:= IIF((cAlias)->&(cPrefixo+"QUANT")>0,(cAlias)->&(cPrefixo+"QUANT"),1)//Solicitado pelo Acacio. 02/03/10
					T77->T77_VALPRO	:= (cAlias)->&(cPrefixo+"TOTAL")
					T77->T77_BCICMS	:= (cAlias)->&(cPrefixo+"BASEICM")
					T77->T77_DESCON	:= (cAlias)->&(cPrefixo+"VALDESC")
					T77->T77_ALQICM	:= T76->T76_ALQICM
					T77->T77_CNPJMF	:= StrZero(Val(DelChar(XX2->XX2_CNPJ,{"/",".","-"})),14)//SM0->M0_CGC
					T77->T77_CODTER	:= (cAlias)->&(cPrefixo+"PESSOA")
					T77->(MsUnlock())
				 
					(cAlias)->(dbSkip())
			Enddo
	    	
        Else
			RecLock("T70",.T.)                 
			T70->T70_REGIST	:= "70"
			T70->T70_FILIAL	:= SF3->F3_FILIAL
			T70->T70_CODCGC	:= StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14)
			T70->T70_CODIE	:= Iif(Empty(cCodIeAux),"ISENTO",cCodIeAux)
			T70->T70_DATEMI	:= Dtos(SF3->F3_EMISSAO)
			T70->T70_NOMEST	:= SF3->F3_ESTADO
			T70->T70_MODELO	:= AModNot(SF3->F3_ESPECIE)

				// Ajuste para a serie correta
			Do Case
				Case Left(SF3->F3_SERIE,1) <> "U"
					If AModNot(SF3->F3_ESPECIE)== "57" // CTE - Conhecimento de transporte eletrônico   
				    	 cSerie := Left(SF3->F3_SERIE,1) + "  " 
					ElseIf Empty(SF3->F3_SERIE)
						cSerie := "U  "
					ElseIf Val(SF3->F3_SERIE) > 0
						cSerie := "U" + StrZero(Val(substr(SF3->F3_SERIE,0,2)),2)
					ElseIf ValType(Left(SF3->F3_SERIE,1)) = "C" 
						cSerie := Left(SF3->F3_SERIE,1) + "  "
					Endif
			Other  
			 Iif (AModNot(SF3->F3_ESPECIE)== "57",cSerie := "   ", cSerie := Padl( SF3->F3_SERIE , 3 ) )				
			EndCase
					
			T70->T70_SERIE	:= cSerie
			T70->T70_NUMDOC	:= RetNf(SF3->F3_NFISCAL ,6)
			T70->T70_CFOP	:= SF3->F3_CFO
			T70->T70_VALTOT	:= SF3->F3_VALCONT
			T70->T70_BCICMS	:= SF3->F3_BASEICM
			T70->T70_VALICM	:= SF3->F3_VALICM
			T70->T70_PRESTA	:= 0

			T70->T70_ISENTA 	:= Iif(nRedBICM > 0,nRedBICM,IIf(cTipoNF == "6",0,SF3->F3_ISENICM))//preenche com o valor da reducao ou com o valor SF3->F3_ISENICM
			If GETMV("MV_ESTADO")$"MG/RS"
				If cTipoNF == "6" .And. SF3->F3_OUTRICM>0
		 	    	T70->T70_OUTRAS +=	SF3->F3_OUTRICM
		 		Else	  
		 			T70->T70_OUTRAS +=	IIf(cTipoNF == "6",0,SF3->F3_OUTRICM)
		 		Endif	                                          
		 	Else
	 			T70->T70_OUTRAS +=	IIf(cTipoNF == "6",0,SF3->F3_OUTRICM)
		 	Endif
		 	
		 	T70->T70_CIFOB	:= "2"
			T70->T70_SITUAC	:= "N"
			T70->T70_DATOPE	:= Dtos(SF3->F3_EMISSAO)
			T70->T70_ALQICM	:= SF3->F3_ALIQICM
			T70->(MsUnlock())
			AADD(aT70, {SF3->F3_FILIAL ,SF3->F3_NFISCAL, SF3->F3_SERIE, SF3->F3_CLIEFOR, "3", T70->T70_NUMDOC})
			Endif
	Endif
	
	cCNPJ := StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14)
	cVitSerie := AcertSerie(SF3->F3_SERIE) 
	If nVitIni == 1
		If !T91->( DbSeek(xFilial("SF3")+cCNPJ) )
			RecLock("T91",.T.)
			T91->T91_REGIST	:= "91"
			T91->T91_FILIAL	:= SF3->F3_FILIAL
			T91->T91_CODCGC	:= cCNPJ
			T91->T91_NOME	:= SA1->A1_NOME
			T91->T91_CODIE	:= Iif(Empty(cCodIeAux),"ISENTO",cCodIeAux)
			T91->T91_CODSUF	:= SA1->A1_SUFRAMA
			aEnd 			:= FisGetEnd(SA1->A1_END)
			T91->T91_END 	:= aEnd[1]
			T91->T91_NUMERO	:= Iif(!Empty(aEnd[3]),aEnd[3],"SN")
			T91->T91_COMP	:= aEnd[4]
			T91->T91_BAIRRO	:= SA1->A1_BAIRRO
			T91->T91_UF		:= SA1->A1_EST
			T91->T91_MUN	:= SA1->A1_MUN
			T91->T91_CEP	:= SA1->A1_CEP
			T91->T91_FONE	:= DelChar(SA1->A1_FONE,{" ","-","(",")","/"},15)
			T91->T91_FAX	:= DelChar(SA1->A1_FAX,{" ","-","(",")","/"},15)
			T91->T91_EMAIL 	:= SA1->A1_EMAIL
			T91->T91_CONTAT	:= SA1->A1_CONTATO
			T91->T91_CPAIS	:= Val(SA1->A1_PAIS)
			If Len(Alltrim(SA1->A1_COD_MUN)) == 7
				T91->T91_CMUN := Val(SA1->A1_COD_MUN)
			ElseIf Len(Alltrim(SA1->A1_COD_MUN)) != 5
				Help(2,"EST","Campo Estado no cadastro de pessoa não contém um valor válido.","O campo deve estar preenchido com os 7 caracteres do código do estado ou com os 5 ultimos. Erro ocorreu com o cliente: " + SA1->A1_PESSOA)
			Else
				If (nPos := aScan(aUF,{|x| x[1] == SA1->A1_EST })) > 0
					T91->T91_CMUN	:= Val(aUF[nPos][2] + SA1->A1_COD_MUN)
				EndIf
			EndIf
			MsUnlock()
		EndIf
		
		If Val(SF3->F3_CFO) > 5000
			If !Empty(SF2->F2_MENNOTA)
				lContinua := .T.
			EndIf
		Else
			If !Empty(SF1->F1_MENNOTA)
				lContinua := .T.
			EndIf 
		EndIf
		//Espaço em brando de 4 para compensar a retira dos acentos
		If !T92->( DbSeek( xFilial("SF3") +cCNPJ+ "    " + SF3->F3_NFISCAL + cVitSerie )) .And. lContinua
			RecLock("T92",.T.)
			T92->T92_REGIST	:= "92"
			T92->T92_FILIAL	:= SF3->F3_FILIAL
			T92->T92_CODCGC	:= cCNPJ
			T92->T92_DTNF	:= Dtos(SF3->F3_EMISSAO)
			T92->T92_MODDOC	:= AModNot(SF3->F3_ESPECIE)
			T92->T92_SERIE	:= cVitSerie
			T92->T92_NUMERO	:= SF3->F3_NFISCAL
			If Val(SF3->F3_CFO) > 5000
				cMenNF	:= StrTran(StrTran(SF2->F2_MENNOTA, Chr(13), ""), Chr(10), "")
				If !Empty(SF2->F2_MENPAD1)
					cMenNF += Formula(SF2->F2_MENPAD1, LEFT(SF2->F2_FILIAL,2) + "  ") + " "
				EndIf
				If !Empty(SF2->F2_MENPAD2)
					cMenNF += Formula(SF2->F2_MENPAD2, LEFT(SF2->F2_FILIAL,2) + "  ") + " "
				EndIf
				If !Empty(SF2->F2_MENPAD3)
					cMenNF += Formula(SF2->F2_MENPAD3, LEFT(SF2->F2_FILIAL,2) + "  ") + " "
				EndIf
				If !Empty(SF2->F2_MENPAD4)
					cMenNF += Formula(SF2->F2_MENPAD4, LEFT(SF2->F2_FILIAL,2) + "  ") + " "
				EndIf
				If !Empty(SF2->F2_MENPAD5)
					cMenNF += Formula(SF2->F2_MENPAD5, LEFT(SF2->F2_FILIAL,2) + "  ") + " "
				EndIf
				T92->T92_OBS	:= cMenNF
			Else
				//Tira a quebra de linha no sintegra
				T92->T92_OBS	:= StrTran(StrTran(SF1->F1_MENNOTA, Chr(13), " "), Chr(10), " ")//SF1->F1_MENNOTA
				
			EndIf
			MsUnlock()
		EndIf		
		lContinua := .F.

		If !T93-> (DbSeek ( xFilial("SF3")+ cCNPJ + "    " + SF3->F3_NFISCAL + cVitSerie ) ) 
			If Val(SF3->F3_CFO) > 5000
				RecLock("T93",.T.)
				T93->T93_REGIST	:= "93"
				T93->T93_FILIAL	:= SF3->F3_FILIAL
				T93->T93_CODCGC	:= StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14)
				T93->T93_DTNF	:= Dtos(SF3->F3_EMISSAO)
				T93->T93_MODDOC	:= AModNot(SF3->F3_ESPECIE)
				T93->T93_SERIE	:= cVitSerie
				T93->T93_NUMERO	:= SF3->F3_NFISCAL
				T93->T93_TRSCGC	:= DelChar(Posicione("SA1",1,SF2->F2_TRANSP,"A1_CGC"),{"/",".","-"})
				T93->T93_PLACA	:= SF2->F2_PLACA
				T93->T93_UFPLAC	:= SF2->F2_UFPLACA
				T93->T93_QTDVOL	:= SF2->F2_QTDVOL
				T93->T93_PESBRU	:= Round(SF2->F2_PESBRUT * 1000,0)
				T93->T93_PESLIQ	:= Round(SF2->F2_PESLIQ * 1000,0)
				If SE1->( DbSeek(xFilial("SE1")+SF3->F3_NFISCAL) )
					While !SE1->(EOF() ) .And. SE1->E1_NUM == SF3->F3_NFISCAL 
						If	SE1->E1_SERIE == SF3->F3_SERIE .And.;
							SE1->E1_TIPO $ "2|7" .And. ;
							SE1->E1_PESSOA == SF3->F3_CLIEFOR 
							cVencVal += Dtos(SE1->E1_VENCTO)
							cVencVal += "|"
							cVencVal += cValtoChar(SE1->E1_VALOR * 100)
							cVencVal += "|"
						EndIf
						SE1->( DbSkip() )
					EndDo
				EndIf
				T93->T93_DTVENC := cVencVal
				cVencVal := ""
				MsUnlock()
			Else 
				RecLock("T93",.T.)
				T93->T93_REGIST	:= "93"
				T93->T93_FILIAL	:= SF3->F3_FILIAL
				T93->T93_CODCGC	:= StrZero(Val(DelChar(SA1->A1_CGC,{"/",".","-"})),14)
				T93->T93_DTNF	:= Dtos(SF3->F3_ENTRADA)
				T93->T93_MODDOC	:= AModNot(SF3->F3_ESPECIE)
				T93->T93_SERIE	:= AcertSerie(SF3->F3_SERIE)
				T93->T93_NUMERO	:= SF3->F3_NFISCAL
				T93->T93_QTDVOL	:= SF1->F1_QTDVOL
				T93->T93_PESBRU	:= Round(SF1->F1_PESBRUT * 1000,0)
				T93->T93_PESLIQ	:= Round(SF1->F1_PESLIQ * 1000,0)
				If SE2->( DbSeek(xFilial("SE2")+SF3->F3_NFISCAL) )
					While !SE2->( EOF() ) .And. SE2->E2_NUM == SF3->F3_NFISCAL 
						If 	SE2->E2_SERIE == SF3->F3_SERIE .And. ;
							SE2->E2_TIPO == "1" .And.;
							SE2->E2_PESSOA == SF3->F3_CLIEFOR
							cVencVal += Dtos(SE2->E2_VENCTO )
							cVencVal += "|"
							cVencVal += cValtoChar(SE2->E2_VALOR * 100)   
							cVencVal += "|"
						EndIf
						SE2->( DbSkip() )
					EndDo
				EndIf
				T93->T93_DTVENC := cVencVal
				cVencVal := ""
				MsUnlock()
			EndIf
		EndIf
		If AModNot(SF3->F3_ESPECIE)$ "57|22|07" .AND. nVitIni == 1
			DBSelectArea("SF1")
			DbSetOrder(1)
			If DbSeek(SF3->F3_FILIAL + SF3->F3_NFISCAL + SF3->F3_SERIE + SF3->F3_CLIEFOR)
				If SF1->F1_TIPO == "3" .OR. (Alltrim(SF1->F1_ESPECIE) $ "CTE|NTST")
					DBSelectArea("SD1")
					DbSetOrder(1)
					If DBSeek(SF3->F3_FILIAL + SF3->F3_NFISCAL + SF3->F3_SERIE + SF3->F3_CLIEFOR)
						While(SD1->D1_DOC == SF3->F3_NFISCAL .AND. SD1->D1_SERIE == SF3->F3_SERIE .AND. ;
								SD1->D1_PESSOA == SF3->F3_CLIEFOR .AND. SD1->D1_TIPO == SF1->F1_TIPO)
								
							AADD(aT96,{"96",;																			//[01] 96
										SF3->F3_NFISCAL,;																//[02] NF
										SF3->F3_SERIE,;																//[03] Serie
										SD1->D1_CFOP,;																//[04] CFOP
										SD1->D1_CLASFIS,;																//[05] CST
										SD1->D1_ITEM,;																//[06] Nro de Ordem do Item
										SD1->D1_CODPROD,;																//[07] Código do Produto
										SD1->D1_DESCRI,;																//[08] Descrição do Produto
										SD1->D1_CODUM,;																//[09] Unidade do Produto
										IIF(EMPTY(SD1->D1_QUANT),"1",cValtoChar(SD1->D1_QUANT)),;				//[10] Quantidade
										cValtoChar(SD1->D1_TOTAL),;													//[11] Valor do Produto
										cValtoChar(SD1->D1_VALDESC),;												//[12] Valor do Desconto
										cValtoChar(SD1->D1_BASEICM),;												//[13] Base ICMS
										cValtoChar(SD1->D1_BRICMS),;												//[14] Base ICMS-ST
										cValtoChar(SD1->D1_VALIPI),;												//[15] Vlr IPI
										IIF(EMPTY(SD1->D1_BASEICM),cValtoChar(0),cValtoChar(SD1->D1_PICM))	,;	//[16] Aliq ICMS
										AModNot(SF3->F3_ESPECIE)	})													//[17] Modelo da NF
											
							SD1->(DbSkip())
						End
					EndIf
				EndIf
			EndIf
		EndIf
	EndIF
 	
	dbSelectArea("SF3")
	dbSkip()
EndDo
SF3->(dbClearFilter())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inventário.                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If nIventa == 1 .And. !Empty(dDatFec)
	cArqR74 := CriaTrab(NIL,.F.)
	cKeyR74 := 'B9_FILIAL+B9_CODPROD'
	cFilR74 := 'B9_FILIAL >= "'+cFilIni+'" .And. B9_FILIAL <= "'+cFilFin+'" .And. (Dtos(B9_DATA) == "'+Dtos(dDatFec)+'")'
			 			 
	IndRegua("SB9",cArqR74,cKeyR74,,cFilR74,)
	nIndex := RetIndex("SB9")
	#IFNDEF TOP
		dbSetIndex(cArqR74+OrdBagExt())
	#ENDIF
			
	dbSelectArea("SB9")
	dbSetOrder(nIndex+1)		
	dbGotop()                    
	ProcRegua(SB9->(RecCount()))
	While SB9->(!Eof())
		IncProc("Carregando arquivos temporários de inventário...")          

		cProAtu	:= SB9->B9_CODPROD
		nQInR74 := 0
		nVInR74 := 0

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Somo quantidade e valores para mesmo produto em locais e      ³
		//³filiais distintas.                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While  SB9->(!Eof()) .And. SB9->B9_CODPROD == cProAtu 
			nQInR74 += SB9->B9_QINI
			nVInR74 += SB9->B9_VINI1			
			SB9->(dbSkip())
		EndDo

		SB9->(dbSkip(-1))
				
		If nQInR74 > 0 
			dbSelectArea("T74")
			RecLock("T74",.T.)                 
			T74->T74_REGIST	:= "74"
			T74->T74_DIVENT	:= DTOS(SB9->B9_DATA)
			T74->T74_PRODUT	:= Right(AllTrim(SB9->B9_CODPROD),14)
			T74->T74_PRDCMP	:= AllTrim(SB9->B9_CODPROD)
			T74->T74_QUANTI	:= nQInR74
			T74->T74_VALPRO	:= nVInR74
			T74->T74_CODPOS	:= "1"
			T74->T74_CGCPOS	:= "00000000000000"
			T74->T74_UFPOS	:= IIf(nLayoutPE == 1 .And. cFilEst == "PE","  ",cFilEst)
			//Importacao Vitrine SPED
			If nVitIni == 1
				T74->T74_CONTA	:= SB1->B1_CONTA
			EndIf
			T74->(MsUnlock())          
	
			dbSelectArea("SB1")
			dbSeek(xFilial("SB1")+SB9->B9_CODPROD)              
			dbSelectArea("T75") 
			dbSeek(Right(AllTrim(SB9->B9_CODPROD),14))
			If T75->(Eof())
				RecLock("T75",.T.)                 
				T75->T75_REGIST := "75"
				T75->T75_DATINI := DtoS(dDatIni)
				T75->T75_DATFIN := DtoS(dDatFin)
				T75->T75_PRODUT := Right(AllTrim(SB9->B9_CODPROD),14)
				T75->T75_CODNCM := SB1->B1_NCM
				T75->T75_DESCRI := SB1->B1_DESCRI
				T75->T75_CODUM	:= SB1->B1_CODUM
				T75->T75_ALQIPI := SB1->B1_IPI
				T75->T75_ALQICM := SB1->B1_PICM
				T75->T75_PRBICM := 0
				T75->T75_BICMST := 0
				//Importacao Vitrine SPED
				If nVitIni == 1
					T75->T75_CONTA	:= SB1->B1_CONTA
					T75->T75_CEST		:= SB1->B1_CEST
				EndIf
				T75->(MsUnlock()) 	   
			EndIf
		Endif			
		SB9->(dbSkip())	                 
	EndDo
			
	dbSelectArea("SB9")
	RetIndex("SB9")
	Set Filter To
	If !Empty(cArqR74)
		Ferase(cArqR74+OrdBagExt())
	EndIf	
EndIf
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FSintegra³Autor ³ Rafael O. de Almeida   ³ Data ³ 22.02.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo sintegra.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmSintegra                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSintegra           
Static aProdsPD3 := {}
Static nTotServ := 0
Static cCFOPServ := ""
Local cString	:= ""
Local nTotReg50	:= 0
Local nTotReg51	:= 0 
Local nTotReg53	:= 0
Local nTotReg54	:= 0
Local nTotReg60	:= 0
Local nTotReg70	:= 0
Local nTotReg74	:= 0
Local nTotReg75	:= 0    
lOCAL nTotReg76 := 0
lOCAL nTotReg77 := 0
Local nTotReg88	:= 0 
Local nTot88	:= 0
Local nSeq      := 0
Local nHandle	:= 0      
Local nX := 0
Local nY := 0
Local cRazao	:= ""
Local cCnpj     := ""
Local cIe       := ""
Local cEnd      := ""
Local cLograd 	:= ""
Local cNum		:= ""
Local cCompl    := ""         
Local cBairro	:= ""
Local cMunic	:= ""
Local cCEP      := ""
Local cFone     := ""
Local cFax      := ""
Local cResp		:= ""
Local aArea
Local nPos70 := 0
Local nSaldosT75 := 0
Local aFornPD3 := {}
Local lMG := FWFilManut(cFilAnt)[3][1][8] == "MG"
Local lServ := .F.
Local aProds54 := {}

cRazao		:= aCadFil[3][1][1]
cCnpj     	:= STRTRAN(STRTRAN(STRTRAN(aCadFil[3][1][4],	"/", ""), "-", ""), ".", "")
cIe       	:= STRTRAN(STRTRAN(STRTRAN(aCadFil[3][1][11],	"/", ""), "-", ""), ".", "")
cEnd      	:= aCadFil[3][1][3]
cLograd 	:= ""
cNum		:= ""
cCompl    	:= ""         
cBairro		:= aCadFil[3][1][9]
cMunic		:= aCadFil[3][1][7]
cCEP      	:= STRTRAN(aCadFil[3][1][10],"-", "")
cFone     	:= STRTRAN(aCadFil[3][1][5],	" ", "")
cFax      	:= STRTRAN(aCadFil[3][1][12],	" ", "")  
cResp		:= aCadFil[3][1][13]
cLograd 	:= FisGetEnd(aCadFil[3][1][3])[1]
cEnd    	:= SubStr(cEnd,len(cLograd)+2,len(cEnd))
cNum    	:= StrZero(Val(FisGetEnd(aCadFil[3][1][3])[3]),5)
cCompl    	:= FisGetEnd(aCadFil[3][1][3])[4]       
	
nHandle := FCreate(AllTrim(cDirArq)+AllTrim(cNomArq))

If nHandle >= 0       
	cString := "10"
	cString += PadR(cCnpj,14)					// Reg 10 CGC
	cString += PadR(cIe,14)						// Reg 10 IE
	cString += PadR(cRazao,35)					// Reg 10 Razao Social
	cString += PadR(cMunic,30)					// Reg 10 Municipio
	cString += cFilest							// Reg 10 UF
	cString += PadL(cFax,10)					// Reg 10 FAX
	cString += DTOS(dDatIni)					// Reg 10 Data Inicio  yyyymmdd
	cString += DTOS(dDatFin)					// Reg 10 Data Termino yyyymmdd

	If nLayoutPE == 1 .And. cFilEst == "PE"
		cString += PadR("2",1)						  							// Reg 10 Convenio
    Else
		cString += PadR("3",1)					  								// Reg 10 Convenio
	Endif

	cString += PadR("3",1)						// Reg 10 Natureza
	cString += cValToChar(nFinali)				// Reg Finalidade
	
	FWrite(nHandle, cString)
	FWrite(nHandle, Chr(13) + Chr(10))			

	cString := "11"
	cString += PadR(cLograd,34)							// Reg 11 Logradouro
	cString += PadR(cNum,05)							// Reg 11 Numero
	cString += PadR(cCompl,22)							// Reg 11 Complemento
	cString += PadR(cBairro,15)							// Reg 11 Bairro
	cString += PadR(cCEP,8)								// Reg 11 CEP
	cString += PadR(cResp,28)							// Reg 11 Responsavel
	cString += PadR(cFone,12,"0")						// Reg 11 Telefone

	FWrite(nHandle, cString)
	FWrite(nHandle, Chr(13) + Chr(10))			
	
	dbSelectArea("T50") 
	dbGoTop()          
	ProcRegua(RecCount())
	While T50->(!Eof())
		IncProc("Gerando Registro 50...")          
		cString := T50->T50_REGIST	
		cString += T50->T50_CODCGC
		cString += PadR(Alltrim(T50->T50_CODIE),14)
		cString += PadR(T50->T50_DATEMI,8)
		cString += PadR(T50->T50_NOMEST,2)
		cString += PadR(T50->T50_MODELO,2)
		cString += PadR(T50->T50_SERIE,3) 	
		cString += StrZero(Val(T50->T50_NUMDOC),6)
		cString += PadR(T50->T50_CFOP,4)
		cString += T50->T50_EMITEN
		cString += PadL(T50->T50_VALTOT*100,13,"0")
		cString += PadL(T50->T50_BCICMS*100,13,"0")
		cString += PadL(T50->T50_VALICM*100,13,"0")
		cString += PadL(T50->T50_ISENTA*100,13,"0")
		cString += PadL(T50->T50_OUTRAS*100,13,"0")
		cString += PadL(T50->T50_ALQICM*100,4,"0")
		cString += T50->T50_SITUAC  
		If nLayoutPE == 1 .And. cFilEst == "PE"
			cString += PadR(T50->T50_DATEMI,8)	
			cString += Space(12)
			cString += "000"
			cString += Space(09)
			cString += "00"
			cString += Repli("0",8)
			cString += Repli("0",8)
			cString += Repli("0",7)
			cString += Repli("0",7)
			cString += Repli("0",9)
			cString += Repli("0",13)
			cString += Repli("0",13)
			cString += Repli("0",13)
			cString += Repli("0",13)
			cString += Repli("0",13)
			cString += Repli("0",05)
		Endif
		If nVitIni == 1
			cString += "|"
			cString += Alltrim(T50_NOMEP) + "|"
			cString += Alltrim(T50_NUMNF) + "|"
			cString += ALLTRIM(T50->T50_CHVNFE) + "|" //valor do campo Chave da NFE sempre sera passado como nulo
			//Campos referentes à adição da DI no Vitrine Sped
			cString += AllTrim(T50->T50_NUMDI) + "|"
			cString += AllTrim(T50->T50_CODDI) + "|"
			cString += AllTrim(Iif(T50->T50_VALPIS==0,"",str(T50->T50_VALPIS*100))) + "|"
			cString += AllTrim(Iif(T50->T50_VALCOF==0,"",str(T50->T50_VALCOF*100))) + "|"
			cString += AllTrim(T50->T50_ACDRAW) + "|"
		
			
			
		EndIf
		nTotReg50++		
		FWrite(nHandle, cString)
		FWrite(nHandle, Chr(13) + Chr(10))	
		T50->(dbSkip())
	EndDo

	dbSelectArea("T51")
	dbGoTop()                                      
	ProcRegua(RecCount())
	While T51->(!Eof())
		IncProc("Gerando Registro 51...")          
		cString := T51->T51_REGIST 
		cString += T51->T51_CODCGC
		cString += PadR(Alltrim(T51->T51_CODIE),14)
		cString += PadR(T51->T51_DATEMI,8)
		cString += PadR(T51->T51_NOMEST,2)
		cString += PadR(T51->T51_SERIE,3)
		cString += StrZero(Val(T51->T51_NUMDOC),6)
		cString += PadR(T51->T51_CFOP,4)	
		cString += PadL(T51_VALTOT*100,13,"0")
		cString += PadL(T51->T51_VALIPI*100,13,"0")
		cString += PadL(T51->T51_ISENTA*100,13,"0") 
		cString += PadL(T51->T51_OUTRAS*100,13,"0") 
		cString	+= Space(20)
		cString += T51->T51_SITUAC
		If nLayoutPE == 1 .And. cFilEst == "PE"
			cString += Repli("0",13)
		Endif
		If nVitIni == 1
			cString += "|"
			cString += Alltrim(T51_NUMNF) + "|"
		EndIf
		nTotReg51++
		FWrite(nHandle, cString)
		FWrite(nHandle, Chr(13) + Chr(10))	
		T51->(dbSkip())
	EndDo
	          
	dbSelectArea("T53")
	dbGoTop()                       
	ProcRegua(RecCount())                                  
	While T53->(!Eof())  
		IncProc("Gerando Registro 53...")          
		cString := T53->T53_REGIST 
		cString += T53->T53_CODCGC
		cString += PadR(Alltrim(T53->T53_CODIE),14)
		cString += PadR(T53->T53_DATEMI,8)
		cString += PadR(T53->T53_NOMEST,2)
		cString += PadR(T53->T53_MODELO,2)
		cString += PadR(T53->T53_SERIE,3)
		cString += StrZero(Val(T53->T53_NUMDOC),6)
		cString += PadR(T53->T53_CFOP,4)
		cString += PadR(T53->T53_EMITEN,1)
		cString += PadL(T53->T53_BCICMS*100,13,"0") 	
		cString += PadL(T53->T53_RETIDO*100,13,"0") 	
		cString += PadL(T53->T53_DESPES*100,13,"0") 	
		cString += PadR(T53->T53_SITUAC,1)
		cString += PadR(T53->T53_ANTECI,1)
		cString += Space(29)		
		If nVitIni == 1
			cString += "|"
			cString += Alltrim(T53_NUMNF) + "|"
		EndIf
		nTotReg53++
		FWrite(nHandle, cString)
		FWrite(nHandle, Chr(13) + Chr(10))	
		T53->(dbSkip())
	EndDo
	
	dbSelectArea("T54")
	dbGoTop()
	ProcRegua(RecCount())
	While T54->(!Eof())
		lServ := .F.
		nTotServ := 0
		cCFOPServ := ""
		IncProc("Gerando Registro 54...")
		If T54->T54_MODELO != "06" .OR. !lMG
			If lMG .AND. POSICIONE("SB1",1,PADR(T54->T54_PRODUT,15),"B1_TIPO") == "7" .AND. ConjugadaMG(PADR(T54->T54_PRODUT,15))
				lServ := .T.
			EndIf
			cString := T54->T54_REGIST							//[1]
			cString += T54->T54_CODCGC							//[2]
			cString += PadL(T54->T54_MODELO,2,"0")				//[3]
			cString += PadR(T54->T54_SERIE,3)					//[4]
			cString += StrZero(Val(T54->T54_NUMDOC),6) 		//[5]
			If lServ
				cString += PadR(cCFOPServ,4)					//[6]
			Else
				cString += PadR(T54->T54_CFOP,4)				//[6]
			EndIf
			If T54->T54_NUITEM > "990" .OR. lServ
				cString += SPACE(3)								//[7]
			Else
				cString += StrZero(Val(T54->T54_CLAFIS),3)	//[7]
			EndIf
			If lServ
				cString += "998"									//[8]
				cString += SPACE(14)								//[9]
				cString += PadL(0 * 1000,11,"0")				//[10]
				cString += PadL(0 * 100,12,"0")					//[11]
				cString += PadL(nTotServ * 100,12,"0")			//[12]
				cString += PadL(0 * 100,12,"0")					//[13]
				cString += PadL(0 * 100,12,"0")					//[14]
				cString += PadL(0 * 100,12,"0")					//[15]
				cString += PadL(0 * 100,04,"0")					//[16]
			Else
				cString += T54->T54_NUITEM						//[8]
				cString += PadR(T54->T54_PRODUT,14)			//[9]
				cString += PadL(T54->T54_QUANTI*1000,11,"0")	//[10]
				cString += PadL(T54->T54_VALPRO*100,12,"0")	//[11]
				cString += PadL(T54->T54_DESCON*100,12,"0")	//[12]
				cString += PadL(T54->T54_BCICMS*100,12,"0")	//[13]
				cString += PadL(T54->T54_BICMST*100,12,"0")	//[14]
				cString += PadL(T54->T54_VALIPI*100,12,"0")	//[15]
				cString += PadL(T54->T54_ALQICM*100,04,"0")	//[16]
			EndIf		
			If nLayoutPE == 1 .And. cFilEst == "PE"
				cString += PadR(Alltrim(T54->T54_CODIE),14)
				cString += PadR(T54->T54_DATEMI,8)
				cString += PadR(T54->T54_NOMEST,2)
				cString += "0101"
			Endif
			If nVitIni == 1
				cString += "|" + Alltrim(T54_PRDCMP) + "|"
				cString += "||" //Campos tipo do produto e genero do produto sao enviados em branco
				cString += cValToChar(T54_BASIPI * 100) + "|"
				cString += cValToChar(T54_ALQIPI * 100) + "|"
				cString += cValToChar(T54_VALICM * 100) + "|"
				cString += Alltrim(T54_NUMNF) + "|"
				cString += Alltrim(T54_CONTA) + "|"
				cString += Alltrim(cValToChar(T54_VALFCP)) + "|"
				cString += Alltrim(cValToChar(T54_VICMDE)) + "|"
				cString += Alltrim(cValToChar(T54_VICMRE)) + "|"
				cString += "|||" //Valores utilizados para registros 60A e 60I nao utilizados pelo FIRST
			EndIf
			nTotReg54++
			FWrite(nHandle, cString)
			FWrite(nHandle, Chr(13) + Chr(10))
		ElseIF T54->T54_MODELO == "06"
			AADD(aProds54, ALLTRIM(T54->T54_PRODUT))
		EndIf
		T54->(dbSkip())
	EndDo
	
	IF ValType(a60) == "A" .AND. !(EMPTY(a60))
		For nX := 1 TO LEN(a60)
			cString := a60[nX]
			FWrite(nHandle, cString)
			FWrite(nHandle, Chr(13) + Chr(10))
			nTotReg60++
		Next
	EndIF
	
	dbSelectArea("T70")
	dbGoTop()
	ProcRegua(RecCount())
	While T70->(!Eof())             
		IncProc("Gerando Registro 70...")          
		cString := T70->T70_REGIST	
		cString += T70->T70_CODCGC
		cString += T70->T70_CODIE
		cString += T70->T70_DATEMI
		cString += T70->T70_NOMEST
		cString += T70->T70_MODELO
		cString += T70->T70_SERIE
		cString += StrZero(Val(T70->T70_NUMDOC),6)
		cString += T70->T70_CFOP
		cString += PadL(T70->T70_VALTOT*100,13,"0")
		cString += PadL(T70->T70_BCICMS*100,14,"0") 
		cString += PadL(T70->T70_VALICM*100,14,"0")  
		cString += PadL(T70->T70_ISENTA*100,14,"0")  
		cString += PadL(T70->T70_OUTRAS*100,14,"0")  
		cString += T70->T70_CIFOB
		cString += T70->T70_SITUAC

		If nLayoutPE == 1 .And. cFilEst == "PE"
			cString += T70->T70_DATOPE
			cString += Repli("0",12)
			cString += PadL(T70->T70_ALQICM*100,04,"0")  
			cString += Repli("0",5)
		Endif
		
		nTotReg70++
		
		nPos70 := FindT70(aT70, T70->T70_NUMDOC)
		If nVitIni == 1 .AND. LEN(aT70) >= nTotReg70 .AND. nPos70 > 0
			aArea := GetArea()
			cString += "|"
			cString += ALLTRIM(cValToChar(VAL(aT70[nPos70][2])))
			cString += "|"
			DbSelectArea("SF1")
			DbSetOrder(1)
			DbGoTop()
			If SF1->(DbSeek(aT70[nPos70][1] + aT70[nPos70][2] + aT70[nPos70][3] + aT70[nPos70][4] + aT70[nPos70][5]))
				cString += ALLTRIM(SF1->F1_CHVNFE)
			Else
				DBgoTop()
				If SF1->(DbSeek(aT70[nPos70][1] + aT70[nPos70][2] + aT70[nPos70][3] + aT70[nPos70][4] + "1"))
					cString += ALLTRIM(SF1->F1_CHVNFE)
				EndIf
			EndIf
			cString += "|"
			cString += "1"
			cString += "|"
			RestArea(aArea)
		EndIf
		
		FWrite(nHandle, cString)
		FWrite(nHandle, Chr(13) + Chr(10))	
		T70->(dbSkip())
	EndDo
		
	dbSelectArea("T74")
	dbGoTop()
	ProcRegua(RecCount())
	While T74->(!Eof())             
		IncProc("Gerando Registro 74...")          
		cString := T74->T74_REGIST	
		cString += PadR(T74->T74_DIVENT,8)
		cString += PadR(T74->T74_PRODUT,14)
		cString += PadL(T74->T74_QUANTI*1000,13,"0")		
		cString += PadL(T74->T74_VALPRO*100,13,"0")	
		cString += PadR(T74->T74_CODPOS,1)
		cString += PadR(T74->T74_CGCPOS,14)
		cString += PadR(T74->T74_IEPOS,14)
		cString += PadR(T74->T74_UFPOS,2)
		cString += Space(45)
		If nLayoutPE == 1 .And. cFilEst == "PE" 
			cString += "1" + PadL(T74->T74_VALPRO*100,14,"0") + Repli("0",5)
		Endif
		If nVitIni == 1
			cString += "|"
			cString += Alltrim(T74_PRDCMP) + "|"
			cString += "||||||" //Campos tipo do produto, genero do produto, Base de IPI, Aliquota de IPI, Valor de ICMS e Numero da NF sao enviados em branco
			cString += Alltrim(T74_CONTA) + "|"
			cString += "|||" //Valores utilizados para registros 60A e 60I nao utilizados pelo FIRST
		EndIf
		
		nTotReg74++
		FWrite(nHandle, cString)
		FWrite(nHandle, Chr(13) + Chr(10))	
		T74->(dbSkip())                     
	EndDo
	
	dbSelectArea("T75")
	dbGoTop()                       
	ProcRegua(RecCount())
	While T75->(!Eof())
		IncProc("Gerando Registro 75...")          
		If !EMPTY(aProds54) .AND. ASCAN(aProds54, ALLTRIM(T75->T75_PRODUT)) > 0 .AND. !(FindProd(T75->T75_PRODUT))
			T75->(dbSkip())
			Loop
		EndIf
		cString := 	T75->T75_REGIST 
		cString += 	PadR(T75->T75_DATINI,08)
		cString += 	PadR(T75->T75_DATFIN,08) 
		cString += 	PadR(T75->T75_PRODUT,14) 
		cString += 	PadR(T75->T75_CODNCM,08) 
		cString += 	PadR(AllTrim(T75->T75_DESCRI),53) 
		cString += 	PadR(T75->T75_CODUM,06)	
		cString += 	PadL(T75->T75_ALQIPI*100,05,"0") 
		cString += 	PadL(T75->T75_ALQICM*100,04,"0") 
		cString += 	PadL(T75->T75_PRBICM*100,05,"0")
		cString += 	PadL(T75->T75_BICMST*100,13,"0")
		If nLayoutPE == 1 .And. cFilEst == "PE" 
			cString += 	Space(14) + Repli("0",6)
		Endif
		If nVitIni == 1
			nSaldosT75 := CalcSald75(T75->T75_PRODUT)
			cString += "|"
			cString += Alltrim(T75->T75_PRDCMP) + "|" //1
			cString += /* 2 */"|"/* 3 */+"|"/* 4 */+"|"/* 5 */+"|"/* 6 */+"|"/* 7 */+"|" //Campos tipo do produto, genero do produto, Base de IPI, Aliquota de IPI e Valor de ICMS, Numero da NF  sao enviados em branco
			cString += Alltrim(T75->T75_CONTA)  + "|" //8
			cString += /* 9 */"|"/* 10 */+"|"/* 11 */+"|"+ FormatNumber(nSaldosT75) + "|" //Valores utilizados para registros 60A e 60I nao utilizados pelo FIRST
			cString += Alltrim(STRTRAN(T75->T75_CEST, "."))+"|" //13
		EndIf
		nTotReg75++
		FWrite(nHandle, cString)
		FWrite(nHandle, Chr(13) + Chr(10))		
		T75->(dbSkip())
	EndDo

	IF ValType(a75) == "A" .AND. !(EMPTY(a75))
		For nX := 1 TO LEN(a75)
			cString := a75[nX]
			FWrite(nHandle, cString)
			FWrite(nHandle, Chr(13) + Chr(10))
			nTotReg75++
		Next
	EndIF

	dbSelectArea("T76") 
	dbGoTop()          
	ProcRegua(RecCount())
	While T76->(!Eof())
		IncProc("Gerando Registro 76...")          
		cString := T76->T76_REGIST	
		cString += T76->T76_CODCGC
		cString += PadR(Alltrim(T76->T76_CODIE),14)
		cString += PadR(T76->T76_MODELO,2)
		cString += PadR(T76->T76_SERIE,3) 	
       cString +=" "
		cString += StrZero(Val(T76->T76_NUMDOC),10)
		cString += PadR(T76->T76_CFOP,4)
		cString += PadR(T76->T76_TIPREC,1)
		cString += PadR(T76->T76_DATEMI,8)
		cString += PadR(T76->T76_NOMEST,2)
		cString += PadL(T76->T76_VALTOT*100,13,"0")
		cString += PadL(T76->T76_BCICMS*100,13,"0")
		cString += PadL(T76->T76_VALICM*100,12,"0")
		cString += PadL(T76->T76_ISENTA*100,12,"0")
		cString += PadL(T76->T76_OUTRAS*100,12,"0")
		cString += PadL(T76->T76_ALQICM,02,"0")
		cString += T76->T76_SITUAC  

		nTotReg76++		
		FWrite(nHandle, cString)
		FWrite(nHandle, Chr(13) + Chr(10))	
		T76->(dbSkip())
	EndDo
	
	dbSelectArea("T77")
	dbGoTop()
	ProcRegua(RecCount())
	While T77->(!Eof())  
		IncProc("Gerando Registro 77...")          
		cString := T77->T77_REGIST	
		cString += T77->T77_CODCGC
		cString += PadL(T77->T77_MODELO,2,"0")	
		cString += PadR(T77->T77_SERIE,3)	
		cString +=" "
		cString += StrZero(Val(T77->T77_NUMDOC),10)
		cString += PadR(T77->T77_CFOP,4)	
		cString += Padr(T77->T77_TIPREC,1)
		cString += T77->T77_NUITEM
		cString += PadR(T77->T77_PRODUT,11)	
		cString += PadL(T77->T77_QUANTI*1000,13,"0") 		
		cString += PadL(T77->T77_VALPRO*100,12,"0") 		
		cString += PadL(T77->T77_DESCON*100,12,"0") 		
		cString += PadL(T77->T77_BCICMS*100,12,"0") 		
		cString += PadL(T77->T77_ALQICM,02,"0") 		
		cString += PadR(T77_CNPJMF,14) 		
		cString += StrZero(Val(T77->T77_CODTER),10)

		nTotReg77++
		FWrite(nHandle, cString)
		FWrite(nHandle, Chr(13) + Chr(10))	
		T77->(dbSkip())
	EndDo

	
             
	If nLayoutPE == 1 .And. cFilEst == "PE"
		ProcRegua(Len( aStr881040 ))
		For nTot88 := 1 to Len( aStr881040 )
			IncProc("Gerando Registro 88_10_40...")          

			nSeq ++ 
			
			cString := "88"
			cString += StrZero(nSeq,9)
			cString += "10"											  		// Reg 88 Sub Tipo	
			cString += "40"   	                                   			// Reg 88 Detalhe
			cString += Substr(aStr881040[nTot88],16,82)
			
			nTotReg88++
			FWrite(nHandle, cString)
			FWrite(nHandle, Chr(13) + Chr(10))	
	    Next
	Endif

	cString := "90"//Finalizacao
	cString += PadR(cCnpj,14)//CGC
	cString += PadR(cIE,14)//IE	   
	cString += "50"
	cString += StrZero(nTotReg50,8)
	cString += "51"
	cString += StrZero(nTotReg51,8)
	cString += "53"
	cString += StrZero(nTotReg53,8)
	cString += "54"
	cString += StrZero(nTotReg54,8)

	If nTotReg70 > 0
		cString += "70"
		cString += StrZero(nTotReg70,8)	
	EndIf		

	If nTotReg60 > 0
		cString += "60"
		cString += StrZero(nTotReg60,8)	
	EndIf		

	If nTotReg74 > 0
		cString += "74"
		cString += StrZero(nTotReg74,8)	
	EndIf		

	If nTotReg75 > 0
		cString += "75"
		cString += StrZero(nTotReg75,8)
	Endif
         
	If nTotReg76 > 0
		cString += "76"
		cString += StrZero(nTotReg76,8)
	Endif                              
	
	If nTotReg77 > 0
		cString += "77"
		cString += StrZero(nTotReg77,8)
	Endif                           
	
	If nTotReg88 > 0
		cString += "88"
		cString += StrZero(nTotReg88,8)	
	EndIf		

	cString += "99"
	cString += StrZero( (nTotReg50+nTotReg51+nTotReg53+nTotReg54+nTotReg70+nTotReg74+nTotReg75+3 + nTotReg76+nTotReg77+nTotReg88+nTotReg60),8)
	cString += Space(125-Len(cString))+"1"
	
	FWrite(nHandle, cString)
	FWrite(nHandle, Chr(13) + Chr(10))	

	//Exportacao Vitrine SPED
	dbSelectArea("T91")
	dbGoTop()
	ProcRegua(RecCount())
	While T91->(!Eof())
		IncProc("Gerando Registro 91...")
		cString := Alltrim(T91_REGIST) + "|"
		cString += Alltrim(T91_CODCGC) + "|"
		cString += Alltrim(T91_NOME) + "|"
		cString += Alltrim(T91_CODIE) + "|"
		cString += Alltrim(T91_CODSUF) + "|"
		cString += Alltrim(T91_END)  + "|"
		cString += Alltrim(T91_NUMERO) + "|"
		cString += Alltrim(T91_COMP) + "|"
		cString += Alltrim(T91_BAIRRO) + "|"
		cString += Alltrim(T91_UF) + "|"
		cString += Alltrim(T91_MUN) + "|"
		cString += Alltrim(T91_CEP) + "|"
		cString += Alltrim(T91_FONE) + "|"
		cString += Alltrim(T91_FAX) + "|"
		cString += Alltrim(T91_EMAIL)  + "|"
		cString += Alltrim(T91_CONTAT) + "|"
		cString += cValtoChar(T91_CPAIS) + "|"
		cString += cValtoChar(T91_CMUN) + "|"
		
		FWrite(nHandle, cString)
		FWrite(nHandle, Chr(13) + Chr(10))
		
		T91->(DBSkip())
	EndDo
	
	//Exportacao Vitrine SPED
	dbSelectArea("T92")
	dbGoTop()
	ProcRegua(RecCount())
	While T92->(!Eof())
		cString := Alltrim(T92_REGIST) + "|"
		cString += Alltrim(T92_CODCGC) + "|"
		cString += Alltrim(T92_DTNF) + "|"
		cString += Alltrim(T92_MODDOC) + "|"
		cString += Alltrim(T92_SERIE) + "|"
		cString += Alltrim(T92_NUMERO) + "|"
		cString += Alltrim(T92_OBS) + "|"
		
		FWrite(nHandle, cString)
		FWrite(nHandle, Chr(13) + Chr(10))
		
		T92->(DBSkip())
	EndDo

	//Exportacao Vitrine SPED
	dbSelectArea("T93")
	dbGoTop()
	ProcRegua(RecCount())
	While T93->(!Eof())
		cString := Alltrim(T93_REGIST) + "|"
		cString += Alltrim(T93_CODCGC) + "|"
		cString += Alltrim(T93_DTNF) + "|"
		cString += Alltrim(T93_MODDOC) + "|"
		cString += Alltrim(T93_SERIE)  + "|"
		cString += Alltrim(T93_NUMERO) + "|"
		cString += Alltrim(T93_TRSCGC) + "|"
		cString += Alltrim(T93_PLACA) + "|"
		cString += Alltrim(T93_UFPLAC) + "|"
		cString += cValtoChar(T93_QTDVOL) + "|"
		cString += cValtoChar(T93_PESBRU) + "|"
		cString += cValtoChar(T93_PESLIQ) + "|" 
		cString += Alltrim(T93_DTVENC)
		
		FWrite(nHandle, cString)
		FWrite(nHandle, Chr(13) + Chr(10))
		
		T93->(DBSkip())
	EndDo

	If VALTYPE(aT96) == 'A' .AND. !EMPTY(aT96)
		For nX := 1 to LEN(aT96)
			cString := ""
			For nY := 1 to LEN(aT96[nX])
				cString += Alltrim(aT96[nX][nY]) + "|"
			Next nY
			FWrite(nHandle, cString)
			FWrite(nHandle, Chr(13) + Chr(10))
		Next nX
	EndIf
	
	// REGISTRO AB
	// "AB" | FORNECEDOR | PRODUTO | QTD EM TERCEIROS | QTD DE TERCEIROS
	IF nVitIni == 1 .AND. !EMPTY(aProdsPD3) 
		For nX := 1 TO LEN(aProdsPD3)
		 	aFornPD3 := ArrayForn(aProdsPD3[nX])
		 	For nY := 1 TO LEN(aFornPD3)
		 		If !EMPTY(aFornPD3[nY][2]) .OR. !EMPTY(aFornPD3[nY][3])
			 		If !EMPTY(aFornPD3[nY][2]) .AND. !EMPTY(aFornPD3[nY][3])
			 			cString := "AB|"
					 	cString += StrZero(Val(DelChar(POSICIONE("SA1",1,aFornPD3[nY][1],"A1_CGC"),{"/",".","-"})),14) + "|" //fornecedor - registro 91
					 	cString += Alltrim(aProdsPD3[nX]) + "|" //produto
					 	cString += FormatNumber(aFornPD3[nY][2]) + "|" //qtd em terceiros
					 	cString += FormatNumber(0) + "|" //qtd de terceiros
					 	FWrite(nHandle, cString)
					 	FWrite(nHandle, Chr(13) + Chr(10))
					 	cString := "AB|"
					 	cString += StrZero(Val(DelChar(POSICIONE("SA1",1,aFornPD3[nY][1],"A1_CGC"),{"/",".","-"})),14) + "|" //fornecedor - registro 91
					 	cString += Alltrim(aProdsPD3[nX]) + "|" //produto
					 	cString += FormatNumber(0) + "|" //qtd em terceiros
					 	cString += FormatNumber(aFornPD3[nY][3]) + "|" //qtd de terceiros
					 	FWrite(nHandle, cString)
					 	FWrite(nHandle, Chr(13) + Chr(10))
			 		Else
					 	cString := "AB|"
					 	cString += StrZero(Val(DelChar(POSICIONE("SA1",1,aFornPD3[nY][1],"A1_CGC"),{"/",".","-"})),14) + "|" //fornecedor - registro 91
					 	cString += Alltrim(aProdsPD3[nX]) + "|" //produto
					 	cString += FormatNumber(aFornPD3[nY][2]) + "|" //qtd em terceiros
					 	cString += FormatNumber(aFornPD3[nY][3]) + "|" //qtd de terceiros
					 	FWrite(nHandle, cString)
					 	FWrite(nHandle, Chr(13) + Chr(10))
				 	EndIf
			 	EndIf
		 	Next
		Next
	EndIF
	
	FClose(nHandle)
EndIf
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FClassFis³Autor ³ Rafael O. de Almeida   ³ Data ³ 24.02.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o código da situação tributária usada no item da NF. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmSintegra                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FClassFis(cTipo,cProduto,cDocumento,cSerie,cPessoa, cItem)    

Local	aAreaOld	:= GetArea()
Local	aAreaSD1	:= SD1->( GetArea() )
Local	aAreaSD2	:= SD2->( GetArea() )
Local	cClassFis	:= ""     
Local 	cTes		:= ""

Default cTipo		:= ""   
Default cProduto	:= ""
Default cDocumento	:= ""
Default cSerie		:= ""
Default cPessoa		:= ""  
Default cItem		:= ""

If cTipo == "E"                                                            
	dbSelectArea("SD1")
	dbSetOrder(2)
	dbSeek(xFilial("SD1")+cProduto+cDocumento+cSerie+cPessoa+cItem)
	cClassFis 	:= SD1->D1_CLASFIS   
	cTes		:= SD1->D1_TES
ElseIf cTipo == "S"                                                        
	dbSelectArea("SD2")
	dbSetOrder(2)
	dbSeek(xFilial("SD2")+cProduto+cDocumento+cSerie+cPessoa+cItem)
	cClassFis 	:= SD2->D2_CLASFIS
	cTes		:= SD2->D2_TES
EndIf                       

If Empty(cClassFis).Or. Len(AllTrim(cClassFis)) < 3    
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+cProduto)

	dbSelectArea("SF4")
	dbSetOrder(1)
	dbSeek(xFilial("SF4")+cTes)
	
	cClassFis := AllTrim(SB1->B1_ORIGEM)+AllTrim(SF4->F4_SITTRIB)
	
EndIf

RestArea(aAreaSD2)
RestArea(aAreaSD1)
RestArea(aAreaOld)

Return cClassFis
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AcertSerie³Autor ³ Rafael O. de Almeida  ³ Data ³ 24.02.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acerta a serie para geração do sintegra.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmSintegra                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AcertSerie(cSerie)

Default cSerie := ""

cSerie := AllTrim(cSerie)
If !IsNumeric(cSerie)
	cSerie := ""
EndIf

If Len(cSerie) < 3
	cSerie+= Space(3-Len(cSerie))
EndIf

Return cSerie

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FDelTmp ³Autor ³ Rafael O. de Almeida   ³ Data ³ 09.02.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Deleta os arquivos temporários.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmSintegra                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FDelTmp()

ProcRegua(6)
IncProc("Excluíndo arquivos temporários...")          
If Select("T50") > 0
	dbSelectArea("T50")
	dbCloseArea()
	Ferase(cArquivo50+GetDBExtension())
	Ferase("T501"+OrdBagExt())
EndIf

If Select("T51") > 0
	dbSelectArea("T51")
	dbCloseArea()
	Ferase(cArquivo51+GetDBExtension())
	Ferase("T511"+OrdBagExt())
EndIf
          
If Select("T53") > 0
	dbSelectArea("T53")
	dbCloseArea()
	Ferase(cArquivo53+GetDBExtension())
	Ferase("T531"+OrdBagExt())
EndIf     

If Select("T54") > 0
	dbSelectArea("T54")
	dbCloseArea()
	Ferase(cArquivo54+GetDBExtension())
	Ferase("T541"+OrdBagExt())
EndIf          

If Select("T70") > 0
	dbSelectArea("T70")
	dbCloseArea()
	Ferase(cArquivo70+GetDBExtension())
	Ferase("T701"+OrdBagExt())
EndIf          

If Select("T74") > 0
	dbSelectArea("T74")
	dbCloseArea()
	Ferase(cArquivo74+GetDBExtension())
	Ferase("T741"+OrdBagExt())
EndIf          

If Select("T75") > 0
	dbSelectArea("T75")
	dbCloseArea()
	Ferase(cArquivo75+GetDBExtension())
	Ferase("T751"+OrdBagExt())
EndIf      

If Select("T76") > 0
	dbSelectArea("T76")
	dbCloseArea()
	Ferase(cArquivo76+GetDBExtension())
	Ferase("T761"+OrdBagExt())
EndIf      

If Select("T77") > 0
	dbSelectArea("T77")
	dbCloseArea()
	Ferase(cArquivo77+GetDBExtension())
	Ferase("T771"+OrdBagExt())
EndIf      

If Select("T91") > 0
	dbSelectArea("T91")
	dbCloseArea()
	Ferase(cArquivo91+GetDBExtension())
	Ferase("T911"+OrdBagExt())
EndIf

If Select("T92") > 0
	dbSelectArea("T92")
	dbCloseArea()
	Ferase(cArquivo92+GetDBExtension())
	Ferase("T921"+OrdBagExt())
EndIf

If Select("T93") > 0
	dbSelectArea("T93")
	dbCloseArea()
	Ferase(cArquivo93+GetDBExtension())
	Ferase("T931"+OrdBagExt())
EndIf
Return Nil	                 

//-------------------------------------------------------------------
/*/{Protheus.doc} VerfRedIcm
Verifica o valor reduzido da base do ICMS
@author Guilherme Spadaccia
@since 03/04/2013
@version 1.0
/*/                
//-------------------------------------------------------------------
Static Function VerfRedIcm(cCFOP, nAliqICM)
Local nRecSD1    := SD1->(Recno())
Local cChave     := SD1->(D1_DOC+D1_SERIE+D1_PESSOA)
Local nRedBICM   := 0
Local nValTotRed := 0

While !SD1->(EOF()) .And. SD1->(D1_DOC+D1_SERIE+D1_PESSOA) == cChave

	nRedBICM  := Posicione("SF4",1,SD1->D1_TES,"F4_BASEICM") //verifica se há redução da base de calculo do ICMS
	If nRedBICM > 0 .And. cCFOP == SD1->D1_CFOP .And. nAliqICM == SD1->D1_PICM //Se tiver redução, mesma CFOP e mesma aliquota de ICM 
		nValTotRed += (100 * SD1->D1_BASEICM)/nRedBICM - SD1->D1_BASEICM
	EndIf
	
	SD1->(DbSkip())
EndDo

SD1->(DbGoTo(nRecSD1))

Return nValTotRed

//-------------------------------------------------------------------
/*/{Protheus.doc} FindT70
Localiza no Array do registro 70 a posição da Nfe
@author Mateus Boiani
@since 21/10/2016
@version 1.0
/*/                
//-------------------------------------------------------------------
Static Function FindT70(aT70, cChave)
local nRet := 0
local nX := 0

for nX := 1 to LEN(aT70) 
	IF ASCAN(aT70[nX],cChave) > 0
		nRet := nX
		Exit
	EndIf
next nX

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CalcSald75
Recebe um código do produto (do registro 75) e devolve o valor em estoque,
baseando-se no fechamento informado na rotina. Por algum motivo a chave CODPROD
do registro 75 é CHAR(14) (no FIRST é CHAR(15)).
Também verifica (através da SB2) se o produto possui saldos em/de PD3, sem sim,
adiciona o produto no array aProdsPD3
@author Mateus Boiani
@since 22/12/2016
@version 1.0
/*/                
//-------------------------------------------------------------------
Static Function CalcSald75(cChave)
Local aArea := GetArea()
Local aAreaSB2 := SB2->(GetArea())
Local aAreaSB9 := SB9->(GetArea())
Local nRet := 0
Local lTerceiros := .F.

cChave := cChave + SPACE(TamSX3("B2_CODPROD")[1] - LEN(cChave))

DbSelectArea("SB2")
DbClearFilter()
DbSetOrder(1) //B2_FILIAL+B2_CODPROD+B2_LOCAL+B2_LOTE

ApplyFilter("B2_FILIAL >= '"+cFilIni+"' .And. B2_FILIAL <= '" + cFilFin +;
				 "' .AND. B2_CODPROD == '" + cChave + "'" )
				  
DbGoTop()
While !EOF()
	If SB2->B2_QTNP > 0 .OR. SB2->B2_QNPT > 0
		lTerceiros := .T.
		Exit
	EndIf
	SB2->(DbSkip())
End
DbClearFilter()

DbSelectArea("SB9")
DbSetOrder(1) //PK#B9_FILIAL+B9_CODPROD+B9_LOCAL+B9_LOTE+DTOS(B9_DATA)
ApplyFilter("B9_FILIAL >= '"+cFilIni+"' .And. B9_FILIAL <= '"+cFilFin+;
				"' .And. (Dtos(B9_DATA) == '"+Dtos(dDatFec)+"') .AND. B9_CODPROD == '" + cChave + "'")
DbGoTop()
While SB9->(!Eof()) 
	nRet += SB9->B9_QINI
	SB9->(DbSkip())
End

DbClearFilter()
RestArea(aAreaSB2)
RestArea(aAreaSB9)
RestArea(aArea)

If lTerceiros
	If EMPTY(aProdsPD3) .OR. ;
		ascan(aProdsPD3, cChave) == 0
			AADD(aProdsPD3, cChave )
	EndIf
EndIf

Return IIF(nRet < 0, 0, nRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} ArrayForn
Recebe um código do produto e retorna um ARRAY com:
[cod fornecedor, qtd dessa mercadoria com o fornecedor, qtd dessa mercadoria desse fornecedor]
@author Mateus Boiani
@since 22/12/2016
@version 1.0
/*/                
//-------------------------------------------------------------------
Static Function ArrayForn(cProd)
Local aRet := {}
Local aArea := GetArea()
Local aAreaSB6 := SB6->(GetArea())
Local nPos1 := 0
Local nPos2 := 0 
/*
TES > 500 e Poder3 = D
	SUBTRAIR DA SEGUNDA POSIÇÃO

TES > 500 e Poder3 = R
	SOMAR NA PRIMEIRA POSIÇÃO
	
TES < 501 e Poder3 = R
	SOMAR NA SEGUNDA POSIÇÃO
	
TES < 501 e Poder3 = D
	SUBTRAIR DA PRIMEIRA POSIÇÃO
*/

DbSelectArea("SB6")
DbSetOrder(1) //B6_FILIAL+B6_PRODUTO+B6_CLIFOR+B6_IDENT+B6_LOTE
ApplyFilter("B6_FILIAL >= '"+cFilIni+"' .And. B6_FILIAL <= '" + cFilFin +;
				"' .AND. B6_PRODUTO == '" + cProd + "'")
DbGoTop()
While !EOF()
	cFornec := SB6->B6_CLIFOR
	If SB6->B6_TES >= "501"
		If POSICIONE("SF4",1,SB6->B6_TES,"F4_PODER3") == "D"
			nPos2 -= IIF(SB6->B6_EMISSAO <= dDatFec, SB6->B6_QUANT, 0)
		Else
			nPos1 += IIF(SB6->B6_EMISSAO <= dDatFec, SB6->B6_QUANT, 0)
		EndIf
	Else
		If POSICIONE("SF4",1,SB6->B6_TES,"F4_PODER3") == "D"
			nPos1 -= IIF(SB6->B6_EMISSAO <= dDatFec, SB6->B6_QUANT, 0)
		Else
			nPos2 += IIF(SB6->B6_EMISSAO <= dDatFec, SB6->B6_QUANT, 0)
		EndIf
	EndIf
	SB6->(DbSkip())
	If cFornec != SB6->B6_CLIFOR .OR. SB6->(EOF())
		AADD(aRet, {cFornec, nPos1, nPos2})
		nPos1 := 0
		nPos2 := 0
	EndIf
End
SB6->(DbClearFilter())
RestArea(aAreaSB6)
RestArea(aArea)
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FormatNumber
Retorna o valor como STRING e no formato esperado pelo Vitrine SPED
@author Mateus Boiani
@since 21/10/2016
@version 1.0
/*/                
//-------------------------------------------------------------------
Static Function FormatNumber(nVal)
Local cRet :=  ""
If nVal > 0
	cRet := PADL(cValToChar(NOROUND(nVal,3) * 1000),10,"0")
Else
	cRet := REPLICATE("0",10)
EndIf
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ConjugadaMG
Verifica se a NF de entrada possui Produtos e Serviços
Também preenche a variavel nTotServ com o campo D1_TOTAL do parametro cCodProd
@author Mateus Boiani
@since 02/01/2017
@version 1.0
/*/                
//-------------------------------------------------------------------
Static Function ConjugadaMG(cCodProd)
Local lRet := .F.
Local aArea := GetArea()
Local aAreaSD1 := SD1->(GetArea())
Local cTipoProds := ""
Local aProds := {}
Local nX := 0
Local nTot := 0

Default cCodProd := ""
If !EMPTY(T54->T54_PESSOA) .AND. !EMPTY(T54->T54_XDOC)
	DbSelectArea("SD1")
	DbSetOrder(1) //D1_FILIAL+D1_DOC+D1_SERIE+D1_PESSOA+D1_TIPO+D1_ITEM
	DbSeek(T54->T54_FILIAL + T54->T54_XDOC + T54->T54_SERIE + T54->T54_PESSOA + "1" + SPACE(2), .T. )
	While !EOF() .AND. (T54->T54_FILIAL + T54->T54_XDOC + T54->T54_SERIE + T54->T54_PESSOA + "1") ==;
							SD1->(D1_FILIAL + D1_DOC + D1_SERIE + D1_PESSOA + D1_TIPO)
		cTipoProds += POSICIONE("SB1",1,SD1->D1_CODPROD,"B1_TIPO")
		
		IF !EMPTY(cCodProd) .AND. cCodProd == SD1->D1_CODPROD
			nTotServ := SD1->D1_TOTAL
		EndIf
		AADD(aProds, {D1_CODPROD, POSICIONE("SB1",1,SD1->D1_CODPROD,"B1_TIPO"), D1_TOTAL, D1_CFOP})
		SD1->(DbSkip())
	End
EndIf

For nX := 1 TO LEN(aProds)
	If aProds[nX][2] $ "1|2|3|4|5"
		If nTot < aProds[nX][3]
			nTot := aProds[nX][3]
		EndIf
	EndIf
Next

For nX := 1 TO LEN(aProds)
	If aProds[nX][3] == nTot .AND. aProds[nX][2] $ "1|2|3|4|5"
		cCFOPServ := aProds[nX][4]
		Exit
	EndIf
Next

lRet := ("6" $ cTipoProds .OR. "7" $ cTipoProds ) .AND. ("1" $ cTipoProds .OR. "2" $ cTipoProds .OR. ;
			"3" $ cTipoProds .OR. "4" $ cTipoProds .OR. "5" $ cTipoProds )

RestArea(aAreaSD1)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SINTEGRAList
Retorna em um array os arquivos TXT disponiveis no diretório informado
no parâmetro MV_SINTVIT
@author Mateus Boiani
@since 23/03/2017
@version 1.0
/*/                
//-------------------------------------------------------------------
Static Function SINTEGRAList()
Local nI         := 0
Local aDire       := {}
Local aRet       := {}
Local cDirLay    := Alltrim(SuperGetMV("MV_SINTVIT"))
Local LocDir
Local lHtml      := GetRemoteType() == 5
Local cFileExt := "*.TXT"

If !Empty(cDirLay) .And. RIGHT(cDirLay,1) != "\"
	cDirLay := cDirLay + "\"
EndIF

//Cria pasta no diretório do First
If !(ExistDir(cDirLay))
	Makedir( cDirLay )
EndIf

If 	lHtml
	LocDir := cGetFile(cFileExt, , 1, cDirLay, , , .T., .T.)
	aDire := ({{LocDir}})
Else
	aDire := Directory(cDirLay + cFileExt + "*","D")
EndIf	

For nI := 1 To Len(aDire)
	aAdd(aRet,{cDirLay + aDire[nI][1]})
Next nI
 
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FindProd
Verifica se o código do produto consta nos registros 54, 74 ou 77.
Retorna .T. se SIM e .F. se NÃO
@author Mateus Boiani
@since 13/06/2017
@version 1.0
/*/                
//-------------------------------------------------------------------
Static Function FindProd(cCodProd)
Local lRet := .F.
Local nX := 0
Local aArea := GetArea()
Local aArea54 := T54->(GetArea())
Local aArea74 := T74->(GetArea())
Local aArea77 := T77->(GetArea())

DbSelectArea("T54")
DbGoTop()
While !EOF()
	If ALLTRIM(cCodProd) == T54->T54_PRODUT
		lRet := .T.
		Exit
	EndIf
	DbSkip()
End

If !lRet
	DbSelectArea("T74")
	DbGoTop()
	While !EOF()
		If ALLTRIM(cCodProd) == T74->T74_PRODUT
			lRet := .T.
			Exit
		EndIf
		DbSkip()
	End
EndIf

If !lRet
	DbSelectArea("T77")
	DbGoTop()
	While !EOF()
		If ALLTRIM(cCodProd) == T77->T77_PRODUT
			lRet := .T.
			Exit
		EndIf
		DbSkip()
	End
EndIf

If !lRet .AND. VALTYPE(aT96) == 'A' .AND. !EMPTY(aT96)
	For nX := 1 TO LEN(aT96)
		If LEN(aT96[nX]) >= 7
			IF cCodProd == ALLTRIM(aT96[nX][7])
				lRet := .T.
				Exit
			EndIF
		EndIf
	Next
EndIf

RestArea(aArea54)
RestArea(aArea74)
RestArea(aArea77)
RestArea(aArea)
Return lRet