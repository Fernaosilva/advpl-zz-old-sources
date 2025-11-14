#INCLUDE "sm2a070.ch"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SM2A070  ³ Autor ³ Fernando Machima      ³ Data ³ 15-02-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutencao dos Impostos Variaveis                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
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
Function SM2A070()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta un aRotina propio                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina := {{STR0005,"AxPesqui",0,1},;  //"Pesquisar"
                    {STR0006,"AxVisual",0,2},;  //"Visualizar"
                    {STR0007,"AxAltera",0,2}}  //"Alterar"

dbSelectArea("SFB")
dbSetOrder(1)
mBrowse("SFB",STR0001,aRotina,,,,,) //"Impuestos Variables"

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CriaSFB   ³ Autor ³ Fernando Machima      ³ Data ³ 15/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para carga automatica de Impostos(Localizacoes)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CriaSFB()								                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CriaSFB()

LOCAL aArea := GetArea()
LOCAL aRecnoSFB := {}
LOCAL nI 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o arquivo estiver vazio faz a carga com todos os registros ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SFB->(RecCount()) == 0	
	If cPaisLoc == "ARG"
		AAdd(aRecnoSFB,{"IVA",STR0008,"1","SM2xIVA            ","SM4xIVA            ", 21.00,"2"}) //"IVA - REGIMEN GENERAL         "
		AAdd(aRecnoSFB,{"IV1",STR0009,"1","SM2xIVA            ","SM4xIVA            ", 10.50,"2"}) //"IVA - R.G. BIENES DE CAPITAL  "
		AAdd(aRecnoSFB,{"IV2",STR0010,"2","SM2xIV2            ","SM4xIV2            ", 10.50,"2"}) //"IVA - RESPONSABLE NO INSCRIPTO"
		AAdd(aRecnoSFB,{"IV7",STR0011,"3","SM2xIVA            ","SM4xIVA            ", 27.00,"2"}) //"IVA - SERVICIOS               "
		AAdd(aRecnoSFB,{"IBP",STR0012,"5","SM2xIBP            ","SM4xIBP            ", 1.50 ,"1"}) //"PERC.INGR.BRUTOS RG.672/95 CF "
		AAdd(aRecnoSFB,{"IB2",STR0013,"6","SM2xIB2            ","SM4xIB2            ", 2.00 ,"1"}) //"PERC.INGR.BRUTOS RG. 38/95 BA "
		AAdd(aRecnoSFB,{"IV3",STR0014,"7","SM2xIVA            ","SM4xIVA            ", 10.50,"2"}) //"IVA - REGIMEN ESPECIAL        "
	   	AAdd(aRecnoSFB,{"IV8",STR0015,"8","SM2xIVA            ","SM4xIVA            ", 2.00 ,"2"}) //"IVA - ADICIONAL IMPORTACIONES "                                                                                                                         	   	
	    AAdd(aRecnoSFB,{"PGA",STR0051,"5","SM2xIVA            ","SM4xIVA            ", 3.00 ,"2"}) //"PERCEPCAO GANANCIAS           "
	    AAdd(aRecnoSFB,{"IVP",STR0052,"4","SM2xIVP            ","SM4xIVP            ", 1.50 ,"1"})	 //"PERCEPCAO IVA RG.3337         "
//	    AAdd(aRecnoSFB,{"IB3",STR0053,"5","                   ","SM4xIB3            ", 1.50 ,"1"})	 //"PERC. INGRESSOS BRUTOS RG. SL "         
	ElseIf cPaisLoc == "CHI"
		AADD(aRecnoSFB,{"IVA",STR0016,"1","SM2IVA            ","SM4IVA             ",18.00}) //"IVA - REGIMEN GENERAL          "
		AADD(aRecnoSFB,{"IVC",STR0017,"2","SM2IVAI           ","SM4IVAI            ",18.00}) //"IVA - INCLUIDO                 "
		AADD(aRecnoSFB,{"RET",STR0018,"3","SM2RIVA           ","SM4RIVA            ", 0.00})		 //"RETENCION DE IVA         "
	ElseIf cPaisLoc == "PAR"
		AADD(aRecnoSFB,{"IVA",STR0016,"1","SM2IVA             ","SM4IVA             ",10.00}) //"IVA - REGIMEN GENERAL          "
		AADD(aRecnoSFB,{"IVC",STR0017,"2","SM2IVAI            ","SM4IVAI            ",10.00}) //"IVA - INCLUIDO                 "
		AADD(aRecnoSFB,{"RET",STR0019,"3","SM2RIVA            ","SM4RIVA            ",10.00}) //"IVA RETENIDO                   "
		AADD(aRecnoSFB,{"RIR",STR0020,"4","SM2RIR             ","SM4RIR             ",5.00 }) //"RETENCION DE IMPUESTO DE RENTA "
	ElseIf cPaisLoc == "MEX"
		AADD(aRecnoSFB,{"IVA",STR0021,"1","SM2IVA             ","SM4IVA             ",15.00}) //"IVA ESTANDAR                   "
		AADD(aRecnoSFB,{"IVE",STR0022,"1","                   ","SM4IVE             ",0.00 }) //"IVA - EXPORTACION              "
		AADD(aRecnoSFB,{"IVS",STR0023,"1","SM2IVS             ","SM4IVS             ",15.00}) //"IVA - PRESTACION DE SERVICIOS  "
		AADD(aRecnoSFB,{"IVI",STR0024,"1","SM2IVI             ","                    ",15.00}) //"IVA - IMPORTACION              "
		AADD(aRecnoSFB,{"IVF",STR0025,"1","SM2IVF             ","SM4IVF             ",10.00}) //"IVA - ZONA FRONTERIZA          "
		AADD(aRecnoSFB,{"RIV",STR0018,"2","SM2RIV             ","                    ",66.667}) //"RETENCION DE IVA               "
		AADD(aRecnoSFB,{"REF",STR0026,"2","SM2REF             ","SM4REF             ",4.00 }) //"RETENCION DE FLETE             "
		AADD(aRecnoSFB,{"IRS",STR0027,"3","SM2IRS             ","                    ",10.00}) //"IRS - SERVICIO                 "
		AADD(aRecnoSFB,{"IVC",STR0017,"4","SM2IVAI            ","SM4IVAI            ",15.00}) //"IVA - INCLUIDO                 "
		AADD(aRecnoSFB,{"IPS",STR0028,"5","SM2IPS             ","SM4IPS             ", 0.00})//"IESPS - PRODUCCION Y SERVICIOS "
	    AADD(aRecnoSFB,{"SUN",STR0050,"6","SM2SUN             ","SM4SUN             ", 5.00})  //"IMP.COMERC. DE BENS/SERV.SUNT."         		
	    AADD(aRecnoSFB,{"SUC",STR0054,"4","SM2SUNI            ","SM4SUNI            ", 5.00})	//"SUN - INCLUIDO                "   
	ElseIf cPaisLoc == "POR"
		AADD(aRecnoSFB,{"ARB",STR0029,"1","SM2ARB             ","SM4ARB             ",5.00 }) //"IMPUESTO DEL ARBITRIO          "
		AADD(aRecnoSFB,{"SRV",STR0030,"2","SM2SRV             ","SM4SRV             ",0.00 }) //"IMPUESTO DE SERVICIOS          "
		AADD(aRecnoSFB,{"ACE",STR0031,"3","SM2ACE             ","SM4ACE             ",4.00 }) //"IMPUESTO DE ACEITE             "
	ElseIf cPaisLoc == "EUA"
		AADD(aRecnoSFB,{"STX",STR0032,"1","SM2STX             ","SM4STX             ",0.00 ,"1" }) //"IMPUESTO DE VENTAS             "
	ElseIf cPaisLoc == "COL"
		AADD(aRecnoSFB,{"IV1",STR0033,"1","SM2IVA             ","SM4IVA             ",16.00,"2"}) //"IVA DE 16%                     "
		AADD(aRecnoSFB,{"IV2",STR0034,"1","SM2IVA             ","SM4IVA             ",7.50 ,"2"}) //"IVA DE 7.5%                    "
		AADD(aRecnoSFB,{"IVA",STR0035,"1","SM2IVA             ","SM4IVA             ",10.00,"2"}) //"IVA 10%                        "
		AADD(aRecnoSFB,{"RV0",STR0018,"2","SM2RIVA            ","SM4RIVA            ",50.00,"2"}) //"RETENCION DE IVA               "
		AADD(aRecnoSFB,{"ICA",STR0036,"3","SM2ICA             ","SM4ICA             ",0.00 ,"2"}) //"CALCULO DE ICA                 "
		AADD(aRecnoSFB,{"RF0",STR0037,"4","SM2IRF             ","SM4IRF             ",0.00 ,"1"}) //"RETENCION DE FUENTE            "
		AADD(aRecnoSFB,{"TIM",STR0038,"5","SM2TIM             ","SM2TIM             ",1.50 ,"2"}) //"TIMBRE                         "
		AADD(aRecnoSFB,{"ICA",STR0055,"3","SM2ICA             ","SM4ICA             ",0.00 ,"1"}) //"CALCULO DE ICA                 "			         
	ElseIf cPaisLoc == "URU"
		AADD(aRecnoSFB,{"IVA",STR0039,"1","SM2IVA             ","SM4IVA             ",14.00,"2"}) //"IVA - REGIMEN GENERAL 14%      "
		AADD(aRecnoSFB,{"IV2",STR0040,"2","SM2IVA             ","SM4IVA             ",23.00,"2"}) //"IVA - REGIMEN GENERAL 23%      "
		AADD(aRecnoSFB,{"COF",STR0041,"3","SM2COF             ","SM4COF             ",3.00 ,"2"}) //"C.O.F.I.S. 3%                  "
		AADD(aRecnoSFB,{"IMS",STR0042,"4","SM2IMS             ","SM4IMS             ",0.00 ,"2"}) //"IMESI                          "
		AADD(aRecnoSFB,{"BA1",STR0056,"5","SM2BA1             ","SM4BA1             ", 0.00,"2"}) //"IMEBA PRINCIPAL                "           
		AADD(aRecnoSFB,{"BA2",STR0057,"6","SM2BA_ADI          "	,"SM4BA_ADI          ", 0.20,"2"}) //"IMEBA ADICIONAL (Art. 8)       "
		AADD(aRecnoSFB,{"BA3",STR0058,"7","SM2BA_ADI          "	,"SM4BA_ADI          ", 0.40,"2"}) //"IMEBA ADICIONAL (Art. 9)       "
		AADD(aRecnoSFB,{"IV3",STR0059,"1","SM2IVAI            ","SM4IVAI            ",14.00,"2"}) //"IVA INCLUIDO 14%               "
		AADD(aRecnoSFB,{"IV4",STR0060,"2","SM2IVAI            ","SM4IVAI            ",23.00,"2"}) //"IVA INCLUIDO 23%               "
		AADD(aRecnoSFB,{"CFI",STR0061,"3","SM2COFI            ","SM4COFI            ", 3.00,"2"}) //"C.O.F.I.S. INCLUIDO 3%         "
		AADD(aRecnoSFB,{"FIS",STR0062,"8","SM2FIS             ","SM4FIS             ", 1.00,"2"}) //"FUNDO DE INSPECAO SANITARIA    "
		AADD(aRecnoSFB,{"INC",STR0063,"9","SM2INC             ","SM4INC             ", 0.70,"2"}) //"IMPOSTO NACIONAL DE CARNES     "
		AADD(aRecnoSFB,{"PFI",STR0064,"A","SM2PFI             ","SM4PFI             ",30.00,"2"}) //"PERCEPCAO FIXA SOBRE IVA       "
		AADD(aRecnoSFB,{"PVI",STR0065,"B","SM2PVI             ","SM4PVI             ",14.00,"2"}) //"PERCEPCAO VARIAVEL SOBRE IVA   "           
		AADD(aRecnoSFB,{"TCF",STR0066,"C","SM2TCF             ","                   ",00.00,"2"}) //"TAXA DE CONTROLE DE FAENA      "
		AADD(aRecnoSFB,{"RIV",STR0067,"D","SM2RIV             ","                   ",60.00,"2"}) //"RETENCAO DE IVA FRETE          "
		AADD(aRecnoSFB,{"SCB",STR0068,"E","SM2SCB             ","SM4SCB             ",00.00,"2"}) //"SEGURO CONTRA BRUCELOSIS       "					
	ElseIf cPaisLoc == "DOM"
		AADD(aRecnoSFB,{"ITB",STR0043,"1","SM2ITB             ","SM4ITB             ",12.00}) //"TRANS.BIENES IND.SERVICIOS     "
		AADD(aRecnoSFB,{"ISS",STR0044,"2","SM2ISE             ","SM4ISE             ",10.00}) //"IMPUESTO SOBRE SERVICIO        "
		AADD(aRecnoSFB,{"ISC",STR0045,"3","SM2ISC             ","SM4ISC             ",0.00 }) //"IMPUESTO SELECTIVO DE CONSUMO  "
	ElseIf cPaisLoc == "VEN"
		AADD(aRecnoSFB,{"IVA",STR0017,"1","SM2IVAI            ","SM4IVAI            ",14.50}) //"IVA - INCLUIDO                 "
	ElseIf cPaisLoc == "PER"
		AADD(aRecnoSFB,{"IGV",STR0046,"1","SM2IGV             ","SM4IGV             ",18.00}) //"IGV - REGIMEN GENERAL          "
	ElseIf cPaisLoc == "COS"
		AADD(aRecnoSFB,{"IVA",STR0047,"1","SM2IVA             ","SM4IVA             ",13.00}) //"IVA DISCRIMINADO               "
		AADD(aRecnoSFB,{"IVC",STR0048,"2","SM2IVAI            ","SM4IVAI            ",13.00}) //"IVA INCLUIDO                   "
		AADD(aRecnoSFB,{"ISS",STR0049,"3","SM2ISE             ","SM4ISE             ",10.00}) //"ISS - IMPUESTO SOBRE SERVICIOS "
	EndIf
	
	If Len(aRecnoSFB) > 0
		DbSelectArea("SFB")
		DbSetOrder(1)
		For nI := 1 To Len(aRecnoSFB)
			If !DbSeek(xFilial("SFB")+aRecnoSFB[nI][1])
				RecLock("SFB",.T.)
				SFB->FB_CODIGO	   := aRecnoSFB[nI][1]
				SFB->FB_DESCR 	   := aRecnoSFB[nI][2]
				SFB->FB_CPOIMP	   := aRecnoSFB[nI][3]
				SFB->FB_FORMENT    := aRecnoSFB[nI][4]
				SFB->FB_FORMSAI    := aRecnoSFB[nI][5]
				SFB->FB_ALIQ	   := aRecnoSFB[nI][6]
				If Len(aRecnoSFB[nI]) > 6 .And. FieldPos("FB_TABELA") > 0
				   SFB->FB_TABELA  := aRecnoSFB[nI][7]				   
				EndIf
				SFB->FB_FILIAL     := xFilial("SFB")
				MsUnlock()
			EndIf
		Next nI
	EndIf
EndIf

RestArea(aArea)

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2A070Form³ Autor ³ Fernando Machima      ³ Data ³ 19/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a existencia do programa de calculo de Impostos(Loc)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M2A070Form()								                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A070Form()
LOCAL cProg :=&(ReadVar())
LOCAL lRet  := FindFunction(AllTrim(cProg))

If !lRet .And. !Empty(cProg)
   HELP(2,"NOEXIST",STR0003,STR0004)  //"Programa inexistente"###"Verificar se o programa para calcular impostos esta digitado corretamente"
EndIf

Return (lRet)
