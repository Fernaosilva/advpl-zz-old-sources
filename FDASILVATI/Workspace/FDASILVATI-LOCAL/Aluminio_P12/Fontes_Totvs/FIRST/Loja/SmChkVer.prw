#INCLUDE "smchkver.ch"
#Include "Protheus.ch"

Static __lError := .F.
Static __cTrace := ""
Static __lInX31 := .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SMChkVer ³ Autor ³ Edson Maricate        ³ Data ³ 30.07.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de verificacao do dicionario de dados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function SMChkVer()                                 	

Local cVersaoDic := SubStr( BraGetDicVer(), 3, 8 )  // Obtem apenas o codigo referente a data 

// Metodo antigo de verificacao 

If !File("UPD0511.DAT")
	Processa({|| AuxChkVer({"SE1","SE2","SA6"})},"Processando atualizações 1/2") //"Processando atualizacoes ..."
	Processa({|| RecStatus()},"Processando atualizações 2/2") //"Processando atualizacoes ..."
EndIf                           

// Novo metodo de verificacao 
          
If !( "." $ cVersaoDic ) // Verifica se era o metodo de controle antigo 

	If cVersaoDic >= "20050222" 
		If !SmExistVer( "20050222" ) 
			Processa({|| SmAuxChkVer({"SF4"},"20050222" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf 
	EndIf 
	
	If cVersaoDic >= "20050301" 
		If !SmExistVer( "20050301" ) 
			Processa({|| SmAuxChkVer({"SC6"},"20050301" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf 
	EndIf 
         
	// Alteracao devido ao loja 

	If cVersaoDic >= "20050318" 
		If !SmExistVer( "20050318" ) 
			Processa({|| SmAuxChkVer({"SA6","SA1","SE6"},"20050318" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf 
	EndIf 

	If cVersaoDic >= "20050713" 
		If !SmExistVer( "20050713" ) 
			Processa({|| SmAuxChkVer({"SA1"},"20050713" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf 
	EndIf 

	If cVersaoDic >= "20050728"
		If !SmExistVer( "20050728" ) 
			Processa({|| SmAuxChkVer({"SE1","SE2","SE5"},"20050728" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf 
	EndIf 	 	 
	
EndIf 	
	
Return


Function RecStatus()

ProcRegua(SE1->(LastRec())+SE2->(LastRec()))

dbSelectArea("SE1")
dbGotop()
While !Eof()
	RecLock("SE1",.F.)
    SE1->E1_STATUS  := If(SE1->E1_SALDO>0," ","1")
	MsUnlock()
	IncProc()
	dbSkip()
End

dbSelectArea("SE2")
dbGotop()
While !Eof()
	RecLock("SE2",.F.)
    SE2->E2_STATUS  := If(SE2->E2_SALDO>0," ","1")
	MsUnlock()
	IncProc()
	dbSkip()
End


Return


Function AuxChkVer(aAlias)
Local nx


Private cMessage := ""
Private aErase := {}

ProcRegua(Len(aAlias))

For nx := 1 to Len(aAlias)
	IncProc()
	X31UpdTable(aAlias[nx])
Next
cFile			:= "ATUALIZACAO FIRST 8 05-11-2004 NAO APAGAR"
nHandFile	:= MSfCreate("UPD0511.DAT")
fWrite(nHandFile,cFile,Len(cFile))
fClose(nHandFile)

Return            


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SmAuxChkVer³ Autor ³ Sergio Silveira      ³ Data ³22/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa as atualizacoes do dicionario e grava o           ³±±    
±±³          ³ arquivo de controle                                        ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpC2 := SmAuxChkVer( ExpC1 )                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Versao do dicionario                               ³±±
±±³          ³ ExpC2 = Numero do registro                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function SmAuxChkVer( aAlias, cVersaoDic )

Local cFile     := "" 

Local nX        := 0    
Local nHandFile := 0    

Private cMessage := ""
Private aErase := {}

ProcRegua(Len(aAlias))                    

// Processa as atualizacoes do dicionario 

For nX := 1 to Len(aAlias)
	IncProc()
	X31UpdTable(aAlias[nx])
Next nX  
         
// Grava o arquivo de controle 

cFile			:= "ATUALIZACAO FIRST 8 " + Substr( cVersaoDic,7,2) + "-" + Substr( cVersaoDic,5,2) + "-" + Substr( cVersaoDic,3,2) + " NAO APAGAR"
nHandFile	:= MSfCreate( SmVerFName( cVersaoDic ) )
fWrite(nHandFile,cFile,Len(cFile))
fClose(nHandFile)

Return( .T. ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SmExistVer ³ Autor ³ Sergio Silveira      ³ Data ³22/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica a existencia do arquivo de controle conforme a    ³±±    
±±³          ³ versao                                                     ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpL1 := SmExistVer( ExpC1 )                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Versao do dicionario                               ³±±
±±³          ³ ExpL1 = Retorno logico                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function SmExistVer( cVersaoDic ) 

Local lRet := File( SmVerFName( cVersaoDic ) ) 

Return( lRet ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SmVerFName³ Autor ³ Sergio Silveira       ³ Data ³22/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o nome do arquivo de controle de atualizacao do    ³±±    
±±³          ³ dicionario                                                 ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpC2 := SmVerFName( ExpC1 )                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Versao do dicionario                               ³±±
±±³          ³ ExpC2 = Numero do registro                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function SmVerFName( cVersaoDic ) 

Local cFileName := "UP" + SubStr(cVersaoDic,7,2) + SubStr(cVersaoDic,5,2) + SubStr(cVersaoDic,3,2) + ".DAT"  

Return( cFileName ) 





Function ChkSAC()

Local aSAC	:= {}
Local nX

dbSelectArea("SAC")
DbSetOrder(1)

Aadd(aSAC,{"00",STR0019})  //"Tributada Integralmente"
Aadd(aSAC,{"10",STR0020})  //"Tributada,c/cobr. ICMS por substituicao trib."
Aadd(aSAC,{"20",STR0021})  //"Com reducao de Base de Calculo"
Aadd(aSAC,{"30",STR0022})  //"Isenta ou nao Tributada,c/cobr.por subs.trib."
Aadd(aSAC,{"40",STR0023})  //"Isenta"
Aadd(aSAC,{"41",STR0024}) //"Nao tributada"
Aadd(aSAC,{"50",STR0025})   //"Com suspensao"
Aadd(aSAC,{"51",STR0026})   //"Diferimento"
Aadd(aSAC,{"60",STR0027})   //"ICMS cobrado anteriormente por subst.trib."
Aadd(aSAC,{"70",STR0028})   //"Com red.da base de calc.e cobrado ICMS por subst.trib."
Aadd(aSAC,{"90",STR0029})   //"Outras"


For nX := 1 to len(aSAC)
	If !dbSeek(aSAC[nX][1])
		RecLock("SAC",.T.)
		SAC->AC_COD	    := aSAC[nX][1]
		SAC->AC_DESCRI	:= aSAC[nX][2]
		MsUnlock()
	EndIf
Next

Return


Function X31UpdTable(cChave,lEraseIdx)

Local aArqStru
Local aSX3Stru
Local cDriver := __cRDD
Local lNeedTruncate
Local cArquivo
Local cArqBackup
Local cArqMemoCDX
Local cFileNoExt
Local cSvAlias := Alias()
Local nI 		:= 0

cArquivo := SDPath(cChave) + cChave
cArquivo := RetArq(cDriver,cArquivo,.t.)
cFileNoExt := FileNoExt(cArquivo)
cArqMemoCDX	:= ""


If MsFile(cArquivo,,cDriver)
	X31Message(STR0002+cChave)  //"Comparando estrutura da tabela "
	If Select(cChave) > 0
		(cChave)->(DbCloseArea())
	EndIf
	
	If X31OpenDbf(cDriver,cArquivo,"TMP",.F.,.F.)
		//monta estrutura baseado no SX3
		// aqui
		aSX3Stru := FixFldList(cChave)
		For ni := 1 To Len(aSX3Stru)
			If aSX3Stru[ni] == NIL
				Exit
			ElseIf aSX3Stru[ni][13]	//retira do vetor se o campo for virtual
				Adel(aSX3Stru,ni)
				ni--
				lResize := .T.
			Else
				Asize(aSX3Stru[ni],4)	//redimensiona o vetor este ter somente as informacaos para criacao de campo
			EndIf
		Next

		//guarda estrutura atual do arquivo
		DbSelectArea("TMP")
		aArqStru := DbStruct()

		//compara estruturas e verifica se precisa truncar algum campo
		If X31CompStru(aSX3Stru,aArqStru,@lNeedTruncate,cDriver == "TOPCONN")
			X31Message(STR0003+cChave)  //"Preparando backup "

			//deleta indice e fecha o arquivo
			DbSelectArea("TMP")
			X31IndErase(cChave,cFileNoExt,cDriver)
			lEraseIdx := .F.

			//apaga backup anterior //aqui
			cArqBackup := cFileNoExt + ".#DB"
			cArqBackup := RetArq(cDriver,cArqBackup,.F.)
			If MsFile(cArqBackup,,cDriver)
				__lError := !X31Erase(cArqBackup,cDriver)
			EndIf

			If __lError
				X31Message(STR0004+cChave,.T.)  //"Não foi possível apagar o backup anterior da tabela "
			Else
				//backup do arquivo .FPT
				If !("TOP" $ cDriver ) .and. !("BTV" $ cDriver)
					If File(cFileNoExt + ".#FP")
						X31Erase(cFileNoExt + ".#FP",cDriver)
					EndIf
					If File(cFileNoExt + ".FPT")
						If X31CopyFile(cFileNoExt + ".FPT",cFileNoExt + ".#FP")
							cArqMemoCDX	:= FileNoExt(AllTrim(SDPath(cChave)) + CriaTrab(,.F.))
						EndIf
					EndIf
				EndIf

				If X31CopyFile(cArquivo,cArqBackup,cDriver)

					//se tiver Memo e for CDX copia para um arquivo de trabalho
					If !Empty(cArqMemoCDX)
						If X31CopyFile(cFileNoExt + ".DBF",cArqMemoCDX + ".DBF")
							X31CopyFile(cFileNoExt + ".FPT",cArqMemoCDX + ".FPT")
							cArqBackup := cArqMemoCDX + ".DBF"
						EndIf
					EndIf

					//deleta arquivo atual
					If X31Erase(cArquivo,cDriver)
						//delete .FPT
						If !Empty(cArqMemoCDX)
							__lError := !X31Erase(cFileNoExt + ".FPT")
							If __lError
								X31Message(STR0005+cFileNoExt + ".FPT",.T.) //"Não foi possível apagar "
							EndIf
						EndIf
					Else
						X31Message(STR0005+cArquivo,.T.)  //"Não foi possível apagar "
						__lError := .T.
					EndIf

					If !__lError
						//cria arquivo com a nova estrutura
						If MsCreate(cArquivo,aSX3Stru,cDriver)
							X31Message(STR0006+cChave)  //"Recriando tabela "
							X31Append(cArquivo,cArqBackup,cDriver,lNeedTruncate,aArqStru,aSX3Stru, cChave)

							If !__lError
								X31Message(STR0007+cChave)  //"Finalizado atualização da tabela "
								DbCommitAll()

								If __lInX31
									//apagar backup ao fim da atualizacao
									If !Empty(cArqMemoCDX)
										Aadd(aErase,{FileNoExt(cArqBackup) + '.DBF',NIL})
										Aadd(aErase,{FileNoExt(cArqBackup) + '.FPT',NIL})
										cArqBackup := FileNoExt(cArquivo) + '.#DB'
										cArqBackup := RetArq(cDriver,cArqBackup,.F.)
									EndIf
						
										Aadd(aErase,{cArqBackup,cDriver})
									If !Empty(cArqMemoCDX)
										Aadd(aErase,{FileNoExt(cArqBackup) + '.#FP',cDriver})
									EndIf
								EndIf
							EndIf						
						Else
							X31Message(STR0008+cChave,.T.) //"Não foi possível criar a nova estrutura da tabela "
							__lError := .T.
						EndIf
					EndIf
				Else
					X31Message(STR0009+cChave,.T.)  //"Não foi possível gerar o backup da tabela "
					__lError := .T.
				EndIf
			Endif
		Else
			X31Message(STR0010+cChave)  //"Não foi necessário alterar a estrutura da tabela "
		EndIf

		If Select("TMP") > 0
			DbSelectArea("TMP")
			DbCloseArea()
		EndIf
	EndIf
EndIf

If !Empty(cSvAlias)
	DbSelectArea(cSvAlias)
EndIf
Return


Static Function X31Message(cMsg,lShow,lClean,lCRLF,lTrace)

DEFAULT lShow := .F.
DEFAULT lClean := .F.
DEFAULT cMsg := ""
DEFAULT lCRLF := .T.
DEFAULT lTrace := .T.

If __lInX31
	lClean := If(lClean,lClean,Len(cMessage) > 1024)
	
	If lShow
		MsgInfo(cMsg)
	EndIf
	If lClean
		cMessage := ""
	EndIf
	cMsg += If(lCRLF,CRLF,"")
	cMessage += cMsg
EndIf
If lTrace
	__cTrace += cMsg
EndIf
Return

Static Function X31OpenDbf(cDriver,cArq,cAlias,lShared,lReadOnly,lHelp)
Local lRet

DEFAULT lHelp := .T.

lRet := MsOpenDbf(.T.,cDriver,cArq,cAlias,lShared,lReadOnly,.F.,.F.)
If !lRet .and. lHelp
	__lError := .T.
	X31Message(STR0011 + Upper(cArq) + If(lShared," .",STR0012),.T.)  //"Não foi possível abrir "###" exclusivo."
EndIf
Return lRet


Static Function X31CompStru(aTarget,aSource,lTruncate,lTop)
Local nI		:= 0
Local nJ		:= 0
Local nPos		:= 0
Local lUnlike	:= .F.
Local nIntS, nIntT

lTruncate	:= .F.

For nI := 1 To Len( aTarget )

	nPos := Ascan( aSource, { |x| AllTrim( x[1] ) == AllTrim( aTarget [nI][1]) } )
	
	If ( nPos == 0 )
		lUnlike	:= .T.
	Else
		nIntS := aSource[nPos,3]-aSource[nPos,4]
		nIntT := aTarget[ni,3]-aTarget[ni,4]
		If aSource[npos,2] != "N"
			nIntS := aSource[nPos,3]
		EndIf
		If aTarget[ni,2] != "N"
			nIntT := aTarget[ni,3]
		EndIf
		If ( aSource [nPos][2] == aTarget[nI][2] )
			If nIntT == nIntS
				If ( aSource [nPos][4] <> aTarget[nI][4] )
					lUnlike	:= .T.
				EndIf
			Else
				If ( nIntS > nIntT )
					If !lTop .or. aTarget[ni][2] != "N"
						lTruncate := .T.
					EndIf
				EndIf
				lUnlike	:= .T.
			EndIf
		Else
            lUnlike	:= .T.
			lTruncate := .T.
		EndIf
	EndIf
	
	If ( lUnlike )
		Exit
	EndIf
Next

If ( ! lUnlike )
	For nI := 1 To Len( aSource )
		nPos := Ascan( aTarget, { |x| AllTrim( x[1] ) == AllTrim( aSource [nI][1]) } )
		If ( nPos == 0 )
			lUnLike := .T.
		EndIf
	Next
EndIf
Return( lUnlike )


Function X31IndErase(cAlias,cArq,cDriver)
Local lClose := .T.

If cDriver <> "TOPCONN"
	If cDriver == "BTVCDX"
		BTVDropIdxs()
	Else
		If (cDriver == "DBFCDX" .and. "CTREE" $ RealRdd()) .or. cDriver == "CTREECDX"
			CTreeDelIdx()
		Else
			lClose := .F.
			DbCloseArea()
			Ferase(cArq+RetIndExt())
		EndIf
	EndIf
EndIf

If lClose
	DbCloseArea()
EndIf
Return


Function X31Erase(cFile,cDriver)
Local lOk := .F.

DEFAULT cDriver		:= 'NONE'

If cDriver <> 'NONE'
	cFile := X31Ext(cFile,cDriver)
EndIf

If cDriver == 'NONE'
	lOk := (FErase(cFile) == 0)
Else
	lOk := MsErase(cFile,,cDriver)
EndIf
Return lOk


Static Function X31CopyFile (cSource,cTarget,cDriver)
Local lOk	:= .F.

If cDriver == NIL
	lOk	:= __CopyFile(cSource,cTarget)
Else
	cSource := UpdExt(cSource,cDriver)
	cTarget := UpdExt(cTarget,cDriver)
	lOk := MsCopyFile(cSource,cTarget)
EndIf
Return lOk


Static Function X31Append(cArquivo,cArqBackup,cDriver,lTruncate,aArqStru,aSX3Stru,cChave)
Local uResult
Local nJ
Local nNewPos
Local nMax
Local cResult

If lTruncate
	If X31OpenDbf(cDriver,cArquivo,"NEW",.F.,.F.) .and. ;
		X31OpenDbf(cDriver,cArqBackup,"OLD",.F.,.F.)
	
		//copiado do atualizador de versao
		DbSelectArea('OLD')
		DbGoTop()
		While ( !Eof() )
			DbSelectArea('NEW')
			DbAppend(.F.)

			For nJ := 1  To Len(aArqStru)    //Do OLD
				nNewPos := AScan(aSX3Stru,{|x| Alltrim(x[1]) == Alltrim(aArqStru[nJ,1])})

				If ( nNewPos > 0 )
					uResult := OLD->(FieldGet (nJ))
                    
					If ( aArqStru[nJ,2] == aSX3Stru[nNewPos,2] ) .And. ( aArqStru[nJ,3] == aSX3Stru[nNewPos,3] ) .And. ( aArqStru[nJ,4] == aSX3Stru[nNewPos,4] )
						NEW->(FieldPut(nNewPos,uResult))
					Else
						If ( ValType(uResult) == 'D' )
							cResult := Dtos(uresult)
						ElseIf ( ValType(uResult) == 'L' )
							cResult := Iif(uResult, '1', '0')
						ElseIf ( ValType(uResult) == 'N' )
							cResult := AllTrim( Str(uResult, aArqStru[nJ][3],aArqStru[nJ][4]) )
						Else
							cResult := uResult
						EndIf	
						
						If ( aSx3Stru[nNewPos,2] == 'D' )
							uResult := Stod( cResult )
						ElseIf ( aSx3Stru[nNewPos,2] == 'L' )
							uResult := ( Val(cResult) <> 0 )
						ElseIf ( aSx3Stru[nNewPos,2] == 'N' )
							nMax := aSX3Stru[nNewPos,3]
							
							If ( aSX3Stru[nNewPos,4] > 0 )
								nMax -= (aSX3Stru[nNewPos,4]+1)
							EndIf
							
							nMax := (10 ** nMax)
							uResult := Val(cResult)
							
							If ( uResult > nMax )
								uresult := 0
							EndIf
						Else
							If ( aSX3Stru[nNewPos,3] < aArqStru[nJ,3] )
								uResult := Subs(cresult, 1, aSX3Stru[nNewPos,3])								
							Else
								uresult := cResult
							EndIf
						EndIf
					EndIf
					NEW->(FieldPut(nNewPos,uresult))
				EndIf
			Next
			MsRUnlock()
			DbSelectArea("OLD")
			DbSkip()
		End
	EndIf
Else
	If X31OpenDbf(cDriver,cArquivo,"NEW",.F.,.F.) .and. ;
		X31CanOpen(cDriver,cArqBackup)

		DbSelectArea('NEW')
		If !MsAppend(cArquivo,cArqBackup)
			X31Message(STR0013+cChave,.T.)  //"Não foi possível criar a nova tabela "
			__lError := .T.
		EndIf
	EndIf
EndIf

If Select('OLD') > 0
    OLD->(DbCloseArea())
EndIf

If Select('NEW') > 0
    NEW->(DbCloseArea())
EndIf
Return



Static Function X31CanOpen(cDriver,cFile)
Local lOk := .F.
Local cAlias := Alias()

If MsFile(cFile,,cDriver)
	lOk := X31OpenDbf(cDriver,cFile,'_TMPXWY',.F.,.F.)
	If lOk
        DbCloseArea()
	EndIf
EndIf

If !Empty(cAlias)
	DbSelectArea(cAlias)
EndIf
Return lOk


Static Function X31Ext(cArq,cDriver)
DEFAULT cDriver := 'DBFCDX'
 
If cDriver == 'TOPCONN'
 If '\' $ cArq
  cArq := Subs(cArq,Rat('\',cArq) + 1)
 EndIf
 cArq := StrTran(cArq,'.#DB','BKP')
 If '.' $ cArq
  cArq := Subs(cArq,1,At('.',cArq) - 1)
 EndIf
ElseIf cDriver == 'BTVCDX'
 cArq := StrTran(cArq,'.#DB','.#DT')
 cArq := StrTran(cArq,'.DBF','.DAT') 
 If !('.' $ cArq)
  cArq := AllTrim(cArq) + '.DAT'
 EndIf
Else
 If !('.' $ cArq)
  cArq := AllTrim(cArq) + '.DBF'
 EndIf
EndIf
Return Upper(cArq)

Function UpdExt ( cArq, cDriver ) 
DEFAULT cDriver := 'DBFCDX' 

If ( cDriver == 'TOPCONN' ) 

        If ( '\' $ cArq ) 
        cArq := Subs( cArq, Rat( '\', cArq ) + 1 ) 
        EndIf 
        
        cArq := StrTran( cArq, '.#DB', 'BKP' ) 
    
        If ( '.' $ cArq ) 
        cArq := Subs( cArq, 1, At( '.', cArq ) - 1 ) 
        EndIf 
        
ElseIf ( cDriver == 'BTVCDX' ) 

        cArq := StrTran( cArq, '.#DB', '.#DT' ) 
        cArq := StrTran( cArq, '.DBF', '.DAT' ) 
        
        If ! ( '.' $ cArq ) 
        cArq := AllTrim( cArq ) + '.DAT' 
        EndIf 

ElseIf ( cDriver == 'CTREECDX' ) 

        cArq := StrTran( cArq, '.#DB', '.#DT' ) 
        cArq := StrTran( cArq, '.DBF', '.DTC' ) 
        
        If ! ( '.' $ cArq ) 
        cArq := AllTrim( cArq ) + '.DTC' 
        EndIf 
        
Else 
        
        If ! ( '.' $ cArq ) 
        cArq := AllTrim( cArq ) + GetDbExtension() 
        EndIf 
        
EndIf 

Return( Upper( cArq ) ) 

