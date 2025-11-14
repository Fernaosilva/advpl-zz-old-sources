#include 'Protheus.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} ImportDoc
Importação dos arquivos anexos ao processo
@author Guilherme Spadaccia
@since 17/04/2013
@version 1.0
/*/                
//-------------------------------------------------------------------
Function ImportDoc()

Processa( {|| Importacao()}, "Efetuando migração das imagens","Aguarde",.F.)

MsgInfo("Finalizado.")
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} ImportDoc
Importação dos arquivos anexos ao processo
@author Guilherme Spadaccia
@since 17/04/2013
@version 1.0
/*/                
//-------------------------------------------------------------------
Function Importacao()
Local aArquivos  := {}
Local aImport    := {}
Local aTexto     := {}
Local cDir       := ""
Local cArqvNovo  := ""
Local nX         := 0
Local nLocaliza  := 0
Local nY         := 0
Local lRet       := .F.
Local cNomeArqv  := ""

cDir      := cGetFile( "*.*" , "Selecione o Arquivo CSV", 1, "C:\Clientes", .F., nOR( GETF_LOCALHARD, GETF_RETDIRECTORY ),.T., .T. )
aImport   := LeCSV(cDir)
aArquivos := LocPasta(cDir)

DbSelectArea("NSZ")
DbSetOrder(15)

For nX := 1 To Len(aImport)
	
	If NSZ->( DbSeek(xFilial("NSZ")+Padl(aImport[nX][1],10,"0")) )
		nLocaliza := aScan(aArquivos, {|x| cValToChar(Val(x[1])) == aImport[nX][2]})
		If nLocaliza > 0
			For nY := 1 To Len(aArquivos[nLocaliza][2])
				aTexto    := CocatProc(StrTran(NoAcento(aArquivos[nLocaliza][2][nY])," ","_"))
				//cNomeArqv := aImport[nX][1]+"_"+aTexto[1][2]
				cNomeArqv := VerfConcat(aTexto[1][2], aImport[nX][1])
				cArqvNovo := aTexto[1][1]+cNomeArqv
				FRename(aArquivos[nLocaliza][2][nY], cArqvNovo)
				aArquivos[nLocaliza][2][nY] := cArqvNovo
				
				Processa( { || lRet := CpyT2S( cArqvNovo, Alltrim(MsDocPath()), .T. ) }, "Transferindo objeto...","Aguarde",.F.) 
				
				If lRet
					RecLock( "AC9", .T. ) 		
					AC9->AC9_FILIAL := xFilial( "AC9" )
					AC9->AC9_FILENT := xFilial( "NSZ" )
					AC9->AC9_ENTIDA := "NSZ"
					AC9->AC9_CODENT := xFilial("AC9")+NSZ->NSZ_COD
					AC9->AC9_CODOBJ := GetSXENum( "AC9", "AC9_CODOBJ" )
					AC9->AC9_OBJETO := cNomeArqv
					AC9->AC9_DESCRI := Substr(cNomeArqv,1,Len(cNomeArqv)-4)
					AC9->AC9_PRVIEW := "2"
					MsUnlock()
					ConfirmSX8()
					
					RecLock("ACB",.T.)
					ACB->ACB_FILIAL := xFilial("ACB")
					ACB->ACB_CODOBJ := GetSXENum( "ACB", "ACB_CODOBJ" )
					ACB->ACB_OBJETO := cNomeArqv
					ACB->ACB_DESCRI := Substr(cNomeArqv,1,Len(cNomeArqv)-4)
					MsUnlock()
					ConfirmSX8()
					
					lRet := .F.
				Else
					Alert("Não foi possível migrar o arquivo: "+cArqvNovo+" !!!! Verifique a origem do erro ou faça a importação manual.")
				EndIf
			Next nY
		EndIf
		
	EndIf
	
Next nX


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LeCSV
Le o arquivo CSV que contem o Numero do Processo e a Pasta
@author Guilherme Spadaccia
@since 17/04/2013
@version 1.0
/*/                
//-------------------------------------------------------------------
Function LeCSV(cDir)
Local cDirCSV    := cDir + "Pastas.CSV"
Local cLine      := ""
Local nHandler   := 0
Local nTamArq    := 0
Local aProc      := {}

nHandle   := FOpen(cDirCSV,64)
nLidosBco := 0

FSEEK(nHandle,0,0)
nTamArq:=FSEEK(nHandle,0,2)
FSEEK(nHandle,0,0)

While nLidosBco < nTamArq
	aLinha	   := LerLinha(nHandle)
	nLidosBco += aLinha[2]
	
	aAdd(aProc, {})
	aProc := Split(aLinha[1], ";", @aProc)
EndDo

Return aProc

//-------------------------------------------------------------------
/*/{Protheus.doc} LocPasta
Le os diretórios da pasta
@author Guilherme Spadaccia
@since 17/04/2013
@version 1.0
/*/                
//-------------------------------------------------------------------
Static Function LocPasta(cDir)
Local cDirAtu    := cDir
Local aArqDirR   := {}
Local aArqDir    := {}
Local aDocProc   := {}
Local nX         := 0

aArqDirR := DIRECTORY(Alltrim(cDir) + "*.*" , "D")

For nX := 3 To Len(aArqDirR)-1 //ignora os dois primeiros que são "." e ".." e o ultimo que é "pastas.csv" 
	Aadd(aArqDir,aArqDirR[nX][1])
Next nX
aArqDirR := {}

For nX := 1 To Len(aArqDir)
	Aadd(aDocProc,{Alltrim(aArqDir[nX]),LocArqv(Alltrim(cDir)+Alltrim(aArqDir[nX]))})
Next nX
aArqDir := {}

Return aDocProc

//-------------------------------------------------------------------
/*/{Protheus.doc} LocArqv
Le os arquivos da pasta
@author Guilherme Spadaccia
@since 17/04/2013
@version 1.0
/*/                
//-------------------------------------------------------------------
Static Function LocArqv(cDire)
Local aTemp :=  DIRECTORY(cDire + "\*.*" , "SD")
Local aRet  := {}
Local nX    := 0
For nX := 3 To Len(aTemp) //ignora os dois primeiros que são "." e ".."
	Aadd(aRet,cDire + "\" + aTemp[nX][1])
Next nX

aTemp := {}

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} NoAcento
Remove os acentos
@author Guilherme Spadaccia
@since 17/04/2013
@version 1.0
/*/                
//-------------------------------------------------------------------
Static Function NoAcento(cString)
Local cChar  := ""
Local nX     := 0 
Local nY     := 0
Local cVogal := "aeiouAEIOU"
Local cAgudo := "áéíóú"+"ÁÉÍÓÚ"
Local cCircu := "âêîôû"+"ÂÊÎÔÛ"
Local cTrema := "äëïöü"+"ÄËÏÖÜ"
Local cCrase := "àèìòù"+"ÀÈÌÒÙ" 
Local cTio   := "ãõ"
Local cCecid := "çÇ"

For nX:= 1 To Len(cString)
	cChar:=SubStr(cString, nX, 1)
	IF cChar$cAgudo+cCircu+cTrema+cCecid+cTio+cCrase
		nY:= At(cChar,cAgudo)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cCircu)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cTrema)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cCrase)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf		
		nY:= At(cChar,cTio)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr("ao",nY,1))
		EndIf		
		nY:= At(cChar,cCecid)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr("cC",nY,1))
		EndIf
	Endif
Next
For nX:=1 To Len(cString)
	cChar:=SubStr(cString, nX, 1)
	If Asc(cChar) < 32 .Or. Asc(cChar) > 123
		cString:=StrTran(cString,cChar,".")
	Endif
Next nX

Return cString

//-------------------------------------------------------------------
/*/{Protheus.doc} CocatProc
Retorna um array com o caminho do arquivo e o nome do arquivo.
@author Guilherme Spadaccia
@since 17/04/2013
@version 1.0
/*/                
//-------------------------------------------------------------------
Static Function CocatProc(cTexto)
Local aRet       := {}
Local cIni       := ""
Local cFim       := ""
Local cTxtBkp    := cTexto
Local nPos       := 0
Local nPosTot    := 0

While At("\",cTexto) != 0
	nPos   := At("\",cTexto)
	nPosTot+= nPos
	cTexto := Substr(cTexto,nPos+1)
EndDo
cFim := cTexto
cIni := Substr(cTxtBkp,1,nPosTot)
Aadd(aRet,{cIni,cFim})

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} VerfConcat
Não permite concatenar o prefixo do nome do arquivo se o mesmo ja estiver sido renomeado
@author Guilherme Spadaccia
@since 17/04/2013
@version 1.0
/*/                
//-------------------------------------------------------------------
Static Function VerfConcat(cNArqv, cPrefx)
Local cRet       := ""

If Alltrim(cPrefx) != Alltrim(Substr(cNArqv,1,At("_",cNArqv)-1))
	cRet := cPrefx + "_" + cNArqv
Else
	cRet := cNArqv
EndIf

Return cRet