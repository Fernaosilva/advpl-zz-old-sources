#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDQMT02.CH"
#DEFINE USADO  "€€€€€€€€€€€€€€ "  	// NAO ALTERAR
#DEFINE RESERV "þA"              	// USADO

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDQMT02 ³ Autor ³Leonardo Quintania     ³ Data ³ 07.06.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas do modulo QMT                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Update para adequacao MSA 4ª Edicao		                 ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDQMT02

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
__lPyme := .F.

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 
PRIVATE lEnd     
PRIVATE nModulo	 := 36 //SIGAQNC

Set Dele On

lHistorico 	:= MsgYesNo(STR0001, STR0002) //"Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atenção"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0003 //"Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| QNCProc(@lEnd)},STR0004,STR0005,.F.),IIf(lEnd,Final(STR0006),oMainWnd:End())),oMainWnd:End())	// "Processando"###"Aguarde , processando preparação dos arquivos"###"Atualização efetuada!"

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QNCProc  ³ Autor ³ Leonardo Quintania   ³ Data ³ 07.06.11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Update para adequacao MSA 4ª Edicao					      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QNCProc(lEnd)

Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local aRecnoSM0 := {}     
Local lOpen     := .F.

ProcRegua(1)
IncProc(STR0007)	//"Verificando integridade dos dicionários...."
If ( lOpen := MyOpenSm0Ex() )
	DbSelectArea("SM0")
	DbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo		:= 37 //SIGAQNC
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0008+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)	//"Empresa : "
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(8)
			IncProc(STR0010) //"Analisando Dicionario de Dados..."
			cTexto += QNCAtuSX3()			
            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o SX1
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AjustaSX1()
            
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(STR0014+" ["+aArqUpd[nx]+"]")    //"Atualizando estruturas. Aguarde..."
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0002,STR0015+ aArqUpd[nx] + STR0016,{STR0017},2) //"Ateção"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
					cTexto += STR0018+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
			Next nX		
		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := STR0018+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0019 From 3,0 to 340,417 PIXEL //"Atualizacao concluida "
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
EndIf 	
                                                                                   '
Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QNCAtuSX3 ³ Autor ³ Leonardo Quintania    ³ Data ³07.06.11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de Processamento da Gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Update para adequacao MSA 4ª Edicao		                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QNCAtuSX3()

Local aSX3         := {}
Local aEstrut      := {}
Local i            := 0
Local j            := 0
Local lSX3	       := .F.
Local cTexto       := ''
Local cAlias       := ''
Local lRet         := .F.
Local cOrdem       := 1

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"	,;
			"X3_IDXSRV"	,"X3_ORTOGRA","X3_IDXFLD"}

DbSelectArea("SX3")
SX3->(DbSetOrder(1))	
SX3->(MsSeek("QM4"+"Z",.T.))
SX3->(DbSkip(-1))
lRet   := .F.
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QM4"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
Else      
	cOrdem  := "01"
	lRet := .T.
EndIf

If lRet //01                                                   	
	Aadd(aSX3,{"QM4",;					   	 																//Arquivo
		"30",;				     																			//Ordem
		"QM4_TOLESP",;																						//Campo
		"C",;																								//Tipo
		10,;					   																			//Tamanho
		0,;						   																			//Decimal
		"Tol. Especif.",;	    										   									//Titulo
		"Tol. Especif.",;   																				//Titulo SPA
		"Spec. Toleran.",;		        																	//Titulo ENG
		"Tolerancia Especificada",;																			//Descricao
		"Tolerancia Especificada",;																			//Descricao SPA
		"Specified Tolerance",;	  																     		//Descricao ENG
		"",;		  		 																				//Picture
		"",;	                       	 																	//VALID
		USADO,;									 															//USADO
		"",;										 														//RELACAO
		"",;									   															//F3
		1,;																									//NIVEL
		RESERV,;																							//RESERV
		"",;																								//CHECK
		"",;																								//TRIGGER
		"S",;																								//PROPRI
		"N",;																								//BROWSE
		"A",;																								//VISUAL
		"R",;																								//CONTEXT
		"",;												    											//OBRIGAT
		"",;									   															//VLDUSER
		"",;				   			      																//CBOX
		"",;						     																	//CBOX SPA
		"",; 					    																		//CBOX ENG
		"",;																								//PICTVAR
		'QMT150WhIn(.T.).AND. M->QM4_TPMSA=="3".AND.M->QM4_TIPO=="P"',;			  							//WHEN
		"",;												   				  								//INIBRW
		"",;																								//SXG
		"",;																								//FOLDER
		"S",;																								//PYME
		"N",;                       						        										//IDXSRV
		"N",;                               																//ORTOGRA
		"N"})																								//IDXFLD                	

	aPHelpPor := {"Caso tenha a tolerancia do processo, ",;
				  "informe ela nesse campo."} 
				  
	aPHelpEng := {"If you have the tolerance of the process,",;
 				  "tell her this field."}
				   
	aPHelpSpa := {"Si usted tiene la tolerancia del proceso,",;
 				  "Dile que este campo."}
				  
	PutHelp("PQM4_TOLESP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
			
EndIf


SX3->(DbSetOrder(2)) 
If SX3->(MsSeek("QM4_TPMSA"))
	RecLock("SX3",.F.)
	SX3->X3_CBOX    := "3=MSA_4Ed.;1=MSA_3Ed.;2=MSA_2Ed."
	SX3->X3_CBOXSPA := "3=MSA_4Ed.;1=MSA_3Ed.;2=MSA_2Ed."
	SX3->X3_CBOXENG := "3=MSA_4Ed.;1=MSA_3Ed.;2=MSA_2Ed."
	SX3->X3_RELACAO := "'3'"
	SX3->X3_VALID 	:= "Pertence('123')"
	SX3->X3_DESCRIC := "Tipo de MSA"
	SX3->X3_DESCSPA := "Tipo de MSA"
	SX3->X3_DESCENG := "MSA Type"
	SX3->(MsUnLock())
	
	aPHelpPor := {"Escolha o tipo de MSA a ser utilizado."}   
	aPHelpEng := {"Choose the type of MSA to be used."}
	aPHelpSpa := {"Seleccione el tipo de MSA para ser utilizado."} 				  
	PutHelp("PQM4_TPMSA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf
      
SX3->(DbSetOrder(1)) 
If SX3->(MsSeek("QM430"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := cOrdem
	SX3->(MsUnLock())
EndIf

//QMU - MSA

DbSelectArea("SX3")
SX3->(DbSetOrder(1))	
SX3->(MsSeek("QMU"+"Z",.T.))
SX3->(DbSkip(-1))
lRet   := .F.
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QMU"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
Else      
	cOrdem  := "01"
	lRet := .T.
EndIf

If lRet //01                                                   	
	Aadd(aSX3,{"QMU",;					   	 																//Arquivo
		cOrdem,;			     																			//Ordem
		"QMU_VARTOT",;																						//Campo
		"C",;																								//Tipo
		10,;					   																			//Tamanho
		0,;						   																			//Decimal
		"Var. Total",;	    										   								    	//Titulo
		"Var. Total",;   																		    		//Titulo SPA
		"Total Var.",;		        															    		//Titulo ENG
		"Variação Total",;													     				    		//Descricao
		"Variación Total ",;																	    		//Descricao SPA
		"Total Variation",;	  																        		//Descricao ENG
		"",;		  		 																				//Picture
		"",;	                       	 																	//VALID
		USADO,;									 															//USADO
		"",;										 														//RELACAO
		"",;									   															//F3
		1,;																									//NIVEL
		RESERV,;																							//RESERV
		"",;																								//CHECK
		"",;																								//TRIGGER
		"S",;																								//PROPRI
		"N",;																								//BROWSE
		"A",;																								//VISUAL
		"R",;																								//CONTEXT
		"",;												    											//OBRIGAT
		"",;									   															//VLDUSER
		"",;				   			      																//CBOX
		"",;						     																	//CBOX SPA
		"",; 					    																		//CBOX ENG
		"",;																								//PICTVAR
		'M->QMU_TPMSA == "3"',;                                      			  							//WHEN
		"",;												   				  								//INIBRW
		"",;																								//SXG
		"",;																								//FOLDER
		"S",;																								//PYME
		"N",;                       						        										//IDXSRV
		"N",;                               																//ORTOGRA
		"N"})																								//IDXFLD                	

	aPHelpPor := {"Caso tenha a variação total, ",;
				  "informe ela nesse campo."} 
				  
	aPHelpEng := {"If you have the total variation,",;
				 "tell her this field."}
				   
	aPHelpSpa := {"Si usted tiene la variación total",;
 				  "Dile que este campo."} 
				  
	PutHelp("PQMU_VARTOT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
			
EndIf


SX3->(DbSetOrder(2)) 
If SX3->(MsSeek("QMU_TPMSA"))
	RecLock("SX3",.F.)
	SX3->X3_CBOX    := "1=MSA_2Ed.;2=MSA_3Ed.;3=MSA_4Ed."
	SX3->X3_CBOXSPA := "1=MSA_2Ed.;2=MSA_3Ed.;3=MSA_4Ed."
	SX3->X3_CBOXENG := "1=MSA_2Ed.;2=MSA_3Ed.;3=MSA_4Ed."
	SX3->X3_RELACAO := "'3'"
	SX3->X3_VALID 	:= "Pertence('123')"
	SX3->(MsUnLock())
	
	aPHelpPor := {"Escolha o tipo de MSA a ser utilizado."}   
	aPHelpEng := {"Choose the type of MSA to be used."}
	aPHelpSpa := {"Seleccione el tipo de MSA para ser utilizado."} 				  
	PutHelp("PQMU_TPMSA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf
If DBSeek("QMU_ERRMSA")
	If X3_WHEN <> 'M->QMU_TPMSA $ "2|3"' 
		RecLock("SX3", .F.)	
		SX3->X3_WHEN := 'M->QMU_TPMSA $ "2|3"'
		MsUnlock()		   
	EndIF      
Endif  
      
ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !DbSeek(aSX3[i,3])
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			If aSX3[i,1]=="QM4"			
	             X31UpdTable ("QM4")    
			EndIf	             
			IncProc(STR0020)	//"Atualizando Dicionario de Arquivos..."
		Endif
	EndIf
Next i

cTexto := STR0022+cAlias+CHR(13)+CHR(10) //"Foram alteradas as estruturas das seguintes tabelas : "

Return cTexto

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  AjustaSX1   ³ Autor ³Leonardo Quintania     ³ Data ³ 26/07/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³  Crição dos perguntes usado na 4ª Edição do MSA                ³±±
±±³          ³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ UPDQMT02                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1()

If SX1->(dbSeek(PadR("QMC010",Len(SX1->X1_GRUPO))+"06"))
	RecLock("SX1",.F.)
	
	SX1->X1_DEF01  := "2 Edicao"       
	SX1->X1_DEFSPA1:= "2 Edicion"      
	SX1->X1_DEFENG1:= "2rd Edition"
	
	SX1->X1_DEF02  := "3 Edicao"       
	SX1->X1_DEFSPA2:= "3 Edicion"      
	SX1->X1_DEFENG2:= "3rd Edition"
	
	
	SX1->X1_DEF03  := "4 Edicao"       
	SX1->X1_DEFSPA3:= "4 Edicion"      
	SX1->X1_DEFENG3:= "4rd Edition"
	SX1->X1_PRESEL:= 3    
	MsUnLock()
EndIf	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³ Leonardo Quintania   ³ Data ³07.06.11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Update para adequacao MSA 4ª Edicao		                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyOpenSM0Ex()

Local lOpen := .F. 
Local nLoop := 0 

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop 

If !lOpen
	Aviso( STR0002+" !", STR0031, { "Ok" }, 2 )  //"Atencao !" #### "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
	lEnd := .F.
Else
	lEnd := .T.
EndIf                                 

Return( lOpen )
