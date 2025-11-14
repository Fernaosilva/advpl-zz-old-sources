#INCLUDE "sm3m110.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "ISAMQry.ch"

#DEFINE IMPOSTOS 			1
#DEFINE CUSTOSIND 		2
#DEFINE MARGEM 			3

#DEFINE GRD_ESTRUTURA 	1
#DEFINE GRD_IMPOSTOS 	2
#DEFINE GRD_CUSTOSIND 	3
#DEFINE GRD_MARGEM 		4
#DEFINE GRD_SIMULA 		5

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm3m110  ³ Autor ³ Paulo Carnelossi      ³ Data ³ 06-11-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutecao - Formacao Preco de Venda              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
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
Function Sm3m110()

If GetMV("MV_FRMPRC") == "2"
	SM4M140()
Else
	Private aRotina 	:= menudef()	
		
	//Cria/Carrega perguntas				  
	LoadPerg("M3M11B")
	//Seta atalho para a tecla F12
	SetKey( VK_F12, { ||Pergunte("M3M11B",.T.)} ) 
						   
	mBrowse("SBX",STR0009,aRotina,,,,,M3M110Leg()) 
EndIf

Return

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{ STR0001,		"AxPesqui" , 1}) //"Pesquisar"
Aadd(aRotina,{ STR0002,		"M3M110Dlg", 2}) //"Visualizar"
Aadd(aRotina,{ STR0003,		"M3M110Dlg", 3}) //"Incluir"
Aadd(aRotina,{ STR0004,		"M3M110Dlg", 4}) //"Alterar"
Aadd(aRotina,{ STR0005,		"M3M110Dlg", 5}) //"Excluir"
Aadd(aRotina,{ STR0006,		"M3M110Dlg", 6}) //"Aplicar Preco"
Aadd(aRotina,{ STR0007,		"M3M110Dlg", 7}) //"Mudar Status"
Aadd(aRotina,{ STR0008,		"M3M110Leg", 8}) //"Legenda"
Aadd(aRotina,{ STR0039,		"StatusSim" ,9}) //Alterar Status Simultâneo
Aadd(aRotina,{ STR0041,		"SmSimulaS" ,10})//Simular PV Simultâneo
Aadd(aRotina,{ STR0046,		"SmApli" ,11})//Aplicar tabela Simultâneo
Aadd(aRotina,{ STR0036, { ||Pergunte("M3M11B",.T.)} ,12}) //"Parâmetros"

return aRotina
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M3M110Dlg ³ Autor ³ Paulo Carnelossi  	³ Data ³ 06/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para Incl/Alt/Excl/Vis-Form. Preco de Venda       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M3M110Dlg(ExpC1,ExpN1,ExpN2)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  ³±±
±±³			 ³ ExpN1 = Numero do registro 								  ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ sm3m110   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3M110Dlg(cAlias,nReg,nOpc,lInterface)

Local aCampos
Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aPosObj	:= {}
Local aRecSBZ	:= {}
Local aAuxHead := {}
Local aButtons	:= {}

Local oDlg
Local oWnd		:= GetMainWnd()

Local nRecSBX	:= 0
Local nMode     := If(nOpc == 3,VM_INSERT,If(nOpc == 4,VM_UPDATE,-1)) // utilizado FieldFunction()
Local nX, nY, nP
Local cCodProd
Local cItem

Local lRet      	:= .T.
Local lOk			:= .F.
Local lContinua	:= .T.
Local lSimula 		:= Iif (IsIncallStack("SmSimulaS"), .T., .F.)
Local lStatus 		:= .F.
Local oFolder

//Verifica se o F12 da rotina está como "SIM"
Local lFator := mv_par01 == 2

Default lInterface:= .T.

PRIVATE l110Visual:= .F.
PRIVATE l110Inclui:= .F.
PRIVATE l110Altera:= .F.
PRIVATE l110Deleta:= .F.
PRIVATE l110Aplica:= .F.
PRIVATE l110Status:= .F.
PRIVATE lUpCustoAd:= .F.

PRIVATE aGrade 	:= ARRAY(5)
PRIVATE oEnch

PRIVATE aHeader     := { {},{},{},{},{} }

PRIVATE aEstruRec   := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a funcao utilizada ( Incl.,Alt.,Visual.,Exclusao)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SBX")

Do Case
	Case 	nOpc == 2
		l110Visual := .T.
	Case 	nOpc == 3
		l110Inclui	:= .T.
	Case 	nOpc == 4
		l110Altera	:= .T.
	Case 	nOpc == 5
		l110Deleta	:= .T.
		l110Visual	:= .T.
	Case 	nOpc == 6
		l110Aplica	:= .T.
		l110Visual	:= .T.
	Case 	nOpc == 7
		l110Status	:= .T.
		l110Visual	:= .T.
EndCase

If ! l110Inclui
	cCodProd := SBX->BX_CODPROD
	nRecSBX  := SBX->(Recno())
EndIf

If (l110Altera .Or. l110Deleta) .And. SBX->BX_ATUSB1 == "2"
   HELP(2,"NOALTDEL",STR0023,STR0024)
   lContinua := .F.
EndIf	

If l110Aplica .And. SBX->BX_ATUSB1 $ " ;0;2"
   HELP(2,"NOAPLICA",If(SBX->BX_ATUSB1 $ " ;0",STR0025,STR0026),STR0022)
   lContinua := .F.
EndIf	

If lContinua
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa os campos Tabela SBX                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCampos	:= {}

	For nX := 1 TO FCount()
	   aAdd(aCampos,FieldDic(FieldName(nX),SD_FFIELD,"SBX"))
	Next		

	For nx := 1 to Len(aCampos)
		cCpo	:= "M->"+Trim(aCampos[nx])
		If l110Inclui
			&cCpo	    := CriaVar("SBX",Trim(aCampos[nx]))
		Else
			&cCpo	    := FieldGet(FieldPos(aCampos[nX]))
		EndIf	
	Next nx
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader[GRD_ESTRUTURA]                        	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAuxHead := {"G1_COMP","G1_DESCRI","G1_QUANT"}
	For nX := 1 TO Len(aAuxHead)
		AADD(aHeader[GRD_ESTRUTURA],;
						{ 	FieldDic(aAuxHead[nX],SD_FTITLE,"SG1"),;
							FieldDic(aAuxHead[nX],SD_FFIELD,"SG1"),;
	                  FieldDic(aAuxHead[nX],SD_FPICTURE,"SG1"),;
							FieldDic(aAuxHead[nX],SD_FSIZE,"SG1"),;
							FieldDic(aAuxHead[nX],SD_FDECIMAL,"SG1"),;
                     "",; //FieldFunction(FieldDic(aAuxHead[nX],SD_FVALID,"SG1"),nMode),;
							"",;
							FieldDic(aAuxHead[nX],SD_FTYPE,"SG1"),;
							FieldDic(aAuxHead[nX],SD_FCONPAD,"SG1"),;	
							"",;
						   FieldDic(aAuxHead[nX],SD_FCOMBOBOX,"SG1"),;	
				      		"",;//FieldDic(aAuxHead[nX],SD_FINITPAD,"SG1"),;
				        	.F.,; //FieldDic(aAuxHead[nX],SD_FREQUIRED,"SG1"),;
							.T.,; //FieldDic(aAuxHead[nX],SD_FVISUAL,"SG1"),;
							"",;	//FieldFunction(FieldDic(aAuxHead[nX],SD_FWHEN,"SG1"),nMode),;
				        	AClone(FieldDic(aAuxHead[nX],SD_FTRIGGER,"SG1"));
						} ;
			)
	Next nX
	AADD(aHeader[GRD_ESTRUTURA],;
					{ 	"Preço",; // FieldDic(aAuxHead[nX],SD_FTITLE,"SG1"),;
						"BZ_PRECO",; //FieldDic(aAuxHead[nX],SD_FFIELD,"SG1"),;
	               FieldDic("B1_UPRC",SD_FPICTURE,"SB1"),;
						12,;//FieldDic(aAuxHead[nX],SD_FSIZE,"SG1"),;
						2,;//FieldDic(aAuxHead[nX],SD_FDECIMAL,"SG1"),;
                  "",; //FieldFunction(FieldDic(aAuxHead[nX],SD_FVALID,"SG1"),nMode),;
						"",;
						"N",;//FieldDic(aAuxHead[nX],SD_FTYPE,"SG1"),;
						"",;//FieldDic(aAuxHead[nX],SD_FCONPAD,"SG1"),;	
						"",;
					   "",;//FieldDic(aAuxHead[nX],SD_FCOMBOBOX,"SG1"),;	
			      	"",;//FieldDic(aAuxHead[nX],SD_FINITPAD,"SG1"),;
			        	"",;//FieldDic(aAuxHead[nX],SD_FREQUIRED,"SG1"),;
						.T.,; //FieldDic(aAuxHead[nX],SD_FVISUAL,"SG1"),;
						"",;	//FieldFunction(FieldDic(aAuxHead[nX],SD_FWHEN,"SG1"),nMode),;
			        	"" ; //AClone(FieldDic(aAuxHead[nX],SD_FTRIGGER,"SG1"));
					} ;
		)
	AADD(aHeader[GRD_ESTRUTURA],;
					{ 	"Total",; // FieldDic(aAuxHead[nX],SD_FTITLE,"SG1"),;
						"BZ_TOTAL",; //FieldDic(aAuxHead[nX],SD_FFIELD,"SG1"),;
	               FieldDic("B1_UPRC",SD_FPICTURE,"SB1"),;
						12,;//FieldDic(aAuxHead[nX],SD_FSIZE,"SG1"),;
						2,;//FieldDic(aAuxHead[nX],SD_FDECIMAL,"SG1"),;
                  "",; //FieldFunction(FieldDic(aAuxHead[nX],SD_FVALID,"SG1"),nMode),;
						"",;
						"N",;//FieldDic(aAuxHead[nX],SD_FTYPE,"SG1"),;
						"",;//FieldDic(aAuxHead[nX],SD_FCONPAD,"SG1"),;	
						"",;
					   "",;//FieldDic(aAuxHead[nX],SD_FCOMBOBOX,"SG1"),;	
			      	"",;//FieldDic(aAuxHead[nX],SD_FINITPAD,"SG1"),;
			        	"",;//FieldDic(aAuxHead[nX],SD_FREQUIRED,"SG1"),;
						.T.,; //FieldDic(aAuxHead[nX],SD_FVISUAL,"SG1"),;
						"",;	//FieldFunction(FieldDic(aAuxHead[nX],SD_FWHEN,"SG1"),nMode),;
			        	"" ; //AClone(FieldDic(aAuxHead[nX],SD_FTRIGGER,"SG1"));
					} ;
		)


	aAuxHead := {"G1_CUSTOAD" ,"G1_PERCAD"}
	For nX := 1 TO Len(aAuxHead)
		AADD(aHeader[GRD_ESTRUTURA],;
						{ 	FieldDic(aAuxHead[nX],SD_FTITLE,"SG1"),;
							FieldDic(aAuxHead[nX],SD_FFIELD,"SG1"),;
	                  		FieldDic(aAuxHead[nX],SD_FPICTURE,"SG1"),;
							FieldDic(aAuxHead[nX],SD_FSIZE,"SG1"),;
							FieldDic(aAuxHead[nX],SD_FDECIMAL,"SG1"),;
                     		"M3110CusAd()",; //FieldFunction(FieldDic(aAuxHead[nX],SD_FVALID,"SG1"),nMode),;
							"",;
							FieldDic(aAuxHead[nX],SD_FTYPE,"SG1"),;
							FieldDic(aAuxHead[nX],SD_FCONPAD,"SG1"),;	
							"",;
							FieldDic(aAuxHead[nX],SD_FCOMBOBOX,"SG1"),;	
				      		FieldDic(aAuxHead[nX],SD_FINITPAD,"SG1"),;
				        	.F.,; //FieldDic(aAuxHead[nX],SD_FREQUIRED,"SG1"),;
							.F.,; //FieldDic(aAuxHead[nX],SD_FVISUAL,"SG1"),;
							"",;	//FieldFunction(FieldDic(aAuxHead[nX],SD_FWHEN,"SG1"),nMode),;
				        	AClone(FieldDic(aAuxHead[nX],SD_FTRIGGER,"SG1"));
						} ;
			)
	Next nX

	AADD(aHeader[GRD_ESTRUTURA],;
					{ 	"",; // FieldDic(aAuxHead[nX],SD_FTITLE,"SG1"),;
						"BZ_NULL",; //FieldDic(aAuxHead[nX],SD_FFIELD,"SG1"),;
	               "",;//FieldDic("B1_UPRC",SD_FPICTURE,"SB1"),;
						1,;//FieldDic(aAuxHead[nX],SD_FSIZE,"SG1"),;
						0,;//FieldDic(aAuxHead[nX],SD_FDECIMAL,"SG1"),;
                  "",; //FieldFunction(FieldDic(aAuxHead[nX],SD_FVALID,"SG1"),nMode),;
						"",;
						"C",;//FieldDic(aAuxHead[nX],SD_FTYPE,"SG1"),;
						"",;//FieldDic(aAuxHead[nX],SD_FCONPAD,"SG1"),;	
						"",;
					   "",;//FieldDic(aAuxHead[nX],SD_FCOMBOBOX,"SG1"),;	
			      	"",;//FieldDic(aAuxHead[nX],SD_FINITPAD,"SG1"),;
			        	"",;//FieldDic(aAuxHead[nX],SD_FREQUIRED,"SG1"),;
						.F.,; //FieldDic(aAuxHead[nX],SD_FVISUAL,"SG1"),;
						FieldFunction({{nMode, "M3M110Volta(1)"}},nMode),;
			        	"" ; //AClone(FieldDic(aAuxHead[nX],SD_FTRIGGER,"SG1"));
					} ;
		)
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader[GRD_ESTRUTURA]                        	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAuxHead := {	{},;
						{"BZ_DESCRI","BZ_VALOR","BZ_INDIC"},;
						{"BZ_DESCRI","BZ_VALOR"},;
						{"BZ_TABELA","BZ_DESCRI","BZ_VALOR","BZ_INDIC","BZ_OPER"},;
						{"BZ_TABELA","BZ_DESCRI","BZ_VALOR"};
					}
					
	For nY := 2 TO Len(aAuxHead) //comeca grade 2 
	
		For nX := 1 TO Len(aAuxHead[nY])
			AADD(aHeader[nY],;
						{ 	FieldDic(aAuxHead[nY][nX],SD_FTITLE,"SBZ"),;
							FieldDic(aAuxHead[nY][nX],SD_FFIELD,"SBZ"),;
	                  FieldDic(aAuxHead[nY][nX],SD_FPICTURE,"SBZ")+If(nY == Len(aAuxHead).And.nX==2,"99",""),;
							FieldDic(aAuxHead[nY][nX],SD_FSIZE,"SBZ"),;
							If(nY == Len(aAuxHead),4,FieldDic(aAuxHead[nY][nX],SD_FDECIMAL,"SBZ")),;
                     FieldFunction(FieldDic(aAuxHead[nY][nX],SD_FVALID,"SBZ"),nMode),;
							"",;
							FieldDic(aAuxHead[nY][nX],SD_FTYPE,"SBZ"),;
							FieldDic(aAuxHead[nY][nX],SD_FCONPAD,"SBZ"),;	
							"",;
						   FieldDic(aAuxHead[nY][nX],SD_FCOMBOBOX,"SBZ"),;	
				      	FieldDic(aAuxHead[nY][nX],SD_FINITPAD,"SBZ"),;
				        	If(nY == 5, .F. , FieldDic(aAuxHead[nY][nX],SD_FREQUIRED,"SBZ") ),;
							If(nY == 5, .T. , FieldDic(aAuxHead[nY][nX],SD_FVISUAL,"SBZ") ),;
							FieldFunction(FieldDic(aAuxHead[nY][nX],SD_FWHEN,"SBZ"),nMode),;
				        	AClone(FieldDic(aAuxHead[nY][nX],SD_FTRIGGER,"SBZ"));
						} ;
				)
		Next Nx
		// Campos NULL para melhorar visualizacao da grade
		AADD(aHeader[nY],;
						{ 	"",; // FieldDic(aAuxHead[nX],SD_FTITLE,"SG1"),;
							"BZ_NULL",; //FieldDic(aAuxHead[nX],SD_FFIELD,"SG1"),;
	         	      "X",;//FieldDic("B1_UPRC",SD_FPICTURE,"SB1"),;
							1,;//FieldDic(aAuxHead[nX],SD_FSIZE,"SG1"),;
							0,;//FieldDic(aAuxHead[nX],SD_FDECIMAL,"SG1"),;
	                  "",; //FieldFunction(FieldDic(aAuxHead[nX],SD_FVALID,"SG1"),nMode),;
							"",;
							"C",;//FieldDic(aAuxHead[nX],SD_FTYPE,"SG1"),;
							"",;//FieldDic(aAuxHead[nX],SD_FCONPAD,"SG1"),;	
							"",;
						   "",;//FieldDic(aAuxHead[nX],SD_FCOMBOBOX,"SG1"),;	
				      	"",;//FieldDic(aAuxHead[nX],SD_FINITPAD,"SG1"),;
				        	"",;//FieldDic(aAuxHead[nX],SD_FREQUIRED,"SG1"),;
							.F.,; //FieldDic(aAuxHead[nX],SD_FVISUAL,"SG1"),;
							FieldFunction({{nMode, "M3M110Volta("+Str(nY,1,0)+")"}},nMode),;
			   	     	"" ; //AClone(FieldDic(aAuxHead[nX],SD_FTRIGGER,"SG1"));
						} ;
			)
	Next nY

	DbSelectArea("SBX")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o calculo automatico de dimensoes de objetos     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize := MsAdvSize(,.F.,400)
	aObjects := {} 
	
	AAdd( aObjects, { 300, 60, .T., .T. } )
	AAdd( aObjects, { 290, 135, .T., .F. } )
	
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects, .T. )
	
	DEFINE MSDIALOG oDlg TITLE STR0009 From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL //Formacao de Precos de Venda
	
		oDlg:lMaximized := .F.	

		If nOpc == 7 //Mudar Status 
			oEnch := MsMGet():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],"SBX",2,,aCampos)
		Else
			oEnch := MsMGet():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],"SBX",nOpc,,aCampos)
		EndIf
		
		oFolder := TFolder():New(aPosObj[2,1],aPosObj[2,2],{STR0010,STR0011,STR0012,STR0013,STR0014},{},oDlg,,,, .T., .T.,aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1])

		For nX := 1 TO Len(oFolder:aDialogs)
		
			oFolder:aDialogs[nX]:oFont := oDlg:oFont
			
		Next

		aGrade[GRD_ESTRUTURA]	:= MsGetDados():New(10,2,aPosObj[2,3]-aPosObj[2,1]-16,aPosObj[2,4]-6,aHeader[GRD_ESTRUTURA]	,nOpc,,,"M3M110LinOK","M3M110TdOK",,,,,,,,,oFolder:aDialogs[GRD_ESTRUTURA])
		aGrade[GRD_IMPOSTOS] 	:= MsGetDados():New(10,2,aPosObj[2,3]-aPosObj[2,1]-16,aPosObj[2,4]-6,aHeader[GRD_IMPOSTOS]	,nOpc,,,"M3M110LinOK","M3M110TdOK",,,,,,,,,oFolder:aDialogs[GRD_IMPOSTOS])
		aGrade[GRD_CUSTOSIND]	:= MsGetDados():New(10,2,aPosObj[2,3]-aPosObj[2,1]-16,aPosObj[2,4]-6,aHeader[GRD_CUSTOSIND]	,nOpc,,,"M3M110LinOK","M3M110TdOK",,,,,,,,,oFolder:aDialogs[GRD_CUSTOSIND])
		aGrade[GRD_MARGEM] 		:= MsGetDados():New(10,2,aPosObj[2,3]-aPosObj[2,1]-16,aPosObj[2,4]-6,aHeader[GRD_MARGEM]		,nOpc,,,"M3M110LinOK","M3M110TdOK",,,,,,,,,oFolder:aDialogs[GRD_MARGEM])
		aGrade[GRD_SIMULA] 		:= MsGetDados():New(10,2,aPosObj[2,3]-aPosObj[2,1]-16,aPosObj[2,4]-6,aHeader[GRD_SIMULA]		,nOpc,,,"M3M110LinOK","M3M110TdOK",,,,,,,,,oFolder:aDialogs[GRD_SIMULA])

		aGrade[GRD_ESTRUTURA]:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		aGrade[GRD_IMPOSTOS]:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		aGrade[GRD_CUSTOSIND]:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		aGrade[GRD_MARGEM]:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		aGrade[GRD_SIMULA]:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

		aGrade[GRD_ESTRUTURA]	:oBrowse:bGotFocus	:= {|| M3M110CabOk(oEnch,l110Visual,GRD_ESTRUTURA	,aGrade,lInterface) }
		aGrade[GRD_IMPOSTOS] 	:oBrowse:bGotFocus	:= {|| M3M110CabOk(oEnch,l110Visual,GRD_IMPOSTOS	,aGrade,lInterface) }
		aGrade[GRD_CUSTOSIND]	:oBrowse:bGotFocus	:= {|| M3M110CabOk(oEnch,l110Visual,GRD_CUSTOSIND	,aGrade,lInterface) }
		aGrade[GRD_MARGEM] 		:oBrowse:bGotFocus	:= {|| M3M110CabOk(oEnch,l110Visual,GRD_MARGEM		,aGrade,lInterface) }
		aGrade[GRD_SIMULA] 		:oBrowse:bGotFocus	:= {|| M3M110CabOk(oEnch,l110Visual,GRD_SIMULA		,aGrade,lInterface) }
		aGrade[GRD_SIMULA] 		:nMode	:= -1  //para não dar erro quando pressionar seta para baixo nesta grade

		If ! l110Inclui
			aGrade[GRD_IMPOSTOS] 	:aCols := {}
			aGrade[GRD_CUSTOSIND]	:aCols := {}
			aGrade[GRD_MARGEM] 		:aCols := {}
			
			dbSelectArea("SBZ")
			dbSetOrder(1)
			dbSeek(xFilial("SBZ")+cCodProd)
			
			While ! Eof() .And. BZ_CODPROD == cCodProd .And. BZ_FILIAL == xFilial("SBX")
				aAdd( aRecSBZ, Recno() )
				nTpForm := VAL(BZ_TPFORM)
				
				If 		nTpForm == IMPOSTOS
					aAdd(	aGrade[GRD_IMPOSTOS]:aCols, Array(Len(aHeader[GRD_IMPOSTOS])+1) )
					aGrade[GRD_IMPOSTOS]:aCols[Len(aGrade[GRD_IMPOSTOS]:aCols)][aScan(aGrade[GRD_IMPOSTOS]:aHeader,{|x|AllTrim(x[2])=="BZ_DESCRI"})] := BZ_DESCRI
					aGrade[GRD_IMPOSTOS]:aCols[Len(aGrade[GRD_IMPOSTOS]:aCols)][aScan(aGrade[GRD_IMPOSTOS]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})] := BZ_VALOR
					aGrade[GRD_IMPOSTOS]:aCols[Len(aGrade[GRD_IMPOSTOS]:aCols)][aScan(aGrade[GRD_IMPOSTOS]:aHeader,{|x|AllTrim(x[2])=="BZ_INDIC"})] := BZ_INDIC
					aGrade[GRD_IMPOSTOS]:aCols[Len(aGrade[GRD_IMPOSTOS]:aCols)][Len(aHeader[GRD_IMPOSTOS])+1] := .F.
					
				ElseIf 	nTpForm == CUSTOSIND
					aAdd(	aGrade[GRD_CUSTOSIND]:aCols, Array(Len(aHeader[GRD_CUSTOSIND])+1) )
					aGrade[GRD_CUSTOSIND]:aCols[Len(aGrade[GRD_CUSTOSIND]:aCols)][aScan(aGrade[GRD_CUSTOSIND]:aHeader,{|x|AllTrim(x[2])=="BZ_DESCRI"})] := BZ_DESCRI
					aGrade[GRD_CUSTOSIND]:aCols[Len(aGrade[GRD_CUSTOSIND]:aCols)][aScan(aGrade[GRD_CUSTOSIND]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})] 	:= BZ_VALOR
					aGrade[GRD_CUSTOSIND]:aCols[Len(aGrade[GRD_CUSTOSIND]:aCols)][Len(aHeader[GRD_CUSTOSIND])+1] := .F.
				
				ElseIf 	nTpForm == MARGEM
					aAdd(	aGrade[GRD_MARGEM]:aCols, Array(Len(aHeader[GRD_MARGEM])+1) )
					aGrade[GRD_MARGEM]:aCols[Len(aGrade[GRD_MARGEM]:aCols)][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_TABELA"})] := BZ_TABELA
					aGrade[GRD_MARGEM]:aCols[Len(aGrade[GRD_MARGEM]:aCols)][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_DESCRI"})] := BZ_DESCRI
					aGrade[GRD_MARGEM]:aCols[Len(aGrade[GRD_MARGEM]:aCols)][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})] := BZ_VALOR
					aGrade[GRD_MARGEM]:aCols[Len(aGrade[GRD_MARGEM]:aCols)][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_INDIC"})] := BZ_INDIC
					aGrade[GRD_MARGEM]:aCols[Len(aGrade[GRD_MARGEM]:aCols)][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_OPER"})] := BZ_OPER
					aGrade[GRD_MARGEM]:aCols[Len(aGrade[GRD_MARGEM]:aCols)][Len(aHeader[GRD_MARGEM])+1] := .F.
				
				EndIf
			
				dbSkip()
				
			End
		   //Funcao para preencher grade estrutura
			M3M110CabOk(oEnch,l110Visual,GRD_ESTRUTURA	,aGrade,lInterface)
			
			If M->BX_ATUSB1 $ "12"   // Simulado / ja aplicado a tabela
				If ! l110Altera
			   		M3M110Simula(nOpc,lFator,lInterface)
				EndIf   
			EndIf
		Endif
		
		If l110Inclui .OR. l110Altera
			aadd(aButtons,{"RECALC",{|| (lSimula := M3M110Simula(nOpc,lFator,lInterface)) },STR0014 ,STR0027 })		 //"Simulação Preço Venda" ## "Simula PV"
//			oFolder:bSetOption := {|| if(oFolder:nOption == 5, aGrade[SIMULA]:oBrowse:SetFocus(), .T.) }

		ElseIf l110Aplica
			oFolder:nOption := 5
		
		ElseIf l110Status
			aadd(aButtons,{"RECALC",{|| lStatus:=m3m110Stat() },STR0015 ,STR0028}) // "Mudar Status da Formação" ## "Alt. Status"
			oFolder:bSetOption := {|| (lStatus:=m3m110Stat(), .T.) }
		
		EndIf
	If lInterface
		ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{|| If(oEnch:ChkRequired() .And. M3M110LinOK() .And. M3M110Tudok(),(lOk:=.T.,oDlg:End()),lOk:=.F.) },{||oDlg:End()},,aButtons) ,oEnch:oBox:Align := CONTROL_ALIGN_TOP ,oFolder:Align := CONTROL_ALIGN_ALLCLIENT )
	EndIf
	
	If !lInterface .And. lSimula		
		M3M110Simula(nOpc,lFator,lInterface)
	EndIf
	
	If (lOk .Or. !lInterface) .And. (l110Inclui .Or. l110Deleta .Or. l110Altera)
		
		If l110Altera
			If lSimula .Or. !lInterface
				M->BX_ATUSB1 := "1"  //Simulado
			Else
				M->BX_ATUSB1 := "0"  //Em Formacao
			EndIf	
		EndIf
			
		Begin Transaction
			M3M110Grv( nRecSBX, aRecSBZ, l110Deleta, aGrade)
		End Transaction
		
	ElseIf (lOk .Or. !lInterface).And. l110Aplica
		Begin Transaction
		  	
		  	dbSelectArea("SB1")         
		  	If	dbSeek(xFilial("SB1")+cCodProd)
		  			RecLock("SB1",.F.)
			  		SB1->B1_PRV1 := SBX->BX_PRV1
			  		SB1->B1_PRV2 := SBX->BX_PRV2
			  		SB1->B1_PRV3 := SBX->BX_PRV3
		  			MsUnLock()
		            // Atualiza Tabea de Preço de Venda DA0
		            For nP:=1 To len(aGrade[GRD_MARGEM]:aCols)
						dbSelectArea("DA1")
						dbSetOrder(1)
						dbSeek(xFilial("DA1")+aGrade[GRD_MARGEM]:aCols[nP][1]+cCodProd) //DA1_FILIAL+DA1_CODTAB+DA1_CODPRO...						
		                
						If !(aGrade[GRD_MARGEM]:aCols[nP][1] $ "001/002/003")
							dbSelectArea("SBZ")
							dbSeek(xFilial("SBZ")+cCodProd+"5"+aGrade[GRD_MARGEM]:aCols[nP][1]) // SBZ->BZ_CODPROD + SBZ->BZ_TPFORM + SBZ->BZ_TABELA
							RecLock("DA1",.F.)
							DA1->DA1_PRCBAS := SBZ->BZ_PRECO
							DA1->DA1_PRCVEN := SBZ->BZ_PRECO
							MsUnLock()
						EndIf
					Next
					
					dbSelectArea("SBX")
					dbGoto(nRecSBX)
					RecLock("SBX",.F.)
				  	SBX->BX_ATUSB1 := "2"
				  	MsUnLock()
		  	EndIf	
		  	
		 End Transaction

	ElseIf lOk .And. l110Status 
		
		If ! lStatus
		
			HELP(2,"NOSTATUS",STR0021,STR0022) //"Novo status não foi definido."##"Abandonando a operação."
		
		Else 
		   
		   dbSelectArea("SBX")
		   
		   Begin Transaction
				dbGoto(nRecSBX)
				RecLock("SBX",.F.)
			   SBX->BX_ATUSB1 := Str( MV_PAR01 - 1 ,1,0)
			   MsUnLock()
			End Transaction
			   
		EndIf	
	EndIf
	
EndIf
If !lInterface
	oDlg:End()
	oFolder:End()
	FreeObj(oench)
	Freeobj(oFolder)
	Freeobj(odlg)
EndIf
//Restaura perguntes do F12
Pergunte("M3M11B",.F.)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³M3M110Grv ³ Autor ³Paulo Carnelossi       ³ Data ³ 06-11-02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua a Gravacao do Cadastro de Formacao Preco Venda       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ sm3m110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M3M110Grv(nRecSBX,aRecSBZ,lDeleta,aGrade)

Local nX, nY, nZ
Local nCtdAux 	:= 1
Local bCampo 	:= {|n| FieldName(n) }
Local lAltera	:= (nRecSBX!=0)
Local aSnapShot
Local oTLogger := SmGetTblogger("database")

If !lDeleta
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a gravacao do cabecalho - SBX                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SBX")
	
	If lAltera
		dbGoto(nRecSBX)
		RecLock("SBX",.F.)
	Else
		RecLock("SBX",.T.)
	EndIf
	For nx := 1 TO FCount()
		FieldPut(nx,M->&(EVAL(bCampo,nx)))
	Next nx
	SBX->BX_FILIAL := xFilial("SBX")
	MsUnlock()
	
	
   dbSelectArea("SBZ")
   
	For nX := GRD_IMPOSTOS TO GRD_SIMULA

		For nY := 1 TO Len(aGrade[nX]:aCols)
	
		    //Somente os registros nao deletados
			If ! aGrade[nX]:aCols[nY][Len(aHeader[nX])+1]
				If lAltera .And. nCtdAux <= Len(aRecSBZ)
			 		//aproveitamento de registros
					dbGoto(aRecSBZ[nCtdAux])
					RecLock("SBZ",.F.)
					nCtdAux++
						
					//limpa registro
					For nZ := 1 TO FCount()
						If ValType(FieldGet(nZ)) == "C"
							FieldPut(nZ, "")
						ElseIf ValType(FieldGet(nZ)) == "N"
							FieldPut(nZ, 0)
						ElseIf ValType(FieldGet(nZ)) == "D"
							FieldPut(nZ, CTOD(Space(8)))
						EndIf
					Next nZ
					
				Else
					//incluir registro
					RecLock("SBZ",.T.)					
				
				EndIf
				
				SBZ->BZ_FILIAL	:=	xFilial("SBZ")
				SBZ->BZ_CODPROD := M->BX_CODPROD
				
		    	If 	 nX == GRD_IMPOSTOS
		    		nPosDesc	:= aScan(aGrade[GRD_IMPOSTOS]:aHeader,{|x|AllTrim(x[2])=="BZ_DESCRI"})
					nPosVlr	:= aScan(aGrade[GRD_IMPOSTOS]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})
					nPosInd	:= aScan(aGrade[GRD_IMPOSTOS]:aHeader,{|x|AllTrim(x[2])=="BZ_INDIC"})
					
					SBZ->BZ_TPFORM := Str(IMPOSTOS,1,0)
					SBZ->BZ_DESCRI := aGrade[GRD_IMPOSTOS]:aCols[nY][nPosDesc]
					SBZ->BZ_VALOR 	:=	aGrade[GRD_IMPOSTOS]:aCols[nY][nPosVlr]
					SBZ->BZ_INDIC  := aGrade[GRD_IMPOSTOS]:aCols[nY][nPosInd]
					
			 	ElseIf nX == GRD_CUSTOSIND
				 	nPosDesc	:= aScan(aGrade[GRD_CUSTOSIND]:aHeader,{|x|AllTrim(x[2])=="BZ_DESCRI"})
					nPosVlr	:= aScan(aGrade[GRD_CUSTOSIND]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})
					
					SBZ->BZ_TPFORM := Str(CUSTOSIND,1,0)
					SBZ->BZ_DESCRI := aGrade[GRD_CUSTOSIND]:aCols[nY][nPosDesc]
					SBZ->BZ_VALOR 	:=	aGrade[GRD_CUSTOSIND]:aCols[nY][nPosVlr]

		    	ElseIf nX == GRD_MARGEM
					nPosTab	:= aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_TABELA"})
					nPosDesc	:= aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_DESCRI"})
					nPosVlr	:= aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})
					nPosInd	:= aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_INDIC"})
					nPosOper	:=	aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_OPER"})
		    	   
		   		SBZ->BZ_TPFORM := Str(MARGEM,1,0)
		    		SBZ->BZ_TABELA := aGrade[GRD_MARGEM]:aCols[nY][nPosTab]
		    		SBZ->BZ_DESCRI := aGrade[GRD_MARGEM]:aCols[nY][nPosDesc]
		    		SBZ->BZ_VALOR 	:=	aGrade[GRD_MARGEM]:aCols[nY][nPosVlr]
					SBZ->BZ_INDIC  := aGrade[GRD_MARGEM]:aCols[nY][nPosInd]
					SBZ->BZ_OPER  	:= aGrade[GRD_MARGEM]:aCols[nY][nPosOper]
					
				ElseIf nX == GRD_SIMULA
					nPosTab	:= aScan(aGrade[GRD_SIMULA]:aHeader,{|x|AllTrim(x[2])=="BZ_TABELA"})
					nPosDesc:= aScan(aGrade[GRD_SIMULA]:aHeader,{|x|AllTrim(x[2])=="BZ_DESCRI"})
					nPosVlr	:= aScan(aGrade[GRD_SIMULA]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})

					SBZ->BZ_TPFORM  := "5"
					SBZ->BZ_TABELA := aGrade[GRD_SIMULA]:aCols[nY][nPosTab]
					SBZ->BZ_DESCRI := aGrade[GRD_SIMULA]:aCols[nY][nPosDesc]
					SBZ->BZ_PRECO  := aGrade[GRD_SIMULA]:aCols[nY][nPosVlr]
					
		    	EndIf
		    	
	    		MsUnlock()
		    	
		    EndIf
	
		Next nY
		
	Next nX		
	
	//se sobrou registros no aRecSBZ exclui
	If lAltera
		For nX := nCtdAux To Len(aRecSBZ)
			dbGoto(aRecSBZ[nx])
			RecLock("SBZ",.F.,.T.)
			dbDelete()
			MsUnlock()
		Next nX
	EndIf
	
	
	If Len(aEstruRec) > 0
		DbSelectArea("SG1")
		For nX := 1 to Len(aEstruRec)
			DbGoTo(aEstruRec[nX])
			aSnapShot := SmTabSnapShot("SG1")
			RecLock("SG1", .F.)
			G1_CUSTOAD := aGrade[GRD_ESTRUTURA]:aCols[nX][6]
			G1_PERCAD  := aGrade[GRD_ESTRUTURA]:aCols[nX][7]
			MsUnlock()
			oTLogger:Update("SG1", aSnapShot)
		Next nX
	EndIf
	
Else
	//exclui cabeca
	dbSelectArea("SBX")
	dbGoto(nRecSBX)
	RecLock("SBX",.F.,.T.)
	dbDelete()
	MsUnlock()
	
	//exclui itens
	dbSelectArea("SBZ")
	For nx := 1 to Len(aRecSBZ)
		dbGoto(aRecSBZ[nx])
		RecLock("SBZ",.F.,.T.)
		dbDelete()
		MsUnlock()
	Next nx
EndIf

Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M3M110TdOk ³ Autor ³ Paulo Carnelossi     ³ Data ³11-11-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida se existe algum item nao deletado no aCols           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³sm3m110                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M3M110TdOK()
Local lRet := .T.

If M3M110LinOK()
	lRet := .T.
Else 
	lRet := .F.
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M3M110LinOk³ Autor ³ Paulo Carnelossi     ³ Data ³11-11-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida se existe algum item nao deletado no aCols           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³sm3m110                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M3M110LinOK()
Local lRet := .T.
Local cCodTab := aGrade[GRD_MARGEM]:aCols[aGrade[GRD_MARGEM]:nAt][1]
Local nCn	:= 0

dbSelectArea("DA1")
dbSetOrder(1)
dbSeek(xFilial("DA1")+cCodTab+BX_CODPROD) // DA1_FILIAL+DA1_CODTAB+DA1_CODPRO+DA1_INDLOT+DA1_ITEM

If !aGrade[GRD_MARGEM]:aCols[aGrade[GRD_MARGEM]:nAt][Len(aHeader[GRD_MARGEM])+1]  // somente linhas nao excluidas
	If DA1->( !Eof()) .Or. cCodTab $ "001/002/003"
		lRet:=.T.
	Else
		HELP(2,"NOSTATUS","Produto não cadastrado na tabela de preço","Cadastre o produto no folder Margem")
		lRet:=.F.
	EndIf
	
	If lRet
		For nCn := 1 To Len(aGrade[GRD_MARGEM]:aCols)
			If nCn <> aGrade[GRD_MARGEM]:nAt
				If aGrade[GRD_MARGEM]:aCols[nCn][1] <> cCodTab .Or. aGrade[GRD_MARGEM]:aCols[nCn][Len(aHeader[GRD_MARGEM])+1]
		   			lRet:=.T.	    	
				Else
					HELP(2,"NOSTATUS","Tabela já informada","Informe outra tabela de preço no folder Margem")
					lRet:=.F.
					EXIT
				EndIf
			EndIf
		Next
	EndIf
EndIf
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M3M110TudOk ³ Autor ³ Paulo Carnelossi     ³ Data ³11-11-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida se existe algum item nao deletado no aCols            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³sm3m110                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M3M110Tudok()
Local lRet := .T.

If M3M110LinOK() .AND. M3110Del(GRD_MARGEM)
	lRet := .T.
Else
	lRet := .F.
	If !(M3110Del(GRD_MARGEM))
		HELP(2,"NOSTATUS","Não há itens no folder Margem","Cadastre o produto no folder Margem")
	EndIf
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M3M110CabOkºAutor  ³Paulo Carnelossi    º Data ³  11/11/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para quando a grade receber o foco preencher o cad.   º±±
±±º          ³de estruturas                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3M110CabOk(oMsmGet,l110Visual,nOpc,aGrade,lInterface)
Local lRet 			:= .T.
Local nLinMax 		:= 0
Local nCusTot 		:= 0
Local aEstruBak      := {}

If !oMsmGet:ChkRequired()
	lRet := .F.
	oMsmGet:oBox:SetFocus()
Else
	Do Case
		Case nOpc == GRD_ESTRUTURA
			If 	!Empty(aGrade[GRD_ESTRUTURA]:aCols)
				aEstruBak := aClone(aGrade[GRD_ESTRUTURA]:aCols)
			EndIf

			aGrade[GRD_ESTRUTURA]:aCols := {}

			nCusTot := M3M110Est(M->BX_CODPROD, aGrade[GRD_ESTRUTURA]:aCols, aEstruBak, 1)			
			nLinMax := Len(aGrade[GRD_ESTRUTURA]:aCols)
			If Len(aGrade[GRD_ESTRUTURA]:aCols) == 0
				nLinMax++
				aAdd(	aGrade[GRD_ESTRUTURA]:aCols, Array(Len(aHeader[GRD_ESTRUTURA])+1) )
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+M->BX_CODPROD)
				aGrade[GRD_ESTRUTURA]:aCols[Len(aGrade[GRD_ESTRUTURA]:aCols)][1] := "Este Produto "
				aGrade[GRD_ESTRUTURA]:aCols[Len(aGrade[GRD_ESTRUTURA]:aCols)][2] := "Não Possui Estrutura"
				M->BX_CUSREP := If( M->BX_BASEPRC == "1", SB1->B1_CUSTD, SB1->B1_UPRC)
				aGrade[GRD_ESTRUTURA]:aCols[Len(aGrade[GRD_ESTRUTURA]:aCols)][5] := M->BX_CUSREP
				aGrade[GRD_ESTRUTURA]:aCols[Len(aGrade[GRD_ESTRUTURA]:aCols)][Len(aHeader[GRD_ESTRUTURA])+1] := .F.
			Else
				nLinMax++
				aAdd(	aGrade[GRD_ESTRUTURA]:aCols, Array(Len(aHeader[GRD_ESTRUTURA])+1) )
				aGrade[GRD_ESTRUTURA]:aCols[Len(aGrade[GRD_ESTRUTURA]:aCols)][1] := "Total Geral "
				aGrade[GRD_ESTRUTURA]:aCols[Len(aGrade[GRD_ESTRUTURA]:aCols)][2] := "------------>"
				aGrade[GRD_ESTRUTURA]:aCols[Len(aGrade[GRD_ESTRUTURA]:aCols)][5] := nCusTot
				M->BX_CUSREP := nCusTot
				aGrade[GRD_ESTRUTURA]:aCols[Len(aGrade[GRD_ESTRUTURA]:aCols)][Len(aHeader[GRD_ESTRUTURA])+1] := .F.
			EndIf

			aGrade[GRD_ESTRUTURA]:nMax := nLinMax	
			If lInterface
				aGrade[GRD_ESTRUTURA]:refresh()
			EndIf
			
		Case nOpc == GRD_IMPOSTOS
			M3M110CabOk(oEnch,l110Visual,1,aGrade,lInterface)
			
		Case nOpc == GRD_CUSTOSIND
			M3M110CabOk(oEnch,l110Visual,1,aGrade,lInterface)
		
		Case nOpc == GRD_MARGEM
			M3M110CabOk(oEnch,l110Visual,1,aGrade,lInterface)

		Case nOpc == GRD_SIMULA
			M3M110CabOk(oEnch,l110Visual,1,aGrade,lInterface)

	EndCase

EndIf 

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M3M110StatºAutor  ³Paulo Carnelossi    º Data ³  11/11/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para mudar Status da Formacao de Precos             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3M110Stat()
Local aPerg := {}
Local cPerg := "M3M110"
//                       PORTUGUES      ESPANHOL        INGLES                                                PORT            ESP             ING                    POR          ESP          ING                POR           ESP          ING
Aadd(aPerg, {cPerg,"01","Status     ?","¿Estatus   ?","Status     ?","mv_ch1","N",1,0,1,"C"," ","mv_par01","1-Em Formação","1-En Formacion","1-Formation","","","2-Simulado","2-Simulado","2-Simulated","","","","","","","","","","","","","","","","",""})
CreateSX1(aPerg)

Return(Pergunte(cPerg, .T.))


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M3M110Simula ºAutor  ³Microsiga           º Data ³  11/11/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para preencher a Grade Simulacao de Preco de Vendas     º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3M110Simula(nOpc,lFator,lInterface)
Local aPrcAux := {}

Local nX, nY, nP
Local nCusIni
Local nPrcAux := 0

Local cCpoPrc

Local nZ 		:= 0
Local nFator	:= 0
Local lMva    := MV_PAR02 == 2 // Calculo antigo  do MVA é igual a 1 = Não;
Local nPercent   := 0 
Local cOperador  := ""
//Utiliza o cálculo antigo do preço de venda.
Default lFator     := .F.
Default lInterface := .T.

If lUpCustoAd
   HELP(2,"CUSTOADALT",STR0033,STR0034) // Custo Adicional alterado # Salve a formação de preço antes de simular o preço.
   Return .T.
EndIf

If Len(aGrade[GRD_SIMULA]:aCols) < 3
	aGrade[GRD_SIMULA]:aCols := {}
EndIf

If Len(aGrade[GRD_SIMULA]:aCols) == 0

	aAdd(	aGrade[GRD_SIMULA]:aCols, Array(Len(aHeader[GRD_SIMULA])+1) )
	aGrade[GRD_SIMULA]:aCols[Len(aGrade[GRD_SIMULA]:aCols)][Len(aHeader[GRD_SIMULA])+1] := .F.

	aAdd(	aGrade[GRD_SIMULA]:aCols, Array(Len(aHeader[GRD_SIMULA])+1) )
	aGrade[GRD_SIMULA]:aCols[Len(aGrade[GRD_SIMULA]:aCols)][Len(aHeader[GRD_SIMULA])+1] := .F.

	aAdd(	aGrade[GRD_SIMULA]:aCols, Array(Len(aHeader[GRD_SIMULA])+1) )
	aGrade[GRD_SIMULA]:aCols[Len(aGrade[GRD_SIMULA]:aCols)][Len(aHeader[GRD_SIMULA])+1] := .F.

	aGrade[GRD_SIMULA]:nMax := 3 // 03 Tabelas de Precos
	
	aGrade[GRD_SIMULA]:aCols[1][1] := "001"   // Tabela 1
	aGrade[GRD_SIMULA]:aCols[1][2] := GetMV("MV_PRCVEN1")
	aGrade[GRD_SIMULA]:aCols[1][3] := 0
	
	aGrade[GRD_SIMULA]:aCols[2][1] := "002"   // Tabela 2
	aGrade[GRD_SIMULA]:aCols[2][2] := GetMV("MV_PRCVEN2")
	aGrade[GRD_SIMULA]:aCols[2][3] := 0

	aGrade[GRD_SIMULA]:aCols[3][1] := "003"   // Tabela 3
	aGrade[GRD_SIMULA]:aCols[3][2] := GetMV("MV_PRCVEN3")
	aGrade[GRD_SIMULA]:aCols[3][3] := 0
    
	For nP:=1 To Len(aGrade[GRD_MARGEM]:aCols)
		If !(aGrade[GRD_MARGEM]:aCols[nP][1] $ "001/002/003")
			aAdd(	aGrade[GRD_SIMULA]:aCols, Array(Len(aHeader[GRD_SIMULA])+1) )                   
			aGrade[GRD_SIMULA]:aCols[Len(aGrade[GRD_SIMULA]:aCols)][Len(aHeader[GRD_SIMULA])+1] := .F.
	
			aGrade[GRD_SIMULA]:nMax++
	
			aGrade[GRD_SIMULA]:aCols[aGrade[GRD_SIMULA]:nMax][1] := aGrade[GRD_MARGEM]:aCols[nP][1]   // Tabela 
			aGrade[GRD_SIMULA]:aCols[aGrade[GRD_SIMULA]:nMax][2] := aGrade[GRD_MARGEM]:aCols[nP][2]   // Descrição
			aGrade[GRD_SIMULA]:aCols[aGrade[GRD_SIMULA]:nMax][3] := 0
		EndIf	
	Next

EndIf

nCusIni := M->BX_CUSREP

For nX := GRD_IMPOSTOS TO GRD_CUSTOSIND

	If nX == GRD_IMPOSTOS
	
		For nZ := 1 TO Len(aGrade[GRD_IMPOSTOS]:aCols)

	       If ! aGrade[GRD_IMPOSTOS]:aCols[nZ][Len(aHeader[GRD_IMPOSTOS])+1]  // somente linhas nao excluidas
				
				//---------------------------------------------------------------------------------
				//Caso o F12 da rotina esteja como "Não", o sistema irá calcular os impostos 
				//simplesmente aplicando a % sobre o custo (cálculo antigo).
				//Caso esteja como "SIM", será efetuado uma estimativa do Fator multiplicativo
				//(soma de todos os impostos), para trazer o valor correto somando os impostos.
				//----------------------------------------------------------------------------------
				If(lFator)
					If aGrade[GRD_IMPOSTOS]:aCols[nZ][aScan(aGrade[GRD_IMPOSTOS]:aHeader,{|x|AllTrim(x[2])=="BZ_INDIC"})]== "$"
		       		aAdd( aPrcAux, aGrade[GRD_IMPOSTOS]:aCols[nZ][aScan(aGrade[GRD_IMPOSTOS]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})] )
		       		
		       	ElseIf aGrade[GRD_IMPOSTOS]:aCols[nZ][aScan(aGrade[GRD_IMPOSTOS]:aHeader,{|x|AllTrim(x[2])=="BZ_INDIC"})]== "%"
		       		nFator+=aGrade[GRD_IMPOSTOS]:aCols[nZ][aScan(aGrade[GRD_IMPOSTOS]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})]/100
		       	EndIf
				
				Else
		       	If aGrade[GRD_IMPOSTOS]:aCols[nZ][aScan(aGrade[GRD_IMPOSTOS]:aHeader,{|x|AllTrim(x[2])=="BZ_INDIC"})]== "$"
		       		aAdd( aPrcAux, aGrade[GRD_IMPOSTOS]:aCols[nZ][aScan(aGrade[GRD_IMPOSTOS]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})] )
		       		
		       	ElseIf aGrade[GRD_IMPOSTOS]:aCols[nZ][aScan(aGrade[GRD_IMPOSTOS]:aHeader,{|x|AllTrim(x[2])=="BZ_INDIC"})]== "%"
		       		aAdd( aPrcAux, aGrade[GRD_IMPOSTOS]:aCols[nZ][aScan(aGrade[GRD_IMPOSTOS]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})]/100 * nCusIni )
		       		
		       	EndIf
		       EndIf

	       EndIf

	   Next nZ
	   
	ElseIf nX == GRD_CUSTOSIND
	   
	   For nZ := 1 TO Len(aGrade[GRD_CUSTOSIND]:aCols)
	       If ! aGrade[GRD_CUSTOSIND]:aCols[nZ][Len(aHeader[GRD_CUSTOSIND])+1] // somente linhas nao excluidas
	       		aAdd( aPrcAux, aGrade[GRD_CUSTOSIND]:aCols[nZ][aScan(aGrade[GRD_CUSTOSIND]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})] )
	       EndIf
	   Next nZ
	
	EndIf
	   
Next nX
	       
	       
		
//Aplica Valores ao Preco Inicial
nPrcAux := nCusIni
For nX := 1 TO Len(aPrcAux)
	nPrcAux += aPrcAux[nX]
Next nX

//Ajusta o fator
nFator	:= 1-nFator

//Aplicar Margem de Lucro
For nZ := 1 TO Len(aGrade[GRD_SIMULA]:aCols)  // Antiga 03 Tabelas de Precos
   
	aGrade[GRD_SIMULA]:aCols[nZ][3] := nPrcAux

	For nX := 1 TO Len(aGrade[GRD_MARGEM]:aCols)
		
		If ! aGrade[GRD_MARGEM]:aCols[nX][Len(aHeader[GRD_MARGEM])+1]  .And. ;	// nao considerar linhas Excluidas 
         aGrade[GRD_SIMULA]:aCols[nZ][1] == aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_TABELA"})] // se pertencer a Tabela
         
         If aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_INDIC"})] == "$"
         
	         If aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_OPER"})] == "+"         
		         aGrade[GRD_SIMULA]:aCols[nZ][3] += aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})]
         
				ElseIf aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_OPER"})] == "-"
					aGrade[GRD_SIMULA]:aCols[nZ][3] -= aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})]

				ElseIf aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_OPER"})] == "*"
					aGrade[GRD_SIMULA]:aCols[nZ][3] := aGrade[GRD_SIMULA]:aCols[nZ][3] * ;
																	aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})]

				ElseIf aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_OPER"})] == "/"
					aGrade[GRD_SIMULA]:aCols[nZ][3] := aGrade[GRD_SIMULA]:aCols[nZ][3] / ;
																	aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})]
				
				EndIf	
				
			ElseIf aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_INDIC"})] == "%"
				If lMva
					nPercent  := (aGrade[GRD_SIMULA]:aCols[nZ][3]*aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})]/100)
					cOperador :=aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_OPER"})]
					Do Case
						Case cOperador == "+"
							aGrade[GRD_SIMULA]:aCols[nZ][3] += nPercent 
						Case cOperador == "*"
							aGrade[GRD_SIMULA]:aCols[nZ][3] *= nPercent
						Case cOperador == "/"
							aGrade[GRD_SIMULA]:aCols[nZ][3] /= nPercent
						Case cOperador == "-"
							aGrade[GRD_SIMULA]:aCols[nZ][3] -= nPercent
					EndCase
				Else	
		         If aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_OPER"})] $  "+;*"         
						aGrade[GRD_SIMULA]:aCols[nZ][3] := aGrade[GRD_SIMULA]:aCols[nZ][3] * ;
																		(1+aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})]/100)
	
		         ElseIf aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_OPER"})] == "/"
						aGrade[GRD_SIMULA]:aCols[nZ][3] := aGrade[GRD_SIMULA]:aCols[nZ][3] / ;
																		(1-aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})]/100)
	
		         ElseIf aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_OPER"})] == "-"
						aGrade[GRD_SIMULA]:aCols[nZ][3] -=	(aGrade[GRD_SIMULA]:aCols[nZ][3]*aGrade[GRD_MARGEM]:aCols[nX][aScan(aGrade[GRD_MARGEM]:aHeader,{|x|AllTrim(x[2])=="BZ_VALOR"})]/100)
																		
				   EndIf
			   EndIf
			EndIf
			
      EndIf
      
         
   Next nX
   
   //Aplica o fator ao preço de venda.
	If lFator
		aGrade[GRD_SIMULA]:aCols[nZ][3]	:= aGrade[GRD_SIMULA]:aCols[nZ][3]/nFator
	EndIf
   //atualizar variaveis memoria
	If (aGrade[GRD_SIMULA]:aCols[nZ][1] $ "001/002/003")
		cCpoPrc := "M->BX_PRV"+Str(nZ,1,0)
		&cCpoPrc := aGrade[GRD_SIMULA]:aCols[nZ][3]
	EndIf
	
Next nZ

aGrade[GRD_SIMULA]:nMode := If(nOpc == 3,VM_INSERT,If(nOpc == 4,VM_UPDATE,-1))
If lInterface
	aGrade[GRD_SIMULA]:Refresh()
EndIf

Return .T.


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M3M110Leg   ³ Autor ³ Paulo Carnelossi    ³ Data ³06-11-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M3M110Leg(nReg)
Local uRetorno := .T.
Local aLegenda := {}


aLegenda := {	{"BR_AMARELO"	   , STR0018},;	 	//"Em Formação"
              	{"BR_VERDE" 		, STR0019},;	 	//"Simulado"
			    	{"BR_VERMELHO"	   , STR0020}} 		//"Preco Aplicado a Tabela"
			
If nReg = Nil
	uRetorno := {}
	Aadd(uRetorno, { {||SBX->BX_ATUSB1 $ 	" 0"	}	, aLegenda[1][1]})
	Aadd(uRetorno, { {||SBX->BX_ATUSB1	==	"1"	}	, aLegenda[2][1]})
	Aadd(uRetorno, { {||SBX->BX_ATUSB1	==	"2"	}	, aLegenda[3][1]})
Else
	BrwLegenda(STR0009, STR0008, aLegenda) 
Endif

Return uRetorno


Function M3M110Volta(nColGrd)

aGrade[nColGrd]:oBrowse:nColPos := 1

Return .F.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M3M110Est   ³ Autor ³Wellington A Santos  ³ Data ³31/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Montra estrutura do produro requerido                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function M3M110Est(cProduto, aEstru, aEstruBak, nQtdProd)
Local nQuantItem := 0
Local nCusto     := 0
Local nCusTot    := 0
Local aAreaSG1   := SG1->( GetArea() )
Local aAreaSB1   := SB1->( GetArea() )

SG1->( dbSetOrder(1) )
SG1->( MsSeek(xFilial("SG1")+cProduto) )

While SG1->( !Eof() .And. G1_CODPROD == cProduto .And. Left(G1_FILIAL,2) == Left(xFilial("SBX"),2) )
   
   nQuantItem := ExplEstr(nQtdProd)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desconsidera itens negativos na estrutura    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nQuantItem < 0
		SB1->( dbSkip() )
		Loop
	Endif
            
	SB1->( MsSeek(xFilial("SB1")+SG1->G1_COMP) )
	If QtdComp(nQuantItem) != QtdComp(0)
		nCusto  := If( M->BX_BASEPRC == "1", SB1->B1_CUSTD, SB1->B1_UPRC)
		// alterado por WILSON		
		If Empty(aEstruBak) .Or. (Inclui .And. Len(aEstruBak) == 1 .And. Empty(aEstruBak[1][1]))
			If SG1->G1_PERCAD > 0
				nCusto  += nCusto * (SG1->G1_PERCAD/100) // Soma percentual adicional ao custo do produto.
			EndIf
			nCusto  += SG1->G1_CUSTOAD // Soma custo adicional ao custo do produto.
		Else
			If aEstruBak[Len(aEstru)+1][7] > 0
				nCusto  += nCusto * (aEstruBak[Len(aEstru)+1][7]/100) // Soma percentual adicional ao custo do produto.
			EndIf
			nCusto  += aEstruBak[Len(aEstru)+1][6] // Soma custo adicional ao custo do produto.
		EndIf			
		nCusTot := nCusTot + (nQuantItem * nCusto)
	EndIf
	

	If nCusto <= 0 //se houver custo no PI, nao mostro a estrutura dele
		nCusTot += M3M110Est(SB1->B1_CODPROD,@aEstru, aEstruBak, nQuantItem) // chamo a rotina recursivamente para preencher o array com toda a estrutura do PI
	EndIf                                                                                                                
	
	aAdd( aEstru, Array(Len(aHeader[GRD_ESTRUTURA])+1) )
  
	aEstru[Len(aEstru)][1] := SG1->G1_COMP
	aEstru[Len(aEstru)][2] := POSICIONE("SB1",1,SG1->G1_COMP,"B1_DESCRI") 
	aEstru[Len(aEstru)][3] := nQuantItem
	aEstru[Len(aEstru)][4] := nCusto
	aEstru[Len(aEstru)][5] := (nQuantItem * nCusto)
	If Empty(aEstruBak) .Or. (Inclui .And. Len(aEstruBak) == 1 .And. Empty(aEstruBak[1][1]))
		aEstru[Len(aEstru)][6] := SG1->G1_CUSTOAD
		aEstru[Len(aEstru)][7] := SG1->G1_PERCAD
	Else
		aEstru[Len(aEstru)][6] := aEstruBak[Len(aEstru)][6]
		aEstru[Len(aEstru)][7] := aEstruBak[Len(aEstru)][7]
	EndIf
	aEstru[Len(aEstru)][Len(aHeader[GRD_ESTRUTURA])+1] := .F.

	If Empty(aEstruBak) .Or. (Inclui .And. Len(aEstruBak) == 1 .And. Empty(aEstruBak[1][1]))
		aAdd(aEstruRec, SG1->( Recno() ))
    EndIf

	SG1->( dbSkip() )
	
End	

RestArea(aAreaSB1)
RestArea(aAreaSG1)
Return nCusTot

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadPerg
Cria ou carrega as perguntas do F12
@author Felipe Leno
@since 01/10/2012
/*/
//-------------------------------------------------------------------
Static Function LoadPerg(cPerg)
Local aPerg      := {}
Local aPerg2     := {}
Local aPerg3     := {}

//"Calc com Fator?"
Aadd(aPerg,{cPerg,"01",STR0032,STR0032,STR0032,"mv_ch1","N",1,0,1,"C","","mv_par01","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
//"Calculo da margem?"
If isCheckX1(cPerg)
	Aadd(aPerg,{cPerg,"02",STR0035,STR0035,STR0035,"mv_ch2","N",1,0,1,"C","","mv_par02","1","1","1","","","2","2","2","","","","","","","","","","","","","","","","",""})
Else
	Aadd(aPerg,{cPerg,"02",STR0035,STR0035,STR0035,"mv_ch2","N",1,0,2,"C","","mv_par02","1","1","1","","","2","2","2","","","","","","","","","","","","","","","","",""})
EndIf
Aadd(aPerg2,	{"ALTSIM","01",STR0037,STR0037,STR0037,"mv_ch1","C",15,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SB1"})
Aadd(aPerg2,	{"ALTSIM","02",STR0038,STR0038,STR0038,"mv_ch2","C",15,0,0,"G","","mv_par02","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SB1"})
Aadd(aPerg2,	{"ALTSIM","03",STR0040,STR0040,STR0040,"mv_ch3","N",1,0,1,"C","","mv_par03",STR0018,STR0018,STR0018,"","",STR0019,STR0019,STR0019,"","",STR0020,STR0020,STR0020,"","","","","","","","","","","",""})

Aadd(aPerg3,	{"SIMUPV","01",STR0037,STR0037,STR0037,"mv_ch1","C",15,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SB1"})
Aadd(aPerg3,	{"SIMUPV","02",STR0038,STR0038,STR0038,"mv_ch2","C",15,0,0,"G","","mv_par02","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SB1"})

CreateSX1(aPerg)
CreateSX1(aPerg2)
CreateSX1(aPerg3)

Pergunte(cPerg,.F.)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³M3110CusAd  ³ Autor ³WILSON JORGE TEDOKON ³ Data ³01/06/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza a variavel lUpCustoAd que o custo adicional foi   ³±±
±±³          ³ atualizado no campos G1_CUSTOAD OU G1_PERCAD               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M3110CusAd()
Local lRet      := .T.

lUpCustoAd := .T.

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} isCheckX1
Verifica se um grupo de perguntas existe.
@author Raphael Augustos
@since 06/02/2013
/*/
//-------------------------------------------------------------------
Static Function isCheckX1(cPerg)
Local lRet       := .T.
Local aArea      := GetArea()
Local aAreaSX1   := SX1->(GetArea())

If SX1->(DbSeek (cPerg))
	lRet      := .T.
Else
	lRet      := .F.
EndIf

RestArea(aAreaSX1)
RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M3110Del
Verifica se todas as linhas do Grid encontram-se apagadas.
@author Mateus Boiani
@since 14/04/2015
/*/
//-------------------------------------------------------------------
Static Function M3110Del(nGrd)
Local lRet := .T.
Local nCn := 0
Local nCount := 0

For nCn := 1 To Len(aGrade[nGrd]:aCols)
		If aGrade[nGrd]:aCols[nCn][7] == .T.
		nCount++
	EndIf
	
	If nCount >= Len(aGrade[nGrd]:aCols) 		
		lRet := .F.
	EndIf
Next

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} StatusSim
Altera o status de diversos produtos 
@author Janaina de Jesus
@since 19/05/2015
/*/
//-------------------------------------------------------------------
Function StatusSim()
Local aRecnos    := {}
Local nI
Local oLogger    := Logger():New()
Local lShowLog   := .F.

If Pergunte("ALTSIM", .T.)	
	aRecnos:= AltStatus()
	If !Empty(aRecnos)
		If MV_PAR03 == 1
			oLogger:Put(STR0039,"Produtos com status Em formação alterado para Simulado: ")
		ElseIf MV_PAR03 == 2
			oLogger:Put(STR0039,"Produtos com status Simulado alterado para Em Formação: ")
		Else
			oLogger:Put(STR0039,"Produtos com status Aplicado na Tabela alterado para Em Formação: ")
		EndIf
		DbSelectArea("SBX")
		dbSetOrder(1)
		For nI:= 1 To Len(aRecnos)
			If aRecnos[nI][1]
				lShowLog:= .T.
				If SBX->(dbSeek(xFilial("SBX")+ aRecnos[nI][2]))
					If MV_PAR03 == 1 // Altera status de Em Formação para Simulado
						Begin Transaction
							dbGoto(aRecnos[nI][7])
							RecLock("SBX",.F.)
							SBX->BX_ATUSB1 := "1" //Simulado
							MsUnLock()
						End Transaction
						oLogger:Put(STR0039, "Cod. Produto: "+ aRecnos[nI][2] + CRLF)
					Else // Altera status de Simulado e Aplicado na Tabela para Em Formação 				
						Begin Transaction
							dbGoto(aRecnos[nI][7])
							RecLock("SBX",.F.)
							SBX->BX_ATUSB1 := "0" //Em Formação
							MsUnLock()
						End Transaction
						oLogger:Put(STR0039, "Cod. Produto: "+ aRecnos[nI][2] + CRLF)
					EndIf
				EndIf
					SBX->(dbSkip())
			EndIf
		Next nI	
		
		If lShowLog
			oLogger:Show()
		EndIf
		oLogger:Finalize()
	EndIf
EndIf

Pergunte("M3M11B", .F.) //retorna pergunte original da rotina
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SmSimulaS
Função que simula o PV para diversos produtos simultaneamente.

@return Return
@author Janaina de Jesus
@since 20/05/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SmSimulaS()
Local lContinua  := .F.
Local aRecnos    := {}
Local oLogger    := Logger():New()
Local oObjClass  
Local lShowLog   := .F.
Local nReg
Local nX
Local lInterface := .F.

If Pergunte("SIMUPV", .T.)
	aRecnos := AltStatus()	
	If !Empty(aRecnos)
		oLogger:Put(STR0041,"Produtos simulados PV: ")	
		Pergunte("M3M11B", .F.) //retorna pergunte original da rotina
		DbSelectArea("SBX")
		dbSetOrder(1)
		lShowLog:= .T.
		nOpc:= 4
		MsgRun("Simulando PV...", "Aguarde", {||SmProc(aRecnos, oLogger, nOpc, STR0041)})		
		If lShowLog .And. MsgYesNo(STR0047) //"Deseja aplicar preço na tabela?" 
			lContinua:= .T.
			MsgRun("Aplicando preço na tabela...", "Aguarde...", { || SmApliTab(aRecnos, lContinua, oLogger) })
		EndIf
		If lShowLog
			oLogger:Show()
		EndIf
		oLogger:Finalize()
	EndIf
EndIf
	
Pergunte("M3M11B", .F.) //retorna pergunte original da rotina
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SmApliTab
Função para aplicar preço na tabela de vários produtos simultâneamente

@return Return
@author Janaina de Jesus
@since 20/05/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SmApliTab(aApliq, lContinua, oLogger)
Local aRecnos    := {}
Local lShowLog   := .F.
Local lShow      := .F.
Local nReg
Local lInterface := .F.

Default lContinua:= .F.
Default aApliq   := {}

If Empty(oLogger)
	oLogger := Logger():New()
	lShow := .T.
EndIf

If lContinua
	DbSelectArea("SBX")
	dbSetOrder(1)		
	nOpc:= 6 //Aplicar Tabela
	lShowLog := .T.
	oLogger:Put(STR0046,"Produtos com preço aplicado na tabela: ")	
	MsgRun("Aplicando preço de venda...", "Aguarde", {||SmProc(aApliq, oLogger, nOpc, STR0046)})
Else
	If Pergunte("SIMUPV", .T.)
		aRecnos := AltStatus()
		If !Empty(aRecnos)
			oLogger:Put(STR0046,"Produtos com preço aplicado na tabela: ")	
			Pergunte("M3M11B", .F.) //retorna pergunte original da rotina
			DbSelectArea("SBX")
			dbSetOrder(1)
			nOpc:= 6 //Aplicar Tabela
			lShowLog := .T.
			MsgRun("Aplicando preço de venda...", "Aguarde", {||SmProc(aRecnos, oLogger, nOpc, STR0046)})		
			If lShow
				If lShowLog
					oLogger:Show()
				EndIf
				oLogger:Finalize()
			EndIf
		EndIf
	EndIf
EndIf
Pergunte("M3M11B", .F.) //retorna pergunte original da rotina

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AltStatus
função para selecionar os produtos que terão o status alterado.

@return Return
@author Janaina de Jesus
@since 19/05/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function AltStatus()
Local aArqPed    := Iif(IsIncallStack("StatusSim"), SelProd(), Iif(IsIncallStack("SmApliTab"), SelApliTab(), SelSimul()))
Local cTitle     := Iif(IsIncallStack("StatusSim"), STR0042, STR0043)
Local oDlgAltSt
Local oListBox
Local oFont
Local oBold

Private oOkLT := LoadBitMap(GetResources(), "LBTIK")
Private oNoLT := LoadBitMap(GetResources(), "LBNO")

If Len(aArqPed) > 0 
	//Tela Principal
	DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	DEFINE FONT oFont NAME "Arial" SIZE 0, -12
	DEFINE MSDIALOG oDlgAltSt FROM 0,0 TO 440,800 PIXEL TITLE cTitle 
	
	@ 05,005 TO 200,396 LABEL cTitle OF oDlgAltSt PIXEL 

	oListBox := TWBrowse():New(	015,010,380,180,,{"","Produto","Descricao","Padrao","Promocional","Preferencial"},;
									{5,60,150},oDlgAltSt,,,,,,,,,,,,.F.,,.T.,,.F.,,,)  
									//""###"Cod. Produto"###"Descricao"###"Tab 001"###"Tab 002"###"Tab003"
	If Len(aArqPed) > 0
	
		oListBox:SetArray(aArqPed)
		oListBox:bLine        := { || {If(	aArqPed[oListBox:nAt,1],oOkLT,oNoLT),aArqPed[oListBox:nAT][2],;
												aArqPed[oListBox:nAT][3],aArqPed[oListBox:nAT][4],aArqPed[oListBox:nAT][5],;
												aArqPed[oListBox:nAT][6],aArqPed[oListBox:nAT][7]}}
		oListBox:bLDblClick   := { || {aArqPed[oListBox:nAt,1] := !aArqPed[oListBox:nAt,1],oListBox:Refresh()}}
		oListBox:bHeaderClick := { || {FRefrMark(@aArqPed),oListBox:Refresh() }}
		oListBox:bChange      := { || {oDlgAltSt:Refresh()}}  
		oListBox:lAutoEdit    := .T. 
		oListBox:Refresh()
	
	EndIf
	
	DEFINE SBUTTON FROM 205,335 TYPE 2 ACTION (aArqPed := {}, oDlgAltSt:End()) ENABLE OF oDlgAltSt
	DEFINE SBUTTON FROM 205,365 TYPE 1 ACTION (oDlgAltSt:End()) ENABLE OF oDlgAltSt
	
	ACTIVATE MSDIALOG oDlgAltSt CENTER
	
Else
	Help(2,"FILTRO",STR0044, STR0045) //"O filtro informado não retorna nenhum produto."###"Altere os parâmetros" 
EndIf

Return aArqPed

//-------------------------------------------------------------------
/*/{Protheus.doc} SelProd
função para selecionar os produtos que terão o status alterado.

@return Return
@author Janaina de Jesus
@since 19/05/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SelProd()
Local aArea      := GetArea()
Local aRet       := {}
Local nCount     := 0
Private cStatus  := Iif (MV_PAR03 == 1, "0", Iif(MV_PAR03 == 2, "1", "2")) // 0-Em Formação 1-Simulado 2-Aplicado na tabela

aRet := XSELECT 	#(.T.);
				,	#(BX_CODPROD + "  ");
				,	#(Left(Posicione("SB1",1, BX_CODPROD, "B1_DESCRI"),100));
				,	#(BX_PRV1);
				,	#(BX_PRV2);
				,	#(BX_PRV3);
				,	#(Recno());
			FROM (TAB SBX ;
			WHERE BX_FILIAL+BX_CODPROD >= ?xFilial("SBX")+MV_PAR01? ;
			.And. BX_FILIAL+BX_CODPROD <= ?xFilial("SBX")+MV_PAR02? ;
			.And. BX_FILIAL+BX_ATUSB1  == ?xFilial("SBX")+cStatus ?);
			COUNT TO nCount

RestArea(aArea)
Return IIF(nCount == 0, {}, aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} SelSimul
Função para selecionar os produtos que serão simulados o PV.

@return Return
@author Janaina de Jesus
@since 20/05/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SelSimul()
Local aArea      := GetArea()
Local aRet       := {}
Local nCount     := 0
Private cStatus  := "2" //Não selecione produtos com status aplicado na tabela 

aRet := XSELECT 	#(.T.);
				,	#(BX_CODPROD + "  ");
				,	#(Left(Posicione("SB1",1, BX_CODPROD, "B1_DESCRI"),100));
				,	#(BX_PRV1);
				,	#(BX_PRV2);
				,	#(BX_PRV3);
				,	#(Recno());
			FROM (TAB SBX ;
			WHERE BX_FILIAL+BX_CODPROD >= ?xFilial("SBX")+MV_PAR01? ;
			.And. BX_FILIAL+BX_CODPROD <= ?xFilial("SBX")+MV_PAR02? ;
			.And. BX_FILIAL+BX_ATUSB1  != ?xFilial("SBX")+cStatus?) ;
			COUNT TO nCount
			
RestArea(aArea)
Return IIF(nCount == 0, {}, aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} SelApliTab
Função para selecionar os produtos que terão o preço aplicado na tabela

@return Return
@author Janaina de Jesus
@since 20/05/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SelApliTab()
Local aArea      := GetArea()
Local aRet       := {}
Local nCount     := 0
Private cStatus  := "1" //Seleciona apenas produtos com status Simulado 

aRet := XSELECT 	#(.T.);
				,	#(BX_CODPROD + "  ");
				,	#(Left(Posicione("SB1",1, BX_CODPROD, "B1_DESCRI"),100));
				,	#(BX_PRV1);
				,	#(BX_PRV2);
				,	#(BX_PRV3);
				,	#(Recno());
			FROM (TAB SBX ;
			WHERE BX_FILIAL+BX_CODPROD >= ?xFilial("SBX")+MV_PAR01? ;
			.And. BX_FILIAL+BX_CODPROD <= ?xFilial("SBX")+MV_PAR02? ;
			.And. BX_FILIAL+BX_ATUSB1  == ?xFilial("SBX")+cStatus?) ;
			COUNT TO nCount
			
RestArea(aArea)
Return IIF(nCount == 0, {}, aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} FRefrMark
Marca e desmarca os itens da lista 

@return Return
@author Janaina de Jesus
@since 19/05/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function FRefrMark(aArqPed, lInterface)
Local nxI

Default lInterface := .T.


For nxI := 1 To Len(aArqPed)
	aArqPed[nxI,1] := !aArqPed[nxI,1]
Next

Return

Function SmApli()
Local aApliq     := {}
Local lContinua  := .F.

SmApliTab(aApliq, lContinua)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SmProc
Processa itens para simular o PV simultâneo

@return Return
@author Janaina de Jesus
@since 26/05/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SmProc(aRecnos, oLogger, nOpc, cLog)
Local nX
Local nReg
Local lInterface:= .F.

For nX:= 1 To Len(aRecnos)
	If aRecnos[nX][1]
		If SBX->(dbSeek(xFilial("SBX")+ aRecnos[nX][2]))
			nReg:= Alltrim(aRecnos[nX][7])
			M3M110Dlg("SBX", nReg, nOpc, lInterface)
			oLogger:Put(cLog,"Produto: " + aRecnos[nX][2])				
		Else
			oLogger:Put(cLog,"Não foi possivel simular o PV para o produto: " + aRecnos[nX][2])	
		EndIf
	EndIf
Next nX	
Return