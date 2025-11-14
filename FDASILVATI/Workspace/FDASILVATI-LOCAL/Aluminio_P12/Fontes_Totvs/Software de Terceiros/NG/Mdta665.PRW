#INCLUDE "Mdta665.ch"
#Include "Protheus.ch"
#define _nVERSAO 17
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDTA665  ³ Autor ³ Thiago Olis Machado   ³ Data ³ 03/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Cadastro de Candidatos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTA665

Local lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 						  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)
Private lUPDMDT89 := .F. 
Private cLIMDTPS,aNgButton:={}
Private aRotina    := MenuDef()

lUPDMDT89 := NGCADICBASE("TNS_TIPPAR","D","TNS",.F.) //Verifica se o UPDATE UPDMDT89 foi executado.
Aadd(aNgButton,{"responsa" ,{|| MDT665PA()},STR0040,STR0041})  //"Adicionar participantes para reunião"//"Adicionar"
Aadd(aNgButton,{"particip" ,{|| fAddPartic()},STR0048,STR0049})//"Adicionar todos participantes do mandato."##"Todos Partic."

If lSigaMdtps
	
	Private cCadastro := OemtoAnsi(STR0009)  //"Clientes"
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	
	mBrowse( 6, 1,22,75,"SA1")
Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define o cabecalho da tela de atualizacoes                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PRIVATE aCHKDEL := {}, bNGGRAVA := {|| MDT665GRAV()}
	cCadastro := OemtoAnsi(STR0007) //"Agenda CIPA"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³aCHKDEL array que verifica a INTEGRIDADE REFERENCIAL na exclu-³
	//³s„o do registro.                                              ³
	//³                                                              ³
	//³1 - Chave de pesquisa                                         ³
	//³2 - Alias de pesquisa                                         ³
	//³3 - ordem de pesquisa                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//aCHKDEL := { {'TNR->TNR_MANDAT + DTOS(TNR->TNR_DTREUN) + TNR->TNR_HRREUN'    , "TNS", 1}} 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcaO de BRoWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("TNR")
	DbSetorder(1)
	mBrowse( 6, 1,22,75,"TNR")
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve variaveis armazenadas (NGRIGHTCLICK) 						  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)

Return .T. 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT665GRAV ³ Autor ³ Anônimo                 ³ Data ³ ?        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Function MDT665GRAV(nOpcx)
Local cOldAlias := Alias()
Local lRet := .t.
Local lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )
Local aWFReun := {}
Local cEmailPart := "", cNomePar := ""

If nOpcx == 3
	If lSigaMdtps
		If !EXISTCHAV("TNR",cCliMdtps+M->TNR_MANDAT+DTOS(M->TNR_DTREUN)+M->TNR_HRREUN,2)
			lRet := .f.
		Else
			dbSelectArea("TNN")
			dbSetOrder(1)
			If dbSeek(xFilial("TNN")+cCliMdtps+M->TNR_MANDAT)
				If M->TNR_DTREUN < TNN->TNN_DTINIC .or. M->TNR_DTREUN > TNN->TNN_DTTERM
					MsgInfo(STR0020 + Chr(13) + Chr(10) + ; //"A Data da Reunião não está no período do Mandato da CIPA."
							STR0021 + DtoC(TNN->TNN_DTINIC) + STR0022 + DtoC(TNN->TNN_DTTERM) ) //"Período Mandato da CIPA: " //" a "
					lRet := .f.
				Endif
			Endif
		Endif
	Else
		If !EXISTCHAV("TNR",M->TNR_MANDAT+DTOS(M->TNR_DTREUN)+M->TNR_HRREUN,1)
			lRet := .f.
		Else
			dbSelectArea("TNN")
			dbSetOrder(1)
			If dbSeek(xFilial("TNN")+M->TNR_MANDAT)
				If M->TNR_DTREUN < TNN->TNN_DTINIC .or. M->TNR_DTREUN > TNN->TNN_DTTERM
					MsgInfo(STR0020 + Chr(13) + Chr(10) + ; //"A Data da Reunião não está no período do Mandato da CIPA."
							STR0021 + DtoC(TNN->TNN_DTINIC) + STR0022 + DtoC(TNN->TNN_DTTERM) ) //"Período Mandato da CIPA: " //" a "
					lRet := .f.
				Endif
			Endif
		Endif
	Endif
EndIf
If nOpcx == 5   
	If Empty(TNR->TNR_DTREAL) .And. ( Empty(TNR->TNR_HRREAL) .Or. Alltrim(TNR->TNR_HRREAL) == ":" )
	   	dbSelectArea("TNS")
		dbSetOrder(1)
		If dbSeek(xFilial("TNS")+TNR->TNR_MANDAT)		
			While !Eof() .and. xFilial("TNS")+TNS->TNS_MANDAT == xFilial("TNR")+TNR->TNR_MANDAT
		    	dbSelectArea("SRA")                                                                
		    	dbSetOrder(1)
		    	If dbSeek(xFilial("SRA")+TNS->TNS_MAT) .And. AliasInDic("PE0")
		    		If !Empty(SRA->RA_EMAIL) 
		    			cEmailPart	:= SRA->RA_EMAIL
			    		cNomePar	:= SRA->RA_NOME  
		    			dbSelectArea("PE0")
		    			dbSetOrder(3)                        
		    			If dbSeek(xFilial("PE0")+SRA->RA_CC)
			    			dbSelectArea("SRA")                                                                
					    	dbSetOrder(1)                    
					    	If dbSeek(xFilial("SRA")+PE0->PE0_RESP) 
			    				cEmailGest := SRA->RA_EMAIL
			    			EndIf	
		    			EndIf
						aAdd(aWFReun,{ TNR->TNR_DTREUN, TNR->TNR_HRREUN, TNR->TNR_DURACA, If(TNR->TNR_TIPREU=="1","1=Ordinaria","2=Extraordinaria"), TNR->TNR_ASSUNT, TNR->TNR_LOCAL, cEmailPart, cNomePar, 3, cEmailGest })
					EndIf
				EndIf	
				dbSelectArea("TNS")
				RecLock("TNS",.F.)          											
				DbDelete()
				MsUnLock("TNS")
				dbSkip()
			End									
		EndIf
	Else
		MsgStop(STR0045,STR0012) //"Essa reunião não poderá ser excluída, pois já foi realizada."##"Atenção"
		Return .F.
	EndIf	  
	If ExistBlock("MDTA6652") 
		ExecBlock("MDTA6652",.F.,.F.,{.F.,,,aWFReun})		
	EndIf
EndIf
If !Empty(cOldAlias)
	dbSelectArea(cOldAlias)
Endif        

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MD665PA  ³ Autor ³ Thiago Olis Machado   ³ Data ³ 03/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Cadastro de Candidatos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MD665PA
          
Local lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )
Local cFilOld := cFilAnt

PRIVATE cCadastro := OemtoAnsi(STR0006) //"Participantes"
PRIVATE aCHKDEL := {}, bNGGRAVA
Private bChgLiNG, lCpoTNS := .f.
Private nIndTNS
Private cFilA665 := cFilAnt   

cOldAlias := Alias()
aVARNAO := {}
aCHOICE := {}

If lUPDMDT89
	NGSX3ORDER("TNS_TIPPAR","TNS","TNS_MANDAT")
	NGSX3ORDER("TNS_FILMAT","TNS","TNS_TIPPAR")
	NGSX3ORDER("TNS_MAT","TNS","TNS_FILMAT")
	NGSX3ORDER("TNS_NOMPAR","TNS","TNS_NOME")
Endif 

If lSigaMdtps
	dbSelectArea("SX3")
	dbSetOrder(1)
	dbSeek("TNR")
	While !Eof() .and. SX3->X3_ARQUIVO == "TNR" 
	    If SX3->X3_CAMPO != "TNR_CLIENT" .AND. SX3->X3_CAMPO != "TNR_LOJA" .AND. SX3->X3_CAMPO != "TNR_FILIAL"
	    	AADD(aCHOICE, SX3->X3_CAMPO)
		Endif
		dbSkip()
	End	

	DbSelectArea("TNS")
	DbSetOrder(3)  //TNS_FILIAL+TNS_CLIENT+TNS_LOJA+TNS_MANDAT+DTOS(TNS_DTREUN)+TNS_HRREUN+TNS_MAT
	aGETNAO := { {"TNS_MANDAT" , "M->TNR_MANDAT"},;
	             {"TNS_DTREUN" , "M->TNR_DTREUN"},;
	             {"TNS_HRREUN" , "M->TNR_HRREUN"},;
	             {"TNS_CLIENT" , "SA1->A1_COD"  },;
	             {"TNS_LOJA"   , "SA1->A1_LOJA"} }
	
	cGETWHILE := "TNS_FILIAL == xFilial('TNS') .and. TNS_MANDAT == M->TNR_MANDAT .AND. TNS_DTREUN == M->TNR_DTREUN .AND. TNS_HRREUN == M->TNR_HRREUN .AND. TNS_CLIENT+TNS_LOJA == cCliMdtps"
	cGETMAKE  := "TNR->TNR_CLIENT + TNR->TNR_LOJA + TNR->TNR_MANDAT + DtoS(TNR->TNR_DTREUN) + TNR->TNR_HRREUN" 
	cGETKEY   := "TNR->TNR_CLIENT + TNR->TNR_LOJA + TNR->TNR_MANDAT + DtoS(TNR->TNR_DTREUN) + TNR->TNR_HRREUN + M->TNS_MAT"
	cGETALIAS := "TNS"
	cTUDOOK   := "MDT665TOK()"
	cLINOK    := "D665CHK(.t.) .and. PutFileInEof( 'TNS' )"//"AllwaysTrue()"   
   lCpoTNS := NGCADICBASE("TNS_FILMAT","A","TNS",.F.)
	nIndTNS := NGRETORDEM("TNS","TNS_FILIAL+TNS_CLIENT+TNS_LOJA+TNS_MANDAT+DTOS(TNS_DTREUN)+TNS_HRREUN+TNS_FILMAT+TNS_MAT",.t.)
	If lCpoTNS .and. nIndTNS > 0
		cGETKEY  := "TNR->TNR_CLIENT + TNR->TNR_LOJA + TNR->TNR_MANDAT + DtoS(TNR->TNR_DTREUN) + TNR->TNR_HRREUN + M->TNS_FILMAT + M->TNS_MAT"
		bChgLiNG := {|| fMDT665CHG() }
		
		nITP2 := NGRETORDEM("TNS","TNS_FILIAL+TNS_CLIENT+TNS_LOJA+TNS_MANDAT+DTOS(TNS_DTREUN)+TNS_HRREUN+TNS_TIPPAR+TNS_FILMAT+TNS_MAT+TNS_NOMPAR",.T.)
		If nITP2 > 0
			nIndTNS := nITP2
			cGETKEY := "TNR->TNR_CLIENT + TNR->TNR_LOJA + TNR->TNR_MANDAT + DtoS(TNR->TNR_DTREUN) + TNR->TNR_HRREUN + M->TNS_TIPPAR + M->TNS_FILMAT + M->TNS_MAT + M->TNS_NOMPAR"
		Endif
	Endif  
	DbSelectArea("TNS")
	DbSetOrder(If(lCpoTNS .and. nIndTNS > 0,nIndTNS,1))

Else

	aGETNAO := { {"TNS_MANDAT" , "M->TNR_MANDAT"},;
	             {"TNS_DTREUN" , "M->TNR_DTREUN"},;
	             {"TNS_HRREUN" , "M->TNR_HRREUN"}} 
	
	cGETWHILE := "TNS_FILIAL == xFilial('TNS') .and. TNS_MANDAT == M->TNR_MANDAT .AND. TNS_DTREUN == M->TNR_DTREUN .AND. TNS_HRREUN == M->TNR_HRREUN" 
	cGETMAKE  := "TNR->TNR_MANDAT + DtoS(TNR->TNR_DTREUN) + TNR->TNR_HRREUN" 
	cGETKEY   := "TNR->TNR_MANDAT + DtoS(TNR->TNR_DTREUN) + TNR->TNR_HRREUN + M->TNS_MAT"
	cGETALIAS := "TNS"
	cTUDOOK   := "MDT665TOK()"
	cLINOK    := "D665CHK(.t.) .and. PutFileInEof( 'TNS' )"        

	lCpoTNS := NGCADICBASE("TNS_FILMAT","A","TNS",.F.)
	nIndTNS := NGRETORDEM("TNS","TNS_FILIAL+TNS_MANDAT+DTOS(TNS_DTREUN)+TNS_HRREUN+TNS_FILMAT+TNS_MAT",.t.)
	If lCpoTNS .and. nIndTNS > 0
		cGETKEY  := "TNR->TNR_MANDAT + DtoS(TNR->TNR_DTREUN) + TNR->TNR_HRREUN + M->TNS_FILMAT + M->TNS_MAT"
		bChgLiNG := {|| fMDT665CHG() }
		
		nITP2 := NGRETORDEM("TNS","TNS_FILIAL+TNS_MANDAT+DTOS(TNS_DTREUN)+TNS_HRREUN+TNS_TIPPAR+TNS_FILMAT+TNS_MAT+TNS_NOMPAR",.T.)
		If nITP2 > 0
			nIndTNS := nITP2
			cGETKEY := "TNR->TNR_MANDAT + DtoS(TNR->TNR_DTREUN) + TNR->TNR_HRREUN + M->TNS_TIPPAR + M->TNS_FILMAT + M->TNS_MAT + M->TNS_NOMPAR"
		Endif
	Endif

	DbSelectArea("TNS")
	DbSetOrder(If(lCpoTNS .and. nIndTNS > 0,nIndTNS,1))

Endif

M->TNS_MANDAT := TNR->TNR_MANDAT

nRet := NGCAD02("TNR",Recno(),4) 

cFilAnt := cFilOld
Return .T.      

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³D655CHK   ³ Autor ³ Thiago Olis Machado   ³ Data ³ 03/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consiste a existencia de outro codigo na GetDados          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function D665CHK(lChamLOK)
Local xx := 0, npos, lRET := .T.
Local nX, nPos1, nPos2, nPOS3, nPOS4, lNomLOK
Local cCodMat, cNomePar
Default lChamLOK := .f.

nPOS  := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_MAT"})
nPOS1 := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_FILMAT"})   
nPOS2 := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_NOMPAR"}) 
nPOS3 := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_TIPPAR"})
nPOS4 := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_PRESEN"})


cCodMat := If(lChamLOK,aCOLS[n][nPOS],M->TNS_MAT) 

If lChamLOK
	cCodMat := If(lChamLOK,aCOLS[n][nPOS],aCOLS[n][nPOS])//M->TNS_MAT)
	If lCpoTNS .and. nIndTNS > 0
		If Empty(cCodMat) .And. !lUPDMDT89
			ShowHelpDlg(STR0012,	{STR0023},2,{STR0029},1) //Título // Descrição // Lin. Descrição // Solução // Lin. Solução ##"Campo obrigatório não preenchido."##"Informar a matrícula do participante."
			Return .f.                                                       									
	Endif
	If nPOS > 0
		For nX := 1 to Len(aCOLS)
			If nX <> n .and. !aCOLS[nX][Len(aCOLS[nX])] .and. !aCOLS[n][Len(aCOLS[n])] .and. aCOLS[nX][nPOS] == cCodMat .and. aCOLS[nX][nPOS1] == aCOLS[n][nPOS1] .And. !Empty(cCodMat)
				xx := xx + 1
			Endif
		Next
	Endif
Else
	If nPOS > 0
		For nX := 1 to Len(aCOLS)
			If nX <> n .and. !aCOLS[nX][Len(aCOLS[nX])] .and. !aCOLS[n][Len(aCOLS[n])] .and. aCOLS[nX][nPOS] == cCodMat .And. !Empty(cCodMat)
				xx := xx + 1
			Endif
		Next
	Endif
Endif
If lUPDMDT89
	If nPOS2 > 0  
		cNomePar:= aCOLS[n][nPOS2]
		For nX := 1 to Len(aCOLS) 
			If nX <> n .and. !aCOLS[nX][Len(aCOLS[nX])] .and. !aCOLS[n][Len(aCOLS[n])] .and. aCOLS[nX][nPOS2] == cNomePar .And. aCols[nx][nPos3] == "2" .And. aCols[n][nPos3] == "2"
				xx := xx + 1
			Endif
		Next
	Endif 
		If !aCOLS[n][Len(aCOLS[n])]                                            			                           
			If Empty(aCOLS[n][nPOS3])
					ShowHelpDlg(STR0012,	{STR0023},2,{STR0027},1) //Título // Descrição // Lin. Descrição // Solução // Lin. Solução ##"Campo obrigatório não preenchido."##"Informar tipo do participante."
					Return .f.			
			ElseIf Empty(cCodMat) .And. (aCOLS[n][nPOS3]) == "1"
					ShowHelpDlg(STR0012,	{STR0023},2,{STR0029},1) //Título // Descrição // Lin. Descrição // Solução // Lin. Solução ##"Campo obrigatório não preenchido."##"Informar a matrícula do participante."
					Return .f.                                                       									
			ElseIf Empty(cNomePar) .And. aCOLS[n][nPOS3] == "2"
					 ShowHelpDlg(STR0012,	{STR0023},2,{STR0026},1) //Título // Descrição // Lin. Descrição // Solução // Lin. Solução ##"Campo obrigatório não preenchido."
						Return .f.   
			ElseIf (aCOLS[n][nPOS3]) == "1" .And. Empty(aCOLS[n][nPOS1])
					 ShowHelpDlg(STR0012,	{STR0023},2,{STR0046},1) //Título // Descrição // Lin. Descrição // Solução // Lin. Solução ##"Campo obrigatório não preenchido."##"Informar a filial do participante."
						Return .f.						 
			Endif 
		Endif   	
	Endif  
Endif

If xx > 0
	Help(" ",1,"JAEXISTINF")
	lRet := .f.
ElseIf lChamLOK
	cFilAnt := cFilA665
Endif

Return lRET

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT665AG  ³ Autor ³ Andre Perez Alvarez   ³ Data ³ 22/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Browse das agendas.                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT665AG()

Local aArea	:= GetArea()
Local oldROTINA := aCLONE(aROTINA)
Local oldCad := cCadastro
Local lPyme := Iif(Type("__lPyme") <> "U",__lPyme,.F.)
cCliMdtPs := SA1->A1_COD+SA1->A1_LOJA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Banc0s de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina := MenuDef( .F. )               	     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro := OemtoAnsi(STR0007) //"Agenda CIPA"
PRIVATE aCHKDEL := {}, bNGGRAVA := {|| MDT665GRAV()}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³aCHKDEL array que verifica a INTEGRIDADE REFERENCIAL na exclu-³
//³s„o do registro.                                              ³
//³                                                              ³
//³1 - Chave de pesquisa                                         ³
//³2 - Alias de pesquisa                                         ³
//³3 - ordem de pesquisa                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//aCHKDEL := { {'cCliMdtps + TNR->TNR_MANDAT + DTOS(TNR->TNR_DTREUN) + TNR->TNR_HRREUN', "TNS", 3}} 

aCHOICE := {}

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("TNR")
While !Eof() .and. SX3->X3_ARQUIVO == "TNR"
    If SX3->X3_CAMPO != "TNR_CLIENT" .AND. SX3->X3_CAMPO != "TNR_LOJA" .AND. SX3->X3_CAMPO != "TNR_FILIAL" .AND. SX3->X3_CAMPO != "TNR_DOCTO"
    	AADD(aCHOICE, SX3->X3_CAMPO)
	Endif
	dbSkip()
End	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcaO de BRoWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TNR")
Set Filter To TNR->(TNR_CLIENT+TNR_LOJA) == cCliMdtps
DbSetorder(1)
mBrowse( 6, 1,22,75,"TNR")

DbSelectArea("TNR")
Set Filter To 

aROTINA := aCLONE(oldROTINA)
RestArea(aArea)
cCadastro := oldCad

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT665INC ³ Autor ³André E. Perez Álvarez ³ Data ³ 26/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inclui, altera e exclui Agendas de Reuniao.                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

Function MDT665INC(cAlias,nRecno,nOpcx) 

Local aArea := GetArea()
Local nX := 0 		// Contador do For  
Local cReunExc := "", nTeste := 0 
Local aWFReun := {}

If ( TNR->(FieldPos("TNR_DOCTO")) > 0 ) .AND. ( TNR->(FieldPos("TNR_DOCFIL")) > 0 )
	Private aNgButton := {}
	Aadd(aNgButton,{"PARAMETROS" ,{||MDT665QDO()},STR0010,STR0011}) //"Relacionar documento" #  "Rel.Doc."             
EndIf

// Adiciona botoes em aNgButton
If ExistBlock("MDTA6651")
	aBtn:=ExecBlock("MDTA6651",.F.,.F.)
	If Valtype(aBtn) == "A"
		For nX := 1 To Len(aBtn)
			If Len( aBtn[nX] ) == 4		// Pra garantir que tenha icone, funcao a chamar,e as duas strings
				Aadd(aNgButton, aBtn[nX])
			EndIf
		Next nX
	EndIf
EndIf	

bNGGRAVA := {|| MDT665GRAV(nOpcx)}

NGCAD01(cAlias,nRecno,nOpcX) 

If nOpcx != 3
	RestArea(aArea)
EndIf
	
Return     
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MDT665QDO ³ Autor ³ Andre E. Perez Alvarez³ Data ³ 17/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a tela de visualizacao ou relacionamento do documento |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function MDT665QDO()

Local oDlgQdo,oRadio
Local nRadio := 1,nOpc := 1
Local lRet := .T.,lGrava

Define MsDialog oDlgQdo From 03.5,6 To 150,320 Title STR0010 Pixel  //"Atencao"
Define FONT oBold NAME "Courier New" SIZE 0, -13 BOLD
@ 0, 0 BITMAP oBmp RESNAME "PROJETOAP" oF oDlgQdo SIZE 35,250 NOBORDER WHEN .F. PIXEL

@ 05,040 Say OemToAnsi(STR0013) Size 117,7 Of oDlgQdo Pixel Font oBold  //"O que deseja fazer ?" 

@ 20,048 Radio oRadio Var nRadio Items STR0014,STR0015,STR0016 3d Size 105,10 Of oDlgQdo Pixel //"Relacionar um documento"#"Visualizar documento relacionado"#"Apagar documento relacionado" 

Define sButton From 055,090 Type 1 Enable Of oDlgQdo Action (lGrava := .T.,oDlgQdo:End())
Define sButton From 055,120 Type 2 Enable Of oDlgQdo Action (lGrava := .F.,oDlgQdo:End())

Activate MsDialog oDlgQdo Centered 

If !lGrava
   lRet := .F.
Else
   If nRadio == 1
   	  If !MDT665RQDO()
   	  	 lRet := .F.
   	  EndIf
   ElseIf nRadio == 2
   	  If !MDT665VQDO()
   	  	 lRet := .F.
   	  EndIf
   Else
      M->TNR_DOCTO  := " "
      M->TNR_DOCFIL := " " 
   EndIf	  
EndIf

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MDT665RQDO|Autor  ³ Andre E. Perez Alvarez³ Data ³ 17/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relaciona uma agenda aum documento QDO                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function MDT665RQDO()       

Local lRet := .F.

lRet := ConPad1( , , , "QDH",,,.f.)

If lRet
   M->TNR_DOCTO  := QDH->QDH_DOCTO
   M->TNR_DOCFIL := QDH->QDH_FILIAL
EndIf	 

Return .F. 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MDT665VQDO|Autor  ³ Andre E. Perez Alvarez³ Data ³ 17/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Visualiza um documento QDO                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function MDT665VQDO()

Local _lRet := .F.

If !Empty(M->TNR_DOCTO)
	If QDOVIEW( , M->TNR_DOCTO ) //Visualiza documento Word...
		_lRet := .T.
	Endif	
Else
	MsgInfo(STR0017,STR0018)//"Nao existe documento associado a esta agenda."#"NÃO CONFORMIDADE"
Endif	

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MDT665FLVL Autor  ³ Denis                 ³ Data ³ 17/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida filial dos campos relacionados a tabela SRA         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function MDT665FLVL(cTNS_FILMAT)
Local aArea    := GetArea()
Local aAreaSM0 := SM0->(GetArea())
Local lRet     := .T.
Local nPOS     := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_MAT"})
Local nPOS2

If lUPDMDT89
	nPOS2	:= aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_NOMPAR"})
Else
	nPOS2	:= aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_NOME"})
Endif

dbSelectArea("SM0")
IF !dbSeek(cEmpAnt+cTNS_FILMAT)
	Help(" ",1,"REGNOIS")
	lRet := .F.
Else
	cFilAnt := cTNS_FILMAT
    dbSelectArea("SRA")
	dbSetOrder(01)
	If !dbSeek(xFilial("SRA",cFilAnt)+ aCols[n,nPOS] )
		aCols[n,nPOS] := Space( Len(SRA->RA_MAT) )
		aCols[n,nPOS2] := " "
	Else
		aCols[n,nPOS2] := SRA->RA_NOME
	Endif
EndIF

RestArea(aAreaSM0)
RestArea(aArea)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fMDT665CHG Autor  ³ Denis                 ³ Data ³ 17/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao executa ao mudar de linha na Getdados               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fMDT665CHG()
Local nPOS1 := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_FILMAT"})
cFilAnt := aCols[n,nPos1]
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT665NOM³  Autor ³Andre Perez Alvarez    ³ Data ³ 24/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mostra o nome do funcionario no browse da TNS.              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT665NOM(cFilTmp,cMatTmp)

Local cDesc := ""
Local aArea := GetArea()

cDesc := Posicione("SRA",1,xFilial("SRA",cFilTmp)+cMatTmp,"RA_NOME")

RestArea(aArea)
Return cDesc

//---------------------------------------------------------------------
/*/{Protheus.doc} MDT665TOK
Responsável por realizar a validação dos Participantes da Reunião CIPA. 
Função utilizada no TUDOOK. 
 
@type function
 
@source MDTA665.prw
 
@author Denis Hyroshi de Souza
@since 14/08/2006
 
@sample MDT665TOK()
 
@return lRet, Lógico, Retorna verdadeiro caso as informações estejam certas. 
/*/
//---------------------------------------------------------------------
Function MDT665TOK() 

Local nX 	  := 0 //Variável de controle
Local nPresen := aSCAN( aHeader, {|x| AllTrim(Upper(X[2])) == "TNS_PRESEN" }) //Identifica a posição do campo.
Local lPresen := .F. //Identifica se Funcionário esteve presente na Reunião. 
Local lRet 	  := .T. //Retorno da função. 

Private aWFReun := {}
Private nColuna := Len( aCols[ n ] )

ASORT(aCols,,, { |x, y| x[nColuna] .and. !y[nColuna] } )

If Empty( M->TNR_ATA )//Verifica se campo ATA está preenchido. 
  	If !MsgYesNo( STR0031 ) //"Deseja confirmar a Ata Reuniao sem nenhuma informação?"
		lRet := .F.	       
	EndIf
EndIf 

If ExistBlock( "MDTA6652" )
	ExecBlock( "MDTA6652" , .F. , .F. , { .T. , aCOLS , aHEADER } )
EndIf 

For nX := 1 To Len( aCols )
	If !Empty( aCols[ nX, nPresen ] ) .And. !lPresen
		lPresen := .T. 
	EndIf
Next nX

If lPresen .And. Empty( M->TNR_DTREAL ) .And. lRet //Caso alguma presença foi Preenchida.
	ShowHelpDlg( STR0035 , { STR0053 } , 1 , { STR0054 } , 2 )//"ATENÇÂO"##"O campo 'Compareceu ?' foi informado para algum participante."##"Favor preencher o campo 'Data Real'." 
	lRet := .F. 
EndIf 
 
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT665VTNN³ Autor ³Denis Hyroshi de Souza ³ Data ³29/07/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida campo TNR_MANDAT                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT665VTNN()
Local lPrest := .F.

If Type("cCliMdtPs") == "C"
	If !Empty(cCliMdtPs)
		lPrest := .T.
	Endif
Endif

If lPrest
	Return EXISTCPO("TNN",M->TNR_CLIENT+M->TNR_LOJA+M->TNR_MANDAT,3)
Else
	Return EXISTCPO("TNN",M->TNR_MANDAT,1)
Endif

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT665HABL  ³ Autor ³Rodrigo Soledade       ³ Data ³11/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação para habilitar campos.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT665HABL()
Local nPOS1, lRet := .F. 
   

nPOS1 := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_TIPPAR"}) 
If aCols[n,nPos1] == "1"   
	lRet := .F.	

Elseif aCols[n,nPos1] == "2"
	lRet := .T. 
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT665HABT  ³ Autor ³Rodrigo Soledade       ³ Data ³11/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Bloqueida campo dependendo do Parametro TNS_TIPPAR           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT665HABT()
Local nPOS1, lRet := .F. 
   

nPOS1 := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_TIPPAR"}) 
If aCols[n,nPos1] == "1"   
	lRet := .T.	

Elseif aCols[n,nPos1] == "2"
	lRet := .F. 
Endif

Return lRet  


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT665LIMP  ³ Autor ³Rodrigo Soledade       ³ Data ³14/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Limpa campos				                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT665LIMP()
Local nPOS, nPOS1, nPOS2, nPOS3
Local nTamFil := FwSizeFilial()
 

nPOS 	:= aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_NOMPAR"})   
nPOS1 := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_TIPPAR"})       
nPOS2 := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_FILMAT"})
nPOS3 := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_MAT"})        

If M->TNS_TIPPAR == "1"  .And. Empty(aCols[n,nPOS3])
	aCols[n,nPOS] := Space(40) 
Elseif M->TNS_TIPPAR == "2" .And. !Empty(aCols[n,nPOS3])
	aCols[n,nPOS] := Space(40)
	aCols[n,nPOS2] := Space(nTamFil)
	aCols[n,nPOS3] := Space(6)
Elseif M->TNS_TIPPAR == "2" 
	aCols[n,nPOS2] := Space(nTamFil)
Endif

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ MDT665PA ºAutor  ³Pedro Cardoso Furst º Data ³  10/24/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Sugerir participantes reunioes                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MDT665PA()

Local aArea := GetArea()      
Local aAreaSRA := SRA->(GetArea())
Local oDlgF,oFont
Local oMARK1
Local oPanel
Local i
//Variaveis de controle
Local nPosMat := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_MAT"})
Local nPosFil := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_FILMAT"})

Private cMarca     := GetMark()    
Private lGrava     := .f.          
Private aVetinr    := {}
Private cTRB       := GetNextAlias()      
lInverte := .f.

lQuery := .t.
 
aDBF := {}
AADD(aDBF,{ "RA_OK"		,	"C" ,02	, 0 })
AADD(aDBF,{ "RA_FILIAL"	,	"C" ,02	, 0 })
AADD(aDBF,{ "RA_MAT"		,	"C" ,9	, 0 })
AADD(aDBF,{ "RA_NOME"	,	"C" ,40	, 0 })  
AADD(aDBF,{ "RA_SITFOLH",	"C" ,01	, 0 })

aTRB := {}  
AADD(aTRB,{ "RA_OK"    ,	NIL," "    ,})  
AADD(aTRB,{ "RA_FILIAL",	NIL,STR0037,}) //"Filial"
AADD(aTRB,{ "RA_MAT",   	NIL,STR0038,}) //"Matricula"
AADD(aTRB,{ "RA_NOME",  	NIL,STR0039,}) //"Nome"        
AADD(aTRB,{ "RA_SITFOLH",	NIL,STR0042,})// "Situação"

//Cria TRB
cArqTrab := NGCRIATRB(aDBF,{"RA_FILIAL+RA_MAT"},cTRB)        

dbSelectArea("SRA")
dbSetOrder(1)
dbGoTop()
While !Eof()
	dbSelectArea(cTRB)
	dbSetOrder(1)
	If !dbSeek(SRA->(RA_FILIAL+RA_MAT))
		RecLock(cTRB,.T.)
		(cTRB)->RA_OK     	:= If(aScan(aCols,{|x| x[nPosFil]+x[nPosMat] == AllTrim(SRA->(RA_FILIAL+RA_MAT))}) > 0,cMarca,"  ")
		(cTRB)->RA_FILIAL 	:= SRA->RA_FILIAL
		(cTRB)->RA_MAT    	:= SRA->RA_MAT
		(cTRB)->RA_NOME   	:= SRA->RA_NOME    
		(cTRB)->RA_SITFOLH	:= SRA->RA_SITFOLH
		(cTRB)->(MsUnLock())
	Endif
  
	dbSelectArea("SRA")
	dbSkip()
End
For i := 1 to len(aCols)
	dbSelectArea(cTRB)
	dbSetOrder(1)
   If dbSeek(aCols[i,nPosFil]+Acols[i,nPosMat])
   	RecLock(cTRB,.F.)
   	(cTRB)->RA_OK := cMarca
   	(cTRB)->(MsUnLock())  		
   EndIf
Next i               
dbSelectArea(cTRB)
Dbgotop()
If (cTRB)->(Reccount()) <= 0
	dbSelectArea(cTRB)
	//Use
	NGDELETRB((cTRB),cArqTrab)
	RestArea(aAreaSRA)
	RestArea(aArea)
	lRefresh := .t.
	Msgstop(STR0035,STR0036)  //"ATENÇÃO" //"Não existem funcionários cadastrados."
	Return .t.
Endif

nOpt := 2
DEFINE FONT oFont NAME "Arial" SIZE 0,-12
DEFINE MSDIALOG oDlgF TITLE OemToAnsi(STR0034) From 10,15 To 42,87 OF oMainWnd    //"Adicionar Participantes"
@00,00 MSPANEL oPanel SIZE 0,0 of oDlgF
oPanel:Align := CONTROL_ALIGN_ALLCLIENT

@ 0.4,1 TO 1.8,34.6 OF oPanel
@ 11,15 SAY STR0033 SIZE 200,10 of oPanel PIXEL FONT oFont //"Selecione os participantes da reunião."

oMARK1 := MsSelect():NEW((cTRB),"RA_OK",,aTRB,@lINVERTE,@cMARCA,{30,5,224,281},,,oPanel)
oMARK1:bMARK := {|| MDT655MK(cMarca,lInverte)}
oMARK1:oBROWSE:lHASMARK := .T.
oMARK1:oBROWSE:lCANALLMARK := .T.
oMARK1:oBROWSE:bALLMARK := {|| MDTA655INV(cMarca) }
ACTIVATE MSDIALOG oDlgF ON INIT EnchoiceBar(oDlgF,{|| nOpt := 1,oDlgf:End()},{|| nOpt := 2,oDlgf:End()}) 
 
If nOpt == 2
	dbSelectArea(cTRB)
	//Use
	NGDELETRB((cTRB),cArqTrab)
	RestArea(aAreaSRA)
	RestArea(aArea)
	lRefresh := .t.
	Return .t.
Endif
   
Processa({|lEnd| MDT655CPY()})

RestArea(aAreaSRA)
RestArea(aArea)
lRefresh := .t.
Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MDT655MK  ³ Autor ³Pedro Carodoso Furst   ³ Data ³ 25/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function MDT655MK(cMarca,lInverte)

If !Empty((cTRB)->RA_OK) .And. (cTRB)->RA_SITFOLH == "D"
	If MsgYesNo(STR0043) //"Este funcionário está demitido. Deseja continuar?"	 
	Else
		(cTRB)->RA_OK := " "	
	EndIf
EndIf	
Return   
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MDTA655INV³ Autor ³Pedro Cardoso Furst    ³ Data ³ 25/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Inverte a marcacao do browse                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function MDTA655INV(cMarca)
Local aArea := GetArea()
Local nDemit := 0 

Dbselectarea(cTRB)
Dbgotop()
While !eof()
	RecLock((cTRB),.F.)
	If (cTRB)->RA_SITFOLH == "D" .And. Empty((cTRB)->RA_OK)
		nDemit++
	EndIf	    
	(cTRB)->RA_OK := IF(RA_OK  == "  ",cMARCA,"  ")
	(cTRB)->(MsUnLock())
	Dbskip()
End
Dbgotop()
If nDemit > 0 
	nDemit := 0
	If !MsgYesNo(STR0044) //"Existem alguns funcionários demitidos. Deseja selecioná-los?"   
		Dbgotop()
		While !eof()
			If (cTRB)->RA_SITFOLH == "D"
				RecLock((cTRB),.F.)
				(cTRB)->RA_OK := IF(RA_OK  == "  ",cMARCA,"  ") 				
				(cTRB)->(MsUnLock())
			EndIf				
			Dbskip()
		End 
	EndIf
Else  
	While !eof()
		If (cTRB)->RA_SITFOLH == "D"
			RecLock((cTRB),.F.)
			(cTRB)->RA_OK := " "
			(cTRB)->(MsUnLock())
		EndIf				
		Dbskip()
	End  
EndIf

RestArea(aArea)
Return .t. 
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MDT655CPY ³ Autor ³ Pedro Cardoso Furst   ³ Data ³ 25/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Copia os funcionarios selecionados                         ³±±
±±³			 ³		no markbrowse para o a GetDados                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function MDT655CPY()
Local aoldCols := aClone(aCols)
Local aExt := {}
Local nX, nY,xx
nMat := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_MAT"})
nFil := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_FILMAT"})   
nNom := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_NOMPAR"}) 
nTip := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TNS_TIPPAR"})

If nTip > 0
	For nX := 1 To Len(aCols)
		If aCols[nX][nTip] == "2"
			aAdd(aExt,aCols[nx])
		Endif
	Next nX
Endif

aCols := {}
Dbselectarea(cTRB)
Dbgotop()
While !eof()
	lGrava := .t.
	If ( aSCAN(aCOLS,{|x| x[nFil]+x[nMat] == (cTRB)->RA_FILIAL+(cTRB)->RA_MAT } )  > 0 )
		lGrava := .f.
	Endif
	
	If lGrava .and. !Empty((cTRB)->RA_OK)
		If nTip > 0
			aAdd(aCols,{"1",(cTRB)->RA_FILIAL,(cTRB)->RA_MAT,(cTRB)->RA_NOME," ","   ",0,.F.})
		Else
			aAdd(aCols,{(cTRB)->RA_FILIAL,(cTRB)->RA_MAT,(cTRB)->RA_NOME," ","   ",0,.F.})
		Endif
	Endif

	Dbselectarea(cTRB)
	Dbskip()
End

If nTip > 0 .and. Len(aExt) > 0
	For nY := 1 To Len(aExt)
		aAdd(aCols,aExt[nY])
	Next nY
Endif
If Len(aCOls) > 0
	aSort(aCOls,,,{|x,y| x[nFil]+x[nMat] < y[nFil]+y[nMat]})
Else
	aCOls := BlankGetD(aHeader)
Endif        

dbSelectArea(cTRB)
//Use      
NGDELETRB((cTRB),cArqTrab)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef  ³ Autor ³ Elynton Fellipe Bazzo ³ Data ³20/09/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Utilizacao de Menu Funcional.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados         ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/              
Static Function MenuDef( lSigaMdtPs )

Default lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

						 
If lSigaMdtps
	aRotina := { { STR0001, "AxPesqui" , 0 , 1},; //"Pesquisar"
	             { STR0002, "MDT665INC", 0 , 2},; //"Visualizar"
	             { STR0008, "MDT665AG" , 0 , 4} } //"Agendas de Reunião"	 
Else
	aRotina := { { STR0001 ,"AxPesqui" , 0 , 1},;     //"Pesquisar"
	             { STR0002 ,"MDT665INC", 0 , 2},;     //"Visualizar"
	             { STR0003 ,"MDT665INC", 0 , 3 , 0},; //"Incluir"
	             { STR0004 ,"MDT665INC", 0 , 4 , 0},; //"Alterar"
	             { STR0005 ,"MDT665INC", 0 , 5 , 0},; //"Excluir"
	             { STR0006 ,"MD665PA"  , 0 , 6 , 0} } //"Participantes"
	
	lPyme := Iif(Type("__lPyme") <> "U",__lPyme,.F.)
	If !lPyme
		AAdd( aRotina, { STR0019, "MsDocument", 0, 4 } )  //"Conhecimento"
	EndIf
	
Endif

Return aRotina    
    
//---------------------------------------------------------------------
/*/{Protheus.doc} MDT665DTRE
Valida Data Real(TNR_DTREAL) da reunião e também é responsável pela 
validação da Hora Real(TNR_HRREAL)
 
@type function
 
@source MDTA665.prw
 
@author Rodrigo Soledade 
@since 30/08/2013
 
@sample MDT665DTRE()
 
@return lRet, Lógico, Retorna verdadeiro quando função estiver correta
/*/
//---------------------------------------------------------------------
Function MDT665DTRE()

Local lRet := .T. 

If (M->TNR_DTREUN > M->TNR_DTREAL .Or. M->TNR_DTREAL > dDatabase) .And. !Empty(M->TNR_DTREAL)
	MsgStop(STR0047)//"A Data Real não pode ser menor que a Data da Reunião ou maior que a data atual."
	lRet := .F.
EndIf

If !Empty(M->TNR_HRREAL) .And. !Empty(M->TNR_DTREAL) .And. M->TNR_DTREAL == dDataBase .And. lRet
	If M->TNR_HRREAL > Substr(Time(),1,5)
		lRet := .F. 
		ShowHelpDlg(STR0035,{STR0055},1,{STR0056},2)//"A Hora Real está maior que atual."##"Favor informar uma hora menor."
	EndIf
EndIf

Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} fAddPartic()
Adicionar todos os participantes do mandato.

@author Jean Pytter da Costa
@since 27/05/2014
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fAddPartic()
	
	Local nCols, nDelCols
	Local nValores, nPosCol
	Local nPosCod  := GDFieldPos( "TNS_TIPPAR" , aHeader )
	Local nPosMat  := GDFieldPos( "TNS_MAT"    , aHeader )
	Local nPosFil  := GDFieldPos( "TNS_FILMAT" , aHeader )
	Local cMandTNR := TNR->TNR_MANDAT
	Local lConfirm := .T.
	Local aDelCols := {}
	Local aColsAux := {}
	Local aValCps  := { ;
		{ "TNS_TIPPAR" 	, "'1'" } , ;
		{ "TNS_FILMAT" 	, "TK8->TK8_FILRE" } , ;
		{ "TNS_MAT" 		, "TK8->TK8_MATRE" } , ;
		{ "TNS_NOMPAR" 	, "NGSEEK('SRA',TK8->TK8_MATRE,1,'SRA->RA_NOME')" } ;
		}//Define os valores que deverão ser considerados na montagem do aCols temporário
	
	// Percorre a tabela de participantes do mandato para salvar em aCols temporário
	dbSelectArea("TK8")
	dbSetOrder(1)
	If dbSeek(xFilial("TK8") + cMandTNR )
		While !eof() .And. xFilial("TK8") == TK8->TK8_FILIAL .And. cMandTNR == TK8->TK8_MANDAT
			
			// Adiciona uma linha em branco de acordo com o cabeçalho padrão, para após alimentar os valores dos campos
			aAdd( aColsAux , BlankGetD(aHeader)[1] )
				
			// Percorre todos os valores a serem alimentados no aCols temporário, 
			// jogando estes nas respectivas posições, conforme aCols principal	
			For nValores := 1 to Len( aValCps )
				If ( nPosVal := aScan( aHeader , { | x | AllTrim( x[ 2 ] ) == aValCps[ nValores , 1 ] } ) ) > 0
					aColsAux[ Len( aColsAux ) , nPosVal ] := &( aValCps[ nValores , 2 ] )
				EndIf
			Next nValores
			
			//Verifica se já existe no aCols
			If aScan( aCols, { |x| x[ nPosMat ] == aColsAux[ Len( aColsAux ) , nPosMat ] .And. ;
					x[ nPosFil ] == aColsAux[ Len( aColsAux ) , nPosFil ] .And. ;
					x[ nPosCod ] == aColsAux[ Len( aColsAux ) , nPosCod ] .And. !x[ Len( x ) ] } ) > 0
				aDel( aColsAux , Len( aColsAux ) )
				aSize( aColsAux , Len( aColsAux ) - 1 )
			EndIf
			dbSelectArea("TK8")
			dbSkip()
		End
	EndIf
	
	If Len( aColsAux ) > 0
		lConfirm := MsgYesNo( STR0050 + cValToChar( Len( aColsAux ) ) ;//"Foi(ram) localizado(s) "
		+ " (" + AllTrim( Extenso( Len( aColsAux ) , .T. ) ) + ") " + STR0051 )//"componente(s) do mandato que ainda não é(são) participante(s) da reunião. Deseja importar?"
	Else
		MsgInfo( STR0052 )//"Não foram localizados componentes do mandato que ainda não são participantes da reunião."
		lConfirm := .F.
	EndIf
	
	If lConfirm
		// Percorre o aCols temporário verificando se o participante já foi alocado na reunião, 
		// caso ainda não tenha sido, joga valores para aCols principal
		For nPosCol := 1 To Len( aColsAux )
			If aScan( aCols, { |x| x[ nPosMat ] == aColsAux[ nPosCol , nPosMat ] .And. ;
					x[ nPosFil ] == aColsAux[ nPosCol , nPosFil ] .And. ;
					x[ nPosCod ] == aColsAux[ nPosCol , nPosCod ] .And. !x[ Len( x ) ] } ) == 0
				aAdd( aCols, aClone( aColsAux[ nPosCol ] ) )
			EndIf
		Next nPosCol
		
		//Verifica se existem linhas em branco no aCols
		For nCols := 1 To Len( aCols )
			If Empty(aCols[nCols][nPosMat]) .And. Empty(aCols[nCols][nPosFil]) .And. Empty(aCols[nCols][nPosCod])
				aAdd( aDelcols, nCols )
			EndIf
		Next nCols
		
		//Deleta eventuais linhas em branco do aCols
		For nDelcols := 1 To Len(aDelCols)
			aDel( aCols , aDelCols[nDelcols] )
			aSize( aCols , Len( aCols ) - Len(aDelCols) )
		Next nDelcols
		
		// Atualiza o Objeto para atribuição do novo aCols
		oGet:oBrowse:Refresh()
	EndIf
	
Return .T.