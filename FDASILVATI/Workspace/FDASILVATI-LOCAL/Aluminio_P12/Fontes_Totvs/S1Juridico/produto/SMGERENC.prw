#Include "PROTHEUS.CH"
#Include "SMGERENC.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SMGERENC
Tela de Gerenciamento de Arquivos
@author Guilherme Spadaccia
@since 23/01/2013
/*/
//-------------------------------------------------------------------
Function SMGERENC()
Local cNomPerg	 := "SMGERENC"+AllTrim(xFilial())
Local aParam     := {}
Local aArqServ   := {}
Local aArqLoc    := {}
Local aSize      := {}
Local cDirServ   := ""
Local cDirLoc    := ""
Local nDesTodos  := 1 //Desmarca a seleção de todos os arquivos
Local nDesPosici := 2 //Desmarca a seleção do arquivo posicionado
Local nOpc       := 0
Local nButton    := 0
Local nX         := 0
Local oOk        := LoadBitmap( GetResources(), "LBOK")
Local oNo        := LoadBitmap( GetResources(), "LBNO")
Local lHtml      := GetRemoteType() == 5

If IsAdmin(cUsuario())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega valores default para a tela de parametros             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aadd(aParam,{6,STR0002     ,IIF(lHtml,"C:\",cDirLoc) ,"@!",".T.",IIF(lHtml,".F.",".T."),80,.T.,"*.*|*.*",STR0004,0,"C:\",.T.,GETF_RETDIRECTORY,.T.})
	aadd(aParam,{6,STR0001     ,cDirServ ,"@!",".T.",".T.",80,.T.,"*.*|*.*",STR0004,0,"C:\",.T.,GETF_RETDIRECTORY,.T.})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria a tela de parametros                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !ParamBox(aParam,STR0003,,{||VDir(mv_par01, mv_par02)},,,,,,cNomPerg,.T.,.T.)
		Return Nil
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Salva os parametros.                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ParamSave(cNomPerg,aParam,"1")
	
	aParam[01][03] := ParamLoad(cNomPerg,aParam,1,aParam[01][03]) 
	aParam[02][03] := ParamLoad(cNomPerg,aParam,2,aParam[02][03])
	
	cDirLoc   := aParam[01][03]
	cDirServ  := aParam[02][03]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Construção da tela de acordo com a resolucao do usuario       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize := MsAdvSize()
	
	If !Empty(cDirServ) .And. !Empty(cDirLoc)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta o array com os arquivos da pasta selecionada  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MontaArray(cDirServ, @aArqServ, cDirLoc, @aArqLoc)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime a tela        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ImpTela(aSize, @aArqServ, @aArqLoc, nButton, oOk, oNo, @cDirServ, @cDirLoc)
	
	EndIf
Else
	Help(2,"Erro",STR0029,STR0030)
EndIf
Return

//-------------------------------------------------------------------
/*{Protheus.doc} MontaArray
Funcao que monta os arrays que serao exibidos nos ListBox
  - Param1: Diretorio do ListBox do servidor
  - Param2: Array com os arquivos do diretorio selecionado no servidor
  - Param3: Diretorio do ListBox da pasta local
  - Param4: Array com os arquivos da pasta local selecionada
@author Guilherme Spadaccia
@since 23/01/2013
*/
//-------------------------------------------------------------------
Static Function MontaArray(cDirServ, aArqServ, cDirLoc, aArqLoc)
Local lHtml      := GetRemoteType() == 5

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³array com os arquivos do ditório local selecionado            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cDirLoc) .And. !lHtml
	aArqLoc  := Directory(Alltrim(cDirLoc)+ "*.*")
	If Len(aArqLoc) > 0
		aArqLoc  := CorrArray(aArqLoc)
	Else
		aAdd(aArqLoc,{"","","","","",.F.})
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³array com os arquivos do ditório Servidor selecionado         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cDirServ)
	If Upper(Left(cDirServ,5)) == "\DATA"
		aArqServ := Directory(Alltrim(cDirServ) + "*.CDX")
	ElseIf Upper(Left(cDirServ,7)) == "\SYSTEM"
		aArqServ := Directory(Alltrim(cDirServ) + "*.TXT")
	Else
		aArqServ := Directory(Alltrim(cDirServ) + "*.*")
	EndIf
	If Len(aArqServ) > 0
		aArqServ := CorrArray(aArqServ)
	Else
		aAdd(aArqServ,{"","","","","",.F.})
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*{Protheus.doc} ImpTela
Monta a tela com os ListBox e os botoes
  - Param1: Matriz com o tamanho da area de trabalho
  - Param2: Array com os arquivos do diretorio selecionado no servidor
  - Param3: Array com os arquivos da pasta local selecionada
  - Param4: Opção selecionada
  - Param5: Imagem do ListBox selecionado
  - Param6: Imagem do ListBox não selecionado
  - Param7: Diretorio selecionado no servidor
  - Param8: Diretorio selecionado local
@author Guilherme Spadaccia
@since 23/01/2013
*/
//-------------------------------------------------------------------
Static Function ImpTela(aSize, aArqServ, aArqLoc, nButton, oOk, oNo, cDirServ, cDirLoc)
Local cServTit := mv_par02
Local cLocTit  := mv_par01  
Local lHtml    := GetremoteType() == 5 

DEFINE MSDIALOG oDlg FROM 1,1  TO 300,500 TITLE STR0007 PIXEL //Diretório do Servidor

If lHtml
	@ aSize[1]+14,aSize[2] Say STR0028+cServTit SIZE 150,15 OF oDlg PIXEL
	
	@ aSize[1]+40,aSize[2] LISTBOX oBrw Fields HEADER "","" PIXEL SIZE aSize[3]/2.5,aSize[4]-aSize[4]/12 ON DBLCLICK (Iif(aArqServ[ oBrw:nAT,6 ],aArqServ[ oBrw:nAT,6 ] := .F.,aArqServ[ oBrw:nAT,6 ] := .T.) ) 
			oBrw:SetArray( aArqServ )
			oBrw:bLine := { || {If(aArqServ[ oBrw:nAT,6 ],oOk,oNo),aArqServ[ oBrw:nAT,1 ]} }
	
	
	
	@ aSize[1]+14+aSize[3]/7,aSize[3]/2.18 BUTTON STR0036 SIZE 55 ,15   FONT oDlg:oFont ACTION (Acao(6, @cDirServ, @cDirLoc, @aArqServ, @aArqLoc, oBrw,, oOk, oNo, @cServTit))  OF oDlg PIXEL
	
	@ aSize[1]+14+aSize[3]/5,aSize[3]/2.18 BUTTON STR0037 SIZE 55 ,15   FONT oDlg:oFont ACTION cArqLoc(cServTit, @cDirServ, @cDirLoc, @aArqServ, @aArqLoc, oBrw,, oOk, oNo) OF oDlg PIXEL
	
	@ aSize[1]+14+aSize[3]/3.7,aSize[3]/2.18 BUTTON STR0008 SIZE 55 ,15   FONT oDlg:oFont ACTION (Acao(3, @cDirServ, @cDirLoc, @aArqServ, @aArqLoc, oBrw,, oOk, oNo))  OF oDlg PIXEL
	
	@ aSize[1]+14+aSize[3]/3,aSize[3]/2.18 BUTTON STR0009 SIZE 55 ,15   FONT oDlg:oFont ACTION (Acao(4, @cDirServ, @cDirLoc, @aArqServ, @aArqLoc, oBrw,, oOk, oNo))  OF oDlg PIXEL

Else

	@ aSize[1]+14,aSize[2] Say STR0027+cLocTit SIZE 150,15 OF oDlg PIXEL

	@ aSize[1]+14,aSize[3]/1.7 Say STR0028+cServTit SIZE 150,15 OF oDlg PIXEL

	@ aSize[1]+40,aSize[2] LISTBOX oBrw2 Fields HEADER "","" PIXEL SIZE aSize[3]/2.5,aSize[4]-aSize[4]/12 ON DBLCLICK ( Iif(aArqLoc[ oBrw2:nAT,6 ],aArqLoc[ oBrw2:nAT,6 ] := .F.,aArqLoc[ oBrw2:nAT,6 ] := .T.)) 
			oBrw2:SetArray( aArqLoc )
			oBrw2:bLine := { || {If(aArqLoc[ oBrw2:nAT,6 ],oOk,oNo),aArqLoc[ oBrw2:nAT,1 ]} }

	@ aSize[1]+40,aSize[3]/1.7 LISTBOX oBrw Fields HEADER "","" PIXEL SIZE aSize[3]/2.5,aSize[4]-aSize[4]/12 ON DBLCLICK (Iif(aArqServ[ oBrw:nAT,6 ],aArqServ[ oBrw:nAT,6 ] := .F.,aArqServ[ oBrw:nAT,6 ] := .T.) ) 
			oBrw:SetArray( aArqServ )
			oBrw:bLine := { || {If(aArqServ[ oBrw:nAT,6 ],oOk,oNo),aArqServ[ oBrw:nAT,1 ]} }



	@ aSize[1]+14+aSize[3]/7,aSize[3]/2.18 BUTTON ">>" SIZE 55 ,15   FONT oDlg:oFont ACTION (Acao(1, @cDirServ, @cDirLoc, @aArqServ, @aArqLoc, oBrw,, oOk, oNo))  OF oDlg PIXEL

	@ aSize[1]+14+aSize[3]/5,aSize[3]/2.18 BUTTON "<<" SIZE 55 ,15   FONT oDlg:oFont ACTION (Acao(2, @cDirServ, @cDirLoc, @aArqServ, @aArqLoc, ,oBrw2, oOk, oNo))  OF oDlg PIXEL

	@ aSize[1]+14+aSize[3]/3.7,aSize[3]/2.18 BUTTON STR0008 SIZE 55 ,15   FONT oDlg:oFont ACTION (Acao(3, @cDirServ, @cDirLoc, @aArqServ, @aArqLoc, oBrw, oBrw2, oOk, oNo))  OF oDlg PIXEL

	@ aSize[1]+14+aSize[3]/3,aSize[3]/2.18 BUTTON STR0009 SIZE 55 ,15   FONT oDlg:oFont ACTION (Acao(4, @cDirServ, @cDirLoc, @aArqServ, @aArqLoc, oBrw, oBrw2, oOk, oNo))  OF oDlg PIXEL

	@ aSize[1]+14,aSize[3]/3 BUTTON STR0010 SIZE 55 ,15   FONT oDlg:oFont ACTION (Acao(5, @cDirServ, @cDirLoc, @aArqServ, @aArqLoc, oBrw, oBrw2, oOk, oNo, @cLocTit))  OF oDlg PIXEL

	@ aSize[1]+14,aSize[3]/1.11 BUTTON STR0010 SIZE 55 ,15   FONT oDlg:oFont ACTION (Acao(6, @cDirServ, @cDirLoc, @aArqServ, @aArqLoc, oBrw, oBrw2, oOk, oNo, @cServTit))  OF oDlg PIXEL

EndIf
	
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,;
			{||nOpca:=1,oDlg:End()},;
			{||nOpca:=2,oDlg:End()},,) ;
			VALID nOpca != 0

Return

//-------------------------------------------------------------------
/*{Protheus.doc} Acao
Acoes que cada botao ira executar
  - Param1: Opção selecionada
  - Param2: Diretorio selecionado no servidor
  - Param3: Diretorio selecionado local
  - Param4: Array com os arquivos do diretorio selecionado no servidor
  - Param5: Array com os arquivos da pasta local selecionada
  - Param6: Objeto do ListBox
  - Param7: Objeto do ListBox
  - Param8: Imagem do ListBox não selecionado
  - Param9: Imagem do ListBox selecionado
  - Param10: Titulo com o diretorio selecionado
@author Guilherme Spadaccia
@since 23/01/2013
*/
//-------------------------------------------------------------------
Static Function Acao(nButton, cDirServ, cDirLoc, aArqServ, aArqLoc, oBrw, oBrw2, oOk, oNo, cTitulo)
Local nX         := 0
Local nY         := 0
Local nEncontrL  := 0
Local nEncontrS  := 0
Local nPosSelec  := 0
Local lConfirm   := .F.
Local lCont      := .T.
Local cTextGet   := ""
Local cBlkGet    := ""
Local cDirBKP    := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Copia da pasta local para o servidor            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nButton == 1
	For nX := 1 To Len(aArqLoc)		
		If(aArqLoc[nX][6] == .T.)
			nEncontrL := 1
			Exit
		EndIf
	Next nX
	If Upper(Left(cDirServ,8)) == "\SAMPLES" .Or. Upper(Left(cDirServ,7)) == "\SYSTEM"
		If nEncontrL > 0
			If MsgYesNo(STR0011)
				For nX := 1 To Len(aArqLoc)		
					If(aArqLoc[nX][6] == .T.)
						CpyT2S(Alltrim(cDirLoc)+aArqLoc[nX][1],Alltrim(cDirServ),.F.)
					EndIf
				Next nX
				aArqServ := {}
				MontaArray(cDirServ, @aArqServ, cDirLoc, @aArqLoc)
				oBrw:nAT := 1
				oBrw:SetArray( aArqServ )
				oBrw:bLine := { || {If(aArqServ[ oBrw:nAT,6 ],oOk,oNo),aArqServ[ oBrw:nAT,1 ]} }
			EndIf
		Else
			MsgInfo(STR0012)
		EndIf
	Else
		Help(2,"Erro",STR0032,STR0014)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Copia do servidor para pasta a local            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nButton == 2
	For nX := 1 To Len(aArqServ)		
		If(aArqServ[nX][6] == .T.)
			nEncontrS := 1
			Exit
		EndIf
	Next nX
	If nEncontrS > 0
		If MsgYesNo(STR0015)
			For nX := 1 To Len(aArqServ)		
				If(aArqServ[nX][6] == .T.)
					CpyS2T(Alltrim(cDirServ)+aArqServ[nX][1],Alltrim(cDirLoc),.F.)
				EndIf
			Next nX
			aArqLoc := {}
			MontaArray(cDirServ, @aArqServ, cDirLoc, @aArqLoc)
			oBrw2:nAT := 1
			oBrw2:SetArray( aArqLoc )
			oBrw2:bLine := { || {If(aArqLoc[ oBrw2:nAT,6 ],oOk,oNo),aArqLoc[ oBrw2:nAT,1 ]} }
		EndIf
	Else
		MsgInfo(STR0016)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Renomear arquivos               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nButton == 3
	For nX := 1 To Len(aArqLoc)		
		If(aArqLoc[nX][6] == .T.)
			nEncontrL++
			nPosSelec := nX
		EndIf
	Next nX
	For nY := 1 To Len(aArqServ)		
		If(aArqServ[nY][6] == .T.)
			nEncontrS++
			nPosSelec := nY
		EndIf
	Next nY
	If nEncontrL+nEncontrS > 1
		MsgInfo(STR0017)
	ElseIf nEncontrL+nEncontrS < 1
		MsgInfo(STR0018)
	Else
		If nEncontrL == 1
			cBlkGet  := "{ | u | If( PCount() == 0, '"+aArqLoc[nPosSelec][1]+Space(50-Len(aArqLoc[nPosSelec][1]))+"',cTextGet:= u ) }"
		ElseIf nEncontrS == 1
			cBlkGet  := "{ | u | If( PCount() == 0, '"+aArqServ[nPosSelec][1]+Space(50-Len(aArqServ[nPosSelec][1]))+"',cTextGet:= u ) }"
			If Upper(Left(cDirServ,8)) != "\SAMPLES" .And. Upper(Left(cDirServ,7)) != "\SYSTEM"
				lCont := .F.
			EndIf
		EndIf
		
		If lCont
			DEFINE MSDIALOG oDlg2 FROM  94,1 TO 230,243 TITLE STR0019 PIXEL //"Renomear"
			oSay := TSay():New(10,17,{||STR0020},oDlg2,,,,,,.T.,,,,,,,,,) //"
			oGet := TGet():New(10,40,&cBlkGet,oDlg2,80,10,,,,,,,,.T.,,,,,,,,,,,,,,,)
			oBut := TButton():New( 40, 40, STR0021,oDlg2,{|| lConfirm := .T.,oDlg2:End() },35,10,,,.F.,.T.,.F.,,.F.,,,.F. )    
			oBut := TButton():New( 40, 80, STR0034,oDlg2,{||oDlg2:End() },35,10,,,.F.,.T.,.F.,,.F.,,,.F. )    
						
			ACTIVATE MSDIALOG oDlg2 CENTERED
			
			If nEncontrL == 1
				frename(Alltrim(cDirLoc)+Alltrim(aArqLoc[nPosSelec][1]) , Alltrim(cDirLoc)+Alltrim(cTextGet) )
				aArqLoc := {}
				MontaArray(, , cDirLoc, @aArqLoc)
				oBrw2:nAT := 1
				oBrw2:SetArray( aArqLoc )
				oBrw2:bLine := { || {If(aArqLoc[ oBrw2:nAT,6 ],oOk,oNo),aArqLoc[ oBrw2:nAT,1 ]} }
			ElseIf nEncontrS == 1
				frename(Alltrim(cDirServ)+Alltrim(aArqServ[nPosSelec][1]) , Alltrim(cDirServ)+Alltrim(cTextGet) )
				aArqServ := {}
				MontaArray(cDirServ, @aArqServ, ,)
				oBrw:nAT := 1
				oBrw:SetArray( aArqServ )
				oBrw:bLine := { || {If(aArqServ[ oBrw:nAT,6 ],oOk,oNo),aArqServ[ oBrw:nAT,1 ]} }
			EndIf
		Else
			Help(2,"Erro",STR0033,STR0031)
		EndIf		
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Excluir arquivos                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nButton == 4
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se ha algum arquivo selecionado    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	For nX := 1 To Len(aArqLoc)		
		If(aArqLoc[nX][6] == .T.)
			nEncontrL++
			Exit
		EndIf
	Next nX
	For nY := 1 To Len(aArqServ)		
		If(aArqServ[nY][6] == .T.)
			nEncontrS++
			Exit
		EndIf
	Next nY
	
	If nEncontrL > 0
		If MsgYesNo(STR0022)
			For nX := 1 To Len(aArqLoc)		
				If(aArqLoc[nX][6] == .T.)
					FErase(Alltrim(cDirLoc)+Alltrim(aArqLoc[nX][1]))
				EndIf
			Next
			aArqLoc := {}
			MontaArray(, , cDirLoc, @aArqLoc)
			oBrw2:nAT := 1
			oBrw2:SetArray( aArqLoc )
			oBrw2:bLine := { || {If(aArqLoc[ oBrw2:nAT,6 ],oOk,oNo),aArqLoc[ oBrw2:nAT,1 ]} }
		EndIf
	EndIf
	If nEncontrS > 0
		If Upper(Left(cDirServ,6)) == "\SPOOL"    .Or. Upper(Left(cDirServ,9)) == "\SEMAFORO"    .Or. Upper(Left(cDirServ,5)) == "\DATA"
			If MsgYesNo(STR0023)
				For nY := 1 To Len(aArqServ)		
					If(aArqServ[nY][6] == .T.)
						FErase(Alltrim(cDirServ)+Alltrim(aArqServ[nY][1]))
					EndIf
				Next
				aArqServ := {}
				MontaArray(cDirServ, @aArqServ, ,)
				oBrw:nAT := 1
				oBrw:SetArray( aArqServ )
				oBrw:bLine := { || {If(aArqServ[ oBrw:nAT,6 ],oOk,oNo),aArqServ[ oBrw:nAT,1 ]} }
			EndIf
		Else
			Help(2,"Erro",STR0035,STR0024)
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alterar diretorio Local         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nButton == 5
	cDirBKP := cDirLoc
	cDirLoc := cGetFile( '*.*' , STR0025, 1, "C:\", .T., GETF_RETDIRECTORY+GETF_LOCALHARD,.T., .T. )
	If !Empty(cDirLoc)
		If VDir(cDirLoc,)
			aArqLoc := {}
			MontaArray(cDirServ, @aArqServ, cDirLoc, @aArqLoc)
			oBrw2:nAT := 1
			oBrw2:SetArray( aArqLoc )
			oBrw2:bLine := { || {If(aArqLoc[ oBrw2:nAT,6 ],oOk,oNo),aArqLoc[ oBrw2:nAT,1 ]} }
			cTitulo := cDirLoc
		Else
			cDirLoc := cDirBKP
		EndIf
	Else
		cDirLoc := cDirBKP
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alterar diretorio do Servidor   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nButton == 6
	cDirBKP := cDirServ
	cDirServ := cGetFile( '*.*' , STR0025, 1, "SERVIDOR\", .T., GETF_RETDIRECTORY+GETF_LOCALHARD,.T., .T. )
	AtuDir(@cTitulo, @cDirServ, @cDirLoc, @aArqServ, @aArqLoc, @oBrw, @oBrw2, @oOk, @oNo, @cDirBKP)
EndIf

Return

//-------------------------------------------------------------------
/*{Protheus.doc} VDir
Funcao que verifica se o diretorio selecionado e valido
  - Param1: Diretorio selecionado local
  - Param2: Diretorio selecionado no servidor
@author Guilherme Spadaccia
@since 23/01/2013
*/
//-------------------------------------------------------------------
Function VDir(cDirLoc, cDirServ)
Local lRet       := .T.

If !Empty(cDirServ)
	If !(Upper(Left(cDirServ,7)) == "\SYSTEM" .Or. Upper(Left(cDirServ,8)) == "\SAMPLES" .Or. Upper(Left(cDirServ,6)) == "\SPOOL"    .Or. ;
	   Upper(Left(cDirServ,9)) == "\SEMAFORO" .Or. Upper(Left(cDirServ,5)) == "\DATA"    .Or. Empty(cDirServ));
	   
		Help(2,"Erro",STR0005,STR0006)
		lRet := .F.
	EndIf
EndIf

If !Empty(cDirLoc)
	If !(Left(cDirLoc,1) != "\")
		Help(2,"Erro",STR0013,STR0026)
		lRet := .F.
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} CorrArray
Corrige array colocando o campo boleano usado pelo ListBox para selecionar ou nao a linha
  - Param1: Array a corrigir
@author Guilherme Spadaccia
@since 23/01/2013
*/
//-------------------------------------------------------------------
Static Function CorrArray(aArray)
Local nX         := 1

For nX := 1 To Len(aArray)
	aAdd(aArray[nX], .F.)
Next nX

Return aArray



//-------------------------------------------------------------------
/*{Protheus.doc} cArqLoc
Copia o arquivo do diretório local para o servidor.
@author Rafael Santos Machado
@since 23/10/2013
*/
//-------------------------------------------------------------------

Function cArqLoc(cServTit, cDirServ, cDirLoc, aArqServ, aArqLoc, oBrw, oBrw2, oOk, oNo)
Local LocFile 

LocFile := cGetFile(,,,,,GETF_NOCHANGEDIR)

If Empty(LocFile) .Or. LocFile == "\"
	HELP(2,"",STR0038,STR0039)	
	
ElseIf Left(LocFile, 1) == "\"
	HELP(2,"",STR0005,STR0040)
	
Else
	CpyT2S(LocFile,cServTit, .F.)
	AtuDir( @cServTit, @cDirServ, @cDirLoc, @aArqServ, @aArqLoc, oBrw, oBrw2, oOk, oNo)
EndIf	

Return

//-------------------------------------------------------------------
/*{Protheus.doc} AtuDir
Atualiza a tela do diretório slecionado/alterado.
@author Rafael Santos Machado
@since 23/10/2013
*/
//-------------------------------------------------------------------

Static Function AtuDir(cTitulo, cDirServ, cDirLoc, aArqServ, aArqLoc, oBrw, oBrw2, oOk, oNo, cDirBKP )

If !Empty(cDirServ) .And. VDir(,cDirServ)
	aArqServ := {}
	MontaArray(cDirServ, @aArqServ, cDirLoc, @aArqLoc)
	oBrw:nAT := 1
	oBrw:SetArray( aArqServ )
	oBrw:bLine := { || {If(aArqServ[ oBrw:nAT,6 ],oOk,oNo),aArqServ[ oBrw:nAT,1 ]} }
	cTitulo := cDirServ
Else
	cDirServ := cDirBKP
EndIf

Return
