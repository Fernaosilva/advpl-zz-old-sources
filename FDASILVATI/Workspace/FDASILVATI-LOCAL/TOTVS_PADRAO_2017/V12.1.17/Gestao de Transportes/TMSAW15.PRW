#INCLUDE "PROTHEUS.CH"
#INCLUDE 'TMSAW15.CH'

Static lTMSItCt := Iif(FindFunction("TmsUniNeg"),TmsUniNeg(),.F.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSAW15  ³ Autor ³Patricia A. Salomao    ³ Data ³ 26.06.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Politica Comercial                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW15()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW15()

Private cCadastro	:= "Politica Comercial"
Private aRotina	:= MenuDef()

mBrowse(6,1,22,75,"DWE")

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW15Mnt  ³ Autor ³ Patricia A. Salomao ³ Data ³26.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao da Politica Comercial                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW15Mnt(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW15                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW15Mnt( cAlias, nReg, nOpcx )

Local aAreaAnt     := GetArea()
Local aArea        := {}
Local aObjects     := {}
Local aPosObj	    := {}
Local aInfo		    := {}     
Local aSize		    := {}
Local aNoFields    := {"DWF_CODPOL","DWF_TIPFRE","DWF_SERVIC","DWF_CNEGCT"}
Local aYesFields   := {}    
Local aButtons     := {}       
Local aAltGet      := NIL
Local aAltEnc      := NIL
Local bSeekDWF     := { || .T. }
Local nOpca		    := 0
Local nOrdem       := Iif(lTMSItCt,2,1)
Local	nItDWG 		 := 0    
Local	nItDWH 		 := 0 
Local	cItemDWG		 := ''   
Local	cItemDWH		 := ''
Local cSeekDWF     := ''
Local cSeekDWG     := ''
Local cSeekDWH     := ''
Local cCodPas      := ''
Local cAliasQry    := ''
Local cQuery       := ''
Local oDlgEsp
Local oEnchoice

Local cSeek1 := ""

Private oGet
Private aSetKey    := {}                
Private aHeader    := {}
Private aCols      := {}       
Private aTipVal    := {}  //-- aCols de Tipo de Valor p/ Componente    
Private aDescUF    := {}  //-- aCols de Desconto por Estado                    
Private aHeaderDWG := {}  //-- aHeader de Tipo de Valor p/ Componente
Private aHeaderDWH := {}  //-- aHeader de Desconto por Estado                
Private lTMAW15Vis := (nOpcx == 2)
Private aTela[0][0],aGets[0]

Aadd(aSetKey,  { VK_F4 ,   {|| TMAW15TipVal() } } )
Aadd(aButtons, {'COMPTITL',{|| TMAW15TipVal()},STR0002, STR0001})		      

//-- Inicializa Teclas de Atalhos
TmsKeyOn(aSetKey)
		      		                                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Configura as Variaveis de Memoria                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                
RegToMemory("DWE", nOpcx==3) 

If nOpcx == 4 .Or. nOpcx == 5              
   cAliasQry := GetNextAlias()
	cQuery := " SELECT Count(*) Count "
	cQuery += "	  FROM " + RetSqlName("DW5")
	cQuery += "	  WHERE DW5_FILIAL = '" + xFilial("DW5") + "' "
	cQuery += "	    AND DW5_CODPOL = '" + M->DWE_CODPOL  + "' "
	cQuery += "	    AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
			
	If (cAliasQry)->COUNT > 0
	   MsgAlert('Esta Politica Comercial nao podera ser Alterada/Excluida pois esta sendo utilizada em uma Negociacao ... ','ATENCAO')	   
		(cAliasQry)->( DbCloseArea() )
      Return(.F.)
	EndIf																						
	(cAliasQry)->( DbCloseArea() )	
EndIf
                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Armazena os dados para montar o aCols                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTMSItCt
	cSeekDWF := xFilial("DWF") + M->DWE_CODPOL + M->DWE_TIPFRE + M->DWE_CNEGCT + M->DWE_SERVIC
	bSeekDWF := { || DWF->DWF_FILIAL + DWF->DWF_CODPOL + DWF->DWF_TIPFRE + DWE->DWE_CNEGCT + DWF->DWF_SERVIC}
Else
	cSeekDWF := xFilial("DWF") + M->DWE_CODPOL + M->DWE_TIPFRE + M->DWE_SERVIC
	bSeekDWF := { || DWF->DWF_FILIAL + DWF->DWF_CODPOL + DWF->DWF_TIPFRE + DWF->DWF_SERVIC }
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta aHeader e aCols                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TMSFillGetDados(nOpcx, 'DWF', nOrdem, cSeekDWF, bSeekDWF, , aNoFields)
                
If nOpcx <> 3              
	dbSelectArea("DWG")
	dbSetOrder(Iif(lTMSItCt,2,1))
	nItDWG := 0    
	cItemDWG := ''
	If ( lTMSItCt .And. MsSeek(cSeekDWG := xFilial("DWG")+M->DWE_CODPOL+M->DWE_TIPFRE+M->DWE_CNEGCT+M->DWE_SERVIC)) .Or. ;
	   (!lTMSItCt .And. MsSeek(cSeekDWG := xFilial("DWG")+M->DWE_CODPOL+M->DWE_TIPFRE+M->DWE_SERVIC))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem do aHeader                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aArea:= GetArea()
		If Len(aHeaderDWG) == 0
			dbSelectArea("SX3")
			dbSetOrder(1)
			MsSeek("DWG")
			While !EOF() .And. (x3_arquivo == "DWG")
				IF X3USO(x3_usado) .And. cNivel >= x3_nivel .And. Alltrim(x3_campo)$"DWG_ITEM|DWG_VALOR|DWG_DESC|DWG_TAXABE|DWG_VALATE"
					AADD(aHeaderDWG,{ TRIM(x3titulo()), x3_campo, x3_picture,;
					x3_tamanho, x3_decimal, x3_valid,;
					x3_usado, x3_tipo, x3_arquivo,x3_context } )
				EndIf
				dbSkip()
			EndDo
		EndIf
	   RestArea(aArea)     
	   
		If Len(aHeaderDWH) == 0
	  		aArea:= GetArea()
			dbSelectArea("SX3")
			dbSetOrder(1)
			MsSeek("DWH")
			While !EOF() .And. (x3_arquivo == "DWH")
				If X3USO(x3_usado) .And. cNivel >= x3_nivel .And. Alltrim(x3_campo)$"DWH_EST|DWH_DESC|DWH_VALATE"
					AADD(aHeaderDWH,{ TRIM(x3titulo()), x3_campo, x3_picture,;
					x3_tamanho, x3_decimal, x3_valid,;
					x3_usado, x3_tipo, x3_arquivo,x3_context } )
				EndIf
				dbSkip()
			EndDo	  
			RestArea(aArea)
		EndIf	 

	   DWH->(dbSetOrder(Iif(lTMSItCt,2,1)))
	   
	   Do While !DWG->(Eof()) .And. (( lTMSItCt .And. DWG->(DWG_FILIAL+DWG_CODPOL+DWG_TIPFRE+DWG_CNEGCT+DWG_SERVIC) == cSeekDWG) .Or. ;
	   								 (!lTMSItCt .And. DWG->(DWG_FILIAL+DWG_CODPOL+DWG_TIPFRE+DWG_SERVIC) == cSeekDWG))
		   //-- Tipo de Valor por Componente	   
			If cCodPas <> DWG->DWG_CODPAS
				cCodPas	:= DWG->DWG_CODPAS
				AAdd(aTipVal,{cCodPas, DWG->DWG_TIPVAL, {}})
				nItDWG++				
			EndIf                                  
		   //-- Tipo de Valor por Componente	   			
			Do While !DWG->(Eof()) .And. (( lTMSItCt .And. xFilial("DWG")+DWG_CODPOL+DWG_TIPFRE+DWG_CNEGCT+DWG_SERVIC+DWG_CODPAS == cSeekDWG+cCodPas) .Or. ;
										  (!lTMSItCt .And. xFilial("DWG")+DWG_CODPOL+DWG_TIPFRE+DWG_SERVIC+DWG_CODPAS == cSeekDWG+cCodPas))
			   //-- Desconto por Estado 				                                                               
				cSeekDWH:=Iif(lTMSItCt,xFilial('DWH')+DWG->(DWG_CODPOL+DWG_TIPFRE+DWG_CNEGCT+DWG_SERVIC+DWG_CODPAS),;
									   xFilial('DWH')+DWG->(DWG_CODPOL+DWG_TIPFRE+DWG_SERVIC+DWG_CODPAS))
				If DWH->(MsSeek(cSeekDWH+DWG->DWG_ITEM))			
					Do While !DWH->(Eof()) .And. (( lTMSItCt .And. DWH->(DWH_FILIAL+DWH_CODPOL+DWH_TIPFRE+DWH_CNEGCT+DWH_SERVIC+DWH_CODPAS) == cSeekDWH) .Or. ;
												  (!lTMSItCt .And. DWH->(DWH_FILIAL+DWH_CODPOL+DWH_TIPFRE+DWH_SERVIC+DWH_CODPAS) == cSeekDWH))
					   cItemDWG := DWH->DWH_ITEDWG       
						AAdd(aDescUF,{cCodPas,cItemDWG,{}})						   
					   Do While !DWH->(Eof()) .And. DWH->(DWH_FILIAL+DWH_CODPOL+DWH_TIPFRE+DWH_SERVIC+DWH_CODPAS+DWH_ITEDWG) == cSeekDWH+cItemDWG
							AAdd(aDescUF[Len(aDescUF)][3], {DWH->DWH_EST,DWH->DWH_DESC,DWH->DWH_VALATE,.F.} )
							DWH->(DbSkip())					
						EndDo	
					EndDo	
				EndIf				
				aadd(aTipVal[nItDWG][3],{DWG_ITEM,DWG_VALOR,DWG_DESC,DWG_TAXABE,DWG_VALATE,.F.})
				DWG->(dbSkip())
			EndDo    
		EndDo	
	EndIf                
EndIf

If nOpcx == 6
	M->DWE_CODPOL := Space(Len(DWE->DWE_CODPOL))  	
EndIf	
                           
aSize := MsAdvSize()
AAdd( aObjects, { 100, 20, .T., .T. } )
AAdd( aObjects, { 100, 50, .T., .T.} )
aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)         

DEFINE MSDIALOG oDlgEsp TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] OF oMainWnd PIXEL
 	oEnchoice:= MsMGet():New(cAlias, nReg, nOpcx,,,,,aPosObj[1],,3,,,,,,.T. )
	oGet:=MSGetDados ():New(aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4], nOpcx, "TMSAW15LinOk",,,IIf(nOpcx<>2,.T.,.F.),,,,,,,,,oDlgEsp)			
ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{||nOpca:=1,if(Obrigatorio(aGets,aTela) .And. oGet:TudoOk() .And. TMSAW15TOk(nOpcx),oDlgEsp:End(),nOpca := 0)},{||oDlgEsp:End()},, aButtons ) 

If	nOpca == 1 .And. nOpcx != 2
	TMSAW15Grv(nOpcx)
EndIf

TMSKeyOff(aSetKey)                       

RestArea(aAreaAnt)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW15Grv  ³ Autor ³ Patricia A. Salomao  ³ Data ³26.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava a Politica Comercial                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW15Grv(nOpcx)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Opcao Selecionada                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW15                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW15Grv(nOpcx)

Local aAreaAnt  := GetArea()
Local nCnt1     := 0
Local nCnt2     := 0
Local nCnt3     := 0 
Local nCnt4     := 0
Local nCntFor   := 0
Local nY        := 0
Local cSeekDWF  := ''
Local cSeekDWG  := ''
Local cSeekDWH  := ''

Local cSeekDWE2 := Iif(lTMSItCt,xFilial('DWE')+M->DWE_CODPOL+M->DWE_TIPFRE+M->DWE_CNEGCT+M->DWE_SERVIC,;
							   xFilial('DWE')+M->DWE_CODPOL+M->DWE_TIPFRE+M->DWE_SERVIC)
Local cSeekDWF2 := ""
Local cSeekDWG2 := ""
Local cSeekDWH2 := ""
Begin Transaction
   	                    
	If lTMSItCt
		DWG->( dbSetOrder( 2 ) )
		DWH->( dbSetOrder( 2 ) )
		DWF->( dbSetOrder( 2 ) )
		DWE->( dbSetOrder( 2 ) )
	Else
		DWG->( dbSetOrder( 1 ) )
		DWH->( dbSetOrder( 1 ) )
		DWF->( dbSetOrder( 1 ) )
		DWE->( dbSetOrder( 1 ) )
	EndIf

	If nOpcx == 3 .Or. nOpcx == 4 .Or. nOpcx == 6 

      If DWE->(!MsSeek(cSeekDWE2))
     		RecLock("DWE",.T.)
     	Else 
     		RecLock("DWE",.F.)	      	
     	EndIf	
     	      	
		For nCnt1 :=1 TO FCount()
			If "FILIAL"$Field(nCntFor)
				FieldPut(nCnt1,xFilial("DW5"))
			Else
				If Type("M->"+FieldName(nCnt1)) <> "U"
					FieldPut(nCnt1,M->&(FieldName(nCnt1)))
				EndIf
			EndIf
		Next nCnt1     

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o campo MEMO                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MSMM(DWE->DWE_CODOBS,,,M->DWE_OBS,1,,,"DWE","DWE_CODOBS")
		
		DWE->DWE_FILIAL := xFilial("DWE")
		DWE->(MsUnLock())			

		For nCntFor := 1 To Len(aCols)			
			If !GdDeleted(nCntFor) //-- Se a linha nao estiver deletada 
				cSeekDWF2 := Iif(lTMSItCt,xFilial('DWF')+M->DWE_CODPOL+M->DWE_TIPFRE+M->DWE_CNEGCT+M->DWE_SERVIC+GdFieldGet('DWF_CODPAS',nCntFor),;
										  xFilial('DWF')+M->DWE_CODPOL+M->DWE_TIPFRE+M->DWE_SERVIC+GdFieldGet('DWF_CODPAS',nCntFor))
				If DWF->(!MsSeek(cSeekDWF2))
	      			RecLock("DWF",.T.)
		      	Else 
		      		RecLock("DWF",.F.)	      	
	    	  	EndIf	      					
				For nCnt1:= 1 to Len(aHeader)
					If aHeader[nCnt1][10] # "V"
						DWF->(FieldPut(FieldPos(Trim(aHeader[nCnt1][2])),aCols[nCntFor][nCnt1]))
					EndIf         
				Next             
				DWF->DWF_FILIAL := xFilial('DWF')                     
				DWF->DWF_CODPOL := M->DWE_CODPOL
				DWF->DWF_TIPFRE := M->DWE_TIPFRE				
				If lTMSItCt
					DWF->DWF_CNEGCT := M->DWE_CNEGCT
				Endif					
				DWF->DWF_SERVIC := M->DWE_SERVIC								
				DWF->(MsUnLock())								      	
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se foi informado Tipo de Valor para o Componente ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				nCnt1 := Ascan(aTipVal,{|x| x[1] == DWF->DWF_CODPAS})
				If nCnt1 > 0				
					For nCnt2 := 1 to Len(aTipVal[nCnt1][3])
						If !aTipVal[nCnt1][3][nCnt2][Len(aTipVal[nCnt1][3][nCnt2])] //-- Verifica se a linha esta deletada
							cSeekDWG2 := Iif(lTMSItCt,xFilial('DWG')+DWF->DWF_CODPOL+DWF->DWF_TIPFRE+DWF->DWF_CNEGCT+DWF->DWF_SERVIC+DWF->DWF_CODPAS+aTipVal[nCnt1][3][nCnt2][1],;
													  xFilial('DWG')+DWF->DWF_CODPOL+DWF->DWF_TIPFRE+DWF->DWF_SERVIC+DWF->DWF_CODPAS+aTipVal[nCnt1][3][nCnt2][1])
							If DWG->(!MsSeek(cSeekDWG2)) //-- Tipo Frete+Servico+Componente+Item
								RecLock("DWG",.T.)
							Else                 
								RecLock("DWG",.F.)							
							EndIf	
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Atualiza os dados contidos na GetDados                   ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							For nY := 1 to Len(aHeaderDWG)
								If aHeaderDWG[nY][10] # "V"
									DWG->(FieldPut(FieldPos(Trim(aHeaderDWG[nY][2])),aTipVal[nCnt1][3][nCnt2][nY]))
								EndIf
							Next
							DWG->DWG_FILIAL := xFilial('DWG')							
							DWG->DWG_TIPVAL := aTipVal[nCnt1][2] 
							DWG->DWG_CODPOL := DWF->DWF_CODPOL																	
							DWG->DWG_TIPFRE := DWF->DWF_TIPFRE		
							If	lTMSItCt			
								DWG->DWG_CNEGCT := DWF->DWF_CNEGCT				
							EndIf
							DWG->DWG_SERVIC := DWF->DWF_SERVIC							
							DWG->DWG_CODPAS := DWF->DWF_CODPAS
							MsUnlock()                  
							      
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Verifica se foi informado Desconto por Estado para o Item ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
							nCnt3 := Ascan(aDescUF,{|x| x[1]+x[2] == DWG->DWG_CODPAS+DWG->DWG_ITEM})
							If nCnt3 > 0				
								For nCnt4 := 1 to Len(aDescUF[nCnt3][3])
									If !aDescUF[nCnt3][3][nCnt4][Len(aDescUF[nCnt3][3][nCnt4])] //-- Verifica se a linha esta deletada
										cSeekDWH2 := Iif(lTMSItCt,xFilial('DWH')+DWF->DWF_CODPOL+DWF->DWF_TIPFRE+DWF->DWF_CNEGCT+DWF->DWF_SERVIC+DWF->DWF_CODPAS+aDescUF[nCnt3][2]+aDescUF[nCnt3][3][nCnt4][1],;
																  xFilial('DWH')+DWF->DWF_CODPOL+DWF->DWF_TIPFRE+DWF->DWF_SERVIC+DWF->DWF_CODPAS+aDescUF[nCnt3][2]+aDescUF[nCnt3][3][nCnt4][1])
										If DWH->(!MsSeek(cSeekDWH2)) //-- Tipo Frete+Servico+Componente+Item+Estado
											RecLock("DWH",.T.)
										Else                 
											RecLock("DWH",.F.)							
										EndIf	
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Atualiza os dados contidos na GetDados                   ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										For nY := 1 to Len(aHeaderDWH)
											If aHeaderDWH[nY][10] # "V"
												DWH->(FieldPut(FieldPos(Trim(aHeaderDWH[nY][2])),aDescUF[nCnt3][3][nCnt4][nY]))
											EndIf
										Next
										DWH->DWH_FILIAL := xFilial('DWH')	            
										DWH->DWH_CODPOL := DWF->DWF_CODPOL										
										DWH->DWH_TIPFRE := DWF->DWF_TIPFRE							
										DWH->DWH_CNEGCT := DWF->DWF_CNEGCT							
										DWH->DWH_SERVIC := DWF->DWF_SERVIC   
										DWH->DWH_CODPAS := DWF->DWF_CODPAS
										DWH->DWH_ITEDWG := DWG->DWG_ITEM																												
										MsUnlock()                  							      
									Else
										cSeekDWH2 := Iif(lTMSItCt,xFilial('DWH')+DWG->(DWG_CODPOL+DWG_TIPFRE+DWG_CNEGCT+DWG_SERVIC+DWG_CODPAS+DWG_ITEM)+aDescUF[nCnt3][3][nCnt4][1],;
																  xFilial('DWH')+DWG->(DWG_CODPOL+DWG_TIPFRE+DWG_SERVIC+DWG_CODPAS+DWG_ITEM)+aDescUF[nCnt3][3][nCnt4][1])
									   	If DWH->(MsSeek(cSeekDWH2))
									   		RecLock('DWH',.F.)
											DWH->(dbDelete())
											DWH->(MsUnLock())
									   	EndIf
									EndIf
								Next
							EndIf
						Else
							cSeekDWG2 := Iif(lTMSItCt,xFilial('DWG')+DWF->DWF_CODPOL+DWF->DWF_TIPFRE+DWF->DWF_CNEGCT+DWF->DWF_SERVIC+DWF->DWF_CODPAS,;
													  xFilial('DWG')+DWF->DWF_CODPOL+DWF->DWF_TIPFRE+DWF->DWF_SERVIC+DWF->DWF_CODPAS)
							If DWG->(MsSeek(cSeekDWG2)) //-- Tipo Frete+Servico+Componente+Item
								//-- Desconto por Estado
								cSeekDWH2 := Iif(lTMSItCt,xFilial('DWH')+DWG->(DWG_CODPOL+DWG_TIPFRE+DWG_CNEGCT+DWG_SERVIC+DWG_CODPAS+DWG_ITEM),;
														  xFilial('DWH')+DWG->(DWG_CODPOL+DWG_TIPFRE+DWG_SERVIC+DWG_CODPAS+DWG_ITEM))
								If DWH->(!MsSeek(cSeekDWH := cSeekDWH2 ))
								   Do While !DWH->(Eof()) .And. (( lTMSItCt .And. DWH->(DWH_FILIAL+DWH_CODPOL+DWH_TIPFRE+DWH_CNEGCT+DWH_SERVIC+DWH_CODPAS+DWH_ITEDWG) == cSeekDWH) .Or. ;
																 (!lTMSItCt .And. DWH->(DWH_FILIAL+DWH_CODPOL+DWH_TIPFRE+DWH_SERVIC+DWH_CODPAS+DWH_ITEDWG) == cSeekDWH))
										RecLock("DWH",.F.)					   
										DWH->(dbDelete())
										DWH->(MsUnLock())
										DWH->(dbSkip())
									EndDo	
								EndIf	
								RecLock("DWG",.F.)							
								DWG->(dbDelete())
								DWG->(MsUnLock())
							EndIf								
						EndIf
					Next					
			 	EndIf					
			Else			
				cSeekDWF2 := Iif(lTMSItCt,xFilial('DWF')+M->DWE_CODPOL+M->DWE_TIPFRE+M->DWE_CNEGCT+M->DWE_SERVIC+GdFieldGet('DWF_CODPAS',nCntFor),;
										  xFilial('DWF')+M->DWE_CODPOL+M->DWE_TIPFRE+M->DWE_SERVIC+GdFieldGet('DWF_CODPAS',nCntFor))
				If DWF->(MsSeek(cSeekDWF2))
					cSeekDWG2 := Iif(lTMSItCt,xFilial("DWG") + M->DWE_CODPOL + M->DWE_TIPFRE + M->DWE_CNEGCT + M->DWE_SERVIC + DWF->DWF_CODPAS,;
											  xFilial("DWG") + M->DWE_CODPOL + M->DWE_TIPFRE + M->DWE_SERVIC + DWF->DWF_CODPAS)
		   			If DWG->( MsSeek( cSeekDWG := cSeekDWG2 ) )
		   				Do While !DWG->(Eof()) .And. (( lTMSItCt .And. DWG->(DWG_FILIAL+DWG->DWG_CODPOL+DWG_TIPFRE+DWG_CNEGCT+DWG_SERVIC+DWG_CODPAS) == cSeekDWG) .Or. ;
		   											  (!lTMSItCt .And. DWG->(DWG_FILIAL+DWG->DWG_CODPOL+DWG_TIPFRE+DWG_SERVIC+DWG_CODPAS) == cSeekDWG))
							//-- Desconto por Estado
							cSeekDWH2 := Iif(lTMSItCt,xFilial('DWH')+DWG->(DWG_CODPOL+DWG_TIPFRE+DWG_CNEGCT+DWG_SERVIC+DWG_CODPAS+DWG_ITEM),;
													  xFilial('DWH')+DWG->(DWG_CODPOL+DWG_TIPFRE+DWG_SERVIC+DWG_CODPAS+DWG_ITEM))
							If DWH->(MsSeek(cSeekDWH := cSeekDWH2 ))
							   Do While !DWH->(Eof()) .And. (( lTMSItCt .And. DWH->(DWH_FILIAL+DWH_CODPOL+DWH_TIPFRE+DWH_CNEGCT+DWH_SERVIC+DWH_CODPAS+DWH_ITEDWG) == cSeekDWH) .Or. ;
							   								 (!lTMSItCt .And. DWH->(DWH_FILIAL+DWH_CODPOL+DWH_TIPFRE+DWH_SERVIC+DWH_CODPAS+DWH_ITEDWG) == cSeekDWH))
									RecLock("DWH",.F.)
									DWH->(dbDelete())
									DWH->(MsUnLock())
									DWH->(dbSkip())
								EndDo	
							EndIf			   			
				      		RecLock('DWG',.F.)
				      		DWG->(dbDelete())
							DWG->(MsUnLock())   						      					   			
							DWG->(dbSkip())
						EndDo
					EndIf
					RecLock("DWF", .F.)
					DWF->(DbDelete())
					DWF->(MsUnLock())
				EndIf
			EndIf
		Next nCntFor
		
   ElseIf nOpcx == 5  //-- Excluir  
   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorna a Politica Comercial                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				     				
		cSeekDWE2 := Iif(lTMSItCt,xFilial('DWE') + M->DWE_CODPOL + M->DWE_TIPFRE + M->DWE_CNEGCT + M->DWE_SERVIC,;
								  xFilial('DWE') + M->DWE_CODPOL + M->DWE_TIPFRE + M->DWE_SERVIC)
		If DWE->(MsSeek(cSeekDWE2))
	      	RecLock('DWE',.F.)
	      	DWE->(dbDelete())
			DWE->(MsUnLock())   						      	
		EndIf     
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorna os Itens da Politica Comercial                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				     				
		cSeekDWF2 := Iif(lTMSItCt,xFilial("DWF") + M->DWE_CODPOL + M->DWE_TIPFRE + M->DWE_CNEGCT + M->DWE_SERVIC,;
								  xFilial("DWF") + M->DWE_CODPOL + M->DWE_TIPFRE + M->DWE_SERVIC)
		If DWF->( MsSeek( cSeekDWF := cSeekDWF2 ) )
			Do While !DWF->(Eof()) .And. (( lTMSItCt .And. DWF->(DWF_FILIAL+DWF_CODPOL+DWF_TIPFRE+DWF_CNEGCT+DWF_SERVIC) == cSeekDWF) .Or. ;
										  (!lTMSItCt .And. DWF->(DWF_FILIAL+DWF_CODPOL+DWF_TIPFRE+DWF_SERVIC) == cSeekDWF))
				cSeekDWG2 := Iif(lTMSItCt,xFilial("DWG") + M->DWE_CODPOL + M->DWE_TIPFRE + M->DWE_CNEGCT + M->DWE_SERVIC + DWF->DWF_CODPAS,;
										  xFilial("DWG") + M->DWE_CODPOL + M->DWE_TIPFRE + M->DWE_SERVIC + DWF->DWF_CODPAS)
				If DWG->( MsSeek( cSeekDWG := cSeekDWG2 ) )
		   			Do While !DWG->(Eof()) .And. (( lTMSItCt .And. DWG->(DWG_FILIAL+DWG_CODPOL+DWG_TIPFRE+DWG_CNEGCT+DWG_SERVIC+DWG_CODPAS) == cSeekDWG) .Or. ;
		   										  (!lTMSItCt .And. DWG->(DWG_FILIAL+DWG_CODPOL+DWG_TIPFRE+DWG_SERVIC+DWG_CODPAS) == cSeekDWG))
						//-- Desconto por Estado
						cSeekDWH2 := Iif(lTMSItCt,xFilial('DWH')+DWG->(DWG_CODPOL+DWG_TIPFRE+DWG_CNEGCT+DWG_SERVIC+DWG_CODPAS+DWG_ITEM),;
												  xFilial('DWH')+DWG->(DWG_CODPOL+DWG_TIPFRE+DWG_SERVIC+DWG_CODPAS+DWG_ITEM))
						If DWH->(MsSeek(cSeekDWH := cSeekDWH2 ))
						   Do While !DWH->(Eof()) .And. (( lTMSItCt. And. DWH->(DWH_FILIAL+DWH_CODPOL+DWH_TIPFRE+DWH_CNEGCT+DWH_SERVIC+DWH_CODPAS+DWH_ITEDWG) == cSeekDWH) .Or. ;
						   								 (!lTMSItCt. And. DWH->(DWH_FILIAL+DWH_CODPOL+DWH_TIPFRE+DWH_SERVIC+DWH_CODPAS+DWH_ITEDWG) == cSeekDWH))
								RecLock("DWH",.F.)					   
								DWH->(dbDelete())
								DWH->(MsUnLock())
								DWH->(dbSkip())
							EndDo	
						EndIf		   			
				      	RecLock('DWG',.F.)
				      	DWG->(dbDelete())
						DWG->(MsUnLock())   						      					   			
						DWG->(DbSkip())						
		   			EndDo
		   		EndIf	
				RecLock("DWF", .F.)
				DWF->(DbDelete())
				DWF->(MsUnLock())   						
				DWF->(DbSkip())
			EndDo	
		EndIf		
   EndIf   
   
End Transaction

RestArea(aAreaAnt)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW15LinOK ³ Autor ³Patricia A. Salomao    ³ Data ³26.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consistencia da Linha digitada.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW15LinOK()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW15                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW15LinOK()
Local lRet    := .T.

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW15TOk   ³ Autor ³Patricia A. Salomao    ³ Data ³26.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consistencia da Tela (TudoOk)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW15TOk()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Opcao Selecionada                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW15                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW15TOk(nOpcx)
Local lRet    := .T.
Local nCntFor := 0                       

Local cSeekDWE2 := ""

If nOpcx == 3 .Or. nOpcx == 6
	DWE->(dbSetOrder(Iif(lTMSItCt,2,1)))
	cSeekDWE2 := Iif(lTMSItCt,xFilial('DWE')+M->DWE_CODPOL+M->DWE_TIPFRE+M->DWE_CNEGCT+M->DWE_SERVIC,;
							  xFilial('DWE')+M->DWE_CODPOL+M->DWE_TIPFRE+M->DWE_SERVIC)
	If DWE->(MsSeek(xFilial('DWE')+cSeekDWE2))
		MsgAlert("Esta Politica Comercial ja foi cadastrada !!!", "ATENCAO")
		Return .F.
	EndIf
EndIf		

//-- Analisa se os campos obrigatorios da GetDados foram informados.
For nCntFor := 1 to Len(aCols)
	If !( lRet := oGet:ChkObrigat( nCntFor ) )
		Exit
	Endif
Next

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMAW15TipVal ³ Autor ³Patricia A. Salomao    ³ Data ³26.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tipo de Valor por componente                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMAW15TipVal()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW15                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMAW15TipVal()

Local cCodPas     := GdFieldGet('DWF_CODPAS',n)
Local cDescPas    := GdFieldGet('DWF_DESCRI',n)
Local nPosTipVal  := IIf(Type("aTipVal") == "A", Ascan(aTipVal,{|x| x[1] == cCodPas}), 0)
Local nOpt1       := 1
Local nY          := 0
Local nOpc		   := 0                                              
Local aButtons    := {}
Local aValor      := {}
Local aCbox       := RetSx3Box( Posicione('SX3', 2, 'DWG_TIPVAL', 'X3CBox()' ),,, Len(DWG->DWG_TIPVAL) )
Local cCombo      := ''                        
Local cTipVal     := ''
Local oDlgEsp
Local oCbx	 
Private oGetDados	

If GdDeleted(n)
	Return ( .T. )
EndIf

If Empty(cCodPas)
   MsgAlert('Informe o Componente ...', 'ATENCAO')
	Return ( .F. )
EndIf

If GdFieldGet('DWF_DESC',n) == '0' //-- Desconto : Nao Utiliza
   MsgAlert('Este Componente esta configurado para nao utilizar desconto ...', 'ATENCAO')
	Return ( .F. )
EndIf

//-- Finaliza Teclas de Atalhos
TmsKeyOff(aSetKey)
                                         
AAdd(aButtons,{ "PRECO"    , {||TMSAW15Dsc(cCodPas)} ,STR0004, STR0003 } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva as variaveis utilizadas na GetDados Anterior.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                               
SaveInter()

//-- Finaliza Teclas de Atalhos
TmsKeyOff(aSetKey)

n       := 1
aCols	  := {}
aHeader := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aHeaderDWG) == 0
	dbSelectArea("SX3")
	dbSetOrder(1)
	MsSeek("DWG")
	While !EOF() .And. (x3_arquivo == "DWG")
		IF X3USO(x3_usado) .And. cNivel >= x3_nivel .And. Alltrim(x3_campo)$"DWG_ITEM|DWG_VALOR|DWG_DESC|DWG_TAXABE|DWG_VALATE"
			AADD(aHeader,{ TRIM(x3titulo()), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal, x3_valid,;
			x3_usado, x3_tipo, x3_arquivo,x3_context } )
		EndIf
		dbSkip()
	EndDo
	aHeaderDWG := Aclone(aHeader)
Else
	aHeader := Aclone(aHeaderDWG)
EndIf

If nPosTipVal > 0
	aCols	:= aClone(aTipVal[nPosTipVal][3])
	nOpt1 := Val(aTipVal[nPosTipVal][2])
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a montagem de uma linha em branco no aCols.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aCols,Array(Len(aHeaderDWG)+1))
	For ny := 1 to Len(aHeaderDWG)
		aCols[1][ny] := CriaVar(aHeaderDWG[nY][2])
		aCols[1][Len(aHeaderDWG)+1] := .F.
	Next ny
	aEval(aCols, {|x| x[GdFieldPos('DWG_ITEM')]:= StrZero(1, Len(DWG->DWG_ITEM)) })
EndIf

For nY:= 1 To Len(aCbox) 
	AADD(aValor, aCbox[ny][1])
Next
                       
If nOpt1 == 1
	cCombo := aValor[1] //-- Medio de Faturamento
Else                  
	cCombo := aValor[2] //-- R$/KG
EndIf	

DEFINE MSDIALOG oDlgEsp FROM 120 ,104 TO 350,590 TITLE 'Tipo de Valor' Of oMainWnd PIXEL 

	oGetDados := MSGetDados():New(45,2,115,240,IIF(lTMAW15Vis,2,3),'AW015TpVLOk()','AllWaysTrue',"+DWG_ITEM",.T.,,,,100,,,,If(lTMAW15Vis,"AlwaysFalse",NIL))
	@ 6  ,116 SAY '' Of oDlgEsp PIXEL SIZE 26 ,9
	@ 16 ,003 SAY "Componente " + ": " Of oDlgEsp PIXEL SIZE 56 ,9 
	@ 16 ,040 SAY cDescPas Of oDlgEsp PIXEL SIZE 50 ,9

	@ 28 ,003 SAY "Tipo de Valor " + ": " Of oDlgEsp PIXEL SIZE 56 ,9 
	@ 28 ,040 COMBOBOX oCBX VAR cCombo ITEMS aValor  SIZE 120,44  PIXEL ON CHANGE ( nOpt1:=oCbx:nAt ) OF oDlgEsp 
	oCbx:nAt:=nOpt1 	
ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{||IIF(oGetDados:TudoOk() .And. AW015TpVTOk() ,(nOpc:=1,oDlgEsp:End()),(nOpc:=0))},{||oDlgEsp:End()},, aButtons )  

If nOpc == 1 .And. !lTMAW15Vis         
   cTipVal := IIf(nOpt1==1,'1','2') //-- Tipo de Valor
	If nPosTipVal > 0          
		aTipVal[nPosTipVal][2]	:= cTipVal
		aTipVal[nPosTipVal][3]	:= aClone(aCols)         
	Else
		AAdd(aTipVal,{cCodpas,cTipVal,AClone(aCols)})
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura as variaveis utilizadas na GetDados Anterior. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                               
RestInter()

//-- Inicializa Teclas de Atalhos
TmsKeyOn(aSetKey)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AW015TpVLOk  ³ Autor ³Patricia A. Salomao    ³ Data ³26.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consistencia da Linha Digitada                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AW015TpVLOk()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW15                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AW015TpVLOk()
Local lRet    := .T.

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AW015TpVTOk  ³ Autor ³Patricia A. Salomao    ³ Data ³26.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consistencia da Tela (TudoOk)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AW015TpVTOk()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW15                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AW015TpVTOk()
Local lRet    := .T.
Local nCntFor := 0                       

//-- Analisa se os campos obrigatorios da GetDados foram informados.
For nCntFor := 1 to Len(aCols)
	If !GdDeleted(nCntFor) .And. !( lRet := oGetDados:ChkObrigat( nCntFor ) )
		Exit
	Endif
Next

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW15Dsc   ³ Autor ³Patricia A. Salomao    ³ Data ³26.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Desconto por Estado                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW15Dsc()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Codigo do Componente                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW15                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function  TMSAW15Dsc(cCodPas)

Local nValor     := GdFieldGet('DWG_VALOR',n)
Local cItem      := GdFieldGet('DWG_ITEM',n)
Local nPosDscIt  := IIf(Type("aDescUF") == "A", Ascan(aDescUF,{|x| x[1]+x[2] == cCodPas+cItem}), 0)
Local nY         := 0
Local nOpc		  := 0                                              
Local oDlgEsp
Local oGetDados

If Empty(nValor)
   MsgAlert('Informe o Valor ...', 'ATENCAO')
	Return ( .F. )
EndIf
                                         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva as variaveis utilizadas na GetDados Anterior.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                               
SaveInter()

//-- Finaliza Teclas de Atalhos
TmsKeyOff(aSetKey)

n       := 1
aCols	  := {}
aHeader := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aHeaderDWH) == 0
	dbSelectArea("SX3")
	dbSetOrder(1)
	MsSeek("DWH")
	While !EOF() .And. (x3_arquivo == "DWH")
		If X3USO(x3_usado) .And. cNivel >= x3_nivel .And. Alltrim(x3_campo)$"DWH_EST|DWH_DESC|DWH_VALATE"
			AADD(aHeader,{ TRIM(x3titulo()), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal, x3_valid,;
			x3_usado, x3_tipo, x3_arquivo,x3_context } )
		EndIf
		dbSkip()
	EndDo
	aHeaderDWH := Aclone(aHeader)
Else
	aHeader := Aclone(aHeaderDWH)
EndIf

If nPosDscIt > 0
	aCols	:= aClone(aDescUF[nPosDscIt][3])
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a montagem de uma linha em branco no aCols.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aCols,Array(Len(aHeaderDWH)+1))
	For ny := 1 to Len(aHeaderDWH)
		aCols[1][ny] := CriaVar(aHeaderDWH[nY][2])
		aCols[1][Len(aHeaderDWH)+1] := .F.
	Next ny
EndIf
                        
DEFINE MSDIALOG oDlgEsp FROM 120 ,104 TO 330,590 TITLE 'Desconto por Estado' Of oMainWnd PIXEL 

	oGetDados := MSGetDados():New(30,2,105,240,IIF(lTMAW15Vis,2,3),'TMAW15DscLOk()','AllWaysTrue',,If(lTMAW15Vis,.F.,.T.),,,,100,,,,If(lTMAW15Vis,"AlwaysFalse",NIL))
	@ 6  ,116 SAY '' Of oDlgEsp PIXEL SIZE 26 ,9
	@ 16 ,003 SAY "Valor " + ": "  Of oDlgEsp PIXEL SIZE 56 ,9 
	@ 16 ,040 SAY TRANSFORM(nValor, PesqPict('DWG','DWG_VALOR')) Of oDlgEsp PIXEL SIZE 50 ,9
	
ACTIVATE MSDIALOG oDlgEsp CENTERED ON INIT EnchoiceBar(oDlgEsp,{||IIF(oGetDados:TudoOk(),(nOpc:=1,oDlgEsp:End()),(nOpc:=0))},{||oDlgEsp:End()} )  

If nOpc == 1 .And. !lTMAW15Vis         
	If nPosDscIt > 0          
		aDescUF[nPosDscIt][1] := cCodPas
		aDescUF[nPosDscIt][2] := cItem   	
		aDescUF[nPosDscIt][3] := aClone(aCols)         
	Else
		AAdd(aDescUF,{cCodPas,cItem,AClone(aCols)})
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura as variaveis utilizadas na GetDados Anterior. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                               
RestInter()

//-- Inicializa Teclas de Atalhos
TmsKeyOn(aSetKey)

Return .T.
                                                                                                 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMAW15DscLOk ³ Autor ³Patricia A. Salomao    ³ Data ³26.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida os campos                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMAW15DscLOk()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW15                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMAW15DscLOk()
Local lRet    := .T.

//-- Analisa se os campos obrigatorios da GetDados foram informados.
If !GDdeleted(n) .And. (lRet:=MaCheckCols(aHeader,aCols,n))
	If  Inclui
		//-- Analisa se ha itens duplicados na GetDados.
		lRet := GDCheckKey( { "DWH_EST" }, 4 )
	EndIf	
EndIf

Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW15Vld   ³ Autor ³Patricia A. Salomao    ³ Data ³26.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida os campos                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW15Vld()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW15                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW15Vld()
Local lRet   := .T.
Local cCampo := ReadVar()                                  
                                      
If cCampo $ 'M->DWE_SERVIC'
	lRet := ExistCpo('DC5',,1)
	If lRet
		lRet := ExistChav('DWE',M->DWE_CODPOL+M->DWE_TIPFRE+Iif(lTMSItCt,M->DWE_CNEGCT,"")+M->DWE_SERVIC)
		If lRet
			DC5->(dbSetOrder(1))
			If DC5->(MsSeek(xFilial('DC5')+M->DWE_SERVIC)) .And. DC5->DC5_CATSER <> StrZero(1,Len(DC5->DC5_CATSER))
				MsgAlert("Servico Invalido. Selecione um servico de categoria 'Negociacao'", 'ATENCAO')
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf
      
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW15Cop   ³ Autor ³Patricia A. Salomao    ³ Data ³06.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Copia da Politica Comercial                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW15Cop()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±      
±±³Retorno   ³ Logico                                                        ³±±      
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±      
±±³ Uso      ³ TMSAW15                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW15Cop(cAlias, nReg, nOpcx)
                                                                                                      
TMSAW15Mnt( cAlias, nReg, nOpcx )

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()
     
Private aRotina	:= { {"Pesquisar" ,"AxPesqui"		,0,1,0,.F.},; 
							  {"Visualizar","TMSAW15Mnt"	,0,2,0,NIL},;  
							  {"Incluir"   ,"TMSAW15Mnt"	,0,3,0,NIL},;  
							  {"Alterar"   ,"TMSAW15Mnt"	,0,4,0,NIL},;
							  {"Excluir"   ,"TMSAW15Mnt"	,0,5,0,NIL},;
  							  {"Copiar"    ,"TMSAW15Cop"	,0,6,0,NIL} }


If ExistBlock("TMW15MNU")
	ExecBlock("TMW15MNU",.F.,.F.)
EndIf

Return(aRotina)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW15Whe   ³ Autor ³Valdemar Roberto       ³ Data ³26.01.2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Muda o When dos Campos                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW15Whe()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±      
±±³Retorno   ³ Logico                                                        ³±±      
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±      
±±³ Uso      ³ TMSAW15                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW15Whe(cCampo)
Local lRet := .T.

DEFAULT cCampo := ReadVar()

If cCampo $ 'M->DWE_CNEGCT'
	If !lTMSItCt
		lRet := .F.
	EndIf
EndIf

Return lRet
