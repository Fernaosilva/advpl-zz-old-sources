#include "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA587 ³ Autor ³ Daher		          ³ Data ³ 29.01.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ RDA X Pacotes                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Advanced Protheus                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA587
LOCAL aAliasItem:= {}
LOCAL aChavCab  := {}
LOCAL aCondItem := {}
LOCAL aKeyItem  := {}
LOCAL aBotao	:= {}
LOCAL aBox 		:= {}
LOCAL nI		:= 1                          
LOCAL aOrdens	:= {}
PRIVATE aCols   := {}
PRIVATE aHeader := {}

PL586CarCr()

aBox := RetSx3Box( X3CBox(Posicione('SX3' , 2 ,"BR8_TPPROC",'X3_CBOX')),,,1)

For nI := 1 to Len(aBox)

	If !Empty(aBox[nI][1]) .and. aBox[nI][2] <> '6'

		aBotao := {}
		If aBox[nI][2] == '0' .And. FindFunction("PLSNEGCOM") 
			AaDd(aBotao,{ "NCO",{|| PLSNEGCOM(' ',M->BLY_CPADOC,M->BLY_CODOPC,'1',dDataBase,,,.F.,M->BLZ_CODRDA,,,PLSINTPAD(),"BLY") },"Composição do procedimento","Negar Comp" } )
	    EndIf

		aadd(aAliasItem,{"BLY",aBox[nI][3],,,,aClone(aBotao)})
		
		aadd(aKeyItem,"BLZ->(BLZ_CODINT+BLZ_CODRDA+BLZ_CODPAD+BLZ_CODPRO)+'"+aBox[nI][2]+"'")
		aadd(aCondItem,"BLY->(BLY_CODINT+BLY_CODRDA+BLY_CODPAD+BLY_CODPRO+BLY_TIPO)")
		aadd(aChavCab,{ {"BLY_CODINT","M->BLZ_CODINT"},{"BLY_CODRDA","M->BLZ_CODRDA"},{"BLY_CODPAD","M->BLZ_CODPAD"},{"BLY_CODPRO","M->BLZ_CODPRO"},{"BLY_TIPO","'"+aBox[nI][2]+"'" } } )
		aadd(aOrdens,1)
	EndIf
	
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Monta mestre detail
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
PlsCabItem("BLZ","R.D.A X Pacotes",aAliasItem,aOrdens,aKeyItem,aCondItem,aChavCab)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Pl587Vali³ Autor ³ Daher		          ³ Data ³ 29.01.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pacotes                                              	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Advanced Protheus                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Pl587Valid()
LOCAL lRet 		:= .T.
LOCAL nJ   		:= 1
LOCAL nI        := 1
LOCAL nX			:= 1         
LOCAL cReadVar  := alltrim(ReadVar())
LOCAL cChave	:= ""
LOCAL aFirst	:= {.T.,.T.,.T.,.T.,.T.,.T.,.T.,.T.,.T.}

If cReadVar == "M->BLY_PRINCI"
		cChave := M->(BLY_CPADOC+BLY_CODOPC)
		For nJ := 1 to Len(aObjGd)
			For nI := 1 to Len(aObjGd[nJ]:aCols)
				If aObjGd[nJ]:aCols[nI][aObjGd[nJ]:FieldPos("BLY_ATIVO")]  == '1' .And. aObjGd[nJ]:aCols[nI][aObjGd[nJ]:FieldPos("BLY_PRINCI")] == '1' .And. aObjGd[nJ]:aCols[nI][aObjGd[nJ]:FieldPos("BLY_CPADOC")]+aObjGd[nJ]:aCols[nI][aObjGd[nJ]:FieldPos("BLY_CODOPC")] <> cChave .And. M->BLY_PRINCI == '1'

					lRet := .F.
					Exit
					
				EndIf
			Next 
		Next
		If !lRet
			Help("",1,"PLSA586001")
		EndIf
EndIf

If cReadVar == "M->BLZ_CODPAD"
	lRet := BLZ->(ExistChav("BLZ",M->(BLZ_CODINT+BLZ_CODRDA+BLZ_CODPAD+BLZ_CODPRO),1))
EndIf                        

If cReadVar == "M->BLY_VIGATE"
	lRet := Empty(M->BLY_VIGATE) .or. M->BLY_VIGATE >= M->BLY_VIGDE
	If !lRet
		Help("",1,"PLSA586002")
	EndIf
EndIf                        

If cReadVar == "M->BLY_VIGDE"
	lRet := (Empty(M->BLY_VIGDE) .and. !Empty(M->BLY_VIGATE)) .or. M->BLY_VIGATE >= M->BLY_VIGDE .or. (!Empty(M->BLY_VIGDE) .and. Empty(M->BLY_VIGATE))
	If !lRet
		Help("",1,"PLSA586002")
	EndIf
EndIf                        

If cReadVar == "M->BLZ_CODPRO" 
	BLD->(DbSetOrder(1))//BLD_FILIAL, BLD_CODINT, BLD_CODPAD, BLD_CODPRO
	If !BLD->(MsSeek( xFilial("BLD") + M->BLZ_CODINT+M->BLZ_CODPAD+M->BLZ_CODPRO ) )
		Aviso( OemtoAnsi("Procedimento Invalido"), OemtoAnsi("Nao existe no cadastro de procedimento x pacote este procedimento! ") , { "Ok" }, 2 ) 
		Return lRet:= .F. 
	Endif

	lRet := BLZ->(ExistChav("BLZ",M->(BLZ_CODINT+BLZ_CODRDA+BLZ_CODPAD+BLZ_CODPRO),1))
	If lRet
		BLE->(DbSetOrder(1))
		If BLE->(MsSeek(xFilial("BLE")+M->BLZ_CODINT+M->BLZ_CODPAD+M->BLZ_CODPRO))
			For nJ := 1 to Len(aObjGd)
				//aObjGd[nJ]:aCols := {}
				For nX := 1 TO Len(aObjGd[nJ]:aCols)
					aObjGd[nJ]:aCols[nX,Len(aObjGd[nJ]:aCols[nX])] := .T.
				Next nX             
				aObjGd[nJ]:AddBlank()                           
			Next     
			While !BLE->(Eof()) .and. xFilial("BLE")+M->BLZ_CODINT+M->BLZ_CODPAD+M->BLZ_CODPRO == BLE->(BLE_FILIAL+BLE_CODINT+BLE_CODPAD+BLE_CODPRO)
		    	If Val(BLE->BLE_TIPO) < 6
		    		nJ := Val(BLE->BLE_TIPO) + 1
		    	Else
		    		nJ := Val(BLE->BLE_TIPO) 
		    	Endif
		    	If !aFirst[nJ]
		    		aObjGd[nJ]:AddBlank()                           
		        Else
		        	aFirst[nJ] := .F.
		        Endif               
		        
			    For nI:=1 to Len(aObjGd[nJ]:aHeader)
		     		cCampo := aObjGd[nJ]:aHeader[nI][2]
		     		
		     		If BLE->( FieldPos( StrTran(cCampo,'BLY','BLE') ) ) == 0 .And. cCampo <> "BLY_DESOPC"
		     			Loop
		     		EndIf
		     		
			     	If cCampo == "BLY_DESOPC"
			     		aObjGd[nJ]:FieldPut(cCampo, Posicione("BR8",1,xFilial("BR8")+BLE->BLE_CPADOC+BLE->BLE_CODOPC,"BR8_DESCRI") , Len(aObjGd[nJ]:aCols))              
			     	Else     
			     		aObjGd[nJ]:FieldPut(cCampo , &('BLE->'+StrTran(cCampo,'BLY','BLE'))  , Len(aObjGd[nJ]:aCols))              
					Endif
				Next
				BLE->( DbSkip() )
			Enddo
			For nJ := 1 to Len(aObjGd)                              
				aObjGd[nJ]:Refresh(aObjGd[nJ])
			Next
		Else
			For nJ := 1 to Len(aObjGd)                 
				aObjGd[nJ]:aCols := {}                             
				aObjGd[nJ]:AddBlank()                           
		  		aObjGd[nJ]:SetPos(Len(aObjGd[nJ]:aCols))
		  		aObjGd[nJ]:ForceRefresh(aObjGd[nJ])
			Next 
		Endif
	Endif
Endif

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSWHENTPD ³ Autor ³ Totvs                ³ Data ³ 10.02.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ When do Codigo Tabela Padrao                            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Advanced Protheus                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSWHENTPD()
Local cCodPad     := GetNewPar("MV_PLSTBPD","")
Local dDatAnalise := dDataBase
Local dDatPro     := dDataBase
Local cCodInt     := "" 
Local cEspec      := ""
Local cCodLoc     := ""
Local cOpeOri     := ""
Local cCabecAux   := ""
Local cCabec      := ""
Local aDadUsr	  := PLSGETUSR()
Local cReadVar    := alltrim(ReadVar()) 
Local cCodProduto :=""
Local cTipPre	  :=""
Local lReembolso  := .F.

If Empty(cCodPad) 
	// Verifico qual a variavel de cabecalho
	If cReadVar == "M->BLZ_CODPAD" .Or. cReadVar == "M->BLY_CPADOC"
		cCabecAux 	:= "BLY"
		cCabec 		:= "BLY"
	Endif
	
	If !Empty(cCabec)
		If &(cCabecAux+"->(FieldPos('"+cCabecAux+"_CODOPE'))") > 0
			cCodInt	:= &("M->"+cCabec+"_CODOPE")
		EndIf 
		If Empty(cCodInt) .And. &(cCabecAux+"->(FieldPos('"+cCabecAux+"_CODINT'))") > 0
			cCodInt	:= &("M->"+cCabec+"_CODINT")
		EndIf		
		If &(cCabecAux+"->(FieldPos('"+cCabecAux+"_CODRDA'))") > 0
			cCodRDA	:= &("M->"+cCabec+"_CODRDA")    
		EndIf
		            
		cOpeOri	:= Iif(Len(aDadUsr)>=45,aDadUsr[45],"")
		If Empty(cOpeOri)
			cOpeOri := cCodInt
		Endif
				
		lReembolso	:= Iif(cCabecAux == "B44", .T., .F.)
		
		// Verifico a tabela
		aRetTab := PLSRETTAB("","",dDatAnalise, cCodInt, cCodRDA, cEspec	, "", cCodLoc, dDatPro,;
								"1", cOpeOri, cCodProduto, "1", "1", aDadUsr, cTipPre, "", "",lReembolso)
					   			 
		If ValType(aRetTab) == "A" .And. aRetTab[1]
			DbSelectArea("BF8")
			BF8->(DbSetOrder(3))
			If BF8->(MsSeek(xFilial("BF8")+aRetTab[3])) 
				// Atualiza o codigo da tabela
				cCodPad := BF8->BF8_CODPAD
			EndIf
		EndIf
	EndIf
EndIf

Return cCodPad
