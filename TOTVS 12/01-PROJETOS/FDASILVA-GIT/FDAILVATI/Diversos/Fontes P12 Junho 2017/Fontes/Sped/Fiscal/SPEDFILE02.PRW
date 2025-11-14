#Include 'Error.ch'
#INCLUDE "PROTHEUS.CH" 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³WtSPEDFile³ Autor ³ Liber De Esteban      ³ Data ³ 22-07-08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Metodo RESULT - Gera arquivo texto no formato SPED Fiscal   ³±±
±±³          ³ com base nas informacoes salvas no TSS, gravadas atraves   ³±±
±±³          ³ do metodo LOAD                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function WtSPEDFile(cFileMsg,cIdEntPar,dDataDe,dDataAte,cFinal,cTxtLog,cFileLog,cFileUsr,cPerfil,cIndAtiv,nLayPar,nKData,dDataInv)

Local	aTotaliza		:=	{0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
Local	aTributos		:=	{}
Local	aClasFis		:=	{"","","",""}
Local	aNcampo			:= 	{{"07","03"},{"04","04"},{"05","05"},{"06","06"},{"08","07"},{"11","08"},{"27","09"},{"14","10"},{"15","11"},{"17","12"},{"16","13"}}
Local	aApurIC			:=	{}
Local	aApurST			:=	{}
Local	aApurIPI		:=	{}
Local	aPartDoc		:=	{}
Local	aReg0015		:=	{}
Local	aReg0150		:=	{}
Local	aReg0190		:=	{}
Local	aReg0200		:=	{}
Local	aReg0400		:=	{}
Local	aReg0450		:=	{}
Local	aReg0460		:=	{}
Local	aRegC100		:=	{}
Local	aRegC170		:=	{}
Local	aRegC510		:=	{}
Local	aReg1510		:=	{}
Local	aRegC590		:=	{}
Local	aRegC790		:=	{}
Local	aRegC791		:=	{}
Local	aRegC700		:=	{}
Local	aRegC600		:=	{}
Local	aRegC601		:=	{}
Local	aRegC610		:=	{}
Local	aRegC690		:=	{}
Local	aRegC320		:=	{}
Local	aRegC321		:=	{}
Local	aRegC190		:=	{}
Local	aRegC390		:=	{}
Local	aRegC490		:=	{}
Local	aRegC495		:=	{}
Local	aRegD190		:=	{}
Local	aRegD300		:=	{}
Local	aRegD301		:=	{}
Local	aRegD310		:=	{}
Local	aRegD410		:=	{}
Local	aRegD411		:=	{}
Local	aRegD420		:=	{}
Local	aRegD590		:=	{}
Local	aRegD690		:=	{}
Local	aRegD695		:=	{}
Local	aRegD696		:=	{}
Local	aRegD697		:=	{}
Local	aRegE116		:=	{}
Local	aRegE250		:=	{}
Local	aRegC300		:=	{}
Local	aRegC310		:=	{}
Local	aRegC500		:=	{}
Local	aReg1500		:=	{}
Local	aRegD610		:=	{}
Local	aRegD600		:=	{}
Local	aRegD510		:=	{}
Local	aRegD500		:=	{}
Local	aRegE500		:=	{}
Local	aRegE510		:=	{}
Local	aRegE530		:=	{}
Local	aRegC110		:=	{}
Local	aRegD110		:=	{}
Local	aRegC130		:=	{}
Local	aReg1400		:=	{}
Local	aArq			:=	{}
Local	cFileName		:=	""
Local	cAlias			:=	""
Local	cChave			:=	""
Local	cEntSai			:=	""
Local	cMsg			:=	""
Local	cPartCTB		:=	""
Local	cEstado			:=	""
Local	cEspecie		:=	""
Local	cSituaDoc		:=	""
Local	cSubTrib		:=	""
Local	lGravaC500 		:=	.F.
Local	lGravaC700 		:=	.F.
Local	lGravaD500		:=	.F.
Local	lGravaD695		:=	.F.
Local	lGrava1500		:=	.F.
Local	lAchouExp		:=	.F.
Local	lAchouBlt		:=	.F.
Local	lAchouImp		:=	.F.
Local	lAchouPro		:=	.F.
Local	lAchouGNR		:=	.F.
Local	lAchouDoc		:=	.F.
Local	lAchouCup		:=	.F.
Local	lAchouLoc		:=	.F.
Local	lAchouEE		:=	.F.
Local	lAchouCom		:=	.F.
Local	lAchouTc		:=	.F.
Local	lAchouGA		:=	.F.
Local	lAchouCTE		:=	.F.
Local	lIcmSt 			:=	.F.
Local	lGr0200			:=	.F.
Local	lGr0150			:=	.F.
Local	lNewDoc 		:=	.T.
Local	lEnd			:=	.F.
Local	lGerouC170		:=	.F.
Local	nX				:=	0
Local	nY				:=	0
Local	nHdlLog			:=	0
Local	nRelac			:=	0
Local 	nItem			:=	0
Local	nIndex			:=	0
Local	nValImp			:=	0
Local	nIsenIcm		:=	0
Local	nApurIpi		:=	0
Local	nPosExt			:=	0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valores nLayout:              ³
//³1 - ATO COTEPE 09/2008        ³
//³2 - ATO COTEPE 19/2008        ³
//³3 - ATO COTEPE 30/2008        ³
//³                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obs.: Incrementar conforme publicacao                          ³
//³o DEFAULT dessa variavel deve ser sempre o layout mais recente ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT nLayPar 		:= 	3

PRIVATE nLayout 		:= 	nLayPar
PRIVATE	cIdEnt			:=	cIdEntPar
PRIVATE	dDataIni		:=	dDataDe
PRIVATE	dDataFim		:=	dDataAte
PRIVATE aLogSPED		:= {}
PRIVATE cAliasSPED		:= {}
PRIVATE cFileMWE		:=	cFileMsg
PRIVATE lGravaLog  		:= .T.
PRIVATE lConLog         := .T.
PRIVATE cHandle    		:= ""
PRIVATE nBytes     		:= 0
PRIVATE cDetalhe   		:= ""
PRIVATE nArq1

MemoWrite(cFileMsg,"Iniciando Geração...")

//Funcao de abertura das tabelas do TSS
InitSped()
OpenTSFTbl()

SPED081->(dbSetOrder(2))

//Determina nome do arquivo de retorno e do arquivo de LOG do metodo
If Empty(cFileUsr)
	cFileName := cIdEnt+"_"+STRZERO(Month(dDataIni),2)+STR(Year(dDataIni),4)
	cFileLog  := cIdEnt+"_"+STRZERO(Month(dDataIni),2)+STR(Year(dDataIni),4)
	cFileName += ".txt"
	cFileLog  += "_RESULT.log"
Else
	nPosExt	  := AT(".TXT",UPPER(cFileUsr))
	If nPosExt == 0
		cFileName := Alltrim(cFileUsr) + ".txt"
		cFileLog  := Alltrim(cFileUsr) + "_RESULT.log"
	Else
		cFileName := Alltrim(cFileUsr)
		cFileLog  := SubStr(cFileUsr,1,nPosExt-1) + "_RESULT.log"
	EndIf
EndIf

If lGravaLog
	MakeDir("/FTP/")
	MakeDir("/FTP/LOGS/")
	nArq1 := MsFCreate ("/FTP/LOGS/"+cFileLog)
	cDetalhe := "|------------------- Relatorio de ocorrencias durante geracao do arquivo de retorno -------------------|" +CHR(13)+CHR(10)+CHR(13)+CHR(10)
	GravaLog( cDetalhe , 100 )         
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do TRB para ser alimentado durante o processamento da rotina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GeraTrb (1, @aArq, @cAlias)

cTxtLog += "Geracao do arquivo de retorno iniciada em " + Time() + CHR(13)+CHR(10)
cFileDest	:=	"\FTP\RESULT\"+cFileName

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Identificacao da entidade                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SPED001")
dbSetOrder(1)
If SPED001->(dbSeek(cIdEnt))
	SPED001A->(dbSeek(cIdEnt))
	Reg0005 (cAlias, cFinal, cPerfil, cIndAtiv)
	cSubTrib := InscSTEnt(SPED001->IE)
	cEstado := SPED001->UF
Else
	MemoWrite(cFileMsg,"Totvs Sped Services - Internal error: Entidade não Cadastrada: " + Alltrim(cIdEnt))
	GeraTrb (2, @aArq, @cAlias)
	Return .T.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Identificacao do contabilista                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Reg0100 (cAlias,cPartCTB)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre arquivos de apuração de ICMS e ICMS-ST da entidade ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MemoWrite(cFileMsg,"Verificando Apurações ICMS/IPI...")
//Sleep(4000) // Aguarda 4 segundos para liberar
ApuraICMS (cAlias, @aApurIC, @aApurST, @aRegE116, @aRegE250, @aReg0460)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre arquivos de apuração de IPI da entidade            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cIndAtiv == "0"
	ApuraIPI (cAlias, @aApurIPI, @aRegE500, @aRegE530)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mapeamento dos equipamentos ECF da entidade             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MemoWrite(cFileMsg,"Verificando Equipamentos ECF...")
//Sleep(3000) // Aguarda 3 segundos para liberar
RegECF (cAlias, @aApurIC, cPerfil, @aReg0190, @aReg0200, cEstado)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtra movimentacoes da entidade                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAliasSPED	:=	GetNextAlias()

BeginSql Alias cAliasSPED

	COLUMN DTEMIS AS DATE
	COLUMN DTES AS DATE
	SELECT	*
	FROM 	SPED008
	WHERE	ID_ENT=%Exp:cIdEnt% AND 
			DTES>=%Exp:dDataIni% AND
			DTES<=%Exp:dDataFim% AND
			%NotDel%
	ORDER BY ID_ENT,DTES,NFID,NUMERO

EndSql

/*cQuery := GetLastQuery()[2]
cTxtLog += "Filtro movimentacoes entidade: "+Alltrim(cQuery) + CHR(13)+CHR(10)
Conout(cQuery)
Conout("Parada 60 segundos")
Sleep(60000) // Aguarda 60 segundos para liberar
Conout("Continua processamento")*/

If !lEnd
	MemoWrite(cFileMsg,"Verificando Documentos Entrada/Saida...")
	//Sleep(7000) // Aguarda 7 segundos para liberar
	DbSelectArea (cAliasSPED)
	Do While !(cAliasSPED)->(Eof ())
		
		If Interrupcao(lEnd)
			Exit
		EndIf
		
		cEspecie	:=	Alltrim((cAliasSPED)->MODELO)
		
		If len(cEspecie) <> 2 .Or. !(cEspecie$"01#1B#02#2D#2E#04#06#07#08#8B#09#10#11#13#14#15#17#16#18#20#21#22#23#24#25#26#27#28#29#55#57")
			//AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Especie invalida: " + cEspecie})
			cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Especie invalida: " + cEspecie
			GravaLog( cDetalhe , 100 )         
			(cAliasSPED)->(DbSkip ())
			Loop
		EndIf
		
		If (cEspecie$"2D#2E" .And. cEstado <> "BA") .Or. (cEspecie$"13#14#15#16" .And. !Empty((cAliasSPED)->CAIXA))
			//AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Os documentos de especie 2D, 2E, 13, 14, 15 ou 16 devem ser passados no registro C425 (associados a um equipamento ECF)"})
			cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Os documentos de especie 2D, 2E, 13, 14, 15 ou 16 devem ser passados no registro C425 (associados a um equipamento ECF)"
			GravaLog( cDetalhe , 100 ) 
			(cAliasSPED)->(DbSkip ())
			Loop
		EndIf
		
		cChave		:=	cIdEnt+(cAliasSPED)->NFID
		lNewDoc 	:=	.T.
		cEntSai		:=	Soma1((cAliasSPED)->TPOPER)
		cSituadoc	:=	(cAliasSPED)->SITUAC
		nItem		:=	1
		nIsenIcm	:=	0
		nRelac++
		
		aTotaliza	:=	{0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
		aRegC130	:=	{"C130", 0, 0, 0, 0, 0, 0, 0}
		
		aRegC500	:=	{}
		aRegC510	:=	{}
		aReg1500	:=	{}
		aReg1510	:=	{}
		aRegC100	:=	{}
		aRegC190	:=	{}
		aRegC390	:=	{}
		aRegC490	:=	{}
		aRegC590	:=	{}
		aRegD190	:=	{}
		aRegD590	:=	{}
		aRegD110	:=	{}
		aRegC110	:=	{}
		aRegD500	:=	{}
		aRegD510	:=	{}
		lGravaC500	:=	.F.
		lGravaC700	:=	.F.
		lGravaD500	:=	.F.
		lGravaD695	:=	.F.
		lGrava1500	:=	.F.
		lGr0150		:=	.F.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posicionando tabelas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !SPED008A->(dbSeek(cIdEnt+(cAliasSPED)->NFID)) .And. (cEspecie<>"18") // Para especie 18 nao precisa de itens
//			AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Documento sem itens"})
			cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Documento sem itens"
			GravaLog( cDetalhe , 100 ) 
			(cAliasSPED)->(DbSkip ())
			Loop
		EndIf
		
		aPartDoc	:=	InfPartDoc ((cAliasSPED)->IDPART)
		lAchouExp	:=	SPED081->(DbSeek (cChave))
		If lAchouExp
			lAchouExp := SPED080->(DbSeek (cIdEnt+SPED081->NRODE+DToS(SPED081->DTDE)))
		EndIf
		lAchouImp	:=	SPED013->(DbSeek (cChave))
		lAchouPro	:=	SPED024->(DbSeek (cChave))
		lAchouGNR	:=	SPED025->(DbSeek (cChave))
		lAchouDoc	:=	SPED026->(DbSeek (cChave))
		lAchouCup	:=	SPED027->(DbSeek (cChave))
		lAchouLoc	:=	SPED028->(DbSeek (cChave))
		lAchouEE	:=	SPED010->(DbSeek (cChave))
		lAchouTc	:=	SPED011->(DbSeek (cChave))
		lAchouGA	:=	SPED012->(DbSeek (cChave))
		lAchouBlt 	:=	SPED042->(DbSeek (cChave))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Processando os itens do documento fiscal.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do While !SPED008A->(Eof ()) .And. cChave==SPED008A->ID_ENT+SPED008A->NFID
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inicializacao de variaveis utilizadas no processamento do item³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRegC170	:= 	{}
			aTributos 	:= 	{}
			//aClasFis	:=	{"041",IIf(cEntSai=="2","53","03"),"08","08"}
			aClasFis	:=	{"","","",""}
			nVlPisSt	:=	0
			nVlCofSt	:=	0
			cChaveIte	:=	cChave+SPED008A->NUMITE
			lGr0200		:=	.F.
			lAchouCTE	:=	SPED029->(DbSeek (cChaveIte))
			lAchouCom	:=	SPED030->(DbSeek (cChaveIte))
			lAchouMed	:=	SPED031->(DbSeek (cChaveIte))
			lAchouArm	:=	SPED032->(DbSeek (cChaveIte))
			lAchouVei	:=	SPED033->(DbSeek (cChaveIte))

			//Adiciona Tributos do item num array
			If SPED023->(dbSeek (cChaveIte))
				lIcmSt := .F.
				Do While !SPED023->(EOF()) .And. SPED023->ID_ENT+SPED023->NFID+SPED023->NUMITE == cChaveIte
					nValImp := SPED023->VLR
					If SPED023->TPTRIB $ "01/02"		// ICMS/ICMS - ST
						If SPED023->TPTRIB == "02"
							lIcmSt := .T.
							aClasFis[1] := SPED023->CST
						EndIf
						If !lIcmSt
							aClasFis[1] := SPED023->CST
						EndIf
						If	"040" $ SPED023->CST		// ICMS isento
							nIsenIcm +=	SPED023->VLR
							nValImp  := 0
						EndIf
					ElseIf SPED023->TPTRIB $ "03" 		// IPI
						aClasFis[2] := SPED023->CST
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³REGISTRO E510 - CONSOLIDACAO DOS VALORES DE IPI POR CFOP E CODIGO DE SITUACAO TRIBUTARIA³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RegE510 (@aRegE510, cSituaDoc, @aApurIPI)
						If SPED023->CST $ "02/52"		// IPI isento
							nValImp  := 0
						EndIf

					ElseIf SPED023->TPTRIB $ "04/09/10" // ISS/IR/PREV
						If cEntSai == "2"
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³REGISTRO C130 - ISS/IR/PREV ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RegC130 (@aRegC130, SPED023->TPTRIB)
						EndIf
						If SPED023->TPTRIB == "04"		// ISS
							If cEntSai == "2" .And. cEspecie == "01"
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³REGISTRO C172 - OPERACOES COM ISS³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								RegC172 (cAlias, nRelac, nItem)
							EndIf
						EndIf
					ElseIf SPED023->TPTRIB $ "05/06"	// PIS/PIS - ST
						aClasFis[3] := SPED023->CST
						If SPED023->TPTRIB == "06"		// PIS
							nVlPisSt := SPED023->VLR
						EndIf
						If SPED023->CST $ "07"			// Isento
							nValImp  := 0
						EndIf
					ElseIf SPED023->TPTRIB $ "07/08"	// COFINS/COFINS - ST
						aClasFis[4] := SPED023->CST
						If SPED023->TPTRIB == "08"		// COFINS
							nVlCofSt := SPED023->VLR
						EndIf
						If SPED023->CST $ "07"	 		// Isento
							nValImp  := 0
						EndIf
					Else
						//AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - Item: "+Alltrim(SPED008A->NUMITE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Codigo de Imposto invalido: " + Alltrim(SPED023->TPTRIB)})
						cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - Item: "+Alltrim(SPED008A->NUMITE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Codigo de Imposto invalido: " + Alltrim(SPED023->TPTRIB)
						GravaLog( cDetalhe , 100 ) 
					EndIf
					AADD(aTributos,{SPED023->TPTRIB,SPED023->CST,SPED023->BASE,SPED023->ALIQ,nValImp})
					SPED023->(dbSkip())
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Estrutura do array aTributos:                                                          ³
					//|{Tributo,Situacao tribitaria,Valor Base,Aliquota,Valor tributo}                        |
					//|                                                                                       |
					//|Valores TPTRIB:                                                                        |
					//|01=ICMS,02=ICMS/ST,03-IPI,04=ISS,05=PIS,06=PIS/ST,07=COFINS,08=COFINS/ST,09=IR,10=PREV |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				EndDo
			EndIf
			
			If SPED008A->VLRTOTAL > 0 .And. !Empty(SPED008A->CODMUN) .And. len(Alltrim(SPED008A->CODMUN)) == 7 .And. Substr(SPED008A->CODMUN,1,2) <> "00"
				Reg1400 (@aReg1400)
				lGr0200 := .T.
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³REGISTRO C170 - ITENS DO DOCUMENTO FISCAL³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//Processo para todos, mas somente gravo para os modelos 01, 1B, 04 e 55
			lGerouC170 := RegC170 (cAlias, nRelac, nItem, @aRegC170, cEspecie, cEntSai, nApurIpi, cSituaDoc, aTributos, aClasFis, @lGr0200, (cAliasSPED)->EMIT)
			
			If lAchouExp .And. !(cSituaDoc$"02#03#04#05")
				Reg1105 (cAlias, SPED080->NRODE, cEspecie)
				If SPED080->NATEXP == "1" // So para exportacao indireta
					Reg1110 (cAlias, SPED080->NRODE, aPartDoc, cEspecie, @aReg0150)
				EndIf
			EndIf
			
			If (cEspecie$"01#1B#02#2D#04#06#21#22#28#29#55")
				
				If (cEspecie$"01#1B#04#55")

					If lGerouC170
						If !(cSituaDoc$"02#03#04#05")
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³REGISTRO 0400 - TABELA DE NATUREZA DA OPERACAO/PRESTACAO³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If !SPED005->(dbSeek (cIdEnt+SPED008A->CODNAT))
								//AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - Item: "+Alltrim(SPED008A->NUMITE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+" .Nao foi encontrada a natureza: " + Alltrim(SPED008A->CODNAT)})
								cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - Item: "+Alltrim(SPED008A->NUMITE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+" .Nao foi encontrada a natureza: " + Alltrim(SPED008A->CODNAT)
								GravaLog( cDetalhe , 100 ) 
							Else
								Reg0400 (SPED008A->CODNAT, @aReg0400)
							EndIf
						EndIf
						
						If (cEspecie$"01#55")
							If cEntSai == "1"
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³REGISTRO C171 - Armazenamento de Combustivel³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If lAchouCom .And. !(cSituaDoc$"02#03#04#05")
									RegC171 (cAlias, nRelac, nItem)
								EndIf
							Else
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³REGISTRO C173 - OPERACOES COM MEDICAMENTOS³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If lAchouMed .And. !(cSituaDoc$"02#03#04#05")
									RegC173 (cAlias, nRelac, nItem)
								EndIf
								If (cEspecie$"01")
									If lAchouArm .And. cEntSai == "2" .And. !(cSituaDoc$"02#03#04#05")
										RegC174 (cAlias, nRelac, nItem)
									EndIf
									If SPED035->(dbSeek(cChaveIte))
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³REGISTRO C177 - OPERACOES COM PRODUTOS SUJEITOS A SELO DE CONTROLE IPI |
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										RegC177 (cAlias, nRelac, nItem)
									EndIf
									If SPED037->(dbSeek(cChaveIte))
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³REGISTRO C179 - INFORMACES COMPLEMENTARES ST |
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										RegC179 (cAlias, nRelac, nItem)
									EndIf
								EndIf
							EndIf
							//
							If lAchouVei .And. !(cSituaDoc$"02#03#04#05")
								RegC175 (cAlias, nRelac, nItem)
							EndIf
							//
							If SPED034->(dbSeek(cChaveIte))
								RegC176 (cAlias, nRelac, nItem)
							EndIf
						EndIf
						//
						If SPED036->(dbSeek(cChaveIte)) .And. cEntSai == "2"
							RegC178 (cAlias, nRelac, nItem)
						EndIf
						
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³REGISTRO C190 - REGISTRO ANALITICO DO DOCUMENTO ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					RegC190 (aRegC170, @aRegC190, cSituaDoc, @aApurIC, @aApurST)
					
				ElseIf (cEspecie$"02") .And. cEntSai == "2" //.And. Empty((cAliasSPED)->CAIXA)
					If cPerfil == "B"
						If !(cSituaDoc$"02#03#04#05")
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³REGISTRO C320 - REGISTRO ANALITICO DO RESUMO DIARIO DAS NOTAS FISCAIS DE VENDA A CONSUMIDOR(MODELO 02)³
							//³REGISTRO C321 - ITENS DO RESUMO DIARIO DOS DOCUMENTOS(MODELO 02)                                      ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							C320C321 (cSituaDoc, aRegC170, @aRegC320, @aRegC321, @aApurIC, DTOS((cAliasSPED)->DTES), @aReg0460)
							lGr0200 := .T.
						EndIf
					ElseIf nLayout >= 2 /*Ato Cotepe 19/2008*/ .And. !(cSituaDoc$"02#03#04#05") // Nao gerar para cancelados
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³REGISTRO C370 - ITENS DO DOCUMENTO (MODELO 02)                                          ³
						//³REGISTRO C390 - REGISTRO ANALITICO DAS NOTAS FISCAIS DE VENDA A CONSUMIDOR (CODIGO 02)  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RegC370 (cAlias, nRelac, aRegC170, nItem)
						RegC390 (aRegC170, @aRegC390, cSituaDoc, @aApurIC)
						lGr0200 := .T.
					EndIf
                
				ElseIf (cEspecie$"2D#02") .And. cEntSai == "2" .And. !(cSituaDoc$"02#03#04#05")
					/*If nPosEcf > 0
						If cPerfil == "A"
							RegC470(cAlias, aRegC400[nPosEcf][5], aRegC170, DTOS((cAliasSPED)->DTES))
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³REGISTRO C490 - REGISTRO ANALITICO DO DOCUMENTO³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RegC490 (aRegC170, @aRegC490, cSituaDoc, @aApurIC, aRegC400[nPosEcf][5], DTOS((cAliasSPED)->DTES))
					EndIf*/
				
				ElseIf (cEspecie$"06#28#29")
					
					If nLayout >= 2 .And. cEspecie=="06" .And. !(cSituaDoc$"02#03#04#05") .And. lAchouEE .And. Substr(aRegC170[1][11],1,1) $ "2/6"
						lGrava1500 := .T.
						Reg1510 (cAlias, nRelac, aRegC170, @aReg1510, nItem, lAchouCTE, @aReg0150)
					Else
						If cEntSai=="2" .And. cEspecie=="06" .And. !(cSituaDoc$"02#03#04#05") .And. lAchouEE .And. !Empty(SPED010->CHVCD115) .And. !Empty(SPED010->NOMV115)
							RegC790 (@aRegC790,@aRegC791,aRegC170,cSituaDoc,@aApurIC,@aApurST)
							lGravaC700 := .T.
						Else
							//Condicoes para geracao do registro C500
							If ((cPerfil == "A") .Or. (cEntSai == "1" .And. cPerfil == "B")) .And. (cEspecie$"06#28")
								lGravaC500 := .T.
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³REGISTRO C510 - ITENS DO DOCUMENTO (MODELO 06)³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If !(cSituaDoc$"02#03#04#05")
									RegC510 (cAlias, nRelac, aRegC170, aPartDoc, @aRegC510, nItem, lAchouCTE, lGravaC500, cEntSai, cEspecie, @lGr0200, @aReg0150)
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³REGISTRO C590 - REGISTRO ANALITICO DOS DOCUMENTOS FISCAIS (MODELOS 06 E 28)    ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									RegC590 (@aRegC590,aRegC170,cSituaDoc,@aApurIC,@aApurST)
								EndIf
							ElseIf cEntSai == "2" .And. cPerfil == "B"
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³REGISTRO C600 - CONSOLIDACAO DE NOTAS FISCAIS/CONTA DE ENERGIA ELETRICA (MODELO 06)|
								//³REGISTRO C610 - ITENS DO DOCUMENTO CONSOLIDADO (MODELO 06)                         ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								C600C610 (cAlias, aRegC170, @aRegC600, @aRegC601, @aRegC610, @aRegC690, lAchouCTE, lAchouEE, lAchouGA, aPartDoc, @aApurIC, @aApurST, lNewDoc)
								lGr0200 := .T.
							EndIf
						EndIf
					EndIf
					
				ElseIf (cEspecie$"21#22")
				
					If cEntSai=="2" .And. !(cSituaDoc$"02#03#04#05") .And. lAchouCom .And. !Empty(SPED011->CHVCD115) .And. !Empty(SPED011->NOMV115)
						RegD696 (@aRegD696,@aRegD697,aRegC170,cSituaDoc,@aApurIC,@aApurST)
						lGravaD695 := .T.
					Else
						//Condicoes para geracao do registro D500
						If (cEntSai == "2" .And. cPerfil == "A") .Or. (cEntSai == "1")
							lGravaD500 := .T.
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³REGISTRO D510 - ITENS NOTA FISCAL DE SERVICO DE COMUNICACAO (MODELO 21) E NOTA FISCAL DE SERVICO DE TELECOMUNICACAO (MODELO 22)³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RegD510 (cAlias, nRelac, aRegC170, aPartDoc, @aRegD510, nItem, lAchouCTE, @aReg0150, cEntSai, lGravaD500)
							lGr0200 := .T.
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³TERMINAL FATURADO (MODELO 21 E 22)³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If cEntSai == "2" .And. !(cSituaDoc$"02#03#04#05") .And. SPED011A->(DBSeek(cChave))
								RegD530 (cAlias, nRelac)
							EndIf
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³REGISTRO D590 - REGISTRO ANALITICO DO DOCUMENTO³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RegD590 (aRegC170, @aRegD590, @aApurIC, @aApurST, cSituaDoc)
						ElseIf cEntSai == "2" .And. cPerfil == "B"
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³REGISTRO D600 - CONSOLIDACAO DE NOTAS FISCAIS COMUNICACAO/TELECOM (MODELO 21/22)   |
							//³REGISTRO D610 - ITENS DO DOCUMENTO CONSOLIDADO (MODELO 21/22)                      ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							D600D610 (cAlias, aRegC170, lAchouCTE, lAchouTc, @aRegD600, @aRegD610, @aRegD690, @aApurIC, @aApurST, aPartDoc[7],lNewDoc)
							lGr0200 := .T.
						EndIf
					EndIf
				EndIf
			
			ElseIf (cEspecie$"07#08#8B#09#10#11#26#27")
			
				If cEntSai == "2" .And. cEspecie=="07"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³REGISTRO D110 - NOTA FISCAL DE SERVICO DE TRANSPORTE (MODELO 07)³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					RegD110 (cAlias, @aRegD110, nRelac)
					lGr0200 := .T.
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³REGISTRO D190 - REGISTRO ANALITICO DO DOCUMENTO³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RegD190 (aRegC170,@aRegD190,@aApurIC,cSituaDoc)
			ElseIf (cEspecie$"13#14#15#16")
				If lAchouBlt
					If Empty(SPED042->IDRMD)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³REGISTRO D300 - CONSOLIDACAO DE BILHETES DE PASSAGEM (MODELOS 13,14,15 e 16)       |
						//³REGISTRO D310 - ITENS DO DOCUMENTO CONSOLIDADO (MODELOS 13,14,15 e 16)             ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						D300D310 (aRegC170, @aRegD300, @aRegD301, @aRegD310, @aApurIC, lNewDoc, @aReg0460)
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³REGISTRO D410 - DOCUMENTOS INFORMADOS (MODELOS 13, 14, 15 e 16)                    |
						//³REGISTRO D411 - DOCUMENTOS CANCELADOS (MODELOS 13,14,15 e 16)                      ³
						//³REGISTRO D411 - COMPLEMENTOS DOS DOCUMENTOS INFORMADOS (MODELOS 13,14,15 e 16)     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						D410D420 (aRegC170, @aRegD410, @aRegD411, @aRegD420, lNewDoc, @aApurIc)
					EndIf
				Else
					//AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Complemento de Bilhetes de Passagem nao encontrado"})
					cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Complemento de Bilhetes de Passagem nao encontrado"
					GravaLog( cDetalhe , 100 ) 
				EndIf
			ElseIf cEspecie<>"18"
				//AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Esse modelo de nota não gera registros na EFD"})
				cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Esse modelo de nota não gera registros na EFD"
				GravaLog( cDetalhe , 100 ) 
			EndIf
			
			If len(aRegC170[1]) > 0
				aTotaliza[1] += aRegC170[1][13]	// Base ICMS
				aTotaliza[2] += aRegC170[1][15]	// Vlr ICMS
				aTotaliza[3] += aRegC170[1][16]	// Base ICMS - ST
				aTotaliza[4] += aRegC170[1][18]	// Vlr ICMS - ST
				aTotaliza[5] += aRegC170[1][24]	// Vlr IPI
				aTotaliza[6] += aRegC170[1][30]	// Vlr PIS
				aTotaliza[7] += aRegC170[1][36]	// Vlr COFINS
				aTotaliza[8] += nVlPisSt			// Vlr PIS - ST
				aTotaliza[9] += nVlCofSt			// Vlr COFINS - ST
				aTotaliza[10] += nIsenIcm			// ICMS Isento
			EndIf
			
			lNewDoc := .F.
			
			If lGr0200
				If Empty(SPED008A->CODITE)
					//AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - Item: "+Alltrim(SPED008A->NUMITE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Campo CODITEM em branco"})
					cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - Item: "+Alltrim(SPED008A->NUMITE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Campo CODITEM em branco"
					GravaLog( cDetalhe , 100 ) 
				Else
					If !SPED004->(dbSeek (cIdEnt+SPED008A->CODITE))
						//AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - Item: "+Alltrim(SPED008A->NUMITE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado CODITEM: " + Alltrim(SPED008A->CODITE)})
						cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - Item: "+Alltrim(SPED008A->NUMITE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado CODITEM: " + Alltrim(SPED008A->CODITE)
						GravaLog( cDetalhe , 100 ) 
					Else 
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Grava Unidade de Medida com o registro posicionado no SPED004³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !Empty(SPED004->UM)
							Reg0190(cAlias,@aReg0190)
							//Se a unidade de medida do documento for diferente da cadastrada no produto (SPED004)
							If !Empty(SPED008A->UM) .And. SPED004->UM <> SPED008A->UM
								Reg0190(cAlias,@aReg0190,SPED008A->UM)
							EndIf
						EndIf
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³REGISTRO 0200 - TABELA DE IDENTIFICACAO DO ITEM³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If aScan (aReg0200, {|aX| aX[2]==SPED008A->CODITE}) == 0
							Reg0200(cAlias,@aReg0200,@aReg0190)
						EndIf
					EndIf
				EndIf
			EndIf
			
			nItem++
			SPED008A->(dbSkip())
		EndDo	//ENDDO do item
		
		If !(cSituaDoc$"02#03#04#05") .And. aTotaliza[4] > 0 .And. !Empty((cAliasSPED)->UF) .And.;
		   (cAliasSPED)->UF $ cSubTrib .And. (aScan (aReg0015, {|aX| aX[2]==(cAliasSPED)->UF})==0)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³REGISTRO 0015 - DADOS DO CONTRIBUINTE SUBSTITUTO              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reg0015 (cSubTrib, @aReg0015, (cAliasSPED)->UF)
		EndIf
		
		If Interrupcao(lEnd)
			Exit
		EndIf
//aquio		
		If (cEspecie$"01#1B#02#2D#04#06#21#22#28#29#55")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³REGISTRO C100 - NOTA FISCAL CODIGO 01, NOTA FISCAL PRODUTOR CODIGO 04³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//Processo para todos, mas somente gravo para os modelos 01, 1B, 04 e 55
			RegC100 (cAlias, nRelac, @aRegC100, aTotaliza, @lGr0150)

			If (cEspecie$"01#1B#04#55")
				If lAchouExp .And. !(cSituaDoc$"02#03#04#05")
					Reg1100 (cAlias, SPED080->NRODE)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³REGISTRO C111 - PROCESSO REFERENCIADO               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lAchouPro .And. !(cSituaDoc$"02#03#04#05")
					RegC111 (cAlias, nRelac, @aRegC110,@aReg0450)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³REGISTRO C112 - TABELA DE OBSERVACOES               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lAchouGNR .And. !(cSituaDoc$"02#03#04#05")
					RegC112 (cAlias, nRelac, @aRegC110,@aReg0450)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³REGISTRO C113 - DOCUMENTO FISCAL REFERENCIADO³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lAchouDoc .And. !(cSituaDoc$"02#03#04#05")
					RegC113 (cAlias, nRelac, cEntSai, @aRegC110, @aReg0150, @aReg0450)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³REGISTRO C114 - CUPOM FISCAL REFERENCIADO    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lAchouCup .And. !(cSituaDoc$"02#03#04#05")
					RegC114 (cAlias, nRelac, @aRegC110,@aReg0450)
				EndIf
				If (cEspecie$"01#1B#04") .And. cEntSai == "2"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³REGISTRO C115 - LOCAL DE COLETA ENTREGA      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lAchouLoc .And. !(cSituaDoc$"02#03#04#05")
						RegC115 (cAlias, nRelac, @aRegC110,@aReg0450)
					EndIf
				EndIf
				//
				If cEntSai == "2" .And. !(cSituaDoc$"02#03#04#05") .And. (cEspecie$"01#04")
					If SPED014->(DbSeek (cChave))
						If Empty(SPED014->IDAUTSEF) .And. Empty(SPED014->NUMPASFI)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³REGISTRO C160 - VOLUMES TRANSPORTADOS               ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RegC160 (cAlias, nRelac, @aReg0150)
						ElseIf (cEspecie$"01")
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³REGISTRO C165 - TRANSPORTE DE COMBUSTIVEIS          ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RegC165 (cAlias, nRelac, @aReg0150)
						EndIf
					EndIf
				EndIf
				If (cEspecie$"01") .And. !(cSituaDoc$"02#03#04#05")
					If SPED022->(DbSeek (cChave))
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³REGISTRO C140 - FATURA e C141 - VENCIMENTO DA FATURA³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						C140C141 (cAlias, nRelac)
					EndIf
					If cEntSai == "1" .And. lAchouImp
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³REGISTRO C120 - DECLARACAO/BASE DE CALCULO DE IMPORTACAO (MODELO 01)³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RegC120 (cAlias, nRelac)
					EndIf
				EndIf
				
				If cEntSai == "2" .And. !(cSituaDoc$"02#03#04#05")
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³GRAVACAO - REGISTRO C130 - ISS³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If (aRegC130[4]+aRegC130[6]+aRegC130[8]>0)
						GrvRegTrb (cAlias, nRelac, {aRegC130})
					EndIf
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³GRAVACAO - REGISTRO C190 - REGISTRO ANALITICO DO DOCUMENTO³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !(cSituaDoc$"02#03#04#05") // Nao gerar para cancelados
					GrvRegTrb (cAlias, nRelac, aRegC190)
					
					If (cEspecie$"01#1B#55")	//Somente para o Modelo 01 e 55
						If SPED009->(dbSeek(cChave))
							While !SPED009->(EOF()) .And. SPED009->ID_ENT+SPED009->NFID == cChave
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³REGISTRO C195 - OBSERVACOES DO LANCAMENTO FISCAL    ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								RegC195 (cAlias,nRelac,SPED009->CODOBS)
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³REGISTRO 0460 - TABELA DE OBSERVACOES DO LANCAMENTO FISCAL      ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If SPED009A->(dbSeek(cChave))
									Reg0460 (@aReg0460,SPED009A->CODOBS)
									While !SPED009A->(EOF()) .And. cChave+SPED009->CODOBS==SPED009A->(ID_ENT+NFID+CODOBS)
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³REGISTRO C197 - OUTRAS OBRIGACOES TRIBUTARIAS, AJUSTES E INFORMACOES DE VALORES PROVENIENTES DE DOCUMENTO FISCAL  ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										RegC197 (cAlias,nRelac,SPED009A->CODOBS)								
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Guarda valores para gravar registros de apuracao de ICMS |
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										If !(cSituaDoc $ "01/07")
											ApuraLNF(SPED009A->CODAJU,SPED009A->VLRICMS,(cAliasSPED)->DTES,SPED008A->CFOP,@aApurIC,@aApurST)
										EndIf
										//
										SPED009A->(dbSkip())
									Enddo
								EndIf
								SPED009->(dbSkip())
							EndDo
						EndIf
					EndIf
					
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³GRAVACAO - REGISTRO C110 - INFORMACAO COMPLEMENTAR        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				GrvRegTrb (cAlias, nRelac, aRegC110)
			
			ElseIf (cEspecie$"02") .And. cEntSai == "2" //.And. Empty((cAliasSPED)->CAIXA)
				If cPerfil == "B"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³REGISTRO C300 - RESUMO DIARIO DAS NOTAS FISCAIS DE VENDA A CONSUMIDOR(MODELO 02)³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					RegC300 (aRegC100, aRegC300, aRegC310, DTOS((cAliasSPED)->DTES))
				ElseIf nLayout >= 2 /*Ato Cotepe 19/2008*/ .And. !(cSituaDoc$"02#03#04#05") // Nao gerar para cancelados
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³REGISTRO C350 - NOTA FISCAL DE VENDA A CONSUMIDOR (CODIGO 02)   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					RegC350 (cAlias, nRelac, aRegC100, aPartDoc)
					GrvRegTrb (cAlias, nRelac, aRegC390)
				EndIf
			ElseIf (cEspecie$"2D") .And. cEntSai == "2"
				/*If nPosEcf > 0
					If cPerfil == "A"
						RegC460(cAlias, aRegC400[nPosEcf][5], aRegC100, DTOS((cAliasSPED)->DTES), aPartDoc)
					EndIf
				Else
					AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Registro de equipamento ECF nao encontrado: " + Alltrim((cAliasSPED)->CAIXA)})
				EndIf
				
				For nX := 1 to len(aRegC490)
					aRegC49Gr	:=	{{"C490"}}
					nPos := Len (aRegC49Gr)
					For nY := 3 to len(aRegC490[nX])
						AADD (aRegC49Gr[nPos],aRegC490[nX][nY])
					Next
					GrvRegTrb (cAlias,aRegC490[nX][1],aRegC49Gr,aRegC490[nX][2])
				Next*/
			
			ElseIf (cEspecie$"06#28#29")
				If aRegC100[1][5] == "06" .And. !lAchouEE
					//AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - Item: "+Alltrim(SPED008A->NUMITE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrada complemento de NF de energia eletrica"})
					cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - Item: "+Alltrim(SPED008A->NUMITE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrada complemento de NF de energia eletrica"
					GravaLog( cDetalhe , 100 ) 
				ElseIf aRegC100[1][5] == "28" .And. !lAchouGA
					//AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - Item: "+Alltrim(SPED008A->NUMITE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrada complemento de NF de consumo de gas"})
					cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - Item: "+Alltrim(SPED008A->NUMITE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrada complemento de NF de consumo de gas"
					GravaLog( cDetalhe , 100 ) 
				EndIf
				If lGravaC700
					RegC700 (@aRegC700)
				ElseIf lGravaC500
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³REGISTRO C500 - NOTA FISCAL/CONTA ENERGIA ELETRICA (MODELO 06)³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					RegC500 (cAlias, nRelac, aRegC100, @aRegC500, nItem, lAchouEE, lAchouGA, @aReg0450)
					lGr0150 := .T.
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Gravacao do REGISTRO C590   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !(cSituaDoc$"02#03#04#05")
						GrvRegTrb (cAlias,nRelac,aRegC590)
					EndIf
				EndIf
				
				If lGrava1500
					Reg1500 (cAlias, nRelac, aRegC100, @aReg1500, nItem, lAchouEE, @aReg0450)
				EndIf
				
			ElseIf (cEspecie$"21#22")	//Somente para o Modelo 21 e 22
				If lGravaD695
					RegD695 (@aRegD695)
				ElseIf lGravaD500
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³REGISTRO D500 - NOTA FISCAL DE SERVICO DE COMUNICACAO (MODELO 21) E NOTA FISCAL DE SERVICO DE TELECOMUNICACAO (MODELO 22)³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					RegD500 (cAlias, nRelac, aRegC100, @aRegD500, nItem, @aReg0450)
					lGr0150 := .T.
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³GRAVACAO - REGISTRO D590 - REGISTRO ANALITICO DO DOCUMENTO³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					GrvRegTrb (cAlias, nRelac, aRegD590)
				EndIf
			EndIf

		ElseIf (cEspecie$"#07#08#8B#09#10#11#26#27")
			
			RegD100 (cAlias, cEntSai, aTotaliza, nRelac, @aReg0450)
			lGr0150 := .T.

			If cEntSai=="2" // Somente o prestador deve informar estes registros
				If (cEspecie$"07")
					If SPED016->(DBSeek(cChave))
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³REGISTRO - D120 COMPLEMENTO DA NOTA FISCAL (MODELO 07)³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RegD120 (cAlias, nRelac)
					Else
						//AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado complemento do Conhecimento Modelo " + cEspecie + " para geracao do registro D120"})
						cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado complemento do Conhecimento Modelo " + cEspecie + " para geracao do registro D120"
						GravaLog( cDetalhe , 100 ) 
					EndIf
				ElseIf (cEspecie$"08#08B#09#10#11#26#27")
					If (cEspecie$"08#08B")
						If SPED017->(DBSeek(cChave))
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³REGISTRO D130 - COMPLEMENTO DO CONHECIMENTO RODOVIARIO (MODELO 08)³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RegD130 (cAlias, nRelac, @aReg0150)
						Else
							//AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado complemento do Conhecimento Modelo " + cEspecie + " para geracao do registro D130"})
							cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado complemento do Conhecimento Modelo " + cEspecie + " para geracao do registro D130"
							GravaLog( cDetalhe , 100 ) 
						EndIf
					ElseIf (cEspecie$"09")
						If SPED018->(DBSeek(cChave))
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³REGISTRO D140 - COMPLEMENTO DO CONHECIMENTO AQUAVIARIO (MODELO 09)³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RegD140 (cAlias, nRelac, @aReg0150)
						Else
							//AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado complemento do Conhecimento Modelo " + cEspecie + " para geracao do registro D140"})
							cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado complemento do Conhecimento Modelo " + cEspecie + " para geracao do registro D140"
							GravaLog( cDetalhe , 100 ) 
						EndIf
					ElseIf (cEspecie$"10")
						If SPED019->(DBSeek(cChave))
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³REGISTRO D150 - COMPLEMENTO DO CONHECIMENTO AEREO (MODELO 10)³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RegD150 (cAlias, nRelac)
						Else
							//AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado complemento do Conhecimento Modelo " + cEspecie + " para geracao do registro D150"})
							cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado complemento do Conhecimento Modelo " + cEspecie + " para geracao do registro D150"
							GravaLog( cDetalhe , 100 )
						EndIf
					ElseIf (cEspecie$"26")
						If SPED020->(DBSeek(cChave))
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³REGISTRO D170 - COMPLEMENTO DO CONHECIMENTO MULTIMODAL (MODELO 26)³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RegD170 (cAlias, nRelac, @aReg0150)
						Else
							//AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado complemento do Conhecimento Modelo " + cEspecie + " para geracao do registro D170"})
							cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado complemento do Conhecimento Modelo " + cEspecie + " para geracao do registro D170"
							GravaLog( cDetalhe , 100 )

						EndIf
						If SPED021->(DBSeek(cChave))
							RegD180 (cAlias, nRelac)
						EndIf
					EndIf
					If SPED015->(DBSeek(cChave))
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³REGISTRO D160 - CARGA TRANSPORTADA (MODELO 08)     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RegD160 (cAlias, nRelac, cChave)
						If SPED015A->(DBSeek(cChave)) .And. cPerfil == "A"
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³REGISTRO D161 - LOCAL DE COLETA ENTREGA            ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RegD161 (cAlias, nRelac)
						EndIf
						If nLayout >= 3 //Ato Cotepe 30/2008
							If SPED015B->(DBSeek(cChave))
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³REGISTRO D162 - IDENTIFICACAO DOS DOCUMENTOS FISCAIS³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								RegD162 (cAlias, nRelac, cChave)
							Else
								//AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foram encontrados os documentos do Frete para geraçao do D162"})
								cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foram encontrados os documentos do Frete para geraçao do D162"
								GravaLog( cDetalhe , 100 )
							EndIf
						EndIf
					Else
						//AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado complemento do Conhecimento Modelo " + cEspecie + " para geracao do registro D160"})
						cDetalhe := "Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado complemento do Conhecimento Modelo " + cEspecie + " para geracao do registro D160"
						GravaLog( cDetalhe , 100 )
					EndIf

				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³GRAVACAO - REGISTRO D190 - REGISTRO ANALITICO DO DOCUMENTO³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			GrvRegTrb (cAlias, nRelac, aRegD190)
		ElseIf (cEspecie$"18")
			RegD400 (cAlias, aTotaliza, @aApurIC)
			lGr0150 := .T.
		EndIf
		
		If lGr0150 .And. len(aPartDoc) > 0 .And. !Empty(aPartDoc[1])
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³REGISTRO 0150 - TABELA DE CADASTRO DE PARTICIPANTES³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (nPos := aScan (aReg0150, {|aX| aX[2]==aPartDoc[1]})==0)
				Reg0150 (@aReg0150, aPartDoc)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³REGISTRO 0175 - ALTERACOES NO CADASTRO DE PARTICIPANTES³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SPED003A->(dbSeek (cIdEnt+aPartDoc[1]))
					While SPED003A->ID_ENT == cIdEnt .And. SPED003A->ID_PART == aPartDoc[1] .And. SPED003A->DTALT >= dDataIni .And. SPED003A->DTALT <= dDataFim
						If (nCmp := ASCAN(aNcampo,{|x| x[1]==STRZERO(SPED003A->NCAMPO,2)})) > 0
							Reg0175 (cAlias, SPED003A->DTALT, aNcampo[nCmp][2], SPED003A->CTANT, aPartDoc[1])
						EndIf
						
						SPED003A->(dbSkip())
					EndDo
				EndIf
			EndIf
		EndIf
		
		(cAliasSPED)->(DbSkip ())
	EndDo
EndIf

(cAliasSPED)->(DbCloseArea ())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³GRAVACAO - REGISTRO H005 - TOTAIS DO  INVENTARIO³
//³GRAVACAO - REGISTRO H010 - INVENTARIO           |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MemoWrite(cFileMsg,"Verificando Inventário...")
//Sleep(3000) // Aguarda 3 segundos para liberar
H005H010 (cAlias, dDataInv, @aReg0200, @aReg0150, @aReg0190, @aReg0460)
//
Reg1200 (cAlias)
Reg1300 (cAlias)
Reg1350 (cAlias)
Reg1600 (cAlias)
//
MemoWrite(cFileMsg,"Gravando Registros Dependentes...")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³GRAVACAO - REGISTRO 0015 - DADOS DO CONTRIBUINTE SUBSTITUTO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GrvRegTrb (cAlias,, aReg0015)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³GRAVACAO - REGISTRO 0150 - TABELA DE CADASTRO DE PARTICIPANTE ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to len(aReg0150)
	GrvRegTrB (cAlias,aReg0150[nX][2], {aReg0150[nX]})
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao do REGISTRO 0190 - Unidades de medida                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GrvRegTrb (cAlias,, aReg0190)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao do REGISTRO 0200 - TABELA DE IDENTIFICACAO DO ITEM                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to len(aReg0200)
	GrvRegTrb (cAlias,aReg0200[nX][2],{aReg0200[nX]})
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao do REGISTRO 0400 - TABELA DE NATUREZA DA OPERACAO/PRESTACAO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GrvRegTrb (cAlias,, aReg0400)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao do REGISTRO 0450 - TABELA DE INFORMACAO COMPLEMENTAR ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GrvRegTrb (cAlias,,aReg0450)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao do REGISTRO 0460 - TABELA DE INFORMACAO COMPLEMENTAR ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GrvRegTrb (cAlias,,aReg0460)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao dos registros C300, C310, C320 e C321                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RelacC300(cAlias,aRegC300,aRegC310,aRegC320,aRegC321)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³GRAVACAO DOS GRUPOS DE REGISTRO CONSOLIDADOS C600, D300 e D600 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RelacCons(cAlias,"C6",aRegC600,aRegC601,aRegC610,aRegC690)
RelacCons(cAlias,"D3",aRegD300,aRegD301,aRegD310,{})
RelacCons(cAlias,"D6",aRegD600,{},aRegD610,aRegD690)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao dos registros D400, D410, D411 e D420                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RelacD400(cAlias,aRegD410,aRegD411,aRegD420)
//
If len(aRegC790) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao do REGISTRO C700 e C790    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GrvRegTrb (cAlias,,aRegC700)
	GrvRegTrb (cAlias,,aRegC790)
	GrvRegTrb (cAlias,,aRegC791)
EndIf
//
If len(aRegD695) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao do REGISTRO D695 e D696    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GrvRegTrb (cAlias,,aRegD695)
	GrvRegTrb (cAlias,,aRegD696)
	GrvRegTrb (cAlias,,aRegD697)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³GRAVACAO - REGISTRO E110 - Apuracão do ICMS           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegE110 (cAlias, aApurIC, @aRegE116)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³GRAVACAO - REGISTRO E210 - Apuracão do ICMS - ST      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegE210 (cAlias, aApurST, @aRegE250)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³GRAVACAO - REGISTROS E510 e E520 - Apuracao do  IPI   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If len(aRegE510) > 0
	E510E520 (cAlias, aApurIPI, aRegE510, aRegE500, aRegE530)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao do REGISTRO 1400  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GrvRegTrb (cAlias,, aReg1400)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao dos indicadores de movimento dos registros ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GrvIndMov (cAlias)

MemoWrite(cFileMsg,"Montando Arquivo Texto...")
//Sleep(5000) // Aguarda 5 segundos para liberar
OrgTxt (cAlias, cFileDest)

//Fecho TRB criado
GeraTrb (2, @aArq, @cAlias)	

FinishSped(.T.,.T.)

cTxtLog += "Geracao do arquivo de retorno concluida em " + Time() + CHR(13)+CHR(10)

MemoWrite(cFileMsg,"Gravando arquivo de LOG.")

//Grava arquivo de Log

/*
nHdlLog	:=	MsFCreate ("/FTP/LOGS/"+cFileLog)
If (nHdlLog>=0)
	FWrite (nHdlLog, cTxtLog)
	cTxtLog := ""
	If len(aLogSPED) > 0
		cTxtLog := CHR(13)+CHR(10) + "|------------------- Relatorio de ocorrencias durante geracao do arquivo de retorno -------------------|" +CHR(13)+CHR(10)+CHR(13)+CHR(10)
		FWrite (nHdlLog, cTxtLog)
		For nX := 1 to len(aLogSPED)
			cTxtLog := ""
			cTxtLog := aLogSPED[nX,1]+CHR(13)+CHR(10)
			FWrite (nHdlLog, cTxtLog)
		Next
		cTxtLog := "|------------------------------------------------------------------------------------------------------|" +CHR(13)+CHR(10)
		cTxtLog += CHR(13)+CHR(10)
	EndIf
	//
	If File(cFileDest)
		If !Empty(cFileName)
			cTxtLog += "Arquivo de retorno: <sped>" + Alltrim(cFileName) +"<sped> "+CHR(13)+CHR(10)
		EndIf
	Else
		cTxtLog 	+= "Não foi possível gerar o arquivo!" +CHR(13)+CHR(10)
		cFileName	:= ""
	EndIf
	//
	If nKData == 0
		cTxtLog += "Deletando dados da entidade " + Alltrim(cIdEnt) +CHR(13)+CHR(10)
		MemoWrite(cFileMsg,"Deletando dados da entidade...")
		DelDBEnt(Alltrim(cIdEnt),.T.,.T.)
	EndIf
	//
	FWrite (nHdlLog, cTxtLog)
	FClose (nHdlLog)
EndIf

*/    
                                  
cTxtLog := "|------------------------------------------------------------------------------------------------------|" +CHR(13)+CHR(10)
cTxtLog += CHR(13)+CHR(10)
If File(cFileDest)
	If !Empty(cFileName)
		cTxtLog += TIME()+"Arquivo de retorno: <sped>" + Alltrim(cFileName) +"<sped> "+CHR(13)+CHR(10)
	EndIf
Else
	cTxtLog 	+= TIME()+"Não foi possível gerar o arquivo!" +CHR(13)+CHR(10)
	cFileName	:= ""
EndIf
//
If nKData == 0
	cTxtLog += TIME()+"Deletando dados da entidade " + Alltrim(cIdEnt) +CHR(13)+CHR(10)
	MemoWrite(cFileMsg,"Deletando dados da entidade...")
	DelDBEnt(Alltrim(cIdEnt),.T.,.T.)
	cTxtLog += TIME()+"Limpeza Efetuada " + Alltrim(cIdEnt) +CHR(13)+CHR(10)
EndIf
//

cDetalhe := cTxtLog
GravaLog( cDetalhe ,1000)         

FClose (nArq1)


If File("/FTP/LOGS/"+cFileLog)
	cMsg := CHR(13)+CHR(10) + "Log do processamento: <log>" + Alltrim(cFileLog) + "<log> "
EndIf

MemoWrite(cFileMsg,"Geração Concluida." + cMsg)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Gravalog  ³ Autor ³Roberto Souza          ³ Data ³22/01/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³ Função generifca de gravação do log de processamento       ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
                        
Static Function Gravalog( cDetalhe, nBytes )
Default nBytes := 256
cDetalhe := TIME()+" => "+Left(cDetalhe+Space(nBytes),nBytes)+CHR(13)+CHR(10)

If lConLog
	Conout(cDetalhe)
EndIf

If lGravaLog
	cHandle := "nArq1"
	FWrite(&cHandle,cDetalhe,Len(cDetalhe))
EndIf

Return(.T.)     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg0000   ³ Autor ³Liber De Esteban       ³ Data ³25.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³ABERTURA DO ARQUIVO DIGITAL E IDENTIFICACAO DO CONTRIBUINTE ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro 0000 e gravacao do mesmo              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³0(1 por arquivo)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aWizard -> informacoes preenchidas no Wizard                ³±±
±±³          ³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg0005 (cAlias, cFinal, cPerfil, cIndAtiv)
Local	aReg0000	:=	{}
Local	aReg0005	:=	{}
Local	lRet		:=	.T.
Local	nPos		:=	0
Local	dData		:=	date()

dbSelectArea("SPED001A")
BeginSql Alias "SQLSPED001A"
	SELECT MAX(DTULTALT) DTULTALT
	FROM SPED001A
	WHERE ID_ENT = %Exp:cIdEnt% And %notdel%
EndSql
TcSetField("SQLSPED001A","DTULTALT","D",8,0)
dData := DTULTALT
SQLSPED001A->(dbCloseArea())

dbSelectArea("SPED001A")
dbSetOrder(1)
SPED001A->(dbSeek(cIdEnt+DTOS(dData),.T.))

aAdd(aReg0000, {})
nPos	:=	Len (aReg0000)
aAdd (aReg0000[nPos], "0000")									//01 - REG
aAdd (aReg0000[nPos], IIF(Year(dDataIni)>=2009,"002","001"))	//02 - COD_VER
aAdd (aReg0000[nPos], cFinal)									//03 - COD_FIN
aAdd (aReg0000[nPos], dDataIni)									//04 - DT_INI
aAdd (aReg0000[nPos], dDataFim)									//05 - DT_FIM
aAdd (aReg0000[nPos], SPED001A->NOME)							//06 - NOME
aAdd (aReg0000[nPos], SPED001->CNPJ)							//07 - CNPJ
aAdd (aReg0000[nPos], SPED001->CPF)								//08 - CPF
aAdd (aReg0000[nPos], SPED001->UF)								//09 - UF
aAdd (aReg0000[nPos], SPED001->IE)								//10 - IE
aAdd (aReg0000[nPos], SPED001A->COD_MUN)						//11 - COD_MUN
aAdd (aReg0000[nPos], SPED001A->IM)								//12 - IM
aAdd (aReg0000[nPos], SPED001A->SUFRAMA)						//13 - SUFRAMA
aAdd (aReg0000[nPos], cPerfil)						   			//14 - IND_PERFIL
aAdd (aReg0000[nPos], cIndAtiv)									//15 - IND_ATIV

GrvRegTrb (cAlias,, aReg0000)

aAdd(aReg0005, {})
nPos	:=	Len (aReg0005)
aAdd (aReg0005[nPos], "0005")									//01 - REG
aAdd (aReg0005[nPos], SPED001A->FANTASIA)						//02 - FANTASIA
aAdd (aReg0005[nPos], SPED001A->CEP)							//03 - CEP
aAdd (aReg0005[nPos], SPED001A->ENDER)							//04 - END
aAdd (aReg0005[nPos], SPED001A->NUM)							//05 - NUM
aAdd (aReg0005[nPos], SPED001A->COMPL)							//06 - COMPL
aAdd (aReg0005[nPos], SPED001A->BAIRRO)							//07 - BAIRRO
aAdd (aReg0005[nPos], SPED001A->FONE)							//08 - FONE
aAdd (aReg0005[nPos], SPED001A->FAX)							//09 - FAX
aAdd (aReg0005[nPos], SPED001A->EMAIL)							//10 - EMAIL

GrvRegTrb (cAlias,, aReg0005)

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³InscSTEnt ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function InscSTEnt(cInscrEmp)

Local cSubTrib 		:= ""
Local cAliasIEST	:= ""

cAliasIEST	:=	GetNextAlias()

BeginSql Alias cAliasIEST

	SELECT	ID_ENT, ENT_REF, INSCR
	FROM 	SPED001B
	WHERE	ID_ENT=%Exp:cIdEnt% AND 
			%NotDel%

	ORDER BY ENT_REF

EndSql

Do While !(cAliasIEST)->(Eof ())
	If Alltrim(cInscrEmp) <> Alltrim((cAliasIEST)->INSCR) .And. (Val(SPEDRetEst((cAliasIEST)->ENT_REF)) > 0)
		cSubTrib += Alltrim((cAliasIEST)->ENT_REF) + Alltrim((cAliasIEST)->INSCR) + "/"
	EndIf
	(cAliasIEST)->(DbSkip ())
EndDo

Return cSubTrib

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg0015   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³          0015 - DADOS DO CONTRIBUINTE SUBSTITUTO           ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro 0015.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³da funcao GrvRegTrb que sera efetuado no final do proces-   ³±±
±±³          ³samento, pois depende de informacoes do movimento do periodo³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(varios por arquivo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aReg0015 -> Array com informacoes do contribuinte substituto³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg0015 (cSubTrib, aReg0015, cUfNf)

Local	lRet		:=	.T.
Local	nPosI		:=	0
Local	nPosF		:=	0
Local	nPosY		:=	0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO 0015 - DADOS DO CONTRIBUINTE SUBSTITUTO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
aAdd(aReg0015, {})
nPosY	:=	Len (aReg0015)
aAdd (aReg0015[nPosY], "0015")								//01 - REG
aAdd (aReg0015[nPosY], cUfNf)								//02 - UF_ST

nPosI	:=	At (cUfNf, cSubTrib)+2
nPosF	:=	At ("/", SubStr (cSubTrib, nPosI))-1
nPosF	:=	IIf(nPosF<=0,len(cSubTrib),nPosF)

aAdd (aReg0015[nPosY], SubStr (cSubTrib, nPosI, nPosF))		//03 - IE_ST

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg0100   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                 DADOS DO CONTABILISTA                      ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro 0100 e gravacao do mesmo              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(um por arquivo)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aWizard -> informacoes preenchidas no Wizard                ³±±
±±³          ³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg0100 (cAlias,cPartCTB)
Local	aReg		:=	{}
Local	lRet		:=	.T.
Local	nPos		:=	0
Local	cAliasCtb	:=	GetNextAlias()

BeginSql Alias cAliasCtb

	SELECT	*
	FROM	SPED003
	WHERE	SPED003.ID_ENT = %Exp:cIdEnt% And SPED003.CRC <> %Exp:''% And %notdel%
	ORDER BY SPED003.CRC

EndSql

DbSelectArea (cAliasCtb)
//Do While !(cAliasCtb)->(Eof ())
If !(cAliasCtb)->(Eof ())

	aAdd (aReg, {})
	nPos	:=	Len (aReg)
	aAdd (aReg[nPos], "0100")			   			//01 - REG
	aAdd (aReg[nPos], (cAliasCtb)->NOME)	 		//02 - NOME
	aAdd (aReg[nPos], (cAliasCtb)->CPF)				//03 - CPF
	aAdd (aReg[nPos], (cAliasCtb)->CRC)				//04 - CRC
	aAdd (aReg[nPos], (cAliasCtb)->CNPJ)			//05 - CNPJ
	aAdd (aReg[nPos], (cAliasCtb)->CEP)				//06 - CEP
	aAdd (aReg[nPos], (cAliasCtb)->ENDERECO)		//07 - END
	aAdd (aReg[nPos], (cAliasCtb)->NUM)				//08 - NUM
	aAdd (aReg[nPos], (cAliasCtb)->COMPL)			//09 - COMPL
	aAdd (aReg[nPos], (cAliasCtb)->BAIRRO)			//10 - BAIRRO
	aAdd (aReg[nPos], (cAliasCtb)->FONE)			//11 - FONE
	aAdd (aReg[nPos], (cAliasCtb)->FAX)				//12 - FAX
	aAdd (aReg[nPos], (cAliasCtb)->EMAIL)			//13 - EMAIL
	aAdd (aReg[nPos], (cAliasCtb)->COD_MUN)			//14 - COD_MUN
	
	(cAliasCtb)->(dbSkip ())
	
EndIf
//EndDo

(cAliasCtb)->(DbCloseArea ())

GrvRegTrb (cAlias,, aReg)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg0150   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³        0150 - TABELA DE CADASTRO DE PARTICIPANTES          ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao dos Registro 150                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³0150 - 2(varios por arquivo) Relacionado com o Registro 0005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aPartDoc -> Array com todas as informacoes do Cliente/Forne-³±±
±±³          ³ cedor.                                                     ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg0150 (aReg0150,aPartDoc)
Local	lRet	:=	.T.
Local	nPos	:=	0
Local	nX		:=	0

aAdd (aReg0150, {})
nPos	:=	Len (aReg0150)
aAdd (aReg0150[nPos], "0150")

For nX := 1 to 12
	aAdd (aReg0150[nPos], aPartDoc[nX])
Next

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0200  ³ Autor ³Liber de Esteban       ³ Data ³28.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³             TABELA DE IDENTIFICACAO DO ITEM                ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro 0200                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(varios por arquivo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg0200(cAlias,aReg0200,aReg0190)
Local	lRet   		:=	.T.
Local	aReg0205	:=	{}
Local	aReg0206	:=	{}
Local	aReg0220 	:=	{}

If !(SPED004->(Eof())) .And. !(Empty(SPED004->CODITE))

	aAdd(aReg0200, {})
	
	nPos	:=	Len (aReg0200)
	aAdd (aReg0200[nPos], "0200")													//01 - REG
	aAdd (aReg0200[nPos], SPED004->CODITE)											//02 - COD_ITEM
	aAdd (aReg0200[nPos], SPED004->DESCR)								    		//03 - DESCR_ITEM
	aAdd (aReg0200[nPos], SPED004->COD_BAR)								   			//04 - COD_BARRA
	aAdd (aReg0200[nPos], SPED004->ID_ANTE)								   			//05 - COD_ANT_IETM
	aAdd (aReg0200[nPos], SPED004->UM)												//06 - UNI_INV
	aAdd (aReg0200[nPos], SPED004->TIPO)											//07 - TIPO_ITEM
	aAdd (aReg0200[nPos], SPED004->NCM)												//08 - COD_NCM
	aAdd (aReg0200[nPos], SPED004->EX_TIPI)											//09 - EX_IPI
	aAdd (aReg0200[nPos], SPED004->CODGEN)											//10 - COD_GEN
	aAdd (aReg0200[nPos], SPED004->CODSERV)											//11 - COD_LST
	aAdd (aReg0200[nPos], SPED004->ALQICM)											//12 - ALIQ_ICM
	
	//Alteracoes na descricao do item
	If SPED004C->(dbSeek (cIdEnt+SPED004->CODITE))
		If SPED004C->DTFIM < dDataFim
			aAdd(aReg0205, {})
			nPos	:=	Len (aReg0205)
			aAdd (aReg0205[nPos], "0205")											//01 - REG
			aAdd (aReg0205[nPos], SPED004C->DESCR)									//02 - DESCR_ANT_ITEM
			aAdd (aReg0205[nPos], SPED004C->DTINI)									//03 - DT_INI
			aAdd (aReg0205[nPos], SPED004C->DTFIM)									//04 - DT_FIM
			
			GrvRegTrb (cAlias,SPED004->CODITE,aReg0205)
		EndIf
	EndIf
	
	//Codigo de combustiveis ANP
	If !Empty(SPED004->CODANP)
		aAdd(aReg0206, {})
		nPos	:=	Len (aReg0206)
		aAdd (aReg0206[nPos], "0206")												//01 - REG
		aAdd (aReg0206[nPos], SPED004->CODANP)										//02 - COD_COMB
		
		GrvRegTrb (cAlias,SPED004->CODITE,aReg0206)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³REGISTRO 0220 - FATORES DE CONVERSAO DE UNIDADES³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SPED004B->(dbSeek (cIdEnt+SPED004->CODITE))
		
		While SPED004B->ID_ENT == cIdEnt .And. SPED004B->CODITE == SPED004->CODITE
		
			//Checa se tem o Registro 0190 para esta Unidade de Medida da Conversao
			Reg0190(cAlias,@aReg0190,SPED004B->UM)
			
			aReg0220 := {}
			aAdd(aReg0220, {})
			nPos :=	Len (aReg0220)
			aAdd (aReg0220[nPos], "0220")					//01 - REG
			aAdd (aReg0220[nPos], SPED004B->UM)				//02 - UNID_CONV
			aAdd (aReg0220[nPos], SPED004B->FCONV)			//03 - FAT_CONV
			
			GrvRegTrb (cAlias,SPED004B->CODITE,aReg0220)
			
			SPED004B->(dbSkip())
		EndDo
	EndIf

EndIf

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg0190  ³ Autor ³Liber de Esteban       ³ Data ³28.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³      TABELA DE IDENTIFICACAO DAS UNIDADES DE MEDIDAS       ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro 0190                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(varios por arquivo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg0190(cAlias,aReg0190,cCodUM)
Local	lRet   	:=	.T.
DEFAULT cCodUM  := SPED004->UM
//Unidades de medida
If !Empty(cCodUM)
	If SPED004A->(dbSeek (cIdEnt+cCodUM))
		If (aScan (aReg0190, {|aX| aX[2]==cCodUM}) == 0)
			aAdd(aReg0190, {})
			nPos	:=	Len (aReg0190)
			aAdd (aReg0190[nPos], "0190")										//01 - REG
			aAdd (aReg0190[nPos], cCodUM)										//02 - UNI
			aAdd (aReg0190[nPos], SPED004A->DESCR)								//03 - DESCR
		EndIf
	Else
		AADD(aLogSPED,{"Nao foi encontrada a Unidade de Medida: " + Alltrim(cCodUM)})
	EndIf
EndIf
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg0400   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³        TABELA DE NATUREZA DA OPERACAO/PRESTACAO            ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro 0400                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com os CFOPs utilizados nos documentos.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(varios por arquivo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCfop -> Cfop do documento fiscal                           ³±±
±±³          ³aReg0400 -> Array com o conteudo do registro para posteior  ³±±
±±³          ³ gravacao.                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg0400 (cCodNat, aReg0400)
Local	lRet	:=	.T.
Local	nPos	:=	aScan (aReg0400, {|aX| aX[2]==cCodNat})

If (nPos==0)
	aAdd (aReg0400, {})
	nPos	:=	Len (aReg0400)
	aAdd (aReg0400[nPos], "0400")						//REG
	aAdd (aReg0400[nPos], cCodNat)						//COD_NAT
	aAdd (aReg0400[nPos], SPED005->DESCR)				//DESCR_NAT
EndIf
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg0460   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³        TABELA DE INFORMACAO COMPLEMENTAR/OBSERVACAO        ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro 0460                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as observacoes do documeto referen-³±±
±±³          ³ ciado                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(varios por arquivo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registro        ³±±
±±³          ³cChave -> Codigo de referencia entre o documento fiscal e   ³±±
±±³          ³ este registro.                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg0460 (aReg0460,cCodObs)

Local	nPos		:=	0
Local	lRet		:=	.T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao do REGISTRO 0460³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nPos := aScan (aReg0460, {|aX| aX[2]==cCodObs})) == 0 .And. (SPED007->(dbSeek(cIdEnt+cCodObs)))
	aAdd(aReg0460, {})
	nPos	:=	Len (aReg0460)
	aAdd (aReg0460[nPos], "0460")
	aAdd (aReg0460[nPos], SPED007->CODOBS)
	aAdd (aReg0460[nPos], SPED007->DESCR)
EndIf
//
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC100   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³               NOTA FISCAL (MODELO 01 E 04)                 ³±±
±±³          ³                                                            ³±±
±±³          ³Geracao e gravacao do Registro C100                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes de todos os docu-   ³±±
±±³          ³ mentos fiscais processados.                                ³±±
±±³          ³Somente sera gravado os documentos fiscais modelo 01 e 04   ³±±
±±³          ³ nos outros casos, sera utilizdo para gerar outros registros³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cEntSai -> Flag de indicacao do documento fiscal, 1=Entrada/³±±
±±³          ³ 2=Saida.                                                   ³±±
±±³          ³aPartDoc -> Array com todas as informacoes do Cliente/Forne-³±±
±±³          ³ cedor.                                                     ³±±
±±³          ³cEspecie -> Modelo do documento fiscal                      ³±±
±±³          ³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³ mento fiscal do processamento atual no while               ³±±
±±³          ³aRegC100 -> Informacoes sobre todos documentos fiscais pro- ³±±
±±³          ³ cessados no while da funcao principal.                     ³±±
±±³          ³cChave -> Chave para gravacao das observacoes do documento  ³±±
±±³          ³ fiscal referenciado(Registro 0450).                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC100 (cAlias, nRelac, aRegC100, aTotaliza, lGr0150)
Local	nPos		:=	0
Local	lRet		:=	.T.
Local	nx			:=	0
Local 	cChavenf	:=	""
Local	lCancelada	:=	(cAliasSPED)->SITUAC$"02#03#04#05"

If (cAliasSPED)->MODELO == '55' .And. (cAliasSPED)->EMIT == '0' .And. !Empty((cAliasSPED)->CHVNFE)
	cChavenf := (cAliasSPED)->CHVNFE
EndIf

aAdd(aRegC100, {})
nPos	:=	Len (aRegC100)
aAdd (aRegC100[nPos], "C100")					   		//01 - REG
aAdd (aRegC100[nPos], (cAliasSPED)->TPOPER) 			//02 - IND_OPER
aAdd (aRegC100[nPos], (cAliasSPED)->EMIT)				//03 - IND_EMIT
aAdd (aRegC100[nPos], "")								//04 - COD_PART
aAdd (aRegC100[nPos], (cAliasSPED)->MODELO)  			//05 - COD_MOD
aAdd (aRegC100[nPos], (cAliasSPED)->SITUAC)			//06 - COD_SIT
aAdd (aRegC100[nPos], (cAliasSPED)->SERIE)  			//07 - SER
aAdd (aRegC100[nPos], (cAliasSPED)->NUMERO)  			//08 - NUM_DOC
If lCancelada
	For nx := 9 to 29
		aAdd (aRegC100[nPos], "") 						//NAO INFORMAR PARA DOC CANCELADO
	Next
Else
	aRegC100[nPos][04] := (cAliasSPED)->IDPART
	aAdd (aRegC100[nPos], cChavenf) 					//09 - CHV_NFE
	aAdd (aRegC100[nPos], (cAliasSPED)->DTEMIS)		//10 - DT_DOC
	aAdd (aRegC100[nPos], (cAliasSPED)->DTES)			//11 - DT_E_S
	aAdd (aRegC100[nPos], (cAliasSPED)->VLRTOTAL)		//12 - VL_DOC
	aAdd (aRegC100[nPos], (cAliasSPED)->TPPAGTO)	   	//13 - IND_PAGTO
	aAdd (aRegC100[nPos], (cAliasSPED)->VLRDESC)		//14 - VL_DESC
	aAdd (aRegC100[nPos], (cAliasSPED)->VLRABAT)		//15 - VL_ABAT_NT
	aAdd (aRegC100[nPos], (cAliasSPED)->VLRMERC)		//16 - VL_MERC
	aAdd (aRegC100[nPos], (cAliasSPED)->TPFRT)			//17 - IND_FRT
	aAdd (aRegC100[nPos], (cAliasSPED)->VLRFRT)		//18 - VL_FRT
	aAdd (aRegC100[nPos], (cAliasSPED)->VLRSEG)		//19 - VL_SEG
	aAdd (aRegC100[nPos], (cAliasSPED)->VLRDESP)		//20 - VL_OUT_DA
	aAdd (aRegC100[nPos], aTotaliza[1])					//21 - VL_BC_ICMS
	aAdd (aRegC100[nPos], aTotaliza[2])					//22 - VL_ICMS
	aAdd (aRegC100[nPos], aTotaliza[3])					//23 - VL_BC_ICMS_ST
	aAdd (aRegC100[nPos], aTotaliza[4])					//24 - VL_ICMS_ST
	aAdd (aRegC100[nPos], aTotaliza[5]) 				//25 - VL_IPI
	aAdd (aRegC100[nPos], aTotaliza[6]) 				//26 - VL_PIS
	aAdd (aRegC100[nPos], aTotaliza[7]) 				//27 - VL_COFINS
	aAdd (aRegC100[nPos], aTotaliza[8]) 				//28 - VL_PIS_ST
	aAdd (aRegC100[nPos], aTotaliza[9]) 				//29 - VL_COF_ST
EndIf

If ((cAliasSPED)->MODELO$"01#1B#04#55")
	GrvRegTrb (cAlias, nRelac, aRegC100)
	lGr0150 := !lCancelada
EndIf
	
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ C1100450 ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³           INFO COMPLEMENTAR DA NOTA FISCAL                 ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro c110                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada 0450                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³cCodInf -> Codigo de relacionamento com o 0450              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function C1100450 (cAlias,nRelac,cCodInf,aRegC110,aReg0450)
Local	lRet	:=	.T.
Local	nPos	:=	0
Local	cDescr1	:= "Informacao Complementar do documento fiscal"
Local	cDescr2	:= cDescr1

If cCodInf <> "GEN001"
	cDescr1	:= SPED024A->COMPL
	cDescr2	:= SPED006->DESCR
EndIf

aAdd(aRegC110, {})
nPos	:=	Len (aRegC110)
aAdd (aRegC110[nPos], "C110")
aAdd (aRegC110[nPos], cCodInf)
aAdd (aRegC110[nPos], cDescr1)
If (nPos := aScan (aReg0450, {|aX| aX[2]==cCodInf})==0)
	aAdd(aReg0450, {})
	nPos	:=	Len (aReg0450)
	aAdd (aReg0450[nPos], "0450")
	aAdd (aReg0450[nPos], cCodInf)
	aAdd (aReg0450[nPos], cDescr2)
EndIf

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC111   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                     NORMA REFERENCIADA                     ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C111                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada 0450                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC111 (cAlias, nRelac, aRegC110, aReg0450)
Local	aRegC111	:=	{}
Local	lRet		:=	.T.
Local	nPos		:=	0
Local	cCodInf		:=	Alltrim(SPED024->CODIGO)

If Empty(cCodInf) .Or. !(SPED024A->(dbSeek(cIdEnt+(cAliasSPED)->NFID+cCodInf)) .And. SPED006->(dbSeek(cIdEnt+cCodInf)))
	cCodInf := "GEN001"
	AADD(aLogSPED,{"RegC111. Info. Complementar nao encontrada. Assumido codigo generico GEN001."})
EndIf

aAdd(aRegC111, {})
nPos	:=	Len (aRegC111)
aAdd (aRegC111[nPos], "C111")					//01 - REG
aAdd (aRegC111[nPos], SPED024->NUMERO)			//02 - NUM_PROC
aAdd (aRegC111[nPos], SPED024->INDORI)			//03 - IND_PROC

GrvRegTrb (cAlias, StrZero (nRelac, 9, 0)+cCodInf, aRegC111)
// Grava codigo da info no Registro C110
If (nPos := (aScan (aRegC110, {|aX| aX[2]==cCodInf})) == 0)
	C1100450 (cAlias,nRelac,cCodInf,@aRegC110,@aReg0450)
EndIf

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC112   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³           DOCUMENTO DE ARRECADACAO REFERENCIADO            ³±±
±±³          ³                                                            ³±±
±±³Descri‡…o ³Geracao e gravacao do Registro C112                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com todas as guias de recolhimento com ³±±
±±³          ³ a data de referencia no periodo apurado.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) para cada Registro 450                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aWizard -> Informacoes preenchidas no wizard da rotina      ³±±
±±³          ³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registro        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC112 (cAlias, nRelac, aRegC110, aReg0450)
Local	aRegC112	:=	{}
Local	lRet		:=	.T.
Local	nPos		:=	0
Local	cCodInf		:=	Alltrim(SPED025->CODIGO)

If Empty(cCodInf) .Or. !(SPED024A->(dbSeek(cIdEnt+(cAliasSPED)->NFID+cCodInf)) .And. SPED006->(dbSeek(cIdEnt+cCodInf)))
	cCodInf := "GEN001"
	AADD(aLogSPED,{"RegC112. Info. Complementar nao encontrada. Assumido codigo generico GEN001."})
EndIf

aAdd(aRegC112, {})
nPos	:=	Len (aRegC112)
aAdd (aRegC112[nPos], "C112")						//01 - REG
aAdd (aRegC112[nPos], SPED025->CODMOD)				//02 - COD_DA
aAdd (aRegC112[nPos], SPED025->UF)					//03 - UF
aAdd (aRegC112[nPos], SPED025->NUMDOC)				//04 - NUM_DA
aAdd (aRegC112[nPos], SPED025->CODAUT)				//05 - COD_AUT
aAdd (aRegC112[nPos], SPED025->VLR)					//06 - VL_DA
aAdd (aRegC112[nPos], SPED025->DTVCTO)				//07 - DT_VCTO
aAdd (aRegC112[nPos], SPED025->DTPGTO)				//08 - DT_PGTO

GrvRegTrb (cAlias, StrZero (nRelac, 9, 0)+cCodInf, aRegC112)
// Verifica se o codigo da info ja esta lancada no C110
If (nPos := aScan (aRegC110, {|aX| aX[2]==cCodInf})==0)
	C1100450 (cAlias,nRelac,cCodInf,@aRegC110,@aReg0450)
EndIf

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC113   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³               DOCUMENTO FISCAL REFERENCIADO                ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C113                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes de todos os docu-   ³±±
±±³          ³ mentos fiscais processados.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada Registro 0450                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³aRegC100 -> Informacoes sobre todos documentos fiscais pro- ³±±
±±³          ³ cessados no while da funcao principal.                     ³±±
±±³          ³cEntSai -> Flag de indicacao do documento fiscal, 1=Entrada/³±±
±±³          ³ 2=Saida.                                                   ³±±
±±³          ³aPartDoc -> Array com todas as informacoes do Cliente/Forne-³±±
±±³          ³ cedor.                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC113 (cAlias, nRelac, cEntSai, aRegC110, aReg0150, aReg0450)
Local	lRet   		:=	.T.
Local	nPos		:=	0
Local	aRegC113	:=	{}
Local	cCodInf		:=	Alltrim(SPED026->CODIGO)

If Empty(cCodInf) .Or. !(SPED024A->(dbSeek(cIdEnt+(cAliasSPED)->NFID+cCodInf)) .And. SPED006->(dbSeek(cIdEnt+cCodInf)))
	cCodInf := "GEN001"
	AADD(aLogSPED,{"RegC113. Info. Complementar nao encontrada. Assumido codigo generico GEN001."})
EndIf
//
InfPartDoc (SPED026->IDPART,@aReg0150,,,cAlias)
//
aAdd(aRegC113, {})
nPos	:=	Len (aRegC113)
aAdd (aRegC113[nPos], "C113")	 	   					//01 - REG
aAdd (aRegC113[nPos], SPED026->INDOPER)					//02 - IND_OPER	
aAdd (aRegC113[nPos], SPED026->INDEMIT)		   			//03 - IND_EMIT
aAdd (aRegC113[nPos], SPED026->IDPART)	 				//04 - COD_PART
aAdd (aRegC113[nPos], SPED026->MODELO)					//05 - COD_MOD
aAdd (aRegC113[nPos], SPED026->SERIE)	 				//06 - SER
aAdd (aRegC113[nPos], SPED026->SUBSER)	 				//07 - SUB
aAdd (aRegC113[nPos], SPED026->NUMERO)	 				//08 - NUM_DOC
aAdd (aRegC113[nPos], SPED026->DTEMIS)					//09 - DT_DOC
//
GrvRegTrb (cAlias, StrZero (nRelac, 9, 0)+cCodInf, aRegC113)
// Verifica se o codigo da info ja esta lancada no C110
If (nPos := aScan (aRegC110, {|aX| aX[2]==cCodInf})==0)
	C1100450 (cAlias,nRelac,cCodInf,@aRegC110,@aReg0450)
EndIf
//
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC114   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                CUPOM FISCAL REFERENCIADO                   ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C114                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes de todos os docu-   ³±±
±±³          ³ mentos fiscais processados.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada Registro 0450                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³aRegC100 -> Informacoes sobre todos documentos fiscais pro- ³±±
±±³          ³ cessados no while da funcao principal.                     ³±±
±±³          ³cEntSai -> Flag de indicacao do documento fiscal, 1=Entrada/³±±
±±³          ³ 2=Saida.                                                   ³±±
±±³          ³aPartDoc -> Array com todas as informacoes do Cliente/Forne-³±±
±±³          ³ cedor.                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC114 (cAlias, nRelac, aRegC110, aReg0450)
Local	lRet   		:=	.T.
Local	nPos		:=	0
Local	aRegC114	:=	{}
Local	cCodInf		:=	Alltrim(SPED027->CODIGO)

If Empty(cCodInf) .Or. !(SPED024A->(dbSeek(cIdEnt+(cAliasSPED)->NFID+cCodInf)) .And. SPED006->(dbSeek(cIdEnt+cCodInf)))
	cCodInf := "GEN001"
	AADD(aLogSPED,{"RegC114. Info. Complementar nao encontrada. Assumido codigo generico GEN001."})
EndIf
//
aAdd(aRegC114, {})
nPos	:=	Len (aRegC114)
aAdd (aRegC114[nPos], "C114")	 	   					//01 - REG
aAdd (aRegC114[nPos], SPED027->MODELO)					//02 - COD_MOD
aAdd (aRegC114[nPos], SPED027->SERFAB)		   			//03 - ECF_FAB
aAdd (aRegC114[nPos], SPED027->CXECF)	 				//04 - ECF_CX
aAdd (aRegC114[nPos], SPED027->NUMERO)					//05 - NUM_DOC
aAdd (aRegC114[nPos], SPED027->DTEMIS)					//06 - DT_DOC
//
GrvRegTrb (cAlias, StrZero (nRelac, 9, 0)+cCodInf, aRegC114)
// Verifica se o codigo da info ja esta lancada no C110
If (nPos := aScan (aRegC110, {|aX| aX[2]==cCodInf})==0)
	C1100450 (cAlias,nRelac,cCodInf,@aRegC110,@aReg0450)
EndIf
//
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC115   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³               LOCAL DE COLETA/ENTREGA                      ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C115                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes de todos os docu-   ³±±
±±³          ³ mentos fiscais processados.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada Registro 0450                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³aRegC100 -> Informacoes sobre todos documentos fiscais pro- ³±±
±±³          ³ cessados no while da funcao principal.                     ³±±
±±³          ³cEntSai -> Flag de indicacao do documento fiscal, 1=Entrada/³±±
±±³          ³ 2=Saida.                                                   ³±±
±±³          ³aPartDoc -> Array com todas as informacoes do Cliente/Forne-³±±
±±³          ³ cedor.                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC115 (cAlias, nRelac, aRegC110, aReg0450)
Local	lRet   		:=	.T.
Local	nPos		:=	0
Local	aRegC115	:=	{}
Local	cCodInf		:=	Alltrim(SPED028->CODIGO)

If Empty(cCodInf) .Or. !(SPED024A->(dbSeek(cIdEnt+(cAliasSPED)->NFID+cCodInf)) .And. SPED006->(dbSeek(cIdEnt+cCodInf)))
	cCodInf := "GEN001"
	AADD(aLogSPED,{"RegC115. Info. Complementar nao encontrada. Assumido codigo generico GEN001."})
EndIf
//
aAdd(aRegC115, {})
nPos	:=	Len (aRegC115)
aAdd (aRegC115[nPos], "C115")	 	   					//01 - REG
aAdd (aRegC115[nPos], SPED028->TPTRANSP)				//02 - IND_CARGA
aAdd (aRegC115[nPos], SPED028->CNPJCOL)		   			//03 - CNPJ_COL
aAdd (aRegC115[nPos], SPED028->IECOL)					//04 - IE_COL
aAdd (aRegC115[nPos], SPED028->CPFCOL)					//05 - CPF_COL
aAdd (aRegC115[nPos], SPED028->CODMUNC)					//06 - COD_MUN_COL
aAdd (aRegC115[nPos], SPED028->CNPJENT)	 				//07 - CNPJ_ENTG
aAdd (aRegC115[nPos], SPED028->IEENT)					//08 - IE_ENTG
aAdd (aRegC115[nPos], SPED028->CPFENT)	 				//09 - CPF_ENTG
aAdd (aRegC115[nPos], SPED028->CODMUNE)	 				//10 - COD_MUN_ENTG
//
GrvRegTrb (cAlias, StrZero (nRelac, 9, 0)+cCodInf, aRegC115)
// Verifica se o codigo da info ja esta lancada no C110
If (nPos := aScan (aRegC110, {|aX| aX[2]==cCodInf})==0)
	C1100450 (cAlias,nRelac,cCodInf,@aRegC110,@aReg0450)
EndIf
//
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC120   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³  DECLARACAO/BASE DE CALCULO DE IMPORTACAO (MODELO 01 e 04) ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C120                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes de D.I. dos documen-³±±
±±³          ³ tos fiscais processados.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:1) Para cada Registro C100                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlsSF -> Alias para a tabela SF1 ou SF2 em processamento.  ³±±
±±³          ³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC120 (cAlias, nRelac)
Local	aRegC120	:=	{}
Local	lRet		:=	.T.
Local	nPos		:=	0

aAdd(aRegC120, {})
nPos	:=	Len (aRegC120)
aAdd (aRegC120[nPos], "C120")					//01 - REG
aAdd (aRegC120[nPos], SPED013->TPDOCIMP)		//02 - TP_DOC_IMP
aAdd (aRegC120[nPos], SPED013->NUMDOC)			//03 - NUM_DOC_IMP
aAdd (aRegC120[nPos], SPED013->VLRPIS)			//04 - PIS_IMP
aAdd (aRegC120[nPos], SPED013->VLRCOF)			//05 - COF_IMP

GrvRegTrb (cAlias, nRelac, aRegC120)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC130   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                  ISS - IR - INSS (MODELO 01 E 04)          ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C130                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes de ISS/IRRF/PREV dos³±±
±±³          ³ documentos fiscais processados.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:1) Para cada Registro C100                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAliasSPED -> Alias da tabela posicionada                   ³±±
±±³          ³aRegC130  -> Informacoes sobre ISS/IRRF/PREV para o documen-³±±
±±³          ³ to fiscal processado no while da funcao principal.         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC130 (aRegC130, cTpTrib)
Local	lRet   		:=	.T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO C130      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpTrib == "04"
	aRegC130[2]	+=	SPED023->BASE						  			//02 - VL_SERV_NT
	aRegC130[3]	+=	SPED023->BASE									//03 - VL_BC_ISS
	aRegC130[4]	+=	SPED023->VLR			 						//04 - VL_ISS
ElseIf cTpTrib == "09"
	aRegC130[5]	+=	SPED023->BASE					  				//05 - VL_BC_IRRF
	aRegC130[6]	+=	SPED023->VLR		   							//06 - VL_IRRF
ElseIf cTpTrib == "10"
	aRegC130[7]	+=	SPED023->BASE		   							//07 - VL_BC_PREV
	aRegC130[8]	+=	SPED023->VLR			  						//08 - VL_PREV
EndIf

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³C140C141  ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³             C140 - FATURA (MODELO 01 e 04)                 ³±±
±±³          ³         C141 - VENCIMENTO FATURA (MODELO 01 e 04)          ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C140 e C141                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes dos titulos e seus  ³±±
±±³          ³ vencimentos para cada documento fiscal processado.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³C140 - 3(1:N) Para cada Registro C100                       ³±±
±±³          ³C141 - 3(1:N) Para cada Registro C140                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³cEntSai -> Flag de indicacao do documento fiscal, 1=Entrada/³±±
±±³          ³ 2=Saida.                                                   ³±±
±±³          ³aRegC100 -> Array contendo o cabecalho da nota fiscal modelo³±±
±±³          ³ 01 e 04.                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function C140C141 (cAlias, nRelac)
Local	lRet   		:=	.T.
Local	aReg		:=	{}
Local	nPos		:=	0
Local	nVlrTot 	:=	0
Local	nQtdPar 	:=	0

SPED022A->(dbSeek(cIdEnt+SPED022->NFID+SPED022->NUMTIT))
While !SPED022A->(Eof ()) .And. cIdEnt+SPED022->NFID+SPED022->NUMTIT == SPED022A->ID_ENT+SPED022A->NFID+SPED022A->NUMTIT
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³REGISTRO C141 - VENCIMENTO DA FATURA³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aReg	:=	{}
	aAdd(aReg, {})
	nPos	:=	Len (aReg)
	aAdd (aReg[nPos], "C141")				  			//01 - REG
	aAdd (aReg[nPos], SPED022A->NUMERO)					//02 - NUM_PARC
	aAdd (aReg[nPos], SPED022A->DTVENC)					//03 - DT_VECTO
	aAdd (aReg[nPos], SPED022A->VLR)					//04 - VL_PARC
	
	GrvRegTrb (cAlias, nRelac, aReg)
	nVlrTot += SPED022A->VLR
	nQtdPar ++
	SPED022A->(dbSkip())
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO C140 - COMPLEMENTO DO DOCUMENTO - FATURA ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aReg	:=	{}
aAdd(aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "C140")								//01 - REG
aAdd (aReg[nPos], SPED022->TPEMIT)						//02 - IND_EMIT
aAdd (aReg[nPos], SPED022->TPTIT)						//03 - IND_TIT
aAdd (aReg[nPos], SPED022->DESCCOM)						//04 - DESC_TIT
aAdd (aReg[nPos], SPED022->NUMTIT)						//05 - NUM_TIT
aAdd (aReg[nPos], Alltrim(STR(nQtdPar)))				//06 - QTD_PARC
aAdd (aReg[nPos], nVlrTot)		   						//07 - VL_TIT

GrvRegTrb (cAlias, nRelac, aReg)
	
Return (lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RegC160  ³ Autor ³ Liber De Esteban      ³ Data ³ 28-05-08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera registro C160                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RegC160 (cAlias, nRelac, aReg0150)
Local	lRet   		:=	.T.
Local	aReg   		:=	{}
//
InfPartDoc (SPED014->IDTRANSP,@aReg0150,.F.,,cAlias)
//
aAdd (aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "C160")	 						//01 - REG
aAdd (aReg[nPos], SPED014->IDTRANSP)				//02 - COD_PART
aAdd (aReg[nPos], SPED014->IDVEIC)					//02 - VEIC_ID
aAdd (aReg[nPos], STR(SPED014->QTDVOL))			//04 - QTD_VOL
aAdd (aReg[nPos], SPED014->PSBRU)					//05 - PESO_BRT
aAdd (aReg[nPos], SPED014->PSLIQ)					//06 - PESO_LIQ
If nLayout >= 2 //Ato Cotepe 19/2008
	aAdd (aReg[nPos], SPED014->UFID)				//07 - UF_ID
EndIf
//
GrvRegTrb (cAlias, nRelac, aReg)
//
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC165   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³           DOCUMENTO DE ARRECADACAO REFERENCIADO            ³±±
±±³          ³                                                            ³±±
±±³Descri‡…o ³Geracao e gravacao do Registro C165                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com todas as guias de recolhimento com ³±±
±±³          ³ a data de referencia no periodo apurado.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) para cada Registro 450                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aWizard -> Informacoes preenchidas no wizard da rotina      ³±±
±±³          ³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registro        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC165 (cAlias, nRelac, aReg0150)
Local	aRegC165	:=	{}
Local	lRet		:=	.T.
Local	nPos		:=	0
//
InfPartDoc (SPED014->IDTRANSP,@aReg0150,.F.,,cAlias)
//
aAdd(aRegC165, {})
nPos	:=	Len (aRegC165)
aAdd (aRegC165[nPos], "C165")						//01 - REG
aAdd (aRegC165[nPos], SPED014->IDTRANSP)			//02 - COD_PART
aAdd (aRegC165[nPos], SPED014->IDVEIC)				//03 - VEIC_ID
aAdd (aRegC165[nPos], SPED014->IDAUTSEF)			//04 - COD_AUT
aAdd (aRegC165[nPos], SPED014->NUMPASFI)			//05 - NR_PASSE
aAdd (aRegC165[nPos], SPED014->HSAIDA)				//06 - HORA
aAdd (aRegC165[nPos], {SPED014->TEMPER,"VLR1"})	//07 - TEMPER
aAdd (aRegC165[nPos], SPED014->QTDVOL)				//08 - QTD_VOL
aAdd (aRegC165[nPos], SPED014->PSBRU)				//09 - PESO_BRT
aAdd (aRegC165[nPos], SPED014->PSLIQ)				//10 - PESO_LIQ
aAdd (aRegC165[nPos], SPED014->NOMMOT)				//11 - NOM_MOT
aAdd (aRegC165[nPos], SPED014->CPFMOT)				//12 - CPF
If nLayout >= 2 //Ato Cotepe 19/2008
	aAdd (aRegC165[nPos], SPED014->UFID)			//13 - UF_ID
EndIf
GrvRegTrb (cAlias, nRelac, aRegC165)
//
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC170   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³         ITENS DO DOCUMENTO (MODELO 01 E 04)                ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C170                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com a informacao de cada item do docu- ³±±
±±³          ³ mento fiscal processado no while da funcao principal.      ³±±
±±³          ³Somente sera gravado os documentos fiscais modelo 01 e 04   ³±±
±±³          ³ nos outros casos, sera utilizdo para gerar outros registros³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada Registro C100                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±³          ³aRegC170 -> Informacoes sobre os itens do documento fiscal  ³±±
±±³          ³ processado no while da funcao principal.                   ³±±
±±³          ³cEspecie -> Modelo do documento fiscal                      ³±±
±±³          |cEntSai -> Flag Entrada(1)/Saida(2).                        ³±±
±±³          |aClasFis -> Classificacao fiscal do ICMS.                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC170 (cAlias, nRelac, nItem, aRegC170, cEspecie, cEntSai, nApurIpi, cSituaDoc, aTributos, aClasFis, lGr0200, cIndEmit)
Local	lRet		:=	.F.
Local	nPos		:=	0
Local	nPos2		:=	0
Local	nQuant 		:=	0
//Quantidade nao pode ser 0
nQuant := Iif(SPED008A->QTD==0,1,SPED008A->QTD)

aAdd(aRegC170, Array(37))
nPos	:=	Len (aRegC170)
aRegC170[nPos][1] := "C170"		   					  			  			//01 - REG
aRegC170[nPos][2] := AllTrim (STR (nItem))			  			  			//02 - NUM_ITEM
aRegC170[nPos][3] := SPED008A->CODITE					  					//03 - COD_ITEM
aRegC170[nPos][5] := {nQuant, "VLR3"}							 			//05 - QTD
aRegC170[nPos][6] := SPED008A->UM						 					//06 - UNID
aRegC170[nPos][7] := SPED008A->VLRMERC			   				 			//07 - VL_ITEM
aRegC170[nPos][9] := SPED008A->MOVFIS							  			//09 - IND_MOV
aRegC170[nPos][10] := aClasFis[1]							   				//10 - CST ICMS
aRegC170[nPos][11] := SPED008A->CFOP  			   			  				//11 - CFOP
aRegC170[nPos][13] := 0 													//13 - VL_BC_ICMS_I
aRegC170[nPos][14] := 0 													//14 - ALIQ_ICMS
aRegC170[nPos][15] := 0	 													//15 - VL_ICMS_I
aRegC170[nPos][16] := 0	 													//16 - VL_BC_ST_I
aRegC170[nPos][17] := 0 													//17 - ALIQ_ST
aRegC170[nPos][18] := 0 													//18 - VL_ST_I
aRegC170[nPos][22] := 0	 													//22 - VL_BC_IPI
aRegC170[nPos][23] := 0														//23 - ALIQ_IPI
aRegC170[nPos][24] := 0														//24 - VL_IPI
aRegC170[nPos][26] := 0	 													//26 - VL_BC_PIS
aRegC170[nPos][27] := 0														//27 - ALIQ_PIS
aRegC170[nPos][28] := SPED008A->QTDBSPIS 	 								//28 - QUANT_BC_PIS
aRegC170[nPos][29] := SPED008A->ALPISVLR 									//29 - ALIQ_PIS - Reais
aRegC170[nPos][30] := 0														//30 - VL_PIS
aRegC170[nPos][32] := 0	 													//32 - VL_BC_COFINS
aRegC170[nPos][33] := 0														//33 - ALIQ_COFINS
aRegC170[nPos][34] := SPED008A->QTDBSCOF 	 								//34 - QUANT_BC_COFINS
aRegC170[nPos][35] := SPED008A->ALCOFVLR 									//35 - ALIQ_COFINS - Reais
aRegC170[nPos][36] := 0														//36 - VL_COFINS
If !(cSituaDoc$"02#03#04#05")
	aRegC170[nPos][4] := SPED008A->DESCRC			  						//04 - DESCR_COMPL
	aRegC170[nPos][8] := SPED008A->VLRDESC			 						//08 - VL_DESC_I
	aRegC170[nPos][12] := SPED008A->CODNAT									//12 - COD_NAT
	If (nPos2 := aScan (aTributos, {|aX| aX[1]=="01"})) > 0
		aRegC170[nPos][13] := aTributos[nPos2][3]							//13 - VL_BC_ICMS_I
		aRegC170[nPos][14] := aTributos[nPos2][4]							//14 - ALIQ_ICMS
		aRegC170[nPos][15] := aTributos[nPos2][5]							//15 - VL_ICMS_I
	EndIf
	If (nPos2 := aScan (aTributos, {|aX| aX[1]=="02"})) > 0
		aRegC170[nPos][16] := aTributos[nPos2][3]							//16 - VL_BC_ST_I
		aRegC170[nPos][17] := aTributos[nPos2][4]							//17 - ALIQ_ST
		aRegC170[nPos][18] := aTributos[nPos2][5]							//18 - VL_ST_I
	EndIf		
	aRegC170[nPos][19] := SPED008A->TPAPIPI					 			//19 - IND_APUR
	aRegC170[nPos][20] := aClasFis[2]	 				  		   			//20 - CST_IPI
	aRegC170[nPos][21] := SPED008A->ENQIPI									//21 - COD_ENQ
	If (nPos2 := aScan (aTributos, {|aX| aX[1]=="03"})) > 0
		aRegC170[nPos][22] := aTributos[nPos2][3]	 						//22 - VL_BC_IPI
		aRegC170[nPos][23] := aTributos[nPos2][4]							//23 - ALIQ_IPI
		aRegC170[nPos][24] := aTributos[nPos2][5]							//24 - VL_IPI
	EndIf
	aRegC170[nPos][25] := aClasFis[3]			 					  		//25 - CST_PIS
	If (nPos2 := aScan (aTributos, {|aX| aX[1]=="05"})) > 0
		aRegC170[nPos][26] := aTributos[nPos2][3]	 						//26 - VL_BC_PIS
		aRegC170[nPos][27] := aTributos[nPos2][4]							//27 - ALIQ_PIS
		aRegC170[nPos][30] := aTributos[nPos2][5]							//30 - VL_PIS
	EndIf
	aRegC170[nPos][31] := aClasFis[4]							  			//31 - CST_COFINS
	If (nPos2 := aScan (aTributos, {|aX| aX[1]=="07"})) > 0
		aRegC170[nPos][32] := aTributos[nPos2][3] 							//32 - VL_BC_COFINS
		aRegC170[nPos][33] := aTributos[nPos2][4]							//33 - ALIQ_COFINS
		aRegC170[nPos][36] := aTributos[nPos2][5]							//36 - VL_COFINS
	EndIf
	aRegC170[nPos][37] := SPED008A->CTACONT								//37 - COD_CTA
EndIf

If !(cSituaDoc$"02#03#04#05") .And.;
   ( (cEspecie$"01#1B#04") .Or. (cEspecie$"55" .And. cIndEmit == "1") )
	
	GrvRegTrb (cAlias, nRelac, aRegC170, nItem)
	lGr0200	:= .T.
	lRet	:= .T.
	
EndIf

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC171   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³              ARMAZENAMENTO DE COMBUSTIVEIS                 ³±±
±±³          ³                                                            ³±±
±±³Descri‡…o ³Geracao e gravacao do Registro C171                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com todas as guias de recolhimento com ³±±
±±³          ³ a data de referencia no periodo apurado.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) para cada Registro 450                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registro        ³±±
±±³          ³nItem -> Flag de relacionamento com os sub-registro         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC171 (cAlias, nRelac, nItem)
Local	aRegC171	:=	{}
Local	lRet		:=	.T.
Local	nPos		:=	0

aAdd(aRegC171, {})
nPos	:=	Len (aRegC171)
aAdd (aRegC171[nPos], "C171")						//01 - REG
aAdd (aRegC171[nPos], SPED030->NUMTANQ)				//02 - NUM_TANQUE
aAdd (aRegC171[nPos], {SPED030->QTDARM,"VLR3"})	//03 - QTDE

GrvRegTrb (cAlias, nRelac, aRegC171, nItem)
	
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC172   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³              OPERACOES COM ISS (MODELO 01)                 ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C172                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com a informacao de ISS do Livro Fiscal³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³4(1:1) Para cada Registro C170                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³cAliasSPED -> Alias da tabela posicionada                   ³±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC172 (cAlias, nRelac, nItem)
Local	lRet   		:=	.T.
Local	aReg		:=	{}
Local	nPos		:=	0

aAdd(aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "C172")	 	   	  			//01 - REG
aAdd (aReg[nPos], SPED023->BASE)				//02 - VL_BC_ISS_I
aAdd (aReg[nPos], SPED023->ALIQ) 				//03 - ALIQ_ISS
aAdd (aReg[nPos], SPED023->VLR)					//04 - VL_ISS_I

GrvRegTrb (cAlias, nRelac, aReg, nItem)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC173   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³           OPERACOES COM MEDICAMENTOS (MODELO 01)           ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C173                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³da funcao GrvRegTrb com a informacao do lote do produto(SB8)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³4(1:1) Para cada Registro C170                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³nItem -> Contador do item para cada documento fiscal.  	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC173 (cAlias, nRelac, nItem)
Local	lRet		:=	.T.
Local	aReg		:=	{}
Local	nPos		:=	0

aAdd(aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "C173")												//01 - REG
aAdd (aReg[nPos], SPED031->NUMLOT )										//02 - LOTE_MED
aAdd (aReg[nPos], STR(SPED031->QTDLOT))								//03 - QTD_ITEM
aAdd (aReg[nPos], SPED031->DTFAB )										//04 - DT_FAB
aAdd (aReg[nPos], SPED031->DTVAL )										//05 - DT_VAL
aAdd (aReg[nPos], SPED031->TPBCICST )									//06 - IND_MED
aAdd (aReg[nPos], SPED031->TPMED )										//07 - TP_PROD
aAdd (aReg[nPos], SPED031->PRMAXTAB)									//08 - VL_TAB_MAX

GrvRegTrb (cAlias, nRelac, aReg, nItem)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC174   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³          OPERACOES COM ARMAS DE FOGO (MODELO 01)           ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C174                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com a informacao de cada complemento   ³±±
±±³          ³ de produto (SB5) posicionado no momento.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³4(1:1) Para cada Registro C170                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC174 (cAlias, nRelac, nItem)
Local	lRet		:=	.T.
Local	aReg		:=	{}
Local	nPos		:=	0

aAdd(aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "C174")										//01 - REG
aAdd (aReg[nPos], SPED032->TPARMA)								//02 - IND_ARM
aAdd (aReg[nPos], SPED032->NUMSER)								//03 - NUM_ARM
aAdd (aReg[nPos], SPED032->DESCR)								//04 - DESCR_COMPL

GrvRegTrb (cAlias, nRelac, aReg, nItem)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC175   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³          OPERACOES COM VEICULOS NOVOS (MODELO 01)          ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C175                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com a informacao de cada complemento   ³±±
±±³          ³ de produto (SB5) posicionado no momento.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³4(1:1) Para cada Registro C170                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³aPartDoc -> Informacoes sobre o participante do documento.  |±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC175 (cAlias, nRelac, nItem)
Local	lRet		:=	.T.
Local	aReg		:=	{}
Local	nPos		:=	0

aAdd(aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "C175")										//01 - REG
aAdd (aReg[nPos], SPED033->TPOPER)								//02 - IND_VEIC_OPER
aAdd (aReg[nPos], SPED033->CNPJCONC)							//03 - CNPJ
aAdd (aReg[nPos], SPED033->UFCONC)								//04 - UF
aAdd (aReg[nPos], SPED033->CHASSI)								//05 - CHASSI_VEIC

GrvRegTrb (cAlias, nRelac, aReg, nItem)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC176   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                   RESSARCIMENTO - ST                       ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C176                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com a informacao de cada complemento   ³±±
±±³          ³ de produto (SB5) posicionado no momento.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³4(1:1) Para cada Registro C170                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³aPartDoc -> Informacoes sobre o participante do documento.  |±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC176 (cAlias, nRelac, nItem)
Local	lRet		:=	.T.
Local	aReg		:=	{}
Local	nPos		:=	0

aAdd(aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "C176")										//01 - REG
aAdd (aReg[nPos], SPED034->MODELO)								//02 - COD_MOD_ULT_E
aAdd (aReg[nPos], SPED034->NUMERO)								//03 - NUM_DOC_ULT_E
aAdd (aReg[nPos], SPED034->SERIE)								//04 - SER_ULT_E
aAdd (aReg[nPos], SPED034->DTULTENT)							//05 - DR_ULT_E
aAdd (aReg[nPos], SPED034->IDPART)								//06 - COD_PART_ULT_E
aAdd (aReg[nPos], {SPED034->QTD,"VLR3"})						//07 - QUANT_ULT_E
aAdd (aReg[nPos], {SPED034->VLRUNIT,"VLR3"})					//08 - VL_UNIT_ULT_E
aAdd (aReg[nPos], {SPED034->BASEST,"VLR3"})					//09 - VL_UNIT_BC_ST

GrvRegTrb (cAlias, nRelac, aReg, nItem)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC177   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³          OPERACOES COM SELO DE CONTROLE DE IPI             ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C177                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com a informacao de ISS do Livro Fiscal³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³4(1:1) Para cada Registro C177                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³cAliasSPED -> Alias da tabela posicionada                   ³±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC177 (cAlias, nRelac, nItem)
Local	lRet   		:=	.T.
Local	aReg		:=	{}
Local	nPos		:=	0

aAdd(aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "C177")	 	   	   				//01 - REG
aAdd (aReg[nPos], SPED035->CODSELO)					//02 - COD_SELO_IPI
aAdd (aReg[nPos], Alltrim(STR(SPED035->QTD)))	   	//03 - QT_SELO_IPI

GrvRegTrb (cAlias, nRelac, aReg, nItem)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC178   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³ PRODUTOS SUJEITOS A TRIBUTACAO DE IPI POR UNIDADE OU QTD   ³±±
±±³          ³                                                            ³±±
±±³Descri‡…o ³Geracao e gravacao do Registro C178                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com todas as guias de recolhimento com ³±±
±±³          ³ a data de referencia no periodo apurado.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) para cada Registro 450                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registro        ³±±
±±³          ³nItem -> Flag de relacionamento com os sub-registro         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC178 (cAlias, nRelac, nItem)
Local	aRegC178	:=	{}
Local	lRet		:=	.T.
Local	nPos		:=	0

aAdd(aRegC178, {})
nPos	:=	Len (aRegC178)
aAdd (aRegC178[nPos], "C178")						//01 - REG
aAdd (aRegC178[nPos], SPED036->CLASSENQ)			//02 - CL_ENQ
aAdd (aRegC178[nPos], SPED036->VLR)					//03 - VL_UNID
aAdd (aRegC178[nPos], SPED036->QTD)					//04 - QUANT_PAD

GrvRegTrb (cAlias, nRelac, aRegC178, nItem)
	
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC179   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³              INFORMACOES COMPLEMENTARES - ST               ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C179                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com a informacao de cada complemento   ³±±
±±³          ³ de produto (SB5) posicionado no momento.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³4(1:1) Para cada Registro C170                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³aPartDoc -> Informacoes sobre o participante do documento.  |±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC179 (cAlias, nRelac, nItem)
Local	lRet		:=	.T.
Local	aReg		:=	{}
Local	nPos		:=	0

aAdd(aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "C179")										//01 - REG
aAdd (aReg[nPos], SPED037->BCORID)								//02 - BC_ST_ORIG_DEST
aAdd (aReg[nPos], SPED037->VLRREP)								//03 - ICMS_ST_REP
aAdd (aReg[nPos], SPED037->VLRCOMPL)							//04 - ICMS_ST_COMPL
aAdd (aReg[nPos], SPED037->BCRET)								//05 - BC_RET
aAdd (aReg[nPos], SPED037->VLRRET)								//06 - ICMS_RET

GrvRegTrb (cAlias, nRelac, aReg, nItem)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC190   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³      REGISTRO ANALITICO DO DOCUMENTO (MODELO 01, 04 e 55)  ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro C190                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas no array   ³±±
±±³          ³ aRegC170(Itens) aglutinados CFOP, CST e ALIQ.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada Registro C100                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aRegC170 -> Informacoes dos Itens do documento fiscal       ³±±
±±³          ³cAliasSPED -> Alias da tabela posicionada no momento        ³±±
±±³          ³aRegC190 -> Array contendo as informacoes aglutinadas do    ³±±
±±³          ³ do documento fiscal para posterior geracao na funcao prin- ³±±
±±³          ³ cipal.                                                     |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC190 (aRegC170, aRegC190, cSituaDoc, aApurIC, aApurST)
Local	lRet   		:=	.T.
Local	nPos		:=	0

If (nPos := aScan (aRegC190, {|aX| aX[2]==aRegC170[1][10] .And. aX[3]==aRegC170[1][11] .And. aX[4]==aRegC170[1][14]}) ) == 0
	aAdd(aRegC190, {})
	nPos	:=	Len (aRegC190)
	aAdd (aRegC190[nPos], "C190")	 	   				//01 - REG
	aAdd (aRegC190[nPos], aRegC170[1][10])				//02 - CST
	aAdd (aRegC190[nPos], aRegC170[1][11])				//03 - CFOP
	aAdd (aRegC190[nPos], aRegC170[1][14])				//04 - ALIQ_ICMS
	aAdd (aRegC190[nPos], 0)							//05 - VL_OPR
	aAdd (aRegC190[nPos], 0)							//06 - VL_BC_ICMS
	aAdd (aRegC190[nPos], 0)	 		  				//07 - VL_ICMS
	aAdd (aRegC190[nPos], 0)	 						//08 - VL_BC_ICMS_ST
	aAdd (aRegC190[nPos], 0)	 		  				//09 - VL_ICMS_ST
	aAdd (aRegC190[nPos], 0)	 		  				//10 - VL_RED_BC
	aAdd (aRegC190[nPos], 0)	 						//11 - VL_IPI
EndIf

If !(cSituaDoc$"02#03#04#05")
	aRegC190[nPos][5]	+=	SPED008A->VLRTOTAL			//06 - VL_OPR
	aRegC190[nPos][6]	+=	aRegC170[1][13]				//06 - VL_BC_ICMS
	aRegC190[nPos][7]	+=	aRegC170[1][15]				//07 - VL_ICMS
	aRegC190[nPos][8]	+=	aRegC170[1][16]				//08 - VL_BC_ICMS_ST
	aRegC190[nPos][9]	+=	aRegC170[1][18]				//09 - VL_ICMS_ST
	aRegC190[nPos][10]	+=	SPED008A->REDBICM			//10 - VL_RED_BC
	aRegC190[nPos][11]	+=	aRegC170[1][24]				//11 - VL_IPI

	If aRegC170[1][15] > 0
		aApurIC := ApuraMov( "IC", aApurIC, aRegC170[1][11], (cAliasSPED)->DTES,,aRegC170[1][15])
	EndIf

	If aRegC170[1][18] > 0
		aApurST := ApuraMov("ST", aApurST, aRegC170[1][11], (cAliasSPED)->DTES, (cAliasSPED)->UF,aRegC170[1][18])
	EndIf

Endif

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC195   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³           OBSERVACOES DO LANCAMENTO FISCAL                 ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C195                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com o embasamento legal para tais      ³±±
±±³          ³ observacoes                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada 0450                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³cCodObs -> Codigo de relacionamento com o 0450              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC195 (cAlias,nRelac,cItem)
Local	aRegC195	:=	{}
Local	lRet		:=	.T.
Local	nPos		:=	0

aAdd(aRegC195, {})
nPos	:=	Len (aRegC195)
aAdd (aRegC195[nPos], "C195")
aAdd (aRegC195[nPos], SPED009->CODOBS)
aAdd (aRegC195[nPos], SPED009->TXTCOMPL)

GrvRegTrb (cAlias, nRelac, aRegC195, cItem)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC197   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³           AJUSTES POR DOCUMENTO FISCAL                     ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C197                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³4(1:N) Para cada C195                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³cCodObs -> Codigo de relacionamento com o 0450              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC197 (cAlias,nRelac,cItem)

Local	aRegC197	:=	{}
Local	lRet		:=	.T.
Local	nPos		:=	0
//
aAdd(aRegC197, {})
nPos	:=	Len (aRegC197)
aAdd (aRegC197[nPos], "C197")							//01 - REG
aAdd (aRegC197[nPos], SPED009A->CODAJU)					//02 - COD_AJ
aAdd (aRegC197[nPos], SPED009A->DESCCOM)				//03 - DESCR_COMPL_AJ
aAdd (aRegC197[nPos], SPED009A->CODITE)					//04 - COD_ITEM
aAdd (aRegC197[nPos], SPED009A->BSICM)					//05 - VL_BC_ICMS
aAdd (aRegC197[nPos], SPED009A->ALQICM)					//06 - ALIQ_ICMS
aAdd (aRegC197[nPos], SPED009A->VLRICMS)				//07 - VL_ICMS
aAdd (aRegC197[nPos], SPED009A->OUTVLR)					//08 - VL_OUTROS
//
GrvRegTrb (cAlias, nRelac, aRegC197, cItem)
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC300  ³ Autor ³Liber De Esteban                  ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                                       ³±±
±±³          ³C300 - RESUMO DIARIO DAS NOTAS FISCAIS DE VENDA A CONSUMIDOR(MODELO 02)³±±
±±³          ³                                                                       ³±±
±±³          ³- Geracao e gravacao do Registro C300                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves da funcao  ³±±
±±³          ³ GrvRegTrb com as informacoe contidas no array aRegC100(Cabecalho) e   ³±±
±±³          ³ aRegC170(Itens) para o Modelo 02.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³C300 - 2(varios por arquivo)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aRegC100 -> Informacoes sobre todos documentos fiscais processados no  ³±±
±±³          ³ while da funcao principal.                                            ³±±
±±³          ³aRegC170 -> Informacoes sobre os itens dos documentos fiscais proces-  ³±±
±±³          ³ sados no while da funcao principal.                                   ³±±
±±³          ³aRegC300 -> Informacoes sobre o cabecalho dos documentos               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC300 (aRegC100, aRegC300, aRegC310, cDtDoc)
Local	lRet	:=	.T.
Local	nPos	:=	0
Local	nPos2	:=	0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO C300 - RESUMO DIARIO DAS NOTAS FISCAIS DE VENDA A CONSUMIDOR(MODELO 02)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((nPos := aScan (aRegC300, {|aX| aX[1]==cDtDoc .And. aX[2]==aRegC100[1][5] .And. aX[3]==aRegC100[1][7] .And. aX[7]==aRegC100[1][10]}))==0)
	aAdd(aRegC300, {})
	nPos	:=	Len (aRegC300)
	aAdd (aRegC300[nPos], cDtDoc)	 	   			//01 - REG
	aAdd (aRegC300[nPos], aRegC100[1][5])			//02 - COD_MOD
	aAdd (aRegC300[nPos], aRegC100[1][7])			//03 - SER
	aAdd (aRegC300[nPos], "")						//04 - SUB
	aAdd (aRegC300[nPos], aRegC100[1][8])			//05 - NUM_DOC_INI
	aAdd (aRegC300[nPos], aRegC100[1][8])			//06 - NUM_DOC_FIN
	aAdd (aRegC300[nPos], (cAliasSPED)->DTEMIS)	//07 - DT_DOC
	aAdd (aRegC300[nPos], 0)						//08 - VL_DOC
	aAdd (aRegC300[nPos], 0)						//09 - VL_PIS
	aAdd (aRegC300[nPos], 0)						//10 - VL_COFINS
	aAdd (aRegC300[nPos], SPED008A->CTACONT)		//11 - COD_CTA
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Range de Numero de Documentos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (aRegC100[1][8]<aRegC300[nPos][5])
	aRegC300[nPos][5]	:=	aRegC100[1][8]			//05 - NUM_DOC_INI
EndIf

If (aRegC100[1][8]>aRegC300[nPos][6])
	aRegC300[nPos][6]	:=	aRegC100[1][8]			//06 - NUM_DOC_FIN
EndIf

If ("02"==aRegC100[1][6])	//02=Situacao de cancelada
	aAdd(aRegC310, {})
	nPos2	:=	Len (aRegC310)
	aAdd (aRegC310[nPos2], cDtDoc)	 	   			//01 - REG
	aAdd (aRegC310[nPos2], aRegC100[1][8])	 	   	//02 - NUM_DOC_CANC
Else
	aRegC300[nPos][8]	+=	aRegC100[1][12]			//VL_DOC
	aRegC300[nPos][9]	+=	aRegC100[1][26]			//VL_PIS
	aRegC300[nPos][10]	+=	aRegC100[1][27]			//VL_COFINS
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³C320C321  ³ Autor ³Liber De Esteban                  ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                                       ³±±
±±³          ³C320 - RESUMO DIARIO DAS NOTAS FISCAIS DE VENDA A CONSUMIDOR(MODELO 02)³±±
±±³          ³       C321 - ITENS DO RESUMO DIARIO DOS DOCUMENTOS(MODELO 02)         ³±±
±±³          ³                                                                       ³±±
±±³          ³- Geracao e gravacao do Registro C300 e C321                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves da funcao  ³±±
±±³          ³ GrvRegTrb com as informacoe contidas no array aRegC100(Cabecalho) e   ³±±
±±³          ³ aRegC170(Itens) para o Modelo 02.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³C320 - 2(varios por arquivo)                                           ³±±
±±³          ³C321 - 3(1:N) Para cada C300                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aRegC100 -> Informacoes sobre todos documentos fiscais processados no  ³±±
±±³          ³ while da funcao principal.                                            ³±±
±±³          ³aRegC170 -> Informacoes sobre os itens dos documentos fiscais proces-  ³±±
±±³          ³ sados no while da funcao principal.                                   ³±±
±±³          ³aRegC321 -> Informacoes sobre os itens dos documentos fiscais proces-  ³±±
±±³          ³ sados no while da funcao principal.                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function C320C321 (cSituaDoc, aRegC170, aRegC320, aRegC321, aApurIC, cDtDoc, aReg0460)
	Local	lRet	:=	.T.
	Local	nPos	:=	0
	Local	nPos2	:=	0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³REGISTRO C320 - REGISTRO ANALITICO DO RESUMO DIARIO DAS NOTAS FISCAIS DE VENDA A CONSUMIDOR  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ((nPos := aScan (aRegC320, {|aX| aX[1]==cDtDoc .And. aX[2]==aRegC170[1][10] .And. aX[3]==aRegC170[1][11] .And. aX[4]==aRegC170[1][14]}))==0)
		aAdd(aRegC320, {})
		nPos	:=	Len (aRegC320)
		aAdd (aRegC320[nPos], cDtDoc)	 	   					//01 - REG
		aAdd (aRegC320[nPos], aRegC170[1][10])					//02 - CST_ICM
		aAdd (aRegC320[nPos], aRegC170[1][11])					//03 - CFOP
		aAdd (aRegC320[nPos], aRegC170[1][14])					//04 - ALIQ_ICM
		aAdd (aRegC320[nPos], 0 )								//05 - VL_OPR
		aAdd (aRegC320[nPos], 0 )								//06 - VL_BC_ICM
		aAdd (aRegC320[nPos], 0 )								//07 - VL_ICMS
		aAdd (aRegC320[nPos], 0 )								//08 - VL_RED_BC
		aAdd (aRegC320[nPos], (cAliasSPED)->CODOBS)			//09 - COD_OBS
		If !Empty((cAliasSPED)->CODOBS)
			Reg0460 (@aReg0460,(cAliasSPED)->CODOBS)
		EndIf
	EndIf
	If !(cSituaDoc$"02#03#04#05")	//02=Situacao de cancelada
		aRegC320[nPos][5]		+=	SPED008A->VLRTOTAL			//05 - VL_OPR
		aRegC320[nPos][6]		+=	aRegC170[1][13]				//06 - VL_BC_ICMS
		aRegC320[nPos][7]		+=	aRegC170[1][15]				//07 - VL_ICMS
		aRegC320[nPos][8]		+=	SPED008A->REDBICM			//08 - VL_RED_BC
		//
		If aRegC170[1][15] > 0
			aApurIC := ApuraMov( "IC", aApurIC, aRegC170[1][11], (cAliasSPED)->DTES,,aRegC170[1][15])
		EndIf
		//
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³REGISTRO C321 - ITENS DO RESUMO DIARIO DOS DOCUMENTOS(MODELO 02)                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ((nPos2 := aScan (aRegC321, {|aX| aX[1]==nPos .And. aX[3]==aRegC170[1][3]}))==0)
		aAdd(aRegC321, {})
		nPos2	:=	Len (aRegC321)
		aAdd (aRegC321[nPos2], nPos)	 	   					//01 - RELACIONAMENTO COM O CABECALHO C320
		aAdd (aRegC321[nPos2], "C321")	 	   					//02 - REG
		aAdd (aRegC321[nPos2], aRegC170[1][3])					//03 - COD_ITEM
		aAdd (aRegC321[nPos2], {0,"VLR3"})						//04 - QTD
		aAdd (aRegC321[nPos2], aRegC170[1][6])					//05 - UNID
		aAdd (aRegC321[nPos2], 0)								//06 - VL_ITEM
		aAdd (aRegC321[nPos2], 0)								//07 - VL_DESC
		aAdd (aRegC321[nPos2], 0)								//08 - VL_BC_ICMS
		aAdd (aRegC321[nPos2], 0)					   			//09 - VL_ICMS
		aAdd (aRegC321[nPos2], 0)					   			//10 - VL_PIS
		aAdd (aRegC321[nPos2], 0)					   			//11 - VL_COFINS
	EndIf
	//
	If !(cSituaDoc$"02#03#04#05")	//02=Situacao de cancelada
		aRegC321[nPos2][4][1]	+=	aRegC170[1][5][1]	   		//04 - QTD
		aRegC321[nPos2][6]		+=	SPED008A->VLRTOTAL			//06 - VL_ITEM
		aRegC321[nPos2][7]		+=	aRegC170[1][8]				//07 - VL_DESC
		aRegC321[nPos2][8]		+=	aRegC170[1][13]				//08 - VL_BC_ICMS
		aRegC321[nPos2][9]		+=	aRegC170[1][15]				//09 - VL_ICMS
		aRegC321[nPos2][10]		+=	aRegC170[1][30]				//10 - VL_PIS
		aRegC321[nPos2][11]		+=	aRegC170[1][36]				//11 - VL_COFINS
	EndIf
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC350   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³       NOTA FISCAL DE VENDA A CONSUMIDOR (CODIGO 02)        ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C350                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas no array    ³±±
±±³          ³ aRegC100 para o Modelo 06.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(varios por arquivo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC350 (cAlias, nRelac, aRegC100, aPartDoc)
Local	lRet   		:=	.T.
Local	nPos		:=	0
Local	aRegC350	:=	{}

aAdd(aRegC350, {})
nPos	:=	Len (aRegC350)
aAdd (aRegC350[nPos], "C350")	 	   										//01 - REG
aAdd (aRegC350[nPos], aRegC100[1][7])	   									//02 - SER
aAdd (aRegC350[nPos], (cAliasSPED)->SUBSER)								//03 - SUB
aAdd (aRegC350[nPos], aRegC100[1][8])	   									//04 - NUM_DOC
aAdd (aRegC350[nPos], aRegC100[1][10])	   									//05 - DT_DOC
aAdd (aRegC350[nPos], Iif(Empty(aPartDoc[04]),aPartDoc[05],aPartDoc[04]))	//06 - CPF_CNPJ
aAdd (aRegC350[nPos], aRegC100[1][16])	   									//07 - VL_MERC
aAdd (aRegC350[nPos], aRegC100[1][12])	   									//08 - VL_DOC
aAdd (aRegC350[nPos], aRegC100[1][14])	   									//09 - VL_DESC
aAdd (aRegC350[nPos], aRegC100[1][26])	   									//10 - VL_PIS
aAdd (aRegC350[nPos], aRegC100[1][27])	   									//11 - VL_COFINS
aAdd (aRegC350[nPos], SPED008A->CTACONT )	   								//12 - COD_CTA
//
GrvRegTrb (cAlias, nRelac, aRegC350)
	
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC370   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³               ITENS DO DOCUMENTO (CODIGO 02)               ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C370                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas no array    ³±±
±±³          ³ aRegC170 para o Modelo 06.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada C350                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC370 (cAlias, nRelac, aRegC170, nItem)
Local	lRet   		:=	.T.
Local	nPos		:=	0
Local	aRegC370	:=	{}

aAdd(aRegC370, {})
nPos	:=	Len (aRegC370)
aAdd (aRegC370[nPos], "C370")	 	   					//01 - REG
aAdd (aRegC370[nPos], aRegC170[1][2])	   				//02 - NUM_ITEM
aAdd (aRegC370[nPos], aRegC170[1][3])	   				//03 - COD_ITEM
aAdd (aRegC370[nPos], aRegC170[1][5])					//04 - QTD
aAdd (aRegC370[nPos], aRegC170[1][6])	   				//05 - UNID
aAdd (aRegC370[nPos], SPED008A->VLRTOTAL)				//06 - VL_ITEM
aAdd (aRegC370[nPos], aRegC170[1][8])	   				//07 - VL_DESC

GrvRegTrb (cAlias, nRelac, aRegC370, nItem)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC390   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³         REGISTRO ANALITICO DO DOCUMENTO (MODELO 02)        ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro C390                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas no array   ³±±
±±³          ³ aRegC170(Itens) aglutinados CFOP, CST e ALIQ.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada Registro C350                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aRegC170 -> Informacoes dos Itens do documento fiscal       ³±±
±±³          ³cAliasSPED -> Alias da tabela posicionada no momento        ³±±
±±³          ³aRegC390 -> Array contendo as informacoes aglutinadas do    ³±±
±±³          ³ do documento fiscal para posterior geracao na funcao prin- ³±±
±±³          ³ cipal.                                                     |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC390 (aRegC170, aRegC390, cSituaDoc, aApurIC)
Local	lRet   		:=	.T.
Local	nPos		:=	0
//
If (nPos := aScan (aRegC390, {|aX| aX[2]==aRegC170[1][10] .And. aX[3]==aRegC170[1][11] .And. aX[4]==aRegC170[1][14]}) ) == 0
	aAdd(aRegC390, {})
	nPos	:=	Len (aRegC390)
	aAdd (aRegC390[nPos], "C390")	 	   				//01 - REG
	aAdd (aRegC390[nPos], aRegC170[1][10])				//02 - CST
	aAdd (aRegC390[nPos], aRegC170[1][11])				//03 - CFOP
	aAdd (aRegC390[nPos], aRegC170[1][14])				//04 - ALIQ_ICMS
	aAdd (aRegC390[nPos], (cAliasSPED)->VLRTOTAL)		//05 - VL_OPR
	aAdd (aRegC390[nPos], 0)							//06 - VL_BC_ICMS
	aAdd (aRegC390[nPos], 0)	 		  				//07 - VL_ICMS
	aAdd (aRegC390[nPos], 0)	 		  				//08 - VL_RED_BC
	aAdd (aRegC390[nPos], "")	 						//09 - CODOBS
EndIf
//
If !(cSituaDoc$"02#03#04#05")
	aRegC390[nPos][6]	+=	aRegC170[1][13]				//06 - VL_BC_ICMS
	aRegC390[nPos][7]	+=	aRegC170[1][15]				//07 - VL_ICMS
	aRegC390[nPos][8]	+=	SPED008A->REDBICM			//08 - VL_RED_BC
	//
	If aRegC170[1][15] > 0
		aApurIC := ApuraMov( "IC", aApurIC, aRegC170[1][11], (cAliasSPED)->DTES,,aRegC170[1][15])
	EndIf
Endif

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC425   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³            RESUMO DE ITENS DO MOVIMENTO DIARIO             ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro C425                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC425 (cAliasItEcf,aRegC425,cSituaDoc)
Local	lRet   		:=	.T.
Local	nPos		:=	0
//
If (nPos := aScan (aRegC425, {|aX| aX[1]==(cAliasItEcf)->CODTOT .And. aX[2]==(cAliasItEcf)->CODITE}) ) == 0
	aAdd(aRegC425, {})
	nPos	:=	Len (aRegC425)
	aAdd (aRegC425[nPos], (cAliasItEcf)->CODTOT)		//01 - COD_TOT (para relacionamento com o C420)
	aAdd (aRegC425[nPos], (cAliasItEcf)->CODITE)		//02 - COD_ITEM
	aAdd (aRegC425[nPos], 0)							//03 - QTD
	aAdd (aRegC425[nPos], (cAliasItEcf)->UNID)			//04 - UNID
	aAdd (aRegC425[nPos], 0)							//05 - VL_ITEM
	aAdd (aRegC425[nPos], 0)							//06 - VL_PIS
	aAdd (aRegC425[nPos], 0)							//07 - VL_COF
EndIf
//
If !(cSituaDoc$"02#03#04#05")
	aRegC425[nPos][3]	+=	((cAliasItEcf)->QTD - (cAliasItEcf)->QTDCANC)	//03 - VL_ITEM
	aRegC425[nPos][5]	+=	(cAliasItEcf)->VLR								//05 - VL_ITEM
	aRegC425[nPos][6]	+=	(cAliasItEcf)->VLRPIS							//06 - VL_PIS
	aRegC425[nPos][7]	+=	(cAliasItEcf)->VLRCOF							//07 - VL_COF
Endif

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC460   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³     NOTA FISCAL CONTA DE ENERGIA ELETRICA (MODELO 02 e 2D) ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C460                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas no array    ³±±
±±³          ³ aRegC100 para o Modelo 06.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(varios por arquivo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          |aRegC100 -> Informacoes sobre todos documentos fiscais pro- ³±±
±±³          ³ cessados no while da funcao principal.                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC460(cAliasItEcf,aRegC460,cSituaDoc,cEspecie)
Local	lRet   		:=	.T.
Local	nPos		:=	0

If (nPos := aScan (aRegC460, {|aX| aX[4]==(cAliasItEcf)->NUMDOC}) ) == 0
	aAdd(aRegC460, {})
	nPos	:=	Len (aRegC460)
	aAdd (aRegC460[nPos], "C460")	 	   									//01 - REG
	aAdd (aRegC460[nPos], cEspecie)			   								//02 - COD_MOD
	aAdd (aRegC460[nPos], cSituaDoc)	   					   				//03 - COD_SIT
	aAdd (aRegC460[nPos], (cAliasItEcf)->NUMDOC)				 		  	//04 - NUM_DOC
	aAdd (aRegC460[nPos], (cAliasItEcf)->DTRED)	   					   	//05 - DT_DOC
	aAdd (aRegC460[nPos], 0)					   							//06 - VL_DOC
	aAdd (aRegC460[nPos], 0)	   											//07 - VL_PIS
	aAdd (aRegC460[nPos], 0)	   											//08 - VL_COFINS
	//If nLayout >= 2 //Ato Cotepe 19/2008
		aAdd (aRegC460[nPos], (cAliasItEcf)->CPFCNPJ)						//09 - CPF_CNPJ
		aAdd (aRegC460[nPos], (cAliasItEcf)->NOMADQ)	   					//10 - NOM_ADQ
	//EndIf
EndIf

If !(cSituaDoc$"02#03#04#05")
	aRegC460[nPos][6]	+=	(cAliasItEcf)->VLR								//06 - VL_DOC
	aRegC460[nPos][7]	+=	(cAliasItEcf)->VLRPIS							//07 - VL_PIS
	aRegC460[nPos][8]	+=	(cAliasItEcf)->VLRCOF							//08 - VL_COF
Endif

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC470   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³               ITENS DO DOCUMENTO (MODELO 02 e 2D)          ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C470                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas no array    ³±±
±±³          ³ aRegC170 para o Modelo 06.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada C500                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          |aRegC170 -> Informacoes sobre os itens dos documentos       ³±±
±±³          ³  processados no while da funcao principal.                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC470(cAliasItEcf,aRegC470,cSituaDoc)
Local	lRet   		:=	.T.
Local	nPos		:=	0
//
If (nPos := aScan (aRegC470, {|aX| aX[1]==(cAliasItEcf)->NUMDOC .And. aX[2]==(cAliasItEcf)->CODITE}) ) == 0
	aAdd(aRegC470, {})
	nPos	:=	Len (aRegC470)
	aAdd (aRegC470[nPos], (cAliasItEcf)->NUMDOC)			//01 - NUM_DOC (para relacionamento com o C460)
	aAdd (aRegC470[nPos], (cAliasItEcf)->CODITE)	   		//02 - COD_ITEM
	aAdd (aRegC470[nPos], 0)								//03 - QTD
	aAdd (aRegC470[nPos], 0)								//04 - QTD_CANC
	aAdd (aRegC470[nPos], (cAliasItEcf)->UNID)	   			//05 - UNID
	aAdd (aRegC470[nPos], 0)	   							//06 - VL_ITEM
	aAdd (aRegC470[nPos], (cAliasItEcf)->CSTICM)	   		//07 - CST_ICM
	aAdd (aRegC470[nPos], (cAliasItEcf)->CFOP)	   			//08 - CFOP
	aAdd (aRegC470[nPos], (cAliasItEcf)->ALIQICM)	   		//09 - ALIQ_ICMS
	aAdd (aRegC470[nPos], 0)						   		//10 - VL_PIS
	aAdd (aRegC470[nPos], 0)						 		//11 - VL_COFINS
EndIf

If !(cSituaDoc$"02#03#04#05")
	aRegC470[nPos][3]	+=	(cAliasItEcf)->QTD				//03 - QTD
	aRegC470[nPos][6]	+=	(cAliasItEcf)->VLR				//06 - VL_ITEM
	aRegC470[nPos][10]	+=	(cAliasItEcf)->VLRPIS			//10 - VL_PIS
	aRegC470[nPos][11]	+=	(cAliasItEcf)->VLRCOF			//11 - VL_COFINS
Else
	aRegC470[nPos][4]	+=	(cAliasItEcf)->QTDCANC			//04 - QTD_CANC
Endif

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC490   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³      REGISTRO ANALITICO DO DOCUMENTO (MODELO 02 3 2D)      ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro C490                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas no array   ³±±
±±³          ³ aRegC170(Itens) aglutinados CFOP, CST e ALIQ.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada Registro C100                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aRegC170 -> Informacoes dos Itens do documento fiscal       ³±±
±±³          ³cAliasSPED -> Alias da tabela posicionada no momento        ³±±
±±³          ³aRegC490 -> Array contendo as informacoes aglutinadas do    ³±±
±±³          ³ do documento fiscal para posterior geracao na funcao prin- ³±±
±±³          ³ cipal.                                                     |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC490(cAliasItEcf,aRegC490,cSituaDoc,aApurIC)
Local	lRet   		:=	.T.
Local	nPos		:=	0
//
If (nPos := aScan (aRegC490, {|aX| aX[2]==(cAliasItEcf)->CSTICM .And. aX[3]==(cAliasItEcf)->CFOP .And. aX[4]==(cAliasItEcf)->ALIQICM}) ) == 0
	aAdd(aRegC490, {})
	nPos	:=	Len (aRegC490)
	aAdd (aRegC490[nPos], "C490")	 	   				//01 - REG
	aAdd (aRegC490[nPos], (cAliasItEcf)->CSTICM)		//02 - CST_ICMS
	aAdd (aRegC490[nPos], (cAliasItEcf)->CFOP)			//03 - CFOP
	aAdd (aRegC490[nPos], (cAliasItEcf)->ALIQICM)		//04 - ALIQ_ICMS
	aAdd (aRegC490[nPos], 0)							//05 - VL_OPR
	aAdd (aRegC490[nPos], 0)							//06 - VL_BC_ICMS
	aAdd (aRegC490[nPos], 0)	 		  				//07 - VL_ICMS
	aAdd (aRegC490[nPos], "")	 						//08 - COD_OBD
EndIf
//
If !(cSituaDoc$"02#03#04#05")
	aRegC490[nPos][5]	+=	(cAliasItEcf)->VLR			//07 - VL_OPR
	aRegC490[nPos][6]	+=	(cAliasItEcf)->BASEICM		//07 - VL_BC_ICMS
	aRegC490[nPos][7]	+=	(cAliasItEcf)->VLRICM		//08 - VL_ICMS
	//
	If (cAliasItEcf)->VLRICM > 0
		aApurIC := ApuraMov( "IC", aApurIC, (cAliasItEcf)->CFOP, (cAliasItEcf)->DTRED,,(cAliasItEcf)->VLRICM)
	EndIf
	//
Endif

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC495   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                 RESUMO MENSAL DE ITENS ECF                 ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro C495                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC495 (cAliasItEcf,aRegC495)
Local	lRet   		:=	.T.
Local	nPos		:=	0
//
If (nPos := aScan (aRegC495, {|aX| aX[2]==(cAliasItEcf)->ALIQICM .And. aX[3]==(cAliasItEcf)->CODITE }) ) == 0
	aAdd(aRegC495, {})
	nPos	:=	Len (aRegC495)
	aAdd (aRegC495[nPos], "C495")	 	   				//01 - REG
	aAdd (aRegC495[nPos], (cAliasItEcf)->ALIQICM)		//02 - ALIQ_ICMS
	aAdd (aRegC495[nPos], (cAliasItEcf)->CODITE)		//03 - COD_ITEM
	aAdd (aRegC495[nPos], 0)							//04 - QTD
	aAdd (aRegC495[nPos], 0)							//05 - QTD_CANC
	aAdd (aRegC495[nPos], (cAliasItEcf)->UNID)			//06 - UNID
	aAdd (aRegC495[nPos], 0)							//07 - VL_ITEM
	aAdd (aRegC495[nPos], 0)							//08 - VL_DESC
	aAdd (aRegC495[nPos], 0)							//09 - VL_CANC
	aAdd (aRegC495[nPos], 0)							//10 - VL_ACMO
	aAdd (aRegC495[nPos], 0)							//11 - VL_BC_ICMS
	aAdd (aRegC495[nPos], 0)							//12 - VL_ICMS
	aAdd (aRegC495[nPos], 0)							//13 - VL_ISEN
	aAdd (aRegC495[nPos], 0)							//14 - VL_NT
	aAdd (aRegC495[nPos], 0)							//15 - VL_ICMS_ST
EndIf
//
aRegC495[nPos][4]	+=	((cAliasItEcf)->QTD - (cAliasItEcf)->QTDCANC)
aRegC495[nPos][5]	+=	(cAliasItEcf)->QTDCANC
aRegC495[nPos][7]	+=	(cAliasItEcf)->VLR
aRegC495[nPos][8]	+=	0
aRegC495[nPos][9]	+=	0
aRegC495[nPos][10]	+=	0
aRegC495[nPos][11]	+=	(cAliasItEcf)->BASEICM
aRegC495[nPos][12]	+=	(cAliasItEcf)->VLRICM
aRegC495[nPos][14]	+=	0
aRegC495[nPos][13]	+=	0
aRegC495[nPos][15]	+=	0

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC500   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³     NOTA FISCAL CONTA DE ENERGIA ELETRICA (MODELO 06)      ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C500                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas no array    ³±±
±±³          ³ aRegC100 para o Modelo 06.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(varios por arquivo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          |aRegC100 -> Informacoes sobre todos documentos fiscais pro- ³±±
±±³          ³ cessados no while da funcao principal.                     ³±±
±±³          ³aTotaliza -> Totalizadores de valores de movimentacoes.     ³±±
±±³          ³aRegC500 -> Conteudo gravado do registro C500 para utiliza- ³±±
±±³          ³ cao em outros registros da funcao principal.               ³±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±³          ³lAchouEE -> Flag de localizacao dos compl. de EE            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC500 (cAlias, nRelac, aRegC100, aRegC500, nItem, lAchouEE, lAchouGA, lGravaC500, aReg0450)
Local	lRet   		:=	.T.
Local	nPos		:=	0
Local	nVlTerc  	:=	0
Local	nx			:=	0
Local	cCodCons	:=	""
Local	cCodInf 	:=	(cAliasSPED)->CODCPL
Local	cCodPart	:=	""

If !(aRegC100[1][6]$"02#03#04#05")
	If aRegC100[1][5] == "06" .And. lAchouEE
		cCodCons := SPED010->IDCLCONS
		nVlTerc  := SPED010->VLRTERC
	ElseIf aRegC100[1][5] == "28" .And. lAchouGA
		cCodCons := SPED012->IDCLCONS
		nVlTerc  := SPED012->VLRTERC
	EndIf
	cCodPart := aRegC100[1][4]
EndIf

aAdd(aRegC500, {})
nPos	:=	Len (aRegC500)
aAdd (aRegC500[nPos], "C500")	 	   							//01 - REG
aAdd (aRegC500[nPos], aRegC100[1][2])	   						//02 - IND_OPER
aAdd (aRegC500[nPos], aRegC100[1][3])	   						//03 - IND_EMIT
aAdd (aRegC500[nPos], cCodPart)	 		  						//04 - COD_PART
aAdd (aRegC500[nPos], aRegC100[1][5])	   						//05 - COD_MOD
aAdd (aRegC500[nPos], aRegC100[1][6])	   						//06 - COD_SIT
aAdd (aRegC500[nPos], aRegC100[1][7])	   						//07 - SER
aAdd (aRegC500[nPos], (cAliasSPED)->SUBSER)					//08 - SUB
aAdd (aRegC500[nPos], cCodCons )								//09 - COD_CONS
aAdd (aRegC500[nPos], aRegC100[1][8])	   						//10 - NUM_DOC
aAdd (aRegC500[nPos], (cAliasSPED)->DTEMIS)					//11 - DT_DOC
If (aRegC100[1][6]$"02#03#04#05")
	For nx := 12 to 25
		aAdd (aRegC500[nPos], "")		 						//NAO INFORMAR PARA DOC CANCELADO
	Next
Else
	aAdd (aRegC500[nPos], aRegC100[1][11])	   					//12 - DT_E_S
	aAdd (aRegC500[nPos], aRegC100[1][12])	   					//13 - VL_DOC
	aAdd (aRegC500[nPos], aRegC100[1][14])	   					//14 - VL_DESC
	aAdd (aRegC500[nPos], aRegC100[1][16])	   					//15 - VL_FORN
	aAdd (aRegC500[nPos], (cAliasSPED)->VLRABAT)				//16 - VL_SERV_NT
	aAdd (aRegC500[nPos], nVlTerc)	 	  						//17 - VL_TERC
	aAdd (aRegC500[nPos], aRegC100[1][20])	   					//18 - VL_DA
	aAdd (aRegC500[nPos], aRegC100[1][21])	   					//19 - VL_BC_ICMS
	aAdd (aRegC500[nPos], aRegC100[1][22])	   					//20 - VL_ICMS
	aAdd (aRegC500[nPos], aRegC100[1][23])	   					//21 - VL_BC_ICMS_ST
	aAdd (aRegC500[nPos], aRegC100[1][24])	   					//22 - VL_ICMS_ST
	aAdd (aRegC500[nPos], cCodInf)								//23 - COD_INF
	aAdd (aRegC500[nPos], aRegC100[1][26])	   					//24 - VL_PIS
	aAdd (aRegC500[nPos], aRegC100[1][27])	   					//25 - VL_COFINS
EndIf
//
If !Empty(cCodInf) .And. SPED006->(dbSeek(cIdEnt+cCodInf)) .And. (nPos := aScan (aReg0450, {|aX| aX[2]==cCodInf})==0)
	aAdd(aReg0450, {})
	nPos	:=	Len (aReg0450)
	aAdd (aReg0450[nPos], "0450")
	aAdd (aReg0450[nPos], cCodInf)
	aAdd (aReg0450[nPos], SPED006->DESCR)
EndIf
//
GrvRegTrb (cAlias, nRelac, aRegC500, nItem)
	
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegC510   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³               ITENS DO DOCUMENTO (MODELO 06)               ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro C510                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas no array    ³±±
±±³          ³ aRegC170 para o Modelo 06.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada C500                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          |aRegC170 -> Informacoes sobre os itens do documento         ³±±
±±³          ³aPartDoc -> Array com informacoes sobre o participante do   ³±±
±±³          ³ documento fiscal                                           ³±±
±±³          ³aRegC510 -> Conteudo gravado do registro C510 para utiliza- ³±±
±±³          ³ cao em outros registros da funcao principal.               ³±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC510 (cAlias, nRelac, aRegC170, aPartDoc, aRegC510, nItem, lAchouCTE, lGravaC500, cEntSai, cEspecie, lGr0200, aReg0150)
	Local	lRet   		:=	.T.
	Local	nPos		:=	0
	Local	cCodClas	:= ""
	Local	cIndRec		:= ""
	Local	cPartRP		:= ""
	//
	If lAchouCTE
		cCodClas	:= SPED029->CODCLASS
		cIndRec		:= SPED029->TPREC
		If !Empty(cIndRec)
			cIndRec := IIF(cIndRec$"0/1/2/3/4","0","1")
		EndIf
		cPartRP		:= SPED029->IDPARTRP
		InfPartDoc(SPED029->IDPARTRP,@aReg0150,.F.,,cAlias)
	Else
		AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - Item: "+Alltrim(SPED008A->NUMITE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado complemento do item da NF de consumo"})
	EndIf
	//
	aAdd(aRegC510, {})
	nPos	:=	Len (aRegC510)
	aAdd (aRegC510[nPos], "C510")	 	   					//01 - REG
	aAdd (aRegC510[nPos], aRegC170[1][2])	   				//02 - NUM_ITEM
	aAdd (aRegC510[nPos], aRegC170[1][3])	   				//03 - COD_ITEM
	aAdd (aRegC510[nPos], cCodClas)							//04 - COD_CLASS
	aAdd (aRegC510[nPos], aRegC170[1][5])					//05 - QTD
	aAdd (aRegC510[nPos], aRegC170[1][6])	   				//06 - UNID
	aAdd (aRegC510[nPos], SPED008A->VLRTOTAL)				//07 - VL_ITEM
	aAdd (aRegC510[nPos], aRegC170[1][8])	   				//08 - VL_DESC
	aAdd (aRegC510[nPos], aRegC170[1][10])	   				//09 - CST_ICM
	aAdd (aRegC510[nPos], aRegC170[1][11])	   				//10 - CFOP
	aAdd (aRegC510[nPos], aRegC170[1][13])	   				//11 - VL_BC_ICMS
	aAdd (aRegC510[nPos], aRegC170[1][14])	   				//12 - ALIQ_ICMS
	aAdd (aRegC510[nPos], aRegC170[1][15])	   				//13 - VL_ICMS
	aAdd (aRegC510[nPos], aRegC170[1][16])	   				//14 - VL_BC_ICMS_ST
	aAdd (aRegC510[nPos], aRegC170[1][17])	   				//15 - ALIQ_ICMS_ST
	aAdd (aRegC510[nPos], aRegC170[1][18])	   				//16 - VL_ICMS_ST
	aAdd (aRegC510[nPos], cIndRec)		   					//17 - IND_REC
	aAdd (aRegC510[nPos], cPartRP)		   					//18 - COD_PART
	aAdd (aRegC510[nPos], aRegC170[1][30])	   				//19 - VL_PIS
	aAdd (aRegC510[nPos], aRegC170[1][36])	   				//20 - VL_COFINS
	aAdd (aRegC510[nPos], aRegC170[1][37])					//21 - COD_CTA
	//
	If cEntSai == "2" .And. lGravaC500 .And. cEspecie $ "06#28"
		GrvRegTrb (cAlias, nRelac, {aRegC510[nPos]}, nItem)
		lGr0200 := .T.
	EndIf

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |RegC590   ³ Autor ³Liber de Esteban       ³ Data ³28.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³C590 - REGISTRO ANALITICO DO DOCUMENTO (MODELOS 06, 21 E 22)³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas na tabela   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³E760 - 3(1:N) Para cada E700                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cAliasSPED -> Alias da tabela aberta no momento.            ³±±
±±³          ³aRegC590 -> Array com as informacoes acumuladas             ³±±
±±³          ³cSituaDoc -> Situação do documento                          ³±±
±±³          ³aClasFis -> Codigo da Situação Tributaria                   ³±±
±±³          |cEntSai -> Flag Entrada(1)/Saida(2).                        ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC590 (aRegC590,aRegC170,cSituaDoc,aApurIC,aApurST)
Local	lRet	:=	.T.
Local	nPos	:=	0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO C590 - REGISTRO ANALITICO DOS DOCUMENTOS (MODELOS 06, 21 E 22)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((nPos := aScan (aRegC590, {|aX| aX[2]==aRegC170[1][10] .And. aX[3]==aRegC170[1][11] .And. aX[4]==aRegC170[1][14]}))==0)
	aAdd (aRegC590, {})
	nPos	:=	Len (aRegC590)
	aAdd (aRegC590[nPos], "C590")							//01 - REG
	aAdd (aRegC590[nPos], aRegC170[1][10])					//02 - CST_ICMS
	aAdd (aRegC590[nPos], aRegC170[1][11])					//03 - CFOP
	aAdd (aRegC590[nPos], aRegC170[1][14])					//04 - ALIQ_ICMS
	aAdd (aRegC590[nPos], 0)						   		//05 - VL_OPR
	aAdd (aRegC590[nPos], 0)						   		//06 - VL_BC_ICMS
	aAdd (aRegC590[nPos], 0)						   		//07 - VL_ICMS
	aAdd (aRegC590[nPos], 0)						   		//08 - VL_BC_ICMS_ST
	aAdd (aRegC590[nPos], 0)						   		//09 - VL_ICMS_ST
	aAdd (aRegC590[nPos], 0)						   		//10 - VL_RED_BC
	aAdd (aRegC590[nPos], "")						   		//11 - COD_OBS
EndIf
//
If !(cSituaDoc$"02#03#04#05")
	aRegC590[nPos][5]	+=	SPED008A->VLRTOTAL				//05 - VL_OPR
	aRegC590[nPos][6]	+=	aRegC170[1][13]					//06 - VL_BC_ICMS
	aRegC590[nPos][7]	+=	aRegC170[1][15]					//07 - VL_ICMS
	aRegC590[nPos][8]	+=	aRegC170[1][16]					//08 - VL_BC_ICMS_ST
	aRegC590[nPos][9]	+=	aRegC170[1][18]					//10 - VL_ICMS_ST
	aRegC590[nPos][10]	+=	SPED008A->REDBICM				//11 - VL_RED_BC
	//
	If aRegC170[1][15] > 0
		aApurIC := ApuraMov("IC", aApurIC, aRegC170[1][11], (cAliasSPED)->DTES,,aRegC170[1][15])
	EndIf
	//
	If aRegC170[1][18] > 0
		aApurST := ApuraMov("ST", aApurST, aRegC170[1][11], (cAliasSPED)->DTES,(cAliasSPED)->UF,aRegC170[1][18])
	EndIf
EndIf

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegC600  ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³   C600 - CONSOLIDACAO DE NOTAS FISCAIS/CONTA DE ENERGIA    ³±±
±±³          ³                   ELETRICA (MODELO 06)                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas no array    ³±±
±±³          ³ aRegC500/aRegC510/aTotaliza/aPartDoc/ para o Modelo 06     ³±±
±±³          ³ que sera gravado no final da funcao principal.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³C600 - 2(varios por arquivo)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|aRegC500 -> Conteudo gravado do registro C500 para utiliza- ³±±
±±³          ³ cao em outros registros da funcao principal.               ³±±
±±³          ³aRegC510 -> Conteudo gravado do registro C510 para utiliza- ³±±
±±³          ³ cao em outros registros da funcao principal.               ³±±
±±³          |aTotaliza -> Totalizadores de valores de movimentacoes.     ³±±
±±³          ³aPartDoc -> Array com informacoes sobre o participante do   ³±±
±±³          ³ documento fiscal, este array eh montado pela funcao princi-³±±
±±³          ³ pal.                                                       ³±±
±±³          ³aRegC600 -> Array contendo as informacoes processadas pela  ³±±
±±³          ³ funcao a ser retornado para gravacao pela funcao principal.³±±
±±³          ³aRegC610 -> Array contendo as informacoes processadas pela  ³±±
±±³          ³ funcao a ser retornado para gravacao pela funcao principal.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function C600C610 (cAlias, aRegC170, aRegC600, aRegC601, aRegC610, aRegC690, lAchouCTE, lAchouEE, lAchouGA, aPartDoc, aApurIC, aApurST, lNewDoc)
Local	lRet   		:=	.T.
Local	nPos		:=	0
Local	nPos2		:=	0
Local	nPos3		:=	0
Local	cCodCons	:=	""
Local	nVlTerc  	:=	0
Local	nConskwh  	:=	0
Local	cCodClas	:= ""
//
If lAchouCTE
	cCodClas	:= SPED029->CODCLASS
EndIf
If (cAliasSPED)->MODELO == "06" .And. lAchouEE
	cCodCons := SPED010->IDCLCONS
	nVlTerc  := SPED010->VLRTERC
	nConskwh := SPED010->CONSKWH
ElseIf (cAliasSPED)->MODELO $ "28/29" .And. lAchouGA
	cCodCons := SPED012->IDCLCONS
	nVlTerc  := SPED012->VLRTERC
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO C600 - CONSOLIDACAO DE NOTAS FISCAIS/CONTA DE ENERGIA ELETRICA (MODELO 06)|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((nPos := aScan (aRegC600, {|aX| aX[3]==aPartDoc[7] .And. aX[4]==(cAliasSPED)->SERIE .And. aX[5]==(cAliasSPED)->SUBSER .And. aX[6]==cCodCons}))==0)
	aAdd(aRegC600, {})
	nPos	:=	Len (aRegC600)
	aAdd (aRegC600[nPos], "C600")								//01 - REG
	aAdd (aRegC600[nPos], (cAliasSPED)->MODELO) 				//02 - COD_MOD
	aAdd (aRegC600[nPos], aPartDoc[7])	 	   					//03 - COD_MUN
	aAdd (aRegC600[nPos], (cAliasSPED)->SERIE) 				//04 - SER
	aAdd (aRegC600[nPos], (cAliasSPED)->SUBSER)				//05 - SUB
	aAdd (aRegC600[nPos], cCodCons) 		   					//06 - COD_CONS
	aAdd (aRegC600[nPos], {0,"VLR0"}) 							//07 - QTD_CONS
	aAdd (aRegC600[nPos], {0,"VLR0"}) 							//08 - QTD_CANC
	aAdd (aRegC600[nPos], (cAliasSPED)->DTEMIS)				//09 - DT_DOC
	aAdd (aRegC600[nPos], 0) 	   								//10 - VL_DOC
	aAdd (aRegC600[nPos], 0) 	   								//11 - VL_DESC
	aAdd (aRegC600[nPos], {0,"VLR0"}) 	   						//12 - CONS
	aAdd (aRegC600[nPos], 0) 	   								//13 - VL_FORN
	aAdd (aRegC600[nPos], 0) 	   								//14 - VL_SERV_NT
	aAdd (aRegC600[nPos], 0) 	   								//15 - VL_TERC
	aAdd (aRegC600[nPos], 0) 	   								//16 - VL_DA
	aAdd (aRegC600[nPos], 0) 	   								//17 - VL_BC_ICMS
	aAdd (aRegC600[nPos], 0) 	   								//18 - VL_ICMS
	aAdd (aRegC600[nPos], 0) 	   								//19 - VL_BC_ICMS_ST
	aAdd (aRegC600[nPos], 0) 	   								//20 - VL_ICMS_ST
	aAdd (aRegC600[nPos], 0) 	   								//21 - VL_PIS
	aAdd (aRegC600[nPos], 0) 	   								//22 - VL_COFINS
EndIf
//
If lNewDoc
	aRegC600[nPos][07][1] += 1									//07 - QTD_CONS
EndIf

If ((cAliasSPED)->SITUAC$"02#03#04#05")	//02=Documento cancelado
	If lNewDoc
		aRegC600[nPos][08][1] += 1								//08 - QTD_CANC
		//Registro C601
		aAdd(aRegC601, {})
		nPos2	:=	Len (aRegC601)
		aAdd (aRegC601[nPos2], nPos)	 	 	  				//01 - RELACIONAMENTO COM O C600
		aAdd (aRegC601[nPos2], (cAliasSPED)->NUMERO)	  		//02 - NUM_DOC_CANC
	EndIf
Else
	If lNewDoc
		aRegC600[nPos][10]	+=	(cAliasSPED)->VLRTOTAL			//10 - VL_DOC
		aRegC600[nPos][11]	+=	(cAliasSPED)->VLRDESC			//11 - VL_DESC
		aRegC600[nPos][12][1]	+=	nConskwh					//12 - CONS
		aRegC600[nPos][13]	+=	(cAliasSPED)->VLRMERC			//13 - VL_FORN
		aRegC600[nPos][14]	+=	(cAliasSPED)->VLRABAT			//14 - VL_SERV_NT
		aRegC600[nPos][15]	+=	nVlTerc							//15 - VL_TERC
		aRegC600[nPos][16]	+=	(cAliasSPED)->VLRDESP			//16 - VL_DA	
	EndIf
	aRegC600[nPos][17]	+=	aRegC170[1][13]						//17 - VL_BC_ICMS
	aRegC600[nPos][18]	+=	aRegC170[1][15]						//18 - VL_ICMS
	aRegC600[nPos][19]	+=	aRegC170[1][16]						//19 - VL_BC_ICMS_ST
	aRegC600[nPos][20]	+=	aRegC170[1][18]						//20 - VL_ICMS_ST
	aRegC600[nPos][21]	+=	aRegC170[1][30]						//21 - VL_PIS
	aRegC600[nPos][22]	+=	aRegC170[1][36]						//22 - VL_COFINS
EndIf

If ((nPos2 := aScan (aRegC600, {|aX| aX[3]==aRegC170[1][3] .And. aX[2]==cCodClas .And. aX[8]==aRegC170[1][10] .And. aX[9]==aRegC170[1][11] .And. aX[10]==aRegC170[1][14]}))==0)
	aAdd(aRegC610, {})
	nPos2	:=	Len (aRegC610)
	aAdd (aRegC610[nPos2], nPos)	 	   					//01 - RELACIONAMENTO COM O C600
	aAdd (aRegC610[nPos2], cCodClas)	  	 				//02 - COD_CLASS
	aAdd (aRegC610[nPos2], aRegC170[1][3])	   				//03 - COD_ITEM
	aAdd (aRegC610[nPos2], {0,"VLR3"})						//04 - QTD
	aAdd (aRegC610[nPos2], aRegC170[1][6])	   				//05 - UNID
	aAdd (aRegC610[nPos2], 0 )	   							//06 - VL_ITEM
	aAdd (aRegC610[nPos2], 0 )				   				//07 - VL_DESC
	aAdd (aRegC610[nPos2], aRegC170[1][10])	   			//08 - CST_ICM
	aAdd (aRegC610[nPos2], aRegC170[1][11])	   			//09 - CFOP
	aAdd (aRegC610[nPos2], aRegC170[1][14])	   			//10 - ALIQ_ICMS
	aAdd (aRegC610[nPos2], 0 )	   							//11 - VL_BC_ICMS
	aAdd (aRegC610[nPos2], 0 )	   							//12 - VL_ICMS
	aAdd (aRegC610[nPos2], 0 )	   							//13 - VL_BC_ICMS_ST
	aAdd (aRegC610[nPos2], 0 )	   							//14 - VL_ICMS_ST
	aAdd (aRegC610[nPos2], 0 )	   							//15 - VL_PIS
	aAdd (aRegC610[nPos2], 0 )	   							//16 - VL_COFINS
	aAdd (aRegC610[nPos2], aRegC170[1][37] )				//17 - COD_CTA
EndIf
aRegC610[nPos2][4][1]	+=	aRegC170[1][5][1]				//04 - QTD
If !((cAliasSPED)->SITUAC$"02#03#04#05")	//02=Documento cancelado
	aRegC610[nPos2][6]	+=	SPED008A->VLRTOTAL				//06 - VL_ITEM
	aRegC610[nPos2][7]	+=	aRegC170[1][8]					//07 - VL_DESC
	aRegC610[nPos2][11]	+=	aRegC170[1][13]					//11 - VL_BC_ICMS
	aRegC610[nPos2][12]	+=	aRegC170[1][15]					//12 - VL_ICMS
	aRegC610[nPos2][13]	+=	aRegC170[1][16]					//13 - VL_BC_ICMS_ST
	aRegC610[nPos2][14]	+=	aRegC170[1][18]					//14 - VL_ICMS_ST
	aRegC610[nPos2][15]	+=	aRegC170[1][30]					//15 - VL_PIS
	aRegC610[nPos2][16]	+=	aRegC170[1][36]					//16 - VL_COFINS
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO C690 - REGISTRO ANALITICO DOS DOCUMENTOS (MODELOS 06, 21 E 22)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((nPos3 := aScan (aRegC690, {|aX| aX[2]==aRegC170[1][10] .And. aX[3]==aRegC170[1][11] .And. aX[4]==aRegC170[1][14]}))==0)
	aAdd (aRegC690, {})
	nPos3	:=	Len (aRegC690)
	aAdd (aRegC690[nPos3], nPos)								//01 - REG
	aAdd (aRegC690[nPos3], aRegC170[1][10])					//02 - CST_ICMS
	aAdd (aRegC690[nPos3], aRegC170[1][11])	   				//03 - CFOP
	aAdd (aRegC690[nPos3], aRegC170[1][14])	   				//04 - ALIQ_ICMS
	aAdd (aRegC690[nPos3], 0)						   			//05 - VL_OPR
	aAdd (aRegC690[nPos3], 0)						   			//06 - VL_BC_ICMS
	aAdd (aRegC690[nPos3], 0)						   			//07 - VL_ICMS
	aAdd (aRegC690[nPos3], 0)						   			//08 - VL_BC_ICMS_ST
	aAdd (aRegC690[nPos3], 0)						   			//09 - VL_ICMS_ST
	aAdd (aRegC690[nPos3], 0)						   			//10 - VL_RED_BC
	aAdd (aRegC690[nPos3], "")						   			//11 - COD_OBS
EndIf
//
If !((cAliasSPED)->SITUAC$"02#03#04#05")
	aRegC690[nPos3][5]	+=	SPED008A->VLRTOTAL					//05 - VL_OPR
	aRegC690[nPos3][6]	+=	aRegC170[1][13]						//06 - VL_BC_ICMS
	aRegC690[nPos3][7]	+=	aRegC170[1][15]						//07 - VL_ICMS
	aRegC690[nPos3][8]	+=	aRegC170[1][16]						//08 - VL_BC_ICMS_ST
	aRegC690[nPos3][9]	+=	aRegC170[1][18]						//09 - VL_ICMS_ST
	aRegC690[nPos3][10]	+=	SPED008A->REDBICM					//09 - VL_RED_BC
	//
	If aRegC170[1][15] > 0
		aApurIC := ApuraMov("IC", aApurIC, aRegC170[1][11], (cAliasSPED)->DTES,,aRegC170[1][15])
	EndIf
	//
	If aRegC170[1][18] > 0
		aApurST := ApuraMov("ST", aApurST, aRegC170[1][11], (cAliasSPED)->DTES, (cAliasSPED)->UF,aRegC170[1][18])
	EndIf
EndIf

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  | RegC700  ³ Autor ³Liber de Esteban       ³ Data ³28.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³C700 - REGISTRO ANALITICO DO DOCUMENTO (MODELO 06)          ³±±
±±³          ³ EMITIDAS EM VIA UNICA (CPN. ICMS 115/03)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas na tabela   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³C700 - 3(1:N) Para cada C700                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cAliasSPED -> Alias da tabela aberta no momento.            ³±±
±±³          ³aRegC700 -> Array com as informacoes acumuladas             ³±±
±±³          ³aRegC700 -> Array com as informacoes acumuladas             ³±±
±±³          ³cChvCat79 -> Codigo da chave do arquivo emitido             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC700 (aRegC700)

Local lRet := .T.
//
If ((nPos1 := aScan (aRegC700, {|aX| aX[9]==SPED010->CHVCD115}))==0)
	aAdd (aRegC700, {})
	nPos1	:=	Len (aRegC700)
	aAdd (aRegC700[nPos1], "C700")							//01 - REG
	aAdd (aRegC700[nPos1], "06")							//02 - COD_MOD
	aAdd (aRegC700[nPos1], (cAliasSPED)->SERIE)	   		//03 - SER
	aAdd (aRegC700[nPos1], (cAliasSPED)->NUMERO)	   		//04 - NRO_INI
	aAdd (aRegC700[nPos1], (cAliasSPED)->NUMERO)	   		//05 - NRO_FIN
	aAdd (aRegC700[nPos1], (cAliasSPED)->DTEMIS)		   	//06 - DT_DOC_INI
	aAdd (aRegC700[nPos1], (cAliasSPED)->DTEMIS)		   	//07 - DT_DOC_FIM
	aAdd (aRegC700[nPos1], SPED010->NOMV115)				//08 - NOM_MEST
	aAdd (aRegC700[nPos1], SPED010->CHVCD115)				//09 - CHV_COD_DIG
EndIf
//
aRegC700[nPos1][5]	:=	(cAliasSPED)->NUMERO				//05 - NRO_FIN
aRegC700[nPos1][7]	:=	(cAliasSPED)->DTEMIS	   			//07 - DT_DOC_FIM

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  | RegC790  ³ Autor ³Liber de Esteban       ³ Data ³28.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³C790 - REGISTRO ANALITICO DO DOCUMENTO (MODELO 06)          ³±±
±±³          ³ EMITIDAS EM VIA UNICA (CPN. ICMS 115/03)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas na tabela   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³C790 - 3(1:N) Para cada C700                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cAliasSPED -> Alias da tabela aberta no momento.            ³±±
±±³          ³aRegC790 -> Array com as informacoes acumuladas             ³±±
±±³          ³aRegC700 -> Array com as informacoes acumuladas             ³±±
±±³          ³cChvCat79 -> Codigo da chave do arquivo emitido             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegC790 (aRegC790,aRegC791,aRegC170,cSituaDoc,aApurIC,aApurST)

Local	lRet	:=	.T.
Local	nPos	:=	0
Local	nPos1	:=	0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO C790 - REGISTRO ANALITICO DOS DOCUMENTOS (MODELO 06)          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((nPos := aScan (aRegC790, {|aX| aX[2]==aRegC170[1][10] .And. aX[3]==aRegC170[1][11] .And. aX[4]==aRegC170[1][14]}))==0)
	aAdd (aRegC790, {})
	nPos	:=	Len (aRegC790)
	aAdd (aRegC790[nPos], "C790")							//01 - REG
	aAdd (aRegC790[nPos], aRegC170[1][10])					//02 - CST_ICMS
	aAdd (aRegC790[nPos], aRegC170[1][11])	   				//03 - CFOP
	aAdd (aRegC790[nPos], aRegC170[1][14])	   				//04 - ALIQ_ICMS
	aAdd (aRegC790[nPos], 0)						   		//05 - VL_OPR
	aAdd (aRegC790[nPos], 0)						   		//06 - VL_BC_ICMS
	aAdd (aRegC790[nPos], 0)						   		//07 - VL_ICMS
	aAdd (aRegC790[nPos], 0)						   		//08 - VL_BC_ICMS_ST
	aAdd (aRegC790[nPos], 0)						   		//09 - VL_ICMS_ST
	aAdd (aRegC790[nPos], 0)						   		//10 - VL_RED_BC
	aAdd (aRegC790[nPos], "")						   		//11 - COD_OBS
EndIf
//
If !(cSituaDoc$"02#03#04#05")
	aRegC790[nPos][5]	+=	SPED008A->VLRTOTAL				//05 - VL_OPR
	aRegC790[nPos][6]	+=	aRegC170[1][13]					//06 - VL_BC_ICMS
	aRegC790[nPos][7]	+=	aRegC170[1][15]					//07 - VL_ICMS
	aRegC790[nPos][8]	+=	aRegC170[1][16]					//08 - VL_BC_ICMS_ST
	aRegC790[nPos][9]	+=	aRegC170[1][18]					//09 - VL_ICMS_ST
	aRegC790[nPos][10]	+=	SPED008A->REDBICM				//10 - VL_RED_BC
	//
	If aRegC170[1][15] > 0
		aApurIC := ApuraMov("IC", aApurIC, aRegC170[1][11], (cAliasSPED)->DTES,,aRegC170[1][15])
	EndIf
	//
	If aRegC170[1][18] > 0
		aApurST := ApuraMov("ST", aApurST, aRegC170[1][11], (cAliasSPED)->DTES, (cAliasSPED)->UF,aRegC170[1][18])
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³REGISTRO C791 - REGISTRO DE INFORMACOES DE ST POR UF                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ((nPos := aScan (aRegC791, {|aX| aX[2]==SPED008->UF}))==0)
			aAdd (aRegC791, {})
			nPos	:=	Len (aRegC791)
			aAdd (aRegC791[nPos], "C791")					//01 - REG
			aAdd (aRegC791[nPos], SPED008->UF)				//02 - UF
			aAdd (aRegC791[nPos], 0)						//03 - VL_BC_ICMS_ST
			aAdd (aRegC791[nPos], 0)						//04 - VL_ICMS_ST
		EndIf
		aRegC791[nPos][3]	+=	aRegC170[1][16]
		aRegC791[nPos][4]	+=	aRegC170[1][18]

	EndIf
EndIf
	
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegD100   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                         D100                               ³±±
±±³          ³     NOTA FISCAL DE SERVICO DE TRANSPORTE (MODELO 07)       ³±±
±±³          ³ CONHECIMENTO DE TRANSPORTE RODOVIARIO DE CARGAS (MODELO 08)³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro D100                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas no array   ³±±
±±³          ³ aTotaliza/aPartDoc para os Modelos 07/08.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³D100 - 2(varios por arquivo)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes.         ³±±
±±³          |cEntSai -> Flag Entrada(1)/Saida(2).                        ³±±
±±³          ³aPartDoc -> Array com informacoes sobre o participante do   ³±±
±±³          ³ documento fiscal, este array eh montado pela funcao princi-³±±
±±³          ³ pal.                                                       ³±±
±±³          |aTotaliza -> Totalizadores de valores de movimentacoes      ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³cEspecie -> Modelo do documento fiscal                      ³±±
±±³          ³cChave -> Chave para gravacao das observacoes do documento  ³±±
±±³          ³ fiscal referenciado(Registro 0450).                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD100 (cAlias, cEntSai, aTotaliza, nRelac, aReg0450)
Local	lRet   		:=	.T.
Local	aReg   		:=	{}
Local	cChvCte		:=	""
Local	cTpCte		:=	""
Local	cChvCteRef	:=	""
Local	cCodInf 	:=	(cAliasSPED)->CODCPL
//
If SPED016A->(dbSeek (cIdEnt+(cAliasSPED)->NFID))
	cChvCte		:=	SPED016A->CHVCTE
	cTpCte		:=	SPED016A->TPCTE
	cChvCteRef	:=	SPED016A->CHVCTRF
EndIf
//
aAdd (aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "D100")	 	   					//01 - REG
aAdd (aReg[nPos], (cAliasSPED)->TPOPER)			//02 - IND_OPER
aAdd (aReg[nPos], (cAliasSPED)->EMIT)				//03 - IND_EMIT
aAdd (aReg[nPos], (cAliasSPED)->IDPART)			//04 - COD_PART
aAdd (aReg[nPos], (cAliasSPED)->MODELO)			//05 - COD_MOD
aAdd (aReg[nPos], (cAliasSPED)->SITUAC)   			//06 - COD_SIT
aAdd (aReg[nPos], (cAliasSPED)->SERIE)				//07 - SER
aAdd (aReg[nPos], (cAliasSPED)->SUBSER)			//08 - SUB
aAdd (aReg[nPos], (cAliasSPED)->NUMERO)			//09 - NUM_DOC
//Ato cotepe 30/2008
If nLayout >= 3
	aAdd (aReg[nPos], cChvCte)						//CHV_CTE
EndIf
aAdd (aReg[nPos], (cAliasSPED)->DTEMIS)			//DT_DOC
aAdd (aReg[nPos], (cAliasSPED)->DTES)				//DT_A_P
//Ato cotepe 30/2008
If nLayout >= 3
	aAdd (aReg[nPos], cTpCte)						//TP_CT-e
	aAdd (aReg[nPos], cChvCteRef)					//CHV_CTE_REF
EndIf
aAdd (aReg[nPos], (cAliasSPED)->VLRTOTAL)			//VL_DOC
aAdd (aReg[nPos], (cAliasSPED)->VLRDESC)			//VL_DESC
aAdd (aReg[nPos], (cAliasSPED)->TPFRT)				//IND_FRE
aAdd (aReg[nPos], (cAliasSPED)->VLRFRT)			//VL_SERV
aAdd (aReg[nPos], aTotaliza[1])						//VL_BC_ICMS
aAdd (aReg[nPos], aTotaliza[2])						//VL_ICMS
aAdd (aReg[nPos], (cAliasSPED)->VLRABAT)			//VL_NT
aAdd (aReg[nPos], cCodInf)							//COD_INF
//Ato cotepe 09/2008
If nLayout < 3
	aAdd (aReg[nPos], aTotaliza[6])					//VL_PIS
	aAdd (aReg[nPos], aTotaliza[7])					//VL_COFINS
EndIf
aAdd (aReg[nPos], (cAliasSPED)->CTACONT)			//COD_CTA
//
If !Empty(cCodInf) .And. SPED006->(dbSeek(cIdEnt+cCodInf)) .And. (nPos := aScan (aReg0450, {|aX| aX[2]==cCodInf})==0)
	aAdd(aReg0450, {})
	nPos	:=	Len (aReg0450)
	aAdd (aReg0450[nPos], "0450")
	aAdd (aReg0450[nPos], cCodInf)
	aAdd (aReg0450[nPos], SPED006->DESCR)
EndIf
//
GrvRegTrb (cAlias, nRelac, aReg)
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegD110   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                         D110                               ³±±
±±³          ³  ITENS DA NOTA FISCAL DE SERVICO DE TRANSPORTE (MODELO 07) ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro D110                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas na tabela  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³D120 - 3(1:N) Para cada D100                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes.         ³±±
±±³          ³aRegD110 -> Array que armazena informacoes por item para    ³±±
±±³          ³ gerar por NF apos o while de ITEM.                         ³±±
±±³          ³cAliasSPED -> Alias da tabela posicionada no momento do     ³±±
±±³          | processamento.                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD110 (cAlias, aRegD110, nRelac, nItem)
Local	lRet   		:=	.T.
local	nPos		:=	0
//
aAdd (aRegD110, {})
nPos	:=	Len (aRegD110)
aAdd (aRegD110[nPos], "D110")	 	   					//01 - REG
aAdd (aRegD110[nPos], SPED008A->NUMITE)					//02 - NUM_ITEM
aAdd (aRegD110[nPos], SPED008A->CODITE)					//03 - COD_ITEM
aAdd (aRegD110[nPos], SPED008A->VLRTOTAL)				//04 - VL_SERV
aAdd (aRegD110[nPos], SPED008A->OUTVLR)					//05 - VL_OUT
//
GrvRegTrb (cAlias, nRelac, aRegD110, nItem)

Return (lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegD120   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                         D120                               ³±±
±±³          ³    COMPLEMENTO DA NOTA FISCAL DE SERVICO DE TRANSPORTE     ³±±
±±³          ³                     (MODELO 07)                            ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro D120                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas nas tabelas³±±
±±³          ³ DT6/DA3/DUY/SA1 caso tenham integracao com o TMS.          ³±±
±±³          ³O DA3 utilizado nesta funcao pode estar posicionado de acor-³±±
±±³          ³ do com a tabela  DTR quando envolver TMS ou DB1 quando     ³±±
±±³          ³ envolver o recebimento no compras (MATR145).               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³D120 - 3(1:1) Para cada D100                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes.         ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD120 (cAlias, nRelac)
Local	lRet   		:=	.T.
Local	aReg   		:=	{}

aAdd (aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "D120")	 	   							//01 - REG
aAdd (aReg[nPos], SPED016->CODMUNO)		   					//02 - COD_MUN_ORIG
aAdd (aReg[nPos], SPED016->CODMUND)		   					//03 - COD_MUN_DEST
aAdd (aReg[nPos], SPED016->IDVEIC)							//04 - VEIC_ID
If nLayout >= 2 //Ato Cotepe 19/2008
	aAdd (aReg[nPos], SPED016->UFID)						//05 - UF_ID
EndIf

GrvRegTrb (cAlias, nRelac, aReg)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegD130   ³ Autor ³Liber de Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                         D130                               ³±±
±±³          ³           COMPLEMENTO DO DOCUMENTO (MODELO 08)             ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro D130                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas nas tabelas³±±
±±³          ³ DT6/DA3/DT8 caso tenham integracao com o TMS.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:1) Para cada D100                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes.         ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³cEntSai -> Flag indicador de entrada(1)/saida(2).           ³±±
±±³          ³cAlsSA -> Alias para a tabela SA1 ou SA2 posicionada.       ³±±
±±³          ³lAchouDA3 -> Flag que identifica se a tabela DA3 foi posi-  ³±±
±±³          ³ cionada.                                                   ³±±
±±³          ³cSituaDoc -> Situacao do documento fiscal conforme funcao   ³±±
±±³          ³aMVCOMPFRT -> Array com os códigos de componentes que serão ³±±
±±³          ³ relacionados com registros do DT8, no seguinte formato:    ³±±
±±³          ³ {"FretePV","SEC/CAT","Despacho","Pedágio"}                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD130 (cAlias, nRelac, aReg0150)
Local	lRet   		:=	.T.
Local	aReg   		:=	{}
//
InfPartDoc (SPED017->IDCONSIG,@aReg0150,.F.,,cAlias)
InfPartDoc (SPED017->IDREDESP,@aReg0150,.F.,,cAlias)
//
aAdd (aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "D130")	 	   			 				//01 - REG
aAdd (aReg[nPos], SPED017->IDCONSIG)						//02 - COD_PART_CONSG
aAdd (aReg[nPos], SPED017->IDREDESP)						//03 - COD_PART_RED
aAdd (aReg[nPos], SPED017->TPFRTRED)						//04 - IND_FRT_RED
aAdd (aReg[nPos], SPED017->CODMUNO)					 		//05 - COD_MUN_ORIG
aAdd (aReg[nPos], SPED017->CODMUND)				  			//06 - COD_MUN_DEST
aAdd (aReg[nPos], SPED017->IDVEIC)				  			//07 - VEIC_ID
aAdd (aReg[nPos], SPED017->VLRLIQ)				  			//08 - VL_LIQ_FRT
aAdd (aReg[nPos], SPED017->VLRSECCA)						//09 - VL_SEC_CAT
aAdd (aReg[nPos], SPED017->VLRDESP)				   			//10 - VL_DESP
aAdd (aReg[nPos], SPED017->VLRPDG)				   			//11 - VL_PEDG
aAdd (aReg[nPos], SPED017->OUTVLR)					 		//12 - VL_OUT
aAdd (aReg[nPos], SPED017->VLRTOTAL)						//13 - VL_FRT
If nLayout >= 2 //Ato Cotepe 19/2008
	aAdd (aReg[nPos], SPED017->UFID)						//14 - UF_ID
EndIf

GrvRegTrb (cAlias, nRelac, aReg)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegD140   ³ Autor ³Liber de Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                         D140                               ³±±
±±³          ³           COMPLEMENTO DO DOCUMENTO (MODELO 09)             ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro D140                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas nas tabelas³±±
±±³          ³ DT6/DA3/DT8 caso tenham integracao com o TMS.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:1) Para cada D100                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD140 (cAlias, nRelac, aReg0150)
Local	lRet   		:=	.T.
Local	aReg   		:=	{}
//
InfPartDoc (SPED018->IDCONSIG,@aReg0150,.F.,,cAlias)
//
aAdd (aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "D140")	 	   										//01 - REG
aAdd (aReg[nPos], SPED018->IDCONSIG)									//02 - COD_PART_CONSG
aAdd (aReg[nPos], SPED018->CODMUNO)										//03 - COD_MUN_ORIG
aAdd (aReg[nPos], SPED018->CODMUND)										//04 - COD_MUN_DEST
aAdd (aReg[nPos], SPED018->TPVEIC)										//05 - IND_VEIC
aAdd (aReg[nPos], SPED018->IDVEIC)										//06 - VEIC_ID
aAdd (aReg[nPos], SPED018->TPNAVEG)										//07 - IND_NAV
aAdd (aReg[nPos], SPED018->NUMVIAG)										//08 - VIAGEM
aAdd (aReg[nPos], SPED018->VLRLIQ)										//09 - VL_LIQ_FRT
aAdd (aReg[nPos], SPED018->VLRDESPO)									//10 - VL_DESP_PORT
aAdd (aReg[nPos], SPED018->VLRDESCD)									//11 - VL_DESP_CAR_DESC
aAdd (aReg[nPos], SPED018->OUTVLR)										//12 - VL_OUT
aAdd (aReg[nPos], SPED018->VLRBRU)										//13 - VL_FRT_BRT
aAdd (aReg[nPos], SPED018->VLRMM)										//14 - VL_FRT_MM
//
GrvRegTrb (cAlias, nRelac, aReg)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegD150   ³ Autor ³Liber de Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                         D150                               ³±±
±±³          ³           COMPLEMENTO DO DOCUMENTO (MODELO 09)             ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro D150                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas nas tabelas³±±
±±³          ³ DT6/DA3/DT8 caso tenham integracao com o TMS.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:1) Para cada D100                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD150 (cAlias, nRelac)
Local	lRet   		:=	.T.
Local	aReg   		:=	{}
//
aAdd (aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "D150")	 	   										//01 - REG
aAdd (aReg[nPos], SPED019->CODMUNO)										//02 - COD_MUN_ORIG
aAdd (aReg[nPos], SPED019->CODMUND)										//03 - COD_MUN_DEST
aAdd (aReg[nPos], SPED019->IDVEIC)										//04 - VEIC_ID
aAdd (aReg[nPos], SPED019->NUMVOO)						   				//05 - VIAGEM
aAdd (aReg[nPos], SPED019->TPTAR)										//06 - IND_TFA
aAdd (aReg[nPos], SPED019->PSTAX)										//07 - VL_PESO_TX
aAdd (aReg[nPos], SPED019->VLRTER)										//08 - VL_TX_TERR
aAdd (aReg[nPos], SPED019->VLRRED)										//09 - VL_TX_RED
aAdd (aReg[nPos], SPED019->OUTVLR)										//10 - VL_OUT
aAdd (aReg[nPos], SPED019->VLRADV)										//11 - VL_TX_ADV
//
GrvRegTrb (cAlias, nRelac, aReg)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegD160  ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³          D160 - CARGA TRANSPORTADA (MODELO 08)             ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas nas tabelas³±±
±±³          ³ DT6/SA1 caso tenham integracao com o TMS.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³D120 - 3(1:1) Para cada D100                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes.         ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³cEspecie -> Modelo do documento fiscal                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD160 (cAlias, nRelac, cChave)
Local	lRet   		:=	.T.
Local	aRegD160	:=	{}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO D160 - CARGA TRANSPORTADA                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd (aRegD160, {})
nPos	:=	Len (aRegD160)
aAdd (aRegD160[nPos], "D160")	 						  		//01 - REG
If nLayout >= 3
	aAdd (aRegD160[nPos], SPED015->DESPAC)						//02 - DESPACHO
	aAdd (aRegD160[nPos], SPED015->CPFCNPJR)					//03 - CNPJ_CPF_REM
	aAdd (aRegD160[nPos], SPED015->IEREM)						//04 - IE_REM
	aAdd (aRegD160[nPos], SPED015->CODMNO)						//05 - COD_MUN_ORI
	aAdd (aRegD160[nPos], SPED015->CPFCNPJD)					//06 - CNPJ_CPF_DEST
	aAdd (aRegD160[nPos], SPED015->IEDEST)						//07 - IE_DEST
	aAdd (aRegD160[nPos], SPED015->CODMND)						//08 - COD_MUN_DEST
Else
	aAdd (aRegD160[nPos], SPED015->CPFCNPJR)					//02 - CNPJ_CPF_REM
	aAdd (aRegD160[nPos], SPEDRetEst(SubStr(SPED015->CODMNO,1,2)))	//03 - UF_REM
	aAdd (aRegD160[nPos], SPED015->IEREM)						//04 - IE_REM
	aAdd (aRegD160[nPos], SPED015->CPFCNPJD)					//05 - CNPJ_CPF_DEST
	aAdd (aRegD160[nPos], SPEDRetEst(SubStr(SPED015->CODMND,1,2)))	//06 - UF_DEST
	aAdd (aRegD160[nPos], SPED015->IEDEST)						//07 - IE_DEST
	If SPED015B->(DBSeek(cChave))
		aAdd (aRegD160[nPos], SPED015B->MODELO)					//08 - COD_MOD
		aAdd (aRegD160[nPos], SPED015B->SERIE)					//09 - SER
		aAdd (aRegD160[nPos], SPED015B->NUMERO)					//10 - NUM_DOC
		aAdd (aRegD160[nPos], SPED015B->DTEMIS)					//11 - DT_DOC
		aAdd (aRegD160[nPos], SPED015B->CHVNFE)					//12 - CHV_NFE
		aAdd (aRegD160[nPos], SPED015B->VLRTOTAL)				//13 - VL_DOC
		aAdd (aRegD160[nPos], SPED015B->VLRMERC)				//14 - VL_MERC
		aAdd (aRegD160[nPos], Alltrim(STR(SPED015B->QTDVOL)))	//15 - QTD_VOL
		aAdd (aRegD160[nPos], SPED015B->PSBRU)					//16 - PESO_BRT
		aAdd (aRegD160[nPos], SPED015B->PSLIQ)					//17 - PESO_LIQ
	Else
		AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foram encontrados os documentos do Frete"})
		aAdd (aRegD160[nPos], "")								//08 - COD_MOD
		aAdd (aRegD160[nPos], "")								//09 - SER
		aAdd (aRegD160[nPos], "")								//10 - NUM_DOC
		aAdd (aRegD160[nPos], "")								//11 - DT_DOC
		aAdd (aRegD160[nPos], "")								//12 - CHV_NFE
		aAdd (aRegD160[nPos], 0)								//13 - VL_DOC
		aAdd (aRegD160[nPos], 0)								//14 - VL_MERC
		aAdd (aRegD160[nPos], "0")								//15 - QTD_VOL
		aAdd (aRegD160[nPos], 0)								//16 - PESO_BRT
		aAdd (aRegD160[nPos], 0)								//17 - PESO_LIQ		
	EndIf
EndIf
//
GrvRegTrb (cAlias, nRelac, aRegD160)
//
Return lRet	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegD161  ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³          D161 - LOCAL DE COLETA E ENTREGA                  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas nas tabelas³±±
±±³          ³ DT6/SA1 caso tenham integracao com o TMS.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³D120 - 3(1:1) Para cada D100                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes.         ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³cEspecie -> Modelo do documento fiscal                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/	
Static Function RegD161 (cAlias, nRelac)
Local	lRet   		:=	.T.
Local	aRegD161	:=	{}	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO D161 - LOCAL DA COLETA E ENTREGA                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd (aRegD161, {})
nPos	:=	Len (aRegD161)
aAdd (aRegD161[nPos], "D161")	 							//01 - REG
aAdd (aRegD161[nPos], SPED015A->TPTRANSP)					//02 - IND_CARGA
aAdd (aRegD161[nPos], SPED015A->CNPJCOL)					//03 - CNPJ_COL
aAdd (aRegD161[nPos], SPED015A->IECOL)						//04 - IE_COL
aAdd (aRegD161[nPos], SPED015A->CODMUNC)					//05 - COD_MUN_COL
aAdd (aRegD161[nPos], SPED015A->CNPJENT)					//06 - CNPJ_ENTG
aAdd (aRegD161[nPos], SPED015A->IEENT)						//07 - IE_ENTG
aAdd (aRegD161[nPos], SPED015A->CODMUNE)					//08 - COD_MUN_ENTG
//
GrvRegTrb (cAlias, nRelac, aRegD161)
//
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegD162  ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³        D162 - IDENTIFICACAO DOS DOCUMENTOS FISCAIS         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas nas tabelas³±±
±±³          ³ DT6/SA1 caso tenham integracao com o TMS.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³D120 - 3(1:1) Para cada D100                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes.         ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³cEspecie -> Modelo do documento fiscal                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/	
Static Function RegD162 (cAlias, nRelac, cChave)
Local	lRet   		:=	.T.
Local	aRegD162	:=	{}	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO D162 - IDENTIFICACAO DOS DOCUMENTOS FISCAIS                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do While !SPED015B->(Eof ()) .And. cChave==SPED015B->ID_ENT+SPED015B->NFID
	aAdd (aRegD162, {})
	nPos	:=	Len (aRegD162)
	aAdd (aRegD162[nPos], "D162")	 								//01 - REG
	aAdd (aRegD162[nPos], SPED015B->MODELO)							//02 - COD_MOD
	aAdd (aRegD162[nPos], SPED015B->SERIE)							//03 - SER
	aAdd (aRegD162[nPos], SPED015B->NUMERO)							//04 - NUM_DOC
	aAdd (aRegD162[nPos], SPED015B->DTEMIS)							//05 - DT_DOC
	aAdd (aRegD162[nPos], SPED015B->VLRTOTAL)						//06 - VL_DOC
	aAdd (aRegD162[nPos], SPED015B->VLRMERC)						//07 - VL_MERC
	aAdd (aRegD162[nPos], Alltrim(STR(SPED015B->QTDVOL)))			//08 - QTD_VOL
	aAdd (aRegD162[nPos], SPED015B->PSBRU)							//09 - PESO_BRT
	aAdd (aRegD162[nPos], SPED015B->PSLIQ)							//10 - PESO_LIQ
	SPED015B->(dbSkip())
EndDo

GrvRegTrb (cAlias, nRelac, aRegD162)
//
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegD170   ³ Autor ³Liber de Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                         D170                               ³±±
±±³          ³           COMPLEMENTO DO DOCUMENTO (MODELO 11)             ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro D170                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas nas tabelas³±±
±±³          ³ DT6/DA3/DT8 caso tenham integracao com o TMS.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:1) Para cada D100                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD170 (cAlias, nRelac, aReg0150)
Local	lRet   		:=	.T.
Local	aReg   		:=	{}
//
InfPartDoc (SPED020->IDCONSIG,@aReg0150,.F.,,cAlias)
InfPartDoc (SPED020->IDREDESP,@aReg0150,.F.,,cAlias)
//
aAdd (aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "D170")	 	   										//01 - REG
aAdd (aReg[nPos], SPED020->IDCONSIG)									//02 - COD_PART_CONSG
aAdd (aReg[nPos], SPED020->IDREDESP)									//03 - COD_PART_RED
aAdd (aReg[nPos], SPED020->CODMUND)										//04 - COD_MUN_ORIG
aAdd (aReg[nPos], SPED020->CODMUNO)						   				//05 - COD_MUN_DEST
aAdd (aReg[nPos], SPED020->ROTM)										//06 - OTM
aAdd (aReg[nPos], SPED020->NATFRT)										//07 - IND_NAT_FRT
aAdd (aReg[nPos], SPED020->VLRLIQ)										//08 - VL_LIQ_FRT
aAdd (aReg[nPos], SPED020->VLRGRIS)										//09 - VL_GRIS
aAdd (aReg[nPos], SPED020->VLRPDG)										//10 - VL_PDG
aAdd (aReg[nPos], SPED020->OUTVLR)										//11 - VL_OUT
aAdd (aReg[nPos], SPED020->VLRTOTAL)									//12 - VL_FRT
aAdd (aReg[nPos], SPED020->IDVEIC)										//13 - VEICID
If nLayout >= 2 //Ato Cotepe 19/2008
	aAdd (aReg[nPos], SPED020->UFID)									//14 - UF_ID
EndIf

GrvRegTrb (cAlias, nRelac, aReg)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegD180   ³ Autor ³Liber de Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                    D180 - MODAIS                           ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro D180                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas nas tabelas³±±
±±³          ³ DT6/DA3/DT8 caso tenham integracao com o TMS.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada D170                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD180 (cAlias, nRelac)
Local	lRet   		:=	.T.
Local	aReg   		:=	{}
//
aAdd (aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "D180")	 	   										//01 - REG
aAdd (aReg[nPos], SPED021->NUMSEQ)										//02 - NUM_SEQ
aAdd (aReg[nPos], SPED021->TPEMIT)										//03 - IND_EMIT
aAdd (aReg[nPos], SPED021->CNPJEMI)										//04 - CNPJ_EMIT
aAdd (aReg[nPos], SPED021->UFEMI)						   				//05 - UF_EMIT
aAdd (aReg[nPos], SPED021->IEEMI)										//06 - IE_EMIT
aAdd (aReg[nPos], SPED021->CODMUNO)										//07 - COD_MUN_ORIG
aAdd (aReg[nPos], SPED021->CNPJTOM)										//08 - CNPJ_CPF_TOM
aAdd (aReg[nPos], SPED021->UFTOM)										//09 - UF_TOM
aAdd (aReg[nPos], SPED021->IETOM)										//10 - IE_TOM
aAdd (aReg[nPos], SPED021->CODMUND)										//11 - COD_MUN_DEST
aAdd (aReg[nPos], SPED021->MODELO)										//12 - COD_MOD
aAdd (aReg[nPos], SPED021->SERIE)										//13 - SER
aAdd (aReg[nPos], SPED021->SUBSER)										//14 - SUB
aAdd (aReg[nPos], SPED021->NUMERO)										//15 - NUM_DOC
aAdd (aReg[nPos], SPED021->DTEMIS)										//16 - DT_DOC
aAdd (aReg[nPos], SPED021->VLRTOTAL)									//17 - VL_DOC
//
GrvRegTrb (cAlias, nRelac, aReg)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegD190   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³      REGISTRO ANALITICO DO DOCUMENTO (MODELO 07,08,26,27)  ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro D190                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas no array   ³±±
±±³          ³ aRegC170(Itens) aglutinados CFOP, CST e ALIQ.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada Registro D100                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aRegC170 -> Informacoes dos Itens do documento fiscal       ³±±
±±³          ³cAliasSPED -> Alias da tabela SFT posicionada no momento     ³±±
±±³          ³aRegD190 -> Array contendo as informacoes aglutinadas do    ³±±
±±³          ³ do documento fiscal para posterior geracao na funcao prin- ³±±
±±³          ³ cipal.                                                     |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD190 (aRegC170, aRegD190, aApurIC, cSituaDoc)
Local	lRet   		:=	.T.
Local	nPos		:=	0

If (nPos := aScan (aRegD190, {|aX| aX[2]==aRegC170[1][10] .And. aX[3]==aRegC170[1][11] .And. aX[4]==aRegC170[1][14]}) ) == 0
	aAdd(aRegD190, {})
	nPos	:=	Len (aRegD190)
	aAdd (aRegD190[nPos], "D190")	 	   				//01 - REG
	aAdd (aRegD190[nPos], aRegC170[1][10])	   			//02 - CST
	aAdd (aRegD190[nPos], aRegC170[1][11])				//03 - CFOP
	aAdd (aRegD190[nPos], aRegC170[1][14])				//04 - ALIQ_ICMS
	aAdd (aRegD190[nPos], 0)		 		 			//05 - VL_OPR
	aAdd (aRegD190[nPos], 0)							//06 - VL_BC_ICMS
	aAdd (aRegD190[nPos], 0)	 		  				//07 - VL_ICMS
	aAdd (aRegD190[nPos], 0)	 		  				//08 - VL_RED_BC
	aAdd (aRegD190[nPos], "")	 						//09 - CODOBS
EndIf
//
If !(cSituaDoc$"02#03#04#05")
	aRegD190[nPos][5]	+=	SPED008A->VLRTOTAL			//05 - VL_OPR
	aRegD190[nPos][6]	+=	aRegC170[1][13]				//06 - VL_BC_ICMS
	aRegD190[nPos][7]	+=	aRegC170[1][15]				//07 - VL_ICMS
	aRegD190[nPos][8]	+=	SPED008A->REDBICM			//08 - VL_RED_BC
	//
	If aRegC170[1][15] > 0
		aApurIC := ApuraMov("IC", aApurIC, aRegC170[1][11], (cAliasSPED)->DTES,,aRegC170[1][15])
	EndIf
Endif

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³D300D310  ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³               ITENS DO DOCUMENTO (Bilhetes)                ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro D310                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas no array    ³±±
±±³          ³ aRegC170 para o Modelo 06.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada D300                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          |aRegC170 -> Informacoes sobre os itens dos documentos fiscais³±±
±±³          ³  processados no while da funcao principal.                 ³±±
±±³          ³aPartDoc -> Array com informacoes sobre o participante do   ³±±
±±³          ³ documento fiscal, este array eh montado pela funcao principal³±±
±±³          ³aRegD310 -> Conteudo gravado do registro D310 para utiliza- ³±±
±±³          ³ cao em outros registros da funcao principal.               ³±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function D300D310 (aRegC170, aRegD300, aRegD301, aRegD310, aApurIC, lNewDoc, aReg0460)

Local	lRet   		:=	.T.
Local	nPos		:=	0
Local	nPos2		:=	0
Local	nPos3		:=	0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO D300 - REGISTRO ANALITICO DOS BILHETES CONSOLIDADOS (13, 14, 15 E 16)     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((nPos := aScan (aRegD300, {|aX| aX[2]==(cAliasSPED)->MODELO .And. aX[4]==(cAliasSPED)->SERIE .And. aX[5]==(cAliasSPED)->SUBSER .And. aX[7]==aRegC170[1][10] .And. aX[8]==aRegC170[1][11] .And. aX[9]==aRegC170[1][14] .And. aX[10]==(cAliasSPED)->DTEMIS }))==0)
	aAdd(aRegD300, {})
	nPos	:=	Len (aRegD300)
	aAdd (aRegD300[nPos], "D300")							//01 - REG
	aAdd (aRegD300[nPos], (cAliasSPED)->MODELO) 			//02 - COD_MOD
	aAdd (aRegD300[nPos], (cAliasSPED)->SERIE) 			//03 - SER
	aAdd (aRegD300[nPos], (cAliasSPED)->SUBSER)			//04 - SUB
	aAdd (aRegD300[nPos], (cAliasSPED)->NUMERO)			//05 - NUM_DOC_INI
	aAdd (aRegD300[nPos], (cAliasSPED)->NUMERO)			//06 - NUM_DOC_FIN
	aAdd (aRegD300[nPos], aRegC170[1][10])					//07 - CST_ICMS
	aAdd (aRegD300[nPos], aRegC170[1][11])					//08 - CFOP
	aAdd (aRegD300[nPos], aRegC170[1][14])					//09 - ALIQ_ICMS
	aAdd (aRegD300[nPos], (cAliasSPED)->DTEMIS)			//10 - DT_DOC
	aAdd (aRegD300[nPos], 0)								//11 - VL_OPR
	aAdd (aRegD300[nPos], 0)								//12 - VL_DESC
	aAdd (aRegD300[nPos], 0)								//13 - VL_SERV
	aAdd (aRegD300[nPos], 0)								//14 - VL_SEG
	aAdd (aRegD300[nPos], 0)								//15 - VL_OUT_DESP
	aAdd (aRegD300[nPos], 0)								//16 - VL_BC_ICMS
	aAdd (aRegD300[nPos], 0)								//17 - VL_ICMS
	aAdd (aRegD300[nPos], 0)								//18 - VL_RED_BC
	aAdd (aRegD300[nPos], SPED042->CODOBS)					//19 - COD_OBS
	aAdd (aRegD300[nPos], SPED042->CTACONT)					//20 - COD_CTA
	If !Empty(SPED042->CODOBS)
		Reg0460 (@aReg0460,SPED042->CODOBS)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Range de Numero de Documentos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((cAliasSPED)->NUMERO<aRegD300[nPos][5])
	aRegD300[nPos][5]	:=	(cAliasSPED)->NUMERO			//05 - NUM_DOC_INI
EndIf
If ((cAliasSPED)->NUMERO>aRegD300[nPos][6])
	aRegD300[nPos][6]	:=	(cAliasSPED)->NUMERO			//06 - NUM_DOC_FIN
EndIf

If ((cAliasSPED)->SITUAC$"02#03#04#05")		//02=Situacao de cancelada
	aAdd(aRegD301, {})
	nPos2	:=	Len (aRegD301)
	aAdd (aRegD301[nPos2], nPos)	 	   		 			//01 - RELACIONAMENTO COM O D300
	aAdd (aRegD301[nPos2], (cAliasSPED)->NUMERO) 		   	//02 - NUM_DOC_CANC
Else
	If lNewDoc
		aRegD300[nPos][11]	+=	SPED042->VLRTOTAL			//11 - VL_OPR
		aRegD300[nPos][12]	+=	SPED042->VLRDESC			//12 - VL_DESC
		aRegD300[nPos][13]	+=	SPED042->VLRSERV			//13 - VL_SERV
		aRegD300[nPos][14]	+=	SPED042->VLRSEG				//14 - VL_SEG
		aRegD300[nPos][15]	+=	SPED042->VLRDESP			//15 - VL_OUT_DESP
	EndIf
	aRegD300[nPos][16]	+=	aRegC170[1][13]					//16 - VL_BC_ICMS
	aRegD300[nPos][17]	+=	aRegC170[1][15]					//17 - VL_ICMS
	aRegD300[nPos][18]	+=	SPED008A->REDBICM				//18 - VL_RED_BC
	//
	If ((nPos2 := aScan (aRegD310, { |aX| aX[1]==nPos .And. aX[2]==SPED042->CODMUNO }))==0)
		aAdd(aRegD310, {})
		nPos2	:=	Len (aRegD310)
		aAdd (aRegD310[nPos2], nPos)	 	   				//01 - RELACIONAMENTO COM O D300
		aAdd (aRegD310[nPos2], SPED042->CODMUNO)			//02 - COD_MUN_ORIG
		aAdd (aRegD310[nPos2], 0)							//03 - VL_SERV
		aAdd (aRegD310[nPos2], 0)							//04 - VL_BC_ICMS
		aAdd (aRegD310[nPos2], 0)	   						//05 - ICMS
	EndIf
	If lNewDoc
		aRegD310[nPos2][3]	+=	SPED042->VLRSERV			//03 - VL_SERV
	EndIf
	aRegD310[nPos2][4]	+=	aRegC170[1][13]					//04 - VL_BC_ICMS
	aRegD310[nPos2][5]	+=	aRegC170[1][15]					//05 - VL_ICMS
EndIf

If aRegC170[1][15] > 0
	aApurIC := ApuraMov("IC", aApurIC, aRegC170[1][11], (cAliasSPED)->DTES,,aRegC170[1][15])
EndIf

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegD370  ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³               ITENS DO DOCUMENTO (Bilhetes)                ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro D310                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD370 (aRegD370, cCodTot)

Local	lRet   		:=	.T.
Local	nPos		:=	0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO D370 - RESUMO MOVIMENTO DIARIO (MODELO 18)                                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aRegD370, {})
nPos	:=	Len (aRegD370)
aAdd (aRegD370[nPos], cCodTot)							//01 - REG
aAdd (aRegD370[nPos], SPED041->CODMUN) 					//02 - COD_MUN_ORIG
aAdd (aRegD370[nPos], SPED041->VLRSERV) 				//03 - VL_SERV
aAdd (aRegD370[nPos], SPED041->QTDBIL) 					//04 - QTD_BILH
aAdd (aRegD370[nPos], SPED041->VLBCICM) 				//05 - VL_BC_ICMS
aAdd (aRegD370[nPos], SPED041->VLRICMS) 				//06 - VL_ICMS

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegD390   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³      REGISTRO ANALITICO DO DOCUMENTO (13, 14, 15 e 16)     ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro D390                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas no array   ³±±
±±³          ³ aRegC170(Itens) aglutinados CFOP, CST e ALIQ.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada Registro C100                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aRegC170 -> Informacoes dos Itens do documento fiscal       ³±±
±±³          ³cAliasSPED -> Alias da tabela posicionada no momento        ³±±
±±³          ³aRegD390 -> Array contendo as informacoes aglutinadas do    ³±±
±±³          ³ do documento fiscal para posterior geracao na funcao prin- ³±±
±±³          ³ cipal.                                                     |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD390(cAliasItEcf,aRegD390,cSituaDoc,aApurIC)
Local	lRet   		:=	.T.
Local	nPos		:=	0
//
If (nPos := aScan (aRegD390, {|aX| aX[2]==(cAliasItEcf)->CSTICM .And. aX[3]==(cAliasItEcf)->CFOP .And. aX[4]==(cAliasItEcf)->ALIQICM}) ) == 0
	aAdd(aRegD390, {})
	nPos	:=	Len (aRegD390)
	aAdd (aRegD390[nPos], "D390")	 	   				//01 - REG
	aAdd (aRegD390[nPos], (cAliasItEcf)->CSTICM)		//02 - CST_ICMS
	aAdd (aRegD390[nPos], (cAliasItEcf)->CFOP)			//03 - CFOP
	aAdd (aRegD390[nPos], (cAliasItEcf)->ALIQICM)		//04 - ALIQ_ICMS
	aAdd (aRegD390[nPos], 0)							//05 - VL_OPR
	aAdd (aRegD390[nPos], 0)							//06 - VL_BC_ISSQN
	aAdd (aRegD390[nPos], (cAliasItEcf)->ALIQISS)		//07 - ALIQ_ISSQN
	aAdd (aRegD390[nPos], 0)							//08 - VL_ISSQN
	aAdd (aRegD390[nPos], 0)							//09 - VL_BC_ICMS
	aAdd (aRegD390[nPos], 0)	 		  				//10 - VL_ICMS
	aAdd (aRegD390[nPos], "")	 						//11 - COD_OBS
EndIf
//
If !(cSituaDoc$"02#03#04#05")
	aRegD390[nPos][5]	+=	(cAliasItEcf)->VLR			//05 - VL_OPR
	aRegD390[nPos][6]	+=	(cAliasItEcf)->BASEISS		//06 - VL_BC_ICMS
	aRegD390[nPos][8]	+=	(cAliasItEcf)->VLRISS		//08 - VL_ICMS
	aRegD390[nPos][9]	+=	(cAliasItEcf)->BASEICM		//09 - VL_BC_ICMS
	aRegD390[nPos][10]	+=	(cAliasItEcf)->VLRICM		//10 - VL_ICMS
	//
	If (cAliasItEcf)->VLRICM > 0
		aApurIC := ApuraMov( "IC", aApurIC, (cAliasItEcf)->CFOP, (cAliasItEcf)->DTRED,,(cAliasItEcf)->VLRICM)
	EndIf
	//
Endif

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RegD400  ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³               ITENS DO DOCUMENTO (Bilhetes)                ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro D310                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas no array    ³±±
±±³          ³ aRegC170 para o Modelo 06.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada D400                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          |aRegC170 -> Informacoes sobre os itens dos documentos fiscais³±±
±±³          ³  processados no while da funcao principal.                 ³±±
±±³          ³aPartDoc -> Array com informacoes sobre o participante do   ³±±
±±³          ³ documento fiscal, este array eh montado pela funcao principal³±±
±±³          ³aRegD310 -> Conteudo gravado do registro D310 para utiliza- ³±±
±±³          ³ cao em outros registros da funcao principal.               ³±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD400 (cAlias, aTotaliza, aApurIC)

Local	lRet   		:=	.T.
Local	nPos		:=	0
Local	aRegD400	:=	{}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO D400 - RESUMO MOVIMENTO DIARIO (MODELO 18)                                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aRegD400, {})
nPos	:=	Len (aRegD400)
aAdd (aRegD400[nPos], "D400")							//01 - REG
aAdd (aRegD400[nPos], (cAliasSPED)->IDPART) 			//02 - COD_PART
aAdd (aRegD400[nPos], (cAliasSPED)->MODELO) 			//03 - COD_MOD
aAdd (aRegD400[nPos], (cAliasSPED)->SITUAC) 			//04 - COD_SIT
aAdd (aRegD400[nPos], (cAliasSPED)->SERIE) 			//05 - SER
aAdd (aRegD400[nPos], (cAliasSPED)->SUBSER)			//06 - SUB
aAdd (aRegD400[nPos], (cAliasSPED)->NUMERO)			//07 - NUM_DOC
aAdd (aRegD400[nPos], (cAliasSPED)->DTEMIS)			//08 - DT_DOC
aAdd (aRegD400[nPos], (cAliasSPED)->VLRTOTAL)			//09 - VL_DOC
aAdd (aRegD400[nPos], (cAliasSPED)->VLRDESC)			//10 - VL_DESC
aAdd (aRegD400[nPos], (cAliasSPED)->VLRMERC)			//11 - VL_SERV
aAdd (aRegD400[nPos], aTotaliza[1])						//12 - VL_BC_ICMS
aAdd (aRegD400[nPos], aTotaliza[2])						//13 - VL_ICMS
aAdd (aRegD400[nPos], aTotaliza[6]) 					//14 - VL_PIS
aAdd (aRegD400[nPos], aTotaliza[7]) 					//15 - VL_COFINS
aAdd (aRegD400[nPos], (cAliasSPED)->CTACONT)			//16 - COD_CTA

GrvRegTrb (cAlias, (cAliasSPED)->NFID, aRegD400)

/*If !((cAliasSPED)->SITUAC$"02#03#04#05")
	//
	If aTotaliza[2] > 0
		aApurIC := ApuraMov("IC", aApurIC, aRegC170[1][11], (cAliasSPED)->DTES,,aTotaliza[2])
	EndIf
	//
Endif*/

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ D410D420 ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³               ITENS DO DOCUMENTO (Bilhetes)                ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro D410                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas no array    ³±±
±±³          ³ aRegC170 para o Modelo 06.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada D410                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          |aRegC170 -> Informacoes sobre os itens dos documentos fiscais³±±
±±³          ³  processados no while da funcao principal.                 ³±±
±±³          ³aPartDoc -> Array com informacoes sobre o participante do   ³±±
±±³          ³ documento fiscal, este array eh montado pela funcao principal³±±
±±³          ³aRegD310 -> Conteudo gravado do registro D310 para utiliza- ³±±
±±³          ³ cao em outros registros da funcao principal.               ³±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function D410D420 (aRegC170, aRegD410, aRegD411, aRegD420, lNewDoc, aApurIc)

Local	lRet   		:=	.T.
Local	nPos		:=	0
Local	nPos2		:=	0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO D410 - REGISTRO ANALITICO DOS BILHETES CONSOLIDADOS (13, 14, 15 E 16)     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((nPos := aScan (aRegD410, {|aX| aX[1]==SPED042->IDRMD .And. aX[2]==(cAliasSPED)->MODELO .And. aX[3]==(cAliasSPED)->SERIE .And. aX[4]==(cAliasSPED)->SUBSER .And. aX[7]==(cAliasSPED)->DTEMIS .And. aX[8]==aRegC170[1][10] .And. aX[9]==aRegC170[1][11] .And. aX[10]==aRegC170[1][14] }))==0)
	aAdd(aRegD410, {})
	nPos	:=	Len (aRegD410)
	aAdd (aRegD410[nPos], SPED042->IDRMD)					//01 - RELACIONAMENTO COM O D400
	aAdd (aRegD410[nPos], (cAliasSPED)->MODELO) 			//02 - COD_MOD
	aAdd (aRegD410[nPos], (cAliasSPED)->SERIE) 			//03 - SER
	aAdd (aRegD410[nPos], (cAliasSPED)->SUBSER)			//04 - SUB
	aAdd (aRegD410[nPos], (cAliasSPED)->NUMERO)			//05 - NUM_DOC_INI
	aAdd (aRegD410[nPos], (cAliasSPED)->NUMERO)			//06 - NUM_DOC_FIN
	aAdd (aRegD410[nPos], (cAliasSPED)->DTEMIS)			//07 - DT_DOC
	aAdd (aRegD410[nPos], aRegC170[1][10])					//08 - CST_ICMS
	aAdd (aRegD410[nPos], aRegC170[1][11])					//09 - CFOP
	aAdd (aRegD410[nPos], aRegC170[1][14])					//10 - ALIQ_ICMS
	aAdd (aRegD410[nPos], 0)								//11 - VL_OPR
	aAdd (aRegD410[nPos], 0)								//12 - VL_DESC
	aAdd (aRegD410[nPos], 0)								//13 - VL_SERV
	aAdd (aRegD410[nPos], 0)								//14 - VL_BC_ICMS
	aAdd (aRegD410[nPos], 0)								//15 - VL_ICMS
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Range de Numero de Documentos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((cAliasSPED)->NUMERO<aRegD410[nPos][5])
	aRegD410[nPos][5]	:=	(cAliasSPED)->NUMERO			//05 - NUM_DOC_INI
EndIf
If ((cAliasSPED)->NUMERO>aRegD410[nPos][6])
	aRegD410[nPos][6]	:=	(cAliasSPED)->NUMERO			//06 - NUM_DOC_FIN
EndIf

If ((cAliasSPED)->SITUAC$"02#03#04#05")	//02=Situacao de cancelada
	aAdd(aRegD411, {})
	nPos2	:=	Len (aRegD411)
	aAdd (aRegD411[nPos2], nPos)	 	   		 			//01 - RELACIONAMENTO COM O D410
	aAdd (aRegD411[nPos2], (cAliasSPED)->NUMERO) 		   	//02 - NUM_DOC_CANC
Else
	If lNewDoc
		aRegD410[nPos][11]	+=	SPED042->VLRTOTAL			//11 - VL_OPR
		aRegD410[nPos][12]	+=	SPED042->VLRDESC			//12 - VL_DESC
		aRegD410[nPos][13]	+=	SPED042->VLRSERV			//13 - VL_SERV
	EndIf
	aRegD410[nPos][14]	+=	aRegC170[1][13]					//16 - VL_BC_ICMS
	aRegD410[nPos][15]	+=	aRegC170[1][15]					//17 - VL_ICMS
	//
	If ((nPos2 := aScan (aRegD420, { |aX| aX[1]==SPED042->IDRMD .And. aX[2]==SPED042->CODMUNO }))==0)
		aAdd(aRegD420, {})
		nPos2	:=	Len (aRegD420)
		aAdd (aRegD420[nPos2], SPED042->IDRMD)				//01 - RELACIONAMENTO COM O D400
		aAdd (aRegD420[nPos2], SPED042->CODMUNO)			//02 - COD_MUN_ORIG
		aAdd (aRegD420[nPos2], 0)							//03 - VL_SERV
		aAdd (aRegD420[nPos2], 0)							//04 - VL_BC_ICMS
		aAdd (aRegD420[nPos2], 0)	   						//05 - ICMS
	EndIf
	If lNewDoc
		aRegD420[nPos2][3]	+=	SPED042->VLRSERV			//03 - VL_SERV
	EndIf
	aRegD420[nPos2][4]	+=	aRegC170[1][13]					//04 - VL_BC_ICMS
	aRegD420[nPos2][5]	+=	aRegC170[1][15]					//05 - VL_ICMS
	
	If !((cAliasSPED)->SITUAC$"02#03#04#05")
		//
		If aRegC170[1][15] > 0
			aApurIC := ApuraMov("IC", aApurIC, aRegC170[1][11], (cAliasSPED)->DTES,,aRegC170[1][15])
		EndIf
		//
	Endif
	
EndIf

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegD500   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³  NOTA FISCAL DE SERVICO DE COMUNICACAO (MODELO 21) E NOTA  ³±±
±±³          ³      FISCAL DE SERVICO DE TELECOMUNICACAO (MODELO 22)      ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro D500                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas no array    ³±±
±±³          ³ aRegC100/aTotaliza para os Modelos(21 e 22)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(varios por arquivo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento.                           ³±±
±±³          |aRegC100 -> Informacoes sobre todos documentos fiscais pro- ³±±
±±³          ³ cessados no while da funcao principal.                     ³±±
±±³          |aTotaliza -> Totalizadores de valores para a tabela SFT.    ³±±
±±³          ³aRegD500 -> Array contendo as informacoes processadas pela  ³±±
±±³          ³funcao a ser retornado para utilizacao pela funcao principal³±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±³          ³lAchouSFX -> Flag de localizacao do registro da NF na tabela³±±
±±³          ³ SFU.                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD500 (cAlias, nRelac, aRegC100, aRegD500, nItem, aReg0450)
Local	lRet   		:=	.T.
Local	nPos		:=	0
Local	cCodInf 	:=	(cAliasSPED)->CODCPL
//
aAdd(aRegD500, {})
nPos	:=	Len (aRegD500)
aAdd (aRegD500[nPos], "D500")			 	   					//01 - REG
aAdd (aRegD500[nPos], aRegC100[1][2])			   				//02 - IND_OPER
aAdd (aRegD500[nPos], aRegC100[1][3])	   						//03 - IND_EMIT
aAdd (aRegD500[nPos], aRegC100[1][4])	   						//04 - COD_PART
aAdd (aRegD500[nPos], aRegC100[1][5])			   				//05 - COD_MOD
aAdd (aRegD500[nPos], aRegC100[1][6])	   						//06 - COD_SIT
aAdd (aRegD500[nPos], aRegC100[1][7])	   						//07 - SER
aAdd (aRegD500[nPos], "")										//08 - SUB
aAdd (aRegD500[nPos], aRegC100[1][8])	   			 			//09 - NUM_DOC
aAdd (aRegD500[nPos], aRegC100[1][10])			   				//10 - DT_DOC
aAdd (aRegD500[nPos], aRegC100[1][11])	   						//11 - DT_A_P
aAdd (aRegD500[nPos], aRegC100[1][12])			   				//12 - VL_DOC
aAdd (aRegD500[nPos], aRegC100[1][14])	   						//13 - VL_DESC
aAdd (aRegD500[nPos], aRegC100[1][16])	   						//14 - VL_SERV
aAdd (aRegD500[nPos], aRegC100[1][15])  						//15 - VL_SERV_NT
aAdd (aRegD500[nPos], 0)			   		  					//16 - VL_TERC
aAdd (aRegD500[nPos], aRegC100[1][20])			   				//17 - VL_DA
aAdd (aRegD500[nPos], aRegC100[1][21])	   						//18 - VL_BC_ICMS
aAdd (aRegD500[nPos], aRegC100[1][22])	   						//19 - VL_ICMS
aAdd (aRegD500[nPos], cCodInf)	 								//20 - COD_INF
aAdd (aRegD500[nPos], aRegC100[1][26])	   						//21 - VL_PIS
aAdd (aRegD500[nPos], aRegC100[1][27])	   						//22 - VL_COFINS
aAdd (aRegD500[nPos], (cAliasSPED)->CTACONT)	 				//23 - COD_CTA
//
If !Empty(cCodInf) .And. SPED006->(dbSeek(cIdEnt+cCodInf)) .And. (nPos := aScan (aReg0450, {|aX| aX[2]==cCodInf})==0)
	aAdd(aReg0450, {})
	nPos	:=	Len (aReg0450)
	aAdd (aReg0450[nPos], "0450")
	aAdd (aReg0450[nPos], cCodInf)
	aAdd (aReg0450[nPos], SPED006->DESCR)
EndIf
//
GrvRegTrb (cAlias, nRelac, aRegD500, nItem)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegD530   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³           TERMINAL FATURADO (MODELOS 21 E 22)              ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro D530                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas na tabela  ³±±
±±³          ³ SFU posicionada.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:1) Para cada D500                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento.                           ³±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±³          ³lAchouSFX -> Flag de localizacao do registro da NF na tabela³±±
±±³          ³ SFU.                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD530 (cAlias, nRelac)
Local	lRet   		:=	.T.
Local	nPos		:=	0
Local	aReg		:=	{}

aAdd(aReg, {})
nPos	:=	Len (aReg)
aAdd (aReg[nPos], "D530")	 	   					//01 - REG
aAdd (aReg[nPos], SPED011A->TPSERV)	   				//02 - IND_SERV
aAdd (aReg[nPos], SPED011A->DTINI)	   				//03 - DT_INI_SERV
aAdd (aReg[nPos], SPED011A->DTFIM)	   	 			//04 - DT_FIN_SERV
aAdd (aReg[nPos], SPED011A->PERFIS)	   				//05 - PER_FISCAL
aAdd (aReg[nPos], SPED011A->IDAREA)	   				//06 - COD_AREA
aAdd (aReg[nPos], SPED011A->IDTERM)	   				//07 - TERMINAL

GrvRegTrb (cAlias, nRelac, aReg)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegD510   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³           ITENS DO DOCUMENTO (MODELOS 21 E 22)             ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro D510                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas no array   ³±±
±±³          ³ aRegC170/aPartDoc para os Modelos(21 e 22) .               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada D500                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento.                           ³±±
±±³          |aRegC170 -> Informacoes sobre os itens dos documentos fiscais³±±
±±³          ³  processados no while da funcao principal.                 ³±±
±±³          |aRegD510 -> Array contendo a estrutura do registro gravado  ³±±
±±³          | para utilizacao pelo funcao principal.                     ³±±
±±³          ³aPartDoc -> Array com informacoes sobre o participante do   ³±±
±±³          ³ documento fiscal, este array eh montado pela funcao principal³±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD510 (cAlias, nRelac, aRegC170, aPartDoc, aRegD510, nItem, lAchouCTE, aReg0150, cEntSai, lGravaD500)
Local	lRet   		:=	.T.
Local	nPos		:=	0
Local	cCodClas	:=	""
Local	cIndRec		:=	""
Local	cPartRP		:=	""
//
If lAchouCTE
	cCodClas	:= SPED029->CODCLASS
	cIndRec		:= SPED029->TPREC
	cPartRP		:= SPED029->IDPARTRP
	InfPartDoc (SPED029->IDPARTRP,@aReg0150,.F.,,cAlias)
Else
	AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - Item: "+Alltrim(SPED008A->NUMITE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado complemento do item da NF de consumo"})
EndIf
//
aAdd(aRegD510, {})
nPos	:=	Len (aRegD510)
aAdd (aRegD510[nPos], "D510")	 	   					//01 - REG
aAdd (aRegD510[nPos], aRegC170[1][2])	   				//02 - NUM_ITEM
aAdd (aRegD510[nPos], aRegC170[1][3])	   				//03 - COD_ITEM
aAdd (aRegD510[nPos], cCodClas)							//04 - COD_CLASS
aAdd (aRegD510[nPos], aRegC170[1][5])					//05 - QTD
aAdd (aRegD510[nPos], aRegC170[1][6])	   				//06 - UNID
aAdd (aRegD510[nPos], SPED008A->VLRTOTAL)				//07 - VL_ITEM
aAdd (aRegD510[nPos], aRegC170[1][8])	   				//08 - VL_DESC
aAdd (aRegD510[nPos], aRegC170[1][10])	   				//09 - CST_ICMS
aAdd (aRegD510[nPos], aRegC170[1][11])	   				//10 - CFOP
aAdd (aRegD510[nPos], aRegC170[1][13])	   				//11 - VL_BC_ICMS
aAdd (aRegD510[nPos], aRegC170[1][14])	   				//12 - ALIQ_ICMS
aAdd (aRegD510[nPos], aRegC170[1][15])	   				//13 - VL_ICMS
aAdd (aRegD510[nPos], aRegC170[1][16])	   				//14 - VL_BC_ICMS_ST
aAdd (aRegD510[nPos], aRegC170[1][18])	   				//15 - VL_ICMS_ST
aAdd (aRegD510[nPos], cIndRec)							//16 - IND_REC
aAdd (aRegD510[nPos], cPartRP)			   				//17 - COD_PART
aAdd (aRegD510[nPos], aRegC170[1][30])	   				//18 - VL_PIS
aAdd (aRegD510[nPos], aRegC170[1][36])	   				//19 - VL_COFINS
aAdd (aRegD510[nPos], aRegC170[1][37])	   				//20 - COD_CTA

If cEntSai == "2" .And. lGravaD500
	GrvRegTrb (cAlias, nRelac, {aRegD510[nPos]}, nItem)
EndIf

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegD590   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³      REGISTRO ANALITICO DO DOCUMENTO (MODELO 07,08,26,27)  ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro D590                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes contidas no array   ³±±
±±³          ³ aRegC170(Itens) aglutinados CFOP, CST e ALIQ.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada Registro D100                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aRegC170 -> Informacoes dos Itens do documento fiscal       ³±±
±±³          ³cAliasSPED -> Alias da tabela SFT posicionada no momento    ³±±
±±³          ³aRegD590 -> Array contendo as informacoes aglutinadas do    ³±±
±±³          ³ do documento fiscal para posterior geracao na funcao prin- ³±±
±±³          ³ cipal.                                                     |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD590 (aRegC170, aRegD590, aApurIC, aApurST, cSituaDoc)
Local	lRet   		:=	.T.
Local	nPos		:=	0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO D590 - REGISTRO ANALITICO DOS DOCUMENTOS (MODELOS 06, 21 E 22)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((nPos := aScan (aRegD590, {|aX| aX[2]==aRegC170[1][10] .And. aX[3]==aRegC170[1][11] .And. aX[4]==aRegC170[1][14]}))==0)
	aAdd (aRegD590, {})
	nPos	:=	Len (aRegD590)
	aAdd (aRegD590[nPos], "D590")							//01 - REG
	aAdd (aRegD590[nPos], aRegC170[1][10])					//02 - CST_ICMS
	aAdd (aRegD590[nPos], aRegC170[1][11])	   				//03 - CFOP
	aAdd (aRegD590[nPos], aRegC170[1][14])	   				//04 - ALIQ_ICMS
	aAdd (aRegD590[nPos], 0)						   		//05 - VL_OPR
	aAdd (aRegD590[nPos], 0)						   		//06 - VL_BC_ICMS
	aAdd (aRegD590[nPos], 0)						   		//07 - VL_ICMS
	aAdd (aRegD590[nPos], 0)						   		//08 - VL_BC_ICMS_ST
	aAdd (aRegD590[nPos], 0)						   		//09 - VL_ICMS_ST
	aAdd (aRegD590[nPos], 0)						   		//10 - VL_RED_BC
	aAdd (aRegD590[nPos], "")						   		//11 - COD_OBS
EndIf
//
If !(cSituaDoc$"02#03#04#05")
	aRegD590[nPos][5]	+=	SPED008A->VLRTOTAL				//05 - VL_OPR
	aRegD590[nPos][6]	+=	aRegC170[1][13]					//06 - VL_BC_ICMS
	aRegD590[nPos][7]	+=	aRegC170[1][15]					//07 - VL_ICMS
	aRegD590[nPos][8]	+=	aRegC170[1][16]					//08 - VL_BC_ICMS_ST
	aRegD590[nPos][9]	+=	aRegC170[1][18]					//10 - VL_ICMS_ST
	aRegD590[nPos][10]	+=	SPED008A->REDBICM				//11 - VL_RED_BC
	//
	If aRegC170[1][15] > 0
		aApurIC := ApuraMov("IC", aApurIC, aRegC170[1][11], (cAliasSPED)->DTES,,aRegC170[1][15])
	EndIf
	//
	If aRegC170[1][18] > 0
		aApurST := ApuraMov("ST", aApurST, aRegC170[1][11], (cAliasSPED)->DTES, (cAliasSPED)->UF,aRegC170[1][18])
	EndIf
EndIf

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³D600D610  ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³               ITENS DO DOCUMENTO (MODELO 21 e 22)          ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro D610                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas no array    ³±±
±±³          ³ aRegC170 para o Modelo 06.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada D600                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          |aRegC170 -> Informacoes sobre os itens dos documentos fiscais³±±
±±³          ³  processados no while da funcao principal.                 ³±±
±±³          ³aPartDoc -> Array com informacoes sobre o participante do   ³±±
±±³          ³ documento fiscal, este array eh montado pela funcao principal³±±
±±³          ³aRegD610 -> Conteudo gravado do registro D610 para utiliza- ³±±
±±³          ³ cao em outros registros da funcao principal.               ³±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function D600D610 (cAlias,aRegC170,lAchouCTE,lAchouTc,aRegD600,aRegD610,aRegD690,aApurIC,aApurST,cCodMun,lNewDoc)
Local	lRet   		:=	.T.
Local	nPos		:=	0
Local	nPos2		:=	0
Local	nPos3		:=	0
Local	cCodCons	:=	""
Local	cCodClas	:= ""
Local	nVlTerc		:=	0
//
If lAchouCTE
	cCodClas	:= SPED029->CODCLASS
EndIf
If lAchouTc
	cCodCons := SPED011->IDCLCONS
	nVlTerc  := SPED011->VLRTERC
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO D600 - CONSOLIDACAO DE NOTAS FISCAIS COMUNICACAO/TELECOMUNICACAO (21/22)  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((nPos := aScan (aRegD600, {|aX| aX[3]==cCodMun .And. aX[4]==(cAliasSPED)->SERIE .And. aX[5]==(cAliasSPED)->SUBSER .And. aX[6]==cCodCons}))==0)
	aAdd(aRegD600, {})
	nPos	:=	Len (aRegD600)
	aAdd (aRegD600[nPos], "D600")								//01 - REG
	aAdd (aRegD600[nPos], (cAliasSPED)->MODELO) 				//02 - COD_MOD
	aAdd (aRegD600[nPos], cCodMun)	 	   				 		//03 - COD_MUN
	aAdd (aRegD600[nPos], (cAliasSPED)->SERIE) 				//04 - SER
	aAdd (aRegD600[nPos], (cAliasSPED)->SUBSER)				//05 - SUB
	aAdd (aRegD600[nPos], cCodCons) 		   					//06 - COD_CONS
	aAdd (aRegD600[nPos], {0,"VLR0"}) 							//07 - QTD_CONS
	aAdd (aRegD600[nPos], (cAliasSPED)->DTEMIS)				//08 - DT_DOC
	aAdd (aRegD600[nPos], 0) 	   								//09 - VL_DOC
	aAdd (aRegD600[nPos], 0) 	   								//10 - VL_DESC
	aAdd (aRegD600[nPos], 0) 	   								//11 - VL_SERV
	aAdd (aRegD600[nPos], 0) 	   								//12 - VL_SERV_NT
	aAdd (aRegD600[nPos], 0) 	   								//13 - VL_TERC
	aAdd (aRegD600[nPos], 0) 	   								//14 - VL_DA
	aAdd (aRegD600[nPos], 0) 	   								//15 - VL_BC_ICMS
	aAdd (aRegD600[nPos], 0) 	   								//16 - VL_ICMS
	aAdd (aRegD600[nPos], 0) 	   								//17 - VL_PIS
	aAdd (aRegD600[nPos], 0) 	   								//18 - VL_COFINS
EndIf
//
If !((cAliasSPED)->SITUAC$"02#03#04#05")	//02=Documento cancelado
	If lNewDoc
		aRegD600[nPos][07][1] += 1								//07 - QTD_CONS
	EndIf
	aRegD600[nPos][09]	+=	(cAliasSPED)->VLRTOTAL				//09 - VL_DOC
	aRegD600[nPos][10]	+=	(cAliasSPED)->VLRDESC				//10 - VL_DESC
	aRegD600[nPos][11]	+=	(cAliasSPED)->VLRMERC				//11 - VL_SERV
	aRegD600[nPos][12]	+=	(cAliasSPED)->VLRABAT				//12 - VL_SERV_NT
	aRegD600[nPos][13]	+=	nVlTerc								//13 - VL_TERC
	aRegD600[nPos][14]	+=	(cAliasSPED)->VLRDESP				//14 - VL_DA	
	aRegD600[nPos][15]	+=	aRegC170[1][13]						//15 - VL_BC_ICMS
	aRegD600[nPos][16]	+=	aRegC170[1][15]						//16 - VL_ICMS
	aRegD600[nPos][17]	+=	aRegC170[1][30]						//17 - VL_PIS
	aRegD600[nPos][18]	+=	aRegC170[1][36]						//18 - VL_COFINS
	//
	If ((nPos2 := aScan (aRegD610, {|aX| aX[3]==aRegC170[1][3] .And. aX[2]==cCodClas .And. aX[8]==aRegC170[1][10] .And. aX[9]==aRegC170[1][11] .And. aX[10]==aRegC170[1][14]}))==0)
		aAdd(aRegD610, {})
		nPos2	:=	Len (aRegD610)
		aAdd (aRegD610[nPos2], nPos)	 	   					//01 - RELACIONAMENTO COM O D600
		aAdd (aRegD610[nPos2], cCodClas)	  	 				//02 - COD_CLASS
		aAdd (aRegD610[nPos2], aRegC170[1][3])	   				//03 - COD_ITEM
		aAdd (aRegD610[nPos2], {0,"VLR3"})						//04 - QTD
		aAdd (aRegD610[nPos2], aRegC170[1][6])	   				//05 - UNID
		aAdd (aRegD610[nPos2], 0 )	   							//06 - VL_ITEM
		aAdd (aRegD610[nPos2], 0 )				   				//07 - VL_DESC
		aAdd (aRegD610[nPos2], aRegC170[1][10])	   			//08 - CST_ICM
		aAdd (aRegD610[nPos2], aRegC170[1][11])	   			//09 - CFOP
		aAdd (aRegD610[nPos2], aRegC170[1][14])	   			//10 - ALIQ_ICMS
		aAdd (aRegD610[nPos2], 0 )	   							//11 - VL_BC_ICMS
		aAdd (aRegD610[nPos2], 0 )	   							//12 - VL_ICMS
		aAdd (aRegD610[nPos2], 0 )	   							//13 - VL_BC_ICMS_ST
		aAdd (aRegD610[nPos2], 0 )	   							//14 - VL_ICMS_ST
		aAdd (aRegD610[nPos2], 0 )	   							//15 - VL_RED_BC
		aAdd (aRegD610[nPos2], 0 )	   							//16 - VL_PIS
		aAdd (aRegD610[nPos2], 0 )	   							//17 - VL_COFINS
		aAdd (aRegD610[nPos2], aRegC170[1][37] )				//18 - COD_CTA
	EndIf
	aRegD610[nPos2][4][1]	+=	aRegC170[1][5][1]				//05 - QTD
	aRegD610[nPos2][6]	+=	SPED008A->VLRTOTAL		 			//06 - VL_ITEM
	aRegD610[nPos2][7]	+=	aRegC170[1][8]						//07 - VL_DESC
	aRegD610[nPos2][11]	+=	aRegC170[1][13]						//11 - VL_BC_ICMS
	aRegD610[nPos2][12]	+=	aRegC170[1][15]						//12 - VL_ICMS
	aRegD610[nPos2][13]	+=	aRegC170[1][16]						//13 - VL_BC_ICMS_ST
	aRegD610[nPos2][14]	+=	aRegC170[1][18]						//14 - VL_ICMS_ST
	aRegD610[nPos2][15]	+=	SPED008A->REDBICM					//15 - VL_RED_BC
	aRegD610[nPos2][16]	+=	aRegC170[1][30]						//16 - VL_PIS
	aRegD610[nPos2][17]	+=	aRegC170[1][36]						//17 - VL_COFINS
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO D690 - REGISTRO ANALITICO DOS DOCUMENTOS (MODELOS 06, 21 E 22)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((nPos3 := aScan (aRegD690, {|aX| aX[2]==aRegC170[1][10] .And. aX[3]==aRegC170[1][11] .And. aX[4]==aRegC170[1][14]}))==0)
	aAdd (aRegD690, {})
	nPos3	:=	Len (aRegD690)
	aAdd (aRegD690[nPos3], nPos)								//01 - REG
	aAdd (aRegD690[nPos3], aRegC170[1][10])					//02 - CST_ICMS
	aAdd (aRegD690[nPos3], aRegC170[1][11])	   				//03 - CFOP
	aAdd (aRegD690[nPos3], aRegC170[1][14])	   				//04 - ALIQ_ICMS
	aAdd (aRegD690[nPos3], 0)						   			//05 - VL_OPR
	aAdd (aRegD690[nPos3], 0)						   			//06 - VL_BC_ICMS
	aAdd (aRegD690[nPos3], 0)						   			//07 - VL_ICMS
	aAdd (aRegD690[nPos3], 0)						   			//08 - VL_BC_ICMS_ST
	aAdd (aRegD690[nPos3], 0)						   			//09 - VL_ICMS_ST
	aAdd (aRegD690[nPos3], 0)						   			//10 - VL_RED_BC
	aAdd (aRegD690[nPos3], "")						   			//11 - COD_OBS
EndIf
//
If !((cAliasSPED)->SITUAC$"02#03#04#05")
	aRegD690[nPos3][5]	+=	SPED008A->VLRTOTAL					//05 - VL_OPR
	aRegD690[nPos3][6]	+=	aRegC170[1][13]						//06 - VL_BC_ICMS
	aRegD690[nPos3][7]	+=	aRegC170[1][15]						//07 - VL_ICMS
	aRegD690[nPos3][8]	+=	aRegC170[1][16]						//08 - VL_BC_ICMS_ST
	aRegD690[nPos3][9]	+=	aRegC170[1][18]						//09 - VL_ICMS_ST
	aRegD690[nPos3][10]	+=	SPED008A->REDBICM					//09 - VL_RED_BC
	//
	If aRegC170[1][15] > 0
		aApurIC := ApuraMov("IC", aApurIC, aRegC170[1][11], (cAliasSPED)->DTES,,aRegC170[1][15])
	EndIf
	//
	If aRegC170[1][18] > 0
		aApurST := ApuraMov("ST", aApurST, aRegC170[1][11], (cAliasSPED)->DTES, (cAliasSPED)->UF,aRegC170[1][18])
	EndIf
EndIf

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  | RegD695  ³ Autor ³Liber de Esteban       ³ Data ³28.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³D695 - REGISTRO ANALITICO DO DOCUMENTO (MODELO 06)          ³±±
±±³          ³ EMITIDAS EM VIA UNICA (CPN. ICMS 115/03)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas na tabela   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³D695 - 3(1:N) Para cada D695                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cAliasSPED -> Alias da tabela aberta no momento.            ³±±
±±³          ³aRegD695 -> Array com as informacoes acumuladas             ³±±
±±³          ³aRegD695 -> Array com as informacoes acumuladas             ³±±
±±³          ³cChvCat79 -> Codigo da chave do arquivo emitido             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD695 (aRegD695)

Local lRet := .T.
//
If ((nPos1 := aScan (aRegD695, {|aX| aX[9]==SPED011->CHVCD115}))==0)
	aAdd (aRegD695, {})
	nPos1	:=	Len (aRegD695)
	aAdd (aRegD695[nPos1], "D695")							//01 - REG
	aAdd (aRegD695[nPos1], SPED008->MODELO)					//02 - COD_MOD
	aAdd (aRegD695[nPos1], (cAliasSPED)->SERIE)	   		//03 - SER
	aAdd (aRegD695[nPos1], (cAliasSPED)->NUMERO)	   		//04 - NRO_INI
	aAdd (aRegD695[nPos1], (cAliasSPED)->NUMERO)	   		//05 - NRO_FIN
	aAdd (aRegD695[nPos1], (cAliasSPED)->DTEMIS)		   	//06 - DT_DOC_INI
	aAdd (aRegD695[nPos1], (cAliasSPED)->DTEMIS)		   	//07 - DT_DOC_FIM
	aAdd (aRegD695[nPos1], SPED011->NOMV115)				//08 - NOM_MEST
	aAdd (aRegD695[nPos1], SPED011->CHVCD115)				//09 - CHV_COD_DIG
EndIf
//
aRegD695[nPos1][5]	:=	(cAliasSPED)->NUMERO				//05 - NRO_FIN
aRegD695[nPos1][7]	:=	(cAliasSPED)->DTEMIS	   			//07 - DT_DOC_FIM

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |D695D696  ³ Autor ³Liber de Esteban       ³ Data ³28.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³D696 - REGISTRO ANALITICO DO DOCUMENTO (MODELOS 21 e 22 )   ³±±
±±³          ³D695 - CONSOLIDACAO DOS DOCUMENTOS NFSC ou NFST             ³±±
±±³          ³ EMITIDAS EM VIA UNICA (CPN. ICMS 115/03)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas na tabela   ³±±
±±³          ³ SFT.                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³D696 - 3(1:N) Para cada D695                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cAliasSPED -> Alias da tabela SFT aberta no momento.        ³±±
±±³          ³aRegD696 -> Array com as informacoes acumuladas             ³±±
±±³          ³aRegD695 -> Array com as informacoes acumuladas             ³±±
±±³          ³cChvCat79 -> Codigo da chave do arquivo emitido             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegD696 (aRegD696,aRegD697,aRegC170,cSituaDoc,aApurIC,aApurST)
Local	lRet	:=	.T.
Local	nPos	:=	0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO D696 - REGISTRO ANALITICO DOS DOCUMENTOS (MODELO 06)          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((nPos := aScan (aRegD696, {|aX| aX[2]==aRegC170[1][10] .And. aX[3]==aRegC170[1][11] .And. aX[4]==aRegC170[1][14]}))==0)
	aAdd (aRegD696, {})
	nPos	:=	Len (aRegD696)
	aAdd (aRegD696[nPos], "D696")							//01 - REG
	aAdd (aRegD696[nPos], aRegC170[1][10])					//02 - CST_ICMS
	aAdd (aRegD696[nPos], aRegC170[1][11])					//03 - CFOP
	aAdd (aRegD696[nPos], aRegC170[1][14])					//04 - ALIQ_ICMS
	aAdd (aRegD696[nPos], 0)						   		//05 - VL_OPR
	aAdd (aRegD696[nPos], 0)						   		//06 - VL_BC_ICMS
	aAdd (aRegD696[nPos], 0)						   		//07 - VL_ICMS
	aAdd (aRegD696[nPos], 0)						   		//08 - VL_BC_ICMS_ST
	aAdd (aRegD696[nPos], 0)						   		//09 - VL_ICMS_ST
	aAdd (aRegD696[nPos], 0)						   		//10 - VL_RED_BC
	aAdd (aRegD696[nPos], "")						   		//11 - COD_OBS
EndIf
//
If !(cSituaDoc$"02#03#04#05")
	aRegD696[nPos][5]	+=	SPED008A->VLRTOTAL				//05 - VL_OPR
	aRegD696[nPos][6]	+=	aRegC170[1][13]					//06 - VL_BC_ICMS
	aRegD696[nPos][7]	+=	aRegC170[1][15]					//07 - VL_ICMS
	aRegD696[nPos][8]	+=	aRegC170[1][16]					//08 - VL_BC_ICMS_ST
	aRegD696[nPos][9]	+=	aRegC170[1][18]					//09 - VL_ICMS_ST
	aRegD696[nPos][10]	+=	SPED008A->REDBICM				//09 - VL_RED_BC
	//
	If aRegC170[1][15] > 0
		aApurIC := ApuraMov("IC", aApurIC, aRegC170[1][11], (cAliasSPED)->DTES,,aRegC170[1][15])
	EndIf
	//
	If aRegC170[1][18] > 0
		aApurST := ApuraMov("ST", aApurST, aRegC170[1][11], (cAliasSPED)->DTES, (cAliasSPED)->UF,aRegC170[1][18])
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³REGISTRO D697 - REGISTRO DE INFORMACOES DE ST POR UF                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ((nPos := aScan (aRegD697, {|aX| aX[2]==SPED008->UF}))==0)
			aAdd (aRegD697, {})
			nPos	:=	Len (aRegD697)
			aAdd (aRegD697[nPos], "D697")					//01 - REG
			aAdd (aRegD697[nPos], SPED008->UF)				//02 - UF
			aAdd (aRegD697[nPos], 0)						//03 - VL_BC_ICMS_ST
			aAdd (aRegD697[nPos], 0)						//04 - VL_ICMS_ST
		EndIf
		aRegD697[nPos][3]	+=	aRegC170[1][16]
		aRegD697[nPos][4]	+=	aRegC170[1][18]
	EndIf	
EndIf
	
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |RegE110   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                   APURACAO DO ICMS                         ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro E110                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas na apuracao ³±±
±±³          ³ de ICMS.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³E110 - 3(varios por periodo)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cAlias -> Alias do TRB para gravacao.                       ³±±
±±³          ³nDbCompIcm -> Total das NFs de complemento de ICMS - saidas ³±±
±±³          ³nCrCompIcm ->Total das NFs de complemento de ICMS - entradas³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegE110 (cAlias, aApurIC, aRegE116)
	Local	lRet		:=	.T.
	Local	nX			:=	0
	Local	nY			:=	0
	Local	nZ			:=	0
	Local	nPos		:=	0
	Local	nSaldo		:=	0
	Local	aRegE110	:=	{}
	Local	cApurId		:=	""
	//
	For nX := 1 to len(aApurIC)
		aRegE110	:=	{{"E110"}}
		nPos := Len (aRegE110)
		For nY := 4 to len(aApurIC[nX])
			AADD (aRegE110[nPos],aApurIC[nX][nY])
		Next
		nSaldo := aRegE110[nPos][2]+aRegE110[nPos][3]+aRegE110[nPos][4]+aRegE110[nPos][5]-aRegE110[nPos][6]-aRegE110[nPos][7]-aRegE110[nPos][8]-aRegE110[nPos][9]-aRegE110[nPos][10]
		If nSaldo > 0
			aRegE110[nPos][11] := nSaldo
			aRegE110[nPos][13] := aRegE110[nPos][11] - aRegE110[nPos][12]
			aRegE110[nPos][14] := 0
		Else
			aRegE110[nPos][11] := 0
			aRegE110[nPos][12] := 0
			aRegE110[nPos][13] := 0
			aRegE110[nPos][14] := -(nSaldo)
		EndIf
		
		cApurId := aApurIC[nX][1]
		GrvRegTrb (cAlias,cApurId,aRegE110)
		
		//Soh deve haver registros de GNRE se o saldo a recolher da apuracao for maior que 0
		If nSaldo > 0
			For nZ := 1 to len(aRegE116)
				If aRegE116[nZ][1] == cApurId
					aRegE116[nZ][1] := "E116"
					GrvRegTrb (cAlias,cApurId,{aRegE116[nZ]})
				EndIf
			Next
		EndIf
	Next
	//
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  | RegE210  ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                   APURACAO DO ICMS - ST                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas na apuracao ³±±
±±³          ³ de ICMS.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³E110 - 3(varios por periodo)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cAlias -> Alias do TRB para gravacao.                       ³±±
±±³          ³nDbCompIcm -> Total das NFs de complemento de ICMS - saidas ³±±
±±³          ³nCrCompIcm ->Total das NFs de complemento de ICMS - entradas³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegE210 (cAlias, aApurST, aRegE250)
	Local	lRet		:=	.T.
	Local	nX			:=	0
	Local	nY			:=	0
	Local	nZ			:=	0
	Local	nPos		:=	0
	Local	nSaldo		:=	0
	Local	aRegE210	:=	{{}}
	Local	cApurId 	:=	""
	//
	For nX := 1 to len(aApurST)
		aRegE210	:=	{{"E210"}}
		nPos := Len (aRegE210)
		For nY := 5 to len(aApurST[nX])
			AADD (aRegE210[nPos],aApurST[nX][nY])
		Next
		nSaldo := (aRegE210[nPos][8]+aRegE210[nPos][9]+aRegE210[nPos][10])-(aRegE210[nPos][3]+aRegE210[nPos][4]+aRegE210[nPos][5]+aRegE210[nPos][6]+aRegE210[nPos][7])
		If nSaldo > 0
			aRegE210[nPos][11] := nSaldo
			aRegE210[nPos][13] := aRegE210[nPos][11] - aRegE210[nPos][12]
			aRegE210[nPos][14] := 0
		Else
			aRegE210[nPos][11] := 0
			aRegE210[nPos][12] := 0
			aRegE210[nPos][13] := 0
			aRegE210[nPos][14] := -(nSaldo)
		EndIf
		GrvRegTrb (cAlias,aApurST[nX][1],aRegE210)
		cApurId := aApurST[nX][1]
		
		//Soh deve haver registros de GNRE se o saldo a recolher da apuracao for maior que 0
		If nSaldo > 0
			For nZ := 1 to len(aRegE250)
				If aRegE250[nZ][1] == cApurId
					aRegE250[nZ][1] := "E250"
					GrvRegTrb (cAlias,cApurId,{aRegE250[nZ]})
				EndIf
			Next
		EndIf
		
	Next
	//
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |RegE510   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³    CONSOLIDACAO DOS VALORES DE IPI POR CFOP E CODIGO DE    ³±±
±±³          ³                   TRIBUTACAO DO IPI                        ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registros E510                                 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas na tabela   ³±±
±±³          ³ SFT somente para operacoes TRIBUTADAS                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(varios por periodo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cAliasSPED -> Alias da tabela SFT aberta no momento.         ³±±
±±³          ³ funcao a ser retornado para gravacao pela funcao principal.³±±
±±³          |aRegE510 -> Array contendo as informacoes processadas pela  ³±±
±±³          ³ funcao a ser retornado para gravacao pela funcao principal.³±±
±±³          ³cSituaDoc -> Situação do documento.						  ³±±
±±³          ³cEntSai -> Flag de indicacao do documento fiscal, 1=Entrada/³±±
±±³          ³ 2=Saida.                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegE510 (aRegE510, cSituaDoc, aApurIPI)

Local	lRet	:=	.T.
Local	nPos	:=	0
Local	nPosAp	:=	0
Local	dData	:=	(cAliasSPED)->DTES
Local	cApurId	:=	""
//
If (nPosAp := aScan (aApurIPI, {|aX| aX[2]<=dData .And. aX[3]>=dData})) > 0
	cApurId := aApurIPI[nPosAp][1]
	If (nPos := aScan (aRegE510, {|aX| aX[1]==cApurId .And. aX[2]==SPED008A->CFOP .And. aX[3]==SPED023->CST}))==0
		aAdd(aRegE510, {})
		nPos	:=	Len (aRegE510)
		aAdd (aRegE510[nPos], cApurId)					//01 - ID da apuracao
		aAdd (aRegE510[nPos], SPED008A->CFOP)			//02 - CFOP
		aAdd (aRegE510[nPos], SPED023->CST)				//03 - CST_IPI
		aAdd (aRegE510[nPos], 0)						//04 - VL_CONT_IPI
		aAdd (aRegE510[nPos], 0)						//05 - VL_BC_IPI
		aAdd (aRegE510[nPos], 0)						//06 - VL_IPI
	EndIf
	If !(cSituaDoc$"02#03#04#05")
		aRegE510[nPos][4]	+=	SPED008A->VLRTOTAL		//04 - VL_CONT_IPI
		aRegE510[nPos][5]	+=	SPED023->BASE			//05 - VL_BC_IPI
		aRegE510[nPos][6]	+=	SPED023->VLR			//06 - VL_IPI
		If SPED023->VLR > 0
			aApurIPI := ApuraMov("IP", aApurIPI, SPED008A->CFOP, dData,,SPED023->VLR,nPosAp)
		EndIf
	EndIf
Else
	AADD(aLogSPED,{"Nao foi encontrada apuração de IPI que compreenda a seguinte data: " + DTOC(dData)})
EndIf

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |E510E520  ³ Autor ³Liber De Esteban       ³ Data ³26/05/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                   APURACAO DO IPI                          ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao dos Registros E510 e E520              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas na apuracao ³±±
±±³          ³ de IPI.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³E520 - 3(varios por periodo)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cAlias -> Alias do TRB para gravacao.                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function E510E520 (cAlias, aApurIPI, aRegE510, aRegE500, aRegE530)
Local	lRet		:=	.T.
Local	nX			:=	0
Local	nY			:=	0
Local	nPos		:=	0
Local	nSaldo		:=	0
Local	aRegE520	:=	{}
Local	aRegE500GR	:=	{}
Local	aRegE510GR	:=	{}
Local	aRegE530GR	:=	{}
//
For nX := 1 to len(aRegE500)
	aRegE500GR	:=	{{"E500"}}
	nPos := Len (aRegE500GR)
	For nY := 2 to len(aRegE500[nX])
		AADD (aRegE500GR[nPos],aRegE500[nX][nY])
	Next
	GrvRegTrb (cAlias,aRegE500[nX][1],aRegE500GR)
Next

For nX := 1 to len(aRegE510)
	aRegE510GR	:=	{{"E510"}}
	nPos := Len (aRegE510GR)
	For nY := 2 to len(aRegE510[nX])
		AADD (aRegE510GR[nPos],aRegE510[nX][nY])
	Next
	GrvRegTrb (cAlias,aRegE510[nX][1],aRegE510GR)
Next

For nX := 1 to len(aApurIPI)
	aRegE520	:=	{{"E520"}}
	nPos := Len (aRegE520)
	For nY := 4 to len(aApurIPI[nX])
		AADD (aRegE520[nPos],aApurIPI[nX][nY])
	Next
	nSaldo := (aRegE520[nPos][3]+aRegE520[nPos][5])-(aRegE520[nPos][2]+aRegE520[nPos][4]+aRegE520[nPos][6])
	If nSaldo > 0
		aRegE520[nPos][7] := 0
		aRegE520[nPos][8] := nSaldo
	Else
		aRegE520[nPos][7] := -(nSaldo)
		aRegE520[nPos][8] := 0
	EndIf
	GrvRegTrb (cAlias,aApurIPI[nX][1],aRegE520)
Next

For nX := 1 to len(aRegE530)
	aRegE530GR	:=	{{"E530"}}
	nPos := Len (aRegE530GR)
	For nY := 2 to len(aRegE530[nX])
		AADD (aRegE530GR[nPos],aRegE530[nX][nY])
	Next
	GrvRegTrb (cAlias,aRegE530[nX][1],aRegE530GR)
Next
//
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |RegH010   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                       INVENTARIO                           ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registros H010                                 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes obtidas pela funcao ³±±
±±³          ³ FsEstInv.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(um por data)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|aRegH010 -> Array cumulativo por filiais das informacoes de ³±±
±±³          ³ inventario.                                                ³±±
±±³          ³cAlias -> Alias do TRB que recebe a gravacao dos registros  ³±±
±±³          ³ para geracao do txt.                                       ³±±
±±³          ³nAcVlrEst -> Valor cumulativo para geracao do registro H005.³±±
±±³          ³dDataInv -> Data do inventario a ser considerada            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function H005H010 (cAlias, dDataInv, aReg0200, aReg0150, aReg0190, aReg0460)
Local	lRet		:=	.T.
Local	lAchouInv	:= .F.
Local	aRegH005	:=	{}
Local	aRegH010	:=	{}
Local	cAliasInv	:=	""
Local	nVlrInv		:=	0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtra movimentacoes de inventario da entidade  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAliasInv	:=	GetNextAlias()

BeginSql Alias cAliasInv

	COLUMN DTINV AS DATE
	SELECT	SPED043.DTINV, SPED043.CODITE, SPED043.UM, SPED043.QTD, SPED043.VLRUNIT, SPED043.VLRTOT, 
			SPED043.INDPROP, SPED043.IDPART, SPED043.CODOBS, SPED043.CTACONT 
	FROM 	SPED043
	WHERE	SPED043.ID_ENT = %Exp:cIdEnt% and SPED043.DTINV = %Exp:dDataInv%
			And %notdel%
	ORDER BY SPED043.DTINV, SPED043.CODITE

EndSql

nVlrInv		:= 0
aRegH005	:= {}
aRegH010	:= {}

DbSelectArea (cAliasInv)
Do While !(cAliasInv)->(Eof ())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³GRAVACAO - REGISTRO 0200 PARA PRODUTOS DO INVENTARIO        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SPED004->(dbSeek (cIdEnt+(cAliasInv)->CODITE))
		If aScan (aReg0200, {|aX| aX[2]==(cAliasInv)->CODITE}) == 0
			Reg0200(cAlias,@aReg0200,dDataFim)
		EndIf
		Reg0190(cAlias,@aReg0190)
	Else
		AADD(aLogSPED,{"Inventario. Nao foi encontrado o item: " + Alltrim((cAliasInv)->CODITE)})
		//(cAliasInv)->(dbSkip())
		//Loop
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³GRAVACAO - REGISTRO 0150 PARA PARTICIPANTES DO INVENTARIO   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(Alltrim((cAliasInv)->IDPART))
		InfPartDoc ((cAliasInv)->IDPART,@aReg0150,.F.,.T.,cAlias)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³GRAVACAO - REGISTRO 0460 PARA OBSERVACOES DO INVENTARIO     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty((cAliasInv)->CODOBS)
		Reg0460 (@aReg0460,(cAliasInv)->CODOBS)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³REGISTRO H010 - INVENTARIO           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aRegH010, {})
	nPos	:=	Len (aRegH010)
	aAdd (aRegH010[nPos], "H010")	   				//01 - REG
	aAdd (aRegH010[nPos], (cAliasInv)->CODITE)		//02 - COD_ITEM
	aAdd (aRegH010[nPos], (cAliasInv)->UM)			//03 - UNID
	aAdd (aRegH010[nPos], (cAliasInv)->QTD)		//04 - QTD
	aAdd (aRegH010[nPos], (cAliasInv)->VLRUNIT)	//05 - VL_UNIT
	aAdd (aRegH010[nPos], (cAliasInv)->VLRTOT)		//06 - VL_ITEM
	aAdd (aRegH010[nPos], (cAliasInv)->INDPROP)	//07 - IND_PROP
	aAdd (aRegH010[nPos], (cAliasInv)->IDPART)		//08 - COD_PART
	aAdd (aRegH010[nPos], (cAliasInv)->CODOBS)		//09 - COD_OBS
	aAdd (aRegH010[nPos], (cAliasInv)->CTACONT)	//09 - COD_CTA
	//
	nVlrInv += (cAliasInv)->VLRTOT
	(cAliasInv)->(dbSkip())
EndDo

If len(aRegH010) > 0
	aAdd(aRegH005, {})
	nPos	:=	Len (aRegH005)
	aAdd (aRegH005[nPos], "H005")	   				//01 - REG
	aAdd (aRegH005[nPos], dDataInv)					//02 - DT_INV
	aAdd (aRegH005[nPos], nVlrInv) 					//03 - VL_INV
	//
	GrvRegTrb (cAlias,DTOS(dDataInv),aRegH005)
	GrvRegTrb (cAlias,DTOS(dDataInv),aRegH010)
EndIf
	
(cAliasInv)->(DbCloseArea ())
	
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg1100   ³ Autor ³Liber De Esteban       ³ Data ³30.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³  OPERACEOS DE EXPORTACAO DIRETA E INDIRETA                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes de D.I. dos documen-³±±
±±³          ³ tos fiscais processados.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(0:N) Por Arquivo                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg1100 (cAlias, nRelac)
Local	aReg1100	:=	{}
Local	lRet		:=	.T.
Local	nPos		:=	0
//
aAdd(aReg1100, {})
nPos	:=	Len (aReg1100)
aAdd (aReg1100[nPos], "1100")					//01 - REG
aAdd (aReg1100[nPos], SPED080->TPDOC)			//02 - IND_DOC
aAdd (aReg1100[nPos], SPED080->NRODE)			//03 - NRO_DE
aAdd (aReg1100[nPos], SPED080->DTDE)			//04 - DT_DE
aAdd (aReg1100[nPos], SPED080->NATEXP)			//05 - NAT_EXP
aAdd (aReg1100[nPos], SPED080->NRORE)			//06 - NRO_DE
aAdd (aReg1100[nPos], SPED080->DTRE)			//07 - DT_RE
aAdd (aReg1100[nPos], SPED080->CHCEMB)			//08 - CHC_EMB
aAdd (aReg1100[nPos], SPED080->DTCHC)			//09 - DT_CHC
aAdd (aReg1100[nPos], SPED080->DTAVB)			//10 - DT_AVB
aAdd (aReg1100[nPos], SPED080->TPCHC)			//11 - TP_CHC
aAdd (aReg1100[nPos], SPED080->PAIS)			//12 - PAIS

GrvRegTrb (cAlias, nRelac, aReg1100)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg1105   ³ Autor ³Liber De Esteban       ³ Data ³30.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³             DOCUMENTOS FISCAIS DE EXPORTACAO               ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes de D.I. dos documen-³±±
±±³          ³ tos fiscais processados.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(0:N) Por Registro 1100                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAliasSPED -> Alias da tabela SFT posicionada                ³±±
±±³          ³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg1105 (cAlias, nRelac, cEspecie)
	Local	aReg1105	:=	{}
	Local	lRet		:=	.T.
	Local	nPos		:=	0
	//
	aAdd(aReg1105, {})
	nPos	:=	Len (aReg1105)
	aAdd (aReg1105[nPos], "1105")				   		//01 - REG
	aAdd (aReg1105[nPos], cEspecie)						//02 - COD_MOD
	aAdd (aReg1105[nPos], (cAliasSPED)->SERIE)			//03 - SERIE
	aAdd (aReg1105[nPos], (cAliasSPED)->NUMERO)		//04 - NUM_DOC
	aAdd (aReg1105[nPos], (cAliasSPED)->CHVNFE)		//05 - CHV_NFE
	aAdd (aReg1105[nPos], (cAliasSPED)->DTEMIS)		//06 - DT_DOC
	aAdd (aReg1105[nPos], SPED008A->CODITE)				//07 - COD_ITEM
	//
	GrvRegTrb (cAlias, nRelac, aReg1105)
	//
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg1110   ³ Autor ³Liber De Esteban       ³ Data ³30.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³         DOCUMENTOS FISCAIS DE EXPORTACAO INDIRETA          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoes de D.I. dos documen-³±±
±±³          ³ tos fiscais processados.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(0:N) Por Registro 1105                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAliasSPED -> Alias da tabela SFT posicionada                ³±±
±±³          ³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³aPartDoc -> Array com informacoes sobre o participante do   ³±±
±±³          ³ documento fiscal, este array eh montado pela funcao princi-³±±
±±³          ³ pal.                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg1110 (cAlias, nRelac, aPartDoc, cEspecie, aReg0150)
	Local	aReg1110	:=	{}
	Local	aPartInd	:=	{}
	Local	lRet		:=	.T.
	Local	nPos		:=	0
	Local	cPart		:=	aPartDoc[1]
	//
	If !Empty(Alltrim(SPED081->IDPART))
		aPartInd :=	InfPartDoc (SPED081->IDPART,@aReg0150,,,cAlias)
		cPart 	 := aPartInd[1]
	EndIf
	//
	aAdd(aReg1110, {})
	nPos	:=	Len (aReg1110)
	aAdd (aReg1110[nPos], "1110")				   		//01 - REG
	aAdd (aReg1110[nPos], cPart)						//02 - COD_PART
	aAdd (aReg1110[nPos], cEspecie)						//03 - COD_MOD
	aAdd (aReg1110[nPos], (cAliasSPED)->SERIE)			//04 - SERIE
	aAdd (aReg1110[nPos], (cAliasSPED)->NUMERO)		//05 - NUM_DOC
	aAdd (aReg1110[nPos], (cAliasSPED)->DTEMIS)		//06 - DT_DOC
	aAdd (aReg1110[nPos], (cAliasSPED)->CHVNFE)		//07 - CHV_NFE
	aAdd (aReg1110[nPos], SPED081->NRMEMO)				//08 - NR_MEMO
	aAdd (aReg1110[nPos], SPED081->QTD)					//09 - QTD
	aAdd (aReg1110[nPos], SPED081->UNID)				//10 - UNID
	//
	GrvRegTrb (cAlias, nRelac, aReg1110)
	//
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg1200  ³ Autor ³Liber de Esteban       ³ Data ³28.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³              CONTROLE DE CREDITOS FISCAIS                  ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro 1200                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(varios por arquivo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg1200(cAlias)

Local	lRet   		:=	.T.
Local	lGrava		:=	.F.
Local	cAliasCred	:=	""
Local	cCodAjAnt	:=	""
Local	nCredUti	:=	0
Local	nSldCred 	:=	0
Local	nCredApr 	:=	0
Local	nCredRec 	:=	0
Local	nSldCFim 	:=	0
Local	aReg1200  	:=	{}
Local	aReg1210  	:=	{}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtra movimentacoes de inventario da entidade  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAliasCred	:=	GetNextAlias()
BeginSql Alias cAliasCred

	SELECT	SPD82.CODAJ, SPD82.SLDCRD, SPD82.CRDAPR, SPD82.CRDREC, SPD82.SLCRFIM,
			SPD83.TPUTIL, SPD83.NRDOC, SPD83.VLRCRD
	FROM 	(
			SELECT * FROM SPED082
   			WHERE SPED082.ID_ENT = %Exp:cIdEnt% And SPED082.%notdel%
   			And SPED082.DTFECH >= %Exp:dDataIni% And SPED082.DTFECH <= %Exp:dDataFim% 
			) SPD82
	JOIN	(
				SELECT * FROM SPED083
				WHERE SPED083.ID_ENT = %Exp:cIdEnt% And SPED083.%notdel%
				And SPED083.DTUTIL >= %Exp:dDataIni% And SPED083.DTUTIL <= %Exp:dDataFim%
				) SPD83	ON	SPD82.ID_ENT = SPD83.ID_ENT And SPD82.CODAJ = SPD83.CODAJ
	
	ORDER BY SPD82.CODAJ,SPD83.NRDOC

EndSql

If (cAliasCred)->(RecCount()) > 0
	cCodAjAnt := (cAliasCred)->CODAJ
	nSldCred  := (cAliasCred)->SLDCRD
	nCredApr  := (cAliasCred)->CRDAPR
	nCredRec  := (cAliasCred)->CRDREC
	nSldCFim  := (cAliasCred)->SLCRFIM
	
	DbSelectArea(cAliasCred)
	Do While !(cAliasCred)->(Eof())
		
		If cCodAjAnt <> (cAliasCred)->CODAJ
		
			aAdd(aReg1200, {})
			nPos	:=	Len (aReg1200)
			aAdd (aReg1200[nPos], "1200")									//01 - REG
			aAdd (aReg1200[nPos], cCodAjAnt)								//02 - COD_AJ_APUR
			aAdd (aReg1200[nPos], nSldCred)			   	  					//03 - SLD_CRED
			aAdd (aReg1200[nPos], nCredApr)			  						//04 - CRED_APR
			aAdd (aReg1200[nPos], nCredRec)			 						//05 - CRED_RECEB
			aAdd (aReg1200[nPos], nCredUti)									//06 - CRED_UTIL
			aAdd (aReg1200[nPos], nSldCFim)			 						//07 - SLD_CRED_FIM
			
			GrvRegTrb (cAlias, cCodAjAnt, aReg1200)
			GrvRegTrb (cAlias, cCodAjAnt, aReg1210)
			
			aReg1200  := {}
			aReg1210  := {}
			cCodAjAnt := (cAliasCred)->CODAJ
			nSldCred  := (cAliasCred)->SLDCRD
			nCredApr  := (cAliasCred)->CRDAPR
			nCredRec  := (cAliasCred)->CRDREC
			nSldCFim  := (cAliasCred)->SLCRFIM
			nCredUtil := 0
			
		EndIf
	
		nCredUti += (cAliasCred)->VLRCRD
		lGrava   := .T.
	
		aAdd(aReg1210, {})
		nPos	:=	Len (aReg1210)
		aAdd (aReg1210[nPos], "1210")										//01 - REG
		aAdd (aReg1210[nPos], (cAliasCred)->TPUTIL)						//02 - TIPO_UTIL
		aAdd (aReg1210[nPos], (cAliasCred)->NRDOC)				    		//03 - NR_DOC
		aAdd (aReg1210[nPos], (cAliasCred)->VLRCRD)			   			//04 - VL_CRED_UTIL
		
		(cAliasCred)->(dbSkip())
		
	EndDo
	
	If lGrava
		aAdd(aReg1200, {})
		nPos	:=	Len (aReg1200)
		aAdd (aReg1200[nPos], "1200")									//01 - REG
		aAdd (aReg1200[nPos], cCodAjAnt)								//02 - COD_AJ_APUR
		aAdd (aReg1200[nPos], nSldCred)			   	  					//03 - SLD_CRED
		aAdd (aReg1200[nPos], nCredApr)			  						//04 - CRED_APR
		aAdd (aReg1200[nPos], nCredRec)			 						//05 - CRED_RECEB
		aAdd (aReg1200[nPos], nCredUtil)								//06 - CRED_UTIL
		aAdd (aReg1200[nPos], nSldCFim)			 						//07 - SLD_CRED_FIM
		
		GrvRegTrb (cAlias, cCodAjAnt, aReg1200)
		GrvRegTrb (cAlias, cCodAjAnt, aReg1210)
	EndIf
EndIf

(cAliasCred)->(DbCloseArea ())

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg1300  ³ Autor ³Liber de Esteban       ³ Data ³28.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³              MOVIMENTACOES DE COMBUSTIVEIS                 ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro 1300                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(varios por arquivo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg1300(cAlias)

Local	lRet   		:=	.T.
Local	cAliasComb	:=	GetNextAlias()
Local	cCodIte		:=	""
Local	dDataFc		:=	date()
Local	aReg1300 	:=	{}
Local	aReg1310 	:=	{}
Local	aReg1320 	:=	{}
Local	nVolDisp 	:= 	0
Local	nEstEscr 	:= 	0
Local	nFechFis 	:= 	0
Local	nVolSaid 	:= 	0
Local	nVolEntr 	:= 	0
Local	nEstAb   	:= 	0
Local	nTotPerd 	:=	0
Local	nTotGan 	:=	0

BeginSql Alias cAliasComb

	SELECT	*
	FROM 	SPED084
	WHERE 	SPED084.ID_ENT = %Exp:cIdEnt% And SPED084.%notdel%
			And SPED084.DTFECH >= %Exp:dDataIni% And SPED084.DTFECH <= %Exp:dDataFim%
	ORDER BY SPED084.CODITE, SPED084.NUMTQ

EndSql

If (cAliasComb)->(RecCount()) > 0
	nVolSaid := 0
	nVolEntr := 0
	nEstAb   := 0
	nTotPerd := 0
	nTotGan  := 0
	cCodIte	 :=	(cAliasComb)->CODITE
	dDataFc	 :=	(cAliasComb)->DTFECH
	
	DbSelectArea (cAliasComb)
	Do While !(cAliasComb)->(Eof ())
	
		nVolDisp := (cAliasComb)->ESTAB + (cAliasComb)->VOLENT
		nEstEscr := nVolDisp - (cAliasComb)->VOLVEND
		nFechFis := (nEstEscr + (cAliasComb)->VLGAN) - (cAliasComb)->VLPERD
		
		aReg1310 := {}
		aAdd (aReg1310[nPos], "1310")									//01 - REG
		aAdd (aReg1310[nPos], (cAliasComb)->NUMTQ)						//02 - NUM_TANQUE
		aAdd (aReg1310[nPos], (cAliasComb)->ESTAB)						//03 - ESTQ_ABERT
		aAdd (aReg1310[nPos], (cAliasComb)->VOLENT)					//04 - VOL_ENTR
		aAdd (aReg1310[nPos], nVolDisp)									//05 - VOL_DISP
		aAdd (aReg1310[nPos], (cAliasComb)->VOLVEND)					//06 - VOL_SAIDAS
		aAdd (aReg1310[nPos], nEstEscr)									//07 - ESTQ_ESCR
		aAdd (aReg1310[nPos], (cAliasComb)->VLPERD)					//08 - VAL_AJ_PERDA
		aAdd (aReg1310[nPos], (cAliasComb)->VLGAN)						//09 - VAL_AJ_GANHO
		aAdd (aReg1310[nPos], nFechFis)									//10 - FECH_FISICO
		
		GrvRegTrb (cAlias, (cAliasComb)->CODITE, aReg1310, Dtos((cAliasComb)->DTFECH))
		
		nVolSaid += (cAliasComb)->VOLVEND
		nVolEntr += (cAliasComb)->VOLENT
		nEstAb   += (cAliasComb)->ESTAB
		nTotPerd += (cAliasComb)->VLPERD
		nTotGan  += (cAliasComb)->VLGAN
		
		DbSetOrder (01)
		SPED085->(dbSeek (cIdEnt+DTOS((cAliasComb)->DTFECH)+(cAliasComb)->CODITE))
		Do While !SPED085->(Eof ()) .And. SPED085->ID_ENT == cIdEnt .And. (cAliasComb)->DTFECH == SPED085->DTFECH .And.;
			      (cAliasComb)->CODITE == SPED085->CODITE
		
			aReg1320 := {}
			aAdd (aReg1320[nPos], "1320")								//01 - REG
			aAdd (aReg1320[nPos], SPED085->BICO)						//02 - NUM_BICO
			aAdd (aReg1320[nPos], SPED085->NRINT)						//03 - NR_INTERV
			aAdd (aReg1320[nPos], SPED085->MTINT)						//04 - MOT_INTERV
			aAdd (aReg1320[nPos], SPED085->NMINT)						//05 - NOM_INTERV
			aAdd (aReg1320[nPos], SPED085->CNPJ)						//06 - CNPJ_INTERV
			aAdd (aReg1320[nPos], SPED085->CPF)							//07 - CPF_INTERV
			aAdd (aReg1320[nPos], SPED085->VLFECH)						//08 - VAL_FECHA
			aAdd (aReg1320[nPos], SPED085->VLABER)						//09 - VAL_ABERT
			aAdd (aReg1320[nPos], SPED085->AFER)						//10 - VOL_AFERI
			aAdd (aReg1320[nPos], SPED085->VOLVEN)						//11 - VOL_VENDAS
			
			GrvRegTrb (cAlias, SPED085->CODITE, aReg1320, Dtos(SPED085->DTFECH))
			
			SPED085->(dbSkip())
	
		EndDo
	
		(cAliasComb)->(dbSkip())
		
		If cCodIte <> (cAliasComb)->CODITE .Or. dDataFc <> (cAliasComb)->DTFECH .Or. (cAliasComb)->(EOF())
		
			nVolDisp := nEstAb + nVolEntr
			nEstEscr := nVolDisp - nVolSaid
			nFechFis := (nEstEscr + nTotGan) - nTotPerd
			
			aReg1300 := {}
			aAdd (aReg1300[nPos], "1300")								//01 - REG
			aAdd (aReg1300[nPos], (cAliasComb)->CODITE)				//02 - COD_ITEM
			aAdd (aReg1300[nPos], (cAliasComb)->DTFECH)				//03 - DT_FECH
			aAdd (aReg1300[nPos], nEstAb)								//04 - ESTQ_ABERT
			aAdd (aReg1300[nPos], nVolEntr)								//05 - VOL_ENTR
			aAdd (aReg1300[nPos], nVolDisp)			 					//06 - VOL_DISP
			aAdd (aReg1300[nPos], nVolSaid)								//07 - VOL_SAIDAS
			aAdd (aReg1300[nPos], nEstEscr)	   							//08 - ESTQ_ESCR
			aAdd (aReg1300[nPos], nTotPerd)								//09 - VAL_AJ_PERDA
			aAdd (aReg1300[nPos], nTotGan)			  					//10 - VAL_AJ_GANHO
			aAdd (aReg1300[nPos], nFechFis)								//11 - FECH_FISICO
		
			GrvRegTrb (cAlias, cCodIte, aReg1300,DTOS(dDataFc))
			
			nVolSaid := 0
			nVolEntr := 0
			nEstAb   := 0
			nTotPerd := 0
			nTotGan  := 0
			cCodIte	 :=	(cAliasComb)->CODITE
			dDataFc	 :=	(cAliasComb)->DTFECH
			
		EndIf
		
	EndDo
EndIf
(cAliasComb)->(DbCloseArea ())

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg1350  ³ Autor ³Liber de Esteban       ³ Data ³28.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                 TANQUES, BOMBAS, LACRES                    ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro 1350                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(varios por arquivo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg1350(cAlias)

Local	lRet   		:=	.T.
Local	aReg1350 	:=	{}
Local	aReg1360 	:=	{}
Local	aReg1370 	:=	{}
Local	cAliasTq	:=	GetNextAlias()

BeginSql Alias cAliasTq

	SELECT	*
	FROM 	SPED086
	WHERE 	SPED086.ID_ENT = %Exp:cIdEnt% And SPED086.%notdel%
	ORDER BY SPED086.SERIE

EndSql

If (cAliasTq)->(RecCount()) > 0
	DbSelectArea (cAliasTq)
	Do While !(cAliasTq)->(Eof ())
	
		SPED086A->(DbSetOrder(01))
		SPED086A->(dbSeek (cIdEnt+(cAliasTq)->SERIE))
		Do While !SPED086A->(Eof ()) .And. SPED086A->ID_ENT == cIdEnt .And. (cAliasTq)->SERIE == SPED086A->SERIE
	
			aReg1360 := {}
			aAdd (aReg1360[nPos], "1360")								//01 - REG
			aAdd (aReg1360[nPos], SPED086A->NUMLAC)						//02 - NUM_LACRE
			aAdd (aReg1360[nPos], SPED086A->DTAPL)						//03 - DT_APLICACAO
			
			GrvRegTrb (cAlias, (cAliasTq)->SERIE, aReg1360)
			SPED086A->(dbSkip())
			
		EndDo
		
		SPED086B->(DbSetOrder(01))
		SPED086B->(dbSeek (cIdEnt+(cAliasTq)->SERIE))
		Do While !SPED086B->(Eof ()) .And. SPED086B->ID_ENT == cIdEnt .And. (cAliasTq)->SERIE == SPED086B->SERIE
	
			aReg1370 := {}
			aAdd (aReg1370[nPos], "1370")								//01 - REG
			aAdd (aReg1370[nPos], SPED086B->NUMBICO)					//02 - NUM_BICO
			aAdd (aReg1370[nPos], SPED086B->CODITE)						//03 - COD_ITEM
			aAdd (aReg1370[nPos], SPED086B->NUMTQ)						//04 - NUM_TANQUE
			
			GrvRegTrb (cAlias, (cAliasTq)->SERIE, aReg1370)
			SPED086B->(dbSkip())
			
		EndDo
			
		aReg1350 := {}
		aAdd (aReg1350[nPos], "1350")									//01 - REG
		aAdd (aReg1350[nPos], (cAliasTq)->SERIE)						//02 - SERIE
		aAdd (aReg1350[nPos], (cAliasTq)->FABRIC)						//03 - FABRICANTE
		aAdd (aReg1350[nPos], (cAliasTq)->MODELO)						//04 - MODELO
		aAdd (aReg1350[nPos], (cAliasTq)->TPMED)						//05 - TIPO_MEDICAO
	
		GrvRegTrb (cAlias, (cAliasTq)->SERIE, aReg1350)
		(cAliasTq)->(dbSkip())
	EndDo
EndIf

(cAliasTq)->(DbCloseArea ())

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg1400  ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³           INFORMACOES SOBRE VALOR AGREGADO                 ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro 1400                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg1400 (aReg1400)

Local lRet	:=	.T.
Local nPos 	:=	0

//If (nPos := aScan (aReg1400, {|aX| aX[2]==Alltrim(SPED008A->CODITE) .And. aX[3]==Alltrim(SPED008A->CODMUN)}) ) == 0
If (nPos := aScan (aReg1400, {|aX| aX[2]==Alltrim(SPED008A->CODITE) }) ) == 0
	aAdd(aReg1400, {})
	nPos	:=	Len (aReg1400)
	aAdd (aReg1400[nPos], "1400")							//01 - REG
	aAdd (aReg1400[nPos], Alltrim(SPED008A->CODITE))		//02 - COD_ITEM
	aAdd (aReg1400[nPos], Alltrim(SPED008A->CODMUN))		//03 - MUN
	aAdd (aReg1400[nPos], 0)								//04 - VALOR
EndIf

aReg1400[nPos][4] += SPED008A->VLRTOTAL					//06 - VL_OPR

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg1500   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³     NOTA FISCAL CONTA DE ENERGIA ELETRICA (MODELO 06)      ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro 1500                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas no array    ³±±
±±³          ³ aRegC100 para o Modelo 06.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(varios por arquivo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          |aRegC100 -> Informacoes sobre todos documentos fiscais pro- ³±±
±±³          ³ cessados no while da funcao principal.                     ³±±
±±³          ³aTotaliza -> Totalizadores de valores de movimentacoes.     ³±±
±±³          ³aReg1500 -> Conteudo gravado do registro 1500 para utiliza- ³±±
±±³          ³ cao em outros registros da funcao principal.               ³±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±³          ³lAchouEE -> Flag de localizacao dos compl. de EE            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg1500 (cAlias, nRelac, aRegC100, aReg1500, nItem, lAchouEE, aReg0450)
Local	lRet   		:=	.T.
Local	nPos		:=	0
Local	cCodCons	:=	""
Local	nVlTerc  	:=	0
Local	cCodInf 	:=	(cAliasSPED)->CODCPL

If lAchouEE
	cCodCons := SPED010->IDCLCONS
	nVlTerc  := SPED010->VLRTERC
EndIf

aAdd(aReg1500, {})
nPos	:=	Len (aReg1500)
aAdd (aReg1500[nPos], "1500")	 	   							//01 - REG
aAdd (aReg1500[nPos], aRegC100[1][2])	   						//02 - IND_OPER
aAdd (aReg1500[nPos], aRegC100[1][3])	   						//03 - IND_EMIT
aAdd (aReg1500[nPos], aRegC100[1][4])	   						//04 - COD_PART
aAdd (aReg1500[nPos], aRegC100[1][5])	   						//05 - COD_MOD
aAdd (aReg1500[nPos], aRegC100[1][6])	   						//06 - COD_SIT
aAdd (aReg1500[nPos], aRegC100[1][7])	   						//07 - SER
aAdd (aReg1500[nPos], (cAliasSPED)->SUBSER)					//08 - SUB
aAdd (aReg1500[nPos], cCodCons )								//09 - COD_CONS
aAdd (aReg1500[nPos], aRegC100[1][8])	   						//10 - NUM_DOC
aAdd (aReg1500[nPos], aRegC100[1][10])	   						//11 - DT_DOC
aAdd (aReg1500[nPos], aRegC100[1][11])	   						//12 - DT_E_S
aAdd (aReg1500[nPos], aRegC100[1][12])	   						//13 - VL_DOC
aAdd (aReg1500[nPos], aRegC100[1][14])	   						//14 - VL_DESC
aAdd (aReg1500[nPos], aRegC100[1][16])	   						//15 - VL_FORN
aAdd (aReg1500[nPos], (cAliasSPED)->VLRABAT)					//16 - VL_SERV_NT
aAdd (aReg1500[nPos], nVlTerc)	 	  							//17 - VL_TERC
aAdd (aReg1500[nPos], aRegC100[1][20])	   						//18 - VL_DA
aAdd (aReg1500[nPos], aRegC100[1][21])	   						//19 - VL_BC_ICMS
aAdd (aReg1500[nPos], aRegC100[1][22])	   						//20 - VL_ICMS
aAdd (aReg1500[nPos], aRegC100[1][23])	   						//21 - VL_BC_ICMS_ST
aAdd (aReg1500[nPos], aRegC100[1][24])	   						//22 - VL_ICMS_ST
aAdd (aReg1500[nPos], cCodInf)									//23 - COD_INF
aAdd (aReg1500[nPos], aRegC100[1][26])	   						//24 - VL_PIS
aAdd (aReg1500[nPos], aRegC100[1][27])	   						//25 - VL_COFINS
//
If !Empty(cCodInf) .And. SPED006->(dbSeek(cIdEnt+cCodInf)) .And. (nPos := aScan (aReg0450, {|aX| aX[2]==cCodInf})==0)
	aAdd(aReg0450, {})
	nPos	:=	Len (aReg0450)
	aAdd (aReg0450[nPos], "0450")
	aAdd (aReg0450[nPos], cCodInf)
	aAdd (aReg0450[nPos], SPED006->DESCR)
EndIf
//
GrvRegTrb (cAlias, nRelac, aReg1500, nItem)

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg1510   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³               ITENS DO DOCUMENTO (MODELO 06)               ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro 1510                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb com as informacoe contidas no array    ³±±
±±³          ³ aRegC170 para o Modelo 06.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³3(1:N) Para cada 1500                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias -> Alias do TRB que recebera as informacoes          ³±±
±±³          ³nRelac -> Flag de relacionamento com os sub-registros       ³±±
±±³          |aRegC170 -> Informacoes sobre os itens do documento         ³±±
±±³          ³aPartDoc -> Array com informacoes sobre o participante do   ³±±
±±³          ³ documento fiscal                                           ³±±
±±³          ³aReg1510 -> Conteudo gravado do registro 1510 para utiliza- ³±±
±±³          ³ cao em outros registros da funcao principal.               ³±±
±±³          ³nItem -> Contador do item para cada documento fiscal.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg1510 (cAlias, nRelac, aRegC170, aReg1510, nItem, lAchouCTE, aReg0150)
Local	lRet   		:=	.T.
Local	nPos		:=	0
Local	cCodClas	:= ""
Local	cCodPart	:= ""
Local	cIndRec		:= ""
//
If lAchouCTE
	cCodClas	:= SPED029->CODCLASS
	cIndRec		:= SPED029->TPREC
	If !Empty(cIndRec)
		cIndRec := IIF(cIndRec$"0/1/2/3/4","0","1")
	EndIf
	If !Empty(SPED029->IDPARTRP)
		cCodPart	:= InfPartDoc (SPED029->IDPARTRP,@aReg0150,.F.,,cAlias)
	EndIf
Else
	AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - Item: "+Alltrim(SPED008A->NUMITE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado complemento do item da NF de consumo"})
EndIf
//
aAdd(aReg1510, {})
nPos	:=	Len (aReg1510)
aAdd (aReg1510[nPos], "1510")	 	   					//01 - REG
aAdd (aReg1510[nPos], aRegC170[1][2])	   				//02 - NUM_ITEM
aAdd (aReg1510[nPos], aRegC170[1][3])	   				//03 - COD_ITEM
aAdd (aReg1510[nPos], cCodClas)							//04 - COD_CLASS
aAdd (aReg1510[nPos], aRegC170[1][5])					//05 - QTD
aAdd (aReg1510[nPos], aRegC170[1][6])	   				//06 - UNID
aAdd (aReg1510[nPos], aRegC170[1][7])	   				//07 - VL_ITEM
aAdd (aReg1510[nPos], aRegC170[1][8])	   				//08 - VL_DESC
aAdd (aReg1510[nPos], aRegC170[1][10])	   				//09 - CST_ICM
aAdd (aReg1510[nPos], aRegC170[1][11])	   				//10 - CFOP
aAdd (aReg1510[nPos], aRegC170[1][13])	   				//11 - VL_BC_ICMS
aAdd (aReg1510[nPos], aRegC170[1][14])	   				//12 - ALIQ_ICMS
aAdd (aReg1510[nPos], aRegC170[1][15])	   				//13 - VL_ICMS
aAdd (aReg1510[nPos], aRegC170[1][16])	   				//14 - VL_BC_ICMS_ST
aAdd (aReg1510[nPos], aRegC170[1][17])	   				//15 - ALIQ_ICMS_ST
aAdd (aReg1510[nPos], aRegC170[1][18])	   				//16 - VL_ICMS_ST
aAdd (aReg1510[nPos], cIndRec)		   					//17 - IND_REC
aAdd (aReg1510[nPos], cCodPart)		   					//18 - COD_PART
aAdd (aReg1510[nPos], aRegC170[1][30])					//19 - VL_PIS
aAdd (aReg1510[nPos], aRegC170[1][36])					//20 - VL_COFINS
aAdd (aReg1510[nPos], aRegC170[1][37])					//21 - COD_CTA

//
GrvRegTrb (cAlias, nRelac, {aReg1510[nPos]}, nItem)
//
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Reg1600  ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                  OPERACOES COM CARTOES                     ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro 1600                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg1600 (cAlias)

Local lRet		:=	.T.
Local nPos 		:=	0
Local aReg1600	:=	{}
Local cAliasCrt	:=	GetNextAlias()

BeginSql Alias cAliasCrt

	SELECT	*
	FROM 	SPED088
	WHERE 	SPED088.ID_ENT = %Exp:cIdEnt% And SPED088.%notdel%
			And SPED088.DTFECH >= %Exp:dDataIni% And SPED088.DTFECH <= %Exp:dDataFim%
	ORDER BY SPED088.IDPART

EndSql

If (cAliasCrt)->(RecCount()) > 0
	DbSelectArea (cAliasCrt)
	Do While !(cAliasCrt)->(Eof ())
	
		aAdd(aReg1600, {})
		nPos	:=	Len (aReg1600)
		aAdd (aReg1600[nPos], "1600")							//01 - REG
		aAdd (aReg1600[nPos], (cAliasCrt)->IDPART)				//02 - COD_PART
		aAdd (aReg1600[nPos], (cAliasCrt)->TOTCRED)			//03 - TOT_CREDITO
		aAdd (aReg1600[nPos], (cAliasCrt)->TOTDEB)				//04 - TOT_DEBITO
		
		(cAliasCrt)->(dbSkip())
	EndDo
	GrvRegTrb (cAlias,,aReg1600)
EndIf
(cAliasCrt)->(DbCloseArea())

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg9900   ³ Autor ³Liber de Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                  REGISTROS DO ARQUIVO                      ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro 9900                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(varios por arquivo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias   -> Alias do TRB que recebera as informacoes        ³±±
±±³          ³aReg9900 -> Array com informacoes que serao gravadas no TRB ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg9900 (cAlias, aReg9900)
	Local	lRet	:=	.T.
	//
	GrvRegTrb (cAlias,,aReg9900,)
	//
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg9999   ³ Autor ³Liber de Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³              ENCERRAMENTO DO ARQUIVO DIGITAL               ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao e gravacao do Registro 9999                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³0(um por arquivo)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias   -> Alias do TRB que recebera as informacoes        ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg9999 (cAlias)
	Local	lRet	:=	.T.
	Local	nPos	:=	0
	Local	aReg	:= {}
	//
	aAdd(aReg, {})
	nPos	:=	Len (aReg)
	nTotLin := (cAlias)->(RecCount()) + 1
	aAdd (aReg[nPos], "9999")					//01 - REG
	aAdd (aReg[nPos], Alltrim(STR(nTotLin)))	//02 - QTD_LIN
	GrvRegTrb (cAlias,,aReg,)
	//
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |BlAbEnc   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³       GRAVACAO DO INDICADOR DE BLOCO COM MOVIMENTO         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Funcao de gravacao do indicador de bloco com movimento(0) ou³±±
±±³          ³ sem movimento(1) conforme passagem de parametros. Utilizado³±±
±±³          ³ na funcao GrvIndMov.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cAbEnt -> Indicador de Bloco de Abertura (A) ou Encerramento³±±
±±³          ³ (E).                                                       ³±±
±±³          ³cAlias -> Alias do TRB onde sera gravado as informacoes.    ³±±
±±³          ³cReg -> Codigo do registro                                  ³±±
±±³          ³cIndMov -> Indicador de movimento (0=Sim, 1=Nao)            ³±±
±±³          ³nQtdLin -> Quantidade de linha do registro                  ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static function BlAbEnc (cAbEnc, cAlias, cReg, cIndMov, nQtdLin)
	Local	lRet		:=	.T.
	Local	aBlAbEnc	:=	{}
	//
	aAdd(aBlAbEnc, {})
	nPos	:=	Len (aBlAbEnc)
	//
	If ("A"$cAbEnc)
		aAdd (aBlAbEnc[nPos], cReg)
		aAdd (aBlAbEnc[nPos], cIndMov)
	Else
		aAdd (aBlAbEnc[nPos], cReg)
		aAdd (aBlAbEnc[nPos], Alltrim(STR(nQtdLin+2)))	// O +2 eh para somar o registro de abertura mais o registro de encerramento
	EndIf
	//
	GrvRegTrb (cAlias,,aBlAbEnc,)
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |InfPartDoc³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³       ATRIBUICAO DOS DADOS DO PARTICIPANTE NO ARRAY        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Funcao que retorna um array com as informacoes necessarias  ³±±
±±³          ³ do participante do documento fiscal.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³aPartDoc -> Array com as informacoes do participante        ³±±
±±³          | do documento                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cIdPart -> Chave de identificacao do participante           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function InfPartDoc (cIdPart,aReg0150,lObrigat,lInv,cAlias)

Local aPartDoc	:= {"","","","","","","","","","","","","",""}
Local aNcampo	:= {{"07","03"},{"04","04"},{"05","05"},{"06","06"},{"08","07"},{"11","08"},{"27","09"},{"14","10"},{"15","11"},{"17","12"},{"16","13"}}
Local nCmp		:= 0
Local nPos		:= 0

DEFAULT lObrigat := .T.
DEFAULT lInv 	 := .F.

If !Empty(Alltrim(cIdPart))
	If SPED003->(dbSeek(cIdEnt+cIdPart))
		aPartDoc[01] := cIdPart								//01	-	COD_PART
		aPartDoc[02] := SPED003->NOME						//02	-	NOME
		aPartDoc[03] := SPED003->CODPAIS	 				//03	-	COD_PAIS
		//Campos somente deveme ser preenchidos para contribuintes domiciliados no Brasil
		If ("1058" $ SPED003->CODPAIS)
			aPartDoc[04] := SPED003->CNPJ					//04	-	CNPJ
			aPartDoc[05] := SPED003->CPF					//05	-	CPF
			aPartDoc[06] := SPED003->IE						//06	-	IE
			aPartDoc[07] := SPED003->COD_MUN 				//07	-	COD_MUN
			aPartDoc[08] := SPED003->SUFRAMA				//08	-	Inscricao SUFRAMA
		EndIf
		aPartDoc[09] := SPED003->ENDERECO					//09	-	END
		aPartDoc[10] := SPED003->NUM						//10	-	NUM
		aPartDoc[11] := SPED003->COMPL						//11	-	COMPL
		aPartDoc[12] := SPED003->BAIRRO						//12	-	BAIRRO
		//
		If ValType(aReg0150) == "A"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³REGISTRO 0150 - TABELA DE CADASTRO DE PARTICIPANTES³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (nPos := aScan (aReg0150, {|aX| aX[2]==aPartDoc[1]})==0)
				Reg0150 (@aReg0150, aPartDoc)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³REGISTRO 0175 - ALTERACOES NO CADASTRO DE PARTICIPANTES³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SPED003A->(dbSeek (cIdEnt+cIdPart))
					While SPED003A->ID_ENT == cIdEnt .And. SPED003A->ID_PART == cIdPart .And. SPED003A->DTALT >= dDataIni .And. SPED003A->DTALT <= dDataFim
						If (nCmp := ASCAN(aNcampo,{|x| x[1]==STRZERO(SPED003A->NCAMPO,2)})) > 0
							Reg0175 (cAlias, SPED003A->DTALT, aNcampo[nCmp][2], SPED003A->CTANT, aPartDoc[1])
						EndIf
						SPED003A->(dbSkip())
					EndDo
				EndIf
			EndIf
		EndIf
	Else
		If lInv
			AADD(aLogSPED,{"Inventario. Nao foi encontrado o participante " + Alltrim(cIdPart)})
		Else
			AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Nao foi encontrado o participante " + Alltrim(cIdPart)})
		EndIf
	EndIf
Elseif lObrigat
	If lInv
		AADD(aLogSPED,{"Inventario. Nao foi encontrado o participante " + Alltrim(cIdPart)})
	Else
		AADD(aLogSPED,{"Doc: "+Alltrim((cAliasSPED)->NUMERO)+"/"+Alltrim((cAliasSPED)->SERIE)+" - NFID: "+Alltrim((cAliasSPED)->NFID)+". Codigo de Participante nao informado"})
	Endif
EndIf

Return (aPartDoc)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |RetStr    ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³  RECEBE, TRANSFORMA E RETORNA A STRING NO FORMATO EXIGIDO  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Transforma a string ou valor passado para o padrao exigido  ³±±
±±³          ³ pelo leyout.                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³xRet -> A string ou valor no padrao do layout               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|xValor -> Conteudo a ser padronizado                        ³±±
±±³          ³cEspecial -> Clausula para tratamentos especiais quando o   ³±±
±±³          ³ conteudo for do tipo string.                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RetStr (xValor, cEspecial)
	Local	xRet
	//
	Default	cEspecial	:=	""
	//
	If (ValType (xValor)=="N")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Todas as variaveis numericas que nao tiverem formatacao especifica ("VLR3")  |
		//³serao convertidas para apresentarem 2 decimais. Portanto, se houver um campo |
		//|que tenha outra formatacao e o seu tipo seja numerico, deve-se converter     |
		//|para string antes da gravacao do mesmo, ou usar o "VLR3".                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (xValor==0)
			xRet	:=	"0"
		ElseIf ("VLR0"$cEspecial)
			xRet	:=	AllTrim (StrTran (Str (xValor), ".", ","))
		ElseIf ("VLR1"$cEspecial)
			xRet	:=	AllTrim (StrTran (Str (xValor,,1), ".", ","))
		ElseIf ("VLR3"$cEspecial)
			xRet	:=	AllTrim (StrTran (Str (xValor,,3), ".", ","))
		ElseIf ("VLR6"$cEspecial)
			xRet	:=	AllTrim (StrTran (Str (xValor,,6), ".", ","))
		Else
			xRet	:=	AllTrim (StrTran (Str (xValor,,2), ".", ","))
		EndIf
		
	ElseIf (ValType (xValor)=="C")
		If ("COD"$cEspecial)
			xRet	:=	ARetDig (AllTrim (xValor), .F.)
		Else
			xRet	:=	AllTrim (xValor)
		EndIf
	
	ElseIf (ValType (xValor)=="D")
		xRet	:=	StrZero (Day (xValor), 2)+StrZero (Month (xValor), 2)+StrZero (Year (xValor), 4)
		
	Else
		xRet	:=	""
		
	EndIf
	
Return (xRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |GrvRegTrb ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³              GRAVACAO DO REGISTRO NO TRB                   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Gravacao do registro passado como parametro (aReg) no TRB   ³±±
±±³          ³ que sera posteiormente lido e gerado o TXT.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet -> .T.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cAlias -> Alias do TRB gerado na funcao principal           ³±±
±±³          ³nRelac -> Codigo de indicacao de relacionamento com outros  ³±±
±±³          ³ registros.                                                 ³±±
±±³          ³aReg -> Registro a ser gravado no TRB.                      ³±±
±±³          ³nItem -> Identificador de itens para um mesmo relacionamento³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GrvRegTrb (cAlias, nRelac, aReg, nItem)
	Local	nX			:=	0
	Local	lRet		:=	.T.
	Local	cDelimit	:=	"|"
	Local	nZ			:=	0
	Local	cLinha		:=	""
	//
	Default	nRelac	:=	0
	Default	nItem	:=	0
	//
	For nZ := 1 To Len (aReg)
		cLinha	:=	cDelimit
		//
		//Monto cLinha para gravar no TRB
		For nX := 1 To Len (aReg[nZ])
			If (ValType (aReg[nZ][nX])="A")
				cLinha	+=	RetStr (aReg[nZ][nX][1], aReg[nZ][nX][2])+cDelimit
			Else
				cLinha	+=	RetStr (aReg[nZ][nX])+cDelimit
			EndIf
		Next (nX)
		
		//Tratamento para nao permitir gerar uma string maior que o tamanho do campo TRB_CONT. Se acontecer, somente serah no registro 0450.
		If Len(cLinha)>Len((cAlias)->TRB_CONT)
			cLinha	:=	AllTrim(Left(cLinha,Len((cAlias)->TRB_CONT)-1))+cDelimit
		EndIf
		//
		//Monto TRB
		RecLock (cAlias, .T.)
			(cAlias)->TRB_TPREG		:=	SubStr (cLinha, 2, 4)
			(cAlias)->TRB_RELAC		:=	Iif(Valtype(nRelac)=="N",StrZero (nRelac, 15, 0),nRelac)
			(cAlias)->TRB_CONT		:=	cLinha
			(cAlias)->TRB_ITEM		:=	Iif(Valtype(nItem)=="N",StrZero (nItem, 15, 0),nItem)
		MsUnLock ()
	Next (nZ)
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |GeraTrb   ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³              GERACAO DA ESTRUTURA DO TRB                   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Geracao da estrutura do TRB utilizado em todo o processamento³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet -> .T.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|nTipo -> 1=Gerar o TRB, 2=Fechar o TRB                      ³±±
±±³          ³cArq -> Nome fisico do TRB criado                           ³±±
±±³          ³cAlias -> Alias do TRB criado                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraTrb (nTipo, aArq, cAlias)
	Local	lRet	:=	.T.
	Local	aCmp	:=	{}
	Local	cArq	:=	""
	Local	nI		:=	0
	//
	If (nTipo==1)
		//ÚÄÄÄÄÄÄÄÄÄ¿
		//³TRB Geral³
		//ÀÄÄÄÄÄÄÄÄÄÙ
		cAlias	:=	"TRB"
		aAdd (aCmp, {"TRB_TPREG",	"C", 	004,		0})
		aAdd (aCmp, {"TRB_RELAC",	"C", 	015,		0})
		aAdd (aCmp, {"TRB_FLAG",	"C", 	001,		0})
		aAdd (aCmp, {"TRB_CONT",	"C", 	999,		0})
		aAdd (aCmp, {"TRB_ITEM",	"C", 	030,		0})
		cArq	:=	CriaTrab (aCmp)
		DbUseArea (.T., __LocalDriver, cArq, cAlias)
		IndRegua (cAlias, cArq, "TRB_TPREG+TRB_RELAC+TRB_ITEM")
    	aAdd (aArq, {cAlias, cArq})
	Else
		For nI := 1 To Len (aArq)
			DbSelectArea (aArq[nI][1])
			(aArq[nI][1])->(DbCloseArea ())
			Ferase (aArq[nI][2]+GetDBExtension ())
			Ferase (aArq[nI][2]+OrdBagExt ())
		Next nI
	EndIf
	
	cAlias	:=	"TRB"	//Devo sempre retornar para os casos que nao tiverem TRB proprio.
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |OrgTxt    ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³             GRAVACAO DO TRB EM MEIO-MAGNETICO              ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Funcao de gravacao do meio-magnetico de acordo com o TRB.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet -> .T.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cAlias -> Alias do TRB gerado na funcao principal.          ³±±
±±³          |cFile -> Nome do meio-magnetico a ser gerado.               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function OrgTxt (cAlias, cFile)
	Local	lRet		:=	.T.
	Local	lGravaReg1	:=	.F.
	Local	lGravaReg9	:=	.F.
	Local	nHandle		:=	-1
	Local	cRelac		:=	""
	Local	cRelac2		:=	""
	Local	cRelacIt	:=	""
	Local	cChave		:=	""
	Local	cChave2		:=	""
	Local	cChave3		:=	""
	
	If (File (cFile))		
		FErase (cFile)
	Endif
	nHandle	:=	MsFCreate (cFile)
	//
	DbSelectArea (cAlias)
	(cAlias)->(DbSetOrder (1))
	(cAlias)->(DbGoTo (1))
	//
	Do While !(cAlias)->(Eof ())
	
		IncProc("Gerando arquivo texto")
	
		If (Empty ((cAlias)->TRB_FLAG))
			//
			cRelac	:=	(cAlias)->TRB_RELAC
			aArea	:=	(cAlias)->(GetArea ())
			//
			If ("0150"$(cAlias)->TRB_TPREG)
				cChave	:=	"0150"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC
						GravaLinha (nHandle, cAlias)
						//
						RegPorNf (nHandle, cAlias, "0175", cRelac, (cAlias)->TRB_ITEM)
						//
						(cAlias)->(DbSkip ())
					EndDo
				EndIf
				
			ElseIf ("0200"$(cAlias)->TRB_TPREG)
				GravaLinha (nHandle, cAlias)
				//
				RegPorNf (nHandle, cAlias, "0205", cRelac)
				RegPorNf (nHandle, cAlias, "0206", cRelac)
				RegPorNf (nHandle, cAlias, "0220", cRelac)

			ElseIf ("C100"$(cAlias)->TRB_TPREG)
				GravaLinha (nHandle, cAlias)
				cChave	:=	"C110"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC
						GravaLinha (nHandle, cAlias)
						cRelac2 := SubStr(cRelac,7,9) + SubStr((cAlias)->TRB_CONT,7,6)
						//
						RegPorNf (nHandle, cAlias, "C111", cRelac2, (cAlias)->TRB_ITEM)
						RegPorNf (nHandle, cAlias, "C112", cRelac2, (cAlias)->TRB_ITEM)
						RegPorNf (nHandle, cAlias, "C113", cRelac2, (cAlias)->TRB_ITEM)
						RegPorNf (nHandle, cAlias, "C114", cRelac2, (cAlias)->TRB_ITEM)
						RegPorNf (nHandle, cAlias, "C115", cRelac2, (cAlias)->TRB_ITEM)
						//
						(cAlias)->(DbSkip ())
					EndDo
				EndIf
				//
				RegPorNf (nHandle, cAlias, "C120", cRelac)
				RegPorNf (nHandle, cAlias, "C130", cRelac)
				//
				cChave	:=	"C140"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC
						GravaLinha (nHandle, cAlias)
						//
						RegPorNf (nHandle, cAlias, "C141", cRelac, (cAlias)->TRB_ITEM)
						//
						(cAlias)->(DbSkip ())
					EndDo
				EndIf
				//
				RegPorNf (nHandle, cAlias, "C160", cRelac)
				RegPorNf (nHandle, cAlias, "C165", cRelac)
				//
				cChave	:=	"C170"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC
						GravaLinha (nHandle, cAlias)
						//
						RegPorNf (nHandle, cAlias, "C171", cRelac, (cAlias)->TRB_ITEM)
						RegPorNf (nHandle, cAlias, "C172", cRelac, (cAlias)->TRB_ITEM)
						RegPorNf (nHandle, cAlias, "C173", cRelac, (cAlias)->TRB_ITEM)
						RegPorNf (nHandle, cAlias, "C174", cRelac, (cAlias)->TRB_ITEM)
						RegPorNf (nHandle, cAlias, "C175", cRelac, (cAlias)->TRB_ITEM)
						RegPorNf (nHandle, cAlias, "C176", cRelac, (cAlias)->TRB_ITEM)
						RegPorNf (nHandle, cAlias, "C177", cRelac, (cAlias)->TRB_ITEM)
						RegPorNf (nHandle, cAlias, "C178", cRelac, (cAlias)->TRB_ITEM)
						RegPorNf (nHandle, cAlias, "C179", cRelac, (cAlias)->TRB_ITEM)
						//
						(cAlias)->(DbSkip ())
					EndDo
				EndIf
				//
				RegPorNf (nHandle, cAlias, "C190", cRelac)
				//
				cChave	:=	"C195"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC
						GravaLinha (nHandle, cAlias)
						RegPorNf (nHandle, cAlias, "C197", cRelac, (cAlias)->TRB_ITEM)
						(cAlias)->(DbSkip ())
					EndDo
				EndIf
				//
			ElseIf ("C300"$(cAlias)->TRB_TPREG)
				cChave	:=	"C300"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC
						GravaLinha (nHandle, cAlias)
						RegPorNf (nHandle, cAlias, "C310", cRelac)
						(cAlias)->(DbSkip ())
					EndDo
				EndIf
				//
				cChave	:=	"C320"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC
						GravaLinha (nHandle, cAlias)
						RegPorNf (nHandle, cAlias, "C321", cRelac, (cAlias)->TRB_ITEM)
						(cAlias)->(DbSkip ())
					EndDo
				EndIf
			ElseIf ("C350"$(cAlias)->TRB_TPREG)
				GravaLinha (nHandle, cAlias)
				RegPorNf (nHandle, cAlias, "C370", cRelac)
				RegPorNf (nHandle, cAlias, "C390", cRelac)
				
			ElseIf ("C400"$(cAlias)->TRB_TPREG)
				GravaLinha (nHandle, cAlias)
				cChave := "C405"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC
						aAreaC4 := (cAlias)->(GetArea ())
						GravaLinha (nHandle, cAlias)
						cRelacIt := (cAlias)->TRB_ITEM
						RegPorNf (nHandle, cAlias, "C410", cRelac, cRelacIt)
						cChave2 := "C420"+cRelac+Substr(cRelacIt,1,8)
						If ((cAlias)->(DbSeek (cChave2,.T.)))
							Do While !(cAlias)->(Eof ()) .And. cChave2==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC+Substr((cAlias)->TRB_ITEM,1,8)
								GravaLinha (nHandle, cAlias)
								cRelac2 := SubStr((cAlias)->TRB_CONT,7,250)
								cRelac2 := SubStr(cRelac2,1,AT("|",cRelac2)-1)
								RegPorNf (nHandle, cAlias, "C425", cRelac, (cAlias)->TRB_ITEM)
								(cAlias)->(DbSkip ())
							EndDo
						EndIf
						//
						cChave3	:=	"C460"+cRelac+Substr(cRelacIt,1,8)
						If ((cAlias)->(DbSeek (cChave3,.T.)))
							Do While !(cAlias)->(Eof ()) .And. cChave3==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC+Substr((cAlias)->TRB_ITEM,1,8)
								GravaLinha (nHandle, cAlias)
								RegPorNf (nHandle, cAlias, "C470", cRelac, (cAlias)->TRB_ITEM)
								(cAlias)->(DbSkip ())
							EndDo
						EndIf
						//
						RegPorNf (nHandle, cAlias, "C490", cRelac, cRelacIt)
						RestArea (aAreaC4)
						(cAlias)->(DbSkip ())
					EndDo
				EndIf
				
			ElseIf ("C500"$(cAlias)->TRB_TPREG)
				GravaLinha (nHandle, cAlias)
				//
				RegPorNf (nHandle, cAlias, "C510", cRelac)
				//
				RegPorNf (nHandle, cAlias, "C590", cRelac)
				
			ElseIf ("C600"$(cAlias)->TRB_TPREG)
				cChave	:=	"C600"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC
						GravaLinha (nHandle, cAlias)
						//
						RegPorNf (nHandle, cAlias, "C601", cRelac, (cAlias)->TRB_ITEM)
						RegPorNf (nHandle, cAlias, "C610", cRelac, (cAlias)->TRB_ITEM)
						RegPorNf (nHandle, cAlias, "C690", cRelac, (cAlias)->TRB_ITEM)
						//
						(cAlias)->(DbSkip ())
					EndDo
				EndIf
				
			ElseIf ("C700"$(cAlias)->TRB_TPREG)
				GravaLinha (nHandle, cAlias)
				//
				cChave	:=	"C790"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC
						GravaLinha (nHandle, cAlias)
						RegPorNf (nHandle, cAlias, "C791", cRelac, (cAlias)->TRB_ITEM)
						(cAlias)->(DbSkip ())
					EndDo
				EndIf
			
			ElseIf ("D100"$(cAlias)->TRB_TPREG)
				GravaLinha (nHandle, cAlias)
				//
				RegPorNf (nHandle, cAlias, "D110", cRelac)
				RegPorNf (nHandle, cAlias, "D120", cRelac)
				RegPorNf (nHandle, cAlias, "D130", cRelac)
				RegPorNf (nHandle, cAlias, "D140", cRelac)
				RegPorNf (nHandle, cAlias, "D150", cRelac)
				//
				cChave	:=	"D160"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC
						GravaLinha (nHandle, cAlias)
						//
						RegPorNf (nHandle, cAlias, "D161", cRelac, (cAlias)->TRB_ITEM)
						RegPorNf (nHandle, cAlias, "D162", cRelac, (cAlias)->TRB_ITEM)
						//
						(cAlias)->(DbSkip ())
					EndDo
				EndIf
				//
				RegPorNf (nHandle, cAlias, "D170", cRelac, (cAlias)->TRB_ITEM)
				RegPorNf (nHandle, cAlias, "D180", cRelac, (cAlias)->TRB_ITEM)
				RegPorNf (nHandle, cAlias, "D190", cRelac, (cAlias)->TRB_ITEM)

			ElseIf ("D300"$(cAlias)->TRB_TPREG)
				GravaLinha (nHandle, cAlias)
				//
				RegPorNf (nHandle, cAlias, "D301", cRelac,)
				RegPorNf (nHandle, cAlias, "D310", cRelac,)
				RegPorNf (nHandle, cAlias, "D390", cRelac,)
				
			ElseIf ("D350"$(cAlias)->TRB_TPREG)
				GravaLinha (nHandle, cAlias)
				//
				cChave	:=	"D355"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC
						GravaLinha (nHandle, cAlias)
						//
						RegPorNf (nHandle, cAlias, "D360", cRelac, (cAlias)->TRB_ITEM)
						//
						cChave	:=	"D365"+cRelac
						If ((cAlias)->(DbSeek (cChave)))
							Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC
								GravaLinha (nHandle, cAlias)
								//
								RegPorNf (nHandle, cAlias, "D370", cRelac, (cAlias)->TRB_ITEM)
								//
								(cAlias)->(DbSkip ())
							EndDo
						EndIf
						//
						RegPorNf (nHandle, cAlias, "D390", cRelac)
						//
						(cAlias)->(DbSkip ())
					EndDo
				EndIf
			
			ElseIf ("D400"$(cAlias)->TRB_TPREG)
				GravaLinha (nHandle, cAlias)
				//
				cChave	:=	"D410"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC
						GravaLinha (nHandle, cAlias)
						//
						RegPorNf (nHandle, cAlias, "D411", cRelac, (cAlias)->TRB_ITEM)
						(cAlias)->(DbSkip ())
					EndDo
					RegPorNf (nHandle, cAlias, "D420", cRelac, (cAlias)->TRB_ITEM)
				EndIf
							
			ElseIf ("D500"$(cAlias)->TRB_TPREG)
				GravaLinha (nHandle, cAlias)
				//
				RegPorNf (nHandle, cAlias, "D510", cRelac)
				RegPorNf (nHandle, cAlias, "D530", cRelac)
				RegPorNf (nHandle, cAlias, "D590", cRelac)
				
			ElseIf ("D600"$(cAlias)->TRB_TPREG)
				GravaLinha (nHandle, cAlias)
				//
				RegPorNf (nHandle, cAlias, "D610", cRelac)
				RegPorNf (nHandle, cAlias, "D690", cRelac)
				
			ElseIf ("D695"$(cAlias)->TRB_TPREG)
				GravaLinha (nHandle, cAlias)
				//
				cChave	:=	"D696"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC
						GravaLinha (nHandle, cAlias)
						//
						RegPorNf (nHandle, cAlias, "D697", cRelac, (cAlias)->TRB_ITEM)
						//
						(cAlias)->(DbSkip ())
					EndDo
				EndIf
				
			ElseIf ("E100"$(cAlias)->TRB_TPREG)
				GravaLinha (nHandle, cAlias)
				//
				cChave	:=	"E110"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					GravaLinha (nHandle, cAlias)
				EndIf

				cChave	:=	"E111"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC
						GravaLinha (nHandle, cAlias)

						RegPorNf (nHandle, cAlias, "E112", cRelac, (cAlias)->TRB_ITEM)

						RegPorNf (nHandle, cAlias, "E113", cRelac, (cAlias)->TRB_ITEM)
						//
						(cAlias)->(DbSkip ())
					EndDo
				EndIf
				//
				RegPorNf (nHandle, cAlias, "E115", cRelac,)
				RegPorNf (nHandle, cAlias, "E116", cRelac,)
				
			ElseIf ("E200"$(cAlias)->TRB_TPREG)
				GravaLinha (nHandle, cAlias)
				//
				cChave	:=	"E210"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					GravaLinha (nHandle, cAlias)
				EndIf
				If ((cAlias)->(DbSeek ("E220"+cRelac)))
					GravaLinha (nHandle, cAlias)
					RegPorNf (nHandle, cAlias, "E230", cRelac, (cAlias)->TRB_ITEM)
					RegPorNf (nHandle, cAlias, "E240", cRelac, (cAlias)->TRB_ITEM)
				EndIf
				//
				RegPorNf (nHandle, cAlias, "E250", cRelac)
				
			ElseIf ("E500"$(cAlias)->TRB_TPREG)
				GravaLinha (nHandle, cAlias)
				RegPorNf (nHandle, cAlias, "E510", cRelac,)
				//
				cChave	:=	"E520"+cRelac
				If ((cAlias)->(DbSeek (cChave)))
					GravaLinha (nHandle, cAlias)
					RegPorNf (nHandle, cAlias, "E530", cRelac,)
				EndIf
			
			ElseIf ("H005"$(cAlias)->TRB_TPREG)
					GravaLinha (nHandle, cAlias)
					RegPorNf (nHandle, cAlias, "H010", cRelac, (cAlias)->TRB_ITEM)
			
			ElseIf ( "1" $ Substr((cAlias)->TRB_TPREG,1,1))
				lGravaReg1 := .T.
				
			ElseIf ( "9" $ Substr((cAlias)->TRB_TPREG,1,1))
				lGravaReg9 := .T.
			
			Else
				GravaLinha (nHandle, cAlias)
			
			EndIf
			RestArea (aArea)
		EndIf
		//
		(cAlias)->(DbSkip ())
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pela ordem definida no layout, os registros comecando com "1" e "9" devem ser  ³
	//³impressos no final do arquivo magnetico                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lGravaReg1
		(cAlias)->(DbSeek("1"))
		Do While !(cAlias)->(Eof ()) .And. Substr((cAlias)->TRB_TPREG,1,1) == "1"
			
			If (Empty ((cAlias)->TRB_FLAG))
				//
				cRelac	:=	(cAlias)->TRB_RELAC
				aArea	:=	(cAlias)->(GetArea ())
				
				If ("1100"$(cAlias)->TRB_TPREG)
						GravaLinha (nHandle, cAlias)
						RegPorNf (nHandle, cAlias, "1105", cRelac,)
						RegPorNf (nHandle, cAlias, "1110", cRelac,)
				
				ElseIf ("1200"$(cAlias)->TRB_TPREG)
						GravaLinha (nHandle, cAlias)
						RegPorNf (nHandle, cAlias, "1210", cRelac,)
				
				ElseIf ("1300"$(cAlias)->TRB_TPREG)
						GravaLinha (nHandle, cAlias)
						RegPorNf (nHandle, cAlias, "1310", cRelac,)
						RegPorNf (nHandle, cAlias, "1320", cRelac,)
				
				Else
					GravaLinha (nHandle, cAlias)
				
				EndIf
			
			EndIf
			
			(cAlias)->(DbSkip ())
		EndDo
	EndIf
	If lGravaReg9
		(cAlias)->(DbSeek("9"))
		Do While !(cAlias)->(Eof ()) .And. Substr((cAlias)->TRB_TPREG,1,1) == "9"
			GravaLinha (nHandle, cAlias)
			(cAlias)->(DbSkip ())
		EndDo
	EndIf
	//
	If (nHandle>=0)
		FClose (nHandle)
	Endif
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |RegPorNf  ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³   GRAVACAO DE UM REGISTRO RELACIONADO COM SEU SUPERIOR     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Posiciono no registro com a chave passada como parametro e  ³±±
±±³          ³ gero o TXT na funcao Gravalinha                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet -> .T.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|nHandle -> Handle do arquivo txt aberto.                    ³±±
±±³          |cAlias -> Alias do TRB criado atraves da funcao principal.  ³±±
±±³          |cTpReg -> Tipo de registro que compoe a chave de pesquisa.  ³±±
±±³          |cRelac -> Relacionamento do registro que compoe a chave de  ³±±
±±³          | pesquisa                                                   ³±±
±±³          |nItem -> Item por relacionamento.                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegPorNf (nHandle, cAlias, cTpReg, cRelac, cItem)
	Local	lRet	:=	.T.
	Local	cChave	:=	cTpReg+cRelac
	Local	aArea	:=	(cAlias)->(GetArea ())
	//
	DEFAULT cItem	:=	""
	//
	If !Empty(cItem)
		cChave	+=	cItem
	EndIf
	//
	If ((cAlias)->(DbSeek (cChave)))
		Do While !(cAlias)->(Eof ()) .And. cChave==(cAlias)->TRB_TPREG+(cAlias)->TRB_RELAC+Iif(!Empty(cItem),(cAlias)->TRB_ITEM,"")
			GravaLinha (nHandle, cAlias)
			//
			(cAlias)->(DbSkip ())
		EndDo
	EndIf
	//
	RestArea (aArea)
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |GravaLinha³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³      GRAVACAO DE UM REGISTRO E MARCA COMO GRAVADO          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Gravo o registro posicionado do TRB e marco ele como ja gra-³±±
±±³          ³ vado evitanto duplicidade.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet -> .T.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|nHandle -> Handle do arquivo txt aberto.                    ³±±
±±³          |cAlias -> Alias do TRB criado atraves da funcao principal.  ³±±
±±³          |cTpReg -> Tipo de registro que compoe a chave de pesquisa.  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GravaLinha (nHandle, cAlias)	
	Local	cConteudo := AllTrim ((cAlias)->TRB_CONT)+Chr (13)+Chr (10)	//+"**"+(cAlias)->TRB_RELAC+"**"
	//
	FWrite (nHandle, cConteudo, Len (cConteudo))
	//
	RecLock (cAlias, .F.)
		(cAlias)->TRB_FLAG	:=	"*"
	MsUnLock ()
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |GrvIndMov ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³          GRAVACAO DOS INDICADORES DE MOVIMENTO             ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Gravo os indicadores de movimento para todos os registros   ³±±
±±³          ³ a serem gerados.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet -> .T.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cAlias -> Alias do TRB criado atraves da funcao principal.  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GrvIndMov (cAlias)
	Local	lRet		:=	.T.
	Local	nQtd0990	:=	0
	Local	nQtdA990	:=	0
	Local	nQtdB990	:=	0
	Local	nQtdC990	:=	0
	Local	nQtdD990	:=	0
	Local	nQtdE990	:=	0
	Local	nQtdH990	:=	0
	Local	nQtdI990	:=	0
	Local	nQtdJ990	:=	0
	Local	nQtdK990	:=	0
	Local	nQtdL990	:=	0
	Local	nQtdZ990	:=	0
	Local	nQtd1990	:=	0
	Local 	nQtd9990	:=	0
	Local	nPos		:=	0
	Local	aReg9900	:=	{}
	//
	DbSelectArea (cAlias) 
	(cAlias)->(DbSetOrder (1))
	(cAlias)->(DbGoTop ())
	//
	Do While !(cAlias)->(Eof ())
		
		If (nPos := aScan (aReg9900, {|aX| aX[2]==(cAlias)->TRB_TPREG}))==0
			aAdd (aReg9900, {"9900",(cAlias)->TRB_TPREG,"1"})
		Else
			aReg9900[nPos][3] := Alltrim(STR( Val( aReg9900[nPos][3] )+1))
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³REGISTROS - 0³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (Left ((cAlias)->TRB_TPREG, 1)$"0")
			nQtd0990++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³REGISTROS - A³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (Left ((cAlias)->TRB_TPREG, 1)$"A")
			nQtdA990++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³REGISTROS - B³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (Left ((cAlias)->TRB_TPREG, 1)$"B")
			nQtdB990++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³REGISTROS - C³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (Left ((cAlias)->TRB_TPREG, 1)$"C")
			nQtdC990++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³REGISTROS - D³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (Left ((cAlias)->TRB_TPREG, 1)$"D")
			nQtdD990++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³REGISTROS - E³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (Left ((cAlias)->TRB_TPREG, 1)$"E")
			nQtdE990++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³REGISTROS - H³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (Left ((cAlias)->TRB_TPREG, 1)$"H")
			nQtdH990++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³REGISTROS - I³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (Left ((cAlias)->TRB_TPREG, 1)$"I")
			nQtdI990++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³REGISTROS - J³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (Left ((cAlias)->TRB_TPREG, 1)$"J")
			nQtdJ990++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³REGISTROS - K³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (Left ((cAlias)->TRB_TPREG, 1)$"K")
			nQtdK990++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³REGISTROS - L³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (Left ((cAlias)->TRB_TPREG, 1)$"L")
			nQtdL990++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³REGISTROS - Z³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (Left ((cAlias)->TRB_TPREG, 1)$"Z")
			nQtdZ990++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³REGISTROS - 1³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (Left ((cAlias)->TRB_TPREG, 1)$"1")
			nQtd1990++
		EndIf
		//
		(cAlias)->(DbSkip ())
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao do indicador de movimento do bloco 0.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BlAbEnc ("A", cAlias, "0001", Iif (nQtd0990>0, "0", "1"),)
	BlAbEnc ("E", cAlias, "0990",, nQtd0990)
	aAdd (aReg9900, {"9900","0001","1"})
	aAdd (aReg9900, {"9900","0990","1"})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao do indicador de movimento do bloco C.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BlAbEnc ("A", cAlias, "C001", Iif (nQtdC990>0, "0", "1"),)
	BlAbEnc ("E", cAlias, "C990",, nQtdC990)
	aAdd (aReg9900, {"9900","C001","1"})
	aAdd (aReg9900, {"9900","C990","1"})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao do indicador de movimento do bloco D.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BlAbEnc ("A", cAlias, "D001", Iif (nQtdD990>0, "0", "1"),)
	BlAbEnc ("E", cAlias, "D990",, nQtdD990)
	aAdd (aReg9900, {"9900","D001","1"})
	aAdd (aReg9900, {"9900","D990","1"})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao do indicador de movimento do bloco E.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BlAbEnc ("A", cAlias, "E001", Iif (nQtdE990>0, "0", "1"),)
	BlAbEnc ("E", cAlias, "E990",, nQtdE990)
	aAdd (aReg9900, {"9900","E001","1"})
	aAdd (aReg9900, {"9900","E990","1"})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao do indicador de movimento do bloco H.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BlAbEnc ("A", cAlias, "H001", Iif (nQtdH990>0, "0", "1"),)
	BlAbEnc ("E", cAlias, "H990",, nQtdH990)
	aAdd (aReg9900, {"9900","H001","1"})
	aAdd (aReg9900, {"9900","H990","1"})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao do indicador de movimento do bloco 1.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BlAbEnc ("A", cAlias, "1001", Iif (nQtd1990>0, "0", "1"),)
	BlAbEnc ("E", cAlias, "1990",, nQtd1990)
	aAdd (aReg9900, {"9900","1001","1"})
	aAdd (aReg9900, {"9900","1990","1"})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Outros registros que devem ser totalizados       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	aAdd (aReg9900, {"9900","9001","1"})
	aAdd (aReg9900, {"9900","9990","1"})
	aAdd (aReg9900, {"9900","9999","1"})
	aAdd (aReg9900, {"9900","9900",STR(len(aReg9900)+1)})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao do bloco 9 (Totalizacao dos registros)  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Reg9900 (cAlias, aReg9900)
	nQtd9990 := len(aReg9900) + 1
	BlAbEnc ("A", cAlias, "9001", Iif (nQtd9990>0, "0", "1"),)
	BlAbEnc ("E", cAlias, "9990",, nQtd9990)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao do registro 9999 (Encerramento do arquivo) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Reg9999 (cAlias)

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |ApuraICMS ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Abre os arquivos de apuracao ICMS e ICMS ST                 ³±±
±±³          ³Gravacao dos registros E100, E111, E112, E115, E116         ³±±
±±³          ³E200, E220, E230, E250                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(um por periodo)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cAlias -> Alias do TRB que devera conter as informacoes do  ³±±
±±³          ³ meio-magnetico.                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ApuraICMS (cAlias, aApurIC, aApurST, aRegE116, aRegE250, aReg0460)
Local	lRet		:=	.T.
Local	nPos		:=	0
Local	cAliasApur	:=	""
Local	cAliasAjAp	:=	""
Local	cAliasInfAd	:=	""
Local	cAliasGnre	:=	""
Local	cApurId		:=	""
Local	cAjustID	:=	""
Local	cReflex		:=	""
Local	cDescr 		:=	""
Local	cCodIt 		:=	""
Local	aRegE100	:=	{}
Local	aRegE111	:=	{}
Local	aRegE112	:=	{}
Local	aRegE113	:=	{}
Local	aRegE115	:=	{}
Local	aRegE200	:=	{}
Local	aRegE220	:=	{}
Local	aRegE230	:=	{}
Local	aRegE240	:=	{}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtra apuracoes da entidade                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAliasApur := GetNextAlias()
BeginSql Alias cAliasApur

	COLUMN DTINI AS DATE
	COLUMN DTFIM AS DATE
	SELECT	SPD44.APID, SPD44.TPIMP, SPD44.UFST, SPD44.DTINI, SPD44.DTFIM,
			SPD45.SCRDANT, SPD45.VEXTRA, SPD45.VSTDEV, SPD45.VSTRES
	FROM 	(
			SELECT * FROM SPED045
   			WHERE SPED045.ID_ENT = %Exp:cIdEnt%
   			And SPED045.%notdel%
			) SPD45
	JOIN	(
				SELECT * FROM SPED044
				WHERE SPED044.DTINI >= %Exp:dDataIni%
				And SPED044.DTFIM <= %Exp:dDataFim%
				And SPED044.ID_ENT = %Exp:cIdEnt%
				And SPED044.%notdel%
				) SPD44	ON	SPD44.ID_ENT = SPD45.ID_ENT
								And SPD44.APID = SPD45.APID

	ORDER BY SPD44.DTINI

EndSql

DbSelectArea (cAliasApur)
Do While !(cAliasApur)->(Eof ())

	cApurId 	:= Alltrim((cAliasApur)->APID)
	aRegE100	:=	{}
	aRegE111	:=	{}
	aRegE112	:=	{}
	aRegE115	:=	{}
	aRegE200	:=	{}
	aRegE220	:=	{}
	aRegE230	:=	{}
	
	If (cAliasApur)->TPIMP == "01"
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Array para calculo da apuracao do ICMS ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aApurIC,{cApurId,;					//01 - ID da apuracao (para identificacao nos registros dependentes)
					(cAliasApur)->DTINI,;		//02 - Data Inicial da apuracao (para identificacao dos documentos compreendidos)
					(cAliasApur)->DTFIM,;		//03 - Data Final da apuracao (para identificacao dos documentos compreendidos)
					0,;							//04 - 02.VL_TOT_DEBITOS
					0,;							//05 - 03.VL_AJ_DEBITO
					0,;							//06 - 04.VL_TOT_AJ_DEBITO
					0,;							//07 - 05.VL_ESTORNOS_CRED
					0,;							//08 - 06.VL_TOT_CREDITOS
					0,;							//09 - 07.VL_AJ_CREDITOS
					0,;							//10 - 08.VL_TOT_AJ_CREDITOS
					0,;							//11 - 09.VL_ESTORNOS_DEB
					(cAliasApur)->SCRDANT,;		//12 - 10.VL_SLD_CREDOR_ANT
					0,;							//13 - 11.VL_SLD_APURADO
					0,;							//14 - 12.VL_TOT_DED
					0,;							//15 - 13.VL_ICMS_RECOLHER
					0,;							//16 - 14.VL_SLD_CREDOR_TRANSPORTAR
					(cAliasApur)->VEXTRA})		//17 - 15.DEB_ESP
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Filtra ajustes da apuracao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cAliasAjAp := GetNextAlias()
		BeginSql Alias cAliasAjAp
		
			SELECT * FROM SPED046A
			WHERE SPED046A.ID_ENT = %Exp:cIdEnt%
			And SPED046A.APID = %Exp:cApurId%
			And SPED046A.%notdel%
			
			ORDER BY SPED046A.AJUSTID

/* comentado para nao obrigar a existencia do cadastro do ajuste de apuraca (SPED046)
			SELECT	SPD46A.APID, SPD46A.AJUSTID, SPD46A.CODAJ, SPD46A.DESCAJ, SPD46A.VLRAJ,
					SPD46.CODOBS, SPD46.NUMDA, SPD46.NUMPROC, SPD46.INDPROC, SPD46.DESPROC
			FROM 	(
					SELECT * FROM SPED046
					WHERE SPED046.ID_ENT = %Exp:cIdEnt%
					And SPED046.%notdel%
					) SPD46
			JOIN	(
						SELECT * FROM SPED046A
						WHERE SPED046A.ID_ENT = %Exp:cIdEnt%
						And SPED046A.APID = %Exp:cApurId%
						And SPED046A.%notdel%
						) SPD46A	ON	SPD46A.ID_ENT = SPD46.ID_ENT
										And SPD46.AJUSTID = SPD46A.AJUSTID
			
			ORDER BY SPD46A.APID, SPD46A.AJUSTID
*/
		
		EndSql
		
		cAjustID := ""
		
		DbSelectArea (cAliasAjAp)
		Do While !(cAliasAjAp)->(Eof ())
			
			If SPED046->(dbSeek ((cAliasAjAp)->ID_ENT+(cAliasAjAp)->APID+(cAliasAjAp)->AJUSTID))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Registro E112 - Info. Complementares dos Ajustes da apuracao do ICMS ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				aRegE112 := {}
				aAdd(aRegE112, {})	
				nPos	:=	Len (aRegE112)
				aAdd (aRegE112[nPos], "E112")						//01 - REG
				aAdd (aRegE112[nPos], SPED046->NUMDA)				//02 - NUM_DA
				aAdd (aRegE112[nPos], SPED046->NUMPROC)				//03 - NUM_PROC
				aAdd (aRegE112[nPos], SPED046->INDPROC)				//04 - IND_PROC
				aAdd (aRegE112[nPos], SPED046->DESPROC)				//05 - PROC
				cDescr := ""
				If !Empty(SPED046->CODOBS) .And. (SPED007->(dbSeek(cIdEnt+SPED046->CODOBS)))
					cDescr := SPED007->DESCR
				EndIf
				aAdd (aRegE112[nPos], cDescr)						//06 - TXT_COMPL
				
				GrvRegTrb (cAlias,cApurId,aRegE112,Alltrim((cAliasAjAp)->AJUSTID))
				
			EndIf
			
			If SPED046B->(dbSeek ((cAliasAjAp)->ID_ENT+(cAliasAjAp)->APID+(cAliasAjAp)->AJUSTID))
				
				While !SPED046B->(EOF()) .And. (cAliasAjAp)->ID_ENT == SPED046B->ID_ENT .And.;
				(cAliasAjAp)->APID == SPED046B->APID .And. (cAliasAjAp)->AJUSTID == SPED046B->AJUSTID
				
					If SPED008->(dbSeek (SPED046B->ID_ENT+SPED046B->NFID))
			   			
						cCodIt := ""
						If SPED008A->(dbSeek (SPED046B->ID_ENT+SPED046B->NFID+SPED046B->NUMITE))
							cCodIt := SPED008A->CODITE
						EndIf
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Registro E113 - Info. Complementares dos Ajustes da apuracao do ICMS ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aRegE113 := {}
						aAdd(aRegE113, {})
						nPos	:=	Len (aRegE113)
						aAdd (aRegE113[nPos], "E113")						//01 - REG
						aAdd (aRegE113[nPos], SPED008->IDPART)	   			//02 - COD_PART
						aAdd (aRegE113[nPos], SPED008->MODELO)				//03 - COD_MOD
						aAdd (aRegE113[nPos], SPED008->SERIE)				//04 - SER
						aAdd (aRegE113[nPos], SPED008->SUBSER)				//05 - SUB
						aAdd (aRegE113[nPos], SPED008->NUMERO)				//06 - NUM_DOC
						aAdd (aRegE113[nPos], SPED008->DTEMIS)				//07 - DT_DOC
						aAdd (aRegE113[nPos], cCodIt)						//08 - COD_ITEM
						aAdd (aRegE113[nPos], SPED046B->VLRAJ)				//09 - VL_AJ_ITEM
						
						GrvRegTrb (cAlias,cApurId,aRegE113,Alltrim((cAliasAjAp)->AJUSTID))
					EndIf
					
					SPED046B->(dbSkip())

				EndDo
				
			EndIf
			
			If cAjustID <> (cAliasAjAp)->AJUSTID
				
				cAjustID := (cAliasAjAp)->AJUSTID
			
				cReflex := SubStr((cAliasAjAp)->CODAJ,4,1)
				nPos	:= len(aApurIC)
				
				If cReflex == "0"
					aApurIC[nPos][6] += (cAliasAjAp)->VLRAJ
				ElseIf cReflex == "1"
					aApurIC[nPos][7] += (cAliasAjAp)->VLRAJ
				ElseIf cReflex == "2"
					aApurIC[nPos][10] += (cAliasAjAp)->VLRAJ
				ElseIf cReflex == "3"
					aApurIC[nPos][11] += (cAliasAjAp)->VLRAJ
				ElseIf cReflex == "4"
					aApurIC[nPos][14] += (cAliasAjAp)->VLRAJ
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Registro E111 - Ajustes da apuracao do ICMS ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aRegE111 := {}
				aAdd(aRegE111, {})
				nPos	:=	Len (aRegE111)
				aAdd (aRegE111[nPos], "E111")						//01 - REG
				aAdd (aRegE111[nPos], (cAliasAjAp)->CODAJ)			//02 - COD_AJ_APUR
				aAdd (aRegE111[nPos], (cAliasAjAp)->DESCAJ)		//02 - DESCR_COMPL_AJ
				aAdd (aRegE111[nPos], (cAliasAjAp)->VLRAJ)			//02 - VL_AJ_APUR
				
				GrvRegTrb (cAlias,cApurId,aRegE111,Alltrim((cAliasAjAp)->AJUSTID))

			EndIf
			
			(cAliasAjAp)->(DbSkip())
			
		EndDo
		
		(cAliasAjAp)->(DbCloseArea ())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Filtra informacoes adicionais da apuracao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cAliasInfAd := GetNextAlias()
		BeginSql Alias cAliasInfAd

			SELECT	SPED047.CODIGO, SPED047.VLR, SPED047.DESCR
			FROM 	SPED047
			WHERE	SPED047.ID_ENT = %Exp:cIdEnt% And SPED047.APID = %Exp:cApurId% And %notdel%
			ORDER BY SPED047.CODIGO
		
		EndSql
		
		DbSelectArea (cAliasInfAd)
		Do While !(cAliasInfAd)->(Eof ())
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Registro E115 - Informacoes adicionais da apuracao do ICMS ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd(aRegE115, {})	
			nPos	:=	Len (aRegE115)
			aAdd (aRegE115[nPos], "E115")						//01 - REG
			aAdd (aRegE115[nPos], (cAliasInfAd)->CODIGO)		//02 - COD_INF_ADIC
			aAdd (aRegE115[nPos], (cAliasInfAd)->VLR)			//03 - VLR_INF_ADIC
			aAdd (aRegE115[nPos], (cAliasInfAd)->DESCR)		//04 - DESCR_COMPL_AJ

			(cAliasInfAd)->(DbSkip())

		EndDo
		
		(cAliasInfAd)->(DbCloseArea ())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Filtra GNRE's da apuracao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cAliasGnre := GetNextAlias()
		BeginSql Alias cAliasGnre
		
            COLUMN DTVECT AS DATE
			SELECT	SPED047A.CODIGO, SPED047A.VLR, SPED047A.DTVECT, SPED047A.CODREC, SPED047A.NUMPROC, 
					SPED047A.INDPROC, SPED047A.DESPROC, SPED047A.TXTCOMPL
			FROM 	SPED047A
			WHERE	SPED047A.ID_ENT = %Exp:cIdEnt% And SPED047A.APID = %Exp:cApurId% And %notdel%
			ORDER BY SPED047A.CODIGO
		
		EndSql
		
		DbSelectArea (cAliasGnre)
		Do While !(cAliasGnre)->(Eof ())
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Registro E116 - Obrigacos do ICMS a Recolher - Operacoes Proprias ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd(aRegE116, {})	
			nPos	:=	Len (aRegE116)
			aAdd (aRegE116[nPos], cApurId)						//01 - REG
			aAdd (aRegE116[nPos], (cAliasGnre)->CODIGO)		//02 - COD_OR
			aAdd (aRegE116[nPos], (cAliasGnre)->VLR)			//03 - VLR_OR
			aAdd (aRegE116[nPos], (cAliasGnre)->DTVECT)		//04 - DT_VCTO
			aAdd (aRegE116[nPos], (cAliasGnre)->CODREC)		//05 - COD_REC
			aAdd (aRegE116[nPos], (cAliasGnre)->NUMPROC)		//06 - NUM_PROC
			aAdd (aRegE116[nPos], (cAliasGnre)->INDPROC)		//07 - IND_PROC
			aAdd (aRegE116[nPos], (cAliasGnre)->DESPROC)		//08 - PROC
			aAdd (aRegE116[nPos], (cAliasGnre)->TXTCOMPL)		//09 - TXT_COMPL

			(cAliasGnre)->(DbSkip())

		EndDo
		
		(cAliasGnre)->(DbCloseArea ())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Registro E100 - Periodo da apuracao do ICMS ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd (aRegE100, {})
		nPos	:=	Len (aRegE100)
		aAdd (aRegE100[nPos], "E100")							//01 - REG
		aAdd (aRegE100[nPos], (cAliasApur)->DTINI)				//02 - DT_INI
		aAdd (aRegE100[nPos], (cAliasApur)->DTFIM)				//03 - DT_FIN
		//
		GrvRegTrb (cAlias,cApurId,aRegE100)
		GrvRegTrb (cAlias,cApurId,aRegE115)
	
	ElseIf !Empty((cAliasApur)->UFST)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Array para calculo da apuracao do ICMS-ST ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aApurST,{cApurId,;					//01 - ID da apuracao (para identificacao nos registros dependentes)
					(cAliasApur)->DTINI,;		//02 - Data Inicial da apuracao (para identificacao dos documentos compreendidos)
					(cAliasApur)->DTFIM,;		//03 - Data Final da apuracao (para identificacao dos documentos compreendidos)
					(cAliasApur)->UFST,;		//04 - UF (para identificacao dos documentos relacionados)
					0,;							//05 - IND_MOV_ST
					(cAliasApur)->SCRDANT,;		//06 - VL_SLD_CREDOR_ANT
					(cAliasApur)->VSTDEV,;		//07 - VL_DEVOL_ST
					(cAliasApur)->VSTRES,;		//08 - VL_RESSARC_ST
					0,;							//09 - VL_OUT_CRED_ST
					0,;							//10 - VL_AJ_CREDITOS_ST
					0,;							//11 - VL_RETENCAO_ST
					0,;							//12 - VL_OUT_DEB_ST
					0,;							//13 - VL_AJ_DEBITOS_ST
					0,;							//16 - VL_SLD_DEV_ANT_ST
					0,;							//15 - VL_DEDUCOES_ST
					0,;							//16 - VL_ICMS_RECOL_ST
					0,;							//17 - VL_SLD_CRED_ST_TRANSPORTAR
					(cAliasApur)->VEXTRA})		//18 - DEB_ESP_ST
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Filtra ajustes da apuracao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cAliasAjAp := GetNextAlias()
		BeginSql Alias cAliasAjAp
		
			SELECT * FROM SPED046A
			WHERE SPED046A.ID_ENT = %Exp:cIdEnt%
			And SPED046A.APID = %Exp:cApurId%
			And SPED046A.%notdel%

/* comentado para nao obrigar a existencia do cadastro do ajuste de apuraca (SPED046)
			SELECT	SPD46A.APID, SPD46A.AJUSTID, SPD46A.CODAJ, SPD46A.DESCAJ, SPD46A.VLRAJ,
					SPD46.CODOBS, SPD46.NUMDA, SPD46.NUMPROC, SPD46.INDPROC, SPD46.DESPROC
			FROM 	(
					SELECT * FROM SPED046
					WHERE SPED046.ID_ENT = %Exp:cIdEnt%
					And SPED046.%notdel%
					) SPD46
			JOIN	(
						SELECT * FROM SPED046A
						WHERE SPED046A.ID_ENT = %Exp:cIdEnt%
						And SPED046A.APID = %Exp:cApurId%
						And SPED046A.%notdel%
						) SPD46A	ON	SPD46A.ID_ENT = SPD46.ID_ENT
										And SPD46.AJUSTID = SPD46A.AJUSTID
			
			ORDER BY SPD46A.APID, SPD46A.AJUSTID
*/
		
		EndSql
		
		cAjustID := ""
		
		DbSelectArea (cAliasAjAp)
		Do While !(cAliasAjAp)->(Eof ())
			
			If SPED046->(dbSeek ((cAliasAjAp)->ID_ENT+(cAliasAjAp)->APID+(cAliasAjAp)->AJUSTID))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Registro E230 - Info. Complementares dos Ajustes da apuracao do ICMS-ST ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				aRegE230 := {}
				aAdd(aRegE230, {})	
				nPos	:=	Len (aRegE230)
				aAdd (aRegE230[nPos], "E230")						//01 - REG
				aAdd (aRegE230[nPos], SPED046->NUMDA)				//02 - NUM_DA
				aAdd (aRegE230[nPos], SPED046->NUMPROC)				//03 - NUM_PROC
				aAdd (aRegE230[nPos], SPED046->INDPROC)	   			//04 - IND_PROC
				aAdd (aRegE230[nPos], SPED046->DESPROC)				//05 - PROC
				cDescr := ""
				If !Empty(SPED046->CODOBS) .And. (SPED007->(dbSeek(cIdEnt+SPED046->CODOBS)))
					cDescr := SPED007->DESCR
				EndIf
				aAdd (aRegE230[nPos], cDescr)						//06 - TXT_COMPL
				
				GrvRegTrb (cAlias,cApurId,aRegE230,Alltrim((cAliasAjAp)->AJUSTID))
				
			EndIf
			
			If SPED046B->(dbSeek ((cAliasAjAp)->ID_ENT+(cAliasAjAp)->APID+(cAliasAjAp)->AJUSTID))
				
				While !SPED046B->(EOF()) .And. (cAliasAjAp)->ID_ENT == SPED046B->ID_ENT .And.;
				(cAliasAjAp)->APID == SPED046B->APID .And. (cAliasAjAp)->AJUSTID == SPED046B->AJUSTID
				
					If SPED008->(dbSeek (SPED046B->ID_ENT+SPED046B->NFID))
			   			
						cCodIt := ""
						If SPED008A->(dbSeek (SPED046B->ID_ENT+SPED046B->NFID+SPED046B->NUMITE))
							cCodIt := SPED008A->CODITE
						EndIf
				
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Registro E240 - Info. Complementares dos Ajustes da apuracao do ICMS ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aRegE240 := {}
						aAdd(aRegE240, {})
						nPos	:=	Len (aRegE240)
						aAdd (aRegE240[nPos], "E240")						//01 - REG
						aAdd (aRegE240[nPos], SPED008->IDPART)	   			//02 - COD_PART
						aAdd (aRegE240[nPos], SPED008->MODELO)				//03 - COD_MOD
						aAdd (aRegE240[nPos], SPED008->SERIE)				//04 - SER
						aAdd (aRegE240[nPos], SPED008->SUBSER)				//05 - SUB
						aAdd (aRegE240[nPos], SPED008->NUMERO)				//06 - NUM_DOC
						aAdd (aRegE240[nPos], SPED008->DTEMIS)				//07 - DT_DOC
						aAdd (aRegE240[nPos], cCodIt)						//08 - COD_ITEM
						aAdd (aRegE240[nPos], SPED046B->VLRAJ)				//09 - VL_AJ_ITEM
						
						GrvRegTrb (cAlias,cApurId,aRegE240,Alltrim((cAliasAjAp)->AJUSTID))
				
					EndIf
					
					SPED046B->(dbSkip())
					
				EndDo
				
			EndIf

			If cAjustID <> (cAliasAjAp)->AJUSTID
				
				cAjustID := (cAliasAjAp)->AJUSTID

				cReflex := SubStr((cAliasAjAp)->CODAJ,4,1)
				nPos	:= len(aApurST)
				
				If cReflex $ "2/3"
					aApurST[nPos][9] += (cAliasAjAp)->VLRAJ
				ElseIf cReflex $ "0/1"
					aApurST[nPos][12] += (cAliasAjAp)->VLRAJ
				ElseIf cReflex == "4"
					aApurST[nPos][15] += (cAliasAjAp)->VLRAJ
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Registro E220 - Ajustes da apuracao do ICMS-ST ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aRegE220 := {}
				aAdd(aRegE220, {})	
				nPos	:=	Len (aRegE220)
				aAdd (aRegE220[nPos], "E220")						//01 - REG
				aAdd (aRegE220[nPos], (cAliasAjAp)->CODAJ)			//02 - COD_AJ_APUR
				aAdd (aRegE220[nPos], (cAliasAjAp)->DESCAJ)		//02 - DESCR_COMPL_AJ
				aAdd (aRegE220[nPos], (cAliasAjAp)->VLRAJ)			//02 - VL_AJ_APUR
				
				GrvRegTrb (cAlias,cApurId,aRegE220,Alltrim((cAliasAjAp)->AJUSTID))
				
			EndIf
			
			(cAliasAjAp)->(DbSkip())
					
		EndDo
		
		(cAliasAjAp)->(DbCloseArea ())
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Filtra GNRE's da apuracao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cAliasGnre := GetNextAlias()
		BeginSql Alias cAliasGnre
		
            COLUMN DTVECT AS DATE
			SELECT	SPED047A.CODIGO, SPED047A.VLR, SPED047A.DTVECT, SPED047A.CODREC, SPED047A.NUMPROC, 
					SPED047A.INDPROC, SPED047A.DESPROC, SPED047A.TXTCOMPL, SPED047A.TXTCOMPL
			FROM 	SPED047A
			WHERE	SPED047A.ID_ENT = %Exp:cIdEnt% And SPED047A.APID = %Exp:cApurId% And %notdel%
			ORDER BY SPED047A.CODIGO
		
		EndSql
		
		DbSelectArea (cAliasGnre)
		Do While !(cAliasGnre)->(Eof ())
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Registro E250 - Obrigacos do ICMS a Recolher - ST                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd(aRegE250, {})	
			nPos	:=	Len (aRegE250)
			aAdd (aRegE250[nPos], cApurId)						//01 - REG
			aAdd (aRegE250[nPos], (cAliasGnre)->CODIGO)		//02 - COD_OR
			aAdd (aRegE250[nPos], (cAliasGnre)->VLR)			//03 - VLR_OR
			aAdd (aRegE250[nPos], (cAliasGnre)->DTVECT)		//04 - DT_VCTO
			aAdd (aRegE250[nPos], (cAliasGnre)->CODREC)		//05 - COD_REC
			aAdd (aRegE250[nPos], (cAliasGnre)->NUMPROC)		//06 - NUM_PROC
			aAdd (aRegE250[nPos], (cAliasGnre)->INDPROC)		//07 - IND_PROC
			aAdd (aRegE250[nPos], (cAliasGnre)->DESPROC)		//08 - PROC
			aAdd (aRegE250[nPos], (cAliasGnre)->TXTCOMPL)		//09 - TXT_COMPL
			
			(cAliasGnre)->(DbSkip())
			
		EndDo
		
		(cAliasGnre)->(DbCloseArea ())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Registro E200 - Periodo da apuracao do ICMS-ST ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd (aRegE200, {})
		nPos	:=	Len (aRegE200)
		aAdd (aRegE200[nPos], "E200")							//01 - REG
		aAdd (aRegE200[nPos], (cAliasApur)->UFST)				//02 - UF
		aAdd (aRegE200[nPos], (cAliasApur)->DTINI)				//03 - DT_INI
		aAdd (aRegE200[nPos], (cAliasApur)->DTFIM)				//04 - DT_FIN
		//
		GrvRegTrb (cAlias,cApurId,aRegE200)
		
    EndIf

	(cAliasApur)->(DbSkip())
	
EndDo

DbSelectArea (cAliasApur)
(cAliasApur)->(DbCloseArea ())
	
Return (lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ApuraLNF ³ Autor ³ Liber De Esteban      ³ Data ³ 22-07-08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Escrituracao dos valores de ajustes de apuracao provenientes³±±
±±³          ³ de documentos nos devidos registros de apuracao.           ³±±
±±³          ³ Utilizado para os registros E110, E210                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ApuraLNF(cCodAj,nVlrIcm,dData,cCfop,aApurIC,aApurST)

Local	lRet	:= .T.

cUf 	:= SubStr(cCodAj,1,2)
cReflex := SubStr(cCodAj,3,1)
cTpApur := SubStr(cCodAj,4,1)

If cTpApur == "0" //Operacoes proprias
	If (nPos := aScan (aApurIC, {|aX| aX[2]<=dData .And. aX[3]>=dData})) > 0
		If cReflex $ "3/4/5"
			aApurIC[nPos][5] += nVlrIcm
		ElseIf cReflex $ "0/1/2"
			aApurIC[nPos][9] += nVlrIcm
		EndIf
	EndIf
	
ElseIf cTpApur == "1" //Substituição tributaria
	If (nPos := aScan (aApurST, {|aX| aX[2]<=dData .And. aX[3]>=dData .And. aX[4]<=cUf })) > 0
		If cReflex $ "0/1/2" .And. !(cCfop $ "1603/2603")
			aApurST[nPos][10] += nVlrIcm
		ElseIf cReflex $ "3/4/5"
			aApurST[nPos][13] += nVlrIcm
		EndIf
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ApuraMov ³ Autor ³ Liber De Esteban      ³ Data ³ 22-07-08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Escrituracao dos valores de documentos nos devidos registros³±±
±±³          ³ de apuracao. Utilizado para os registros E110, E210 e E520 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ApuraMov(cTipo, aApuracao, cCfop, dData, cUf, nValImp, nPosIpi)

Local	lRet	:= .T.
Local 	nPos	:= 1
Local 	nPosAp	:= 1

DEFAULT nPosIpi	:= 0

If cTipo == "IC" .And. nValImp > 0
	//ICMS - Operacoes proprias
	If (nPos := aScan (aApuracao, {|aX| aX[2]<=dData .And. aX[3]>=dData})) > 0
		nPosAp := IIF((SUBSTR(cCFOP,1,1) $ "5/6/7" .And. cCFOP <> "5605") .Or. cCFOP == "1605",4,8)
		aApuracao[nPos][nPosAp] += nValImp
	Else
		AADD(aLogSPED,{"Nao foi encontrada apuração de ICMS que compreenda a seguinte data: " + DTOC(dData)})
	EndIf
EndIf

If cTipo == "ST" .And. nValImp > 0 .And. !Empty(cUf)
	//ICMS - Substituição tributaria
	nPosAp := 0
	IF SUBSTR(cCFOP,1,1) $ "5/6"
		nPosAp := 11
	ElseIf SUBSTR(cCFOP,1,1) $ "1/2" .And. !(cCFOP $ "1410/1411/1660/1661/1662/2410/2411/2660/2661/2662")
		nPosAp := 9
	EndIf
	If nPosAp > 0
		If (nPos := aScan (aApuracao, {|aX| aX[2]<=dData .And. aX[3]>=dData .And. aX[4]==cUf })) > 0
			aApuracao[nPos][nPosAp] += nValImp
		Else
			AADD(aLogSPED,{"Nao foi encontrada apuração de ICMS-ST que compreenda a seguinte data: " + DTOC(dData)})
		EndIf
	EndIf
EndIf

If cTipo == "IP" .And. nValImp > 0 .And. nPosAp > 0
	//IPI
	nPosAp := IIF(SUBSTR(cCFOP,1,1) $ "1/2/3",6,5)
	aApuracao[nPosIpi][nPosAp] += nValImp
EndIf

Return aApuracao

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  | ApuraIPI ³ Autor ³Liber De Esteban       ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Abre os arquivos de apuracao de IPI                         ³±±
±±³          ³Gravacao dos registros E500, E530                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(um por periodo)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cAlias -> Alias do TRB que devera conter as informacoes do  ³±±
±±³          ³ meio-magnetico.                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ApuraIPI (cAlias, aApurIPI, aRegE500, aRegE530)
Local	lRet		:=	.T.
Local	nPos		:=	0
Local	cAliasApur	:=	""
Local	cAliasAjAp	:=	""
Local	cApurId		:=	""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtra apuracoes da entidade                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAliasApur := GetNextAlias()
BeginSql Alias cAliasApur

	COLUMN DTINI AS DATE
	COLUMN DTFIM AS DATE
	SELECT	APID, INDAPUR, DTINI, DTFIM, SCRDANT
	FROM 	SPED048
	WHERE	ID_ENT = %Exp:cIdEnt% And DTINI >= %Exp:dDataIni% And DTFIM <= %Exp:dDataFim% And %notdel%
			
	ORDER BY SPED048.DTINI

EndSql

DbSelectArea (cAliasApur)
Do While !(cAliasApur)->(Eof ())

	aRegE500 :=	{}
	cApurId := Alltrim((cAliasApur)->APID)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Array para calculo da apuracao do IPI  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AADD(aApurIPI,{cApurId,;				//01 - ID da apuracao (para identificacao nos registros dependentes)
				(cAliasApur)->DTINI,;		//02 - Data Inicial da apuracao (para identificacao dos documentos compreendidos)
				(cAliasApur)->DTFIM,;		//03 - Data Final da apuracao (para identificacao dos documentos compreendidos)
				(cAliasApur)->SCRDANT,;		//04 - VL_SD_ANT_IPI
				0,;							//05 - VL_DEB_IPI
				0,;							//06 - VL_CRED_IPI
				0,;							//07 - VL_OD_IPI
				0,;							//08 - VL_OC_IPI
				0,;							//09 - VL_SC_IPI
				0})							//10 - VL_SD_IPI

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra ajustes da apuracao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAliasAjAp := GetNextAlias()
	BeginSql Alias cAliasAjAp
	
		SELECT	CODAJ, DESCAJ, INDAJ, VLR, NUMDOC, INDDOC
		FROM 	SPED049
		WHERE	ID_ENT = %Exp:cIdEnt% And APID = %Exp:cApurId% And %notdel%
		ORDER BY CODAJ
	
	EndSql
	
	aRegE530 :=	{}
	
	DbSelectArea (cAliasAjAp)
	Do While !(cAliasAjAp)->(Eof ())
		
		nPos	:= len(aApurIPI)
		If (cAliasAjAp)->INDAJ == "0"
			aApurIPI[nPos][7] += (cAliasAjAp)->VLR
		Else
			aApurIPI[nPos][8] += (cAliasAjAp)->VLR
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Registro E530 - Ajustes da apuracao do IPI  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd(aRegE530, {})	
		nPos	:=	Len (aRegE530)
		aAdd (aRegE530[nPos], cApurId)						//01 - REG
		aAdd (aRegE530[nPos], (cAliasAjAp)->INDAJ)			//02 - IND_AJ
		aAdd (aRegE530[nPos], (cAliasAjAp)->VLR)			//03 - VL_AJ
		aAdd (aRegE530[nPos], (cAliasAjAp)->CODAJ)			//04 - COD_AJ
		aAdd (aRegE530[nPos], (cAliasAjAp)->INDDOC)		//05 - IND_DOC
		aAdd (aRegE530[nPos], (cAliasAjAp)->NUMDOC)		//06 - NUM_DOC
		aAdd (aRegE530[nPos], (cAliasAjAp)->DESCAJ)		//07 - DESCR_AJ

		(cAliasAjAp)->(DbSkip())
		
	EndDo
	
	(cAliasAjAp)->(DbCloseArea ())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro E500 - Periodo da apuracao do IPI     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd (aRegE500, {})
	nPos	:=	Len (aRegE500)
	aAdd (aRegE500[nPos], cApurId)							//01 - REG
	aAdd (aRegE500[nPos], (cAliasApur)->INDAPUR)			//02 - INDA_PUR
	aAdd (aRegE500[nPos], (cAliasApur)->DTINI)				//03 - DT_INI
	aAdd (aRegE500[nPos], (cAliasApur)->DTFIM)				//04 - DT_FIN
	//
	(cAliasApur)->(DbSkip())
	
EndDo

DbSelectArea (cAliasApur)
(cAliasApur)->(DbCloseArea ())
	
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |  RegECF  ³ Autor ³Liber De Esteban       ³ Data ³26.07.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Abre os arquivos de equipamentpo ECF e reducoes Z           ³±±
±±³          ³Gravacao dos registros C400, C405, C410, C420, C425         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrb.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³2(um por periodo)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cAlias -> Alias do TRB que devera conter as informacoes do  ³±±
±±³          ³ meio-magnetico.                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RegECF (cAlias, aApurIC, cPerfil, aReg0190, aReg0200, cEstado)
Local	lRet			:=	.T.
Local	nPos			:=	0
Local	nX				:=	0
Local	nY				:=	0
Local	nTotPis			:=	0
Local	nTotCof			:=	0
Local	cAliasECF		:=	""
Local	cAliasTEcf		:=	""
Local	cAliasItEcf		:=	""
Local	cCaixa			:=	""
Local	cCaixaAnt		:=	""
Local	cEspecie		:=	""
Local	cSituaDoc		:=	""
Local	aRegC400		:=	{}
Local	aRegC405		:=	{}
Local	aRegC410		:=	{}
Local	aRegC420		:=	{}
Local	aRegC425		:=	{}
Local	aRegC460		:=	{}
Local	aRegC470		:=	{}
Local	aRegC490		:=	{}
Local	aRegD370		:=	{}
Local	aRegD390		:=	{}
Local	aRegC425Gr		:=	{}
Local	aRegC470Gr		:=	{}
Local	aRegD370Gr		:=	{}
Local	aRegC495		:=	{}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtra equipamentos cadastrados pela da entidade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAliasECF := GetNextAlias()
BeginSql Alias cAliasECF

	COLUMN DTRED AS DATE
	SELECT	SPD39.CAIXA, SPD39.MODELO, SPD39.MODECF, SPD39.SERFAB, SPD39A.DTRED, 
			SPD39A.CRO, SPD39A.CRZ, SPD39A.COOFIM, SPD39A.GTFIM, SPD39A.VLRBRUT
	FROM 	(
			SELECT * FROM SPED039
   			WHERE SPED039.ID_ENT = %Exp:cIdEnt%
   			And SPED039.CAIXA <> %Exp:''%
   			And SPED039.%notdel%
			) SPD39
	JOIN	(
				SELECT * FROM SPED039A
				WHERE SPED039A.DTRED >= %Exp:dDataIni%
				And SPED039A.DTRED <= %Exp:dDataFim%
				And SPED039A.ID_ENT = %Exp:cIdEnt%
				And SPED039A.%notdel%
				) SPD39A	ON	SPD39.ID_ENT = SPD39A.ID_ENT
								And SPD39.CAIXA = SPD39A.CAIXA
	
	ORDER BY SPD39.CAIXA, SPD39A.DTRED

EndSql

DbSelectArea (cAliasECF)
Do While !(cAliasECF)->(Eof ())
	
	cCaixa 	 := Alltrim((cAliasECF)->CAIXA)
	cDtRed 	 := DTOS((cAliasECF)->DTRED)
	cEspecie := Alltrim((cAliasECF)->MODELO)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra totalizadores do ECF ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAliasTEcf := GetNextAlias()
	BeginSql Alias cAliasTEcf
	
		SELECT	CODTOT, DESCR, SEQ, VLRACTOT
		FROM 	SPED040
		WHERE	ID_ENT = %Exp:cIdEnt% And CAIXA = %Exp:cCaixa% And DTRED = %Exp:(cAliasECF)->DTRED% And %notdel%
		ORDER BY CODTOT, SEQ
	
	EndSql
	
	If (cAliasECF)->VLRBRUT > 0
		DbSelectArea (cAliasTEcf)
		Do While !(cAliasTEcf)->(Eof ())
		
			aRegC420	:=	{}
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Registro C420 - Totalizadores parciais - Reducao Z  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd(aRegC420, {})
			nPos	:=	Len (aRegC420)
			aAdd (aRegC420[nPos], IIF(cEspecie$"13#14#15#16","D365","C420"))				//01 - REG
			aAdd (aRegC420[nPos], (cAliasTEcf)->CODTOT)									//02 - COD_TOT_PAR
			aAdd (aRegC420[nPos], (cAliasTEcf)->VLRACTOT) 									//03 - VLR_ACUM_TOT
			aAdd (aRegC420[nPos], (cAliasTEcf)->SEQ)										//04 - NR_TOT
			aAdd (aRegC420[nPos], (cAliasTEcf)->DESCR)	  									//05 - DESCR_NR_TOT
			
			GrvRegTrb (cAlias,cCaixa,aRegC420,cDtRed+(cAliasTEcf)->CODTOT)
			(cAliasTEcf)->(DbSkip())
			
		EndDo
		
		If cEspecie$"13#14#15#16"
			If SPED041->(dbSeek(cIdEnt+cCaixa+cDtRed+(cAliasTEcf)->CODTOT))
				RegD370(@aRegD370,(cAliasTEcf)->CODTOT)
			Else
				AADD(aLogSPED,{"ID do Equipamento: "+Alltrim(cCaixa)+" - Data Redução: "+DTOC((cAliasECF)->DTRED)+" - Totalizador: "+Alltrim((cAliasTEcf)->CODTOT)+". Nao foi encontrado complemento"})
			EndIf
		EndIf

		(cAliasTEcf)->(DbCloseArea ())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Filtra Itens da Reducao Z            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cAliasItEcf := GetNextAlias()
		BeginSql Alias cAliasItEcf
		
			COLUMN DTRED AS DATE
			SELECT	*
			FROM 	SPED040A
			WHERE	ID_ENT = %Exp:cIdEnt% And CXID = %Exp:cCaixa% And DTRED = %Exp:(cAliasECF)->DTRED% And %notdel%
			ORDER BY CODITE
		
		EndSql
		
		aRegC425		:=	{}
		aRegC460		:=	{}
		aRegC470		:=	{}
		aRegC490		:=	{}
		aRegD370		:=	{}
		aRegD390		:=	{}
		
		DbSelectArea (cAliasItEcf)
		Do While !(cAliasItEcf)->(Eof ())
		
			cSituaDoc := (cAliasItEcf)->SITUAC
			
			If !(cSituaDoc$"02#03#04#05")
				nTotPis += (cAliasItEcf)->VLRPIS
				nTotCof += (cAliasItEcf)->VLRCOF
			EndIf

			If cEspecie$"13#14#15#16"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Registro D390 - Registro Analitico                   |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RegD390(cAliasItEcf,@aRegD390,cSituaDoc,@aApurIC)
			Else
				If cEstado == "BA"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Registro C495 - ITENS DO ECF POR ESTABELECIMENTO     |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					//Esse registro deve ser apresentado somente por representsantes da BA
					RegC495(cAliasItEcf,@aRegC495)
				Else
					If cPerfil == "B"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Registro C425 - Resumo de itens do movimento diario  |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RegC425(cAliasItEcf,@aRegC425,cSituaDoc)
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Registro C460 - Documentos Emitidos por ECF          |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RegC460(cAliasItEcf,@aRegC460,cSituaDoc,cEspecie)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Registro C470 - Itens dos Documentos Emitidos por ECF|
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RegC470(cAliasItEcf,@aRegC470,cSituaDoc)
					EndIf
				EndIf
				If !SPED004->(dbSeek (cIdEnt+(cAliasItEcf)->CODITE))
					AADD(aLogSPED,{"Documento: "+Alltrim((cAliasItEcf)->NUMDOC)+" - ID do Equipamento: "+Alltrim((cAliasECF)->CAIXA)+" - Data Redução: "+DTOC((cAliasItEcf)->DTRED)+". Nao foi encontrado CODITEM: " + Alltrim((cAliasItEcf)->CODITE)})
					//(cAliasSPED)->(dbSkip())
					//Loop
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³REGISTRO 0200 - TABELA DE IDENTIFICACAO DO ITEM³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If aScan (aReg0200, {|aX| aX[2]==(cAliasItEcf)->CODITE}) == 0
						Reg0200(cAlias,@aReg0200,@aReg0190)
					EndIf
					Reg0190(cAlias,@aReg0190,(cAliasItEcf)->UNID)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Registro C490 - Registro Analitico                   |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RegC490(cAliasItEcf,@aRegC490,cSituaDoc,@aApurIC)
			EndIf
			
			(cAliasItEcf)->(DbSkip())
			
		EndDo
		(cAliasItEcf)->(DbCloseArea ())
		
		For nX := 1 to len(aRegC425)
			aRegC425Gr	:=	{{"C425"}}
			nPos := Len (aRegC425Gr)
			For nY := 2 to len(aRegC425[nX])
				AADD (aRegC425Gr[nPos],aRegC425[nX][nY])
			Next
			GrvRegTrb (cAlias,cCaixa,aRegC425Gr,cDtRed+aRegC425[nX][1])
		Next
		
		For nX := 1 to len(aRegC460)
			GrvRegTrb (cAlias,cCaixa,{aRegC460[nX]},cDtRed+aRegC460[nX][4])
		Next
		
		For nX := 1 to len(aRegC470)
			aRegC470Gr	:=	{{"C470"}}
			nPos := Len (aRegC470Gr)
			For nY := 2 to len(aRegC470[nX])
				AADD (aRegC470Gr[nPos],aRegC470[nX][nY])
			Next
			GrvRegTrb (cAlias,cCaixa,aRegC470Gr,cDtRed+aRegC470[nX][1])
		Next
		
		For nX := 1 to len(aRegC490)
			GrvRegTrb (cAlias,cCaixa,{aRegC490[nX]},cDtRed)
		Next
		
		For nX := 1 to len(aRegC495)
			GrvRegTrb (cAlias,cCaixa,{aRegC495[nX]},cDtRed)
		Next
		
		For nX := 1 to len(aRegD370)
			aRegD370Gr	:=	{{"D370"}}
			nPos := Len (aRegD370Gr)
			For nY := 2 to len(aRegD370[nX])
				AADD (aRegD370Gr[nPos],aRegD370[nX][nY])
			Next
			GrvRegTrb (cAlias,cCaixa,aRegD370Gr,cDtRed+aRegD370[nX][1])
		Next
		
		For nX := 1 to len(aRegD390)
			GrvRegTrb (cAlias,cCaixa,{aRegD390[nX]},cDtRed)
		Next
		
	EndIf
	
	If cCaixa <> cCaixaAnt
	
		cCaixaAnt := cCaixa
		
		AADD(aRegC400,{IIF(cEspecie$"13#14#15#16","D350","C400"),;	//01 - REG
					(cAliasECF)->MODELO,;							//02 - COD_MOD
					(cAliasECF)->MODECF,;							//03 - ECF_MOD
					(cAliasECF)->SERFAB,;							//04 - ECF_FAB
					(cAliasECF)->CAIXA})							//05 - ECF_CX
	EndIf
	
	AADD(aRegC405,{IIF(cEspecie$"13#14#15#16","D355","C405"),;		//01 - REG
				(cAliasECF)->DTRED,;								//02 - DT_DOC
				Alltrim(STR((cAliasECF)->CRO)),;					//03 - CRO
				Alltrim(STR((cAliasECF)->CRZ)),;	   				//04 - CRZ
				Alltrim(STR((cAliasECF)->COOFIM)),;   				//05 - NUM_COO_FIN
				(cAliasECF)->GTFIM,;		   		   				//06 - GT_FIN
				(cAliasECF)->VLRBRUT})				  				//07 - VL_BRT
	
	If nTotPis + nTotCof > 0
		AADD(aRegC410,{IIF(cEspecie$"13#14#15#16","D360","C410"),;	//01 - REG
					nTotPis,;										//02 - VL_PIS
					nTotCof})										//03 - VL_COFINS
	Endif
	
	GrvRegTrb (cAlias,cCaixa,aRegC400)
	GrvRegTrb (cAlias,cCaixa,aRegC405,cDtRed)
	GrvRegTrb (cAlias,cCaixa,aRegC410,cDtRed)
	
	nTotPis 	:= 0
	nTotCof 	:= 0
	aRegC400	:=	{}
	aRegC405	:=	{}
	aRegC410	:=	{}
	aRegC420	:=	{}
	
	(cAliasECF)->(DbSkip())
	
EndDo

DbSelectArea (cAliasECF)
(cAliasECF)->(DbCloseArea ())
	
Return (lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RelacC300 ³ Autor ³ Liber De Esteban      ³ Data ³ 22-07-08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava registros do grupo C300 relacionados pela data        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelacC300(cAlias,aRegC300,aRegC310,aRegC320,aRegC321)

Local lRet		:= .T.
Local nX		:= 0
Local nZ		:= 0
Local nCod		:= 0
Local nCtd		:= 1
Local cRelac	:= ""

aRegC310  := Asort(aRegC310,,,{|x,y|x[1]<y[1]})
aRegC320  := Asort(aRegC320,,,{|x,y|x[1]<y[1]})
aRegC321 := Asort(aRegC321,,,{|x,y|x[1]<y[1]})

For nX := 1 to len(aRegC300)
	cRelac := aRegC300[nX][1]
	aRegC300[nX][1] := "C300"
	GrvRegTrb (cAlias,cRelac,{aRegC300[nX]})
Next

For nX := 1 to len(aRegC310)
	cRelac := aRegC310[nX][1]
	aRegC310[nX][1] := "C310"
	GrvRegTrb (cAlias,cRelac,{aRegC310[nX]})
Next

For nZ := 1 To Len (aRegC320)
	cRelac := aRegC320[nZ][1]
	aRegC320[nZ][1] := "C320"
	GrvRegTrb (cAlias,cRelac,{aRegC320[nZ]},nZ)
	//
	If Len(aRegC321)>=1
		nCod	:=	nZ
		Do While (nCtd<=Len (aRegC321)) .And. (nCod==aRegC321[nCtd][1])
			aReg	:=	{}
			
			For nX := 2 To Len (aRegC321[nCtd])
				aAdd (aReg, aRegC321[nCtd][nX])
			Next (nX)
			
			GrvRegTrb (cAlias, cRelac, {aReg}, nCod)
			
			nCtd++
		EndDo
	EndIf
Next (nZ)

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RelacCons ³ Autor ³ Liber De Esteban      ³ Data ³ 22-07-08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava registros consolidados relacionados                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelacCons (cAlias, cGrupo, aRegPai, aRegF1, aRegF2, aRegTot)

Local lRet		:= .T.
Local nX		:= 0
Local nZ		:= 0
Local nCod		:= 0
Local nCtd		:= 1
Local aReg		:= {}

aRegF2  := Asort(aRegF2,,,{|x,y|x[1]<y[1]})
aRegTot := Asort(aRegTot,,,{|x,y|x[1]<y[1]})

For nX := 1 to len(aRegPai)
	nCod	:=	nX
	aRegPai[nX][1] := cGrupo+"00"
	GrvRegTrb (cAlias,nCod,{aRegPai[nX]})
	
	If Len(aRegF1)>=1
		aRegF1  := Asort(aRegF1,,,{|x,y|x[1]<y[1]})
		nCtd := aScan (aRegF1, {|aX| aX[1]==nCod})
		Do While nCtd > 0 .And. (nCtd<=Len (aRegF1)) .And. (nCod==aRegF1[nCtd][1])
			aReg	:=	{cGrupo+"01"}
			For nZ := 2 To Len (aRegF1[nCtd])
				aAdd (aReg, aRegF1[nCtd][nZ])
			Next (nZ)
			GrvRegTrb (cAlias, nCod, {aReg})
			nCtd++
		EndDo
	EndIf
	
	If Len(aRegF2)>=1
		nCtd := aScan (aRegF2, {|aX| aX[1]==nCod})
		Do While nCtd > 0 .And. (nCtd<=Len (aRegF2)) .And. (nCod==aRegF2[nCtd][1])
			aReg	:=	{cGrupo+"10"}
			For nZ := 2 To Len (aRegF2[nCtd])
				aAdd (aReg, aRegF2[nCtd][nZ])
			Next (nZ)
			GrvRegTrb (cAlias, nCod, {aReg})
			nCtd++
		EndDo
	EndIf
	
	If Len(aRegTot)>=1
		nCtd := aScan (aRegTot, {|aX| aX[1]==nCod})
		Do While nCtd > 0 .And. (nCtd<=Len (aRegTot)) .And. (nCod==aRegTot[nCtd][1])
			aReg	:=	{cGrupo+"90"}
			For nZ := 2 To Len (aRegTot[nCtd])
				aAdd (aReg, aRegTot[nCtd][nZ])
			Next (nZ)
			GrvRegTrb (cAlias, nCod, {aReg})
			nCtd++
		EndDo
	EndIf
	
Next

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RelacD400 ³ Autor ³ Liber De Esteban      ³ Data ³ 22-07-08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava registros do grupo D400 relacionados pela data        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RelacD400(cAlias,aRegD410,aRegD411,aRegD420)

Local lRet		:= .T.
Local nX		:= 0
Local nZ		:= 0
Local nCod		:= 0
Local nCtd		:= 1
Local cRelac	:= ""

aRegD410 := Asort(aRegD410,,,{|x,y|x[1]<y[1]})
aRegD411 := Asort(aRegD411,,,{|x,y|x[1]<y[1]})
aRegD420 := Asort(aRegD420,,,{|x,y|x[1]<y[1]})

For nX := 1 to len(aRegD410)
	nCod	:=	nX
	cRelac := aRegD410[nX][1]
	aRegD410[nX][1] := "D410"
	GrvRegTrb (cAlias,cRelac,{aRegD410[nX]})
	
	If Len(aRegD411)>=1
		nCtd := aScan (aRegD411, {|aX| aX[1]==nCod})
		Do While nCtd > 0 .And. (nCtd<=Len (aRegD411)) .And. (nCod==aRegD411[nCtd][1])
			aReg	:=	{"D411"}
			For nZ := 2 To Len (aRegD411[nCtd])
				aAdd (aReg, aRegD411[nCtd][nZ])
			Next (nZ)
			GrvRegTrb (cAlias, cRelac, {aReg}, nCod)
			nCtd++
		EndDo
	EndIf
	
Next nX

For nX := 1 to len(aRegD420)
	cRelac := aRegD420[nX][1]
	aRegD420[nX][1] := "D420"
	GrvRegTrb (cAlias,cRelac,{aRegD420[nX]})
Next

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DelDBEnt ³ Autor ³ Liber De Esteban      ³ Data ³ 22-07-08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Apaga os movimentos/cadastros de uma entidade               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function DelDBEnt(cIdEntDl,lDelMov,lDelCad)

Local lRet := .T.
Local aDelTmp := {}
Local Nx := 0

/*Conout("Deletando dados da entidade " + Alltrim(cIdEntDl))
Conout("Parada 60 segundos")
Sleep(60000) // Aguarda 60 segundos para liberar
Conout("Continua processamento")*/
/*
If lDelMov .And. !Empty(cIdEntDl)
	DelTblEnt(cIdEntDl,"SPED008")	//Serviço de administração dos documentos fiscais - Cabecalho
	DelTblEnt(cIdEntDl,"SPED008A")	//Serviço de administração dos documentos fiscais - Itens
	DelTblEnt(cIdEntDl,"SPED009")	//Serviço de administração das observações de lançamentos fiscais dos documentos fiscais
	DelTblEnt(cIdEntDl,"SPED009A")	//Serviço de administração dos lançamentos fiscais dos documentos fiscais
	DelTblEnt(cIdEntDl,"SPED010")	//Complemento de documentos fiscais para os modelos de Energia Eletrica
	DelTblEnt(cIdEntDl,"SPED011")	//Complementos de documentos fiscais de Comunicacao/Telecomunicacao
	DelTblEnt(cIdEntDl,"SPED011A")	//Informacoes dos terminais faturados para os documentos de Comunicacao/Telecomunicacao
	DelTblEnt(cIdEntDl,"SPED012") 	//Complementos de documentos fiscais de Agua e Gas canalizado
	DelTblEnt(cIdEntDl,"SPED013") 	//Complementos de documentos fiscais de Importacao
	DelTblEnt(cIdEntDl,"SPED014") 	//Complementos de volumes transportados (combustiveis ou nao) dos documentos fiscais
	DelTblEnt(cIdEntDl,"SPED015") 	//Complementos de cargas transportadas dos documentos fiscais
	DelTblEnt(cIdEntDl,"SPED015A")	//Complementos de locais de coleta/entrega dos documentos fiscais
	DelTblEnt(cIdEntDl,"SPED015B")  //Identificacao dos documentos fiscais
	DelTblEnt(cIdEntDl,"SPED016")   //Complementos das nota fiscais de servico de transporte (NFST)
	DelTblEnt(cIdEntDl,"SPED016A")  //Complementos de CT-e
	DelTblEnt(cIdEntDl,"SPED017")   //Complementos do Conhecimento de Transportes Rodoviario de Cargas (CTRC)
	DelTblEnt(cIdEntDl,"SPED018")   //Complementos do Conhecimento de Transporte Aquaviario de Cargas (CTAQC)
	DelTblEnt(cIdEntDl,"SPED019")   //Complementos do Conhecimento de Transporte Aereo de Cargas (CTAEC)
	DelTblEnt(cIdEntDl,"SPED020")   //Complementos do Conhecimento de Transporte Multimodal de Cargas (CTMC)
	DelTblEnt(cIdEntDl,"SPED021")   //Modais do Conhecimento de Transporte Multimodal de Cargas (CTMC)
	DelTblEnt(cIdEntDl,"SPED022")   //Titulos dos documentos fiscais
	DelTblEnt(cIdEntDl,"SPED022A")  //Parcelas do titulo do documento fiscal
	DelTblEnt(cIdEntDl,"SPED023")   //Tributos declarados dos documentos fiscais
	DelTblEnt(cIdEntDl,"SPED024")   //Processo referenciado ao documento fiscal
	DelTblEnt(cIdEntDl,"SPED024A")  //Informacoes complementares
	DelTblEnt(cIdEntDl,"SPED025")   //Informacao complementar e documento de arrecadacao referenciado ao documento fiscal
	DelTblEnt(cIdEntDl,"SPED026")   //Informacao complementar e documento fiscal referenciado ao documento fiscal
	DelTblEnt(cIdEntDl,"SPED027")   //Informacao complementar e cupom fiscal referenciado ao documento fiscal
	DelTblEnt(cIdEntDl,"SPED028")   //Informacao complementar e local de coleta/entrega referenciado ao documento fiscal
	DelTblEnt(cIdEntDl,"SPED029")   //Informacao complementar dos documentos fiscais/conta de energia eletrica, comunicacao, telecomunicacao, agua/gas canalizado.
	DelTblEnt(cIdEntDl,"SPED030")   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com combustiveis
	DelTblEnt(cIdEntDl,"SPED031")   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com medicamentos
	DelTblEnt(cIdEntDl,"SPED032")   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com armas de fogo
	DelTblEnt(cIdEntDl,"SPED033")   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com veiculos novos
	DelTblEnt(cIdEntDl,"SPED034")   //informacoes complementares  de itens de documentos fiscais que identifiquem ressarcimento de ICMS em operacoes de ST
	DelTblEnt(cIdEntDl,"SPED035")   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com produtos sujeitos ao selo de controle
	DelTblEnt(cIdEntDl,"SPED036")   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com produtos sujeitos a tributacao do IPI
	DelTblEnt(cIdEntDl,"SPED037")   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com ST
	DelTblEnt(cIdEntDl,"SPED039")	//Informacoes sobre ECF
	DelTblEnt(cIdEntDl,"SPED039A")	//Informacoes sobre a reducao Z do ECF
	DelTblEnt(cIdEntDl,"SPED040")	//Informacoes sobre os totalizadores parciais da reducao Z
	DelTblEnt(cIdEntDl,"SPED040A")	//Informacoes sobre os totalizadores parciais da reducao Z (ITENS)
	DelTblEnt(cIdEntDl,"SPED042")	//Informacoes sobre os bilhetes de passagens no caso de emissao somente do registro analitico - D300
	DelTblEnt(cIdEntDl,"SPED043") 	//Informacoes dos itens de inventario
	DelTblEnt(cIdEntDl,"SPED044")	//Periodo de apuracao de ICMS
	DelTblEnt(cIdEntDl,"SPED045")	//Apuracao do ICMS
	DelTblEnt(cIdEntDl,"SPED046")	//Tabela de Ajustes da Apuracao do ICMS
	DelTblEnt(cIdEntDl,"SPED046A")	//Ajustes da Apuracao do ICMS
	DelTblEnt(cIdEntDl,"SPED046B")	//Ajustes da Apuracao do ICMS
	DelTblEnt(cIdEntDl,"SPED047")	//Informacoes adicionais da Apuracao do ICMS
	DelTblEnt(cIdEntDl,"SPED047A")	//Obrigacoes a recolher da Apuracao do ICMS
	DelTblEnt(cIdEntDl,"SPED048")	//Apuracao do IPI
	DelTblEnt(cIdEntDl,"SPED049")	//Ajustes da Apuracao do IPI
	DelTblEnt(cIdEntDl,"SPED080")	//Iformacoes sobre exportacoes
	DelTblEnt(cIdEntDl,"SPED081")	//Documentos fiscais de exportacao
	DelTblEnt(cIdEntDl,"SPED082")	//Controle de creditos fiscais
	DelTblEnt(cIdEntDl,"SPED083")	//Utilizacao de creditos fiscais
	DelTblEnt(cIdEntDl,"SPED084")	//Movimentacoes de combustiveis
	DelTblEnt(cIdEntDl,"SPED085")	//Volume de vendas de combustiveis
	DelTblEnt(cIdEntDl,"SPED086")	//Consolidacao de estoques
	DelTblEnt(cIdEntDl,"SPED087")	//Informacoes sobre valores agregados
	DelTblEnt(cIdEntDl,"SPED086A")	//Lacres da bomba
	DelTblEnt(cIdEntDl,"SPED086B")	//Bicos da bomba
	DelTblEnt(cIdEntDl,"SPED088")	//Oeracoes com cartoes de credito e/ou debito
EndIf


If lDelCad .And. !Empty(cIdEntDl)
	DelTblEnt(cIdEntDl,"SPED003")	 //Cadastro de participantes
	DelTblEnt(cIdEntDl,"SPED003A")	 //Alteracoes no cadastro de participantes
	DelTblEnt(cIdEntDl,"SPED004")	 //Cadastro de identificacao do item e do item anterior
	DelTblEnt(cIdEntDl,"SPED004A")	 //Cadastro das unidades de medidas
	DelTblEnt(cIdEntDl,"SPED004B")	 //Cadastro dos fatores de conversao das unidades de medidas
	DelTblEnt(cIdEntDl,"SPED004C")	 //Alteracoes no cadastro de itens
	DelTblEnt(cIdEntDl,"SPED005")	 //Cadastro de naturezas da operacao
	DelTblEnt(cIdEntDl,"SPED006")	 //Cadastro das informacoes complementares dos documentos fiscais
	DelTblEnt(cIdEntDl,"SPED007")	 //Cadastro das observacoes dos lancamentos fiscais
EndIf

*/


If lDelMov .And. !Empty(cIdEntDl)
	Aadd(aDelTmp,{cIdEntDl,"SPED008"})	//Serviço de administração dos documentos fiscais - Cabecalho
	Aadd(aDelTmp,{cIdEntDl,"SPED008A"})	//Serviço de administração dos documentos fiscais - Itens
	Aadd(aDelTmp,{cIdEntDl,"SPED009"})	//Serviço de administração das observações de lançamentos fiscais dos documentos fiscais
	Aadd(aDelTmp,{cIdEntDl,"SPED009A"})	//Serviço de administração dos lançamentos fiscais dos documentos fiscais
	Aadd(aDelTmp,{cIdEntDl,"SPED010"})	//Complemento de documentos fiscais para os modelos de Energia Eletrica
	Aadd(aDelTmp,{cIdEntDl,"SPED011"})	//Complementos de documentos fiscais de Comunicacao/Telecomunicacao
	Aadd(aDelTmp,{cIdEntDl,"SPED011A"})	//Informacoes dos terminais faturados para os documentos de Comunicacao/Telecomunicacao
	Aadd(aDelTmp,{cIdEntDl,"SPED012"}) 	//Complementos de documentos fiscais de Agua e Gas canalizado
	Aadd(aDelTmp,{cIdEntDl,"SPED013"}) 	//Complementos de documentos fiscais de Importacao
	Aadd(aDelTmp,{cIdEntDl,"SPED014"}) 	//Complementos de volumes transportados (combustiveis ou nao) dos documentos fiscais
	Aadd(aDelTmp,{cIdEntDl,"SPED015"}) 	//Complementos de cargas transportadas dos documentos fiscais
	Aadd(aDelTmp,{cIdEntDl,"SPED015A"})	//Complementos de locais de coleta/entrega dos documentos fiscais
	Aadd(aDelTmp,{cIdEntDl,"SPED015B"})  //Identificacao dos documentos fiscais
	Aadd(aDelTmp,{cIdEntDl,"SPED016"})   //Complementos das nota fiscais de servico de transporte (NFST)
	Aadd(aDelTmp,{cIdEntDl,"SPED016A"})  //Complementos de CT-e
	Aadd(aDelTmp,{cIdEntDl,"SPED017"})   //Complementos do Conhecimento de Transportes Rodoviario de Cargas (CTRC)
	Aadd(aDelTmp,{cIdEntDl,"SPED018"})   //Complementos do Conhecimento de Transporte Aquaviario de Cargas (CTAQC)
	Aadd(aDelTmp,{cIdEntDl,"SPED019"})   //Complementos do Conhecimento de Transporte Aereo de Cargas (CTAEC)
	Aadd(aDelTmp,{cIdEntDl,"SPED020"})   //Complementos do Conhecimento de Transporte Multimodal de Cargas (CTMC)
	Aadd(aDelTmp,{cIdEntDl,"SPED021"})   //Modais do Conhecimento de Transporte Multimodal de Cargas (CTMC)
	Aadd(aDelTmp,{cIdEntDl,"SPED022"})   //Titulos dos documentos fiscais
	Aadd(aDelTmp,{cIdEntDl,"SPED022A"})  //Parcelas do titulo do documento fiscal
	Aadd(aDelTmp,{cIdEntDl,"SPED023"})   //Tributos declarados dos documentos fiscais
	Aadd(aDelTmp,{cIdEntDl,"SPED024"})   //Processo referenciado ao documento fiscal
	Aadd(aDelTmp,{cIdEntDl,"SPED024A"})  //Informacoes complementares
	Aadd(aDelTmp,{cIdEntDl,"SPED025"})   //Informacao complementar e documento de arrecadacao referenciado ao documento fiscal
	Aadd(aDelTmp,{cIdEntDl,"SPED026"})   //Informacao complementar e documento fiscal referenciado ao documento fiscal
	Aadd(aDelTmp,{cIdEntDl,"SPED027"})   //Informacao complementar e cupom fiscal referenciado ao documento fiscal
	Aadd(aDelTmp,{cIdEntDl,"SPED028"})   //Informacao complementar e local de coleta/entrega referenciado ao documento fiscal
	Aadd(aDelTmp,{cIdEntDl,"SPED029"})   //Informacao complementar dos documentos fiscais/conta de energia eletrica, comunicacao, telecomunicacao, agua/gas canalizado.
	Aadd(aDelTmp,{cIdEntDl,"SPED030"})   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com combustiveis
	Aadd(aDelTmp,{cIdEntDl,"SPED031"})   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com medicamentos
	Aadd(aDelTmp,{cIdEntDl,"SPED032"})   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com armas de fogo
	Aadd(aDelTmp,{cIdEntDl,"SPED033"})   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com veiculos novos
	Aadd(aDelTmp,{cIdEntDl,"SPED034"})   //informacoes complementares  de itens de documentos fiscais que identifiquem ressarcimento de ICMS em operacoes de ST
	Aadd(aDelTmp,{cIdEntDl,"SPED035"})   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com produtos sujeitos ao selo de controle
	Aadd(aDelTmp,{cIdEntDl,"SPED036"})   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com produtos sujeitos a tributacao do IPI
	Aadd(aDelTmp,{cIdEntDl,"SPED037"})   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com ST
	Aadd(aDelTmp,{cIdEntDl,"SPED039"})	//Informacoes sobre ECF
	Aadd(aDelTmp,{cIdEntDl,"SPED039A"})	//Informacoes sobre a reducao Z do ECF
	Aadd(aDelTmp,{cIdEntDl,"SPED040"})	//Informacoes sobre os totalizadores parciais da reducao Z
	Aadd(aDelTmp,{cIdEntDl,"SPED040A"})	//Informacoes sobre os totalizadores parciais da reducao Z (ITENS)
	Aadd(aDelTmp,{cIdEntDl,"SPED042"})	//Informacoes sobre os bilhetes de passagens no caso de emissao somente do registro analitico - D300
	Aadd(aDelTmp,{cIdEntDl,"SPED043"}) 	//Informacoes dos itens de inventario
	Aadd(aDelTmp,{cIdEntDl,"SPED044"})	//Periodo de apuracao de ICMS
	Aadd(aDelTmp,{cIdEntDl,"SPED045"})	//Apuracao do ICMS
	Aadd(aDelTmp,{cIdEntDl,"SPED046"})	//Tabela de Ajustes da Apuracao do ICMS
	Aadd(aDelTmp,{cIdEntDl,"SPED046A"})	//Ajustes da Apuracao do ICMS
	Aadd(aDelTmp,{cIdEntDl,"SPED046B"})	//Ajustes da Apuracao do ICMS
	Aadd(aDelTmp,{cIdEntDl,"SPED047"})	//Informacoes adicionais da Apuracao do ICMS
	Aadd(aDelTmp,{cIdEntDl,"SPED047A"})	//Obrigacoes a recolher da Apuracao do ICMS
	Aadd(aDelTmp,{cIdEntDl,"SPED048"})	//Apuracao do IPI
	Aadd(aDelTmp,{cIdEntDl,"SPED049"})	//Ajustes da Apuracao do IPI
	Aadd(aDelTmp,{cIdEntDl,"SPED080"})	//Iformacoes sobre exportacoes
	Aadd(aDelTmp,{cIdEntDl,"SPED081"})	//Documentos fiscais de exportacao
	Aadd(aDelTmp,{cIdEntDl,"SPED082"})	//Controle de creditos fiscais
	Aadd(aDelTmp,{cIdEntDl,"SPED083"})	//Utilizacao de creditos fiscais
	Aadd(aDelTmp,{cIdEntDl,"SPED084"})	//Movimentacoes de combustiveis
	Aadd(aDelTmp,{cIdEntDl,"SPED085"})	//Volume de vendas de combustiveis
	Aadd(aDelTmp,{cIdEntDl,"SPED086"})	//Consolidacao de estoques
	Aadd(aDelTmp,{cIdEntDl,"SPED087"})	//Informacoes sobre valores agregados
	Aadd(aDelTmp,{cIdEntDl,"SPED086A"})	//Lacres da bomba
	Aadd(aDelTmp,{cIdEntDl,"SPED086B"})	//Bicos da bomba
	Aadd(aDelTmp,{cIdEntDl,"SPED088"})	//Oeracoes com cartoes de credito e/ou debito
EndIf


If lDelCad .And. !Empty(cIdEntDl)
	Aadd(aDelTmp,{cIdEntDl,"SPED003"})	 //Cadastro de participantes
	Aadd(aDelTmp,{cIdEntDl,"SPED003A"})	 //Alteracoes no cadastro de participantes
	Aadd(aDelTmp,{cIdEntDl,"SPED004"})	 //Cadastro de identificacao do item e do item anterior
	Aadd(aDelTmp,{cIdEntDl,"SPED004A"})	 //Cadastro das unidades de medidas
	Aadd(aDelTmp,{cIdEntDl,"SPED004B"})	 //Cadastro dos fatores de conversao das unidades de medidas
	Aadd(aDelTmp,{cIdEntDl,"SPED004C"})	 //Alteracoes no cadastro de itens
	Aadd(aDelTmp,{cIdEntDl,"SPED005"})	 //Cadastro de naturezas da operacao
	Aadd(aDelTmp,{cIdEntDl,"SPED006"})	 //Cadastro das informacoes complementares dos documentos fiscais
	Aadd(aDelTmp,{cIdEntDl,"SPED007"})	 //Cadastro das observacoes dos lancamentos fiscais
EndIf

Conout("Iniciando limpeza dos dados em "+DToc(Date()) +"-"+Time())
cQuery:= ""
For nX:=1 to len(aDelTmp) 
	Conout("Limpando registros - "+aDelTmp[nx][2])
	cQuery += "DELETE FROM "+aDelTmp[nx][2]+" WHERE ID_ENT = '" + aDelTmp[nx][1] + "';"
Next
TCSqlExec(cQuery)

Conout("Limpeza dos dados finalizada..."+DToc(Date()) +"-"+Time())


Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DelTblEnt ³ Autor ³ Liber De Esteban      ³ Data ³ 22-07-08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Aparaga os movimentos/cadastros de uma entidade             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function DelTblEnt(cIdEntDl,cTable)

Local lRet := .T.

cQuery := "DELETE FROM "+cTable
cQuery += " WHERE " + "ID_ENT = '" + cIdEntDl + "'"

TCSqlExec(cQuery)
Conout("Registros Limpos - "+cTable,"")

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |  RetEst  ³ Autor ³ Liber de Esteban      ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que retorna o codigo da UF do participante, de acordo³±±
±±³          ³com a tabela disponibilizada pelo IBGE.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³cCod -> Codigo da UF                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cUf  -> Sigla da UF do cliente/fornecedor                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SPEDRetEst (cUf)

Local cCod := ""

If Val(cUf) > 0
	Do Case
	Case cUf == "11" ; cCod := "RO" // Rondonia
	Case cUf == "12" ; cCod := "AC" // Acre
	Case cUf == "13" ; cCod := "AM" // Amazonas
	Case cUf == "14" ; cCod := "RR" // Roraima
	Case cUf == "15" ; cCod := "PA" // Para
	Case cUf == "16" ; cCod := "AP" // Amapa
	Case cUf == "17" ; cCod := "TO" // Tocantins
	Case cUf == "21" ; cCod := "MA" // Maranhao
	Case cUf == "22" ; cCod := "PI" // Piaui
	Case cUf == "23" ; cCod := "CE" // Ceara
	Case cUf == "24" ; cCod := "RN" // Rio Gde Norte
	Case cUf == "25" ; cCod := "PB" // Paraiba
	Case cUf == "26" ; cCod := "PE" // Pernambuco
	Case cUf == "27" ; cCod := "AL" // Alagoas
	Case cUf == "28" ; cCod := "SE" // Sergipe
	Case cUf == "29" ; cCod := "BA" // Bahia
	Case cUf == "31" ; cCod := "MG" // Minas Gerais
	Case cUf == "32" ; cCod := "ES" // Espitiro Santo
	Case cUf == "33" ; cCod := "RJ" // Rio de Janeiro
	Case cUf == "35" ; cCod := "SP" // Sao Paulo
	Case cUf == "41" ; cCod := "PR" // Parana
	Case cUf == "42" ; cCod := "SC" // Sta Catarina
	Case cUf == "43" ; cCod := "RS" // Rio Gde Sul
	Case cUf == "50" ; cCod := "MS" // Mato Grosso do Sul
	Case cUf == "51" ; cCod := "MT" // Mato Grosso
	Case cUf == "52" ; cCod := "GO" // GOias
	Case cUf == "53" ; cCod := "DF" // Distrito Federal
	EndCase
Else
	Do Case
	Case cUf == "RO" ; cCod := "11" // Rondonia
	Case cUf == "AC" ; cCod := "12" // Acre
	Case cUf == "AM" ; cCod := "13" // Amazonas
	Case cUf == "RR" ; cCod := "14" // Roraima
	Case cUf == "PA" ; cCod := "15" // Para
	Case cUf == "AP" ; cCod := "16" // Amapa
	Case cUf == "TO" ; cCod := "17" // Tocantins
	Case cUf == "MA" ; cCod := "21" // Maranhao
	Case cUf == "PI" ; cCod := "22" // Piaui
	Case cUf == "CE" ; cCod := "23" // Ceara
	Case cUf == "RN" ; cCod := "24" // Rio Gde Norte
	Case cUf == "PB" ; cCod := "25" // Paraiba
	Case cUf == "PE" ; cCod := "26" // Pernambuco
	Case cUf == "AL" ; cCod := "27" // Alagoas
	Case cUf == "SE" ; cCod := "28" // Sergipe
	Case cUf == "BA" ; cCod := "29" // Bahia
	Case cUf == "MG" ; cCod := "31" // Minas Gerais
	Case cUf == "ES" ; cCod := "32" // Espitiro Santo
	Case cUf == "RJ" ; cCod := "33" // Rio de Janeiro
	Case cUf == "SP" ; cCod := "35" // Sao Paulo
	Case cUf == "PR" ; cCod := "41" // Parana
	Case cUf == "SC" ; cCod := "42" // Sta Catarina
	Case cUf == "RS" ; cCod := "43" // Rio Gde Sul
	Case cUf == "MS" ; cCod := "50" // Mato Grosso do Sul
	Case cUf == "MT" ; cCod := "51" // Mato Grosso
	Case cUf == "GO" ; cCod := "52" // GOias
	Case cUf == "DF" ; cCod := "53" // Distrito Federal
	EndCase
EndIf

Return(cCod)

Static Function OpenTSFTbl()

bError := ErrorBlock({|e| ErrorTSS(e) })

dbSelectArea("SPED081")
dbSelectArea("SPED008")	//Serviço de administração dos documentos fiscais - Cabecalho
dbSelectArea("SPED008A")	//Serviço de administração dos documentos fiscais - Itens
dbSelectArea("SPED009")	//Serviço de administração das observações de lançamentos fiscais dos documentos fiscais
dbSelectArea("SPED009A")	//Serviço de administração dos lançamentos fiscais dos documentos fiscais
dbSelectArea("SPED010")	//Complemento de documentos fiscais para os modelos de Energia Eletrica
dbSelectArea("SPED011")	//Complementos de documentos fiscais de Comunicacao/Telecomunicacao
dbSelectArea("SPED011A")	//Informacoes dos terminais faturados para os documentos de Comunicacao/Telecomunicacao
dbSelectArea("SPED012") 	//Complementos de documentos fiscais de Agua e Gas canalizado
dbSelectArea("SPED013") 	//Complementos de documentos fiscais de Importacao
dbSelectArea("SPED014") 	//Complementos de volumes transportados (combustiveis ou nao) dos documentos fiscais
dbSelectArea("SPED015") 	//Complementos de cargas transportadas dos documentos fiscais
dbSelectArea("SPED015A")	//Complementos de locais de coleta/entrega dos documentos fiscais
dbSelectArea("SPED015B")  //Identificacao dos documentos fiscais
dbSelectArea("SPED016")   //Complementos das nota fiscais de servico de transporte (NFST)
dbSelectArea("SPED016A")  //Complementos de CT-e
dbSelectArea("SPED017")   //Complementos do Conhecimento de Transportes Rodoviario de Cargas (CTRC)
dbSelectArea("SPED018")   //Complementos do Conhecimento de Transporte Aquaviario de Cargas (CTAQC)
dbSelectArea("SPED019")   //Complementos do Conhecimento de Transporte Aereo de Cargas (CTAEC)
dbSelectArea("SPED020")   //Complementos do Conhecimento de Transporte Multimodal de Cargas (CTMC)
dbSelectArea("SPED021")   //Modais do Conhecimento de Transporte Multimodal de Cargas (CTMC)
dbSelectArea("SPED022")   //Titulos dos documentos fiscais
dbSelectArea("SPED022A")  //Parcelas do titulo do documento fiscal
dbSelectArea("SPED023")   //Tributos declarados dos documentos fiscais
dbSelectArea("SPED024")   //Processo referenciado ao documento fiscal
dbSelectArea("SPED024A")  //Informacoes complementares
dbSelectArea("SPED025")   //Informacao complementar e documento de arrecadacao referenciado ao documento fiscal
dbSelectArea("SPED026")   //Informacao complementar e documento fiscal referenciado ao documento fiscal
dbSelectArea("SPED027")   //Informacao complementar e cupom fiscal referenciado ao documento fiscal
dbSelectArea("SPED028")   //Informacao complementar e local de coleta/entrega referenciado ao documento fiscal
dbSelectArea("SPED029")   //Informacao complementar dos documentos fiscais/conta de energia eletrica, comunicacao, telecomunicacao, agua/gas canalizado.
dbSelectArea("SPED030")   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com combustiveis
dbSelectArea("SPED031")   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com medicamentos
dbSelectArea("SPED032")   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com armas de fogo
dbSelectArea("SPED033")   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com veiculos novos
dbSelectArea("SPED034")   //informacoes complementares  de itens de documentos fiscais que identifiquem ressarcimento de ICMS em operacoes de ST
dbSelectArea("SPED035")   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com produtos sujeitos ao selo de controle
dbSelectArea("SPED036")   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com produtos sujeitos a tributacao do IPI
dbSelectArea("SPED037")   //informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com ST
dbSelectArea("SPED039")	//Informacoes sobre ECF
dbSelectArea("SPED039A")	//Informacoes sobre a reducao Z do ECF
dbSelectArea("SPED040")	//Informacoes sobre os totalizadores parciais da reducao Z
dbSelectArea("SPED040A")	//Informacoes sobre os totalizadores parciais da reducao Z (ITENS)
dbSelectArea("SPED042")	//Informacoes sobre os bilhetes de passagens no caso de emissao somente do registro analitico - D300
dbSelectArea("SPED043") 	//Informacoes dos itens de inventario
dbSelectArea("SPED044")	//Periodo de apuracao de ICMS
dbSelectArea("SPED045")	//Apuracao do ICMS
dbSelectArea("SPED046")	//Tabela de Ajustes da Apuracao do ICMS
dbSelectArea("SPED046A")	//Ajustes da Apuracao do ICMS
dbSelectArea("SPED046B")	//Ajustes da Apuracao do ICMS - Id dos documentos fiscais
dbSelectArea("SPED047")	//Informacoes adicionais da Apuracao do ICMS
dbSelectArea("SPED047A")	//Obrigacoes a recolher da Apuracao do ICMS
dbSelectArea("SPED048")	//Apuracao do IPI
dbSelectArea("SPED049")	//Ajustes da Apuracao do IPI
dbSelectArea("SPED080")	//Iformacoes sobre exportacoes
dbSelectArea("SPED081")	//Documentos fiscais de exportacao
dbSelectArea("SPED082")	//Controle de creditos fiscais
dbSelectArea("SPED083")	//Utilizacao de creditos fiscais
dbSelectArea("SPED084")	//Movimentacoes de combustiveis
dbSelectArea("SPED085")	//Volume de vendas de combustiveis
dbSelectArea("SPED086")	//Consolidacao de estoques
dbSelectArea("SPED087")	//Informacoes sobre valores agregados
dbSelectArea("SPED086A")	//Lacres da bomba
dbSelectArea("SPED086B")	//Bicos da bomba
dbSelectArea("SPED088")	//Oeracoes com cartoes de credito e/ou debito
dbSelectArea("SPED003")	 //Cadastro de participantes
dbSelectArea("SPED003A")	 //Alteracoes no cadastro de participantes
dbSelectArea("SPED004")	 //Cadastro de identificacao do item e do item anterior
dbSelectArea("SPED004A")	 //Cadastro das unidades de medidas
dbSelectArea("SPED004B")	 //Cadastro dos fatores de conversao das unidades de medidas
dbSelectArea("SPED004C")	 //Alteracoes no cadastro de itens
dbSelectArea("SPED005")	 //Cadastro de naturezas da operacao
dbSelectArea("SPED006")	 //Cadastro das informacoes complementares dos documentos fiscais
dbSelectArea("SPED007")	 //Cadastro das observacoes dos lancamentos fiscais

ErrorBlock(berror)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg0175   ³ Autor ³Liber De Esteban       ³ Data ³25.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³      ALTERACAO DA TABELA DE CADASTRO DE PARTICIPANTE       ³±±
±±³          ³                                                            ³±±
±±³          ³- Geracao do Registro 0175 e gravacao do mesmo              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Atribui em um array o conteudo a ser gravado no TRB atraves ³±±
±±³          ³ da funcao GrvRegTrS                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivel Hier³1(1 por arquivo)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Reg0175 (cAlias, dDtAlt, cNumCmp, cCont, cIdPart)

	Local	lRet		:= .T.
	Local	aReg0175	:= {}
	//
	aAdd(aReg0175, {})
	nPos	:=	Len (aReg0175)
	aAdd (aReg0175[nPos], "0175")								//01 - REG
	aAdd (aReg0175[nPos], dDtAlt)								//02 - DT_ALT
	aAdd (aReg0175[nPos], cNumCmp)								//03 - NR_CAMPO
	aAdd (aReg0175[nPos], cCont)			  					//04 - CONT_ANT
	//
	GrvRegTrB (cAlias,cIdPart,aReg0175)

Return (lRet)


