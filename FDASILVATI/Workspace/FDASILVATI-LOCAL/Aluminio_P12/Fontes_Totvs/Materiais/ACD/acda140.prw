#INCLUDE "acda140.ch" 
#Include "Protheus.ch"
#Include "Folder.ch"
#Include "font.ch"
#Include "colors.ch"    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACDA010  ³ Autor ³                       ³ Data ³ 27/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de produto/Complemento unificado                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template function ACDA140()
Return ACDA140()

Function ACDA140()
Private lCopia := .f.
Private aRotina := { {STR0001  	,"AxPesqui"	, 0 , 1},;    	//"Pequisar"
                      {STR0002	,"ACDA140MN"	, 0 , 2},; 	//"Visualizar"
                      {STR0003	,"ACDA140MN"	, 0 , 3},; 	//"Incluir"
                      {STR0004	,"ACDA140MN"	, 0 , 4},; 	//"Alterar"
                      {STR0005	,"ACDA140MN"	, 0 , 5},; 	//"Excluir"
					  {STR0009  ,"ACDA140CO"	, 0 , 3}} 	//"Copiar"

Private cCadastro := STR0006 //"Atualizacao de Produto/Complemento"
Private nUsado:=0,lTab := .F.

CBChkTemplate()
dbSelectArea("SB1")
dbSetOrder(1)        
mBrowse( 6, 1,22,75,"SB1",,,,)
Return                                          

Function ACDA140CO(cAlias1,nReg,nOpcx)       
	lCopia := .t.
	ACDA140MN(cAlias1,nReg,nOpcx)
	lCopia := .f.
Return  

Function ACDA140MN(cAlias1,nReg,nOpcx)
Local cAlias:= Alias()
Local nRecno:= Recno()
Local nOrdem:= IndexOrd()
Local nControl	:= 0, nOk:=0
Local aPages:= {}, aTitles:= {}, aVar:={}
Local oDlgFolder, ni
Local cPrimeiro:=""
Local i,cCampo,bCampo := {|nCPO| Field(nCPO) }
Local aPosFolder:= {}
Local aPosEnch := {}                                  
Local nBottom

Private lMontaSB5 := .t.
Private oFolder
Private nOpcao := nOpcx
Private lOk:=.F.                       
//enchoice
Private aSvAtela := {{},{},{}}
Private aSvAGets := {{},{},{}}
Private aTela :={}  
Private aGets :={}  
Private oEnc01
Private oEnc02
Private bOk := {|| A010TudoOk()  }
Private nOpcA          
Private nOpcaoSB5 

If Type("LCOPIA") #"L"
	Private lCopia := .f.
EndIf

Aadd(aTitles,OemtoAnsi(STR0007))  //"Produto"
Aadd(aPages,STR0007) //"Produto"
nControl++

nBottom := Int(TranslateBottom(.F.,20))   

	If nBottom <=28
		nBottom := 28                
	ElseIf nBottom == 34 .or. nBottom ==35	
		nBottom := 34
	ElseIf nBottom >= 45
		nBottom := 45         
	Else
		nBottom := 34	
	EndIf	
	
SETAPILHA()   
     
	If nOpcao == 3 .and. ! lCopia
	   dbSelectArea("SB1")       
		FOR i := 1 TO FCount()
			cCampo := EVAL(bCampo,i)
			lInit := .f.
			If ExistIni(cCampo)
				lInit := .t.
				M->&(cCampo) := InitPad(SX3->X3_RELACAO)
				If ValType(M->&(cCampo)) = "C"
					M->&(cCampo) := PADR(M->&(cCampo),SX3->X3_TAMANHO)
				EndIf
				If M->&(cCampo) == NIL
					lInit := .f.
				EndIf
			EndIf
			If !lInit
				M->&(cCampo) := FieldGet(i)
				If ValType(M->&(cCampo)) = "C"
					M->&(cCampo) := SPACE(LEN(M->&(cCampo)))	
				ElseIf ValType(M->&(cCampo)) = "N"
					M->&(cCampo) := 0
				ElseIf ValType(M->&(cCampo)) = "D"
					M->&(cCampo) := CtoD("  /  /  ")
				ElseIf ValType(M->&(cCampo)) = "L"
					M->&(cCampo) := .F.
				EndIf
			EndIf
		Next i
		dbSelectArea("SB5")       
		FOR i := 1 TO FCount()
			cCampo := EVAL(bCampo,i)
			lInit := .f.
			If ExistIni(cCampo)
				lInit := .t.
				M->&(cCampo) := InitPad(SX3->X3_RELACAO)
				If ValType(M->&(cCampo)) = "C"
					M->&(cCampo) := PADR(M->&(cCampo),SX3->X3_TAMANHO)
				EndIf
				If M->&(cCampo) == NIL
					lInit := .f.
				EndIf
			EndIf
			If !lInit
				M->&(cCampo) := FieldGet(i)
				If ValType(M->&(cCampo)) = "C"
					M->&(cCampo) := SPACE(LEN(M->&(cCampo)))	
				ElseIf ValType(M->&(cCampo)) = "N"
					M->&(cCampo) := 0
				ElseIf ValType(M->&(cCampo)) = "D"
					M->&(cCampo) := CtoD("  /  /  ")
				ElseIf ValType(M->&(cCampo)) = "L"
					M->&(cCampo) := .F.
				EndIf
			EndIf
		Next i
	Else
		dbSelectArea("SB1")       
		RegToMemory('SB1')
		If SB5->(DBSeek(xFilial()+SB1->B1_COD))  
			nOpcaoSB5 := nOpcao
			RegToMemory('SB5')
		Else                  
		   If Str(nOpcao,1) $ "2,5"
		      //nao monta a segunda enchoice
		      lMontaSB5:= .f.
		   EndIf
		   nOpcaoSB5 := 3		
			dbSelectArea("SB5")       
			FOR i := 1 TO FCount()
				cCampo := EVAL(bCampo,i)
				lInit := .f.
				If ExistIni(cCampo)
					lInit := .t.
					M->&(cCampo) := InitPad(SX3->X3_RELACAO)
					If ValType(M->&(cCampo)) = "C"
						M->&(cCampo) := PADR(M->&(cCampo),SX3->X3_TAMANHO)
					EndIf
					If M->&(cCampo) == NIL
						lInit := .f.
					EndIf
				EndIf
				If !lInit
					M->&(cCampo) := FieldGet(i)
					If ValType(M->&(cCampo)) = "C"
						M->&(cCampo) := SPACE(LEN(M->&(cCampo)))	
					ElseIf ValType(M->&(cCampo)) = "N"
						M->&(cCampo) := 0
					ElseIf ValType(M->&(cCampo)) = "D"
						M->&(cCampo) := CtoD("  /  /  ")
					ElseIf ValType(M->&(cCampo)) = "L"
						M->&(cCampo) := .F.
					EndIf
				EndIf
			Next i                 
			M->B5_COD  := M->B1_COD
		   M->B5_CEME := Padr(M->B1_DESC	,len(M->B5_CEME))
		EndIf 
	EndIF		
	
	If lCopia
      M->B1_COD  := Space(Tamsx3("B1_COD")[1])                 
      M->B1_DESC := Space(len(M->B1_DESC))		
		M->B5_COD  := Space(Tamsx3("B1_COD")[1])                              
      M->B5_CEME := Space(len(M->B5_CEME))		
      nOpcao   :=3
      nOpcaoSB5:= 3
	EndIf		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta aba de complemento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lMontaSB5       
		Aadd(aTitles,OemtoAnsi(STR0008))  //"Complemento"
		Aadd(aPages,STR0008) //"Complemento"
		nControl++
	EndIf

	DEFINE MSDIALOG oDlgFolder TITLE cCadastro FROM 9,0 TO nBottom,80 OF oMainWnd
		aPosFolder := {13,0,317,263}
		If nBottom == 28
		   aPosEnch   := {0,0,120,316}	
		ElseIf nBottom == 34	            
			aPosEnch   := {0,0,167,316}		
		ElseIf nBottom == 45
			aPosEnch   := {0,0,249,316}
		Else                          
			aPosEnch   := {0,0,167,316}	
		EndIf		
		oFolder := TFolder():New(aPosFolder[1],aPosFolder[2],aTitles,aPages,oDlgFolder,,,,.t.,.F.,aPosFolder[3],aPosFolder[4],)
		oFolder:bSetOption := {|nAtu| Al_MudaEnc(nAtu,oFolder:nOption)} 
		oFolder:Align      :=CONTROL_ALIGN_ALLCLIENT
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Enchoice 01							                 		³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
		dbSelectArea("SB1")       
		aTela := {}
		aGets := {}
		Zero()
		oEnc01:= MsMGet():New("SB1" ,nReg ,nOpcao,,,,,aPosEnch,,,,,,oFolder:aDialogs[1],,,.f.,"aSvATela[1]")
		oEnc01:oBox:bGotFocus   := {|| AL_EntraEnc(1,"SB1")}
		oEnc01:oBox:bLostFocus  := {|| AL_SaiEnc(1)}
		aSvATela[1] := aClone(aTela)
		aSvAGets[1] := aClone(aGets)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Enchoice 02		                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lMontaSB5
			dbSelectArea("SB5")       
			aTela := {}
			aGets := {}
			oEnc02:=MsMGet():New("SB5",nReg,nOpcao,,,,,aPosEnch,,,,,,oFolder:aDialogs[2],,,.F.,"aSvATela[2]") 
			oEnc02:oBox:bGotFocus   := {|| AL_EntraEnc(2,"SB5")}
			oEnc02:oBox:bLostFocus  := {|| AL_SaiEnc(2)}
			aSvATela[2] := aClone(aTela)
			aSvAGets[2] := aClone(aGets)
		EndIf

	ACTIVATE DIALOG oDlgFolder ON INIT ( EnchoiceBar(oDlgFolder,;
																 {|| nOpca := 1,If(If(Str(nOpcao,1)$"15",.t.,Obrigatorio(aSvAGets[1],aSvATela[1]) .and. Obrigatorio(aSvAGets[2],aSvATela[2])).and. Eval(bOk) .and. Al_Grava(),;
																                 oDlgFolder:End(),;
																                 (nOpca:=3,.f.)) },;
																 {|| nOpca:= 3 ,oDlgFolder:End()}),;
                                   	  AL_InicioEnc())
	SETAPILHA()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura Arquivos								     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)
dbSetOrder(nOrdem)
dbGoTo(nRecNo) 
Return

Static Function al_Grava()
Local nX
Local cCampo,bCampo := {|x| Field(x) }  
Local aproduto:={}
Local aComplemento:={}
Local nOrde
Private lMsHelpAuto := .t.
Private lMsErroAuto := .f.

If nOpcA == 1 .and. Str(nOpcao,1) $ "345" 
	Begin Transaction                            
		lMsErroAuto := .F.
		aProduto:={}    
		SX3->(DBSetOrder(2))                                 
		For nX:= 1 to SB1->(FCount())
		   cCampo := SB1->(FieldName(nX))
			SX3->(DbSeek(cCampo))
			If X3USO(SX3->X3_USADO)		   
				aadd(aProduto,{SB1->(FieldName(nX)),M->&(cCampo),nil})		
			EndIf	
		Next
		MSExecAuto({|x,y| Mata010(x,y)},aProduto,nOpcao) 
		If lMsErroAuto
		   DisarmTransaction()
		   break
		EndIf
		If nOpcao # 5
			aComplemento:={}                                     
			For nX:= 1 to SB5->(FCount())
				cCampo := SB5->(EVAL(bCampo,nX))
				SX3->(DBSetOrder(2)) 
				SX3->(DbSeek(cCampo))
				If X3USO(SX3->X3_USADO)		   
					aadd(aComplemento,{SB5->(FieldName(nX)),M->&(cCampo),nil})		
				EndIf					
			Next        
			MSExecAuto({|x,y| Mata180(x,y)},aComplemento,nOpcaoSB5) 
			If lMsErroAuto
			   DisarmTransaction()
			   break
			EndIf
		EndIf
	End Transaction
	If lMsErroAuto
	   mostraerro() // tela
	   Return .f.
	Endif
EndIF
Return .t.

Static Function Al_MudaEnc(nAtu,nOption)
If Empty(M->B5_COD) 
	M->B5_COD  := M->B1_COD
EndIf
If Empty(M->B5_CEME)                                    
   M->B5_CEME := Padr(M->B1_DESC	,len(M->B5_CEME))
EndIf                       
If nOption == 1 .AND. lMontaSB5
	oEnc02:Refresh()
EndIf
Return .t.

Static Function AL_InicioEnc()        
aTela := aClone(aSvATela[1])
aGets := aClone(aSvAGets[1])
dbSelectArea("SB1")
Return .T.

Static Function AL_EntraEnc(nE,cAlias)
aTela := AClone(aSvAtela[nE])
aGets := AClone(aSvaGets[nE])
dbSelectArea(cAlias)
Return  

Static Function Al_Saienc(nE)
aSvATela[nE]	:= aClone(aTela)
aSvAGets[nE]   	:= aClone(aGets)
return


