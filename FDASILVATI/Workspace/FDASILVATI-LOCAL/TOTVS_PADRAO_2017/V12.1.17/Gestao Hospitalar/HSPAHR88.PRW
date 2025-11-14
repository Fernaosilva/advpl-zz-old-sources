#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "HSPAHR88.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHR88  ºAutor  ³Darcio R. Sporl     º Data ³  24/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Fonte criado para chamar os relatorios referente a solicita-º±±
±±º          ³cao de APAC.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAHSP                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HSPAHR88()
Local cPerg		:= "HSPFIS"
Local cTabela	:= ""

If FunName() $ "HSPM24AA"		// Atendimento Ambulatorial
	cTabela := "GCY"
ElseIf FunName () $ "HSPAHM12"	// Solicitacao de APAC
	cTabela := "GK7"
EndIf

If !Pergunte(cPerg, .T.)
	Return
EndIf

If MV_PAR01 == 1
	HSPR8801(cTabela)
EndIf

If MV_PAR02 == 1
	HSPR8802(cTabela)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPR8801  ºAutor  ³Darcio R. Sporl     º Data ³  10/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Fonte criado para emitir o relatorio de Controle de         º±±
±±º          ³Frequencia Individual (Deficiencia Fisica).                 º±±
±±º          ³Atualizado em 25/03/2011                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAHSP                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HSPR8801()
Local nLinMax	:= 0
Local nColMax	:= 0
Local nLinIni	:= 0	// Linha Lateral (inicial) Esquerda
Local nColIni	:= 0	// Coluna Lateral (inicial) Esquerda
Local nColA4    := 0
Local nLinA4    := 0
Local cFileLogo
Local lPrinter     
Local nT		:= 0
Local nT1		:= 0
Local nT3		:= 0
Local n			:= 0
Local nO		:= 0
Local oFont02
Local oFont02n
Local oFont03n
Local oFont04
Local oFont05
Local oFont06
Local nVolta    := 0
Local cMes		:= hs_getMes()
Local cDesPro1	:= ""
Local aProc		:= {}
Local lOrtPro	:= .F.
Local nLenEnd   := 0

If FunName() $ "HSPM24AA"		// Atendimento Ambulatorial
	cTabela := "GCY"
ElseIf FunName () $ "HSPAHM12"	// Solicitacao de APAC
	cTabela := "GK7"
EndIf

// Papél A4
nLinMax	:=	3200   
nColMax	:=	2330   
	
// Papél A4
oFont02		:= TFont():New("Arial", 11, 11, , .F., , , , .T., .F.) // Normal
oFont02n	:= TFont():New("Arial", 11, 11, , .T., , , , .T., .F.) // Negrito
oFont03n	:= TFont():New("Arial", 13, 13, , .T., , , , .T., .F.) // Negrito
oFont04		:= TFont():New("Arial", 08, 08, , .F., , , , .T., .F.) // Normal
oFont04n	:= TFont():New("Arial", 14, 14, , .T., , , , .T., .F.) // Negrito
oFont05		:= TFont():New("Arial", 09, 09, , .T., , , , .T., .F.) // Negrito
oFont06		:= TFont():New("Arial", 10, 10, , .T., , , , .T., .F.) // Negrito
	
oPrint	:= TMSPrinter():New(STR0018) //"CONTROLE DE FREQUÊNCIA INDIVIDUAL"
	
oPrint:SetPortrait()	// Modo retrato
	
oPrint:SetPaperSize(9)// Papél A4
	
// Verifica se existe alguma impressora configurada para Impressao Grafica
lPrinter := oPrint:IsPrinterActive()
	
If SubStr(&(cTabela+"->"+cTabela+"_CODPRO"),1,4) $ '0701'
	aADD(aProc, {&(cTabela+"->"+cTabela+"_CODPRO"), Posicione('GA7', 1, xFilial('GA7') + GK7->GK7_CODPRO, 'GA7_DESC')})	
	lOrtPro := .T.
EndIf
	
DbSelectArea("GKA")
DbSetOrder(1)
DbSeek(xFilial("GKA") + GK7->GK7_SOLICI)
	
While GKA->(!Eof()) .AND. GKA->GKA_SOLICI == GK7->GK7_SOLICI
	If SubStr(GKA->GKA_CODPRO,1,4) $ '0701'
		aADD(aProc, {GKA->GKA_CODPRO, Posicione('GA7', 1, xFilial('GA7') + GKA->GKA_CODPRO, 'GA7_DESC')})
	EndIf
	GKA->(DbSkip())
End 


If Len(aProc) == 0
	nVolta  += 1
	nT      += 5
	nT1     += 2
	nT3     += 3
	
	nLinIni := 0
	nColIni := 0
	nColA4  := 0
	nLinA4  := 0
		
	oPrint:StartPage()		// Inicia uma nova pagina
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Box Principal                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box( 0010, 0010, nLinMax, nColMax)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega e Imprime Logotipo da Empresa                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	hs_LogoSus(@cFileLogo)
	
	oPrint:Box(0050, 0020, 0200, 0600)
	If File(cFilelogo)
		oPrint:SayBitmap(0090, 0040, cFileLogo, 0400, 0100)		// Arquivo deve estar abaixo do RootPath
	EndIf 
	
	// Papél A4
	nColA4    := -0065
	
	oPrint:Box(0050, 0610, 0200, 1800)
	oPrint:Say(0090, 1235 + nColA4, STR0018, oFont03n,,,, 2) //"CONTROLE DE FREQUÊNCIA INDIVIDUAL"
	oPrint:Say(0140, 1235 + nColA4, STR0019, oFont03n,,,, 2) //"DEFICIÊNCIA FÍSICA"
	
	oPrint:Box(0050, 1810, 0200, 2320)
	oPrint:Say(0080, 1850, STR0020, oFont04) //"Nº do Prontuário"
	oPrint:Say(00110, 1920 + nColA4, &(cTabela+"->"+cTabela+"_REGGER"), oFont04n)

	
	If !Empty(GK7->GK7_SOLICI)
		MsBar3( 'CODE128', 0.7 , 17.5, Alltrim(GK7->GK7_SOLICI), oPrint, .F., , .T., 0.015, 0.6, .F., 'TAHOMA', 'B', .F. )
		oPrint:Say(0165, 2180 + nColA4, Alltrim(GK7->GK7_SOLICI), oFont04) //
	EndIf		
	
	oPrint:Box(0210, 0020, 0350, 2320)
	oPrint:Say(0210, 0040, STR0021, oFont04) //"Identificação da Unidade"
	oPrint:Box(0240, 0030, 0340, 1650)
	oPrint:Say(0240, 0040, STR0022, oFont04) //"Nome"
	oPrint:Say(0270, 0040, SM0->M0_NOMECOM, oFont02n)
	oPrint:Box(0240, 1660, 0340, 2310)

	oPrint:Say(0240, 1965 + nColA4, STR0023, oFont04) //"CNPJ"
	oPrint:Say(0270, 1685, hs_formCnp(SM0->M0_CGC), oFont02n)
	
	oPrint:Box(0360, 0020, 0790, 2320)
	oPrint:Say(0360, 0040, STR0024, oFont04) //"Dados do Paciente"
	
	DbSelectArea("GBH")
	DbSetOrder(1)
	DbSeek(xFilial("GBH") + &(cTabela+"->"+cTabela+"_REGGER"))
	
	oPrint:Box(0390, 0030, 0480, 2310)
	oPrint:Say(0390, 0040, STR0025, oFont04) //"Nome do Paciente"
	oPrint:Say(0420, 0040, GBH->GBH_NOME, oFont02n)
	
	oPrint:Box(0490, 0030, 0580, 0700)
	oPrint:Say(0490, 0040, STR0026, oFont04) //"CPF"
	oPrint:Say(0520, 0040, hs_formCpf(GBH->GBH_CPF), oFont02n)
	
	oPrint:Box(0490, 0710, 0580, 2310)
	oPrint:Say(0490, 0730, STR0027, oFont04) //"Nome da Mãe ou Responsável"
	oPrint:Say(0520, 0730, GBH->GBH_NOMMAE, oFont02n)
	
	oPrint:Box(0590, 0030, 0680, 1510)
	oPrint:Say(0590, 0040, STR0028, oFont04) //"Endereço (Logradouro, nº, complemento, bairro)"
	If Len(AllTrim(GBH->GBH_END))+Len(AllTrim(GBH->GBH_NUM))+Len(AllTrim(GBH->GBH_COMPLE))+Len(AllTrim(GBH->GBH_BAIRRO)) <= 64
	    oPrint:Say(0620, 0040, hs_formEnd(GBH->GBH_END,GBH->GBH_NUM,GBH->GBH_COMPLE,GBH->GBH_BAIRRO), oFont02n)
	Else
	    nLenEnd := Len(AllTrim(GBH->GBH_END))+Len(AllTrim(GBH->GBH_NUM))+Len(AllTrim(GBH->GBH_COMPLE))    
	    oPrint:Say(0620, 0040, hs_formEnd(GBH->GBH_END,GBH->GBH_NUM,GBH->GBH_COMPLE,SubStr(AllTrim(GBH->GBH_BAIRRO),1,64-nLenEnd)), oFont02n)
    EndIf          
    
	oPrint:Box(0590, 1520, 0680, 2310)
	oPrint:Say(0590, 1550, STR0029, oFont04) //"DDD - Nº Telefone"
	oPrint:Say(0620, 1550, hs_formTel(GBH->GBH_TEL), oFont02n)

	oPrint:Box(0690, 0030, 0780, 1000)
	oPrint:Say(0690, 0040, STR0030, oFont04) //"Município"
	oPrint:Say(0720, 0040, GBH->GBH_MUN, oFont02n)

	oPrint:Box(0690, 1010, 0780, 1110)
	oPrint:Say(0690, 1040, STR0031, oFont04) //"UF"
	oPrint:Say(0720, 1025, SubStr(GBH->GBH_EST,1,1) + "  " + SubStr(GBH->GBH_EST,2,1), oFont02n)

	oPrint:Box(0690, 1120, 0780, 1600)
	oPrint:Say(0690, 1150, STR0032, oFont04) //"CEP"
	oPrint:Say(0720, 1150, hs_formCep(GBH->GBH_CEP), oFont02n)

	oPrint:Box(0690, 1610, 0780, 1950)
	oPrint:Say(0690, 1640, STR0033, oFont04) //"Data de Nascimento"
	oPrint:Say(0720, 1640, DtoC(GBH->GBH_DTNASC), oFont02n)

	oPrint:Say(0750, 1970, STR0034, oFont04) //"SEXO"
	oPrint:Say(0690, 2085, STR0035, oFont04) //"Masc."
	oPrint:Say(0690, 2225, STR0036, oFont04) //"Fem."

	oPrint:Box(0720, 2050, 0780, 2175)
	oPrint:Line(0720, 2112, 0780, 2112)
	oPrint:Say(0740, 2140, "1", oFont04) //"1" - Masculino

	oPrint:Box(0720, 2185, 0780, 2310)
	oPrint:Line(0720, 2247, 0780, 2247)
	oPrint:Say(0740, 2275, "2", oFont04) //"2" - Feminino

	If GBH->GBH_SEXO == "0"
		oPrint:Say(0740, 2075, "X", oFont05) //Masculino
	Else
		oPrint:Say(0740, 2210, "X", oFont05) //Feminino
	EndIf

	oPrint:Box(0800, 0020, 3190, 2320)
	oPrint:Say(0830, 1050, STR0037, oFont03n) //"DECLARAÇÃO"
	oPrint:Say(1010, 0040, STR0038, oFont06) //"DECLARO QUE NO MÊS DE ______________________, O PACIENTE IDENTIFICADO ACIMA, FOI SUBMETIDO AOS PROCEDIMENTOS"
	oPrint:Say(1060, 0040, STR0039, oFont06) //"ABAIXO RELACIONADOS, CONFORME ASSINATURAS(S) DO PACIENTE/RESPONSÁVEL ABAIXO."
	oPrint:Say(0995, 0600, cMes, oFont06)
	
	oPrint:Say(1300, 0040, "__________________, _____ de ___________________ de ________", oFont02n) //"__________________, _____ de ___________________ de ________"
	oPrint:Say(1350, 0040, STR0041, oFont04) //"Local e Data"
	oPrint:Say(1295, 0040, SubStr(AllTrim(SM0->M0_CIDCOB),1,13), oFont03n)
	oPrint:Say(1295, 0285, Str(Day(dDataBase)), oFont03n) //Dia
	oPrint:Say(1295, 0650, cMes, oFont03n) //Mes
	oPrint:Say(1295, 0980, Str(Year(dDataBase)), oFont03n) //Ano
    oPrint:Say(1500, 1500, "______________________________________________", oFont04) //"______________________________________________"
	oPrint:Say(1540, 1600, STR0047, oFont04) //"Assinatura/Carimbo do Diretor da Unidade"
	
	oPrint:Box(1700, 0070, 1790, 0540)
	oPrint:Say(1700, 0080, STR0042, oFont04) //"Código do Procedimento"
	oPrint:Box(1700, 0550, 1790, 2270)
	oPrint:Say(1700, 0560, STR0043, oFont04) //"Nome do Procedimento"
	

	oPrint:Say(1730, 0090, &(cTabela+"->"+cTabela+"_CODPRO"), oFont02n)	// Codigo do Procedimento
	cDesPro1 := Posicione('GA7', 1, xFilial('GA7') + &(cTabela+"->"+cTabela+"_CODPRO"), 'GA7_DESC')
	oPrint:Say(1730, 0570, cDesPro1, oFont02n) //"Atendimento de alta complexibilidade reabilitação física"
	oPrint:Say(1840, 0025, STR0044, oFont06) //"ATENÇÃO: ASSINAR APENAS UMA VEZ PARA PROCEDIMENTOS DE ÓRTESE, PRÓTESE E/OU MEIOS AUXILIARES DE LOCOMOÇÃO"
	oPrint:Box(1900, 0030, 3180, 2310) 
	oPrint:Say(1920, 0300, STR0045, oFont05) //"DATA"
	oPrint:Say(1920, 1300, STR0046, oFont05) //"ASSINATURA"

	//Linhas Horizontais
	oPrint:Line(1960, 0030, 1960, 2310) //1
	oPrint:Say(1980, 0050, "01", oFont04) //"01"
	oPrint:Line(2020, 0030, 2020, 2310) //2
	oPrint:Say(2040, 0050, "02", oFont04) //"02"
	oPrint:Line(2080, 0030, 2080, 2310) //3
	oPrint:Say(2100, 0050, "03", oFont04) //"03"
	oPrint:Line(2140, 0030, 2140, 2310) //4
	oPrint:Say(2160, 0050, "04", oFont04) //"04"
	oPrint:Line(2200, 0030, 2200, 2310) //5
	oPrint:Say(2220, 0050, "05", oFont04) //"05"
	oPrint:Line(2260, 0030, 2260, 2310) //6
	oPrint:Say(2280, 0050, "06", oFont04) //"06"
	oPrint:Line(2320, 0030, 2320, 2310) //7
	oPrint:Say(2340, 0050, "07", oFont04) //"07"
	oPrint:Line(2380, 0030, 2380, 2310) //8
	oPrint:Say(2400, 0050, "08", oFont04) //"08"
	oPrint:Line(2440, 0030, 2440, 2310) //9
	oPrint:Say(2460, 0050, "09", oFont04) //"09"
	oPrint:Line(2500, 0030, 2500, 2310) //10
	oPrint:Say(2520, 0050, "10", oFont04) //"10"
	oPrint:Line(2560, 0030, 2560, 2310) //11
	oPrint:Say(2580, 0050, "11", oFont04) //"11"
	oPrint:Line(2620, 0030, 2620, 2310) //12
	oPrint:Say(2640, 0050, "12", oFont04) //"12"
	oPrint:Line(2680, 0030, 2680, 2310) //13
	oPrint:Say(2700, 0050, "13", oFont04) //"13"
	oPrint:Line(2740, 0030, 2740, 2310) //14
	oPrint:Say(2760, 0050, "14", oFont04) //"14"
	oPrint:Line(2800, 0030, 2800, 2310) //15
	oPrint:Say(2820, 0050, "15", oFont04) //"15"
	oPrint:Line(2860, 0030, 2860, 2310) //16
	oPrint:Say(2880, 0050, "16", oFont04) //"16"
	oPrint:Line(2920, 0030, 2920, 2310) //17
	oPrint:Say(2940, 0050, "17", oFont04) //"17"
	oPrint:Line(2980, 0030, 2980, 2310) //18
	oPrint:Say(3000, 0050, "18", oFont04) //"18"
	oPrint:Line(3040, 0030, 3040, 2310) //19
	oPrint:Say(3060, 0050, "19", oFont04) //"19"
	oPrint:Line(3100, 0030, 3100, 2310) //20
	oPrint:Say(3120, 0050, "20", oFont04) //"20"

	//Linhas Verticais
	oPrint:Line(1900, 0100, 3180, 0100)
	oPrint:Line(1900, 0600, 3180, 0600)	

	oPrint:EndPage()	// Finaliza a pagina

Else
	For nO := 1 To Len(aProc) Step 4
	
		nVolta  += 1
		nT      += 5
		nT1     += 2
		nT3     += 3
		
		nLinIni := 0
		nColIni := 0
		nColA4  := 0
		nLinA4  := 0
			
		oPrint:StartPage()		// Inicia uma nova pagina
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Box Principal                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Box( 0010, 0010, nLinMax, nColMax)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrega e Imprime Logotipo da Empresa                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		hs_LogoSus(@cFileLogo)
		
		oPrint:Box(0050, 0020, 0200, 0600)
		If File(cFilelogo)
			oPrint:SayBitmap(0090, 0040, cFileLogo, 0400, 0100)		// Tem que estar abaixo do RootPath
		EndIf 
		
		// Papél A4
		nColA4    := -0065
		
		oPrint:Box(0050, 0610, 0200, 1800)
		oPrint:Say(0090, 1235 + nColA4, STR0018, oFont03n,,,, 2) //"CONTROLE DE FREQUÊNCIA INDIVIDUAL"
		oPrint:Say(0140, 1235 + nColA4, STR0019, oFont03n,,,, 2) //"DEFICIÊNCIA FÍSICA"
		
		
		oPrint:Box(0050, 1810, 0200, 2320)
		oPrint:Say(0080, 1850, STR0020, oFont04) //"Nº do Prontuário"
		oPrint:Say(00110, 1920 + nColA4, &(cTabela+"->"+cTabela+"_REGGER"), oFont04n)
	
		
		DbSelectArea(cTabela)
		DbSetOrder(3)
		If DbSeek(xFilial(cTabela) + &(cTabela+"->"+cTabela+"_REGATE"))
			MsBar3( 'CODE128', 0.7 , 17.5, Alltrim(GK7->GK7_SOLICI), oPrint, .F., , .T., 0.015, 0.6, .F., 'TAHOMA', 'B', .F. )
			oPrint:Say(0165, 2180 + nColA4, Alltrim(GK7->GK7_SOLICI), oFont04) //
		EndIf			
		
		oPrint:Box(0210, 0020, 0350, 2320)
	oPrint:Say(0210, 0040, STR0021, oFont04) //"Identificação da Unidade"
		oPrint:Box(0240, 0030, 0340, 1650)
	oPrint:Say(0240, 0040, STR0022, oFont04) //"Nome"
		oPrint:Say(0270, 0040, SM0->M0_NOMECOM, oFont02n)
		oPrint:Box(0240, 1660, 0340, 2310)
	
	oPrint:Say(0240, 1965 + nColA4, STR0023, oFont04) //"CNPJ"
	oPrint:Say(0270, 1685, hs_formCnp(SM0->M0_CGC), oFont02n)
		
		oPrint:Box(0360, 0020, 0790, 2320)
	oPrint:Say(0360, 0040, STR0024, oFont04) //"Dados do Paciente"
		
		DbSelectArea("GBH")
		DbSetOrder(1)
		DbSeek(xFilial("GBH") + &(cTabela+"->"+cTabela+"_REGGER"))
		
		oPrint:Box(0390, 0030, 0480, 2310)
	oPrint:Say(0390, 0040, STR0025, oFont04) //"Nome do Paciente"
		oPrint:Say(0420, 0040, GBH->GBH_NOME, oFont02n)
		
		oPrint:Box(0490, 0030, 0580, 0700)
	oPrint:Say(0490, 0040, STR0026, oFont04) //"CPF"
	oPrint:Say(0520, 0040, hs_formCpf(GBH->GBH_CPF), oFont02n)
		
		oPrint:Box(0490, 0710, 0580, 2310)
	oPrint:Say(0490, 0730, STR0027, oFont04) //"Nome da Mãe ou Responsável"
		oPrint:Say(0520, 0730, GBH->GBH_NOMMAE, oFont02n)
		
	oPrint:Box(0590, 0030, 0680, 1510)
	oPrint:Say(0590, 0040, STR0028, oFont04) //"Endereço (Logradouro, nº, complemento, bairro)"
	If Len(AllTrim(GBH->GBH_END))+Len(AllTrim(GBH->GBH_NUM))+Len(AllTrim(GBH->GBH_COMPLE))+Len(AllTrim(GBH->GBH_BAIRRO)) <= 64
	    oPrint:Say(0620, 0040, hs_formEnd(GBH->GBH_END,GBH->GBH_NUM,GBH->GBH_COMPLE,GBH->GBH_BAIRRO), oFont02n)
	Else
	    nLenEnd := Len(AllTrim(GBH->GBH_END))+Len(AllTrim(GBH->GBH_NUM))+Len(AllTrim(GBH->GBH_COMPLE))    
	    oPrint:Say(0620, 0040, hs_formEnd(GBH->GBH_END,GBH->GBH_NUM,GBH->GBH_COMPLE,SubStr(AllTrim(GBH->GBH_BAIRRO),1,64-nLenEnd)), oFont02n)
    EndIf          
		
	oPrint:Box(0590, 1520, 0680, 2310)
	oPrint:Say(0590, 1550, STR0029, oFont04) //"Nº Telefone"
	oPrint:Say(0620, 1550, hs_formTel(GBH->GBH_TEL), oFont02n)
	
		oPrint:Box(0690, 0030, 0780, 1000)
	oPrint:Say(0690, 0040, STR0030, oFont04) //"Município"
		oPrint:Say(0720, 0040, GBH->GBH_MUN, oFont02n)
	
		oPrint:Box(0690, 1010, 0780, 1110)
	oPrint:Say(0690, 1040, STR0031, oFont04) //"UF"
		oPrint:Say(0720, 1025, SubStr(GBH->GBH_EST,1,1) + "  " + SubStr(GBH->GBH_EST,2,1), oFont02n)
	
		oPrint:Box(0690, 1120, 0780, 1600)
	oPrint:Say(0690, 1150, STR0032, oFont04) //"CEP"
	oPrint:Say(0720, 1150, hs_formCep(GBH->GBH_CEP), oFont02n)
	
		oPrint:Box(0690, 1610, 0780, 1950)
	oPrint:Say(0690, 1640, STR0033, oFont04) //"Data de Nascimento"
		oPrint:Say(0720, 1640, DtoC(GBH->GBH_DTNASC), oFont02n)
	
	oPrint:Say(0750, 1970, STR0034, oFont04) //"SEXO"
	oPrint:Say(0690, 2085, STR0035, oFont04) //"Masc."
	oPrint:Say(0690, 2225, STR0036, oFont04) //"Fem."
	
		oPrint:Box(0720, 2050, 0780, 2175)
		oPrint:Line(0720, 2112, 0780, 2112)
		oPrint:Say(0740, 2140, "1", oFont04) //"1" - Masculino
	
		oPrint:Box(0720, 2185, 0780, 2310)
		oPrint:Line(0720, 2247, 0780, 2247)
		oPrint:Say(0740, 2275, "2", oFont04) //"2" - Feminino
	
		If GBH->GBH_SEXO == "0"
			oPrint:Say(0740, 2075, "X", oFont05) //Masculino
		Else
			oPrint:Say(0740, 2210, "X", oFont05) //Feminino
		EndIf
	
		oPrint:Box(0800, 0020, 3190, 2320)
	oPrint:Say(0830, 1050, STR0037, oFont03n) //"DECLARAÇÃO"
	oPrint:Say(1010, 0040, STR0038, oFont06) //"DECLARO QUE NO MÊS DE ______________________, O PACIENTE IDENTIFICADO ACIMA, FOI SUBMETIDO AOS PROCEDIMENTOS"
	oPrint:Say(1060, 0040, STR0039, oFont06) //"ABIXO RELACIONADOS, CONFORME ASSINATURAS(S) DO PACIENTE/RESPONSÁVEL ABAIXO."
	oPrint:Say(1010, 0600, cMes, oFont06)
		
	oPrint:Say(1300, 0040, "__________________, _____ de ___________________ de ________", oFont02n) //"__________________, _____ de ___________________ de ________"
	oPrint:Say(1340, 0500, STR0041, oFont04) //"Local e Data"
	oPrint:Say(1300, 0040, SubStr(AllTrim(SM0->M0_CIDCOB),1,13), oFont03n)
	oPrint:Say(1300, 0285, Str(Day(dDataBase)), oFont03n) //Dia
	oPrint:Say(1300, 0650, cMes, oFont03n) //Mes
	oPrint:Say(1300, 0980, Str(Year(dDataBase)), oFont03n) //Ano
		
    oPrint:Say(1500, 1500, "______________________________________________", oFont04) //"______________________________________________"
	oPrint:Say(1540, 1600, STR0047, oFont04) //"Assinatura/Carimbo do Diretor da Unidade"



	
	oPrint:Box(1700, 0070, 1790, 0540)
	oPrint:Say(1700, 0080, STR0042, oFont04) //"Código do Procedimento"
	oPrint:Box(1700, 0550, 1790, 2270)
	oPrint:Say(1700, 0560, STR0043, oFont04) //"Nome do Procedimento"

	

	oPrint:Say(1730, 0090, &(cTabela+"->"+cTabela+"_CODPRO"), oFont02n)	// Codigo do Procedimento
	cDesPro1 := Posicione('GA7', 1, xFilial('GA7') + &(cTabela+"->"+cTabela+"_CODPRO"), 'GA7_DESC')
	oPrint:Say(1730, 0570, cDesPro1, oFont02n) //"Atendimento de alta complexibilidade reabilitação física"
	
	oPrint:Say(1840, 0025, STR0044, oFont06) //"ATENÇÃO: ASSINAR APENAS UMA VEZ PARA PROCEDIMENTOS DE ÓRTESE, PRÓTESE E/OU MEIOS AUXILIARES DE LOCOMOÇÃO"
		
	oPrint:Box(1900, 0030, 3180, 2310) 
	oPrint:Say(1920, 0300, STR0045, oFont05) //"DATA"
	oPrint:Say(1920, 1300, STR0046, oFont05) //"ASSINATURA"
	
		//Linhas Horizontais
		oPrint:Line(1960, 0030, 1960, 2310) //1
		oPrint:Say(1980, 0050, "01", oFont04) //"01"
		oPrint:Line(2020, 0030, 2020, 2310) //2
		oPrint:Say(2040, 0050, "02", oFont04) //"02"
		oPrint:Line(2080, 0030, 2080, 2310) //3
		oPrint:Say(2100, 0050, "03", oFont04) //"03"
		oPrint:Line(2140, 0030, 2140, 2310) //4
		oPrint:Say(2160, 0050, "04", oFont04) //"04"
		oPrint:Line(2200, 0030, 2200, 2310) //5
		oPrint:Say(2220, 0050, "05", oFont04) //"05"
		oPrint:Line(2260, 0030, 2260, 2310) //6
		oPrint:Say(2280, 0050, "06", oFont04) //"06"
		oPrint:Line(2320, 0030, 2320, 2310) //7
		oPrint:Say(2340, 0050, "07", oFont04) //"07"
		oPrint:Line(2380, 0030, 2380, 2310) //8
		oPrint:Say(2400, 0050, "08", oFont04) //"08"
		oPrint:Line(2440, 0030, 2440, 2310) //9
		oPrint:Say(2460, 0050, "09", oFont04) //"09"
		oPrint:Line(2500, 0030, 2500, 2310) //10
		oPrint:Say(2520, 0050, "10", oFont04) //"10"
		oPrint:Line(2560, 0030, 2560, 2310) //11
		oPrint:Say(2580, 0050, "11", oFont04) //"11"
		oPrint:Line(2620, 0030, 2620, 2310) //12
		oPrint:Say(2640, 0050, "12", oFont04) //"12"
		oPrint:Line(2680, 0030, 2680, 2310) //13
		oPrint:Say(2700, 0050, "13", oFont04) //"13"
		oPrint:Line(2740, 0030, 2740, 2310) //14
		oPrint:Say(2760, 0050, "14", oFont04) //"14"
		oPrint:Line(2800, 0030, 2800, 2310) //15
		oPrint:Say(2820, 0050, "15", oFont04) //"15"
		oPrint:Line(2860, 0030, 2860, 2310) //16
		oPrint:Say(2880, 0050, "16", oFont04) //"16"
		oPrint:Line(2920, 0030, 2920, 2310) //17
		oPrint:Say(2940, 0050, "17", oFont04) //"17"
		oPrint:Line(2980, 0030, 2980, 2310) //18
		oPrint:Say(3000, 0050, "18", oFont04) //"18"
		oPrint:Line(3040, 0030, 3040, 2310) //19
		oPrint:Say(3060, 0050, "19", oFont04) //"19"
		oPrint:Line(3100, 0030, 3100, 2310) //20
		oPrint:Say(3120, 0050, "20", oFont04) //"20"
	
		//Linhas Verticais
		oPrint:Line(1900, 0100, 3180, 0100)
		oPrint:Line(1900, 0600, 3180, 0600)	
	
		oPrint:EndPage()	// Finaliza a pagina
	Next nO
EndIf

oPrint:Preview()	// Visualiza impressao grafica antes de imprimir

//oPrint:Print()		// Imprime Relatorio
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPR8802  ºAutor  ³Darcio R. Sporl     º Data ³  10/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Fonte criado para emitir o relatorio de Laudo medico para   º±±
±±º          ³emissao de APAC de reabilitacao fisica / ortese protese     º±±
±±º          ³e meios auxiliares de locomocao.                            º±±  
±±º          ³Atualizado em 25/03/2011                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAHSP                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HSPR8802()
Local nLinMax	:= 0
Local nColMax	:= 0
Local nLinIni	:= 0	// Linha Lateral (inicial) Esquerda
Local nColIni	:= 0	// Coluna Lateral (inicial) Esquerda
Local nColA4    := 0
Local nLinA4    := 0
Local cFileLogo
Local lPrinter     
Local nT		:= 0
Local nT1		:= 0
Local nT3		:= 0
Local n			:= 0
Local nO		:= 0
Local oFont02
Local oFont02n
Local oFont03n
Local oFont04
Local oFont05
Local nVolta    := 0
Local cMes		:= hs_getMes()
Local cConvenio	:= ""
Local cDesConv	:= ""
Local cCPFMed	:= ""
Local cNomMed	:= ""
Local aProc		:= {}
Local cCid10	:= ""
Local cDiaIn	:= ""
Local cObs		:= ""
Local nLinObs	:= 0
Local nObs		:= 0
Local aObs		:= {}
Local nLin		:= 0
Local lImprimiu	:= .F.
Local nLenEnd   := 0

If FunName() $ "HSPM24AA"		// Atendimento Ambulatorial
	cTabela := "GCY"
ElseIf FunName () $ "HSPAHM12"	// Solicitacao de APAC
	cTabela := "GK7"
EndIf

// Papél A4
nLinMax	:=	3200   
nColMax	:=	2330   
	
// Papél A4
oFont02		:= TFont():New("Arial", 11, 11, , .F., , , , .T., .F.) // Normal
oFont02n	:= TFont():New("Arial", 11, 11, , .T., , , , .T., .F.) // Negrito
oFont03n	:= TFont():New("Arial", 13, 13, , .T., , , , .T., .F.) // Negrito
oFont04		:= TFont():New("Arial", 08, 08, , .F., , , , .T., .F.) // Normal
oFont04n	:= TFont():New("Arial", 14, 14, , .T., , , , .T., .F.) // Negrito
oFont05		:= TFont():New("Arial", 09, 09, , .T., , , , .T., .F.) // Negrito
	
oPrint	:= TMSPrinter():New(STR0048) //"LAUDO MÉDICO PARA EMISSÃO DE APAC DE REABILITAÇÃO FÍSICA / ÓRTESE, PRÓTESE E MEIOS AUXILIARES DE LOCOMOÇÃO"                                                                                                                                                                                                                                                                                                                                                                                                        
	
oPrint:SetPortrait()	// Modo retrato
	
oPrint:SetPaperSize(9)// Papél A4
	
// Verifica se existe alguma impressora configurada para Impressao Grafica
lPrinter := oPrint:IsPrinterActive()
	
//If !lPrinter
//	oPrint:Setup()
//EndIf     

aADD(aProc, {&(cTabela+"->"+cTabela+"_CODPRO"), Posicione('GA7', 1, xFilial('GA7') + &(cTabela+"->"+cTabela+"_CODPRO"), 'GA7_DESC')})
	
DbSelectArea("GKA")
DbSetOrder(1)
DbSeek(xFilial("GKA") + GK7->GK7_SOLICI)
	
While GKA->(!Eof()) .AND. GKA->GKA_SOLICI == GK7->GK7_SOLICI
	aADD(aProc, {GKA->GKA_CODPRO, Posicione('GA7', 1, xFilial('GA7') + GKA->GKA_CODPRO, 'GA7_DESC')})
	GKA->(DbSkip())
End 
    
For nO := 1 To Len(aProc) Step 6

	nVolta  += 1
	nT      += 5
	nT1     += 2
	nT3     += 3
	
	nLinIni := 0
	nColIni := 0
	nColA4  := 0
	nLinA4  := 0
		
	oPrint:StartPage()		// Inicia uma nova pagina
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Box Principal                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box( 0010, 0010, nLinMax, nColMax)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega e Imprime Logotipo da Empresa                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	hs_LogoSus(@cFileLogo)
	
	oPrint:Box(0050, 0020, 0200, 0560)
	If File(cFilelogo)
		oPrint:SayBitmap(0090, 0040, cFileLogo, 0400, 0100)		// Tem que estar abaixo do RootPath
	EndIf 
	
	// Papél A4
	nColA4    := -0065
	
	oPrint:Box(0050, 0570, 0200, 1800)
	oPrint:Say(0060, 1235 + nColA4, STR0049, oFont03n,,,, 2) //"LAUDO MÉDICO PARA EMISSÃO DE APAC DE"
	oPrint:Say(0100, 1235 + nColA4, STR0050, oFont03n,,,, 2) //"REABILITAÇÃO FÍSICA / ÓRTESE, PRÓTESE E MEIOS"
	oPrint:Say(0140, 1235 + nColA4, STR0051, oFont03n,,,, 2) //"AUXILIARES DE LOCOMOÇÃO"
	
	oPrint:Box(0050, 1810, 0200, 2320)
	oPrint:Say(0080, 1850, STR0020, oFont04) //"Nº do Prontuário"
	oPrint:Say(00110, 1920 + nColA4, &(cTabela+"->"+cTabela+"_REGGER"), oFont04n)

	
//	DbSelectArea("GK7")
//	DbSetOrder(3)
	If !Empty(GK7->GK7_SOLICI) //DbSeek(xFilial("GK7") + &(cTabela+"->"+cTabela+"_REGATE"))
		MsBar3( 'CODE128', 0.7 , 17.5, Alltrim(GK7->GK7_SOLICI), oPrint, .F., , .T., 0.015, 0.6, .F., 'TAHOMA', 'B', .F. )
		oPrint:Say(0165, 2180 + nColA4, Alltrim(GK7->GK7_SOLICI), oFont04) //
	EndIf	
	
	oPrint:Box(0210, 0020, 0350, 2320)
	oPrint:Say(0210, 0040, STR0021, oFont04) //"Identificação da Unidade"
	oPrint:Box(0240, 0030, 0340, 1650)
	oPrint:Say(0240, 0040, STR0022, oFont04) //"Nome"
	oPrint:Say(0270, 0040, SM0->M0_NOMECOM, oFont02n)
	oPrint:Box(0240, 1660, 0340, 2310)

	oPrint:Say(0240, 1965 + nColA4, STR0023, oFont04) //"CNPJ"
	oPrint:Say(0270, 1685, hs_formCnp(SM0->M0_CGC), oFont02n)
	
	oPrint:Box(0360, 0020, 0790, 2320)
	oPrint:Say(0360, 0040, STR0024, oFont04) //"Dados do Paciente"
	
	DbSelectArea("GBH")
	DbSetOrder(1)
	DbSeek(xFilial("GBH") + &(cTabela+"->"+cTabela+"_REGGER"))
	
	oPrint:Box(0390, 0030, 0480, 2310)
	oPrint:Say(0390, 0040, STR0025, oFont04) //"Nome do Paciente"
	oPrint:Say(0420, 0040, GBH->GBH_NOME, oFont02n)
	
	oPrint:Box(0490, 0030, 0580, 0700)
	oPrint:Say(0490, 0040, STR0026, oFont04) //"CPF"
	oPrint:Say(0520, 0040, hs_formCpf(GBH->GBH_CPF), oFont02n)
	
	oPrint:Box(0490, 0710, 0580, 2310)
	oPrint:Say(0490, 0730, STR0027, oFont04) //"Nome da Mãe ou Responsável"
	oPrint:Say(0520, 0730, GBH->GBH_NOMMAE, oFont02n)
	
	oPrint:Box(0590, 0030, 0680, 1510)
	oPrint:Say(0590, 0040, STR0028, oFont04) //"Endereço (Logradouro, nº, complemento, bairro)"
	If Len(AllTrim(GBH->GBH_END))+Len(AllTrim(GBH->GBH_NUM))+Len(AllTrim(GBH->GBH_COMPLE))+Len(AllTrim(GBH->GBH_BAIRRO)) <= 64
	    oPrint:Say(0620, 0040, hs_formEnd(GBH->GBH_END,GBH->GBH_NUM,GBH->GBH_COMPLE,GBH->GBH_BAIRRO), oFont02n)
	Else
	    nLenEnd := Len(AllTrim(GBH->GBH_END))+Len(AllTrim(GBH->GBH_NUM))+Len(AllTrim(GBH->GBH_COMPLE))    
	    oPrint:Say(0620, 0040, hs_formEnd(GBH->GBH_END,GBH->GBH_NUM,GBH->GBH_COMPLE,SubStr(AllTrim(GBH->GBH_BAIRRO),1,64-nLenEnd)), oFont02n)
    EndIf          
	
	oPrint:Box(0590, 1520, 0680, 2310)
	oPrint:Say(0590, 1550, STR0029, oFont04) //"DDD - Nº Telefone"
	oPrint:Say(0620, 1550, hs_formTel(GBH->GBH_TEL), oFont02n)

	oPrint:Box(0690, 0030, 0780, 1000)
	oPrint:Say(0690, 0040, STR0030, oFont04) //"Município"
	oPrint:Say(0720, 0040, GBH->GBH_MUN, oFont02n)

	oPrint:Box(0690, 1010, 0780, 1110)
	oPrint:Say(0690, 1040, STR0031, oFont04) //"UF"
	oPrint:Say(0720, 1025, SubStr(GBH->GBH_EST,1,1) + "  " + SubStr(GBH->GBH_EST,2,1), oFont02n)

	oPrint:Box(0690, 1120, 0780, 1600)
	oPrint:Say(0690, 1150, STR0032, oFont04) //"CEP"
	oPrint:Say(0720, 1150,  hs_formCep(GBH->GBH_CEP), oFont02n)

	oPrint:Box(0690, 1610, 0780, 1950)
	oPrint:Say(0690, 1640, STR0033, oFont04) //"Data de Nascimento"
	oPrint:Say(0720, 1640, DtoC(GBH->GBH_DTNASC), oFont02n)

	oPrint:Say(0750, 1970, STR0034, oFont04) //"SEXO"
	oPrint:Say(0690, 2085, STR0035, oFont04) //"Masc."
	oPrint:Say(0690, 2225, STR0036, oFont04) //"Fem."

	oPrint:Box(0720, 2050, 0780, 2175)
	oPrint:Line(0720, 2112, 0780, 2112)
	oPrint:Say(0740, 2140, "1", oFont04) //"1" - Masculino

	oPrint:Box(0720, 2185, 0780, 2310)
	oPrint:Line(0720, 2247, 0780, 2247)
	oPrint:Say(0740, 2275, "2", oFont04) //"2" - Feminino

	If GBH->GBH_SEXO == "0"
		oPrint:Say(0740, 2075, "X", oFont05) //Masculino
	Else
		oPrint:Say(0740, 2210, "X", oFont05) //Feminino
	EndIf
    
	oPrint:Box(0800, 0020, 1550, 2320)
	oPrint:Say(0800, 0040, STR0052, oFont04) //"Dados da Solicitação"
		
	oPrint:Box(0830, 0030, 0920, 0500)
	oPrint:Say(0830, 0040, STR0042, oFont04) //"Código do Procedimento"
	oPrint:Box(0830, 0510, 0920, 2310)
	oPrint:Say(0830, 0520, STR0043, oFont04) //"Nome do Procedimento"
	
	oPrint:Box(0930, 0030, 1020, 0500)
	oPrint:Say(0930, 0040, STR0042, oFont04) //"Código do Procedimento"
	oPrint:Box(0930, 0510, 1020, 2310)
	oPrint:Say(0930, 0520, STR0043, oFont04) //"Nome do Procedimento"
	
	oPrint:Box(1030, 0030, 1120, 0500)
	oPrint:Say(1030, 0040, STR0042, oFont04) //"Código do Procedimento"
	oPrint:Box(1030, 0510, 1120, 2310)
	oPrint:Say(1030, 0520, STR0043, oFont04) //"Nome do Procedimento"
	
	oPrint:Box(1130, 0030, 1220, 0500)
	oPrint:Say(1130, 0040, STR0042, oFont04) //"Código do Procedimento"
	oPrint:Box(1130, 0510, 1220, 2310)
	oPrint:Say(1130, 0520, STR0043, oFont04) //"Nome do Procedimento"
	
	oPrint:Box(1230, 0030, 1320, 0500)
	oPrint:Say(1230, 0040, STR0042, oFont04) //"Código do Procedimento"
	oPrint:Box(1230, 0510, 1320, 2310)
	oPrint:Say(1230, 0520, STR0043, oFont04) //"Nome do Procedimento"	

	oPrint:Box(1330, 0030, 1420, 0500)
	oPrint:Say(1330, 0040, STR0042, oFont04) //"Código do Procedimento"
	oPrint:Box(1330, 0510, 1420, 2310)
	oPrint:Say(1330, 0520, STR0043, oFont04) //"Nome do Procedimento"		
	
	If nO <= Len(aProc)
		oPrint:Say(0870, 0040, aProc[nO,1], oFont02n)
		oPrint:Say(0870, 0530, aProc[nO,2], oFont02n)
	EndIf

	If (nO + 1) <= Len(aProc)
		oPrint:Say(0970, 0040, aProc[nO + 1,1], oFont02n)
		oPrint:Say(0970, 0530, aProc[nO + 1,2], oFont02n)
	EndIf
	
	If (nO + 2) <= Len(aProc)
		oPrint:Say(1070, 0040, aProc[nO + 2,1], oFont02n)
		oPrint:Say(1070, 0530, aProc[nO + 2,2], oFont02n)
	EndIf
	
	If (nO + 3) <= Len(aProc)
		oPrint:Say(1170, 0040, aProc[nO + 3,1], oFont02n)
		oPrint:Say(1170, 0530, aProc[nO + 3,2], oFont02n)
	EndIf
	
	If (nO + 4) <= Len(aProc)
		oPrint:Say(1270, 0040, aProc[nO + 4,1], oFont02n)
		oPrint:Say(1270, 0530, aProc[nO + 4,2], oFont02n)
	EndIf
	
	If (nO + 5) <= Len(aProc)
		oPrint:Say(1370, 0040, aProc[nO + 5,1], oFont02n)
		oPrint:Say(1370, 0530, aProc[nO + 5,2], oFont02n)
	EndIf     
	
	oPrint:Box(1450, 0030, 1540, 0500)
	oPrint:Say(1450, 0040, STR0053, oFont04)//"CPF do Médico"
	oPrint:Box(1450, 0510, 1540, 2310)
	oPrint:Say(1450, 0520, STR0054, oFont04)//"Nome do Médico"
	
	cCPFMed := Posicione("SRA",11,xFilial("SRA") + &(cTabela+"->"+cTabela+"_CRMSOL"), "RA_CIC")
	cNomMed := Posicione("SRA",11,xFilial("SRA") + &(cTabela+"->"+cTabela+"_CRMSOL"), "RA_NOMECMP")
	
	oPrint:Say(1480, 0040,  hs_formCpf(cCPFMed), oFont02n)
	oPrint:Say(1480, 0530, cNomMed, oFont02n)
                             

	oPrint:Box(1600, 0020, 2910, 2320)
	oPrint:Say(1600, 0800, STR0055, oFont02)//"JUSTIFICATIVA DO PROCEDIMENTO"
	
	oPrint:Box(1640, 0030, 1790, 1950)
	oPrint:Say(1645, 0040, STR0056, oFont04)//"DIAGNÓSTICO DA INCAPACIDADE"
	oPrint:Box(1640, 1960, 1790, 2310)
	oPrint:Say(1645, 1990, STR0057, oFont04)//CID10
	
	oPrint:Say(1900, 0040, STR0058, oFont02)//"OBSERVAÇÕES:"
	
	cDiaIn	:= Posicione("GK8",1,xFilial("GK8") + GK7->GK7_SOLICI + "SUS099" + "SUS015" + "SUS074", "GK8_RESCAR")
	cCid10	:= Posicione("GK8",1,xFilial("GK8") + GK7->GK7_SOLICI + "SUS099" + "SUS015" + "SUS075", "GK8_RESCAR")
	cObs	:= Posicione("GK8",1,xFilial("GK8") + GK7->GK7_SOLICI + "SUS099" + "SUS015" + "SUS076", "GK8_RESMEM")
	nLinObs	:= MLCOUNT(cObs, , , )

	aObs	:= {}	
	For nObs := 1 To nLinObs
		aADD(aObs,{MEMOLINE(cObs, , nObs, )})
	Next nObs
	
	oPrint:Say(1690, 0040, cDiaIn, oFont02n)
	oPrint:Say(1690, 1990, cCid10, oFont02n)
	
	nLin := 1940
	For nObs := 1 To Len(aObs)
		nLin += 0040
		oPrint:Say(nLin, 0040, aObs[nObs,1], oFont02n)
	Next nObs
	
	oPrint:Box(2920, 0020, 3190, 2320)
	
	oPrint:Say(2960, 0150, STR0045, oFont02)//DATA
	oPrint:Line(3150,0040,3150,0380)	
	oPrint:Line(3150,0125,3100,0145)
	oPrint:Line(3150,0210,3100,0230)
	
	oPrint:Box(2930, 0400, 3180, 2310)
	oPrint:Say(2960, 0440, STR0059, oFont02)//"ASSINATURA E CARIMBO DO MÉDICO"

	oPrint:EndPage()	// Finaliza a pagina
Next nO

oPrint:Preview()	// Visualiza impressao grafica antes de imprimir

//oPrint:Print()		// Imprime Relatorio
	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VALPERSUS ºAutor  ³Darcio R. Sporl     º Data ³  07/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a descricao do CID do questionario Justificativa do º±±
±±º          ³Procedimento.                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAHSP                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HS_VALPERSUS()
Local cCampo := ReadVar()

If "SUS075" $ cCampo .AND. !Empty(&(cCampo))
	M->PER_SUS074 := Posicione("GAS", 1,xFilial("GAS") + M->PER_SUS075, "GAS_PATOLO")
EndIf                  

Return(.T.)
