#INCLUDE "CTBC020.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "DBTREE.CH"
#include "MSGRAPHI.CH"


#Define CAMPOCHAVE &(cEntidadeCTB + "->" + cEntidadeCTB + cCampoChave)
// 17/08/2009 -- Filial com mais de 2 caracteres

// TRADUÇÃO RELEASE P10 1.2 - 21/07/08  
Static lFWCodFil := FindFunction("FWCodFil")
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CTBC020  ³ Autor ³ Wagner Mobile         ³ Data ³ 01-06-2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consulta do plano de contas em formato de TREE e os saldos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctbc020()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBC020(lBar)

Local aSize		:= {}
Local aObjects	:= {}
Local aPages	:= {}
Local cCadastro := STR0001, nTree, oDlg                                   
Local nI
Local aTamCta	:= TAMSX3("CT1_CONTA")
Local aTamCC	:= TAMSX3("CTT_CUSTO")                                                 
Local aTamItem	:= TAMSX3("CTD_ITEM")
Local aTamClVl	:= TAMSX3("CTH_CLVL")                    
Local aTamGrp	:= TAMSX3("CTR_GRUPO")
Local cMascCta	:= GetMV("MV_MASCARA")
Local cMascCC	:= GetMv("MV_MASCCUS")                          
Local lSayGrupo := GetNewPar("MV_CTBNATC","1")=="1"
Local aTitles	:= { STR0002, STR0003, STR0004, STR0005, If(lSayGrupo,STR0062,STR0075), STR0067}, aTitFolder := {} //"Grupos contabeis"
Local aTrees	:= {	{ "CT1", "CT7", "_CONTA"	, 2,cMascCta,aTamCta[1]  },;
				  		 	{ "CTT", "CT3", "_CUSTO"	, 4,cMascCC ,aTamCC[1]   },;
						 	{ "CTD", "CT4", "_ITEM"	   , 4,""      ,aTamItem[1] },;
						 	{ "CTH", "CTI", "_CLVL"	   , 4,""      ,aTamClVl[1] },;
  						 	{ "CTR", "CT7", "_GRUPO"	, 2,""      ,aTamGrp[1]  };
  						 }
Local cFilIni		:= cFilAnt 
Local lPerbar		:= .F.
Private cArqTmpCT2 	:= cArqTmpCT3 := cArqTmpCT4 := cArqTmpCT7 := cArqTmpCTI := ""
Private cArqTmpICT7	:= ""
Private aHeader		:= {}
Private aCampos 	:= {}
Private aRotina 	:= {{"Visualizar", "AxVisual", 0, 2}}
Private nFolder 	:= 1
Private cTpBase 	:= cTpCompara := ""
Private mv_pargf
Private aBackHeader := {{},{}}  

Default lBar := .F.

// Caso a função tenha sido chamada por ela mesma a variavel nao pode ser reiniciada
If Type("aSelFil") != "A"
	Private aSelFil := {} 
EndIf
       
If cPaisLoc == "CHI" //Tratamento para correlativos.
	Aadd(aTrees,{"CT2","CT2COR","",1,"",1})	
	Aadd(aRotina,{"Visualizar", "AxVisual",	0, 2 }) //Ajuste para apresentacao da tela de lancamento manuais.
EndIf

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros								  ³
//³ mv_par01				// Data Inicial                  	  		  ³
//³ mv_par02				// Data Final                        		  ³
//³ mv_par03				// Moeda?          			     		      ³
//³ mv_par04				// Tipo de saldo = X1_F3 = SLD           	  ³
//³ mv_par05				// Saldo comparacao                      	  ³
//³ mv_par06				// Conta Inicial                         	  ³
//³ mv_par07				// Conta Final  							  ³
//³ mv_par08				// C.Custo Inicial 							  ³
//³ mv_par09				// C.Custo Final  							  ³
//³ mv_par10				// Item Inicial 							  ³
//³ mv_par11				// Item Final 	 							  ³
//³ mv_par12				// Cl.Vl. Inicial 							  ³
//³ mv_par13				// Cl.Vl Final  							  ³
//³ mv_par14				// Seleciona Filiais?						  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lBar  
	If ! Sx1C020()
		Return
	Endif       
Endif	

dbSelectarea("CTO")
dbSetOrder(1)
If Empty( mv_par03 ) .OR. !MsSeek(xFilial()+mv_par03,.F.)
    Help(" ",1,"NOMOEDA")
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o calculo automatico de dimensoes de objetos     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize		:= MsAdvSize(,.F.,430)
aObjects	:= {{ 100, 157 , .T., .T. }}
aInfo		:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
aPosObj		:= MsObjSize( aInfo, aObjects )
oTdTree	 	:= {}

DEFINE 	MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5];
			OF oMainWnd PIXEL

For nTree := 1 To Len(aTrees)
	DbSelectArea(aTrees[nTree][1])
	dbSetOrder(1)
	DbSeek(xFilial())
	If ! Eof() .And. Mv_PAR14 == 2
		Aadd(aTitFolder, aTitles[nTree])
	else	
		Aadd(aTitFolder, aTitles[nTree])// carrega sempre os folders quando for consulta por filial
	Endif
Next	

oFolder := TFolder():New(aPosObj[1,1],aPosObj[1,2],aTitFolder,aPages,oDlg,,,,;
						   .T., .F.,aPosObj[1,4]-aPosObj[1,2],aPosObj[1,3]-aPosObj[1,1],)
	
For ni := 1 to Len(oFolder:aDialogs)
	DEFINE SBUTTON FROM 5000,5000 TYPE 5 ACTION Allwaystrue() ENABLE OF oFolder:aDialogs[ni]
Next
	
For nTree := 1 To Len(aTrees)
	MsgRun("Montando a consulta. Aguarde... ", "",;
			{ || CursorWait(), CTBCMontaTree(oDlg, @nFolder,;
				 				aTrees[nTree][1], aTrees[nTree][2], aTrees[nTree][3],;
								aTrees[nTree][4], aTrees[nTree][5], aTrees[nTree][6],;
								.F., { 3, 3,(aPosObj[1,3]-32) , 170 }),;
				CursorArrow() })
Next	

ACTIVATE MSDIALOG oDlg ON INIT Ctbc020Bar(oDlg,@lPerbar)

For nTree := 1 To Len(aTrees)
	If Select("TMP" + aTrees[nTree][2]) > 0
		DbSelectArea("TMP" + aTrees[nTree][2])
		DbCloseArea()
		Ferase(&("cArqTmp" + aTrees[nTree][2]) + GetDBExtension())
		If File(&("cArqTmpI" + aTrees[nTree][2]) + IndexExt())
			Ferase(&("cArqTmpI" + aTrees[nTree][2]) + IndexExt())
		Endif
	Endif
Next	

If Select("TMPCT2") > 0
	DbSelectArea("TMPCT2")
	DbCloseArea()
	Ferase(cArqTmpCT2)
Endif

cFilAnt := cFilIni // retorna para a filial inicial da consulta   

If lPerBar
	CTBC020(.T.)
Endif	

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTBCMontaTree³ Autor ³ Wagner Mobile Costa   ³ Data ³ 05.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta Panel e TREE                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtbcMontaTree(oDlg, nFolder,cEntidadeCTB,cEntidadeSld,		 ³±±
±±³			 ³cCampoChave,nOrdemSal,cMascara, nTamanho)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGACTB                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ParO1 = Dialog atual                                       	 ³±±
±±³          ³ ParN1 = Folder Atual                                       	 ³±±
±±³          ³ ParC1 = Tabela da entidade contabil para montagem do tree  	 ³±±
±±³          ³ ParC2 = Tabela do dicionario para busca dos saldos         	 ³±±
±±³          ³ ParC3 = Nome do campo chave para relacionamento               ³±±
±±³          ³ ParN2 = Ordem para busca na tabela de saldo                   ³±±
±±³          ³ ParC4 = Mascara para apresentacao no tree                     ³±±
±±³          ³ ParN3 = Tamanho da mascara                                    ³±±
±±³          ³ ParL1 = Indica se eh chamada da rotina CTBC030                ³±±
±±³          ³ ParA1 = Posicao do TREE                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function CtbcMontaTree(	oDlg, nFolder, cEntidadeCTB, cEntidadeSld, cCampoChave,;
						nOrdemSal, cMascara, nTamanho, lOutRot, aPosTree)

Local cNivelCt, nNivelCt, nNivel 
Local cSemClasse := "CTR", cSemDesMoe := "CTR"    
Local cSuperior	:= ""
Local nTamMasc	 := Iif(cEntidadeCTB $ "CT1/CTT",nTamanho+Len(cMascara)-1,nTamanho)
Local bPromptTree	:= { || AllTrim(If(	cMascara # Nil, MascaraCTB(CAMPOCHAVE,;
						cMascara,nTamMasc, ""),   CAMPOCHAVE)) +;
			            " - " + &(	cEntidadeCTB + "->" +;
		               	cEntidadeCTB + "_DESC" +;
		               	If(cEntidadeCTB $ cSemDesMoe, "", "01")) }

Local cCampo, oTree, oMenu ,nIndex, cIndice := "", cCpoSup
Local aTreeCorr
Local oGetCorr
Local nX, nY, nK, cModo
Private cFilCor := cFilant
		               	
DbSelectArea(cEntidadeCTB)
dbSetOrder(1)
If !DbSeek(xFilial(cEntidadeCTB))
	Return .T.
Endif

oFolder:aDialogs[nFolder]:oFont := oDlg:oFont
oTree  := DbTree():New(aPosTree[1], aPosTree[2], aPosTree[3], aPosTree[4],;
						oFolder:aDialogs[nFolder],,,.T.)
oTree:lShowHint:= .F. 

oTree:bChange := {|| CTBC020Sal(	oTdTree[oFolder:nOption], oFolder:nOption, lOutRot,;
							 		bPromptTree, cEntidadeCTB, lOutRot) }

Aadd(oTdTree, oTree)

If ! lOutRot 
	oTree:bRClicked := {|o,x,y| (Ctc020CtlMnu(o, oMenu), oMenu:Activate(x,y,oTdTree[oFolder:nOption])) } // Posição x,y em relação a Dialog 
	MENU oMenu POPUP
		MENUITEM STR0006 Action Ctbc020CT2(oTdTree[oFolder:nOption], oFolder:nOption)
		MENUITEM STR0007 Action CTBC020Sal(oTdTree[oFolder:nOption], oFolder:nOption,,;
											bPromptTree, cEntidadeCTB)
		MENUITEM "-"
		MENUITEM cTpBase + " X " + cTpCompara;
		Action Ctbc020Sal(	oTdTree[oFolder:nOption], oFolder:nOption, .T.,;
									bPromptTree, cEntidadeCTB)
	ENDMENU
	oPanel := TPanel():New(3,172,'',oFolder:aDialogs[nFolder], oDlg:oFont, .T.,;
		 				    .T.,,,aPosObj[1][4]-178,aPosObj[1,3]-34,.T.,.T. )
Endif

DbSelectArea(cEntidadeCTB)

oTree:BeginUpdate()

For nK := 1 To len(aSelFil)
	IF MV_PAR14 == 1
		cFilDesc := IIF(FindFunction("FWFilialName"), FWFilialName(cEmpAnt , aSelFil[nK],1),GetAdvFval("SM0","M0_FILIAL",cEmpAnt + aSelFil[nK]) )
		DBADDTREE oTree PROMPT "FILIAL "+aSelFil[nK]+" - "+cFilDesc+space(15) RESOURCE "BMPTABLE" CARGO "Filial"+aSelFil[nK]+Space(18)	// Adiciono como nivel						
   ENDIF
	
	cFilAnt := aSelFil[nK]						
	If cEntidadeCTB = "CT1"
		dbSetOrder(1)
		MsSeek(xFilial()+mv_par06, .T.)					/// Busco o nivel da conta inicial
		
		While !Eof() .and. !Empty(CT1->CT1_CTASUP)			/// BUSCA A "CONTA MAE" DO GRUPO.
			MsSeek(xFilial("CT1")+CT1->CT1_CTASUP,.F.)
		EndDo
	
		While !Eof() .and. CT1_FILIAL = xFilial() .And. CT1_CONTA <= mv_par07
			If Empty(CT1->CT1_CTASUP)
				Ctc020VarSup(oTree, CT1->CT1_CONTA, cMascara, nTamanho, nTamMasc, cEntidadeSld)
			Endif
			DbSkip()
		Enddo
		
	ElseIf cEntidadeCTB = "CTR"
	
		dbSetOrder(1)
		DbSeek(xFilial("CTR"))
		
		While &(cEntidadeCTB + "_FILIAL") == xFilial(cEntidadeCTB) .And. !Eof() 
	
			DBADDITEM oTree 	PROMPT Eval(bPromptTree);
					  			RESOURCE "BMPTRG" CARGO cEntidadeSld+;
							  	StrZero((cEntidadeCTB)->(RecNo()),12) +;
							  	Left(cCampoChave + Space(7), 7)+ aSelFil[nK] + " " + Str(nOrdemSal, 1)

			dbSkip()
		End	
		DBENDTREE oTree
	
	// Tratamento de correlativos do Chile.
	ElseIf cEntidadeCTB = "CT2" 
	
		oFolder:nOption := nFolder
	
		oPanel 	:= TPanel():New(3,172,'',oFolder:aDialogs[nFolder], oDlg:oFont, .T.,;
							    .T.,,,aPosObj[1][4]-178,aPosObj[1,3]-34,.T.,.T. )
	   oTree:bRClicked:= {|o,x,y| (oMenu:Activate(x,y,oTdTree[oFolder:nOption])) } // Posição x,y em relação a Dialog 
		oTree:bChange 	:= {|| Ctbc020Cor(Upper(Trim(oTree:GetCargo())),oGetCorr)}
	
		Menu oMenu Popup
			MenuItem STR0067 Action CtcCorrMnu(oGetCorr)
		EndMenu
	
		aTreeCorr :=	{	{STR0069,"ALL_LANCAM",;
									{STR0070,"INTEGRA"},;
								 	{STR0071,"CTBA101"},;
								 	{STR0072,"CTBA102"};
							  	};
							}	
								    
		For nX = 1 to Len(aTreeCorr)
			DbAddTree oTree Prompt aTreeCorr[nX][1]  Resource "BMPTABLE" Cargo aTreeCorr[nX][2]
			For nY = 3 to Len(aTreeCorr[nX])
				DbAddItem oTree PROMPT aTreeCorr[nX][nY][1] ;
				   Resource "BMPTRG" Cargo aTreeCorr[nX][nY][2]
			Next nY
			DbEndTree oTree
		Next nX
		aCampos 	:= CtbCHeader(cEntidadeCTB, "")
		
		dbUseArea(.T., , &("cArqTmpCT2") := CriaTrab( aCampos, .T. ), "TMPCT2COR", .F., .F. )
	   DbCreateIndex(&("cArqTmpCT2"), "CT2_FILIAL+CT2_SEGOFI+CT2_SBLOTE",{||"CT2_FILIAL+CT2_SEGOFI+CT2_SBLOTE"})
		dbAppend()
		
		oGetCorr := MSGetDB():New(3, 172,(aPosObj[1,3]-32) , aPosObj[1][4] - 5, 1,;
				 		 ".T.", ".T.",,,,,.T.,,"TMPCT2COR",,,,  oFolder:aDialogs[nFolder])
		oGetCorr:oBrowse:blDblClick := {||TMPCT2COR->(dbGoTo(oGetCorr:oBrowse:nAt)),ctcMosDoc()}
	
		oGetCorr:oBrowse:bLostFocus := {||aBackHeader[1]:= aHeader,aBackHeader[2]:= aCampos}
		oGetCorr:oBrowse:bGotFocus  := {||aHeader:= aBackHeader[1],aCampos:= aBackHeader[2]}
	
		Ctbc020Cor(Upper(Trim(oTree:GetCargo())),oGetCorr)	
	
		Eval(oGetCorr:oBrowse:bLostFocus)
	Else
		Do Case
			Case cEntidadeCTB == 'CTT'
				cSuperior	:= 'CTT_FILIAL + CTT_CCSUP'
				cCpoSup		:= 'CTT_CCSUP'
			Case cEntidadeCTB	== 'CTD'                        
				cSuperior	:= 'CTD_FILIAL + CTD_ITSUP'
				cCpoSup		:= 'CTD_ITSUP'
			Case cEntidadeCTB == 'CTH'
				cSuperior	:= 'CTH_FILIAL + CTH_CLSUP'
				cCpoSup		:= 'CTH_CLSUP'
		EndCase	
	
		If !Empty(cSuperior) .And. Empty(IndexKey(5))
			IndRegua(cEntidadeCTB, cIndice := (CriaTrab(, .F. )), cSuperior, cCpoSup + " = ' '",, STR0063)
			nIndex:=RetIndex(cEntidadeCTB)+1
			dbSelectArea(cEntidadeCTB)
			#IfNDef TOP
				dbSetIndex(cIndice+OrdBagExt())	
			#Endif
		Else
			nIndex := 5
		Endif
	
		DbSetOrder(1)
		DbSeek(xFilial())
		
		While &(cEntidadeCTB + "_FILIAL") = xFilial() .And. ! Eof() 
			If Empty(&cCpoSup)
				Ctc020VarSup(	oTree, &(cEntidadeCTB + cCampoChave), cMascara, nTamanho,;
								nTamMasc, cEntidadeSld, nIndex)
			Endif
			DbSkip()
		Enddo
	
	    If ! Empty(cIndice)
			dbSelectArea(cEntidadeCTB)
			dbClearFilter()
			RetIndex(cEntidadeCTB)
			dbSetOrder(1)
		   	Ferase(cIndice + OrdBagExt()) 
		Endif
	Endif
	if Mv_Par14 == 1  
		DBENDTREE oTree		
	endif	
Next
oTree:EndUpdate()
oTree:Refresh()

nFolder ++ 

cFilant  := cFilCor

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ CTBCHeader  ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 05.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria aHeader para MsGetDb das consultas [CT3, CT4, CT7 e CTI] ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtbCHeader(cArqSx3, cCpoChave)								 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aCampos                        								 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                       								 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ParC1 = Tabela para busca de dicionaro para montagem aHeader  ³±±
±±³          ³ ParC2 = Campo chave da tabela (para nao ser apresentado)   	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function CtbCHeader(cArqSx3, cCpoChave)

Local aSaveArea := GetArea()
Local aFora		:= { cCpoChave, "_MOEDA"	, "_TPSALD"	, "_STATUS",;
								 "_ANTDEB"	, "_ANTCRD", "_LPDEB", "_LPCRD" ,;
								 "_LP"		, "_DTLP", "_IDENT" }  
Local aCampos	:= {}

PRIVATE nUsado := 0

If cCpoChave = "CT7_GRUPO"
	aFora[1] := "CT7_CONTA"
Endif

aHeader := {}
dbSelectArea("SX3")
dbSetOrder(1)
MsSeek(cArqSx3)
While ! Eof() .And. (X3_ARQUIVO == cArqSx3)
	If x3Uso(x3_usado) .and. cNivel >= x3_nivel
		If Ascan(aFora, { |x| x $ Trim(X3_CAMPO)} ) <= 0
			nUsado++
			AADD(aHeader,{ Trim(X3Titulo()), x3_campo, x3_picture,;
								 x3_tamanho  , x3_decimal, x3_valid,;
								 x3_usado    , x3_tipo, "TMP" + cArqSx3, x3_context } )

         If UPPER( AllTrim(SubStr( X3_CAMPO,5 )) ) $ "ATUCRD"
				// Se estiver no campo xxx_ATUCRD, atribuir algumas das suas caracteristicas ao campo SALDO, que nao 
				//	existe no SX3 mas devera ser criado no temporario. 
				// Recebera o saldo (credito - debito) para ser exibido na consulta
				AADD(aHeader,{	"Saldo Atual", Left(x3_campo,4)+"SLDATU", "",;
									22   , 0, "",x3_usado     , "C", "TMP" + cArqSx3, x3_context } )
			EndIf
		EndIF
	EndIF 
	If ! SX3->X3_CONTEXT = "V"
		aAdd( aCampos, { SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO,;
						  SX3->X3_DECIMAL } )
		                                   
		// Se estiver no campo xxx_ATUCRD
		If UPPER( AllTrim(SubStr( X3_CAMPO,5 )) ) $ "ATUCRD"
			aAdd( aCampos, {	Left(x3_campo,4)+"SLDATU", "C", 22,0 } )
		EndIf		
	Endif						  
	dbSkip()
EndDo

RestArea(aSaveArea)

Return aCampos

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTBc020Sal   ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 05.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o saldo da conta atual no TREE selecionado            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ParO1 = Tree atual para obter valores do item selecionado     ³±±
±±³          ³ ParN1 = Folder atual                                       	 ³±±
±±³          ³ ParL1 = Indica se eh comparacao entre saldos               	 ³±±
±±³          ³ ParC1 = Descricao da entidade escolhida no Tree           	 ³±±
±±³          ³ ParC2 = Entidade base do tree                             	 ³±±
±±³          ³ ParL1 = Indica se eh chamada da rotina CTBC030                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctbc020Sal(	oTree, nFolder, lCompara, cDescEnt, cEntidadeCTB, lOutRot,;
						cEntidadeSld, cCampoChave, nOrdemSal, cCpoChave, aSaldos)

Local nCampos, cCargo
Local nSaldos
Local aContas 	:= {}, nConta, lGrupo := .F.
Local bIndGrp 	:= { || 	IndRegua(	"TMP" + cEntidadeSld,;
							&("cArqTmpI" + cEntidadeSld) := (CriaTrab(, .F. ) ),;
							"DTOS(CT7_DATA)",,, STR0063) } //"Criando indice de trabalho. Aguarde ..."
Local cFunName 	:= FunName()
Local cAliasSld

Local lAtSldBase	:= Iif(GetMV("MV_ATUSAL")== "S",.T.,.F.)
Local lAtSldCmp		:= Iif(GetMV("MV_SLDCOMP")== "S",.T.,.F.)
Local nInicio		:= nFinal := Val(mv_par03), dMinData, cOrigem
Local cMensagem	:= "Os saldos compostos estao desatualizados.... Favor atualiza-los atraves da rotina de At.Saldos Compostos..."
Local nTamFilial 	:= IIf( lFWCodFil, FWGETTAMFILIAL, TamSx3( "CT2_FILIAL" )[1] )                        
Local nCredito
Local nDebito
Local cSaldo
Local cNomeCampo
Local cTipo
Local cConta, cMod 
Local cFilSal := cFilAnt

DEFAULT lCompara := .F.
DEFAULT lOutRot  := .F.
DEFAULT aSaldos  := {} 

If oTree # Nil .And. Val(Subs((cCargo := oTree:GetCargo()), 4, 12)) = 0
	Return .F.
Endif

If oTree # Nil
	If lCompara .And. cDescEnt # Nil
		(cEntidadeCTB)->(MSGoto(Val(Subs(cCargo, 4, 12))))
		cDescEnt := Eval(cDescEnt)
	Endif

	If lCompara .And. mv_par04 = mv_par05
		ApMsgAlert(STR0025) //"Indique tipos de saldos diferentes para comparacao !"
		Return .F.
	Endif
Endif	


If cEntidadeSld = Nil
	cEntidadeSld  	:= Left(cCargo, 3)						// Nome da tabela para busca do SALDO
	cCampoChave 	:= Right(cCargo, 9 + nTamFilial)		// Campo para chave para busca e ultimo BYTE
	                                    	
	nOrdemSal  		:= Val(Right(cCampoChave, 1))// eh o Indice
 	cCpoFil			:= Left(Right(cCampoChave,2 + nTamFilial ),nTamFilial)
	cCpoChave 		:= oTree:GetPrompt()				  			// Obtenho o item do tree atual
	cCpoChave 		:= Left(cCpoChave, At(" -", cCpoChave) - 1)	// Acho o codigo   
	
	cFilAnt 		:= cCpoFil
Endif

If !lAtSldBase	//Se os saldos nao foram atualizados na dig. lancamentos 
	//Chama rotina de atualizacao de saldos 
	dIniRep := ctod("")                                
	If Need2Reproc(mv_par02,mv_par03,mv_par04,@dIniRep)
		//Chama Rotina de Atualizacao de Saldos Basicos.
		oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dIniRep,mv_par02,cFilAnt,cFilAnt,mv_par04,.T.,mv_par03) },"","",.F.)
		oProcess:Activate()						
	EndIf	
EndIf	

cAliasSld := cEntidadeSld
If cEntidadeCTB $ "CTT,CTD,CTH"		// Utilizo saldo composto para apresentacao
	cAliasSld := "CTU"
	cCampoChave := cEntidadeCtb + AllTrim(Left(cCampoChave, 7))

	Do Case
	Case cEntidadeCTB == 'CTT'
		cOrigem		:= 'CT3'		
	Case cEntidadeCTB	== 'CTD'
		cOrigem		:= 'CT4'		
	Case cEntidadeCTB == 'CTH'			
		cOrigem		:= 'CTI'		
	EndCase	

	//Verificar se tem algum saldo a ser atualizado
	
	If cOrigem = 'CT3'
		Ct360Data('CT3','CTU',@dMinData,.T.,CtbMovSaldo("CTD"),xFilial("CTU"),xFilial("CTU"),mv_par04,mv_par03,mv_par03,,,,,,,,,,cFilAnt)
	Else
		Ct360Data(cOrigem,,@dMinData,CtbMovSaldo("CTT"),CtbMovSaldo("CTD"),xFilial(cOrigem),xFilial(cOrigem),mv_par04,mv_par03,mv_par03,,,,,,,,,,cFilAnt)
	EndIf
                                              
	//Se o parametro MV_SLDCOMP estiver com "S",isto e, se devera atualizar os saldos compost.
	//na emissao dos relatorios, verifica se tem algum registro desatualizado e atualiza as
	//tabelas de saldos compostos.
	If lAtSldCmp .And. !Empty(dMinData)	//Se atualiza saldos compostos no relatorio
		oProcess := MsNewProcess():New({|lEnd|	CtAtSldCmp(oProcess,"CTU",mv_par04,mv_par03,mv_par01,cOrigem,dMinData,xFilial("CTU"),xFilial("CTU"),cEntidadeCtb = "CTT",cEntidadeCtb = "CTD",cEntidadeCtb = "CTH",lAtSldBase,,,cFilAnt)},"","",.F.)
		oProcess:Activate()		
	Else
		If !Empty(dMinData)
			MsgAlert(cMensagem)	//Os saldos compostos estao desatualizados...Favor atualiza-los
								//atraves da rotina de saldos compostos
//			Return
		EndIf    
	EndIf
Else
	cCampoChave := cEntidadeSld + AllTrim(Left(cCampoChave, 7))
Endif

lGrupo := cCampoChave == "CT7_GRUPO"

If ! lCompara
	aCampos	:= CtbCHeader(cAliasSld, cCampoChave)
	If Select("TMP" + cEntidadeSld) == 0		// Caso nao esteja aberto, abro e crio arquivo
											// e aHeader Cria o arquivo temporario
		dbUseArea( .t., , &("cArqTmp" + cEntidadeSld) := CriaTrab( aCampos, .t. ),;
								  "TMP" + cEntidadeSld, .f., .f. )
  		If lGrupo
        	Eval(bIndGrp)
		Endif
	Else									// Senao limpo arquivo para geracao de novos
		DbSelectArea("TMP" + cEntidadeSld)	// Dados

		If ! lGrupo .And. IndexKey(1) # Space(1)	// Somente existe indices para CTR
			DbClearIndex()
		ElseIf lGrupo .And. Empty(&("cArqTmpI" + cEntidadeSld))	// Caso tenha aberto sem criar indice
        	Eval(bIndGrp)
		ElseIf lGrupo .And. ! Empty(&("cArqTmpI" + cEntidadeSld))
			DbSetIndex(&("cArqTmpI" + cEntidadeSld))
		Endif
		__DbZap()
	Endif
Endif

DbSelectArea(cAliasSld)
If cAliasSld = "CTU" 		// Saldos compostos
	DbSetOrder(1)
Else
	DbSetOrder(nOrdemSal)
Endif

If lGrupo							// Agrupado por grupo contabil
	CT1->(DbSetOrder(4))			// CT1_GRUPO
	CT1->(MsSeek(xFilial("CT1") + cCpoChave))
			
	While 	CT1->CT1_GRUPO = cCpoChave .And. CT1->CT1_FILIAL = xFilial("CT1") .And. ! CT1->(Eof())
		If CT1->CT1_CLASSE = "2"
			Aadd(aContas, CT1->CT1_CONTA)
		Endif
		CT1->(DbSkip())
	EndDo

	CT1->(DbSetOrder(1))
	
	nConta		:= 2
	cCpoChave 	:= If(Len(aContas) > 0, aContas[1], cCpoChave)
	cCampoChave := "CT7_CONTA"		// Busco os saldos no arquivo de saldos
Else
	If cAliasSld = "CTU"
		cCpoChave := StrTran(cCpoChave, ".", "")         	// Tiro os pontos da mascara
		cCpoChave := Left(cCpoChave + Space(Len(&(cEntidadeCTB + "->" + cCampoChave))),;
										    Len(&(cEntidadeCTB + "->" + cCampoChave)))
		cCampoChave := "CTU_CODIGO"
	Else
		cCpoChave := StrTran(cCpoChave, ".", "")         	// Tiro os pontos da mascara
		cCpoChave := Left(cCpoChave + Space(Len(&(cCampoChave))), Len(&(cCampoChave)))
	Endif
Endif

If cAliasSld = "CTU"		// Chave de busca diferenciada
	(cAliasSld)->(MsSeek(xFilial(cAliasSld) + cEntidadeCTB + mv_par03 + mv_par04 + cCpoChave + Dtos(mv_par01), .T.))
Else
   (cAliasSld)->(MsSeek(xFilial(cAliasSld) + cCpoChave + mv_par03 + mv_par04 + Dtos(mv_par01), .T.))   
Endif

While 	.T.
	If cAliasSld = "CTU" .And. CTU_IDENT <> cEntidadeCTB
		Exit
	Endif
	
	If	! 	(&(cCampoChave) = cCpoChave 			.And.;
			 &(cAliasSld + "_FILIAL") = xFilial()	.And.; 
			 &(cAliasSld + "_DATA") <= mv_par02 	.And.;
			 &(cAliasSld + "_MOEDA") = mv_par03 	.And.;
			 &(cAliasSld + "_TPSALD") = mv_par04 	.And. ! Eof())

		If lGrupo .And. nConta <= Len(aContas)
			cCpoChave := aContas[nConta]
			nConta ++
			MsSeek(xFilial() + cCpoChave + mv_par03 + mv_par04 + Dtos(mv_par01), .T.)			
			Loop
		Else
			Exit			
		Endif
	Endif
	
  	If ! lCompara
		DbSelectArea("TMP" + cEntidadeSld)
				
		If lGrupo
	  		dbSetOrder(1)
			If ! MsSeek(Dtos(&(cAliasSld + "->" + cAliasSld + "_DATA")))
				DbAppend()
			Endif
		Else
			DbAppend()
		Endif

		For nCampos := 1 To FCount()
			If SubStr( FieldName(nCampos),5 ) <> "SLDATU"	//	Se nao for o campo extra que nao existe no SX3, gravar o temporario a partir do arquivo de saldos
				If lGrupo .And. ValType(FieldGet(FieldPos(FieldName(nCampos)))) = "N"
					Replace &(FieldName(nCampos)) With &(cAliasSld + "->" + FieldName(nCampos))
				Else
					Replace &(FieldName(nCampos)) With &(cAliasSld + "->" + FieldName(nCampos))
				Endif
			Else				
                                                      
				// Buscando no cadastro da entidade contabil, sua Condicao Normal

				(cEntidadeCTB)->( DbSetOrder(1) )

				If cEntidadeCTB	== "CT1"
				   	CT1->( DbSeek( xFilial("CT1") + CT7->CT7_CONTA ) )					
					//CT1->( DbSeek( cFilSal + CT7->CT7_CONTA ) )					   	
					cTipo	:= CT1->CT1_NORMAL
					cConta	:= CT1->CT1_CONTA
				ElseIf cAliasSLD 	== "CTU"
					(cEntidadeCTB)->( DbSeek( xFilial(cEntidadeCTB) + CTU->CTU_CODIGO ) )
					//(cEntidadeCTB)->( DbSeek(cFilSal + CTU->CTU_CODIGO ) )
					cTipo 	:= (cEntidadeCTB)->&(cEntidadeCTB+"_NORMAL")
					cConta	:= ""
				EndIf
				
				cNomeCampo	:= FieldName(nCampos)
				nCredito		:=	&(	cAliasSld + "->" + cAliasSld + "_ATUCRD"	)
				nDebito		:= &(	cAliasSld + "->" + cAliasSld + "_ATUDEB"	)
				cSaldo		:= AllTrim( ValorCTB( nCredito-nDebito,0,0,17, ,.T.,"",cTipo,cConta, .F., , , , ,.F.) )

				// Gravando o Saldo alinhando-o a direita
				Replace &(cNomeCampo) With Space( Len(&(cNomeCampo)) - Len(AllTrim(cSaldo)) ) + AllTrim(cSaldo)
			EndIf
		Next
	Else
		If cFunName = "CTBC040" .And.;
			(nSaldos := Ascan(aSaldos, { |X| 	X[1] = &(cAliasSld + "_DATA") .And.;
												X[3] = ("CTR")->CTR_GRUPO })) = 0
			Aadd(aSaldos, { &(cAliasSld + "_DATA"), 	&(cAliasSld + "_ATUDEB") -;
														&(cAliasSld + "_ATUCRD"),;
														("CTR")->CTR_GRUPO })

		ElseIf 	cFunName # "CTBC040" .And.;
					(nSaldos := Ascan(aSaldos, { |X| 	X[1] = &(cAliasSld + "_DATA") })) = 0
			Aadd(aSaldos, { &(cAliasSld + "_DATA"), 	&(cAliasSld + "_ATUDEB") -;
														&(cAliasSld + "_ATUCRD"), 0.00 })
		Else
			aSaldos[nSaldos][2] += 	&(cAliasSld + "_ATUDEB") -;
									&(cAliasSld + "_ATUCRD")
		Endif
	Endif
	DbSelectArea(cAliasSld)
	DbSkip()
EndDo

If lCompara .And. cFunName # "CTBC040"

	nConta		:= 2
	cCpoChave 	:= If(Len(aContas) > 0, aContas[1], cCpoChave)

	If cAliasSld = "CTU"		// Chave de busca diferenciada
		MsSeek(xFilial() + cEntidadeCTB + mv_par03 + mv_par05 + cCpoChave + Dtos(mv_par01), .T.)
		//MsSeek(cCpoFil + cEntidadeCTB + mv_par03 + mv_par05 + cCpoChave + Dtos(mv_par01), .T.)
	Else
		MsSeek(xFilial(cEntidadeSld) + cCpoChave + mv_par03 + mv_par05 + Dtos(mv_par01), .T.)		
		//MsSeek(cCpoFil + cCpoChave + mv_par03 + mv_par05 + Dtos(mv_par01), .T.)
	Endif
	
	While .T.
		If cAliasSld = "CTU" .And. CTU_IDENT <> cEntidadeCTB
			Exit
		Endif
		
		If	! 	(&(cCampoChave) = cCpoChave 			.And.;
  				 &(cAliasSld + "_FILIAL") = xFilial()	.And.; 
				 &(cAliasSld + "_DATA") <= mv_par02 	.And.;
				 &(cAliasSld + "_MOEDA") = mv_par03 	.And.;
				 &(cAliasSld + "_TPSALD") = mv_par05	.And. ! Eof())
			If lGrupo .And. nConta <= Len(aContas)
				cCpoChave := aContas[nConta]
				nConta ++
				MsSeek(xFilial(cAliasSld) + cCpoChave + mv_par03 + mv_par05 + Dtos(mv_par01), .T.)				
				//MsSeek(cCpoFil + cCpoChave + mv_par03 + mv_par05 + Dtos(mv_par01), .T.)
				Loop
			Else
				Exit
			Endif
		Endif
		
		If (nSaldos := Ascan(aSaldos, { |X| X[1] = &(cAliasSld + "_DATA") })) = 0
			Aadd(aSaldos, { &(cAliasSld + "_DATA"), 0.00,	&(cAliasSld + "_ATUDEB") -;
															&(cAliasSld + "_ATUCRD") })
		Else
			aSaldos[nSaldos][3] += 	&(cAliasSld + "_ATUDEB") - &(cAliasSld + "_ATUCRD")
		Endif
		DbSelectArea(cAliasSld)
		DbSkip()
	EndDo

	If lOutRot .And. oGraphic # Nil
		oGraphic:Hide()
		oTpBase:Hide()
		oTpCompara:Hide()

		oBtnGrap:Disable()
		oBtnSav:Disable()
		oBtnPrn:Disable()
		oBtnMail:Disable()
	Endif
    
	If Len(aSaldos) = 0
		ApMsgAlert(STR0026) //"Nao ha valores a serem comparados !"
		Return .F.
	Endif

	ASort(aSaldos, , , { |x,y| y[1] > x[1] } )

	CTBC020Grap(cEntidadeSld, nFolder, aSaldos, cDescEnt, lOutRot, mv_pargf)
ElseIf cFunName # "CTBC040"
	CTBC020Browse(cEntidadeSld, nFolder)
Endif

cFilAnt  := cFilSal

Return aSaldos

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTBc020CT2   ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 05.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Demonstra os lancamentos da data escolhida                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctbc020CT2(oTree,nFolder)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Demonstra os lancamentos da data escolhida                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ParO1 = Tree atual para obter valores do item selecionado     ³±±
±±³          ³ ParN1 = Folder atual                                       	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctbc020CT2(oTree, nFolder)

Local nCampos, cCpoChave, cCampo, dData, cCpoFil, cMod, cFilSal
Local cCargo 	:= (oTree:GetCargo())  
Local nTamFilial 	:= IIf( lFWCodFil, FWGETTAMFILIAL, TamSx3( "CT2_FILIAL" )[1] )             
Local lLcto 	:= .F.
Local aCpoVer 	:= 	{ 	{ "CT2_DEBITO"	, "CT2_CREDITO" },;
				    		{ "CT2_CCD"   	, "CT2_CCC"     },;
				    		{ "CT2_ITEMD" 	, "CT2_ITEMC"   },;
							{ "CT2_CLVLDB"	, "CT2_CLVLCR"  };
						}
Local cFilCT2 := cFilAnt

If Left(cCargo, 3) $ "CT3,CT4,CTI"		// Utilizo saldo composto para apresentacao
	cCampo := "CTU_DATA"
Else
	cCampo := Left(cCargo, 3) + "_DATA"
Endif


cCampo  	:= "TMP" + Left(cCargo, 3) + "->" + cCampo // Nome do campo o temporario atual
cCampoChave := Right(cCargo, 9 + nTamFilial)		// Campo para chave para busca
cCpoFil		:= Left(Right(cCampoChave, 2 + nTamFilial),nTamFilial)
cCampoChave := Left(cCargo, 3) + AllTrim(Left(cCampoChave, 7))

cFilAnt := cCpoFil

aCampos	  	:= CtbCHeader("CT2", "")
If Select("TMPCT2") = 0			// Caso nao esteja aberto, abro e crio arquivo
								// aHeader Cria o arquivo temporario
	dbUseArea( .t., , &("cArqTmpCT2") := CriaTrab( aCampos, .t. ),;
						     "TMPCT2", .f., .f. )
Else								// Senao limpo arquivo para geracao de novos
	DbSelectArea("TMPCT2")			// Dados
	__DbZap()
Endif
DbSelectArea("CT2")
DbSetOrder(1)

cCpoChave := oTree:GetPrompt()							// Obtenho o item do tree atual
cCpoChave := Left(cCpoChave, At(" -", cCpoChave) - 1)	// Acho o codigo
cCpoChave := StrTran(cCpoChave, ".", "")         		// Tiro os pontos da mascara
dData	  := &(cCampo)

MsSeek(xFilial() + Dtos(dData))

While CT2->CT2_DATA = &(cCampo) .And. 	CT2->CT2_FILIAL = xFilial() .And. ! Eof() 
	lLcto := .F.											
	If cCampoChave = "CT7_GRUPO"
		If 	! Empty(CT2->CT2_DEBITO) 								.And.;
			CT1->(MsSeek(xFilial("CT1") + CT2->CT2_DEBITO)) 		.And.;
			CT1->CT1_GRUPO = cCpoChave
			lLcto := .T.
		Endif

		If 	! lLcto .And. ! Empty(CT2->CT2_CREDITO) 			.And.;
			CT1->(MsSeek(xFilial("CT1") + CT2->CT2_CREDITO))	.And.;
			CT1->CT1_GRUPO = cCpoChave
			lLcto := .T.
		Endif
	Else
		If (&(aCpoVer[nFolder][1]) = cCpoChave .Or.;
			&(aCpoVer[nFolder][2]) = cCpoChave)
			lLcto := .T.
		Endif
	Endif
											
	If 	CT2_MOEDLC = mv_par03 .And. CT2_TPSALD = mv_par04 .And. lLcto
		DbSelectArea("TMPCT2")
		DbAppend()
		For nCampos := 1 To FCount()
			Replace &(FieldName(nCampos)) With &("CT2->" + FieldName(nCampos))
		Next		
	Endif
	DbSelectArea("CT2")
	DbSkip()
EndDo

CTBC020Browse("CT2", nFolder, dData)

cFilAnt := cFilCT2
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTBc020Browse³ Autor ³ Wagner Mobile Costa   ³ Data ³ 05.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta BROWSE padrao da consulta com TREE                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctbc020CT2(oTree,nFolder)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Demonstra os lancamentos da data escolhida                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ParC1 = Alias atual usado no BROWSE                           ³±±
±±³          ³ ParN1 = Folder atual                                       	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctbc020Browse(cAlias, nFolder, dData)

DbSelectArea("TMP" + cAlias)
DbGoTop()
If RecCount() <= 0
	MsgAlert(STR0008 + If(dData # Nil, " - " + Dtoc(dData), ""), STR0009)
   //	Return .F.
Endif

oGetDB := MSGetDB():New(3, 172,(aPosObj[1,3]-32) , aPosObj[1][4] - 5, 1,;
				 		 ".T.", ".T.",,,,,.T.,,;
				 		 "TMP" + cAlias,,,, oFolder:aDialogs[nFolder])
oGetDb:ForceRefresh()

Return //.T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctbc020Bar   ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 08.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ ToolBar especifica da rotina de CONSULTA com PARAMETROS       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctbc020CT2(oDlg)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACTB                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ParO1 = Objeto dialog atual                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctbc020Bar(oDlg,lPerBar)

Local aButtons := {}
Local oBtn1
Local oBtn2
Local lFWGetVersao := FindFunction("GetVersao")


//Verifico qual a versão em que esta sendo utilizado o fonte (P10 ou 11)
If !lFWGetVersao .or. GetVersao(.F.) == "P10"

	DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg
	DEFINE BUTTON RESOURCE "S4WB005N" 		OF oBar ACTION NaoDisp() TOOLTIP STR0010  //"Recortar"
	DEFINE BUTTON RESOURCE "S4WB006N" 		OF oBar ACTION NaoDisp() TOOLTIP STR0011  //"Copiar"
	DEFINE BUTTON RESOURCE "S4WB007N" 		OF oBar ACTION NaoDisp() TOOLTIP STR0012  //"Colar"
	DEFINE BUTTON oBtn1 RESOURCE "S4WB008N" 		OF oBar GROUP ACTION Calculadora() TOOLTIP STR0013  //"Calculadora"
	oBtn1:cTitle:=STR0073	//"Calc"
	DEFINE BUTTON RESOURCE "S4WB009N" 		OF oBar ACTION Agenda() TOOLTIP STR0014  //"Agenda"
	DEFINE BUTTON RESOURCE "S4WB010N" 		OF oBar ACTION OurSpool() TOOLTIP STR0015  //"Spool"
	DEFINE BUTTON RESOURCE "S4WB016N" 		OF oBar GROUP ACTION HelProg() TOOLTIP STR0016  //"Ajuda"
	DEFINE BUTTON oBtn2 RESOURCE "SDUPROP"	OF oBar GROUP ACTION If(Sx1C020(),(lPerBar := .T.,oDlg:End()),lPerBar := .F.)  TOOLTIP STR0017 //"Parƒmetros..."
	oBtn2:cTitle:=STR0074	//"Param."
	
	DEFINE 	BUTTON oBtOk RESOURCE "FINAL" OF oBar GROUP ACTION oDlg:End()TOOLTIP STR0030 //"Sair"      
	oBar:bRClicked := {|| AllwaysTrue()}
Else
	AADD(aButtons, {"S4WB016N"		, {|| HelProg()}, STR0016}) //"Ajuda"
	AADD(aButtons, {"SDUPROP"		, {|| If(Sx1C020(),(lPerBar := .T.,oDlg:End()),lPerBar := .F.)}, STR0017}) //"Parametros
	
	EnchoiceBar(oDlg,{|| oDlg:End()},{|| oDlg:End()},,aButtons,,,,,.F.)
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ Ctbc020Grap ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 28.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta grafico de comparacao previsto X Realizado              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctbc020CT2(cEntidadeSld,nFolder)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ParC1 = Alias atual usado no BROWSE                           ³±±
±±³          ³ ParN1 = Folder atual                                       	 ³±±
±±³          ³ ParA1 = Matriz com o saldo base/comparativo                	 ³±±
±±³          ³ ParC2 = Nome da entidade sendo visualizada                	 ³±±
±±³          ³ ParL1 = Indica se eh chamada da rotina CTBC030                ³±±
±±³          ³ ParN2 = Numero do tipo de grafico a ser utilizado             ³±±
±±³          ³ ParC3 = Titulo do grafico sendo visualizado               	 ³±±
±±³          ³ ParL2 = Indica se usara legenda diretamente do grafico        ³±±
±±³          ³ ParO1 = Objeto onde o grafico sera criado                     ³±±
±±³          ³ ParN3 = Posicao inicial do grafico                            ³±±
±±³          ³ ParN4 = Posicao inicial a esquerda onde o grafico sera criado ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctbc020Grap(cEntidadeSld, nFolder, aSaldos, cDescEnt, lOutRot, nCbx, cTitDlg,;
							lLegGrp, oDlg, nTop, nLeft, nBottom, nRight)

Local oBmp
Local oBold
Local cMoeda	:= CtbMoeda(mv_par03)[3]
Local aCbx 		:= { STR0031, STR0032, STR0033, STR0034, STR0035, STR0036,; //"Linha"###"Area"###"Pontos"###"Barras"###"Piramide"###"Cilindro"
					 STR0037, STR0038, STR0039,; //"Barras Horizontal"###"Piramide Horizontal"###"Cilindro Horizontal"
					 STR0040, STR0041, STR0042, STR0043, STR0044, STR0045 } //"Pizza"###"Forma"###"Linha rapida"###"Flexas"###"GANTT"###"Bolha"
Local oSer, nSer, nQtdSer

Local cCbx 			:= aCbx[nCbx]
Local nAntBase, nAntComp, aSaldosM
Local aSerie 		:= {}, oMenu, aArray := Aclone(aSaldos)
Local nSerie2		:= 0
Local lSerMul		:= Len(aSaldos) > 0 .And. ValType(aSaldos[1][3]) = "C"
Local aCorSer		:= { 	CLR_HBLUE, CLR_HRED, CLR_HGREEN, CLR_YELLOW, CLR_BLACK,;
								CLR_WHITE, CLR_GRAY, CLR_HCYAN, CLR_HMAGENTA }, nCorSer := 1

LOCAL lNovaDlg := .T.
Local cPictVal  := PesqPict("CT2","CT2_VALOR")
Local lSayGrupo := GetNewPar("MV_CTBNATC","1")=="1"

DEFAULT oDlg		:= If(lOutRot, oFolder:aDialogs[nFolder],)
DEFAULT nTop		:= 6
DEFAULT nLeft		:= 155
DEFAULT nBottom		:= aPosObj[1][4]-155
DEFAULT nRight 		:= aPosObj[1,3]-35
DEFAULT lLegGrp   	:= .F.
DEFAULT cTitDlg 	:= STR0027 + STR0046 + AllTrim(cDescEnt) + ' - ' +;
							cTpBase + " X " + cTpCompara //" - Entidade "

nSerie 	:= 0
cTitulo	:= cTitDlg

DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD

While lNovaDlg
lNovaDlg := .F.

cMoeda	:= CtbMoeda(mv_par03)[3]
aCbx 		:= { STR0031, STR0032, STR0033, STR0034, STR0035, STR0036,; //"Linha"###"Area"###"Pontos"###"Barras"###"Piramide"###"Cilindro"
					 STR0037, STR0038, STR0039,; //"Barras Horizontal"###"Piramide Horizontal"###"Cilindro Horizontal"
					 STR0040, STR0041, STR0042, STR0043, STR0044, STR0045 } //"Pizza"###"Forma"###"Linha rapida"###"Flexas"###"GANTT"###"Bolha"
nSer		:= 0
nQtdSer		:= 0

cCbx 		:= aCbx[nCbx]
nAntBase	:= 0
nAntComp	:= 0
aSaldosM	:= {}
aSerie 		:= {}
aArray 		:= Aclone(aSaldos)
nSerie2		:= 0
lSerMul		:= Len(aSaldos) > 0 .And. ValType(aSaldos[1][3]) = "C"
aCorSer		:= { 	CLR_HBLUE, CLR_HRED, CLR_HGREEN, CLR_YELLOW, CLR_BLACK,	CLR_WHITE, CLR_GRAY, CLR_HCYAN, CLR_HMAGENTA }
nCorSer := 1


If ! lOutRot
	DEFINE MSDIALOG oDlg FROM 0,0 TO 450,700 PIXEL TITLE STR0027 //"Comparacao entre saldos"

	// Layout da janela
	@ 000, 000 BITMAP oBmp RESNAME "ProjetoAP" oF oDlg SIZE 50, 250 NOBORDER WHEN .F. PIXEL
	@ 003, 060 SAY STR0064 + AllTrim(cDescEnt) + ' - ' + cTpBase + " X " +; //"Entidade "
										 cTpCompara FONT oBold PIXEL

	@ 014, 050 TO 16 ,400 LABEL '' OF oDlg  PIXEL

	@ 020, 055 MSGRAPHIC oGraphic SIZE 285, 158 OF oDlg PIXEL
	If ! lSerMul
		@ 185, 57 SAY cTpBase 		OF oDlg COLOR CLR_HBLUE FONT oBold PIXEL
		@ 195, 57 SAY cTpCompara 	OF oDlg COLOR CLR_HRED  FONT oBold PIXEL
	Endif		
Else
	@ nTop, nLeft MSGRAPHIC oGraphic SIZE nBottom,nRight OF oDlg PIXEL

	If ! lLegGrp	
		@ aPosObj[1,3]-25, 155 	SAY oTpBase Var cTpBase OF oDlg;
										COLOR CLR_HBLUE FONT oBold PIXEL
		@ aPosObj[1,3]-25, aPosObj[1][4]-(Len(cTpCompara)	* 5) SAY oTpCompara;
										Var cTpCompara OF oDlg COLOR CLR_HRED;
										FONT oBold PIXEL
	Endif
	
	If lOutRot
		oBtnGrap:Enable()
		oBtnSav:Enable()
		oBtnPrn:Enable()
		oBtnMail:Enable()
	Endif		
Endif

oGraphic:SetMargins( 2, 8, 8, 8 )

oGraphic:SetGradient( GDBOTTOMTOP, CLR_HGRAY, CLR_WHITE )
oGraphic:SetTitle( cMoeda, "", CLR_HRED , A_LEFTJUST , GRP_TITLE )
oGraphic:SetTitle( STR0029 + cTpBase + " X " + cTpCompara, "", CLR_GREEN, A_RIGHTJUS , GRP_FOOT  ) //"Comparacao "

oGraphic:SetLegenProp( GRP_SCRTOP, CLR_YELLOW, If(lLegGrp, GRP_AUTO, GRPLASTVAL),;
																	lSerMul)

If lSerMul
	aSaldosM := { {STR0047,STR0065, If(lSayGrupo,STR0066,STR0076)} } //"Data de Referencia" //"Saldo"###"Grupo"
Else
	nSerie   := oGraphic:CreateSerie(nCbx)
	nSerie2  := oGraphic:CreateSerie(nCbx)
	aSaldosM := { {STR0047,cTpBase,cTpCompara} } //"Data de Referencia"
Endif
For nSer := 1 To Len(aArray)
	Aadd(aSaldosM, aArray[nSer])
Next

If nSerie != GRP_CREATE_ERR .And. nSerie2 != GRP_CREATE_ERR 
	nAntBase    := nAntComp := 0
	For nSer := 2 To Len(aSaldosM)
		If aSaldosM[nSer][2] = 0 
			aSaldosM[nSer][2] := nAntBase
		Endif
		nAntBase := If(aSaldosM[nSer][2] = 0, nAntBase, aSaldosM[nSer][2])

		If ! lSerMul
			If aSaldosM[nSer][3] = 0 
				aSaldosM[nSer][3] := nAntComp
			Endif
			nAntComp := If(aSaldosM[nSer][3] = 0, nAntComp, aSaldosM[nSer][3])
			Aadd(aSerie, { aSaldosM[nSer][2], aSaldosM[nSer][3] })
		Else
			If (nSerie := Ascan(aSerie, { |x| x[1][1] = aSaldosM[nSer][3] })) = 0
				Aadd(aSerie, { { aSaldosM[nSer][3] } })
				nSerie := Len(aSerie)
			Endif
			Aadd(aSerie[nSerie], { aSaldosM[nSer][1], aSaldosM[nSer][2] })
		Endif

		aSaldosM[nSer][1] := Dtoc(aSaldosM[nSer][1])
		aSaldosM[nSer][2] := Trans(aSaldosM[nSer][2], cPictVal)

		If ! lSerMul
			aSaldosM[nSer][3] := Trans(aSaldosM[nSer][3], cPictVal)
		Else
			DbSelectArea("CTR")
			MsSeek(xFilial("CTR") + aSaldosM[nSer][3])
			aSaldosM[nSer][3] := CTR_DESC
		Endif
	Next		

	For nSer := 1 To Len(aSerie)
		If ! lSerMul
			oGraphic:Add(nSerie, aSerie[nSer][1], aSaldosM[nSer + 1][1],CLR_BLUE)
			oGraphic:Add(nSerie2, aSerie[nSer][2], aSaldosM[nSer + 1][1],CLR_HRED)
		Else
			oGraphic:CreateSerie(nCbx)
			For nQtdSer := 2 To Len(aSerie[nSer])
				oGraphic:Add(	nSer, aSerie[nSer][nQtdSer][2],;
	 								 Dtoc(aSerie[nSer][nQtdSer][1]), aCorSer[nCorSer])
			Next
			nCorSer ++
			If nCorSer > Len(aCorSer)
				nCorSer := 1
			Endif
		Endif
	Next
Else
	ApMsgAlert(STR0028) //"Não foi possível criar a série."
Endif
oGraphic:bRClicked := {|o,x,y| oMenu:Activate(x,y,oGraphic) } // Posição x,y em relação a Dialog 
MENU oMenu POPUP
	MENUITEM STR0048 Action ConsDadGraf(aSaldosM)	//"Consulta dados do grafico"
ENDMENU

If ! lOutRot
	@ 180, 095 	SAY STR0049	OF oDlg FONT oBold PIXEL //"Tipo de grafico"
	@ 192, 095 	MSCOMBOBOX oSer VAR cCbx ITEMS aCbx SIZE 077, 120 OF oDlg;
				PIXEL ON CHANGE	(nCbx := oSer:nAt, oDlg:End(), lNovaDlg := .T.)
	@ 190, 174 	BUTTON STR0050 SIZE 40,14 OF oDlg PIXEL ACTION Ctb020Graph(oGraphic, "ROTACAO-", nSerie) //"Rotacao &-"
	@ 190, 216 	BUTTON STR0051 SIZE 40,14 OF oDlg PIXEL ACTION Ctb020Graph(oGraphic, "ROTACAO+", nSerie) //"Rotacao &+"
	@ 190, 258 	BUTTON o3D PROMPT "2D" SIZE 40,14 OF oDlg PIXEL ACTION Ctb020Graph(oGraphic, "EFEITO", o3D)
	@ 190, 301 	BUTTON STR0052 SIZE 40,14 OF oDlg PIXEL ACTION GrafSavBmp( oGraphic ) //"&Salva BMP"

	@ 207, 050 	TO 209 ,400 LABEL '' OF oDlg  PIXEL
	@ 213, 216 	BUTTON STR0053 SIZE 40,12 OF oDlg PIXEL ACTION CtbGrafPrint(oGraphic,STR0054,{cTitulo},aSaldosM, .F.) //"&Imprimir"###"Comparacao de saldos"
	@ 213, 258 	BUTTON STR0055 SIZE 40,12 OF oDlg PIXEL ACTION PmsGrafMail(oGraphic,cTitulo,{cTitulo },aSaldosM) //"&E-mail"
	@ 213, 301 	BUTTON STR0056 SIZE 40,12 OF oDlg PIXEL ACTION oDlg:End() //"&Sair"
	ACTIVATE MSDIALOG oDlg CENTER
Else	// Variaveis privates para CTBC030
	aSaldosMP := Aclone(aSaldosM)
Endif

EndDo

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ Ctb020Graph ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 07.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa operacoes no grafico dependendo do parametro          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Ctbc020 / Ctbc030                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb020Graph(oGraphic, cAcao, uParam1, uParam2, uParam3)

If oGraphic # Nil
	If cAcao = "EFEITO"
		oGraphic:l3D := !oGraphic:l3D
		If uParam2 = Nil
			uParam1:cCaption := If(oGraphic:l3D, "2D", "3D")
		Else
			If oGraphic:l3D
				uParam1:Show()
				uParam2:Hide()
			Else
				uParam2:Show()
				uParam1:Hide()
			Endif
		Endif
	ElseIf cAcao = "ROTACAO+" .And. oGraphic:l3D
		oGraphic:ChgRotat( uParam1, 1, .F. ) // nRotation tem que estar entre 1 e 30 passos	
        If .F. // uParam2 # Nil
			If oGraphic:nRotation = 30
				uParam2:Disabled()
			Else
				uParam2:Enabled()
			Endif
		Endif
	ElseIf cAcao = "ROTACAO-" .And. oGraphic:l3D
		oGraphic:ChgRotat( uParam1, 1, .T. ) // nRotation tem que estar entre 1 e 30 passos
        If .F. // uParam3 # Nil
			If oGraphic:nRotation = 1
				uParam3:Disabled()
			Else
				uParam3:Enabled()
			Endif
		Endif
	Endif
Endif

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Sx1C020     ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 10.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa confirmacao das perguntas das rotinas e ajusta SX1    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Ctbc020 / Ctbc030                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Sx1C020(lPergunta)

Local cPerg 	:= "CTC020"
Local lRet 		:= .T.
Local aArea		:= GetArea()
Local aAreaSM0	:= SM0->(GetArea()) 

DEFAULT lPergunta := .T.

CtAjustSx1( cPerg )

If ! Pergunte(cPerg, lPergunta) .And. lPergunta
	lRet := .F.
Endif

If lRet
	cTpBase	 	:= AllTrim(Tabela("SL", mv_par04,.F.))
	cTpCompara 	:= AllTrim(Tabela("SL", mv_par05,.F.))				
EndIf	

If lRet .And. lPergunta
	If MV_PAR14 == 1 
		aSelFil := AdmGetFil()
		If Empty(aSelFil)
			lRet := .F.
		EndIf
	Else
		aSelFil := {cFilAnt}
	Endif
EndIf   	

mv_par04 	:= mv_par04
mv_par05 	:= mv_par05
mv_pargf 	:= 1

IF lRet .And. EMPTY( MV_PAR03 )
	ApMsgAlert( STR0075 ) // "Informe a moeda!"
	lRet := .F.
ENDIF

IF lRet .And. EMPTY( MV_PAR04 )
	ApMsgAlert( STR0076 ) // "Informe o tipo de saldo!"
	lRet := .F.
ENDIF 
    
RestArea(aAreaSM0)
RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Ctc020CtlMnu ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 11.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna String com a data atual para consulta dos lancamentos ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Ctbc020                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Ctc020CtlMnu(oTree, oMenu)

Local cPopMenu := STR0006, lAtivo, cCargo := oTree:GetCargo()

If Left(cCargo, 3) $ "CT3,CT4,CTI"		// Utilizo saldo composto para apresentacao
	cCampo := "CTU_DATA"
Else
	cCampo := Left(cCargo, 3) + "_DATA"
Endif
	
If lAtivo := ((Len(AllTrim(cCargo))) > 3)
	cPopMenu += " - " + Dtoc(&("TMP" + 	Left(cCargo, 3) + "->" + cCampo))
Endif

oMenu:aItems[1]:cCaption 	:= cPopMenu
If lAtivo
	oMenu:aItems[1]:Enable()
	oMenu:aItems[2]:Enable()
	oMenu:aItems[4]:Enable()
Else
	oMenu:aItems[1]:Disable()
	oMenu:aItems[2]:Disable()
	oMenu:aItems[4]:Disable()
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Ctc020VarSup ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 12.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Varre os niveis superiores a partir da entidade passada       ³±±z
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Ctbc020                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Ctc020VarSup(oTree, cConta, cMascara, nTamanho, nTamMasc, cEntidadeSld, nIndex)

Local bPrompt 	:= 	{ || AllTrim(MascaraCTB(CT1->CT1_CONTA, cMascara,nTamMasc, "")) +;
					" - " + If(Empty(	&("CT1->CT1_DESC" + mv_par03)), CT1->CT1_DESC01,;
										&("CT1->CT1_DESC" + mv_par03)) }
										
Local bAvalia	:= { || 	CT1_FILIAL = xFilial() .And. CT1_CTASUP = cConta .And. CT1_CONTA <= mv_par07 .And. ! Eof() }
Local bCampo	:= { || CT1->CT1_CONTA }
Local aAreaEnt	:= GetArea()
Local lTipoTree	:= .F., cAlias := Alias(), cCampo := "_CONTA"
Local nTamFilial 	:= IIf( lFWCodFil, FWGETTAMFILIAL, TamSx3( "CT2_FILIAL" )[1] )    

DEFAULT nIndex 	:= 5

If cAlias <> "CT1"
	Do Case 
	Case cAlias == 'CTT'
		bPrompt := 	{ || AllTrim(MascaraCTB(CTT->CTT_CUSTO, cMascara,nTamMasc, "")) +;
					" - " + If(Empty(	&("CTT->CTT_DESC" + mv_par03)), CTT->CTT_DESC01,;
										&("CTT->CTT_DESC" + mv_par03)) }
		bAvalia	:= { || CTT_FILIAL = xFilial() .And. CTT_CCSUP = cConta .And. ! Eof() }  
		bCampo	:= { || CTT->CTT_CUSTO }
		cCampo 	:= "_CUSTO"
	Case cAlias	== 'CTD'
		bPrompt := 	{ || AllTrim(MascaraCTB(CTD->CTD_ITEM, cMascara,nTamMasc, "")) +;
					" - " + If(Empty(	&("CTD->CTD_DESC" + mv_par03)), CTD->CTD_DESC01,;
										&("CTD->CTD_DESC" + mv_par03)) }
		bAvalia	:= { || CTD_FILIAL = xFilial() .And. CTD_ITSUP = cConta .And. ! Eof() }
		bCampo	:= { || CTD->CTD_ITEM }
		cCampo 	:= "_ITEM "
	Case cAlias = 'CTH'
		bPrompt := 	{ || AllTrim(MascaraCTB(CTH->CTH_CLVL, cMascara,nTamMasc, "")) +;
					" - " + If(Empty(	&("CTH->CTH_DESC" + mv_par03)), CTH->CTH_DESC01,;
										&("CTH->CTH_DESC" + mv_par03)) }
		bAvalia	:= { || CTH_FILIAL = xFilial() .And. CTH_CLSUP = cConta .And. ! Eof() }
		bCampo	:= { || CTH->CTH_CLVL }
		cCampo 	:= "_CLVL "
	EndCase	        
Endif

DbSetOrder(nIndex)
MsSeek(xFilial() + cConta)

While Eval(bAvalia)

	aAuxArea := GetArea()
	RestArea(aAreaENT)	

	If ! lTipoTree
		DBADDTREE oTree PROMPT Eval(bPrompt);	// Adiciono como nivel
						RESOURCE "BMPTABLE" CARGO cEntidadeSld + Space(21 + nTamFilial)

		lTipoTree := .T.
	Endif
	RestArea(aAuxArea)
	Ctc020VarSup(oTree, Eval(bCampo), cMascara, nTamanho, nTamMasc, cEntidadeSld, nIndex)
	DbSkip()

EndDo

If (lTipoTree .And. If(cAlias = "CT1", Eval(bCampo) <= mv_par07, .T.)) .Or. ! lTipoTree
	RestArea(aAreaENT)
Endif

If lTipoTree
	DBENDTREE oTree
Else	
	DO CASE
	CASE cAlias == "CT1"															//// SE FOR PLANO DE CONTAS
		If CT1->CT1_CONTA >= mv_par06 .and. CT1->CT1_CONTA <= mv_par07			//// SO ADICIONA ANALITICA SE ESTIVER NO INTERVALO
			DBADDITEM oTree PROMPT Eval(bPrompt) RESOURCE "BMPTRG" CARGO cEntidadeSld+StrZero(RecNo(),12) + cCampo + " " + cFilAnt + " 2"   
		Endif
	CASE cAlias == "CTT"
		If CTT->CTT_CUSTO >= mv_par08 .and. CTT->CTT_CUSTO <= mv_par09
			DBADDITEM oTree PROMPT Eval(bPrompt) RESOURCE "BMPTRG" CARGO cEntidadeSld+StrZero(RecNo(),12) + cCampo + " " + cFilAnt + " 2" 
		Endif
	CASE cAlias == "CTD"
		If CTD->CTD_ITEM >= mv_par10 .and. CTD->CTD_ITEM <= mv_par11
			DBADDITEM oTree PROMPT Eval(bPrompt) RESOURCE "BMPTRG" CARGO cEntidadeSld+StrZero(RecNo(),12) + cCampo + " " + cFilAnt + " 2" 
		Endif	
	CASE cAlias == "CTH"
		If CTH->CTH_CLVL >= mv_par12 .and. CTH->CTH_CLVL <= mv_par13
			DBADDITEM oTree PROMPT Eval(bPrompt) RESOURCE "BMPTRG" CARGO cEntidadeSld+StrZero(RecNo(),12) + cCampo + " " + cFilAnt + " 2" 
		Endif	
	ENDCASE
Endif                                              

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctbc020Cor   ³ Autor ³ Alexandre Silva       ³ Data ³ 30.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Demonstra os lancamentos correlativos no periodo selecionado  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctbc020CT2(cRotina,oGetCorr)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Demonstrar correlativo                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ParC1 = Cargo do objeto tree                                  ³±±
±±³          ³ ParO1 = Objeto do tipo MSGETDB para atualizacao               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctbc020Cor(cRotina,oGetCorr)

Local cCT2Rotina 	:= ""
Local nCampos

DbSelectArea("TMPCT2COR")
__DbZap()

DbSelectArea("CT2")
DbSetOrder(1)

DbSeek(xFilial() + dToS(mv_par01),.T.)

While xFilial("CT2") = CT2_FILIAL .And. CT2_DATA <= mv_par02 .And. ! Eof()
	cCT2Rotina := Upper(Trim(CT2_ROTINA))
	If (cRotina == "INTEGRA" .And. cCT2Rotina <> "CTBA102"	.And. cCT2Rotina <> "CTBA101") .Or.;
			(cCT2Rotina == cRotina .Or. cRotina == "ALL_LANCAM")
			DbSelectArea("TMPCT2COR")
			DbAppend()
			For nCampos := 1 To FCount()
				Replace &(FieldName(nCampos)) With &("CT2->" + FieldName(nCampos))
			Next		
			DbSelectArea("CT2")
  	EndIf
	DbSkip()
EndDo

DbSelectArea("TMPCT2COR" )

If Eof()
	DbAppend()
EndIf

Eval(oGetCorr:oBrowse:bGotop)
oGetCorr:ForceRefresh()

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtcCorrMnu   ³ Autor ³ Alexandre Silva       ³ Data ³ 30.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pesquisa um lancamento correlativo no arquivo de movimentos   ³±±
±±³          ³ contabil (CT2)                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtcCorrMnu                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³                                                               ³±±
±±³          ³ ParO1 = Objeto do tipo MSGETDB para atualizacao               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtcCorrMnu(oGetCorr)

Local nOpca 	:= 0
Local cDesCorr :=  Rtrim(RetTitle("CT2_SEGOFI"))
Local cDesLote :=  Rtrim(RetTitle("CT2_SBLOTE"))
Local oGetCor  ,cCorr := Spac(TamSx3("CT2_SEGOFI")[1])
Local oGetSub	,cSub  := Spac(TamSx3("CT2_SBLOTE")[1])
Local oDlg		
Local oLinha

DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0067) FROM 9,0 TO 16,30 

	@ 005,015 Say OemToAnsi( cDesCorr ) OF oDlg PIXEL
	@ 015,015 MSGET oGetCor VAR cCorr SIZE 040,08 OF oDlg PIXEL

	@ 005,075 Say OemToAnsi( cDesLote )OF oDlg PIXEL
	@ 015,075 MSGET oGetSub  VAR cSub  SIZE 030,08 OF oDlg PIXEL
	oLinha := TGroup():New(33,1,34,119,'',oDlg,,,.T.)

	DEFINE SBUTTON FROM 039, 060 TYPE 1 ACTION (nOpca:=1,oDlg:End()) ENABLE Of oDlg
	DEFINE SBUTTON FROM 039, 090 TYPE 2 ACTION oDlg:End() 				ENABLE Of oDlg

ACTIVATE MSDIALOG oDlg CENTERED

If nOpca == 1  .And. Select("TMPCT2COR") != 0
	DbSelectArea("TMPCT2COR")
	DbSetOrder(1)       
	If ! DbSeek(xFilial("CT2")+Trim(cCorr+cSub))
		MsgAlert(STR0068)	
		Eval(oGetCorr:oBrowse:bGotop)
	EndIf
	oGetCorr:ForceRefresh()
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ctcMosDoc    ³ Autor ³ Alexandre Silva       ³ Data ³ 30.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Mostra o documento que     que originou o lancamento contabil ³±±
±±³          ³ tento como base o numero correlativo + sub-lote.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctbc020CT2(     )                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Mostra o lancamento contabil a partir do posionameto do arq.  ³±±
±±³          ³ temporario                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ctcMosDoc()

Local aArea			:= GetArea()

Local cChave 		:=  ""
Local oBackoFolder
Private __lCusto	:= .F.
Private __lItem	:= .F.
Private __lCLVL	:= .F.
Private cCadastro := ""
Private cSeqCorr  := ""
Private aTotRdpe  := {{0,0,0,0},{0,0,0,0}}

DbSelectArea("TMPCT2COR")
cChave 	:= CT2_FILIAL+ DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA;
				+CT2_TPSALD+CT2_EMPORI+CT2_FILORI+CT2_MOEDLC

CT2->(dbSetOrder(1))

If CT2->(dbSeek(cChave))
	cSeqCorr := CT2_SEGOFI
	If Trim(CT2_ROTINA)  == "CTBA101"
		oBackoFolder := oFolder
		Ctba101Lan("CT2",CT2->(Recno()),2,CT2_DATA,CT2_LOTE,CT2_SBLOTE,CT2_DOC,0,CT2_LP,"",,,CT2_VALOR)		
	   oFolder 	:= oBackoFolder
	Else
		aAreaOri := GetArea()
		dbSelectArea("CTF")
		dbSetOrder(1)
		If MsSeek(xFilial("CTF")+DTOS(CT2->(CT2_DATA))+CT2->(CT2_LOTE)+CT2->(CT2_SBLOTE)+CT2->(CT2_DOC),.F.)
			CTF_LOCK := Recno()
			RecLock("CTF",.F.)
		EndIf
		RestArea(aAreaOri)
		Ctba102Lan(2,CT2_DATA,CT2_LOTE,CT2_SBLOTE,CT2_DOC,"CT2",CT2->(Recno()),CTF_LOCK,CT2_VALOR)
	EndIf
EndIf

RestArea(aArea)

Return .T. 
