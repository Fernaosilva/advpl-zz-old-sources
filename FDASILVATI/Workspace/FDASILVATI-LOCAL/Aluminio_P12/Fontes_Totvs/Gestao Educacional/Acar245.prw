#INCLUDE "ACAR245.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSOLE.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR245	³ Autor ³  Carlos Queiroz       ³ Data ³ 30/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio - Ficha de Registro de Diplomas - Word      	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR245()

Local   cPerg	 := "ACR245"
Private nLastKey := 0

Private INCLUI := .F.
Private ALTERA := .F.
Private oText  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³As variaveis INCLUI e ALTERA funcionam apenas em funcoes de manipulacao de dados e a variavel     ³
//³oText nao funciona em relatorios, devido a isso, eh necessario a declaracao das mesmas como False.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametros utilizados          	³
//³mv_par01 --> RA de?     		    ³
//³mv_par02 --> RA ate?             ³
//³mv_par03 --> Nome de?  		    ³
//³mv_par04 --> Nome ate?           ³
//³mv_par05 --> Curso Padrao de?    ³
//³mv_par06 --> Curso Padrao ate?   ³
//³mv_par07 --> Periodo Letivo de?  ³
//³mv_par08 --> Periodo Letivo ate? ³
//³mv_par09 --> Periodo de?         ³
//³mv_par10 --> Periodo ate?        ³
//³mv_par11 --> Habilitacao de?     ³
//³mv_par12 --> Habilitacao ate?    ³
//³mv_par13 --> Habilitacao2 de?    ³
//³mv_par14 --> Habilitacao2 ate?   ³
//³mv_par15 --> Ano de?             ³
//³mv_par16 --> Ano ate?            ³
//³mv_par17 --> Unidade de?         ³
//³mv_par18 --> Unidade ate?        ³
//³mv_par19 --> Turno de?           ³
//³mv_par20 --> Turno ate?          ³
//³mv_par21 --> Oficio de?          ³
//³mv_par22 --> Oficio ate?         ³
//³mv_par23 --> Lote de?            ³
//³mv_par24 --> Lote ate?           ³
//³mv_par25 --> Registro de?        ³
//³mv_par26 --> Registro ate?       ³
//³mv_par27 --> Dt. Disponivel de?  ³
//³mv_par28 --> Dt. Disponivel ate? ³
//³mv_par29 --> Gerar?              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AjustaSx1(cPerg)             
	
If Pergunte(cPerg,.T.) 		 
	
	ACR245TRB()
	if !empty("TRB")
		Processa({||ACR245Imp()}, STR0001 )	// Chamada da rotina de impressao do relat¢rio...   //"Processando..."
	Else
		MsgAlert(OemToAnsi(STR0002))	       //"Parâmetros não localizados!"
	Endif
ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1 ³ Autor ³  Carlos Queiroz       ³ Data ³ 30/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Criacao de perguntas do SX1 no fonte utilizando PutSX1     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR245 - Gestao Educacional                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1(cPerg)

Local aArea := GetArea()      

PutSx1( cPerg, "01", STR0003, STR0003, STR0003, "mv_ch1","C",15,0,0,"G","Vazio() .or. Existcpo('JA2')"        ,"JA2"   ,"","","MV_PAR01"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"RA de?"###"RA de?"###"RA de?"
PutSx1( cPerg, "02", STR0004, STR0004, STR0004, "mv_ch2","C",15,0,0,"G","'Z' $ MV_PAR02 .or. ExistCpo('JA2')" ,"JA2"   ,"","","MV_PAR02"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"RA ate?"###"RA ate?"###"RA ate?"
PutSx1( cPerg, "03", STR0005, STR0005, STR0005, "mv_ch3","C",60,0,0,"G","Vazio() .or. Existcpo('JA2')"        ,"JA2001","","","MV_PAR03"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Nome de?"###"Nome de?"###"Nome de?"
PutSx1( cPerg, "04", STR0006, STR0006, STR0006, "mv_ch4","C",60,0,0,"G","'Z' $ MV_PAR04 .or. ExistCpo('JA2')" ,"JA2001","","","MV_PAR04"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Nome ate?"###"Nome ate?"###"Nome ate?"
PutSx1( cPerg, "05", STR0007, STR0007, STR0007, "mv_ch5","C",06,0,0,"G","Vazio() .or. Existcpo('JAF')"        ,"JAF"   ,"","","MV_PAR05"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")  //"Curso Padrao de?"###"Curso Padrao de?"###"Curso Padrao de?"
PutSx1( cPerg, "06", STR0008, STR0008, STR0008, "mv_ch6","C",06,0,0,"G","'Z' $ MV_PAR06 .or. ExistCpo('JAF')" ,"JAF"   ,"","","MV_PAR06"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Curso Padrao ate?"###"Curso Padrao ate?"###"Curso Padrao ate?"
PutSx1( cPerg, "07", STR0009, STR0009, STR0009, "mv_ch7","C",02,0,0,"G",""                                    ,"",""   ,"","","MV_PAR07",""," " ," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Periodo Letivo de?"###"Periodo Letivo de?"###"Periodo Letivo de?"
PutSx1( cPerg, "08", STR0010, STR0010, STR0010, "mv_ch8","C",02,0,0,"G","'Z' $ MV_PAR08 .or. naovazio"        ,"",""   ,"","","MV_PAR08"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Periodo Letivo ate?"###"Periodo Letivo ate?"###"Periodo Letivo ate?"
PutSx1( cPerg, "09", STR0011, STR0011, STR0011, "mv_ch9","C",02,0,0,"G",""                                    ,"",""   ,"","","MV_PAR09",""," " ," "," "," "," "," "," "," "," "," "," "," ","","","")  //"Periodo de?"###"Periodo de?"###"Periodo de?"
PutSx1( cPerg, "10", STR0012, STR0012, STR0012, "mv_cha","C",02,0,0,"G","'Z' $ MV_PAR10 .or. naovazio"        ,"",""   ,"","","MV_PAR10"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Periodo ate?"###"Periodo ate?"###"Periodo ate?"
PutSx1( cPerg, "11", STR0013, STR0013, STR0013, "mv_chb","C",06,0,0,"G","Vazio() .or. Existcpo('JDK')"        ,"J50"   ,"","","MV_PAR11"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")  //"Habilitacao de?"###"Habilitacao de?"###"Habilitacao de?"
PutSx1( cPerg, "12", STR0014, STR0014, STR0014, "mv_chc","C",06,0,0,"G","'Z' $ MV_PAR12 .or. ExistCpo('JDK')" ,"J50"   ,"","","MV_PAR12"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Habilitacao ate?"###"Habilitacao ate?"###"Habilitacao ate?"
PutSx1( cPerg, "13", STR0015, STR0015, STR0015, "mv_chd","C",06,0,0,"G","Vazio() .or. Existcpo('JDK')"        ,"J50"   ,"","","MV_PAR13"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Habilitacao2 de?"###"Habilitacao2 de?"###"Habilitacao2 de?"
PutSx1( cPerg, "14", STR0016, STR0016, STR0016, "mv_che","C",06,0,0,"G","'Z' $ MV_PAR14 .or. ExistCpo('JDK')" ,"J50"   ,"","","MV_PAR14"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Habilitacao2 ate?"###"Habilitacao2 ate?"###"Habilitacao2 ate?"
PutSx1( cPerg, "15", STR0017, STR0017, STR0017, "mv_chf","C",04,0,0,"G",""                                    ,"",""   ,"","","MV_PAR15",""," " ," "," "," "," "," "," "," "," "," "," "," ","","","")  //"Ano de?"###"Ano de?"###"Ano de?"
PutSx1( cPerg, "16", STR0018, STR0018, STR0018, "mv_chg","C",04,0,0,"G","'Z' $ MV_PAR16 .or. naovazio"        ,"",""   ,"","","MV_PAR16"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Ano ate?"###"Ano ate?"###"Ano ate?"
PutSx1( cPerg, "17", STR0019, STR0019, STR0019, "mv_chh","C",06,0,0,"G","Vazio() .or. Existcpo('JA3')"        ,"JA3"   ,"","","MV_PAR17"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")  //"Unidade de?"###"Unidade de?"###"Unidade de?"
PutSx1( cPerg, "18", STR0020, STR0020, STR0020, "mv_chi","C",06,0,0,"G","'Z' $ MV_PAR18 .or. ExistCpo('JA3')" ,"JA3"   ,"","","MV_PAR18"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")  //"Unidade ate?"###"Unidade ate?"###"Unidade ate?"
PutSx1( cPerg, "19", STR0021, STR0021, STR0021, "mv_chj","C",03,0,0,"G",""                                    ,"",""   ,"","","MV_PAR19",""," " ," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Turno de?"###"Turno de?"###"Turno de?"
PutSx1( cPerg, "20", STR0022, STR0022, STR0022, "mv_chk","C",03,0,0,"G","'Z' $ MV_PAR20 .or. naovazio"        ,"",""   ,"","","MV_PAR20"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Turno ate?"###"Turno ate?"###"Turno ate?"
PutSx1( cPerg, "21", STR0023, STR0023, STR0023, "mv_chl","C",10,0,0,"G","Vazio() .or. Existcpo('JDV')"        ,"JDV"   ,"","","MV_PAR21"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Oficio de?"###"Oficio de?"###"Oficio de?"
PutSx1( cPerg, "22", STR0024, STR0024, STR0024, "mv_chm","C",10,0,0,"G","'Z' $ MV_PAR22 .or. ExistCpo('JDV')" ,"JDV"   ,"","","MV_PAR22"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Oficio ate?"###"Oficio ate?"###"Oficio ate?"
PutSx1( cPerg, "23", STR0025, STR0025, STR0025, "mv_chn","C",10,0,0,"G","Vazio() .or. Existcpo('JE4')"        ,"JE4"   ,"","","MV_PAR23"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Lote de?"###"Lote de?"###"Lote de?"
PutSx1( cPerg, "24", STR0026, STR0026, STR0026, "mv_cho","C",10,0,0,"G","'Z' $ MV_PAR24 .or. ExistCpo('JE4')" ,"JE4"   ,"","","MV_PAR24"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Lote ate?"###"Lote ate?"###"Lote ate?"
PutSx1( cPerg, "25", STR0027, STR0027, STR0027, "mv_chp","C",16,0,0,"G",""                                    ,"",""   ,"","","MV_PAR25"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Registro de?"###"Registro de?"###"Registro de?"
PutSx1( cPerg, "26", STR0028, STR0028, STR0028, "mv_chq","C",16,0,0,"G","'Z' $ MV_PAR26 .or. naovazio"        ,"",""   ,"","","MV_PAR26"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Registro ate?"###"Registro ate?"###"Registro ate?"
PutSx1( cPerg, "27", STR0029, STR0029, STR0029, "mv_chr","D",08,0,0,"G","naovazio"                            ,"",""   ,"","","MV_PAR27"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")  //"Dt. Disponivel de?"###"Dt. Disponivel de?"###"Dt. Disponivel de?"
PutSx1( cPerg, "28", STR0030, STR0030, STR0030, "mv_chs","D",08,0,0,"G","naovazio"                            ,"",""   ,"","","MV_PAR28"," "," "," "," "," "," "," "," "," "," "," "," "," ","","","")   //"Dt. Disponivel ate?"###"Dt. Disponivel ate?"###"Dt. Disponivel ate?"
PutSx1( cPerg, "29", STR0031, STR0031, STR0031, "mv_cht","N",01,0,0,"C",""                                    ,"",""   ,"",   "MV_PAR29","Impressora"," "," "," ","Arquivo"," "," "," ","MS-Word"," "," "," "," ","","","")  //"Gerar?"###"Gerar?"###"Gerar?"

RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ A245Imp	³ Autor ³  Carlos Queiroz       ³ Data ³ 01/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Chamada de impressao no WORD	  			 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ Rotina de impressao de Roteiro - Fabrica Express.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACR245Imp()

Local cArqDot     := "Ficha de Registro.DOT"       
Local cCaminho    := GetMv("MV_DIREST")   // Caminho onde sera montado o diretorio para armazenamento temporario do modelo 
Local cCodCurso
Local cRa
Local cCampo
Local nForIng
Private aRetcpo   := {}

Private cPathDot := Alltrim(GetPvProfString(GetEnvServer(),"rootpath","",GetADV97())) + GetMv("MV_DIRACA") + cArqDot   // Retorna o StartPath
Private cPathEst := Alltrim(cCaminho) 			//Diretorio onde o arquivo sera gravado

MontaDir(cPathEst)                  	

If !File(cPathDot) 						// Verifica a existencia do DOT no ROOTPATH Protheus / Servidor
	
	MsgAlert(OemToAnsi(STR0032) + cArqDot + OemToAnsi(STR0033)) //"Erro na abertura do "###", modelo .DOT não encontrado!!! "

Else
	
	If File( cPathEst + cArqDot )
		
		Ferase( cPathEst + cArqDot )

	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso encontre arquivo jah gerado na estacao com o mesmo nome, ³
	//³ele eh apagado primeiramente antes de gerar a nova impressao. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CpyS2T(cPathDot,cPathEst,.F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Copia do Server para o Remote, eh necessario                                   ³
	//³para que o wordview e o proprio word possam preparar o arquivo para impressao e³
	//³ou visualizacao .... copia o DOT que esta no ROOTPATH Protheus para o PATH da  ³
	//³estacao , por exemplo C:\WORDTMP                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCampo := "JA2_FORING"
	ACR245Box(cCampo)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gerando novo documento do Word na estacao                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	DbSelectArea("TRB")
	TRB->( DbGoTop() )
	While TRB->(!Eof())
		
		BeginMsOle()
		hWord := OLE_CreateLink()
		OLE_SetPropertie ( hWord,.F.)
		OLE_NewFile( hWord, cPathEst + cArqDot )
	
		OLE_SetDocumentVar(hWord,  "cNomInst"   , ALLTRIM(SM0->M0_NOME))
		OLE_SetDocumentVar(hWord,  "cNumRa" 	, ALLTRIM(TRB->NUMERO))
		OLE_SetDocumentVar(hWord,  "cNome"	    , ALLTRIM(TRB->NOME))
		OLE_SetDocumentVar(hWord,  "dDtNasc"    , IIF(SUBSTR((TRB->NASCIMENTO),7,2) >= "10",SUBSTR((TRB->NASCIMENTO),7,2),SUBSTR((TRB->NASCIMENTO),8,1))+STR0034+MESEXTENSO(VAL(SUBSTR((TRB->NASCIMENTO),5,2)))+STR0034+SUBSTR((TRB->NASCIMENTO),1,1)+"."+SUBSTR((TRB->NASCIMENTO),2,3) )  //" de "###" de "
		OLE_SetDocumentVar(hWord,  "cNatura"    , Posicione("SX5",1,xFilial("SX5")+"12"+ALLTRIM(TRB->NATURALIDADE),"X5_DESCRI"))
		OLE_SetDocumentVar(hWord,  "nRg"    	, ALLTRIM(TRB->RG))
		OLE_SetDocumentVar(hWord,  "cOrgExp"   	, ALLTRIM(TRB->ORGAOEXP))
		OLE_SetDocumentVar(hWord,  "cPai"		, ALLTRIM(TRB->PAI))
		OLE_SetDocumentVar(hWord,  "cMae"		, ALLTRIM(TRB->MAE))
	  	OLE_SetDocumentVar(hWord,  "cDinsti"	, MSMM( alltrim(TRB->INSTITUICAO )))
	   	OLE_SetDocumentVar(hWord,  "cPerAno" 	, ALLTRIM(TRB->PERLETJBE)+ "/"+ ALLTRIM(TRB->ANOLETJBE))
		
		If empty(TRB->FORMA)
			OLE_SetDocumentVar(hWord,  "cForIng"    , ALLTRIM(TRB->FORMA))
		Else
			nForIng := ALLTRIM(TRB->FORMA)
			OLE_SetDocumentVar(hWord,  "cForIng"    , aRetcpo[val(nForIng)][2])
		Endif

		OLE_SetDocumentVar(hWord,  "cDesc"      , ALLTRIM(TRB->DESCRICAO))
		OLE_SetDocumentVar(hWord,  "cTitulo"	, Posicione("SX5",1,xFilial("SX5")+"FX"+ALLTRIM(TRB->TITULO),"X5_DESCRI"))
		OLE_SetDocumentVar(hWord,  "cPerLe" 	, ALLTRIM(TRB->PERLETIV))
		OLE_SetDocumentVar(hWord,  "dDColac"    , IIF(SUBSTR((TRB->DTCOLAC),7,2) >= "10",SUBSTR((TRB->DTCOLAC),7,2),SUBSTR((TRB->DTCOLAC),8,1))+STR0034+MESEXTENSO(VAL(SUBSTR((TRB->DTCOLAC),5,2)))+STR0034+SUBSTR((TRB->DTCOLAC),1,1)+"."+SUBSTR((TRB->DTCOLAC),2,3) ) //" de "###" de "
		OLE_SetDocumentVar(hWord,  "cRegis"    	, ALLTRIM(TRB->DREGIS))
		OLE_SetDocumentVar(hWord,  "cDecret"	, MSMM( alltrim(TRB->DECRET )))
		OLE_SetDocumentVar(hWord,  "cRegist"    , ALLTRIM(TRB->REGIST))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualizando variaveis do documento                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par29<>3
			If mv_par29==1
				OLE_SetProperty( hWord, '208', .F. )
				OLE_UpdateFields(hWord)
				Sleep(500)
				OLE_PrintFile( hWord )
			Elseif mv_par29 == 2
				cRa  	   := TRB->NUMERO
				cCodCurso  := TRB->CODCURSO
				OLE_UpdateFields(hWord)
				Sleep(400)
				OLE_SaveAsFile( hWord, cPathEst+"Ficha_"+alltrim(cCodCurso)+"_"+alltrim(cRa) ) 
			Endif
		Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Fecha Documento Criado no Word                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		OLE_CLOSEFILE(hWord)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Encerra link de comunicacao com o word                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		OLE_CLOSELINK(hWord)

		EndMsOle()
	
		DbSkip()
	
	Enddo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha Documento Criado no Word                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_CLOSEFILE(hWord)  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Encerra link de comunicacao com o word                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_CLOSELINK(hWord)

EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exclui o arquivo de modelo do host local no caminho "c:\temp\"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File( cPathEst + cArqDot )
	Ferase( cPathEst + cArqDot )
EndIf

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ ACR245TRB  ³ Autor ³     Carlos Queiroz    ³ Data ³ 30/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso   	 ³ ACAR245 - Gestao Educacional       				          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACR245TRB()

Local cQuery  := ""

dbselectarea("JDU")

cQuery := "SELECT "
cQuery += "JAF.JAF_COD CODCURSO, JAF.JAF_DESC DESCRICAO, JAR.JAR_DPERLE PERLETIV , JA2.JA2_NOME    NOME , JA2.JA2_NUMRA NUMERO  , "
cQuery += "JA2.JA2_NATURA NATURALIDADE, JA2.JA2_DTNASC NASCIMENTO , JA2.JA2_RG RG , JA2.JA2_ORGEXP ORGAOEXP, JA2.JA2_PAI PAI , "
cQuery += "JA2.JA2_MAE MAE, JA2.JA2_DCOLAC DTCOLAC , JAF.JAF_FORMAC TITULO, JA2.JA2_INSTIT INSTITUICAO, JCF.JCF_MEMO3 DECRET , "
cQuery += "JA2.JA2_FORING FORMA, JDU.JDU_DREGIS DREGIS, JDU.JDU_REGIST REGIST, JBE.JBE_PERLET PERLETJBE, JBE.JBE_ANOLET ANOLETJBE "

cQuery += " From "+RetSQLName("JDU")+" JDU, " +RetSQLName("JA2")+" JA2, "+RetSQLName("JAF")+" JAF, "
cQuery += +RetSQLName("JAH")+" JAH, " +RetSQLName("JAR")+" JAR, " +RetSQLName("JCF")+" JCF, " +RetSQLName("JBE")+" JBE "

cQuery += "Where JDU.JDU_FILIAL  = '" + xFilial("JDU") +"' and "
cQuery += " JA2.JA2_FILIAL  = '" + xFilial("JA2") +"' and "
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' and "
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and "
cQuery += " JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' and "
cQuery += " JCF.JCF_FILIAL  = '" + xFilial("JCF") +"' and "
cQuery += " JBE.JBE_FILIAL  = '" + xFilial("JBE") +"' and "

cQuery += " JDU.JDU_NUMRA  	   Between '" + mv_par01+ "' and '" + mv_par02+ "'
cQuery += " and JA2.JA2_NOME   Between '" + mv_par03+ "' and '" + mv_par04+ "'
cQuery += " and JDU.JDU_CURSO  Between '" + mv_par05+ "' and '" + mv_par06+ "'
cQuery += " and JDU.JDU_PERLET Between '" + mv_par07+ "' and '" + mv_par08+ "'
cQuery += " and JDU.JDU_PERIOD Between '" + mv_par09+ "' and '" + mv_par10+ "'
cQuery += " and JDU.JDU_HABILI Between '" + mv_par11+ "' and '" + mv_par12+ "'
cQuery += " and JDU.JDU_HABIL2 Between '" + mv_par13+ "' and '" + mv_par14+ "'
cQuery += " and JDU.JDU_ANOLET Between '" + mv_par15+ "' and '" + mv_par16+ "'
cQuery += " and JAH.JAH_UNIDAD Between '" + mv_par17+ "' and '" + mv_par18+ "'
cQuery += " and JAH.JAH_TURNO  Between '" + mv_par19+ "' and '" + mv_par20+ "'
cQuery += " and JDU.JDU_OFICIO Between '" + mv_par21+ "' and '" + mv_par22+ "'
cQuery += " and JDU.JDU_LOTE   Between '" + mv_par23+ "' and '" + mv_par24+ "'
cQuery += " and JDU.JDU_REGIST Between '" + mv_par25+ "' and '" + mv_par26+ "'
cQuery += " and JDU.JDU_DDISP  Between '" +dtos(mv_par27)+ "' and '" +dtos(mv_par28)+ "'
cQuery += " and JDU.JDU_NUMRA  = JA2.JA2_NUMRA   and JDU.JDU_CURSO = JAH.JAH_CODIGO
cQuery += " and JDU.JDU_CURSO  = JAR.JAR_CODCUR  and JDU.JDU_PERLET = JAR.JAR_PERLET
cQuery += " and JDU.JDU_CURSO  = JAF.JAF_COD and JDU.JDU_CURSO = JCF.JCF_CURSO
cQuery += " and JDU.JDU_NUMRA  = JBE.JBE_NUMRA and JDU.JDU_CURSO = JBE.JBE_CODCUR

cQuery += " and JDU.D_E_L_E_T_ <> '*' and JA2.D_E_L_E_T_ <> '*'
cQuery += " and JAF.D_E_L_E_T_ <> '*' and JAH.D_E_L_E_T_ <> '*' and JAR.D_E_L_E_T_ <> '*'
cQuery += " and JCF.D_E_L_E_T_ <> '*' and JBE.D_E_L_E_T_ <> '*'

cQuery := ChangeQuery(cQuery)
DbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACR245Box ³ Autor ³      Carlos Queiroz   ³ Data ³ 01/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento em array de conteudo de combobox.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso   	 ³ ACAR245 - Gestao Educacional        				          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ACR245Box(cCampo)

Local nCONT,nIgual
Local cCBox,cString
Local aSvArea := SX3->(GetArea())

SX3->(DbSetOrder(2))
SX3->(DbSeek(cCampo))

cCBox := SX3->(X3Cbox())
//-- Opcao 1   			 |Opcao 2|    Opcao 3  |           Opcao 4      |        Opcao 5       |   Opcao 6  |    Opcao 7  |   Opcao 8
//-- 01=Processo Seletivo;02=Enem;03=Entrevista;04=Transferencia Externa;05=Sem Processo Admin.;06=Historico;07=Prefeitura;08=Reingresso  
//   | À->nIgual        À->nCont
//   À->cString: 01=Processo Seletivo
//aRetcpo:={{01,Processo Seletivo},{02,ENEM},...}

While !Empty(cCBOX) 
   nCONT:=AT(";",cCBOX) 
   nIgual:=AT("=",cCBOX)
   cString:=AllTrim(SUBSTR(cCBOX,1,nCONT-1)) //Opcao
   IF nCont == 0
       AADD(aRetcpo,{SubStr(cString,1,nigual-1),SubStr(cString,nigual+1)})
      Exit
   Else
       AADD(aRetcpo,{SubStr(cString,1,nigual-1),SubStr(cString,nigual+1)})
   Endif 
   cCBOX:=SUBSTR(cCBOX,nCONT+1)
Enddo
   
RestArea(aSvArea)

Return aRetcpo