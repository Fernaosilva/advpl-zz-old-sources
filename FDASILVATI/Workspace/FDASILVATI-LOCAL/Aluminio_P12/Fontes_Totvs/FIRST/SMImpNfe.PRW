#INCLUDE "SMImpNfe.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "FILEIO.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SMImpNfe   ºAutor  ³Daniel A.M.Moreira  º Data ³ 30/08/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Le o arquivo de retorno da Prefeitura Municipal de Sao Pauloº±±
±±º          ³/ Resende referente as informacoes da Nota Fiscal Eletronicaº±±
±±º          ³Legislacao: Lei no. 14.097 de 08/12/2005 (Sao Paulo - SP)   º±±
±±º          ³Legislacao: Lei no. 2.604 de 01/08/2007 (Resende - RJ)      º±±
±±º          ³Legislacao: Lei no. 1.090 de 29/12/2006 (Manaus - AM)       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaFis                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SMImpNfe()                     

Local aArqTmp	:= {}
Local aCarga	:= {}

Local cTitulo	:= ""
Local cErro		:= ""
Local cSolucao	:= ""
Local cCampos	:= ""     

Local lCarga 	:= .F.

Local oReport

Private aFilInfo   := FWFilManut(cFilAnt) 
Private lResende   := Iif(GetMv("MV_ESTADO") == "RJ" .And. Alltrim(aFilInfo[3][1][7]) == "RESENDE",.T.,.F.)
Private lManaus	   := Iif(GetMv("MV_ESTADO") == "AM" .And. Alltrim(aFilInfo[3][1][7]) == "MANAUS",.T.,.F.)
Private lSAndre    := Iif(GetMv("MV_ESTADO") == "SP" .And. Alltrim(aFilInfo[3][1][7]) == "SANTO ANDRE",.T.,.F.)
Private lEspSanto  := Iif(GetMv("MV_ESTADO") == "ES" .And. Alltrim(aFilInfo[3][1][7]) == "VITORIA",.T.,.F.)
Private lRecife	   := Iif(GetMv("MV_ESTADO") == "PE" .And. Alltrim(aFilInfo[3][1][7]) == "RECIFE",.T.,.F.)
Private lMacae	   := Iif(GetMv("MV_ESTADO") == "RJ" .And. Alltrim(aFilInfo[3][1][7]) $ "MACAE/MACAÉ",.T.,.F.)
Private lJoinville := Iif(GetMv("MV_ESTADO") == "SC" .And. Alltrim(aFilInfo[3][1][7]) == "JOINVILLE",.T.,.F.)
Private lBarueri   := Iif(GetMv("MV_ESTADO") == "SP" .And. Alltrim(aFilInfo[3][1][7]) == "BARUERI",.T.,.F.)
Private lTamCpo	   := .F.
                      
If SF1->(FieldPos("F1_NFELETR")) == 0
	cCampos +=  "F1_NFELETR - "
Endif
If SF1->(FieldPos("F1_EMINFE")) == 0
	cCampos +=  "F1_EMINFE - "
Endif
If SF1->(FieldPos("F1_HORNFE")) == 0
	cCampos += "F1_HORNFE - "
Endif
If SF1->(FieldPos("F1_CODNFE")) == 0
	cCampos += "F1_CODNFE - "
Endif
If SF1->(FieldPos("F1_CREDNFE")) == 0
	cCampos += "F1_CREDNFE - "
Endif
If SF2->(FieldPos("F2_NFELETR")) == 0
	cCampos += "F2_NFELETR - "
Endif
If SF2->(FieldPos("F2_EMINFE")) == 0
	cCampos += "F2_EMINFE - "
Endif
If SF2->(FieldPos("F2_HORNFE")) == 0
	cCampos += "F2_HORNFE - "
Endif
If SF2->(FieldPos("F2_CODNFE")) == 0
	cCampos += "F2_CODNFE - "
Endif
If SF2->(FieldPos("F2_CREDNFE")) == 0
	cCampos += "F2_CREDNFE - "
Endif
If SF3->(FieldPos("F3_NFELETR")) == 0
	cCampos += "F3_NFELETR - "
Endif
If SF3->(FieldPos("F3_EMINFE")) == 0
	cCampos += "F3_EMINFE - "
Endif
If SF3->(FieldPos("F3_HORNFE")) == 0
	cCampos += "F3_HORNFE - "
Endif
If SF3->(FieldPos("F3_CODNFE")) == 0
	cCampos += "F3_CODNFE - "
Endif
If SF3->(FieldPos("F3_CREDNFE")) == 0
	cCampos += "F3_CREDNFE - "
Endif
If AliasIndic("SFT")
	If SFT->(FieldPos("FT_NFELETR")) == 0
		cCampos += "FT_NFELETR - "
	Endif
	If SFT->(FieldPos("FT_EMINFE")) == 0
		cCampos += "FT_EMINFE - "
	Endif
	If SFT->(FieldPos("FT_HORNFE")) == 0
		cCampos += "FT_HORNFE - "
	Endif
	If SFT->(FieldPos("FT_CODNFE")) == 0
		cCampos += "FT_CODNFE - "
	Endif
	If SFT->(FieldPos("FT_CREDNFE")) == 0
		cCampos += "FT_CREDNFE - "
	Endif
Endif
					
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Somente efetua o processamento se todas as implementacoes da ³
//³Nota Fiscal Eletronica tiverem sido feitas.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If AliasIndic("SFT") .And. Empty(cCampos)
	If SMImpWiz()	   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrega no arquivo temporario as informacoes do arquivo de retorno³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Processa({|| aCarga := SMImpLe(@aArqTmp)})
		lCarga := aCarga[01]   
		If lCarga
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza tabelas com as informacoes do retorno³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Processa({|| SmImpAtu(aCarga[02])})
			 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime o relatorio de conferencia personalizavel   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//oReport := ReportDef()
			//oReport:PrintDialog()
			RelImp()
		Else
			cTitulo 	:= STR0028		//"Importação não realizada"	
			cErro		:= STR0029		//"A importação do arquivo de retorno não foi realizada "
			cErro		+= STR0030		//"por não existirem informações de retorno no arquivo "
			cErro		+= STR0031		//"texto informado. "
			cSolucao	:= STR0032		//"Verifique se o arquivo de retorno informado nas "
			cSolucao	+= STR0033		//"perguntas da rotina é o enviado pela prefeitura "
			cSolucao	+= STR0034		//"e processe esta rotina novamente."
			xMagHelpFis(cTitulo,cErro,cSolucao)
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Excluindo o arquivo temporario criado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea(aArqTmp[1,2])
		dbCloseArea()
		Ferase(aArqTmp[1,1]+GetDBExtension())
		Ferase(aArqTmp[1,1]+OrdBagExt())
	Endif
Else
	cTitulo 	:= STR0018 				//"Implementação não efetuada"	
	cErro		:= STR0019 				//"A implementação do processo da Nota "
	cErro		+= STR0020 				//"Fiscal Eletrônica não foi efetuada corretamente, "
	cErro		+= STR0021 				//"visto que existem tabelas e campos que "
	cErro		+= STR0022 				//"não estão disponíveis no dicionário de dados."
	If !AliasIndic("SFT")
		cErro		+= STR0026 			//"Tabela SFT "
	Endif
	cErro		+= STR0027 + cCampos 	//"Campos: "
	cSolucao	:= STR0023 				//"verifique a documentação que acompanha a rotina e "
	cSolucao	+= STR0024 				//"execute todos os procedimentos indicados e processe "
	cSolucao	+= STR0025 				//"esta rotina novamente."
	xMagHelpFis(cTitulo,cErro,cSolucao)
Endif

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SMImpWiz   ºAutor  ³  Daniel A.M.Moreira  º Data ³ 30/08/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a wizard com as perguntas a rotina de importacao        º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SMImpNfe                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SMImpWiz()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao das variaveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aTxtPre 		:= {}
Local aPaineis 		:= {}

Local cTitObj1		:= ""                
Local cMask			:= Replicate("X",245)
	
Local nPos			:= 0
	
Local lRet			:= 0
Local cCab			:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o cabecalho, de acordo com o Municipio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case lResende
		cCab := "Prefeitura Municipal de Resende"
	Case lManaus
		cCab := "Prefeitura Municipal de Manaus"
	Case lSAndre
		cCab := "Prefeitura Municipal de Santo Andre"
	Case lEspSanto 
		cCab := "Prefeitura Municipal de Vitoria"
	Case lRecife     
		cCab := "Prefeitura Municipal de Recife" 
	Case lMacae
		cCab := "Prefeitura Municipal de Macae" 
	Case lJoinville
		cCab := "Prefeitura Municipal de Joinville" 		
	Case lBarueri
		cCab := "Prefeitura Municipal de Barueri"	
	OtherWise
		cCab := "Prefeitura Municipal de São Paulo"
EndCase
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta wizard com as perguntas necessarias³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aTxtPre,STR0001) //"Importação da Nota Fiscal Eletrônica"
aAdd(aTxtPre,STR0002) //"Atenção"
aAdd(aTxtPre,STR0003) //"Preencha corretamente as informações solicitadas."
aAdd(aTxtPre,Alltrim(STR0004)+" "+cCab/*+Alltrim(STR0005)*/+" "+Alltrim(STR0006))	
										//"Esta rotina ira importar o arquivo de retorno disponibilizado pela            "
										//"Prefeitura Municipal de São Paulo/Resende, contendo informações sobre as notas     "
										//"fiscais eletrônicas geradas no período."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Painel 1 - Informacoes da Empresa    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aPaineis,{})
nPos :=	Len(aPaineis)
aAdd(aPaineis[nPos],STR0007) //"Assistente de parametrização" 
aAdd(aPaineis[nPos],STR0008) //"Informações sobre o arquivo de retorno: "
aAdd(aPaineis[nPos],{})

cTitObj1 :=	STR0009 //"Arquivo de retorno: "
aAdd(aPaineis[nPos][3],{0,"",,,,,,})
aAdd(aPaineis[nPos][3],{0,"",,,,,,})
aAdd(aPaineis[nPos][3],{0,"",,,,,,})
aAdd(aPaineis[nPos][3],{0,"",,,,,,})
aAdd(aPaineis[nPos][3],{0,"",,,,,,})
aAdd(aPaineis[nPos][3],{0,"",,,,,,})
aAdd(aPaineis[nPos][3],{0,"",,,,,,})
aAdd(aPaineis[nPos][3],{0,"",,,,,,})
aAdd(aPaineis[nPos][3],{0,"",,,,,,})
aAdd(aPaineis[nPos][3],{0,"",,,,,,})
aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
aAdd(aPaineis[nPos][3],{2,"",cMask,1,,,,245,,.T.})
aAdd(aPaineis[nPos][3],{0,"",,,,,,})
aAdd(aPaineis[nPos][3],{0,"",,,,,,})
aAdd(aPaineis[nPos][3],{0,"",,,,,,})
aAdd(aPaineis[nPos][3],{0,"",,,,,,})

lRet :=	xMagWizard(aTxtPre,aPaineis,"MTA915")
	
Return(lRet)   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SMImpTmp    ºAutor  ³ Daniel A.M.Moreira  º Data ³ 30/08/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria o arquivo temporario para importacao                     º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SMImpNfe                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SMImpTmp()

Local aArqNFE	:= {}                                 
Local aArqTmp	:= {}
Local cArqNFE	:= ""

AADD(aArqNFE,{"NFE"			,"C",TamSX3("FT_NFELETR")[1],0})
AADD(aArqNFE,{"EMISSAO"		,"D",8,0})
AADD(aArqNFE,{"HORA"		,"C",6,0})
AADD(aArqNFE,{"VERIFICA"	,"C",TamSX3("FT_CODNFE")[1],0})
AADD(aArqNFE,{"RPS"			,"C",TamSX3("FT_NFISCAL")[1],0})
AADD(aArqNFE,{"SERIE"		,"C",TamSX3("FT_SERIE")[1],0})
AADD(aArqNFE,{"VALSERV"		,"N",TamSX3("FT_VALCONT")[1],TamSX3("FT_VALCONT")[2]}) 
AADD(aArqNFE,{"ALIQUOTA"	,"N",TamSX3("FT_ALIQICM")[1],TamSX3("FT_ALIQICM")[2]})
AADD(aArqNFE,{"VALISS"		,"N",TamSX3("FT_VALICM")[1],TamSX3("FT_VALICM")[2]}) 
AADD(aArqNFE,{"VALCRED"		,"N",TamSX3("FT_CREDNFE")[1],TamSX3("FT_CREDNFE")[2]}) 
AADD(aArqNFE,{"CLIENTE"		,"C",TamSX3("A1_PESSOA")[1],0}) 
AADD(aArqNFE,{"IMPORT"		,"C",1,0}) 
AADD(aArqNFE,{"ERRO"		,"C",145,0}) 
AADD(aArqNFE,{"CODISS"		,"C",TamSX3("F3_CODISS")[1],0}) 
AADD(aArqNFE,{"SITUACAO"	,"C",1,0})
AADD(aArqNFE,{"QTD"	     	,"N",TamSX3("FT_QUANT")[1],0})  
If lResende .Or. lManaus .Or. lMacae
	AADD(aArqNFE,{"VALCOFI"		,"N",TamSX3("FT_VALICM")[1],TamSX3("FT_VALICM")[2]}) 
	AADD(aArqNFE,{"VALCSLL"		,"N",TamSX3("FT_VALICM")[1],TamSX3("FT_VALICM")[2]}) 
	AADD(aArqNFE,{"VALPIS"		,"N",TamSX3("FT_VALICM")[1],TamSX3("FT_VALICM")[2]}) 
	AADD(aArqNFE,{"VALINSS"		,"N",TamSX3("FT_VALICM")[1],TamSX3("FT_VALICM")[2]}) 
	AADD(aArqNFE,{"VALIRRF"		,"N",TamSX3("FT_VALICM")[1],TamSX3("FT_VALICM")[2]}) 
Endif 
If lBarueri
	AADD(aArqNFE,{"ISSRET"		,"N",TamSX3("FT_VALICM")[1],TamSX3("FT_VALICM")[2]}) 
	AADD(aArqNFE,{"RPS7"			,"C",TamSX3("FT_NFISCAL")[1],0})
	AADD(aArqNFE,{"RPS8"			,"C",TamSX3("FT_NFISCAL")[1],0})
	AADD(aArqNFE,{"RPS9"			,"C",TamSX3("FT_NFISCAL")[1],0})
Endif
If lSAndre   
	AADD(aArqNFE,{"AUTENT"	,"C",100,0}) 
	AADD(aArqNFE,{"URL"		,"C",100,0}) 
EndIf
If lEspSanto   
	AADD(aArqNFE,{"CHVALID"	,"C",100,0}) 
    AADD(aArqNFE,{"OUTRET"	,"N",TamSX3("FT_VALCONT")[1],TamSX3("FT_VALCONT")[2]}) 	
    AADD(aArqNFE,{"VALPAG"	,"N",TamSX3("FT_VALCONT")[1],TamSX3("FT_VALCONT")[2]}) 
EndIf        
If lRecife
	AADD(aArqNFE,{"CODATIV"		,"C",TamSX3("F3_CNAE")[1],0}) 
EndIf

cArqNFE	:=	CriaTrab(aArqNFE,.T.)
dbUseArea(.T.,,cArqNFE,"NFE",.F.,.F.)
IndRegua("NFE",cArqNFE,"RPS+SERIE")

aArqTmp := {{cArqNFE,"NFE"}}

Return(aArqTmp)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SMImpLe     ºAutor  ³ Daniel A.M.Moreira  º Data ³ 30/08/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Le arquivo de retorno da prefeitura e carrega o arquivo       º±±
±±º          ³temporario para atualizar as tabelas.                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SMImpNfe                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SMImpLe(aArqTmp)

Local aWizard		:= {}
	
Local lRet			:= !xMagLeWiz("MTA915",@aWizard,.T.)
	
Local cArqProc		:= Alltrim(aWizard[01][01])
Local cTitulo		:= ""
Local cErro			:= ""
Local cSolucao		:= ""
Local cLinha		:= ""
Local cChar			:= ""

Local lCarga		:= .F.   
Local lArqValido	:= .F.

Local nTamRPS		:= TamSX3("FT_NFISCAL")[1]
Local nTamNFE		:= TamSX3("FT_NFELETR")[1]
Local nTamSer		:= TamSX3("FT_SERIE")[1]
Local nTamISS		:= TamSX3("FT_CODISS")[1]                      
Local nTamAtv		:= TamSX3("F3_CNAE")[1] 
Local nCont			:= 0   
  
Local nPosSign		:= 0 
Local nPosSA   := 0
Local cCampoSA := ""
Local aDadosSA := {}            
Local aEspecie := {}            
Local nL	   := 0

Local cTiposDoc:=Alltrim(GetMv('MV_NUMNF'))
Local cArqXML  :=""
Local nY	   := 0
Local nV	   := 0
Local cErro1   :=""
Local cAviso   :=""

Private oNfse
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o arquivo temporario para a importacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aArqTmp := SMImpTmp()                                  

SFT->(dbSetOrder(1))                               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o arquivo existe no diretorio indicado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cArqProc) .And. !lRet

	nHandle	:=	FOpen(cArqProc)
	nTam	:=	FSeek(nHandle,0,FS_END)
	FSeek(nHandle,0,0)
	ProcRegua(nTam)

	FT_FUse(cArqProc)
	FT_FGotop()

  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se é um arquivo XML³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
   cLinha := FT_FREADLN() 
   If At("<?xml",cLinha)>0
		lCarga 	:= .F.
		
		If lJoinville
			FT_FGotop()
			cLinha :=""
				While ( !FT_FEof() )
					cLinha += FT_FREADLN()
					//Processo Nota a Nota
					While "/nota>" $ cLinha
                    	nY := At("<nota>",cLinha)//Posição inicial da tag nota
                        nV := At("</nota>",cLinha)+7 //Posição final da tag nota
                                   
                        cArqXML := SubStr(cLinha,nY,nV-nY)//Conteudo da Tag nota
                                   
                        oNfse := XmlParser(cArqXML,"_",@cErro1,@cAviso)//carrego no objeto o conteudo da tag Nota
                                   
					   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica se o arquivo aberto e um arquivo de retorno da prefeitura³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								    
				    	//Valido se a estrutura do XML é a de Joinville
						If Type("oNfse:_Nota")<>"U" .And. Type("oNfse:_Nota:_Numero_RPS")<>"U"
							If oNfse:_NOTA:_NUMERO_RPS:TEXT<>""
								RecLock("NFE",.T.)
						        NFE->NFE		:= oNfse:_NOTA:_NUMERO:TEXT
								NFE->EMISSAO	:= StoD(SubStr(oNfse:_NOTA:_DATA_EMISSAO:TEXT,1,4)+SubStr(oNfse:_NOTA:_DATA_EMISSAO:TEXT,6,2)+SubStr(oNfse:_NOTA:_DATA_EMISSAO:TEXT,9,2))
								NFE->VERIFICA	:= oNfse:_NOTA:_CODIGO_VERIFICACAO:TEXT
								NFE->RPS		:= oNfse:_NOTA:_NUMERO_RPS:TEXT
								NFE->SERIE		:= oNfse:_NOTA:_SERIE_RPS:TEXT
								NFE->VALSERV	:= Val(oNfse:_NOTA:_VALOR_TOTAL:TEXT)
								NFE->ALIQUOTA	:= Val(oNfse:_NOTA:_ALIQUOTA_ISS:TEXT)/100
								NFE->VALISS		:= Val(oNfse:_NOTA:_VALOR_ISS:TEXT)
								NFE->CODISS		:= Right(oNfse:_NOTA:_SERVICO:TEXT,nTamISS)
								NFE->SITUACAO	:= Iif(oNfse:_NOTA:_CANCELADA:TEXT=="1","C","")
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Buscando o cliente para qual foi emitido o documento³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If NFE->SITUACAO <> "C"
									SF2->(dbSetOrder(1))
									//Caso em que o campo tem 9 ou mais posições porém apenas 6 posições são preenchidas
									If SF2->(dbSeek(xFilial("SF2")+Replicate("0",6-Len(Alltrim(NFE->RPS)))+AllTrim(NFE->RPS)+Space(Len(NFE->RPS)-6)+NFE->SERIE)) 
										NFE->CLIENTE	:= SF2->F2_PESSOA
									//Caso em que o campo tem 9 ou mais posições e as 9 ou mais posições são preenchidas
									ElseIf SF2->(dbSeek(xFilial("SF2")+Replicate("0",len(NFE->RPS)-Len(Alltrim(NFE->RPS)))+AllTrim(NFE->RPS)+NFE->SERIE))
										NFE->CLIENTE	:= SF2->F2_PESSOA
									ElseIf SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS,6)+NFE->SERIE)) 
										NFE->CLIENTE	:= SF2->F2_PESSOA
									Endif
								Else
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Quando a nota fiscal eh cancelada, a busca pelo cliente sera feita       ³
									//³pelo SFT, visto que no SF3 nao ha como identificar sem o CFOP e aliquota.³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
									//Caso em que o campo tem 9 posições porém apenas 6 posições são preenchidas
									If SFT->(dbSeek(xFilial("SFT")+"S"+NFE->SERIE+Replicate("0",6-Len(Alltrim(NFE->RPS)))+AllTrim(NFE->RPS)+Space(Len(NFE->RPS)-6))) 
										NFE->CLIENTE	:= SFT->FT_CLIEFOR
									//Caso em que o campo tem 9 posições e as 9 posições são preenchidas
									ElseIf SFT->(dbSeek(xFilial("SFT")+"S"+NFE->SERIE+Replicate("0",len(NFE->RPS)-Len(Alltrim(NFE->RPS)))+AllTrim(NFE->RPS)))
										NFE->CLIENTE	:= SFT->FT_CLIEFOR
									ElseIf SFT->(dbSeek(xFilial("SFT")+"S"+NFE->SERIE+Right(NFE->RPS,6)))
										NFE->CLIENTE	:= SFT->FT_CLIEFOR
									Endif
								Endif
								MsUnLock()		
								lCarga := .T.
							EndIf
						EndIf
                        //Pego o conteudo de cLinha da posição da tag final dessa Nota para frente
						cLinha :=  SubStr(cLinha,nV)
                                   
                    EndDo
                    FT_FSkip()
				EndDo
            	FT_FUse()
		EndIf

   Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o arquivo aberto e um arquivo de retorno da prefeitura³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FT_FGotop()
	lArqValido 	:= .F.	
	cChar  		:= "."       
	nCont	    := 0

	While (!FT_FEof())
		If !lSAndre
			FT_FSkip()
		EndIf

		cLinha := ""
		If lResende	.Or. lManaus .Or. lRecife .Or. lMacae		
			While cChar<>Chr(10)
				cChar := FReadStr(nHandle,1)  	
				If cChar <> Chr(10) .And. nCont < 40
					nCont++
					cLinha += cChar
				Else
    				FT_FSkip()	
					cChar	:= "."     
					nCont	:= 0
					Exit
				EndIf                                            
			EndDo
		Else
			cLinha := FT_FREADLN()				
		Endif
		If lResende .Or. lManaus  .Or. lRecife
			If (SubStr(cLinha,1,1) == "2" .And. (Alltrim(SubStr(cLinha,39,1)) == "0" .Or. Alltrim(SubStr(cLinha,39,1)) == "1")) .Or. (SubStr(cLinha,1,1) == "3" .And. Alltrim(SubStr(cLinha,39,1)) == "2")
				lArqValido := .T.
				Exit
			Endif             
		ElseIf lSAndre 
			If At("|",cLinha)>0 
		   		lArqValido := .T.
				Exit
			EndIf
		ElseIf lEspSanto
			If At("|",cLinha)>0 .And. Alltrim(SubStr(cLinha,1,2)) =="T2"
		   		lArqValido := .T.
				Exit
			EndIf
		ElseIf lMacae
			If SubStr(cLinha,1,1) == "2" .And. Alltrim(SubStr(cLinha,39,1)) $ "012"
		   		lArqValido := .T.
				Exit
			EndIf
		ElseIf lBarueri
			 	lArqValido := .T.
		Else
			If (SubStr(cLinha,1,1) == "2" .And. (Alltrim(SubStr(cLinha,40,5)) == "RPS" .Or. Alltrim(SubStr(cLinha,40,5)) == "RPS-M")) .Or. (SubStr(cLinha,1,1) == "3" .And. Alltrim(SubStr(cLinha,40,5)) == "RPS-C")
				lArqValido := .T.				
			Endif             		
			Exit
		Endif
	EndDo

	If lArqValido 
		FT_FGotop()
		FSeek(nHandle,0,0)
		cChar  := "."		
		cLinha := ""		

		While (!FT_FEof()) 		
			IncProc()
			cLinha := ""        
			aDadosSA := {}            
			 
			If lResende	.Or. lManaus .Or. lMacae
				While cChar<>Chr(10)
					cChar := FReadStr(nHandle,1)
					If cChar <> Chr(10)
						cLinha += cChar
					Else
						FT_FSkip()	
						cChar	:= "."     
						Exit
					EndIf
				EndDo
   			Else
    			cLinha := FT_FREADLN()
			Endif


            If lSAndre                          
            	nPosSign:=At("=",cTiposDoc)
            	While nPosSign <= Len(cTiposDoc) .And. nPosSign<>0
	               	If Substr(cTiposDoc,At("=",cTiposDoc)+1,3)=="RPS"
	            		cEspecie := Substr(cTiposDoc,At("=",cTiposDoc)+1,3)
						AAdd(aEspecie,cEspecie)
					EndIf
				    cTiposDoc := Substr(cTiposDoc,nPosSign+1,Len(cTiposDoc))
				    nPosSign:=At("=",cTiposDoc)
			     Enddo 			   

					
				If At("|",cLinha)>0 
					While nPosSA < Len(cLinha) 
						If At("|",cLinha)==0 .And. nPosSA>0
				        	cCampoSA:=cLinha     
				        	AAdd(aDadosSA,cCampoSA)
				        	Exit
				        Endif
				        nPosSA := At("|",cLinha)
					   	cCampoSA := Substr(cLinha,1,nPosSA)
				        cCampoSA := Substr(cCampoSA,1,Len(cCampoSA)-1)
			            AAdd(aDadosSA,cCampoSA)
			            cLinha := Substr(cLinha,nPosSA+1,Len(cLinha)) 
			    	Enddo 
			    EndIf
		    EndIf
		       
		    If lEspSanto
		    	While nPosSign <= Len(cTiposDoc)
	                	nPosSign:=At("=",cTiposDoc) 
	               	If Substr(cTiposDoc,At("=",cTiposDoc)+1,3)=="RPS"
	            		cEspecie := Substr(cTiposDoc,1,3)
						AAdd(aEspecie,cEspecie)
					EndIf
				    cTiposDoc := Substr(cTiposDoc,nPosSign+5,Len(cTiposDoc)) 
		     Enddo 			   
			     
		       If At("|",cLinha)>0 
					While nPosSA < Len(cLinha) 
						If At("|",cLinha)==0 .And. nPosSA>0
				        	cCampoSA:=cLinha     
				        	AAdd(aDadosSA,cCampoSA)
				        	Exit
				        Endif
				        nPosSA := At("|",cLinha)
					   	cCampoSA := Substr(cLinha,1,nPosSA)
				        cCampoSA := Substr(cCampoSA,1,Len(cCampoSA)-1)
			            AAdd(aDadosSA,cCampoSA)
			            cLinha := Substr(cLinha,nPosSA+1,Len(cLinha))
			            nPosSA:=1 
			    	Enddo 
			    EndIf
		   EndIf
            If lBarueri                         
            
                nPosSign:=At("=",cTiposDoc)
            	While nPosSign <= Len(cTiposDoc) .And. nPosSign<>0
	               	If Substr(cTiposDoc,At("=",cTiposDoc)+1,3)=="RPS"
	            		cEspecie := Substr(cTiposDoc,1,3)
						AAdd(aEspecie,cEspecie)
					EndIf
				    cTiposDoc := Substr(cTiposDoc,nPosSign+1,Len(cTiposDoc))
				    //cTiposDoc := Substr(Substr(cTiposDoc,nPosSign,Len(cTiposDoc)),nPosSign,Len(Substr(cTiposDoc,nPosSign,Len(cTiposDoc))))
				    nPosSign:=At("=",cTiposDoc)
			     Enddo 			   
			     
	           	If At("NF-e",cLinha)>0 .Or. At("PMB",cLinha)>0
            		FT_FSkip()
            		cLinha := FT_FREADLN()
            	EndIf
	        EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Apenas utiliza os registro 2 (RPS) e 3 (cupom fiscal)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	                   
			If SubStr(cLinha,1,1) $ "23" .And. !lSAndre .And. !lEspSanto .And. !lBarueri
				RecLock("NFE",.T.)                   
				If lResende .Or. lManaus .Or. lMacae
					NFE->NFE		:= Right(SubStr(cLinha,2,15),nTamNFE)
					NFE->EMISSAO	:= sTod(SubStr(cLinha,17,8))
					NFE->HORA		:= SubStr(cLinha,25,6)
					NFE->VERIFICA	:= SubStr(cLinha,31,8)
					NFE->RPS		:= Right(SubStr(cLinha,45,15),nTamRPS)
					NFE->SERIE		:= Left(SubStr(cLinha,40,5),nTamSer)
					NFE->VALSERV	:= Val(SubStr(cLinha,631,15)) / 100
					NFE->ALIQUOTA	:= Val(SubStr(cLinha,669,5)) / 100
					NFE->VALISS		:= Val(SubStr(cLinha,674,15)) / 100
					NFE->VALCRED	:= Val(SubStr(cLinha,689,15)) / 100
					NFE->CODISS		:= Right(SubStr(cLinha,661,8),nTamISS)
					NFE->SITUACAO	:= SubStr(cLinha,599,1)
					NFE->VALCOFI	:= Val(SubStr(cLinha,1250,15)) / 100
					NFE->VALCSLL	:= Val(SubStr(cLinha,1265,15)) / 100
					NFE->VALPIS		:= Val(SubStr(cLinha,1310,15)) / 100
					NFE->VALINSS	:= Val(SubStr(cLinha,1280,15)) / 100
					NFE->VALIRRF	:= Val(SubStr(cLinha,1295,15)) / 100					
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Buscando o cliente para qual foi emitido o documento³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If NFE->SITUACAO <> "C"
						If lTamCpo
							SF2->(dbSetOrder(1)) 
							If SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS,6)+"   "+NFE->SERIE))
								NFE->CLIENTE	:= SF2->F2_PESSOA
							EndIf
						Else 
							SF2->(dbSetOrder(1))
							If SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS,6)+NFE->SERIE))
								NFE->CLIENTE	:= SF2->F2_PESSOA
							Endif
						EndIf
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Quando a nota fiscal eh cancelada, a busca pelo cliente sera feita       ³
						//³pelo SFT, visto que no SF3 nao ha como identificar sem o CFOP e aliquota.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lTamCpo
							If SFT->(dbSeek(xFilial("SFT")+"S"+Right(Substr(NFE->RPS,1,6),6)+"   "+NFE->SERIE))
								NFE->CLIENTE	:= SFT->FT_PESSOA
							EndIf
						Else 
							If SFT->(dbSeek(xFilial("SFT")+"S"+NFE->SERIE+Right(NFE->RPS,6)))
								NFE->CLIENTE	:= SFT->FT_CLIEFOR
							Endif
						EndIf
					Endif
				ElseIf lRecife
					NFE->NFE		:= Right(SubStr(cLinha,2,15),nTamNFE)
					NFE->EMISSAO	:= sTod(SubStr(cLinha,17,8))
					NFE->HORA		:= SubStr(cLinha,25,6)
					NFE->VERIFICA	:= SubStr(cLinha,31,8)
					NFE->RPS		:= Right(SubStr(cLinha,45,15),nTamRPS)
					NFE->SERIE		:= Left(SubStr(cLinha,40,5),nTamSer)
					NFE->VALSERV	:= Val(SubStr(cLinha,631,15)) / 100
					NFE->ALIQUOTA	:= Val(SubStr(cLinha,669,5)) / 100
					NFE->VALISS		:= Val(SubStr(cLinha,674,15)) / 100
					NFE->VALCRED	:= Val(SubStr(cLinha,689,15)) / 100
					NFE->CODATIV    := Right(SubStr(cLinha,661,8),nTamAtv)
					NFE->SITUACAO	:= SubStr(cLinha,599,1)
						
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Buscando o cliente para qual foi emitido o documento³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					If lTamCpo
						SF2->(dbSetOrder(1)) 
						If SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS,6)+"   "+NFE->SERIE))
							NFE->CLIENTE	:= SF2->F2_PESSOA
						EndIf
					Else 
						SF2->(dbSetOrder(1))
						If SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS,6)+NFE->SERIE))     
							NFE->CLIENTE	:= SF2->F2_PESSOA
						EndIf
					Endif 
				Else
					NFE->NFE		:= SubStr(cLinha,10,8)
					NFE->EMISSAO	:= sTod(SubStr(cLinha,18,8))
					NFE->HORA		:= SubStr(cLinha,26,6)
					NFE->VERIFICA	:= SubStr(cLinha,32,8)
					NFE->RPS		:= Right(SubStr(cLinha,50,12),nTamRPS)
					NFE->SERIE		:= Left(SubStr(cLinha,45,5),nTamSer)
					NFE->VALSERV	:= Val(SubStr(cLinha,79,15)) / 100
					NFE->ALIQUOTA	:= Val(SubStr(cLinha,114,4)) / 100
					NFE->VALISS		:= Val(SubStr(cLinha,118,15)) / 100
					NFE->VALCRED	:= Val(SubStr(cLinha,133,15)) / 100
					NFE->CODISS		:= Right(SubStr(cLinha,109,5),nTamISS)
					NFE->SITUACAO	:= SubStr(cLinha,78,1)
									
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Buscando o cliente para qual foi emitido o documento³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lTamCpo
						SF2->(dbSetOrder(1)) 
						If SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS,6)+"   "+NFE->SERIE))
							NFE->CLIENTE	:= SF2->F2_PESSOA
						EndIf
					Else 
						SF2->(dbSetOrder(1)) 	
						If SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS,6)+NFE->SERIE))
							NFE->CLIENTE	:= SF2->F2_PESSOA
						EndIf
					Endif	
				Endif
				MsUnLock()		
				lCarga := .T.
			Else
				If lSAndre .And. len(aDadosSA)>0
					RecLock("NFE",.T.)     
					NFE->NFE		:= aDadosSA[2]
					NFE->RPS		:= StrZero(Val(aDadosSA[1]),TamSX3("F3_NFISCAL")[1])
					NFE->AUTENT		:= aDadosSA[3]
					NFE->URL		:= aDadosSA[4]
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Buscando o cliente para qual foi emitido o documento³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
					SF2->(dbSetOrder(1)) 
					If len(aEspecie)>0
						For nL:=1 to len(aEspecie)
							If lTamCpo
								If SF2->(dbSeek(xFilial("SF2")+Right(Substr(NFE->RPS,1,6),6)+"   "+aEspecie[nL]))
									NFE->CLIENTE	:= SF2->F2_PESSOA
									NFE->SERIE		:= aEspecie[nL]
								Endif	 
							Else
								If SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS,6)+aEspecie[nL]))
							   		NFE->CLIENTE	:= SF2->F2_PESSOA
									NFE->SERIE		:= aEspecie[nL]
								Endif
							EndIf                                           
						Next
					EndIf
					
					MsUnLock()		
					lCarga := .T.
				EndIf
			Endif			
			If lBarueri				
				If SubStr(cLinha,1,1) $ "2"
						RecLock("NFE",.T.)     
						NFE->NFE		:= Right(SubStr(cLinha,7,6),nTamNFE)
					 	NFE->RPS		:= Right(SubStr(cLinha,59,6),nTamRPS)
						NFE->RPS7		:= Right(SubStr(cLinha,58,7),nTamRPS)
						NFE->RPS8		:= Right(SubStr(cLinha,57,8),nTamRPS)
						NFE->RPS9		:= Right(SubStr(cLinha,56,9),nTamRPS)
						NFE->EMISSAO	:= sTod(SubStr(cLinha,13,8))
				  		NFE->HORA		:= SubStr(cLinha,21,6)
						NFE->VERIFICA	:= SubStr(cLinha,27,24)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Buscando o cliente para qual foi emitido o documento³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						SF2->(dbSetOrder(1)) 
						If SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS,6))) .Or.;
							SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS7,6))) .Or.;
							SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS8,6))) .Or.;
							SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS9,6)))
					   		NFE->CLIENTE	:= SF2->F2_PESSOA
							NFE->SERIE		:= SF2->F2_SERIE					
						EndIf
						/*
						SF2->(dbSetOrder(1)) 
						If len(aEspecie)>0
							For nL:=1 to len(aEspecie)							
								If lTamCpo
									If SF2->(dbSeek(xFilial("SF2")+Right(Substr(NFE->RPS,1,6),6)+"   "+aEspecie[nL]))
										NFE->CLIENTE	:= SF2->F2_PESSOA
										NFE->SERIE		:= aEspecie[nL]
									EndIf
								Else 
									If SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS,6)+aEspecie[nL])) .Or.;
										SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS7,6)+aEspecie[nL])) .Or.;
										SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS8,6)+aEspecie[nL])) .Or.;
										SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS9,6)+aEspecie[nL]))
										
										NFE->CLIENTE	:= SF2->F2_PESSOA
										NFE->SERIE		:= aEspecie[nL]
									Endif 
								EndIf	                                             
							Next
						EndIf*/
						MsUnLock()		
						lCarga := .T.	
				ElseIf SubStr(cLinha,1,1) $ "3"
					RecLock("NFE",.F.)
					NFE->QTD    := Val(SubStr(cLinha,2,6))
					NFE->VALISS := (NFE->QTD * (Val(SubStr(cLinha,77,13)+"."+SubStr(cLinha,90,2))))
					MsUnLock()		
					lCarga := .T.	
				EndIf
				
			EndIf			
			If lEspSanto .And. len(aDadosSA)>0  .And. AllTrim(aDadosSA[1])=="T2"
			     RecLock("NFE",.T.)                   
					
					NFE->NFE		:= aDadosSA[2]                                  	
					NFE->EMISSAO	:= sTod(aDadosSA[3])
					NFE->RPS		:= StrZero(Val(aDadosSA[23]),Len(NFE->RPS))
				    NFE->CHVALID    := aDadosSA[22]
					NFE->VALSERV	:= Val(StrTran(aDadosSA[14],",","."))
					NFE->VALISS		:= Val(StrTran(aDadosSA[15],",","."))
					NFE->OUTRET     := Val(StrTran(aDadosSA[16],",","."))
					NFE->VALPAG     := Val(StrTran(aDadosSA[17],",","."))
					If !Empty(AllTrim(aDadosSA[4]))
					 NFE->SITUACAO	:="C"
					EndIf 
										
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Buscando o cliente para qual foi emitido o documento³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					SF2->(dbSetOrder(1)) 
					If len(aEspecie)>0
						For nL:=1 to len(aEspecie)
							If lTamCpo
								If SF2->(dbSeek(xFilial("SF2")+Right(Substr(NFE->RPS,1,6),6)+"   "+aEspecie[nL]))
									NFE->CLIENTE	:= SF2->F2_PESSOA
									NFE->SERIE		:= aEspecie[nL]
								Endif
							Else
								If SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS,6)+aEspecie[nL]))
									NFE->CLIENTE	:= SF2->F2_PESSOA
									NFE->SERIE		:= aEspecie[nL]	 
								EndIf
							EndIf                                            
						Next
					EndIf	
									
					MsUnLock()		
					lCarga := .T.
			Endif			
			FT_FSkip()
		Enddo         
	Else
		lCarga := .F.
	Endif	
   EndIf 
   FT_FUse()
   FClose(nHandle)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Correcao quando ocorrer estouro de linha³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lEspSanto .AND. !lSAndre .AND. !lJoinville .AND. !lBarueri
		dbSelectArea("NFE")
		NFE->(dbGoTop())
	
		While !NFE->(Eof()) 
	
			If Empty(AllTrim(NFE->SITUACAO)) .Or. AllTrim(NFE->SITUACAO) <> "T"
				RecLock("NFE",.F.)
				dbDelete()
				MsUnLock()
				NFE->(FkCommit())
			EndIf
	
			NFE->(dbSkip())
		EndDo
	EndIf
Else 
	cTitulo 	:= STR0011 						//"Arquivo de importação não localizado"	
	cErro		:= STR0012 + cArqProc			//"Não foi localizado no diretório "
	cErro		+= STR0013 + STR0014 	        //" o arquivo "," indicado nas perguntas "
	cErro		+= STR0015 						//"da rotina."
	cSolucao	:= STR0016 						//"Informe o diretório e o nome do arquivo "
	cSolucao	+= STR0017 						//"corretamente e processe a rotina novamente."
	xMagHelpFis(cTitulo,cErro,cSolucao)
	lCarga := .F.
Endif

Return({lCarga,cArqProc})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SmImpAtu    ºAutor  ³ Daniel A.M.Moreira  º Data ³ 30/08/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza tabelas do Protheus com as informacoes retornadas    º±±
±±º          ³pela Prefeitura Municipal de Sao Paulo / Resende / Santo Andreº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SMImpNfe                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                                                    
Static Function SmImpAtu(cCarga)

Local aAreaNFE	:= {}
Local aErro		:= {}
Local aNFE		:= {}

Local cChave	:= ""             
Local cErro		:= ""	
Local cCodISS	:= ""
Local cCnae     := ""

Local lSF3 		:= .F.
Local lCodISS	:= .F.

Local nX		:= 0

ProcRegua(NFE->(LastRec()))

NFE->(dbGoTop())
Do While !(NFE->(Eof()))

	IncProc()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se encontra todos os documentos que serao atualizados:³
	//³SF2, SF3 e SFT. Caso nao encontre, nao sera atualizado.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lSF3 		:= .F.    
	lCodISS		:= .T.
	cErro		:= ""
	cCodISS		:= ""
	aErro		:= {}
	
	If lEspSanto
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³SF2 - cabecalho das notas fiscais de saida³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		// Notas fiscais canceladas nao possuem SF2
		If NFE->SITUACAO <> "C"
			If lTamCpo
				SF2->(dbSetOrder(1))
				If !SF2->(dbSeek(xFilial("SF2")+Right(Substr(NFE->RPS,1,6),6)+"   "+NFE->SERIE))
					//"Não foi encontrado o cabeçalho (SF2) do documento. Filial: , RPS: e série: . Verifique se o arquivo está sendo importado na filial correta."
					Aadd(aErro,STR0063 + xFilial("SF2") + STR0066 )
				Endif 
			Else
				SF2->(dbSetOrder(1))
				If !SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS,6)+NFE->SERIE))
					//"Não foi encontrado o cabeçalho (SF2) do documento. Filial: , RPS: e série: . Verifique se o arquivo está sendo importado na filial correta."
					Aadd(aErro,STR0063 + xFilial("SF2") + STR0066 )
		   		EndIf
		   	EndIf	 
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³SF3 - livro Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SF3->(dbSetOrder(4)) 
		If lTamCpo             
			cChave := xFilial("SF3")+NFE->CLIENTE+Right(Substr(NFE->RPS,1,6),6)+"   "+NFE->SERIE
			If SF3->(dbSeek(xFilial("SF3")+NFE->CLIENTE+Right(Substr(NFE->RPS,1,6),6)+"   "+NFE->SERIE))
			
				Do While cChave == xFilial("SF3")+SF3->F3_CLIEFOR+SF3->F3_NFISCAL+SF3->F3_SERIE .And. !SF3->(Eof())
									   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se o valor do ISS esta diferente para atualizar conforme o retorno.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Left(SF3->F3_CFO,1) >= "5"
						lSF3 := .T.
						If lBarueri
							If SF3->F3_VALCONT <> NFE->VALISS 
								//"ISS no arq. de retorno: diverge do gravado nas notas fiscais: "
								Aadd(aErro,STR0067 + Alltrim(Transform(NFE->VALISS,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF3->F3_VALICM,"@E 9,999,999.99")))
							Endif 
						Else	
							If SF3->F3_VALICM <> NFE->VALISS 
								//"ISS no arq. de retorno: diverge do gravado nas notas fiscais: "
								Aadd(aErro,STR0067 + Alltrim(Transform(NFE->VALISS,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF3->F3_VALICM,"@E 9,999,999.99")))
							Endif 
						EndIf
						Exit
					Endif 
					SF3->(dbSkip())
				Enddo                                   
			Else
				lSF3 := .F.	
			EndIf		  
		Else
			cChave := xFilial("SF3")+NFE->CLIENTE+Right(NFE->RPS,6)+"   "+NFE->SERIE
			If SF3->(dbSeek(xFilial("SF3")+NFE->CLIENTE+Right(NFE->RPS,6)+"   "+NFE->SERIE))
			
				Do While cChave == xFilial("SF3")+SF3->F3_CLIEFOR+SF3->F3_NFISCAL+SF3->F3_SERIE .And. !SF3->(Eof())
									   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se o valor do ISS esta diferente para atualizar conforme o retorno.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Left(SF3->F3_CFO,1) >= "5"
						lSF3 := .T.
						If lBarueri
							If SF3->F3_VALCONT <> NFE->VALISS 
								//"ISS no arq. de retorno: diverge do gravado nas notas fiscais: "
								Aadd(aErro,STR0067 + Alltrim(Transform(NFE->VALISS,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF3->F3_VALICM,"@E 9,999,999.99")))
							Endif 
						Else							
							If SF3->F3_VALICM <> NFE->VALISS
								//"ISS no arq. de retorno: diverge do gravado nas notas fiscais: "
								Aadd(aErro,STR0067 + Alltrim(Transform(NFE->VALISS,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF3->F3_VALICM,"@E 9,999,999.99")))
							Endif 
						EndIf						
						Exit
					Endif 
					SF3->(dbSkip())
				Enddo                                   
			Else
				lSF3 := .F.	
			EndIf
		EndIf
		
		If !lSF3
			//"Não foi localizado o registro no livro fiscal (SF3). Verifique se o código do ISS e o cliente da NF-e correspondem com os do RPS emitido."		
			Aadd(aErro,STR0073)
		Endif

	ElseIf lBarueri
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³SF2 - cabecalho das notas fiscais de saida³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		// Notas fiscais canceladas nao possuem SF2
		If NFE->SITUACAO <> "C" 
			If lTamCpo
				SF2->(dbSetOrder(1))
				If !SF2->(dbSeek(xFilial("SF2")+NFE->RPS+NFE->SERIE))
					//"Não foi encontrado o cabeçalho (SF2) do documento. Filial: , RPS: e série: . Verifique se o arquivo está sendo importado na filial correta."
					Aadd(aErro,STR0063 + xFilial("SF2") + STR0066 )
				Endif 
			Else
				SF2->(dbSetOrder(1))
				If !SF2->(dbSeek(xFilial("SF2")+SubStr(NFE->RPS,1,6)+NFE->SERIE))
					//"Não foi encontrado o cabeçalho (SF2) do documento. Filial: , RPS: e série: . Verifique se o arquivo está sendo importado na filial correta."
					Aadd(aErro,STR0063 + xFilial("SF2") + STR0066 )
				Endif  
			EndIf
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³SF3 - livro Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SF3->(dbSetOrder(4)) 
		cChave := xFilial("SF3")+NFE->CLIENTE+NFE->RPS+NFE->SERIE
		If SF3->(dbSeek(xFilial("SF3")+NFE->CLIENTE+NFE->RPS+NFE->SERIE))
			Do While cChave == xFilial("SF3")+SF3->F3_CLIEFOR+SF3->F3_NFISCAL+SF3->F3_SERIE .And. !SF3->(Eof())
								   
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se o valor do ISS esta diferente para atualizar conforme o retorno.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Left(SF3->F3_CFO,1) >= "5"
					lSF3 := .T.
					If lBarueri
						If (SF3->F3_VALCONT <> NFE->VALISS .And. NFE->ISSRET == 0) .Or. (SF3->F3_VALICM <> NFE->ISSRET .And. NFE->VALISS == 0) 
							//"ISS no arq. de retorno: diverge do gravado nas notas fiscais: "
							Aadd(aErro,STR0067 + Alltrim(Transform(NFE->VALISS,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF3->F3_VALICM,"@E 9,999,999.99")))
						EndIf
					Else							
						If (SF3->F3_VALICM <> NFE->VALISS .And. NFE->ISSRET == 0) .Or. (SF3->F3_VALICM <> NFE->ISSRET .And. NFE->VALISS == 0) 
							//"ISS no arq. de retorno: diverge do gravado nas notas fiscais: "
							Aadd(aErro,STR0067 + Alltrim(Transform(NFE->VALISS,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF3->F3_VALICM,"@E 9,999,999.99")))
						Endif 
					EndIf						
					Exit
				Endif 
				SF3->(dbSkip())
			Enddo                                   
		Else
			lSF3 := .F.	
		EndIf		  

		If !lSF3
			//"Não foi localizado o registro no livro fiscal (SF3). Verifique se o código do ISS e o cliente da NF-e correspondem com os do RPS emitido."		
			Aadd(aErro,STR0073)
		Endif


	ElseIf lSAndre 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³SF2 - cabecalho das notas fiscais de saida³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		If lTamCpo
			SF2->(dbSetOrder(1))
			If !SF2->(dbSeek(xFilial("SF2")+Right(Substr(NFE->RPS,1,6),6)+"   "+NFE->SERIE))
				//"Não foi encontrado o cabeçalho (SF2) do documento. Filial: , RPS: e série: . Verifique se o arquivo está sendo importado na filial correta."
		   		Aadd(aErro,STR0063 + xFilial("SF2") + STR0066 )
			Endif
		Else		
			SF2->(dbSetOrder(1))
			If !SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS,6)+NFE->SERIE))
			//"Não foi encontrado o cabeçalho (SF2) do documento. Filial: , RPS: e série: . Verifique se o arquivo está sendo importado na filial correta."
			Aadd(aErro,STR0063 + xFilial("SF2") + STR0066 )
			Endif  
		EndIf	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³SF3 - livro Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lTamCpo
			SF3->(dbSetOrder(4))              
			cChave := xFilial("SF3")+NFE->CLIENTE+Right(Substr(NFE->RPS,1,6),6)+"   "+NFE->SERIE
			If SF3->(dbSeek(xFilial("SF3")+NFE->CLIENTE+Right(Substr(NFE->RPS,1,6),6)+"   "+NFE->SERIE))
				lSF3 := .T.	
			Else
				lSF3 := .F.	
			EndIf
		Else 
			SF3->(dbSetOrder(4))              
			cChave := xFilial("SF3")+NFE->CLIENTE+Right(NFE->RPS,6)+"   "+NFE->SERIE
			If SF3->(dbSeek(xFilial("SF3")+NFE->CLIENTE+Right(NFE->RPS,6)+"   "+NFE->SERIE))
				lSF3 := .T.	
			Else
				lSF3 := .F.	
			EndIf
		EndIf		  
		
		If !lSF3
			//"Não foi localizado o registro no livro fiscal (SF3). Verifique se o código do ISS e o cliente da NF-e correspondem com os do RPS emitido."		
			Aadd(aErro,STR0073)
		Endif
	
	ElseIf lJoinville
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³SF2 - cabecalho das notas fiscais de saida³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		// Notas fiscais canceladas nao possuem SF2
		If NFE->SITUACAO <> "C"
			SF2->(dbSetOrder(1))
			If !SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS,6)+NFE->SERIE)) .AND. !SF2->(dbSeek(xFilial("SF2")+Replicate("0",6-Len(Alltrim(NFE->RPS)))+AllTrim(NFE->RPS)+Space(Len(NFE->RPS)-6)+NFE->SERIE)) .AND. !SF2->(dbSeek(xFilial("SF2")+Replicate("0",len(NFE->RPS)-Len(Alltrim(NFE->RPS)))+AllTrim(NFE->RPS)+NFE->SERIE))
				//"Não foi encontrado o cabeçalho (SF2) do documento. Filial: , RPS: e série: . Verifique se o arquivo está sendo importado na filial correta."
				Aadd(aErro,STR0063 + xFilial("SF2") + STR0066 )
	   		EndIf
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³SF3 - livro Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SF3->(dbSetOrder(4)) 
			//Caso em que o campo tem 9 ou mais posições porém apenas 6 posições são preenchidas 
			cChave := xFilial("SF3")+NFE->CLIENTE+Replicate("0",6-Len(Alltrim(NFE->RPS)))+AllTrim(NFE->RPS)+Space(Len(NFE->RPS)-6)+NFE->SERIE			
			If SF3->(dbSeek(xFilial("SF3")+NFE->CLIENTE+Replicate("0",6-Len(Alltrim(NFE->RPS)))+AllTrim(NFE->RPS)+Space(Len(NFE->RPS)-6)+NFE->SERIE))
				
				Do While cChave == xFilial("SF3")+SF3->F3_CLIEFOR+SF3->F3_NFISCAL+SF3->F3_SERIE .And. !SF3->(Eof())
									   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se o valor do ISS esta diferente para atualizar conforme o retorno.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Left(SF3->F3_CFO,1) >= "5"
						lSF3 := .T.
						//Aceita diferenças apenas nas casas decimais pois pode haver diferenças no arredondamento da prefeitura e do Protheus
						If Round(SF3->F3_VALICM,0) <> Round(NFE->VALISS,0)
							//"ISS no arq. de retorno: diverge do gravado nas notas fiscais: "
							Aadd(aErro,STR0067 + Alltrim(Transform(NFE->VALISS,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF3->F3_VALICM,"@E 9,999,999.99")))
						Endif 
						
						Exit
					Endif 
					SF3->(dbSkip())
				Enddo                                   
			//Caso em que o campo tem 9 posições ou mais e as 9 posições ou mais são preenchidas
			ElseIf SF3->(dbSeek(xFilial("SF3")+NFE->CLIENTE+Replicate("0",len(NFE->RPS)-Len(Alltrim(NFE->RPS)))+AllTrim(NFE->RPS)+NFE->SERIE))
				cChave := xFilial("SF3")+NFE->CLIENTE+Replicate("0",len(NFE->RPS)-Len(Alltrim(NFE->RPS)))+AllTrim(NFE->RPS)+NFE->SERIE			

				Do While cChave == xFilial("SF3")+SF3->F3_CLIEFOR+SF3->F3_NFISCAL+SF3->F3_SERIE .And. !SF3->(Eof())
									   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se o valor do ISS esta diferente para atualizar conforme o retorno.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Left(SF3->F3_CFO,1) >= "5"
						lSF3 := .T.
						//Aceita diferenças apenas nas casas decimais pois pode haver diferenças no arredondamento da prefeitura e do Protheus
						If Round(SF3->F3_VALICM,0) <> Round(NFE->VALISS,0)
							//"ISS no arq. de retorno: diverge do gravado nas notas fiscais: "
							Aadd(aErro,STR0067 + Alltrim(Transform(NFE->VALISS,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF3->F3_VALICM,"@E 9,999,999.99")))
						Endif 
						
						Exit
					Endif 
					SF3->(dbSkip())
				Enddo                                   
			ElseIf SF3->(dbSeek(xFilial("SF3")+NFE->CLIENTE+Right(NFE->RPS,6)+"   "+NFE->SERIE))
   				cChave := xFilial("SF3")+NFE->CLIENTE+Right(NFE->RPS,6)+"   "+NFE->SERIE
   				
				Do While cChave == xFilial("SF3")+SF3->F3_CLIEFOR+SF3->F3_NFISCAL+SF3->F3_SERIE .And. !SF3->(Eof())
									   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se o valor do ISS esta diferente para atualizar conforme o retorno.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Left(SF3->F3_CFO,1) >= "5"
						lSF3 := .T.
						If Round(SF3->F3_VALICM,0) <> Round(NFE->VALISS,0)
							//"ISS no arq. de retorno: diverge do gravado nas notas fiscais: "
							Aadd(aErro,STR0067 + Alltrim(Transform(NFE->VALISS,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF3->F3_VALICM,"@E 9,999,999.99")))
						Endif 
						
						Exit
					Endif 
					SF3->(dbSkip())
				Enddo                                   
			Else
				lSF3 := .F.	
			EndIf
		
		If !lSF3
			//"Não foi localizado o registro no livro fiscal (SF3). Verifique se o código do ISS e o cliente da NF-e correspondem com os do RPS emitido."		
			Aadd(aErro,STR0073)
		Endif

	Else	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³SF2 - cabecalho das notas fiscais de saida³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		// Notas fiscais canceladas nao possuem SF2
		If NFE->SITUACAO <> "C"
			If lTamCpo
				SF2->(dbSetOrder(1))
				If !SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS,6)+"   "+NFE->SERIE))
					//"Não foi encontrado o cabeçalho (SF2) do documento. Filial: , RPS: e série: . Verifique se o arquivo está sendo importado na filial correta."
					Aadd(aErro,STR0063 + xFilial("SF2") + STR0066 )
				Endif
			Else 
				SF2->(dbSetOrder(1))
				If !SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS,6)+NFE->SERIE))
					//"Não foi encontrado o cabeçalho (SF2) do documento. Filial: , RPS: e série: . Verifique se o arquivo está sendo importado na filial correta."
					Aadd(aErro,STR0063 + xFilial("SF2") + STR0066 )
				Endif
			EndIf
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³SF3 - livro Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If lTamCpo
			SF3->(dbSetOrder(4))              
			cChave := xFilial("SF3")+NFE->CLIENTE+Right(Substr(NFE->RPS,1,6),6)+"   "+NFE->SERIE
			If SF3->(dbSeek(xFilial("SF3")+NFE->CLIENTE+Right(Substr(NFE->RPS,1,6),6)+"   "+NFE->SERIE))
				Do While cChave == xFilial("SF3")+SF3->F3_CLIEFOR+SF3->F3_NFISCAL+SF3->F3_SERIE .And. !SF3->(Eof())
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se o codigo do ISS no arq. de retorno e o mesmo do livro fiscal³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lRecife 
						cCnae := Replicate("0",8-Len(Alltrim(SF3->F3_CNAE))) + Alltrim(SF3->F3_CNAE)
						If Right(Substr(NFE->CODATIV,1,8),8) <> Right(Substr(cCnae,1,8),8)
							cCodISS := cCnae 
							lCodISS := .F.
							SF3->(dbSkip())
							Loop				
						EndIF
					Else
						If Val(NFE->CODISS) <> Val(SF3->F3_CODISS)
							cCodISS := SF3->F3_CODISS
							lCodISS := .F.
							SF3->(dbSkip())
							Loop
						EndIf
					Endif
					   
					lCodISS := .T.
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se a aliquota e o valor do ISS estao diferentes para atualizar conforme o retorno.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Left(SF3->F3_CFO,1) >= "5"
						lSF3 := .T.
						If lBarueri
							If SF3->F3_VALCONT <> NFE->VALISS
								//"ISS no arq. de retorno: diverge do gravado nas notas fiscais: "
								Aadd(aErro,STR0067 + Alltrim(Transform(NFE->VALISS,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF3->F3_VALICM,"@E 9,999,999.99")))
							Endif 						
						Else
							If SF3->F3_VALICM <> NFE->VALISS
								//"ISS no arq. de retorno: diverge do gravado nas notas fiscais: "
								Aadd(aErro,STR0067 + Alltrim(Transform(NFE->VALISS,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF3->F3_VALICM,"@E 9,999,999.99")))
							Endif 						
						EndIf
						If SF3->F3_ALIQICM <> NFE->ALIQUOTA
							//"Alíquota no arq. de retorno: diverge da gravada nas notas fiscais: "
							Aadd(aErro,STR0069 + Alltrim(Transform(NFE->ALIQUOTA,"@E 99.99")) + STR0070 + Alltrim(Transform(SF3->F3_ALIQICM,"@E 99.99")))
						Endif   
						
						If lResende	.Or. lManaus .Or. lMacae
							SF2->(dbSetOrder(1))
							If SF2->(dbSeek(xFilial("SF2")+Left(Substr(NFE->RPS,4,9),9)+"   "+NFE->SERIE))					
								If SF2->F2_VALCOFI <> NFE->VALCOFI
									//"Cofins no arq. de retorno: diverge do gravado nas notas fiscais: "
									Aadd(aErro,"Cofins no arq. de retorno: diverge do gravado nas notas fiscais: " + Alltrim(Transform(NFE->VALCOFI,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF2->F2_VALCOFI,"@E 9,999,999.99")))
								Endif 
								If SF2->F2_VALCSLL <> NFE->VALCSLL
									//"CSLL no arq. de retorno: diverge do gravado nas notas fiscais: "
									Aadd(aErro,"CSLL no arq. de retorno: diverge do gravado nas notas fiscais: " + Alltrim(Transform(NFE->VALCSLL,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF2->F2_VALCSLL,"@E 9,999,999.99")))
								Endif 
								If SF2->F2_VALPIS <> NFE->VALPIS
									//"PIS no arq. de retorno: diverge do gravado nas notas fiscais: "
									Aadd(aErro,"PIS no arq. de retorno: diverge do gravado nas notas fiscais: " + Alltrim(Transform(NFE->VALPIS,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF2->F2_VALPIS,"@E 9,999,999.99")))
								Endif 				
								If SF2->F2_VALINSS <> NFE->VALINSS
									//"INSS no arq. de retorno: diverge do gravado nas notas fiscais: "
									Aadd(aErro,"INSS no arq. de retorno: diverge do gravado nas notas fiscais: " + Alltrim(Transform(NFE->VALINSS,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF2->F2_VALINSS,"@E 9,999,999.99")))
								Endif 				
								If SF2->F2_VALIRRF <> NFE->VALIRRF
									//"IR no arq. de retorno: diverge do gravado nas notas fiscais: "
									Aadd(aErro,"IR no arq. de retorno: diverge do gravado nas notas fiscais: " + Alltrim(Transform(NFE->VALIRRF,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF2->F2_VALIRRF,"@E 9,999,999.99")))
								Endif 				
							Endif           
						Endif
						Exit
					Endif 
					SF3->(dbSkip())
				Enddo                           
			Else  
				lSF3 := .F.	
			Endif 
	    Else
	    	SF3->(dbSetOrder(4))              
			cChave := xFilial("SF3")+NFE->CLIENTE+Right(NFE->RPS,6)+"   "+NFE->SERIE
			If SF3->(dbSeek(xFilial("SF3")+NFE->CLIENTE+Right(NFE->RPS,6)+"   "+NFE->SERIE))
				Do While cChave == xFilial("SF3")+SF3->F3_CLIEFOR+SF3->F3_NFISCAL+SF3->F3_SERIE .And. !SF3->(Eof())
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se o codigo do ISS no arq. de retorno e o mesmo do livro fiscal³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lRecife 
						cCnae := Replicate("0",8-Len(Alltrim(SF3->F3_CNAE))) + Alltrim(SF3->F3_CNAE)
						If Right(Substr(NFE->CODATIV,1,8),8) <> Right(Substr(cCnae,1,8),8)
							cCodISS := cCnae 
							lCodISS := .F.
							SF3->(dbSkip())
							Loop				
						EndIF
					Else
						If Val(NFE->CODISS) <> Val(SF3->F3_CODISS)
							cCodISS := SF3->F3_CODISS
							lCodISS := .F.
							SF3->(dbSkip())
							Loop
						EndIf
					Endif
					   
					lCodISS := .T.
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se a aliquota e o valor do ISS estao diferentes para atualizar conforme o retorno.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Left(SF3->F3_CFO,1) >= "5"
						lSF3 := .T.
						If lBarueri
							If SF3->F3_VALCONT <> NFE->VALISS
								//"ISS no arq. de retorno: diverge do gravado nas notas fiscais: "
								Aadd(aErro,STR0067 + Alltrim(Transform(NFE->VALISS,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF3->F3_VALICM,"@E 9,999,999.99")))
							Endif 						
						Else
							If SF3->F3_VALICM <> NFE->VALISS
								//"ISS no arq. de retorno: diverge do gravado nas notas fiscais: "
								Aadd(aErro,STR0067 + Alltrim(Transform(NFE->VALISS,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF3->F3_VALICM,"@E 9,999,999.99")))
							Endif 						
						EndIf
						If SF3->F3_ALIQICM <> NFE->ALIQUOTA
							//"Alíquota no arq. de retorno: diverge da gravada nas notas fiscais: "
							Aadd(aErro,STR0069 + Alltrim(Transform(NFE->ALIQUOTA,"@E 99.99")) + STR0070 + Alltrim(Transform(SF3->F3_ALIQICM,"@E 99.99")))
						Endif   
						
						If lResende	.Or. lManaus .Or. lMacae	
							SF2->(dbSetOrder(1))
							If SF2->(dbSeek(xFilial("SF2")+Right(NFE->RPS,6)+NFE->SERIE))					
								If SF2->F2_VALCOFI <> NFE->VALCOFI
									//"Cofins no arq. de retorno: diverge do gravado nas notas fiscais: "
									Aadd(aErro,"Cofins no arq. de retorno: diverge do gravado nas notas fiscais: " + Alltrim(Transform(NFE->VALCOFI,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF2->F2_VALCOFI,"@E 9,999,999.99")))
								Endif 
								If SF2->F2_VALCSLL <> NFE->VALCSLL
									//"CSLL no arq. de retorno: diverge do gravado nas notas fiscais: "
									Aadd(aErro,"CSLL no arq. de retorno: diverge do gravado nas notas fiscais: " + Alltrim(Transform(NFE->VALCSLL,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF2->F2_VALCSLL,"@E 9,999,999.99")))
								Endif 
								If SF2->F2_VALPIS <> NFE->VALPIS
									//"PIS no arq. de retorno: diverge do gravado nas notas fiscais: "
									Aadd(aErro,"PIS no arq. de retorno: diverge do gravado nas notas fiscais: " + Alltrim(Transform(NFE->VALPIS,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF2->F2_VALPIS,"@E 9,999,999.99")))
								Endif 				
								If SF2->F2_VALINSS <> NFE->VALINSS
									//"INSS no arq. de retorno: diverge do gravado nas notas fiscais: "
									Aadd(aErro,"INSS no arq. de retorno: diverge do gravado nas notas fiscais: " + Alltrim(Transform(NFE->VALINSS,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF2->F2_VALINSS,"@E 9,999,999.99")))
								Endif 				
								If SF2->F2_VALIRRF <> NFE->VALIRRF
									//"IR no arq. de retorno: diverge do gravado nas notas fiscais: "
									Aadd(aErro,"IR no arq. de retorno: diverge do gravado nas notas fiscais: " + Alltrim(Transform(NFE->VALIRRF,"@E 9,999,999.99")) + STR0068 + Alltrim(Transform(SF2->F2_VALIRRF,"@E 9,999,999.99")))
								Endif 				
							Endif           
						Endif
						Exit
					Endif 
					SF3->(dbSkip())
				Enddo                           
			Else  
				lSF3 := .F.	
			Endif 
	    EndIf
	        
		If !lCodIss .And. !lRecife     
			//"O código do ISS gravado no livro fiscal (SF3) diverge do arquivo de retorno"
			Aadd(aErro,STR0071 + Alltrim(cCodISS) + STR0072 + Alltrim(Str(Val(NFE->CODISS))))
		Endif
		
		If !lSF3
			//"Não foi localizado o registro no livro fiscal (SF3). Verifique se o código do ISS e o cliente da NF-e correspondem com os do RPS emitido."		
			Aadd(aErro,STR0073)
		Endif
	Endif	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizando tabelas posicionadas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aErro) == 0

		Begin Transaction

			// Notas fiscais canceladas nao possuem SF2
			If NFE->SITUACAO <> "C"
				RecLock("SF2",.F.)
				SF2->F2_NFELETR	:= NFE->NFE
				SF2->F2_EMINFE	:= NFE->EMISSAO
				SF2->F2_HORNFE	:= NFE->HORA
				SF2->F2_CODNFE	:= NFE->VERIFICA
				SF2->F2_CREDNFE	:= NFE->VALCRED
				MsUnLock()
			Endif
	
			RecLock("SF3",.F.)
			SF3->F3_NFELETR	:= NFE->NFE
			SF3->F3_EMINFE	:= NFE->EMISSAO
			SF3->F3_HORNFE	:= NFE->HORA
			SF3->F3_CODNFE	:= NFE->VERIFICA
			SF3->F3_CREDNFE	:= NFE->VALCRED
			MsUnLock()

    	End Transaction
    	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizando todos os itens do SFT³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lTamCpo
			SFT->(dbSetOrder(1))              
			cChave := xFilial("SFT")+"S"+NFE->SERIE+Right(Substr(NFE->RPS,1,6),6)+"   "+NFE->CLIENTE
			If SFT->(dbSeek(xFilial("SFT")+"S"+NFE->SERIE+Right(Substr(NFE->RPS,1,6),6)+"   "+NFE->CLIENTE))
				Do While cChave == xFilial("SFT")+"S"+SFT->FT_SERIE+SFT->FT_NFISCAL+SFT->FT_CLIEFOR .And. !SFT->(Eof())
					//nao faz a verificacao do Codigo de ISS qdo forem processadas as notas para Sto Andre
				   
				   If lEspSanto
				   	   Begin Transaction
							RecLock("SFT",.F.)
							SFT->FT_NFELETR	:= NFE->NFE
							SFT->FT_EMINFE	:= NFE->EMISSAO
							MsUnLock()
	        	
							RecLock("NFE",.F.)
							NFE->IMPORT	:= "1"
							MsUnLock()
	
						End Transaction			   			   
	               ElseIf lBarueri
				   	   Begin Transaction
							RecLock("SFT",.F.)
							SFT->FT_NFELETR	:= NFE->NFE
							SFT->FT_EMINFE	:= NFE->EMISSAO
							MsUnLock()
	        	
							RecLock("NFE",.F.)
							NFE->IMPORT	:= "1"
							MsUnLock()
	
						End Transaction									   			   
				   ElseIf lSAndre 
		   				Begin Transaction
							RecLock("SFT",.F.)
							SFT->FT_NFELETR	:= NFE->NFE
							MsUnLock()
	        	
							RecLock("NFE",.F.)
							NFE->IMPORT	:= "1"
							MsUnLock()
	
						End Transaction
				   Else
	     	   	   		If !lRecife
							If Val(NFE->CODISS) <> Val(SFT->FT_CODISS)
								SFT->(dbSkip())
								Loop
							Endif            
						Endif            
					
				   		Begin Transaction
					   		RecLock("SFT",.F.)
							SFT->FT_NFELETR	:= NFE->NFE
							SFT->FT_EMINFE	:= NFE->EMISSAO
							SFT->FT_HORNFE	:= NFE->HORA
							SFT->FT_CODNFE	:= NFE->VERIFICA
							SFT->FT_CREDNFE	:= NFE->VALCRED
							MsUnLock()
	
							RecLock("NFE",.F.)
							NFE->IMPORT	:= "1"
							MsUnLock()
	
						End Transaction
				    EndIf
					SFT->(dbSkip())
				Enddo      
			Endif
	    Else
	    	If lJoinville
				SFT->(dbSetOrder(1))
				//Caso em que o campo tem 9 posições porém apenas 6 posições são preenchidas
				cChave := xFilial("SFT")+"S"+NFE->SERIE+Replicate("0",6-Len(Alltrim(NFE->RPS)))+AllTrim(NFE->RPS)+Space(Len(NFE->RPS)-6)+NFE->CLIENTE
				
				If SFT->(dbSeek(xFilial("SFT")+"S"+NFE->SERIE+Replicate("0",6-Len(Alltrim(NFE->RPS)))+AllTrim(NFE->RPS)+Space(Len(NFE->RPS)-6)+NFE->CLIENTE))
					Do While cChave == xFilial("SFT")+"S"+SFT->FT_SERIE+SFT->FT_NFISCAL+SFT->FT_CLIEFOR .And. !SFT->(Eof())			
			    		Begin Transaction
							RecLock("SFT",.F.)
							SFT->FT_NFELETR	:= NFE->NFE
							SFT->FT_EMINFE	:= NFE->EMISSAO
							SFT->FT_CODNFE	:= NFE->VERIFICA
							MsUnLock()
	        	
							RecLock("NFE",.F.)
							NFE->IMPORT	:= "1"
							MsUnLock()
						End Transaction		
			    		SFT->(dbSkip())
			    	EndDo
			    //Caso em que o campo tem 9 posições e as 9 posições são preenchidas
			    ElseIf SFT->(dbSeek(xFilial("SFT")+"S"+NFE->SERIE+Replicate("0",len(NFE->RPS)-Len(Alltrim(NFE->RPS)))+AllTrim(NFE->RPS)+NFE->CLIENTE))
    				
    				cChave := xFilial("SFT")+"S"+NFE->SERIE+Replicate("0",len(NFE->RPS)-Len(Alltrim(NFE->RPS)))+AllTrim(NFE->RPS)+NFE->CLIENTE
    				Do While cChave == xFilial("SFT")+"S"+SFT->FT_SERIE+SFT->FT_NFISCAL+SFT->FT_CLIEFOR .And. !SFT->(Eof())			
			    		Begin Transaction
							RecLock("SFT",.F.)
							SFT->FT_NFELETR	:= NFE->NFE
							SFT->FT_EMINFE	:= NFE->EMISSAO
							SFT->FT_CODNFE	:= NFE->VERIFICA
							MsUnLock()
	        	
							RecLock("NFE",.F.)
							NFE->IMPORT	:= "1"
							MsUnLock()
						End Transaction	
			    		SFT->(dbSkip())
			    	EndDo
			    ElseIf SFT->(dbSeek(xFilial("SFT")+"S"+NFE->SERIE+Right(NFE->RPS,6)+"   "+NFE->CLIENTE))
    				cChave := xFilial("SFT")+"S"+NFE->SERIE+Right(NFE->RPS,6)+"   "+NFE->CLIENTE
    				Do While cChave == xFilial("SFT")+"S"+SFT->FT_SERIE+SFT->FT_NFISCAL+SFT->FT_CLIEFOR .And. !SFT->(Eof())			
			    		Begin Transaction
							RecLock("SFT",.F.)
							SFT->FT_NFELETR	:= NFE->NFE
							SFT->FT_EMINFE	:= NFE->EMISSAO
							SFT->FT_CODNFE	:= NFE->VERIFICA
							MsUnLock()
	        	
							RecLock("NFE",.F.)
							NFE->IMPORT	:= "1"
							MsUnLock()
						End Transaction	
			    		SFT->(dbSkip())
			    	EndDo	
			    EndIf
			ElseIf lBarueri
		    	SFT->(dbSetOrder(1))              
				cChave := xFilial("SFT")+"S"+NFE->SERIE+NFE->RPS+NFE->CLIENTE
				If SFT->(dbSeek(xFilial("SFT")+"S"+NFE->SERIE+NFE->RPS+NFE->CLIENTE))
					Do While cChave == xFilial("SFT")+"S"+SFT->FT_SERIE+SFT->FT_NFISCAL+SFT->FT_CLIEFOR .And. !SFT->(Eof())
				   	   Begin Transaction
							RecLock("SFT",.F.)
							SFT->FT_NFELETR	:= NFE->NFE
							SFT->FT_EMINFE	:= NFE->EMISSAO
							MsUnLock()
	        	
							RecLock("NFE",.F.)
							NFE->IMPORT	:= "1"
							MsUnLock()
	
						End Transaction									   			   					
						SFT->(dbSkip())						
					EndDo
				EndIf			
			
			Else
		    	SFT->(dbSetOrder(1))              
				cChave := xFilial("SFT")+"S"+NFE->SERIE+Right(NFE->RPS,6)+"   "+NFE->CLIENTE
				If SFT->(dbSeek(xFilial("SFT")+"S"+NFE->SERIE+Right(NFE->RPS,6)+"   "+NFE->CLIENTE))
					Do While cChave == xFilial("SFT")+"S"+SFT->FT_SERIE+SFT->FT_NFISCAL+SFT->FT_CLIEFOR .And. !SFT->(Eof())
						//nao as a verificacao do Codigo de ISS qdo forem processadas as notas para Sto Andre
					   
					   If lEspSanto
					   	   Begin Transaction
								RecLock("SFT",.F.)
								SFT->FT_NFELETR	:= NFE->NFE
								SFT->FT_EMINFE	:= NFE->EMISSAO
								MsUnLock()
		        	
								RecLock("NFE",.F.)
								NFE->IMPORT	:= "1"
								MsUnLock()
		
							End Transaction			   			   
					   ElseIf lSAndre 
			   				Begin Transaction
								RecLock("SFT",.F.)
								SFT->FT_NFELETR	:= NFE->NFE
								MsUnLock()
		        	
								RecLock("NFE",.F.)
								NFE->IMPORT	:= "1"
								MsUnLock()
		
							End Transaction
					   Else
		     	   	   		If !lRecife
								If Val(NFE->CODISS) <> Val(SFT->FT_CODISS)
									SFT->(dbSkip())
									Loop
								Endif            
							Endif            
						
					   		Begin Transaction
						   		RecLock("SFT",.F.)
								SFT->FT_NFELETR	:= NFE->NFE
								SFT->FT_EMINFE	:= NFE->EMISSAO
								SFT->FT_HORNFE	:= NFE->HORA
								SFT->FT_CODNFE	:= NFE->VERIFICA
								SFT->FT_CREDNFE	:= NFE->VALCRED
								MsUnLock()
		
								RecLock("NFE",.F.)
								NFE->IMPORT	:= "1"
								MsUnLock()
		
							End Transaction
					    EndIf
						SFT->(dbSkip())
					Enddo      
				Endif
			EndIf
	    EndIf	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se tiver o campo E1_NFELETR de nota fiscal 	 ³
		//³eletronica, grava o numero da NFe gerada na 	 ³
		//³prefeitura tambem no titulo (SE1)		 	 ³		
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		// Se tiver o campo E1_NFELETR de nota fiscal eletronica, grava o numero da NFe gerada na prefeitura tambem no titulo (SE1)
		If (SE1->(FieldPos("E1_NFELETR")) > 0)
			If !Empty(SF2->F2_NFELETR)
				dbSelectArea("SE1")
				dbSetOrder(2)  // E1_FILIAL+E1_CLIENTE+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
				MsSeek(xFilial("SE1")+SF2->(F2_PESSOA+F2_SERIE+F2_DOC))  
			
				While !Eof() .And. SE1->(E1_FILIAL+E1_PESSOA+E1_PREFIXO+E1_NUM) == xFilial("SE1")+SF2->(F2_PESSOA+F2_SERIE+F2_DOC)	              
					RecLock("SE1",.F.)
					SE1->E1_NFELETR := SF2->F2_NFELETR
					MsUnlock()
						
					dbSkip()
				Enddo	     
			
			Endif
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se houve algum erro na atualizacao das tabelas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	If Empty(NFE->IMPORT)
			RecLock("NFE",.F.)
			NFE->IMPORT	:= "0"
			NFE->ERRO	:= STR0039 //"Não foi possível efetuar a gravação, tente novamente."
			MsUnLock()
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de entrada apos a importacao de cada NF-e³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAreaNFE := NFE->(GetArea())

		RestArea(aAreaNFE)
		                             
	Else
		For nX := 1 to Len(aErro)                    		
			// Para criar mais de uma linha caso exista mais de um erro por RPS	
			If lResende .Or. lManaus .Or. lMacae
				Aadd(aNFE,{NFE->RPS,NFE->SERIE,NFE->CLIENTE,NFE->NFE,NFE->VALISS,NFE->VALCOFI,NFE->VALCSLL,NFE->VALPIS,NFE->IMPORT,aErro[nX]})
			Else
				Aadd(aNFE,{NFE->RPS,NFE->SERIE,NFE->CLIENTE,NFE->NFE,NFE->VALISS,NFE->IMPORT,aErro[nX]})			
			Endif			
		Next
	Endif
	NFE->(dbSkip())
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria registros na tabela temporaria com todos os erros de cada RPS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aNFE)     
	NFE->(dbSetOrder(1))
	If NFE->(dbSeek(aNFE[nX][01]+aNFE[nX][02])) .And. Empty(NFE->ERRO)
		RecLock("NFE",.F.)
		NFE->ERRO		:= Iif(lResende .Or. lManaus .Or. lMacae,aNFE[nX][10],aNFE[nX][07])
		NFE->IMPORT		:= "2"
		MsUnLock()              
	Else
		RecLock("NFE",.T.)
		NFE->RPS 		:= aNFE[nX][01]
		NFE->SERIE		:= aNFE[nX][02]
		NFE->CLIENTE	:= aNFE[nX][03]
		NFE->NFE		:= aNFE[nX][04]
		NFE->VALISS		:= aNFE[nX][05]
		If lResende .Or. lManaus .Or. lMacae
			NFE->VALCOFI	:= aNFE[nX][06]
			NFE->VALCSLL	:= aNFE[nX][07]
			NFE->VALPIS		:= aNFE[nX][08]				
			NFE->IMPORT		:= aNFE[nX][09]
			NFE->ERRO		:= aNFE[nX][10]
		Else
			NFE->IMPORT		:= aNFE[nX][06]
			NFE->ERRO		:= aNFE[nX][07]		
		Endif
		NFE->IMPORT		:= "3"
		MsUnLock()              
	Endif
Next

Return(.T.)	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef   ºAutor  ³ Daniel A.M.Moreira  º Data ³ 30/08/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime um relatorio de conferencia com os dados importados e º±±
±±º          ³os que nao foram importados por algum erro - Release 4        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SMImpNfe                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                                                    
Static Function ReportDef()

Local aOrdem 	:= {}

Local cCab		:= ""

Local oReport
Local oImport
Local oTotal                                

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Componente de impressao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o cabecalho, de acordo com o Municipio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case lBarueri
		cCab := "Barueri"		
	Case lResende
		cCab := "Resende"
	Case lManaus
		cCab := "Manaus"
	Case lSAndre
		cCab := "Santo Andre"
	Case lEspSanto 
		cCab := "Vitoria"
	Case lRecife     
		cCab := "Recife" 
	Case lMacae
		cCab := "Macae" 
	Case lJoinville
		cCab := "Joinville" 
	OtherWise
		cCab := "São Paulo"
EndCase

oReport := TReport():New("MATA915",STR0051 + cCab,"MTA915", {|oReport| ReportPrint(oReport)},STR0052) // "Relatório de conferância de importação da Nota Fiscal Eletr}onica - ","Este programa irá apresentar uma listagem com o resultado da importação do retorno da Nota Fiscal Eletrônica"
oReport:HideParamPage()
oReport:SetLandscape()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Secao 1 Impressao da Listagem ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oImport := TRSection():New(oReport,STR0051,{"NFE"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/) // "Relatório de conferância de importação da Nota Fiscal Eletr}onica - São Paulo"
oImport:SetHeaderSection(.T.) 
oImport:SetReadOnly()
TRCell():New(oImport,"RPS"		,"NFE",STR0037 /*"Número RPS"*/,/*Picture*/,TamSX3("FT_NFISCAL")[1]+2,/*lPixel*/,/*{|| codblock de impressao }*/)
TRCell():New(oImport,"SERIE"	,"NFE",STR0038 /*"Série"*/,/*Picture*/,TamSX3("FT_SERIE")[1]+2,/*lPixel*/,/*{|| codblock de impressao }*/)
TRCell():New(oImport,"CLIENTE"	,"NFE",STR0053 /*"Cliente"*/,/*Picture*/,TamSX3("A1_PESSOA")[1]+2,/*lPixel*/,/*{|| codblock de impressao }*/)
//TRCell():New(oImport,"LOJA"		,"NFE",STR0054 /*"Loja"*/,/*Picture*/,TamSX3("A1_LOJA")[1]+2,/*lPixel*/,/*{|| codblock de impressao }*/)
TRCell():New(oImport,"NFE"		,"NFE",STR0055 /*"NF-e"*/,/*Picture*/,TamSX3("FT_NFELETR")[1]+2,/*lPixel*/,/*{|| codblock de impressao }*/)
If !lSAndre
TRCell():New(oImport,"VALISS"	,"NFE",STR0056 /*"Valor ISS"*/,PesqPict("SFT","FT_VALICM"),TamSX3("FT_VALICM")[1],/*lPixel*/,/*{|| codblock de impressao }*/)
EndIf
If lResende .Or. lManaus .Or. lMacae
	TRCell():New(oImport,"VALCOFI"	,"NFE","Valor Cofins" /*"Valor Cofins"*/,PesqPict("SFT","FT_VALICM"),TamSX3("FT_VALICM")[1],/*lPixel*/,/*{|| codblock de impressao }*/)
	TRCell():New(oImport,"VALCSLL"	,"N		FE","Valor CSLL" /*"Valor CSLL"*/,PesqPict("SFT","FT_VALICM"),TamSX3("FT_VALICM")[1],/*lPixel*/,/*{|| codblock de impressao }*/)
	TRCell():New(oImport,"VALPIS"	,"NFE","Valor PIS" /*"Valor PIS"*/,PesqPict("SFT","FT_VALICM"),TamSX3("FT_VALICM")[1],/*lPixel*/,/*{|| codblock de impressao }*/)
Endif
TRCell():New(oImport,"IMPORT"	,"NFE",STR0057 /*"Status"*/,/*Picture*/,10,/*lPixel*/,{|| Iif(NFE->IMPORT == "1",STR0048,STR0049) })
TRCell():New(oImport,"ERRO"		,"NFE",STR0058 /*"Mensagem de Erro"*/,/*Picture*/,110,/*lPixel*/,/*{|| codblock de impressao }*/)

oTotal := TRFunction():New(oImport:Cell("RPS"),Nil,"COUNT",/*oBreak2*/,STR0061,"9999999999",/*uFormula*/,.F.,.T.) // "Total de documentos importados sem erro: "
oTotal:SetCondition({ || NFE->IMPORT == "1" })
oTotal := TRFunction():New(oImport:Cell("RPS"),Nil,"COUNT",/*oBreak2*/,STR0062,"9999999999",/*uFormula*/,.F.,.T.) // "Total de documentos não importados:      "
oTotal:SetCondition({ || NFE->IMPORT == "2" })

Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint ºAutor  ³ Daniel A.M.Moreira  º Data ³ 30/08/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do detalhe do relatorio de conferencia no Release 4 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SMImpNfe                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                                                    
Static Function ReportPrint(oReport)                     

Local cChave := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Regua de Processamento                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:SetMeter(NFE->(LastRec()))
oReport:Section(1):Init()      

NFE->(dbGoTop())

Do While !NFE->(Eof())
	If lTamCpo
		If cChave == Right(Substr(NFE->RPS,1,6),6)+"   "+NFE->SERIE+NFE->CLIENTE
			oReport:Section(1):Cell("RPS"):Hide()
			oReport:Section(1):Cell("SERIE"):Hide()
			oReport:Section(1):Cell("CLIENTE"):Hide()
			//oReport:Section(1):Cell("LOJA"):Hide()
			oReport:Section(1):Cell("NFE"):Hide()
			If !lSAndre
			oReport:Section(1):Cell("VALISS"):Hide()
			EndIf
			If lResende .Or. lManaus .Or. lMacae
				oReport:Section(1):Cell("VALCOFI"):Hide()
				oReport:Section(1):Cell("VALCSLL"):Hide()
				oReport:Section(1):Cell("VALPIS"):Hide()		
			Endif		
			oReport:Section(1):Cell("IMPORT"):Hide()           
		Else
			oReport:Section(1):Cell("RPS"):Show()
			oReport:Section(1):Cell("SERIE"):Show()
			oReport:Section(1):Cell("CLIENTE"):Show()
			//oReport:Section(1):Cell("LOJA"):Show()
			oReport:Section(1):Cell("NFE"):Show()
			If !lSAndre
			oReport:Section(1):Cell("VALISS"):Show()
			EndIf
			If lResende .Or. lManaus .Or. lMacae
				oReport:Section(1):Cell("VALCOFI"):Show()
				oReport:Section(1):Cell("VALCSLL"):Show()
				oReport:Section(1):Cell("VALPIS"):Show()		
			Endif		
	
			oReport:Section(1):Cell("IMPORT"):Show()
			cChave := Left(Substr(NFE->RPS,4,9),9)+"   "+NFE->SERIE+NFE->CLIENTE
		Endif
	Else
		If cChave == NFE->RPS+NFE->SERIE+NFE->CLIENTE
			oReport:Section(1):Cell("RPS"):Hide()
			oReport:Section(1):Cell("SERIE"):Hide()
			oReport:Section(1):Cell("CLIENTE"):Hide()
			//oReport:Section(1):Cell("LOJA"):Hide()
			oReport:Section(1):Cell("NFE"):Hide()
			If !lSAndre
			oReport:Section(1):Cell("VALISS"):Hide()
			EndIf
			If lResende .Or. lManaus .Or. lMacae
				oReport:Section(1):Cell("VALCOFI"):Hide()
				oReport:Section(1):Cell("VALCSLL"):Hide()
				oReport:Section(1):Cell("VALPIS"):Hide()		
			Endif		
			oReport:Section(1):Cell("IMPORT"):Hide()           
		Else
			oReport:Section(1):Cell("RPS"):Show()
			oReport:Section(1):Cell("SERIE"):Show()
			oReport:Section(1):Cell("CLIENTE"):Show()
			//oReport:Section(1):Cell("LOJA"):Show()
			oReport:Section(1):Cell("NFE"):Show()
			If !lSAndre
			oReport:Section(1):Cell("VALISS"):Show()
			EndIf
			If lResende .Or. lManaus .Or. lMacae
				oReport:Section(1):Cell("VALCOFI"):Show()
				oReport:Section(1):Cell("VALCSLL"):Show()
				oReport:Section(1):Cell("VALPIS"):Show()		
			Endif		
	
			oReport:Section(1):Cell("IMPORT"):Show()
			cChave := NFE->RPS+NFE->SERIE+NFE->CLIENTE
		Endif
	EndIf
	
	oReport:Section(1):PrintLine() 	
	oReport:IncMeter()
	
	NFE->(dbSkip())

Enddo

oReport:Section(1):Finish()

Return Nil                       	


Static Function RelImp

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL wnrel
LOCAL cDesc1:=STR0001	//"Emissao das cotacoes de compras"
LOCAL cDesc2:=""
LOCAL cDesc3:=" "
LOCAL Tamanho:="G"
LOCAL aPerg  :={}         

PRIVATE titulo:="Relatório de conferância de importação da Nota Fiscal Eletrônica"
PRIVATE aReturn := { STR0003, 1,STR0004, 2, 2, 1, "",0 }		//"Zebrado"###"Administracao"
PRIVATE nomeprog:="SMImpNfe",nLastKey := 0

wnrel  := "SMImpNfeR"

SetPrint("SMImpNfeR","Relatório de Conferância",,Tamanho,.F.,.T.)

If nLastKey = 27
	Set Filter To
	Return
EndIf

SetDefault()

RptStatus({|lEnd| RImp(@lEnd,wnrel)},Titulo)

EndPrint()

Return


Static Function RImp(lEnd,wnrel)

LOCAL cabec1   := ""
LOCAL cabec2   := ""
LOCAL cabec3   := ""
Local oSetPrint:= GetObjPrinter()

limite   := 80
li       := 80
m_pag    := 1
nPag     := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//³ Faz manualmente porque nao chama a funcao Cabec()                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 0,0 PSAY ""//AvalImp(Limite)

dbSelectArea("NFE")
SetRegua(RecCount())

oSetPrint:SendPrtInfo()

NFE->(dbGoTop())

While NFE->(!Eof())
	
	IncRegua()	

	If li > 60
	   li := Cabec(," NF-e     Emissão   Hora     Ver.NF-e N. Fiscal Ser     Valor Serviço Aliq.         Valor ISS        Créd. NF-e Client  Import Erro                                                                        Cód.ISS  Situação       ","","SMImpNfe")+1 //"Numero Nome //" DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL "
	//" NF-e     Emissão   Hora     Ver.NF-e N. Fiscal Ser     Valor Serviço Aliq.         Valor ISS        Créd. NF-e Client  Import Erro                                                                        Cód.ISS  Situação       
	//  XXXXXXXX XX/XX/XXX XX:XX:XX XXXXXXXX XXXXXXXXX XXX 99,999,999,999.99 99.99 99,999,999,999.99 99,999,999,999.99 XXXXXX  X      XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXX C
	//  123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	//          10        20        30        40        50        60        70        80        90       100       110       120       130       140      150       160        170       180       190       200       210       220       230
	EndIf	
	
	li ++	
	@li,  00 PSay NFE->NFE
	@li,  10 PSay DTOC(NFE->EMISSAO)
	@li,  20 PSay NFE->HORA PICTURE "@R 99:99:99"
	@li,  29 PSay NFE->VERIFICA
	@li,  38 PSay NFE->RPS
	@li,  48 PSay NFE->SERIE
	@li,  52 PSay NFE->VALSERV PICTURE PesqPict("SFT","FT_VALCONT")
	@li,  70 PSay NFE->ALIQUOTA PICTURE PesqPict("SFT","FT_ALIQICM")
	@li,  76 PSay NFE->VALISS PICTURE PesqPict("SFT","FT_VALICM")
	@li,  94 PSay NFE->VALCRED PICTURE PesqPict("SFT","FT_CREDNFE")
	@li, 113 PSay NFE->CLIENTE
	@li, 121 PSay Iif(NFE->IMPORT=="1","S","N")
	@li, 128 PSay SubStr(NFE->ERRO,1,75)
	If Len(AllTrim(NFE->ERRO)) > 75
		li++
		@li, 128 PSay SubStr(NFE->ERRO,76,Len(AllTrim(NFE->ERRO)))	
	EndIf
	@li, 205 PSay NFE->CODISS PICTURE PesqPict("SFT","FT_CODISS")
	@li, 213 PSay NFE->SITUACAO
//	@li, 262 PSay NFE->QTD PICTURE PesqPict("SFT","FT_QUANT")
			
	NFE->(dbSkip())
EndDo


MS_FLUSH()


Return
