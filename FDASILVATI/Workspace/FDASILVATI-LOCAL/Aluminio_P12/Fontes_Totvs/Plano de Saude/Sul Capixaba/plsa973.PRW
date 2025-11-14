#INCLUDE "plsa973.ch"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "PLSMGER.CH"    
#INCLUDE "PROTHEUS.CH"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
#DEFINE PLSMONEY "@E 99,999,999,999.99"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define de nome de arquivos 												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//#DEFINE TISVERS GetNewPar("MV_TISSVER","2.02.03")
#DEFINE _cTISTRAN "tissV"+StrTran(TISVERS,".","_")+".XSD"
#DEFINE _cTISGUIA "tissGuiasV"+StrTran(TISVERS,".","_")+".XSD"
#DEFINE _cTISCOMP "tissComplexTypesV"+StrTran(TISVERS,".","_")+".XSD"
#DEFINE _cTISSIMP "tissSimpleTypesV"+StrTran(TISVERS,".","_")+".XSD"

#define __aCdCri198 {"09Q","Habilita checagem DE/PARA TUSS!"}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define de pastas	  													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
STATIC TISVERS 	   := GetNewPar("MV_TISSVER","2.02.03")
STATIC cSemaforo   := "PLSXML973.SMF"
STATIC cFileTmp	   := "XMLTMP"
STATIC cDirRaiz	   := PLSMUDSIS( GetNewPar("MV_TISSDIR","\TISS\") )
STATIC cDirTemp	   := PLSMUDSIS( cDirRaiz+"TEMP\" )
STATIC cDirCaiEn   := PLSMUDSIS( cDirRaiz+"CAIXAENTRADA\" )
STATIC cDirCEBkp   := cDirCaiEn
STATIC cDirCaiSa   := PLSMUDSIS( cDirRaiz+"CAIXASAIDA\" )
STATIC cDirProce   := PLSMUDSIS( cDirRaiz+"PROCESSADOS\" )
STATIC cDirNaPro   := PLSMUDSIS( cDirRaiz+"NAOPROCESSADOS\" )
STATIC cDirSchema  := PLSMUDSIS( cDirRaiz+"SCHEMAS\" )
STATIC cDirLog	   := PLSMUDSIS( cDirRaiz+"LOG\" )
STATIC cDirUpload  := PLSMUDSIS( cDirRaiz+"UPLOAD\")
STATIC cDirDownld  := PLSMUDSIS( cDirRaiz+"DOWNLOAD\")
STATIC lOnline 	   := .F.
STATIC cDirOnl	   := "ONLINE\"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis Static														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
STATIC lLog 	  :=IiF(GetNewPar("MV_LOGSCHE","1")=="1",.T.,.F.)
STATIC cPerg	  := "PLS973" + Space(4)
STATIC lOkXml	  := .T.
STATIC lProcLog	  := .T.
STATIC aMatShema  := {}
STATIC cValHash   := ""
STATIC aMatCab	  := {}
STATIC aMatPre	  := {}
STATIC aMatOpe	  := {}
STATIC aMatEpi	  := {}
STATIC aResultado := {}
STATIC aMatBWT	  := {}
STATIC aUnMed	  := {}
STATIC cPrefANS   := Iif(TISVERS < "2.02.02" .OR. TISVERS >= "3" ,"ans:","ansTISS:")
STATIC lVerTISS   := Iif( AllTrim(TISVERS) >= "2.02.02" .AND. AllTrim(TISVERS) < "3",.T.,.F. )
STATIC aTipPart   := PlRConTPA()
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSA973   ЁAutor  Ё Alexander Santos            Ё Data Ё 17.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁFuncao principal													Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA973()
LOCAL aArea		:= GetArea()
LOCAL nI		:= 0
LOCAL aSays     := {}
LOCAL aButtons  := {}
LOCAL cCadastro := STR0001    //"ImportaГЦo de Guias no PadrЦo TISS"
LOCAL aMatDir   := {cDirRaiz,cDirTemp,cDirCaiEn,cDirCaiSa,cDirProce,cDirNaPro,cDirSchema,cDirLog }
PRIVATE lSxbBXX	:= .T.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Retorna ao diretorio original
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
cDirCaiEn := cDirCEBkp
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se as pastas base estao criadas e cria							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nI:=1 To  Len(aMatDir)
	If !ExistDir(aMatDir[nI])
		If MakeDir( aMatDir[nI] ) <> 0
			MsgAlert(STR0002+aMatDir[nI]+STR0003)//"ImpossМvel criar diretorio ( "###" ) "
			Return
		EndIf
	EndIf
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Says																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aSays,STR0004) //"Esta opГЦo permite a importaГЦo de guias no PadrЦo TISS."
AADD(aSays,"")
AADD(aSays,STR0005) //"Clique no botЦo OK para iniciar o processamento"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe janela de processamento                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If GetRpoRelease()=="R1.1"
    tNewProcess():New("PLSA973","ImportaГЦo TISS",{|oSelf|ProcTiss(cDirCaiEn,oSelf)},cCadastro,"",,.F.,,,.T.,.T. )
Else
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta botoes para janela de processamento                                Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|| Processa( {|| Pergunte(cPerg,.F. ),PLSA973PRO(cDirCaiEn) }, STR0006,STR0006,.F. ) } } )//"Processando ImportaГЦo"###"Processando ImportaГЦo"
	AADD(aButtons, { 2,.T.,{|| FechaBatch() } } )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Exibe janela de processamento                                            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	FormBatch( cCadastro, aSays, aButtons,,250 )
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
RestArea(aArea)
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSA973PROЁAutor  Ё Alexander Santos            Ё Data Ё 17.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁImportacao de notas padrao TISS									Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA973PRO(cDirFiles,cDirOnline,lOnL,cSforo,cFTmp,lFileUniq,cTissVerOn)
LOCAL cCodPeg 		:= MV_PAR01
LOCAL cCodRda		:= AllTrim(MV_PAR04)
LOCAL aRet			:= {}
DEFAULT cDirOnline 	:= cDirOnl
DEFAULT lOnL	  	:= lOnline
DEFAULT cSforo      := cSemaforo
DEFAULT cFTmp       := cFileTmp
DEFAULT lFileUniq	:= .F.
DEFAULT cTissVerOn := ""

If lOnL
	cCodPeg := ""
	cCodRda := ""
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Redefine o STATIC														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
lOnline   := lOnL
cSemaforo := cSforo
cFileTmp  := cFTmp
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se for on-line redefino as pastas										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lOnL .And. At(cDirOnline,cDirProce)==0
	cDirOnl		:= cDirOnline
	cDirCaiEn	:= StrTran(cDirCaiEn,cDirRaiz,cDirRaiz+cDirOnl)
	cDirCaiSa	:= StrTran(cDirCaiSa,cDirRaiz,cDirRaiz+cDirOnl)
	cDirProce	:= StrTran(cDirProce,cDirRaiz,cDirRaiz+cDirOnl)
	cDirNaPro  	:= StrTran(cDirNaPro,cDirRaiz,cDirRaiz+cDirOnl)
	cDirLog		:= StrTran(cDirLog,cDirRaiz,cDirRaiz+cDirOnl)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Se nao for online
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !lOnline

	Processa( {|| ProcTiss(cDirFiles,,lFileUniq,cCodRda) }, STR0007,STR0008,.F. )//"Processando"###"Aguarde..."
Else
	cFileXML := cDirFiles
	cFileDel  := SubStr(SubStr(cFileXml,Rat(PLSMUDSIS("\"),cFileXml)+1,Len(cFileXml)),Rat("_",cFileXml)-Rat(PLSMUDSIS("\"),cFileXml),1)
	aRet := ProcTiss(cDirFiles,nil,lFileUniq,cCodRda,nil,nil,nil,cTissVerOn)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return aRet
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  ЁProcTiss Ё Autor Ё Alexander Santos     Ё Data Ё 17.03.2007 Ё╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Processa a importacao de guias Padrao TISS                 Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function ProcTiss(cDirFiles,oSelf,lFileUniq,cRdaPath,l974,oProcess,cCodPeg,cTissVerBXX)
LOCAL nFor,nPos,nX,nI,nY
LOCAL nQtdFiles   := 0
LOCAL cFileTISS   := ""
LOCAL cFileHas	  := ""
LOCAL cArqRet	  := ""
LOCAL cMsg		  := ""
LOCAL cDatHor	  := ""
LOCAL cMsgCri	  := ""
LOCAL nIniSeg	  := Seconds()
LOCAL aFiles      := {}
LOCAL aAux        := {}
LOCAL aResGeral   := {}
LOCAL cOldRaiz    := cDirRaiz
LOCAL bBlockXml   := nil
LOCAL cTipoGlosa  := ""
PRIVATE l974Xml	  := .f.
DEFAULT lFileUniq := .F.
DEFAULT oSelf	  := nil
DEFAULT l974	  := .f.
DEFAULT oProcess  := nil
DEFAULT cCodPeg	  := ""
DEFAULT cTissVerBXX := ""

If !Empty(cTissVerBXX)
	TISVERS := cTissVerBXX // atualizo a versao da TISS para o arquivo, usado a partir da TISS 3 q desconsidera o parametro MV_TISVER
EndIf

l974Xml := l974
if l974Xml
	lOkXml 	:= .T.
endIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Retorna ao diretorio original
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !lOnline
	cDirCaiEn := cDirCEBkp
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Diretorio informado pelo usuario
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
if !l974Xml
	If !Empty(MV_PAR03) .or. lOnline
		If !lOnline
			cDirRaiz   := PLSMUDSIS(AllTrim(MV_PAR03) + Iif(Right(MV_PAR03,1) != PLSMUDSIS('\'),'\',''))
		Endif
		cDirTemp   := PLSMUDSIS(StrTran(cDirTemp,cOldRaiz,cDirRaiz))
		cDirCaiEn  := PLSMUDSIS(StrTran(cDirCaiEn,cOldRaiz,cDirRaiz) + If(!Empty(cRdaPath),cRdaPath + "\" ,""))
		cDirFiles  := PLSMUDSIS(StrTran(cDirFiles,cOldRaiz,cDirRaiz) + If(!Empty(cRdaPath),cRdaPath + "\" ,""))
		cDirCaiSa  := PLSMUDSIS(StrTran(cDirCaiSa,cOldRaiz,cDirRaiz))
		cDirProce  := PLSMUDSIS(StrTran(cDirProce,cOldRaiz,cDirRaiz))
		cDirNaPro  := PLSMUDSIS(StrTran(cDirNaPro,cOldRaiz,cDirRaiz))
		cDirSchema := PLSMUDSIS(StrTran(cDirSchema,cOldRaiz,cDirRaiz))
		cDirLog    := PLSMUDSIS(StrTran(cDirLog,cOldRaiz,cDirRaiz))
		aMatDir    := {cDirRaiz,cDirTemp,cDirCaiEn,cDirCaiSa,cDirProce,cDirNaPro,cDirSchema,cDirLog}
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se as pastas base estao criadas e cria							 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		For	nI:=1 To  Len(aMatDir)
			If !ExistDir(aMatDir[nI])
				If MakeDir( aMatDir[nI] ) <> 0
					If !lOnline
						MsgAlert(STR0002+aMatDir[nI]+STR0003)//"ImpossМvel criar diretorio ( "###" ) "
						Return
					Else
						Return {STR0002+aMatDir[nI]+STR0003}
					Endif
				EndIf
			EndIf
		Next

	ElseIf !Empty(cRdaPath)

		cDirCaiEn := PLSMUDSIS(cDirCaiEn + cRdaPath + "\")
		cDirFiles := PLSMUDSIS(cDirFiles + cRdaPath + "\")
	EndIf
else
	cDirTemp   := PLSMUDSIS(StrTran(cDirTemp,cOldRaiz,cDirRaiz))
	cDirCaiEn  := PLSMUDSIS(StrTran(cDirCaiEn,cOldRaiz,cDirRaiz) + cRdaPath + "\")
	cFileTISS  := PLSMUDSIS(cDirFiles)
	cDirCaiSa  := PLSMUDSIS(StrTran(cDirCaiSa,cOldRaiz,cDirRaiz))
	cDirProce  := PLSMUDSIS(StrTran(cDirProce,cOldRaiz,cDirRaiz))
	cDirNaPro  := PLSMUDSIS(StrTran(cDirNaPro,cOldRaiz,cDirRaiz))
	cDirSchema := PLSMUDSIS(StrTran(cDirSchema,cOldRaiz,cDirRaiz))
	cDirLog    := PLSMUDSIS(StrTran(cDirLog,cOldRaiz,cDirRaiz))
endIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se os arquivos de Shema existem								 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
if !l974Xml
	If !File(cDirSchema+_cTISTRAN)
	   cMsg += _cTISTRAN+","
	EndIf
	If !File(cDirSchema+_cTISGUIA)
	   cMsg += _cTISGUIA+","
	EndIf
	If !File(cDirSchema+_cTISCOMP)
	   cMsg += _cTISCOMP+","
	EndIf
	If !File(cDirSchema+_cTISSIMP)
	   cMsg += _cTISSIMP+","
	EndIf
	If !Empty(cMsg)
	    If !lOnline
		    MsgAlert(STR0009+SubStr(cMsg,1,( Len(cMsg)-1 ) )+STR0010)//"Arquivo(s) de Schemas nЦo encontrado(s) ( "###" )"
		    Return
		Else
			Return {STR0009+SubStr(cMsg,1,( Len(cMsg)-1 ) )+STR0010}//"Arquivo(s) de Schemas nЦo encontrado(s) ( "###" )"
		EndIf
	EndIf
eNDIF

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Aquivos xml	da caixa de entrada											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
if !l974Xml
	If !lFileUniq
		aFiles := Directory( cDirFiles+STR0011 )  //"*.XML"
	Else
		aFiles := Directory( cDirFiles )
	EndIf
	nQtdFiles := Len(aFiles)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se o arquivo de log existe e renomeia							 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If File(cDirLog+STR0012)  //"XMLLOG.TXT"
		cArLgOri := cDirLog+STR0012
		If !Empty(mv_par01)
			cArLgDes := AllTrim(cDirLog+STR0013+PlsIntPad()+MV_PAR01+STR0015)
		Else
			cArLgDes := AllTrim(cDirLog+STR0013+DtoS(Date())+StrTran(Time(),STR0014,"")+STR0015)
		EndIf
		If fREname(cArLgOri,cArLgDes) == -1//"XMLLOG.TXT"
			If !lOnline
			   MsgAlert(STR0016)//"ImpossМvel renomear arquivo de LOG ( XMLLOG.TXT )"
			   Return
			EndIf
		EndIf
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё REGUA																	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !lOnline
		If GetRpoRelease()=="R1.1"
			oSelf:SetRegua1(nQtdFiles)
		Else
			ProcRegua(nQtdFiles)
		EndIf
	EndIf
else
	nQtdFiles := 1
endIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Carregando																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nQtdFiles > 0
	If (TISVERS < "3")
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta Schemas															 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If Len(aMatShema) == 0
			if !l974Xml
				If !lOnline
					If GetRpoRelease()=="R1.1"
			           oSelf:incRegua1(STR0017) //"Aguarde carregando Schemas..."
					Else
						IncProc(STR0017)  //"Aguarde carregando Schemas..."
						ProcessMessage()
					Endif
				EndIf
			endIf
			aMatShema := PLSMMATSXD(cCodPeg)
			If !Empty(aMatShema[1])
				If !lOnline
				    MsgAlert(aMatShema[1])
				    Return
				Else
				    Return {aMatShema[1]}
				EndIf
			Else
				aMatShema  := aMatShema[2]
				aMatCab	   := {}
				aMatPre	   := {}
				aMatOpe	   := {}
				aMatEpi	   := {}
			EndIf
		EndIF
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta matriz do cabecalho com base no schema							 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If Len(aMatCab) == 0
		    If ( nPos := aScan( aMatShema,{|x|Upper(x[1])=="CABECALHO"} ) ) > 0
		        For nI:=1 To Len(aMatShema[nPos])
		            If ValType(aMatShema[nPos,nI]) == "A"
		               For nX:=1 To Len(aMatShema[nPos,nI])
			               AaDd(aAux,aMatShema[nPos,nI,nX])
			           Next
		            Else
		               AaDd(aAux,aMatShema[nPos,nI])
		            EndIf
		        Next
				aMatCab := aAux
			Else
				cMsg += STR0018+Chr(10) //"NЦo foi possМvel encontrar o cabeГalho no schema"
			EndIf
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta matriz do operadoraparaprestadro com base no schema				 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If Len(aMatOpe) == 0
		    If ( nPos := aScan( aMatShema,{|x|Upper(x[1])=="OPERADORAPARAPRESTADOR_OP_CH"} ) ) > 0
			    aMatShema[nPos,1] := SubStr(aMatShema[nPos,1],1,Len(aMatShema[nPos,1])-3)
				aMatOpe := aMatShema[nPos]
			Else
				cMsg += STR0019+Chr(10)//"Mensagens da operadora nЦo encontrada no schema"
			EndIf
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta matriz do prestadorparaoperadora com base no schema				 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If Len(aMatPre) == 0
		    If ( nPos := aScan( aMatShema,{|x|Upper(x[1])=="PRESTADORPARAOPERADORA_OP_CH"} ) ) > 0
			    aMatShema[nPos,1] := SubStr(aMatShema[nPos,1],1,Len(aMatShema[nPos,1])-3)
				aMatPre := aMatShema[nPos]
			Else
				cMsg += STR0020+Chr(10)  //"NЦo foi possМvel encontrar Mensagens do prestador no schema"
			EndIf
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta matriz de epilogo com base no schema				 				 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If Len(aMatEpi) == 0
		    If ( nPos := aScan( aMatShema,{|x|Upper(x[1])=="EPILOGO"} ) ) > 0
				aMatEpi := aMatShema[nPos]
			Else
				cMsg += STR0021+Chr(10) //"NЦo foi possМvel encontrar o epilogo no schema"
			EndIf
		EndIf
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processando arquivos xml												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Empty(cMsg)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Carrega Matriz															 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If Len(aMatBWT) == 0
			BWT->( DbGoTop() )
			BWT->( DbSeek(Xfilial("BWT")))
			While !BWT->( Eof() ) .AND. xFilial("BWT") == BWT->BWT_FILIAL
				AaDd(aMatBWT,{ BWT->BWT_CODOPE,BWT->BWT_CODPAR,BWT->BWT_CODEDI } )
			BWT->( DbSkip()	)
			EndDo
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Carrega Matriz															 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aUnMed := PLSXBKC()
		EndIf
		if !l974Xml
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Processamento dos arquivo												 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			For nFor := 1 To Len(aFiles)
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Segue no processamento do arquivo										 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				lOkXml := .T.
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Nome do arquivo															 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			    cFileTISS := Lower( AllTrim(aFiles[nFor,1]) )
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Log do arquivo															 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				PLSLOGX(STR0022+DtoC( Date() )+STR0023+Time()+STR0003+" - ["+Iif(!ISSRVUNIX(),"SO Windows","SO Linux")+"]",,.F.)//"Inicio do Processamento ( "###" - "###" ) "
				PLSLOGX("",,.F.)
				PLSLOGX("",,.F.)
				PLSLOGX(STR0024+cFileTISS+STR0003,,.F.) //"Arquivo ("###" ) "
				PLSLOGX("",,.F.)
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica se a sequencia foi informada									 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				cFileSeq := SubStr(SubStr(cFileXml,Rat(PLSMUDSIS("\"),cFileXml)+1,Len(cFileXml)),1,Rat("_",cFileXml)-Rat(PLSMUDSIS("\"),cFileXml)-1)
				If !lOnline // no online isso nao eh necessario pois quem monta o arquivo sou eu
					If Val(cFileSeq) == 0 .or. Len(cFileSeq) > 20 .or. Len(cFileSeq) <= 0
						PLSLOGX("Numero sequencial no nome do arquivo invalido ( "+cFileTISS+" ) ",.F.)
						cMsg := "Numero sequencial no nome do arquivo invalido ( "+cFileTISS+" ) "
			      	EndIf
				Endif
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica delimitador													 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			 	cFileHas  := AllTrim( SubStr(SubStr(cFileXml,Rat(PLSMUDSIS("\"),cFileXml)+1,Len(cFileXml)),Rat("_",cFileXml)-Rat(PLSMUDSIS("\"),cFileXml)+1,Rat(".",cFileXml)-Rat("_",cFileXml)-1) )
				If !lOnline// no online isso nao eh necessario pois quem monta o arquivo sou eu
					If cFileDel <> "_"
						PLSLOGX(STR0026+cFileTISS+STR0003,.F.)//"Delimitador nЦo encontrado no nome do arquivo ( "###" ) "  
						cMsg := STR0026+cFileTISS+STR0003
				    EndIf
				Endif
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Vefica hash contido no arquivo											 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			    cFileHas  := AllTrim( SubStr(SubStr(cFileXml,Rat(PLSMUDSIS("\"),cFileXml)+1,Len(cFileXml)),Rat("_",cFileXml)-Rat(PLSMUDSIS("\"),cFileXml)+1,Rat(".",cFileXml)-Rat("_",cFileXml)-1) )
				If !lOnline// no online isso nao eh necessario pois quem monta o arquivo sou eu
					If Len(cFileHas) <> 32
						PLSLOGX(STR0027+cFileTISS+" ) ",.F.)// " ) " "Tamanho do hash no nome do arquivo invalido ( " 
						cMsg := STR0027+cFileTISS+" ) "
				    EndIf
				Endif
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Processamento															 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If lOkXml
				    cDatHor := AllTrim(DtoS(aFiles[nFor,3]))+AllTrim(StrTran(aFiles[nFor,4],":",""))
				    If !lOnline
					    If GetRpoRelease()=="R1.1"
					    	oSelf:incRegua1(STR0028+cFileSeq+STR0029+AllTrim(Str((nFor*100)/nQtdFiles,3))+STR0030)//"Arquivo "###"...  "###"% concluМdo"
					    Else
						    IncProc(STR0028+cFileSeq+STR0029+AllTrim(Str((nFor*100)/nQtdFiles,3))+STR0030)//"Arquivo "###"...  "###"% concluМdo"
							ProcessMessage()
					    Endif
					EndIf
				    cArqRet := ProcFile(cFileTISS,cDatHor,cFileHas)
				    If cArqRet == nil
						lOkXML := .F.
					Endif
				Else
			   		If Empty(cMsg)
			   			cMsg := STR0031 //"Nenhum arquivo XML encontrado para processamento"
					Endif
					PLSGRVARQ(cFileTISS,cCodPeg)
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Log de Termino															 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				PLSLOGX("",,.F.)
				PLSLOGX(STR0032+Time()+STR0033+AllTrim( Str( (Seconds()-nIniSeg)/60,12,3) )+" )",,.F.) //"Fim do Processamento ( "###" ) DuraГЦo ( "
				PLSLOGX("",,.F.)
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica retorno														 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				For nY:=1 To Len(aResultado)
					AaDd(aResGeral,aResultado[nY])
				Next
				aResultado := {}
			Next
		else
			cArqRet := ProcFile(cFileTISS,cDatHor,cFileHas,oProcess,cCodPeg,l974)
			If cArqRet == nil
				lOkXML := .F.
			Endif
		endIf
	Else
		If !lOnline
		    MsgAlert(cMsg)
		    Return
		Else
			Return {cMsg}
		EndIf
	EndIf

	if !l974Xml
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁResultado																 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If nQtdFiles == 0 .And. !lOnline
		   PutHelp("PPLSA973FIL",{STR0034,STR0035},{},{},.f.)//"NЦo foi encontrado arquivos no    "###"diretСrio informado."
		   PutHelp("SPLSA973FIL",{STR0036,STR0037},{},{},.f.)//"Confira o diretСrio    "###"informado."
		   Help("",1,"PLSA973FIL")
		Else
	  		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё LOG em arquivo															 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If lLog
				For nI:=1 To Len(aResGeral)
					PLSLOGFIL( aResGeral[nI,1],cDirLog+STR0012 )  //"XMLLOG.TXT"

					If lOnline
						If aResGeral[nI,2] == 4
							cMsg += AllTrim(aResGeral[nI,1])+", "
						EndIf

						If aResGeral[nI,4]
							If 'NUM. GUIA PRESTADOR' $ AllTrim(aResGeral[nI,1])
								cMsgCri += Chr(13) + AllTrim(StrTran(aResGeral[nI,1],"Tiss    -","") ) + Chr(13) + Chr(13)
							Else
								cMsgCri += AllTrim(StrTran(aResGeral[nI,1],"Tiss    -","") ) + Chr(13)
							EndIf
						EndIf

						If !Empty(aResGeral[nI,5])
							cTipoGlosa := aResGeral[nI,5]
						EndIf
					EndIf
				Next
				cMsg := Left(cMsg,Len(cMsg)-2)
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			//ЁMarca como processado - RDA E ARQUIVO
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			If lOkXml .And. !Empty(MV_PAR04)
				PLSXMLPRO(MV_PAR04,cFileTISS)//BXX_STATUS=3=Processado
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁMostra as criticas														 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If !lOnline
			   	PlsCriGen(aResGeral, { {STR0038,"@C",1000} } , STR0039,,,,,,,,,,,,,,,,,,,,TFont():New("Courier New",7,14,,.F.,,,,.F.,.F.))	     //"Status"###"  Resultado "
			EndIf
		Endif
	endIf
Else
   If !lOnline
   		MsgAlert(STR0031)//"Nenhum arquivo XML encontrado para processamento"
   Else
   		cMsg := STR0031  //"Nenhum arquivo XML encontrado para processamento"
   EndIf
EndIf
if !l974Xml
	If !lOnline
		If GetRpoRelease()=="R1.1" .and. lArqTiss
		 	oSelf:SaveLog("Processamento XML Realizado!")
		Endif
	EndIf
endIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды



//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return {cMsg,cArqRet,cMsgCri,lOkXML,cTipoGlosa}
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁProcFile  ЁAutor  Ё Alexander Santos            Ё Data Ё 22.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁProcessa a importacao do XML										Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
static Function ProcFile(cFileTISS,cDatHor,cFileHas,oProcess,cCodPeg,l974)
LOCAL nI,nY,nPos,nH
LOCAL oXml      := NIL
LOCAL lCriDir	:= .T.
LOCAL cArqRet   := ""
LOCAL cNameSpace:= ""
LOCAL cNameEleme:= ""
LOCAL cErro  	:= ""
LOCAL cAviso 	:= ""
LOCAL cXmlLay   := ""
LOCAL cCodRda   := ""
LOCAL cFileGrv	:= ""
LOCAL cStrNew	:= ""
LOCAL cEncod 	:= ""
LOCAL aRet		:= {}
LOCAL aMatXCab	:= {}
LOCAL aMatXPre	:= {}
LOCAL aMatXEpi	:= {}
LOCAL aMatAux	:= {}
LOCAL bBlockXml   := nil
DEFAULT cFileHas:= ""
DEFAULT cDatHor := ""
DEFAULT cCodPeg	:= ""
DEFAULT l974	:= .F.

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Abre o arquivo															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFileSeq := SubStr(SubStr(cFileTISS,Rat(PLSMUDSIS("\"),cFileTISS)+1,Len(cFileTISS)),1,Rat("_",cFileTISS)-Rat(PLSMUDSIS("\"),cFileTISS)-1)
cFileDel := SubStr(SubStr(cFileTISS,Rat(PLSMUDSIS("\"),cFileTISS)+1,Len(cFileTISS)),Rat("_",cFileTISS)-Rat(PLSMUDSIS("\"),cFileTISS),1)
cFileHas := AllTrim( SubStr(SubStr(cFileTISS,Rat(PLSMUDSIS("\"),cFileTISS)+1,Len(cFileTISS)),Rat("_",cFileTISS)-Rat(PLSMUDSIS("\"),cFileTISS)+1,Rat(".",cFileTISS)-Rat("_",cFileTISS)-1) )
oXml := XmlParserFile(cDirCaiEn+cFileSeq+cFileDel+cFileHas+".xml","_",@cErro,@cAviso)
If !Empty(cErro)
	If !lOnline
		msgstop(cErro)
	Else
		conout(cErro)
	Endif
	return nil
Endif
If !Empty(cAviso)
	If !lOnline
		msgstop(cAviso)
	Else
		conout(cErro)
	Endif
	return nil
Endif
cEncod := SubStr(MemoRead(cDirCaiEn+cFileTISS),20,30)
If ( nPos := At( 'utf',Lower(cEncod) ) ) > 0
	cEncod := Upper(SubStr(cEncod,nPos,5))
ElseIf ( nPos := At( 'iso',Lower(cEncod) ) ) > 0
	cEncod := Upper(SubStr(cEncod,nPos,10))
Else
	cEncod	:= "ISO-8859-1"
EndIf

aMatAux 	:= classDataArr(oXml)
nPos 		:= ( At("_",SubStr( aMatAux[Len(aMatAux),1],2 ) )+1 )
cNameSpace 	:= Upper( SubStr( aMatAux[Len(aMatAux),1],1,nPos ) )
cNameEleme 	:= Upper( SubStr( aMatAux[Len(aMatAux),1],(nPos+1) ) )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Estrutura bruta															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oObjXml := XmlChildEx(oXml,cNameSpace+cNameEleme)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica cabecalho														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If XmlNodeExist(oObjXml,cNameSpace+"CABECALHO")
	If ValType( &( "oObjXml:"+cNameSpace+"CABECALHO" ) ) == "O"
		aAux := PLSMONSTR( PLSAJMAT(cNameSpace, classDataArr( &( "oObjXml:"+cNameSpace+"CABECALHO" ) ) ) ,Len(cNameSpace) )
		AaDd( aMatXCab,"CABECALHO" )
		For nI:=1 To Len(aAux)
			AaDd(aMatXCab,aAux[nI])
		Next
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica Mensagem														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If XmlNodeExist(oObjXml,cNameSpace+"PRESTADORPARAOPERADORA")
	If ValType( &( "oObjXml:"+cNameSpace+"PRESTADORPARAOPERADORA" ) ) == "O"
		aMatXPre := { "PRESTADORPARAOPERADORA",PLSMONSTR( PLSAJMAT(cNameSpace, classDataArr( &( "oObjXml:"+cNameSpace+"PRESTADORPARAOPERADORA" ) ) ) ,Len(cNameSpace) )[1] }
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica Epilogo														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If XmlNodeExist(oObjXml,cNameSpace+"EPILOGO")
	If ValType( &( "oObjXml:"+cNameSpace+"EPILOGO" ) ) == "O"
		aMatXEpi := { "EPILOGO",PLSMONSTR( PLSAJMAT(cNameSpace, classDataArr( &( "oObjXml:"+cNameSpace+"EPILOGO" ) ) ) ,Len(cNameSpace) )[1] }
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё NЦo tem erros na matriz static aresultado continua						 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
lSlvOk := lOkXml
If lOkXml
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processamento															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	lSlvOk := lOkXml
	If (TISVERS >= "3")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta um array do arquivo XML com as tags seus caminhos e valores	       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aMatAux := PXMLTOARR(aMatAux)
	EndIf

	aRet := PLSTPTRAN(cFileTISS,cDatHor,aMatXCab,aMatXPre,aMatXEpi,cFileHas,oProcess,cCodPeg,lSlvOk,aMatAux)
	If Empty(aRet[1])
		lSlvOk := .F.
	Endif
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processamento com controle de transaГЦo									 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lSlvOk
	if !l974Xml
		If !lOnline
			If GetRpoRelease()=="R1.1"
				oSelf:incRegua1("Preparando arquivo de retorno...")
			Else
				IncProc("Preparando arquivo de retorno...")
				ProcessMessage()
			Endif
		Endif
		nH := PLSAbreSem(cSemaforo)
		FErase(PLSMUDSIS(cDirTemp+cFileTmp))
		//Se o retorno do PLSTPTRAN tiver somente uma posicao no array pode ser o xml de retorno caso o cliente mude a funcao da validacao na BVR
		If (TISVERS >= "3" .AND. Len(aRet) == 1)
			cArqRet := aRet[1]
		Else
			cArqRet := PLSPROCRES(aRet,cEncod,,,,,,,,,aMatAux)
		EndIf
		PLSFechaSem(nH,cSemaforo)
	endIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verfica se a pasta existe e processamento e move para processado ou nao  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSGRVARQ(PLSMUDSIS(cFileTISS),cCodPeg)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oXml := nil
oObjXml := nil
DelClassIntF()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rorina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return cArqRet
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSGRVARQ ЁAutor  Ё Alexander Santos            Ё Data Ё 12.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁMove o arquivo para pasta de processado ou nao proc				Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSGRVARQ(cFileTISS,cCodPeg)
LOCAL cNameDir	:= ""
DEFAULT cCodPeg	:= ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se nao teve critica fatal move para processado							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lOkXml
    cNameDir := cDirProce+DtoS( Date() )
	If !ExistDir(cNameDir)
		If MakeDir( cNameDir ) <> 0
			PLSLOGX(STR0002+cNameDir+STR0003,.F.) //"ImpossМvel criar diretorio ( "###" ) "
		EndIf
	EndIf
Else
	cNameDir := cDirNaPro+DtoS( Date() )
	If !ExistDir(cNameDir)
		If MakeDir( cNameDir ) <> 0
			PLSLOGX(STR0002+cNameDir+STR0003,.F.) //"ImpossМvel criar diretorio ( "###" ) "
		EndIf
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Coloca o arquivo em processado ou naoprocessado							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !File(PLSMUDSIS( cNameDir+"\"+cFileTISS ) )
	If fREname( cDirCaiEn+cFileTISS , PLSMUDSIS( cNameDir+"\"+cFileTISS ) ) == -1
	   PLSLOGX(STR0049+PLSMUDSIS( cNameDir+"\"+cFileTISS )+STR0010,.F.)//"ImpossМvel mover o arquivo de processamento para a pasta ( "###" )"
	EndIf
Else
	If fREname( cDirCaiEn+cFileTISS , PLSMUDSIS( cNameDir+"\"+DtoS(Date())+StrTran(Time(),":","")+cFileTISS ) ) == -1
	   PLSLOGX(STR0049+PLSMUDSIS( cNameDir+"\"+DtoS(Date())+StrTran(Time(),":","")+cFileTISS )+STR0003,.F.)//"ImpossМvel mover o arquivo de processamento para a pasta ( "###" ) "
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rorina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPLSAJMAT  ЁAutor  Ё Alexander Santos            Ё Data Ё 12.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁAjusta matriz bruta                                               Ё╠╠
╠╠Ё          ЁcTipoGlosa reprasenta o SimpleType dm_tipoGlosa                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSLOGX(cMsg,lXml,lTpCri,lCrit,cTipoGlosa)
LOCAL nTpCri  	:= 0
DEFAULT lTpCri 	:= .T.
DEFAULT lXml	:= .T.
DEFAULT lCrit	:= .F.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retira abertura e fechamento de tag xml									 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cMsg := StrTran(StrTran(StrTran(cMsg,'->','-'),'<',' '),'>',' ')
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variavel que define o processamento de um arquivo						 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lOkXml
	lOkXml := lXml
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Defini se a critica e fatal ou informativa								 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lTpCri
	If lXml
	   nTpCri := 2
	Else
	   nTpCri := 4
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Ajusta informacao de criticas											 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nTpCri <> 0 .And. AsCan( aResultado,{|x|x[2] == nTpCri} ) == 0
	    If nTpCri == 2
			AaDd(aResultado, { "",1,Len(aResultado),lCrit,cTipoGlosa } )
			AaDd(aResultado, { STR0050,1,Len(aResultado),lCrit,cTipoGlosa } ) //"***** InformaГУes *****"
			AaDd(aResultado, { "",1,Len(aResultado),lCrit,cTipoGlosa } )
		Else
			AaDd(aResultado, { "",3,Len(aResultado),lCrit,cTipoGlosa } )
			AaDd(aResultado, { STR0051,3,Len(aResultado),lCrit,cTipoGlosa } ) //"***** Tipo de critica que nЦo processa o arquivo *****"
			AaDd(aResultado, { "",3,Len(aResultado),lCrit,cTipoGlosa } )
		EndIf
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Alimenta a matriz de log												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AaDd(aResultado, { cMsg,nTpCri,Len(aResultado),lCrit,cTipoGlosa } )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rorina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSAJMAT  ЁAutor  Ё Alexander Santos            Ё Data Ё 12.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁAjusta matriz bruta												Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSAJMAT(cNameSpace,aMat)
LOCAL nI
LOCAL aMatAux := {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ajusta matriz com base no elementname									 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nI:=1 To Len(aMat)
    If At(cNameSpace,aMat[nI,1]) > 0
		AaDd(aMatAux,aMat[nI])
	EndIf
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rorina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(aMatAux)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSMMATSXDЁAutor  Ё Alexander Santos            Ё Data Ё 12.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁMonta matriz geral dos elementos do schema						Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSMMATSXD(cCodPeg)
LOCAL nI,nY
LOCAL cErro	    := ""
LOCAL aMTisTran	:= {}
LOCAL aMTisGuia := {}
LOCAL aMTisComp := {}
LOCAL aMTisSimp := {}
LOCAL aMatTiss  := {}
LOCAL bBlockXml   := nil
DEFAULT cCodPeg := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento dos tipos complexos											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aMTisTran := PLSMONXSD(cDirSchema+_cTISTRAN,cCodPeg)
cErro	  := aMTisTran[1]
If Empty(cErro)
	aMTisGuia := PLSMONXSD(cDirSchema+_cTISGUIA,cCodPeg)
	cErro	  := aMTisGuia[1]
	If Empty(cErro)
		aMTisComp := PLSMONXSD(cDirSchema+_cTISCOMP,cCodPeg)
		cErro     := aMTisComp[1]
		If Empty(cErro)
			aMTisSimp := PLSMONXSD(cDirSchema+_cTISSIMP,cCodPeg)
			cErro     := aMTisSimp[1]
		EndIf
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta matriz guias tiss													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Empty(cErro)
    For nI:=1 To Len(aMTisTran[2])
	    aMatTiss := PLSMATGUI(aMTisTran[2,nI],aMTisTran[2],aMTisGuia[2],aMTisComp[2],aMTisSimp[2],cCodPeg)
	Next
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ordena																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aMatTiss) > 0
	aMatTiss := aSort( aMatTiss[2],,, { |x, y| x[1] < y[1] } )
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё LogFil das Transacoes													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lLog .And. Empty(cDirOnl) .And. !File(cDirLog+STR0052)  //"GUIAS.TXT"
	PLSLOGFIL( "MENSAGEMTISS" , cDirLog+STR0052 )  //"GUIAS.TXT"
	cTab := Space(2)
	For nI:=1 To Len(aMatTiss)
		aMatNiv := aMatTiss[nI]
		PLSLOGFIL( STR0053 , cDirLog+STR0052 )  //### //"-----------------------------------------------------"###"GUIAS.TXT"
		PLSIMPGT( aMatNiv,cTab )
	Next
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rorina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( { cErro,aMatTiss } )
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o	 ЁPLSMATGUI Ё Autor Ё Alexander		        Ё Data Ё 15/05/07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Monta matriz tiss										  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function PLSMATGUI(aMat,aMatT,aMatG,aMatC,aMatS,cCodPeg)
LOCAL nI
LOCAL lCh		:= .F.
LOCAL cString	:= ""
LOCAL cStringP	:= ""
DEFAULT cCodPeg   := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta matriz de elementos											   	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ValType(aMat) == "A"
	For nI:=1 To Len(aMat)
		If ValType(aMat[nI]) <> "A"
			cString := aMat[nI]
			If At(cPrefANS,cString) > 0 .Or. At(":ct",cString) > 0
				cStringP := SubStr( cString,Iif(lVerTISS,9,5),Len(cString) )
				lCh 	 := .F.
				aMatAux  := PLSFINDTIS( cStringP,aMatT,aMatG,aMatC,aMatS,@lCh,cCodPeg )
				If Len(aMatAux) == 1 .And. ValType(aMatAux[1]) == "A"
				   aMatAux := aMatAux[1]
				EndIf
				If lCh .And. nI>1
				   aMat[(nI-1)] += "_CH"
				EndIf
				If lCh .And. Len(aMat)>=(nI+1) .and. ValType(aMat[(nI+1)]) == "A"
					aMat[(nI+1),1] += "_NC"
				EndIf
			    aMat[nI] := aMatAux
				PLSMATGUI( aMat[nI],aMatT,aMatG,aMatC,aMatS,cCodPeg )
			EndIf
		Else
			PLSMATGUI( aMat[nI],aMatT,aMatG,aMatC,aMatS,cCodPeg )
		EndIf
	Next
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(aMat)
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o	 ЁPLSFINDTISЁ Autor Ё Alexander		        Ё Data Ё 15/05/07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Acha a descricao na matriz								  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function PLSFINDTIS(cDescri,aMatT,aMatG,aMatC,aMatS,lCh,cCodPeg)
LOCAL nI,nY
LOCAL cString := ""
LOCAL cStringP:= ""
LOCAL nPos 	  := 0
LOCAL nPosCh  := 0
LOCAL aRetMat := {}
LOCAL aRetAux := {}
LOCAL aMatAux := {}
LOCAL bBlockXml   := nil
DEFAULT lCh   := .F.
DEFAULT cCodPeg := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica qual tabela													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Do Case
   	Case ( (nPos := aScan( aMatT,{|x|AllTrim(x[1])==AllTrim(cDescri) } ) ) > 0) .Or. ( lCh := ( ( nPosCh := aScan( aMatT,{|x|AllTrim(x[1])==AllTrim(cDescri+"_CH") } ) ) > 0 ) )
	   	If lCh
		  cDescri += "_CH"
		  nPos 	  := nPosCh
	   	EndIf
		aMatAux := aMatT[ nPos ]
   	Case ( (nPos := aScan( aMatG,{|x|AllTrim(x[1])==AllTrim(cDescri) } ) ) > 0) .Or. ( lCh := ( ( nPosCh := aScan( aMatG,{|x|AllTrim(x[1])==AllTrim(cDescri+"_CH") } ) ) > 0 ) )
	   	If lCh
		  cDescri += "_CH"
	   	  nPos 	  := nPosCh
	   	EndIf
		aMatAux := aMatG[ nPos ]
	Case ( (nPos := aScan( aMatC,{|x|AllTrim(x[1])==AllTrim(cDescri) } ) ) > 0) .Or. ( lCh := ( ( nPosCh := aScan( aMatC,{|x|AllTrim(x[1])==AllTrim(cDescri+"_CH") } ) ) > 0 ) )
	   	If lCh
		  cDescri += "_CH"
	   	  nPos 	  := nPosCh
	   	EndIf
		aMatAux := aMatC[ nPos ]
	Case ( (nPos := aScan( aMatS,{|x|AllTrim(x[1])==AllTrim(cDescri) } ) ) > 0) .Or. ( lCh := ( ( nPosCh := aScan( aMatS,{|x|AllTrim(x[1])==AllTrim(cDescri+"_CH") } ) ) > 0 ) )
	   	If lCh
		  cDescri += "_CH"
	   	  nPos 	  := nPosCh
	   	EndIf
		aMatAux := aMatS[ nPos ]
	OtherWise
		PLSLOGX(STR0054+cDescri,.F.)// "Elemento nЦo encontrado-> "
EndCase
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Localiza texto na matriz												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nPos > 0
	For nI:=1 To Len(aMatAux)
		If ValType(aMatAux[nI]) <> "A"
		    If aMatAux[nI] <> cDescri
				cString := aMatAux[nI]
				If At(cPrefANS,cString) == 0
					AaDd( aRetMat, cString )
				Else
					cStringP := SubStr(cString,Iif(lVerTISS,9,5),Len(cString))
					aRetAux  := PLSFINDTIS(cStringP,aMatT,aMatG,aMatC,aMatS,lCh)
					If Len(aRetAux) == 1 .And. ValType(aRetAux[1]) == "A"
						aRetAux	:= aRetAux[1]
					EndIf
					If Len(aRetMat) > 0 .And. ValType( aRetMat[Len(aRetMat)] ) == "A"
						AaDd( aRetMat[Len(aRetMat)], aRetAux )
					Else
						AaDd( aRetMat, aRetAux )
					EndIf
				EndIf
			EndIf
		Else
			AaDd( aRetMat, aMatAux[nI] )
		EndIf
	Next
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rorina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(aRetMat)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSIMPGT  ЁAutor  Ё Alexander Santos            Ё Data Ё 22.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁGera a estrutura em arquivo para conferencia com xsd				Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSIMPGT(aMat,cTab)
LOCAL nX
LOCAL aAux := {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё For para gravar a estrutura no aruqivo									 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nX:=1 To Len(aMat)
	If ValType(aMat[nX]) <> "A"
	   PLSLOGFIL( Upper(cTab+aMat[nX]) , cDirLog+STR0052 )  //"GUIAS.TXT"
	Else
		aAux := aMat[nX]
		PLSIMPGT(aAux,(cTab+Space(2)))
	EndIf
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSCHKNODEЁAutor  Ё Alexander Santos            Ё Data Ё 22.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁCheca se um elemento existe no objeto								Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSCHKNODE(oObj,cElemento,cCodPeg)
LOCAL nPos
LOCAL cEleAux := ""
LOCAL lRet	  := .T.
LOCAL bBNode  := NIL
LOCAL cEleOld := cElemento
DEFAULT cCodPeg := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ajusta String															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cElemento += ":"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё While para verificar o no												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While ( nPos := ( At(":",cElemento)-1 ) ) > 1 .And. lRet

	cEleAux   := SubStr(cElemento,1,nPos)
	cElemento := SubStr(cElemento,(nPos+2),Len(cElemento))

	If !Empty(cEleAux)
	    If ValType(oObj) == "O"
			If Eval( &( "{|| XmlNodeExist(oObj,'"+cEleAux+"') } " ) )
			   oObj := XmlChildEx( oObj , cEleAux )
			Else
			   lRet := .F.
	        EndIf
		Else
		   lRet := .F.
		EndIf
	EndIf

EndDo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rorina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(lRet)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁChkXmlErroЁAutor  Ё Alexander Santos            Ё Data Ё 12.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁVerifica se deu erro de estrutura									Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function ChkXmlErro(cDet,cMsg,cCodPeg,cSeqBXX)
LOCAL cErroB  := SubStr( cDet,( At( Chr(10),SubStr( cDet,2 ) )+2 ) )
LOCAL cErroD  := SubStr( cErroB,1, At( Chr(10),cErroB )-1 )
LOCAL cErro	  := SubStr( cErroD,1,At( "(",cErroD )-1 )
LOCAL cLinha  := StrTran( SubStr( cErroD,At( "line : ",cErroD ) ),"line","" )
LOCAL cCodInt := Plsintpad()
DEFAULT cMsg  := ""
DEFAULT cCodPeg := ""
DEFAULT cSeqBXX := ""

If cCodPeg <> nil .and. !Empty(cCodPeg)
	BXX->(DbSetORder(6))
	If BXX->(MsSeek(xFilial("BXX")+cCodInt+cCodPeg))
   		BXX->(Reclock("BXX",.F.))
		cTexto := cErro + cMsg + cLinha+CRLF
		cTxtOld := MSMM(BXX->BXX_CODREG,999)+CRLF+cTexto
		MSMM(,TamSX3("BXX_DETREG")[1],,ansiToOem(cTxtOld),1,,,"BXX","BXX_CODREG")
    	BXX->(MsUnlock())
  	Endif
Else
	If cSeqBXX <> nil .and. !Empty(cSeqBXX)
		BXX->(DbSetORder(7))
		If BXX->(MsSeek(xFilial("BXX")+cSeqBXX))
	   		BXX->(Reclock("BXX",.F.))
			cTexto := cErro + cMsg + cLinha+CRLF
			cTxtOld := MSMM(BXX->BXX_CODREG,999)+CRLF+cTexto
			MSMM(,TamSX3("BXX_DETREG")[1],,ansiToOem(cTxtOld),1,,,"BXX","BXX_CODREG")
	    	BXX->(MsUnlock())
	  	Endif
	Endif
Endif
lRet := .F.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rorina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return lret
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSMONXSD ЁAutor  Ё Alexander Santos            Ё Data Ё 12.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁMonta elemento baseado no schema									Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSMONXSD(cDirFile,cCodPeg)
LOCAL nI
LOCAL cErro  	:= ""
LOCAL cAviso 	:= ""
LOCAL cNamRaiz  := ""
LOCAL cNamNiv   := ""
LOCAL aMatRet	:= {}
LOCAL aMatOBJ	:= {}
LOCAL oXml      := NIL
LOCAL oObjType	:= NIL
DEFAULT cCodPeg := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento dos tipos complexos											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oXml := XmlParserFile(cDirFile,"_",@cErro,@cAviso)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Faz o tratamento														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ( Empty(cErro) .And. Empty(cAviso) .And. oXml <> Nil)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Obj raiz																 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	oObjType := XmlChildEx(oXml,"_SCHEMA")
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Define matriz de elementos												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  PLSCHKNODE(oObjType,"_COMPLEXTYPE:_SEQUENCE:_ELEMENT",cCodPeg)
		If PLSCHKNODE(oObjType,"_COMPLEXTYPE:_NAME")
			cNamRaiz := oObjType:_COMPLEXTYPE:_NAME:TEXT
		EndIf
		aMatOBJ := XmlChildEx( oObjType:_COMPLEXTYPE:_SEQUENCE,"_ELEMENT" )
		AaDd(aMatRet, { cNamRaiz, PLSMONELE(aMatOBJ,cCodPeg) } )
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Define matriz de elementos												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If	PLSCHKNODE(oObjType,"_ELEMENT:_COMPLEXTYPE:_SEQUENCE")
		If  PLSCHKNODE(oObjType,"_ELEMENT:_NAME")
			cNamRaiz := oObjType:_ELEMENT:_NAME:TEXT
		EndIf

		oObjType := XmlChildEx( oObjType:_ELEMENT:_COMPLEXTYPE,"_SEQUENCE" )

		If PLSCHKNODE(oObjType,"_CHOICE:_ELEMENT")
			aMatOBJ := XmlChildEx( oObjType:_CHOICE,"_ELEMENT" )
		EndIf

		If XmlNodeExist( oObjType,"_ELEMENT" ) .And. ValType( XmlChildEx( oObjType,"_ELEMENT") ) == "A"
			For nI:=1 To Len( XmlChildEx( oObjType,"_ELEMENT") )
				AaDd(aMatOBJ, XmlChildEx( oObjType,"_ELEMENT")[nI] )
			Next
		EndIf
		AaDd(aMatRet, { cNamRaiz,PLSMONELE(aMatOBJ,cCodPeg) } )
		oObjType := XmlChildEx(oXml,"_SCHEMA")
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Define matriz de elementos												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If	XmlNodeExist( oObjType,"_COMPLEXTYPE" ) .And. ValType(oObjType:_COMPLEXTYPE) == "A"
		aMatOBJ := XmlChildEx( oObjType,"_COMPLEXTYPE" )
		aMatRet := PLSMONELE(aMatOBJ,cCodPeg)
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Define matriz de elementos												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If	PLSCHKNODE(oObjType,"_ELEMENT:_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION:_SEQUENCE")

		cNamRaiz := oObjType:_ELEMENT:_NAME:TEXT
		cNamNiv  := oObjType:_ELEMENT:_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION:_BASE:TEXT

		aMatOBJ := XmlChildEx( oObjType:_ELEMENT:_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION:_SEQUENCE,"_ELEMENT" )
		AaDd(aMatRet, { cNamRaiz, cNamNiv, PLSMONELE(aMatOBJ,cCodPeg) } )
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Define matriz de elementos												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If	XmlNodeExist( oObjType,"_SIMPLETYPE" ) .And. ValType(oObjType:_SIMPLETYPE) == "A"
		aMatOBJ := XmlChildEx( oObjType,"_SIMPLETYPE" )
		aMatRet := PLSMONELE(aMatOBJ,cCodPeg)
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa Matriz elementos												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oXml 	 := nil
oObjType := nil
DelClassIntF()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rorina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( {cErro,aMatRet} )
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSMONELE ЁAutor  Ё Alexander Santos            Ё Data Ё 12.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁMonta elemento baseado na raiz									Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSMONELE(aMatObj,cCodPeg)
LOCAL nI,nY
LOCAL cRestri		:= ""
LOCAL lNew			:= .F.
LOCAL lNewII		:= .F.
LOCAL aMatEle		:= {}
LOCAL aMatNiv		:= {}
LOCAL aMatEnum		:= {}
LOCAL oElement		:= NIL
LOCAL oElementAux 	:= NIL
DEFAULT cCodPeg		:= ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Matriz de elementos														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aMatObj) > 0
	For nI:=1 To Len(aMatObj)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Inclui na matriz de elementos ligados ao tipo complexo					 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		PLSNIV( NIL,aMatObj[nI],aMatEle,cCodPeg )
		oElement  	:= NIL
		oElementAux	:= NIL
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta elemento															 Ё
		//юдддддддддддддддддддддддддддддддддддддддд-ддддддддддддддддддддддддддддддддды
		If PLSCHKNODE(aMatObj[nI],"_SEQUENCE")
			oElementAux := XmlChildEx(aMatObj[nI],"_SEQUENCE")
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Elemento																 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		lCheck := .T.
		If PLSCHKNODE(oElementAux,"_ELEMENT")

			oElement := XmlChildEx(oElementAux,"_ELEMENT")

			If 	ValType(oElement) == "O"
				PLSNIV( NIL,oElement,aMatEle,cCodPeg )
			ElseIf ValType(oElement) == "A" .And. PLSCHKNODE(oElementAux,"_CHOICE:_ELEMENT") .And. ValType(oElementAux:_CHOICE:_ELEMENT) == "A"
			    For nY:=1 To Len(oElementAux:_CHOICE:_ELEMENT)
			        AaDd(oElement,oElementAux:_CHOICE:_ELEMENT[nY])
			    Next
			EndIf

			If PLSCHKNODE(oElement,"_COMPLEXTYPE:_SEQUENCE:_ELEMENT")
				oElement := XmlChildEx(oElement:_COMPLEXTYPE:_SEQUENCE,"_ELEMENT")
			ElseIf ValType(oElement) == "O"
				PLSNIV( NIL,oElement,aMatEle,cCodPeg )
			EndIf

			If PLSCHKNODE(oElement,"_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION")
				oElement := XmlChildEx(oElement:_COMPLEXTYPE:_COMPLEXCONTENT,"_EXTENSION")

				PLSNIV( NIL,oElement,aMatEle,cCodPeg )

				oElementAux := oElement
				oElement	:= XmlChildEx(oElement:_SEQUENCE,"_ELEMENT")
			    lNewII 	 	:= .T.
			EndIf

			lCheck := PLSCHKNODE(oElementAux,"_SEQUENCE")
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Sequencia do elemento													 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lCheck
			If ValType(oElementAux) == "O"

				If PLSCHKNODE(oElementAux,"_SEQUENCE:_ELEMENT")
					oElementAux := XmlChildEx(oElementAux:_SEQUENCE,"_ELEMENT")
	            EndIf

				If ValType(oElement) == "A"
					aMatEle  := PLSALIMAT(oElement,aMatEle,cCodPeg)
				EndIf
				oElement := oElementAux
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Sequencia do elemento													 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If 	PLSCHKNODE(aMatObj[nI],"_SEQUENCE:_SEQUENCE:_ELEMENT:_COMPLEXTYPE:_SEQUENCE:_ELEMENT")

				PLSNIV( NIL,aMatObj[nI]:_SEQUENCE:_SEQUENCE:_ELEMENT,aMatEle,cCodPeg )
				oElement := XmlChildEx(aMatObj[nI]:_SEQUENCE:_SEQUENCE:_ELEMENT:_COMPLEXTYPE:_SEQUENCE,"_ELEMENT")

			ElseIf 	PLSCHKNODE(aMatObj[nI],"_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION:_SEQUENCE:_ELEMENT")

				PLSNIV( NIL,aMatObj[nI]:_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION,aMatEle,cCodPeg )
				oElement := XmlChildEx(aMatObj[nI]:_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION:_SEQUENCE,"_ELEMENT")

			ElseIf PLSCHKNODE(aMatObj[nI],"_COMPLEXCONTENT:_EXTENSION:_SEQUENCE:_ELEMENT")

				PLSNIV( NIL,aMatObj[nI]:_COMPLEXCONTENT:_EXTENSION,aMatEle,cCodPeg )
				oElement := XmlChildEx(aMatObj[nI]:_COMPLEXCONTENT:_EXTENSION:_SEQUENCE,"_ELEMENT")

			ElseIf PLSCHKNODE(aMatObj[nI],"_CHOICE:_ELEMENT")

				PLSNIV( "CH",NIL,aMatEle,cCodPeg )
				oElement := XmlChildEx(aMatObj[nI]:_CHOICE,"_ELEMENT")

			ElseIf 	PLSCHKNODE(aMatObj[nI],"_COMPLEXTYPE:_SEQUENCE:_ELEMENT")

				oElement := XmlChildEx(aMatObj[nI]:_COMPLEXTYPE:_SEQUENCE,"_ELEMENT")

			ElseIf PLSCHKNODE(aMatObj[nI],"_COMPLEXTYPE:_CHOICE:_ELEMENT")

				PLSNIV( "CH",NIL,aMatEle,cCodPeg )
				oElement := XmlChildEx(aMatObj[nI]:_COMPLEXTYPE:_CHOICE,"_ELEMENT")

			ElseIf ValType(oElement) <> "O" .And. ValType(oElement) <> "A"
				oElement := aMatObj[nI]
			EndIf
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Tipo Simples															 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If PLSCHKNODE(aMatObj[nI],"_RESTRICTION")
		    lNew 	 := .T.
		    cRestri  := ""
			oElement := XmlChildEx(aMatObj[nI],"_RESTRICTION")
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Inclui na matriz de elementos ligados ao tipo complexo					 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cRestri += oElement:_BASE:TEXT + ";"
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Se tem Total de digitos													 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If PLSCHKNODE(oElement,"_TOTALDIGITS")
				cRestri += "IN="+AllTrim(oElement:_TOTALDIGITS:_VALUE:TEXT) + ";"
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Se tem Total de decimais												 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If PLSCHKNODE(oElement,"_FRACTIONDIGITS")
				cRestri += "DE="+AllTrim(oElement:_FRACTIONDIGITS:_VALUE:TEXT) + ";"
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Se tem tamanho 															 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If PLSCHKNODE(oElement,"_LENGTH")
				cRestri += "LE=" + AllTrim(oElement:_LENGTH:_VALUE:TEXT) + ";"
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Se tem tamanho minimo													 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If PLSCHKNODE(oElement,"_MINLENGTH")
				cRestri += "MI="+AllTrim(oElement:_MINLENGTH:_VALUE:TEXT) + ";"
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Se tem tamanho maximo													 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If PLSCHKNODE(oElement,"_MAXLENGTH")
				cRestri += "MA="+AllTrim(oElement:_MAXLENGTH:_VALUE:TEXT) + ";"
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Inclui registro															 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			PLSNIV( cRestri,NIL,aMatEle,cCodPeg )
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Se tem conteudo enumerados												 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If PLSCHKNODE(oElement,"_ENUMERATION")
				aMatEnum := XmlChildEx(oElement,"_ENUMERATION")
				cRestri  := ""
				If ValType(aMatEnum) == "A"
					For nY:=1 To Len(aMatEnum)
					    cRestri += aMatEnum[nY]:_VALUE:TEXT + ";"
					Next
				ElseIf ValType(aMatEnum) == "O"
				    cRestri += aMatEnum:_VALUE:TEXT + ";"
			    EndIf
				PLSNIV( cRestri,NIL,aMatEle,cCodPeg )
			EndIf
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Alimenta matriz															 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lNew
			AaDd( aMatNiv,aMatEle )
		ElseIf lNewII
		    If Len(aMatEle) >= 4
				aMatAux := { aMatEle[1] }
				AaDd( aMatAux,{ aMatEle[2] } )

				For nY:=3 To Len(aMatEle)
					AaDd( aMatAux[Len(aMatAux)],aMatEle[nY] )
				Next

				AaDd( aMatNiv,aMatAux )
				lNewII := .F.
			Else
				AaDd( aMatNiv,aMatEle )
			EndIf
		Else
			AaDd( aMatNiv,PLSALIMAT(oElement,aMatEle,cCodPeg) )
		EndIf
		aMatEle	:= {}
	Next
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( aMatNiv )
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 Ё PLSALIMATЁAutor  Ё Alexander Santos            Ё Data Ё 12.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁMonta matriz conforme elemento									Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSALIMAT(oElement,aMatAux,cCodPeg)
LOCAL nY,nX,nF
LOCAL lAdcLin	:= .F.
LOCAL lExten	:= .F.
LOCAL lExtenII	:= .F.
LOCAL aMatNiv   := {}
LOCAL aMatSuN1  := {}
LOCAL aMatSuN2  := {}
LOCAL oElementF := NIL
DEFAULT cCodPeg := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Matriz de tipos complexos												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ValType(oElement) <> "U"
	If ValType(oElement) <> "O"
		For nY:=1 To Len(oElement)
			PLSNIV( NIL,oElement[nY],aMatNiv,cCodPeg )
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Elementos																 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If PLSCHKNODE(oElement[nY],"_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION:_SEQUENCE:_ELEMENT")

			   oElementF := XmlChildEx(oElement[nY]:_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION:_SEQUENCE,"_ELEMENT")
			   PLSNIV( NIL,oElement[nY]:_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION,aMatNiv,cCodPeg )

			   If PLSCHKNODE(oElementF,"_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION:_SEQUENCE:_ELEMENT")

					lExten := .T.
					PLSNIV( NIL,oElementF,aMatSuN1,cCodPeg )
					PLSNIV( NIL,oElementF:_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION,aMatSuN1,cCodPeg )
				  	oElementF := XmlChildEx(oElementF:_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION:_SEQUENCE,"_ELEMENT")

			   ElseIf PLSCHKNODE(oElementF,"_COMPLEXTYPE:_SEQUENCE:_ELEMENT")

					PLSNIV( NIL,oElementF,aMatNiv,cCodPeg )
				  	oElementF := XmlChildEx(oElementF:_COMPLEXTYPE:_SEQUENCE,"_ELEMENT")

			   ElseIf ValType(oElementF) <> "A"

					lExtenII := .T.

			   EndIf

			ElseIf PLSCHKNODE(oElement[nY],"_COMPLEXTYPE:_CHOICE:_ELEMENT")

			   PLSNIV( "CH",NIL,aMatNiv,cCodPeg )
			   oElementF := XmlChildEx(oElement[nY]:_COMPLEXTYPE:_CHOICE,"_ELEMENT")

			ElseIf PLSCHKNODE(oElement[nY],"_COMPLEXTYPE:_ALL:_ELEMENT")

			   oElementF := XmlChildEx(oElement[nY]:_COMPLEXTYPE:_ALL,"_ELEMENT")

			ElseIf PLSCHKNODE(oElement[nY],"_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION")

			   oElementF := XmlChildEx(oElement[nY]:_COMPLEXTYPE:_COMPLEXCONTENT,"_EXTENSION")

			ElseIf PLSCHKNODE(oElement[nY],"_COMPLEXTYPE:_SEQUENCE:_ELEMENT")

					oElementF := XmlChildEx(oElement[nY]:_COMPLEXTYPE:_SEQUENCE,"_ELEMENT")

					If PLSCHKNODE(oElementF,"_COMPLEXTYPE:_SEQUENCE:_ELEMENT")

						PLSNIV( NIL,oElementF,aMatNiv,cCodPeg )
						oElementF := XmlChildEx(oElementF:_COMPLEXTYPE:_SEQUENCE,"_ELEMENT")

					ElseIf PLSCHKNODE(oElementF,"_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION:_SEQUENCE:_ELEMENT")

						If PLSCHKNODE(oElementF,"_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION:_SEQUENCE:_ELEMENT") .And.;
						   PLSCHKNODE(oElementF,"_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION:_BASE")
						   lAdcLin := .T.
						EndIf

                        aMatNivAux := {}

 						PLSNIV( NIL,oElementF,aMatNivAux,cCodPeg )
						PLSNIV( NIL,oElementF:_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION,aMatNivAux,cCodPeg )

						AaDd(aMatNiv,aMatNivAux)

					    oElementF := XmlChildEx(oElementF:_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION:_SEQUENCE,"_ELEMENT")

				    ElseIf ValType(oElementF) <> "A"

						lExtenII := .T.

					EndIf
			Else
				oElementF := oElement[nY]
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Matriz de sub elementos													 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If ValType(oElementF) == "A"

			   For nX:=1 To Len(oElementF)

			   		oElementG := oElementF[nX]
					PLSNIV( NIL,oElementG,aMatSuN1,cCodPeg )

					If PLSCHKNODE(oElementG,"_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION:_SEQUENCE:_ELEMENT")

						PLSNIV( NIL,oElementG:_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION,aMatSuN1,cCodPeg )
						oElementG := XmlChildEx(oElementG:_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION:_SEQUENCE,"_ELEMENT")

					ElseIf PLSCHKNODE(oElementG,"_COMPLEXTYPE:_COMPLEXCONTENT:_EXTENSION")

						oElementG := XmlChildEx(oElementG:_COMPLEXTYPE:_COMPLEXCONTENT,"_EXTENSION")

					ElseIf PLSCHKNODE(oElementG,"_COMPLEXTYPE:_SEQUENCE:_ELEMENT")

						oElementG := XmlChildEx(oElementG:_COMPLEXTYPE:_SEQUENCE,"_ELEMENT")

					EndIf
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Verifica se existe														 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If ValType(oElementG) <> "A"
						PLSNIV( NIL,oElementG,aMatSuN1,cCodPeg )
						PLSMCOM( oElementG,aMatSuN1 )
					Else
						For nF:=1 To Len(oElementG)
							PLSNIV( NIL,oElementG[nF],aMatSuN2,cCodPeg )
							PLSMCOM( oElementG[nF],aMatSuN2 )
						Next
					    AaDd(aMatSuN1,aMatSuN2)
					    aMatSuN2 := {}
					EndIf
			   Next
			   If !Empty(aMatSuN1)
			       If ValType( aMatNiv[Len(aMatNiv)] ) == "A"
			            If lAdcLin
			            	For nX:=1 To Len(aMatSuN1)
			            	    If At('CP_',aMatSuN1[nX]) == 0 .And. At(cPrefANS,aMatSuN1[nX]) == 0
			            	    	aMatSuN1[nX]:= "EX_"+aMatSuN1[nX]
			            	    EndIf
						   		AaDd(aMatNiv[Len(aMatNiv)],aMatSuN1[nX])
			            	Next
			            Else
					   		AaDd(aMatNiv[Len(aMatNiv)],	aMatSuN1)
					   	EndIf
			       Else
			       		If Len(aMatNiv)==2
			       			aMatNiv[2] := { aMatNiv[2] }
					   		AaDd(aMatNiv[2],aMatSuN1)
			       		Else
					   		AaDd(aMatNiv,aMatSuN1)
			       		EndIf
				   EndIf
				   aMatSuN1 := {}
			   EndIf
			Else
			    If lExten
					PLSNIV( NIL,oElementF,aMatSuN2,cCodPeg )
					PLSMCOM( oElementF,aMatSuN2 )
				    AaDd(aMatSuN1,aMatSuN2)
				    aMatSuN2 := {}
					AaDd( aMatNiv,aMatSuN1 )
					lExten := .F.
				ElseIf lExtenII
					PLSNIV( NIL,oElementF,aMatSuN1,cCodPeg )
					PLSMCOM( oElementF,aMatSuN1 )
					AaDd( aMatNiv,aMatSuN1 )
				    aMatSuN1 := {}
					lExtenII := .F.
			    Else
					PLSNIV( NIL,oElementF,aMatNiv,cCodPeg )
					PLSMCOM( oElementF,aMatNiv )
				EndIf
			EndIf
		Next
		If ValType( aMatAux[ Len(aMatAux) ] ) == "A"
		    AaDd( aMatAux[ Len(aMatAux) ] , aMatNiv )
		Else
			AaDd( aMatAux,aMatNiv )
		EndIf
		aMatNiv := {}
	Else
		PLSNIV( NIL,oElement,aMatAux,cCodPeg )
		PLSMCOM( oElement,aMatAux )
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rorina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(aMatAux)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 Ё PLSMELE  ЁAutor  Ё Alexander		              Ё Data Ё 19.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁRetorna nome elemento base										Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSMELE(oObj)
LOCAL cName   := ""

If PLSCHKNODE(oObj,"_BASE")
	cName := oObj:_BASE:TEXT
EndIf

If PLSCHKNODE(oObj,"_NAME")
	cName := oObj:_NAME:TEXT
EndIf

If PLSCHKNODE(oObj,"_MINOCCURS") .And. Val(oObj:_MINOCCURS:TEXT) == 0
	cName += "_OP"
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(cName)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 Ё PLSMCOM  ЁAutor  Ё Alexander		              Ё Data Ё 19.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁMonta complemento do elemento									    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSMCOM(oObj,aMat,cCodPeg)
LOCAL cRestri := ""
DEFAULT cCodPeg := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Complemento																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If PLSCHKNODE(oObj,"_TYPE")
	If At("ans",oObj:_TYPE:TEXT) <> 0
		PLSNIV( oObj:_TYPE:TEXT,NIL,aMat,cCodPeg )
	Else
		PLSNIV( "TY_"+oObj:_TYPE:TEXT,NIL,aMat,cCodPeg )
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se tem tipo simples no comple									 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If PLSCHKNODE(oObj,"_SIMPLETYPE:_RESTRICTION")
	oObj := XmlChildEx(oObj:_SIMPLETYPE,"_RESTRICTION")
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Tipo																	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If PLSCHKNODE(oObj,"_BASE")
		If At("ans",oObj:_BASE:TEXT) == 0
			cRestri += "TY_" + oObj:_BASE:TEXT + ";"
		Else
			PLSNIV( NIL,oObj,aMat,cCodPeg )
		EndIf
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se tem Total de digitos													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If PLSCHKNODE(oObj,"_TOTALDIGITS")
		cRestri += "IN="+AllTrim(oObj:_TOTALDIGITS:_VALUE:TEXT) + ";"
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se tem Total de decimais												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If PLSCHKNODE(oObj,"_FRACTIONDIGITS")
		cRestri += "DE="+AllTrim(oObj:_FRACTIONDIGITS:_VALUE:TEXT) + ";"
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se tem tamanho 															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If PLSCHKNODE(oObj,"_LENGTH")
		cRestri += "LE="+AllTrim(oObj:_LENGTH:_VALUE:TEXT) + ";"
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se tem tamanho minimo													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If PLSCHKNODE(oObj,"_MINLENGTH")
		cRestri += "MI="+AllTrim(oObj:_MINLENGTH:_VALUE:TEXT) + ";"
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se tem tamanho maximo													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If PLSCHKNODE(oObj,"_MAXLENGTH")
		cRestri += "MA="+AllTrim(oObj:_MAXLENGTH:_VALUE:TEXT) + ";"
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Alimenta Matriz															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PLSNIV( cRestri,NIL,aMat,cCodPeg )
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Funcao															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(aMat)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 Ё PLSNIV   ЁAutor  Ё Alexander		              Ё Data Ё 19.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁVerifica duplicitade e inclui na matriz							Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSNIV(cTexto,oObj,aMat,cCodPeg)
LOCAL nPos 		:= 0
LOCAL cTextoAux := ""
LOCAL lCon		:= .F.
LOCAL bBlockXml   := nil
DEFAULT cCodPeg := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se e obj														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ValType(oObj) == "O"
	cTexto := PLSMELE(oObj)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se e opcional															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If At("_OP",cTexto) > 0
	cTextoAux := SubStr(cTexto, 1, Len(cTexto)-3 )
Else
	cTextoAux := cTexto
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Vazio																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(cTextoAux)
    If ( nPos := aScan( aMat ,{ |x|AllTrim(x)==AllTrim("CP_"+cTextoAux) } ) ) == 0
	    If cTextoAux == "CH" .Or. At(cPrefANS,cTextoAux) > 0 .Or. At(";",cTextoAux) > 0 .Or.;
	       ( nPos := aScan( aMat ,{ |x|AllTrim(x)==AllTrim(cTextoAux) } ) ) == 0 .And.;
	       ( nPos := aScan( aMat ,{ |x|AllTrim(x)==AllTrim(cTexto) } ) ) == 0

	       If cTextoAux == "CH"
	          aMat[Len(aMat)] := aMat[Len(aMat)]+"_CH"
	       Else
		       If At(cPrefANS+"st_",cTextoAux) > 0 .Or. At("TY_",cTextoAux) > 0
		          aMat[Len(aMat)] := "CP_"+aMat[Len(aMat)]
		       EndIf
		       If At("TY_",cTexto) > 0
				   AaDd( aMat, { AllTrim( SubStr( cTexto, 4, Len(cTexto) ) ) + ";" } )
			   Else
				   AaDd( aMat, AllTrim( cTexto ) )
			   EndIf
	       EndIf
	    Else
	       If At("_OP",aMat[nPos]) == 0
		       aMat[nPos] := AllTrim(cTexto)
		   EndIf
	    EndIf
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(aMat)
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o	 ЁPLSARRAY  Ё Autor Ё Alexander		        Ё Data Ё 16/05/07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Monta um array e procura conteudo no mesmo				  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function PLSARRAY(cString,cDelimit,cFind,cCodPeg)
LOCAL nPos    := 0
LOCAL nPFind  := 0
LOCAL lRet 	  := .F.
LOCAL aRet    := {}
LOCAL bBlockXml   := nil
DEFAULT cFind := ""
DEFAULT cCodPeg := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se foi informado delimitador no final							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Right(cString,1) <> cDelimit
	cString += cDelimit
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta array																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(cString)
	While ( nPos := At( cDelimit, cString ) ) > 0
	    AaDd( aRet,StrTran(SubStr( cString, 1, nPos-1 ),"'","") )
	    cString := SubStr( cString, nPos+1, Len(cString) )
	EndDo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se existe na matriz											 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Len(aRet)>0 .And. !Empty(cFind)
		nPFind := aScan( aRet,{ |x|AllTrim(x)==AllTrim(cFind) } )
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rorina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( { IiF(nPFind>0,.T.,.F.) , nPFind , aRet } )
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSMONSTR ЁAutor  Ё Alexander Santos            Ё Data Ё 22.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁMonta estrutura detalhada											Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSMONSTR(aMat,nTam,cCodPeg)
LOCAL nX,nI,nH
LOCAL aAux 	  	:= {}
LOCAL aMatAux 	:= {}
LOCAL cElemento := ""
LOCAL cConteudo := ""
DEFAULT cCodPeg := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё For para gravar a estrutura no aruqivo									 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nX:=1 To Len(aMat)
    If ValType(aMat[nX]) <> "O"
	    For nI:=1 To Len(aMat[nX])
			If ValType(aMat[nX,nI]) == "O"
			   If ValType( aMat[nX,nI]:REALNAME ) == "C" .And. ValType( aMat[nX,2]:TEXT ) == "C"

			       cElemento := Upper( SubStr( aMat[nX,2]:REALNAME,nTam ) )
			       cConteudo :=  StrTran( StrTran( StrTran( aMat[nX,2]:TEXT ,Chr(13),""),Chr(10),""),Chr(9),"")

			       If !Empty(cConteudo)
				       cElemento := "CP_"+cElemento
			       EndIf
				   AaDd( aAux, { cElemento,cConteudo } )

				   aMatAux := PLSMONSTR( classDataArr(aMat[nX,nI]) , nTam,cCodPeg )

				   If Len(aMatAux) > 0
				      For nH:=1 To Len(aMatAux)
				          If Empty(aAux[Len(aAux),2])
					          aAux[Len(aAux),2] := aMatAux[nH]
					      Else
							  AaDd( aAux[Len(aAux)], aMatAux[nH] )
					      EndIf
					  Next
				   EndIf
			   EndIf
		    ElseIf ValType(aMat[nX,nI]) == "A"
				aMatAux := PLSMONSTR( aMat[nX,nI] , nTam,cCodPeg )
				If Len(aMatAux) > 0
					For nH:=1 To Len(aMatAux)
						AaDd( aAux , aMatAux[nH] )
					Next
				EndIf
			EndIf
		Next
	Else
		If ValType(aMat[nX]) == "O"
		   If ValType( aMat[nX]:REALNAME ) == "C" .And. ValType( aMat[nX]:TEXT ) == "C"

		       cElemento := Upper( SubStr( aMat[nX]:REALNAME,nTam ) )
		       cConteudo := StrTran( StrTran( StrTran( aMat[nX]:TEXT ,Chr(13),""),Chr(10),""),Chr(9),"")

		       If !Empty(cConteudo)
			       cElemento := "CP_"+cElemento
		       EndIf

			   AaDd( aAux, { cElemento,cConteudo } )

			   aMatAux := PLSMONSTR( classDataArr(aMat[nX]) , nTam,cCodPeg )

			   If Len(aMatAux) > 0
			      For nH:=1 To Len(aMatAux)
			          If Empty(aAux[Len(aAux),2])
				          aAux[Len(aAux),2] := aMatAux[nH]
				      Else
						  AaDd( aAux[Len(aAux)], aMatAux[nH] )
				      EndIf
				  Next
			   EndIf
		   EndIf
		EndIf
	EndIf
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rorina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(aAux)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSDESCH  ЁAutor  Ё Alexander Santos            Ё Data Ё 22.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁConta quantidade de elementos de CH								Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSDESCH(aMat,aMatX,cOrig,cCodPeg)
LOCAL nX        := 0
LOCAL nCont 	:= 0
LOCAL lOp		:= .F.
LOCAL cElemento := ""
LOCAL cEleCh	:= ""
LOCAL cEleChFI	:= ""
LOCAL bBlockXml   := nil
DEFAULT cCodPeg := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Conta elementos de CH													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nX:=1 To Len(aMat)
    If ValType(aMat[nX]) <> "A" .And. At("_NC",aMat[nX]) == 0
	    cElemento := Upper( aMat[nX] )
		lOp       := At("_OP",cElemento) > 0
	    cElemento := AllTrim( StrTran(cElemento,"_CH","") )
	    cElemento := AllTrim( StrTran(cElemento,"_OP","") )

        If ValType(aMatX[2]) == "A"
			If ( nPos := aScan( aMatX,{|x|x[1] == cElemento },2 ) ) > 0
			   	nCont++
				cEleChFI += AllTrim( StrTran(cElemento,"CP_","") ) + ","
			EndIf
		EndIf

		cEleCh += AllTrim( StrTran(cElemento,"CP_","") ) + ","

	EndIf
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se todos os elementos do choice forem opcionais nao trata				 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lOp
	nCont:=1
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica resultado														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nCont>1
	//PLSLOGX(STR0055+cEleCh+STR0056+cEleChFI+STR0057+cOrig,.F.) //"Informe somente um elemento da sequencia ( "###" ), encontrado(s) ( "###" ).  Origem -> "
ElseIf nCont==0
	//PLSLOGX(STR0058+cEleCh+STR0057+cOrig,.F.) //"Informe pelo menos um elemento da sequencia ( "###" ).  Origem -> "
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rorina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(nCont==1)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSVLDXML ЁAutor  Ё Alexander Santos            Ё Data Ё 22.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁValida XML com base no Schemas									Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSVLDXML( aMatS,aMatX,cOrig,aMatDad,lEleCh,cCodPeg )
LOCAL nX,nY		:= 0
LOCAL nB,nH		:= 0
LOCAL nPosFid	:= 0
LOCAL cElemento	:= ""
LOCAL cOrigCor  := ""
LOCAL cConteudo	:= ""
LOCAL lAchou	:= .F.
LOCAL lFind		:= .T.
LOCAL lCampo    := .F.
LOCAL lCh	    := .F.
LOCAL lOp	    := .F.
LOCAL lElOpc	:= .F.
LOCAL lCaOpc  	:= .F.
LOCAL aRet		:= {}
LOCAL aAuxX		:= {}
DEFAULT cOrig	:= "\"
DEFAULT aMatDad	:= {}
DEFAULT lEleCh	:= .F.
DEFAULT cCodPeg	:= ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Origem																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cOrigCor := cOrig
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Todos os elementos do shema para validar o xml de recebido				 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nX:=1 To Len(aMatS)
	If ValType( aMatS[nX] ) <> "A" .And. At(";",aMatS[nX]) == 0
	    lAchou 	  := .F.
	    lElOpc	  := .F.
	    lCaOpc	  := .F.
	    lNillAble := .F.
	    cElemento := Upper( aMatS[nX] )
	    lCampo    := At("CP_",cElemento) > 0
	    lCh		  := At("_CH",cElemento) > 0
	    lOp       := At("_OP",cElemento) > 0
	    lEx       := At("EX_",cElemento) > 0
	    _aRet	  := PLSBUSELE( "CP_:NIL",aMatX,.F.,cCodPeg )
	    If _aRet[1]
	    	aMatX[_aRet[3],1] := "CP_:NIL"
		    lNillAble := Iif(aMatX[_aRet[3],2]=='true',.T.,.F.)
	    EndIf
	    cElemento := AllTrim( StrTran(cElemento,"_CH","") )
	    cElemento := AllTrim( StrTran(cElemento,"_OP","") )
	    cElemento := AllTrim( StrTran(cElemento,"_NC","") )
		Iif(lCampo,lCaOpc:=lOp,lElOpc:=lOp )
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica existencia														 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    aRet 	  := PLSBUSELE( cElemento,aMatX,lCampo,cCodPeg )
	    lAchou 	  := aRet[1]
	    cConteudo := aRet[2]
	    nPosFid	  := aRet[3]
	    cElemento := AllTrim( StrTran(cElemento,"CP_","") )
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Retorno																	 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    If !lAchou .And. !lCaOpc .And. !lElOpc .And. !lEleCh .And. !lEx .And. !lNillAble
			PLSLOGX(STR0059+cElemento+STR0060+cOrigCor,.F.) //"Elemento nЦo encontrado ( "###" ) na origem -> "
		ElseIf lAchou
			If (Empty( AllTrim(cConteudo) ) .and. ALLTRIM(UPPER(cElemento))<>"CODIGO" ) .And. lCampo .And. !lCaOpc  // Incluido o codigo no Array para posterior ValidaГЦo
				PLSLOGX(STR0061+cElemento+STR0062+cOrigCor,.F.) //"Conteudo do elemento ( "###" ) nЦo informado.  Origem -> "
				If lEleCh
					AaDd( aMatDad, { cElemento,"",cOrigCor } )
				EndIf
			ElseIf !Empty(cConteudo) .And. !lCampo
				PLSLOGX(STR0063+cElemento+STR0064+cOrigCor,.F.) //"Elemento ( "###" ) nЦo deve receber conteudo.  Origem -> "
			Else
				AaDd( aMatDad, { cElemento,cConteudo,Iif( !Empty(cConteudo),cOrigCor,"" ) } )
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campos no formato de matriz												 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If lCampo .And. Len(aMatX)>2
					nPosFid++
				    For nY:=nPosFid To Len(aMatX)
						aRet   	  := PLSBUSELE( "CP_"+cElemento,@aMatX,lCampo,cCodPeg )
						lAchou 	  := aRet[1]
					    cConteudo := aRet[2]
					    If lAchou
							AaDd( aMatDad, { cElemento,cConteudo,Iif( !Empty(cConteudo),cOrigCor,"" ) } )
						Else
							Exit
						EndIf
					Next
				EndIf
			EndIf
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica elemento Choice												 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    If lCh .And. lAchou
	        lEleCh := PLSDESCH( aMatS[nX+1] , IiF( ValType(aMatX[nPosFid])<>"A" , aMatX , aMatX[nPosFid] ) , cOrigCor+cElemento+"\")
	        lAchou := lEleCh
	    EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se achou																 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ElseIf lAchou

		aAuxX := aMatX
		If !lCampo .And. nPosFid > 0
			If ValType( aMatX[nPosFid] ) == "A"
				aAuxX := aMatX[nPosFid]
			ElseIf Len( aMatX ) == 2
				aAuxX := aMatX[nPosFid+1]
			EndIf
			If Len(aMatS)>=nX+1 .And. cElemento <> "CABECALHO"
				If  ValType(aMatS[nX+1]) <> "A"
					nPosFid := 0
				EndIf
			Else
				nPosFid := 0
			EndIf
		EndIf

		If At(";",cElemento) == 0 .And. !lCampo
			cOrig += cElemento+"\"
		EndIf
	    lFind := .T.
		While lFind
			PLSVLDXML( aMatS[nX],aAuxX,cOrig,aMatDad,Iif(lCh,lEleCh,lCh),cCodPeg )

		   	For nB:=1 To Len(aAuxX)
			    If ValType(aAuxX[nB]) == 'A' .And. At("CP_",aAuxX[nB,1]) == 0 .And. At("*",aAuxX[nB,1]) == 0
			    	nPosnH 	  := 0
			    	For nH:=1 To Len(aMatS)
			    		If ValType(aMatS[nH]) <> 'A' .And. At("EX_",aMatS[nH]) > 0 .And. aAuxX[nB,1] == Upper( AllTrim( StrTran(aMatS[nH],"EX_","") ) )
			    			nPosnH := nH+1
			    			Exit
			    		EndIf
			    	Next
			    	If nPosnH>0
						If At(";",aAuxX[nB,1]) == 0 .And. !lCampo
							cOrig += aAuxX[nB,1]+"\"
						EndIf

						PLSVLDXML( aMatS[nPosnH],aAuxX[nB],cOrig,aMatDad,Iif(lCh,lEleCh,lCh),cCodPeg )
					EndIf
			    EndIf
			Next

			If At(";",cElemento) == 0 .And. !lCampo
			    aRet  := PLSBUSELE( cElemento,aMatX,lCampo,cCodPeg)
			    lFind := aRet[1]
			    If lFind
					aAuxX := aMatX[aRet[3]]
					AaDd( aMatDad, { cElemento,"","" } )
				EndIf
			Else
				lFind := .F.
			EndIf
		EndDo
		cOrig  := cOrigCor
	EndIf
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(aMatDad)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSBUSELE ЁAutor  Ё Alexander Santos            Ё Data Ё 22.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁBusca Elemento na matriz											Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSBUSELE(cElemento,aMatX,lCampo,cCodPeg)
LOCAL nPos		:= 0
LOCAL cConteudo := ""
LOCAL lFind 	:= .F.
LOCAL lFEle 	:= .F.
LOCAL bBlockXml   := nil
DEFAULT cCodPeg := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Procura elemento na matriz												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ( lFEle := ( nPos := aScan(aMatX,{|x|x == cElemento } ) ) == 0 )
    If Len(aMatX)>=2 .And. ValType(aMatX[2]) == "A"
		nPos := aScan( aMatX,{|x|x[1] == cElemento },2 )
		If lCampo .And. nPos == 0
			nPos := aScan( aMatX,{|x|x[1] == AllTrim( StrTran(cElemento,"CP_","") ) },2 )
		EndIf
	Else
		nPos := 0
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se achou																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nPos>0
	lFind := .T.
	If !lFEle
		aMatX[nPos]	:= "*"+aMatX[nPos]
	Else
		aMatX[nPos,1] := "*"+aMatX[nPos,1]
	EndIf
	If lCampo
	    If ValType(aMatX[nPos]) == "A"
			cConteudo := aMatX[nPos,2]
		Else
			cConteudo := aMatX[2]
		EndIf
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( {lFind,cConteudo,nPos} )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPLSTPTRAN ЁAutor  Ё Alexander Santos            Ё Data Ё 22.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁProcessamento conforme tipo de transacao							Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSTPTRAN(cNomeArq,cDatHor,aMatXCab,aMatXPre,aMatXEpi,cFileHas,oProcess,cCodPeg,lOk,aDadosXml)
LOCAL nI,nY
LOCAL nPos		:= 0
LOCAL nPosAux	:= 0
LOCAL nPosNext	:= 0
LOCAL nTotGui	:= 0
LOCAL cHash	    := ""
LOCAL cContHash := ""
LOCAL cTpTran	:= ""
LOCAL cGuia		:= ""
LOCAL cTpGuias	:= ""
LOCAL cConteudo := ""
LOCAL cTranRet  := ""
LOCAL cOrigem	:= ""
LOCAL cTagOri	:= ""
LOCAL cNomApl	:= ""
LOCAL cVerApl	:= ""
LOCAL cFabApl	:= ""
LOCAL lHasAr	:= .F.
LOCAL lHasCo	:= .F.
LOCAL cTime		:= Time()
LOCAL nIniSeg	:= Seconds()
LOCAL aMatAux 	:= {}
LOCAL aMatNew 	:= {}
LOCAL aRet	    := {}
LOCAL aMatRet   := {}
LOCAL aMatCri	:= {}
LOCAL aMatC   	:= {}
LOCAL aMatM   	:= {}
LOCAL cTipo     := ""
LOCAL bBlockXml   := nil
LOCAL aTagsExp		:= {}
LOCAL aRetTrans	:= {}
LOCAL xRetTrans	:= {}
LOCAL cExpVld		:= ""
LOCAL cExpMont		:= ""
LOCAL oError		:= nil
LOCAL cCodRP
LOCAL nIdx
LOCAL aDadosRet	:= {}
LOCAL cTpCab := ""			//1,5
LOCAL cCCCab := ""			//2,6
LOCAL cCodRda := ""		//3,15
LOCAL cNomRda := ""		//4
LOCAL cMatric := ""		//7
LOCAL cNomeUsu := ""		//8
LOCAL cNumeSeq := ""		//9,13
LOCAL cNumAut := ""		//10
LOCAL lHonorario := .F.	//11
LOCAL lResIntern := .F.	//12
LOCAL dDatPro := ""		//14
LOCAL cCNES := ""			//16
LOCAL lExisBVR	:= .F.
PRIVATE aDados	:= aDadosXml //dados do XML a partir da versao 3 da TISS
DEFAULT oProcess:= nil
DEFAULT cCodPeg	:= ""
DEFAULT lOk	:= lOkXML
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If (TISVERS < "3")

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Valida Cabecalho														 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	AaDd( aMatRet , PLSVLDXML(aMatCab,aMatXCab,nil,nil,nil,cCodPeg) )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Valida Corpo															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	AaDd( aMatRet , PLSVLDXML(aMatPre,aMatXPre,nil,nil,nil,cCodPeg) )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Valida Epilogo															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	AaDd( aMatRet , PLSVLDXML(aMatEpi,aMatXEpi,nil,nil,nil,cCodPeg) )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica campos do software gerador - verao >= 2_02_02  				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lVerTISS
		cNomApl := PLSPEGCON("NOMEAPLICATIVO",aMatRet[1],cCodPeg)
		cVerApl := PLSPEGCON("VERSAOAPLICATIVO",aMatRet[1],cCodPeg)
		cFabApl := PLSPEGCON("FABRICANTEAPLICATIVO",aMatRet[1],cCodPeg)
	EndIf

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Ajusta cabecalho														 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nI:=1 To Len(aMatRet[1])
		If !Empty(aMatRet[1,nI,2])
		    AaDd(aMatC,aMatRet[1,nI])
		EndIf
	Next

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Tipos de Guias Prestador para Operadora TISS <= 2.02.03                  Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cTpGuias :=	"GUIACONSULTA,"							//Lote Guias
	cTpGuias +=	"GUIASP_SADT,"							//Lote Guias
	cTpGuias +=	"GUIAHONORARIOINDIVIDUAL,"				//Lote Guias
	cTpGuias +=	"GUIARESUMOINTERNACAO,"					//Lote Guias
	cTpGuias +=	"GUIAODONTOLOGIA,"				   		//Lote Guias 					- Pendente
	cTpGuias +=	"GUIACONSULTAREAPRESENTACAO,"			//Lote Guias
	cTpGuias +=	"GUIASP_SADTREAPRESENTACAO,"			//Lote Guias
	cTpGuias +=	"GUIAHONORARIOINDIVIDUALREAPRESENTACAO,"//Lote Guias
	cTpGuias +=	"GUIARESUMOINTERNACAOREAPRESENTACAO,"	//Lote Guias
	cTpGuias +=	"GUIAODONTOLOGIAREAPRESENTACAO,"		//Lote Guias 					- Pendente
	cTpGuias +=	"GUIASOLICITACAOSADT,"                  //Solicitacao Procedimento
	cTpGuias +=	"GUIASOLICINTERNACAO,"					//Solicitacao Procedimento
	cTpGuias +=	"GUIASOLICITACAOPRORROGACAO,"			//Solicitacao Procedimento
	cTpGuias +=	"GUIASOLICITACAOODONTOLOGIA,"			//Solicitacao Procedimento 		- Pendente
	cTpGuias +=	"VERIFICAELEGIBILIDADE,"				//Verifica Elegibilidade
	cTpGuias +=	"DADOSGUIA,"							//Cancela Guia
	cTpGuias +=	"CANCELA_GUIA,"							//Cancela Guia
	cTpGuias +=	"IDENTIFICACAOSOLICITACAO,"             //Solicitacao Status Autorizacao
	cTpGuias +=	"SOLICITACAODEMONSTRATIVORETORNO,"		//Solicitacao Demostrativo 		- Pendente
	cTpGuias +=	"DEMONSTRATIVOANALISECONTA,"			//Demonstrativos Retorno 		- Pendente
	cTpGuias +=	"DEMONSTRATIVOODONTOLOGIA,"             //Demonstrativos Retorno 		- Pendente
	cTpGuias +=	"DEMONSTRATIVOPAGAMENTO,"               //Demonstrativos Retorno 		- Pendente
	cTpGuias +=	"DETALHEPROTOCOLO"						//Solicitacao Status Protocolo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Procura o tipo de guia													       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cGuia := PLSPCONGR(cTpGuias,"",aMatRet[2],"E",nil,.F.,nil,cCodPeg)

	If !Empty(cGuia)
		nPos	 := aScan(aMatRet[2],{|x|x[1] == cGuia },(nPos+1) )
		nPosAux	 := nPos

		While nPosAux > 0
			For nI:=1 To (nPos-1)
				AaDd(aMatAux,aMatRet[2,nI])
			Next
			nPosNext := aScan(aMatRet[2],{|x|x[1] == cGuia },(nPosAux+1) )
			If nPosAux>nPos .And. nPosNext == 0
			   nPosNext := Len(aMatRet[2])+1
			EndIf
			If nPosNext > 0
				For nI:=nPosAux To (nPosNext-1)
					AaDd(aMatAux,aMatRet[2,nI])
				Next
			ElseIf nPosAux == nPos
			   aMatAux := aMatRet[2]
			EndIf
			nPosAux := nPosNext
			If Len(aMatAux) > nPos
				For nI:=1 To Len(aMatAux)
					If !Empty(aMatAux[nI,2])
					    AaDd(aMatNew,aMatAux[nI])
					EndIf
				Next
			    AaDd(aMatM,aMatNew)
			EndIf
		    If nPosNext == Len(aMatRet[2])+1
			    nPosAux := 0
		    EndIf
			aMatAux := {}
			aMatNew := {}
		EndDo
	Else
		PLSLOGX(STR0068+cTpGuias+" ) ",.F.) //"Tipo de guia nЦo encontrado ( "
	EndIf
Else
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Tipos de Guias Prestador para Operadora TISS 3.00.01                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cTpGuias :=	"GUIACONSULTA,"								//Lote Guias
	cTpGuias +=	"GUIASP_SADT,"								//Lote Guias
	cTpGuias +=	"GUIAHONORARIOS,"				     	//Lote Guias
	cTpGuias +=	"GUIAHONORARIOINDIVIDUAL,"					//Lote Guias
	cTpGuias +=	"GUIARESUMOINTERNACAO,"						//Lote Guias
	cTpGuias +=	"GUIAODONTO,"									//Lote Guias
	cTpGuias +=	"SOLICITACAOSP_SADT,"						//Solicitacao Procedimento
	cTpGuias +=	"SOLICITACAOINTERNACAO,"						//Solicitacao Procedimento
	cTpGuias +=	"SOLICITACAOPRORROGACAO,"					//Solicitacao Procedimento
	cTpGuias +=	"SOLICITACAOODONTOLOGIA,"					//Solicitacao Procedimento
	cTpGuias +=	"SOLICITASTATUSAUTORIZACAO,"				//Solicitacao Status Autorizacao
	cTpGuias +=	"VERIFICAELEGIBILIDADE,"						//Verifica Elegibilidade
	cTpGuias +=	"CANCELAGUIA"									//Cancela Guia
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Procura o tipo de guia													       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cGuia := PLSTPGUIA(cTpGuias, aDados)

	If !Empty(cGuia)
		nPos	 := aScan(aDados,{|x|x[1] == cGuia },(nPos+1) )
		nPosAux	 := nPos

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё cabecalho														 					Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		For nI:=1 To (nPos-1)
			If !Empty(aDados[nI,3])
			    AaDd(aMatC,aDados[nI])
			EndIf
		Next

		While nPosAux > 0
			For nI:=1 To (nPos-1)
				AaDd(aMatAux,aDados[nI])
			Next
			nPosNext := aScan(aDados,{|x|x[1] == cGuia },(nPosAux+1) )
			If nPosAux>nPos .And. nPosNext == 0
			   nPosNext := Len(aDados)+1
			EndIf
			If nPosNext > 0
				For nI:=nPosAux To (nPosNext-1)
					AaDd(aMatAux,aDados[nI])
				Next
			ElseIf nPosAux == nPos
			   aMatAux := aDados
			EndIf
			nPosAux := nPosNext
			If Len(aMatAux) > nPos
				For nI:=1 To Len(aMatAux)
					If !Empty(aMatAux[nI,3])
					    AaDd(aMatNew,aMatAux[nI])
					EndIf
				Next
			    AaDd(aMatM,aMatNew)
			EndIf
		    If nPosNext == Len(aDados)+1
			    nPosAux := 0
		    EndIf
			aMatAux := {}
			aMatNew := {}
		EndDo
	Else
		PLSLOGX(STR0068+cTpGuias+" ) ",.F.) //"Tipo de guia nЦo encontrado ( "
	EndIf

EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se em consulta ou sp-sadt ou internacao						 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Do Case
	Case cGuia $ "GUIACONSULTA,GUIACONSULTAREAPRESENTACAO"
	   cTipo 	:= "1"
	Case cGuia $ "GUIASOLICITACAOSADT,GUIASP_SADT,GUIASP_SADTREAPRESENTACAO,SOLICITACAOSP_SADT"
	   cTipo 	:= "2"
	Case cGuia $ "GUIASOLICINTERNACAO,GUIASOLICITACAOPRORROGACAO,GUIAHONORARIOINDIVIDUAL,GUIAHONORARIOINDIVIDUALREAPRESENTACAO,GUIARESUMOINTERNACAO,GUIARESUMOINTERNACAOREAPRESENTACAO,SOLICITACAOINTERNACAO,SOLICITACAOPRORROGACAO"
	   cTipo 	:= "3"
	Case cGuia $ "GUIAODONTOLOGIA,GUIAODONTOLOGIAREAPRESENTACAO,GUIAODONTO"
	   cTipo 	:= "4"
EndCase

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica tipo de transacao recebida e o retorno							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If TISVERS < "3" .AND. Len(aMatRet) > 0 .AND. Len(aMatRet[1]) > 0
	cTpTran  := PLSPEGCON("TIPOTRANSACAO",aMatRet[1],cCodPeg)
	cNumeSeq := PLSPEGCON("SEQUENCIALTRANSACAO",aMatRet[1],cCodPeg)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Dados para informacao do destino do retorno								 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cTagOri	 := "registroANS"
	cOrigem  := PLSPCONGR(Upper(cTagOri),'\CABECALHO\ORIGEM\',aMatRet[1],nil,nil,nil,nil,cCodPeg)
	If Empty(cOrigem)
		cTagOri	 := 'CPF'
		cOrigem  := AllTrim( PLSPCONGR(Upper(cTagOri),"CABECALHO\ORIGEM\CODIGOPRESTADORNAOPERADORA",aMatRet[1],nil,nil,nil,nil,cCodPeg) )
		If Empty(cOrigem)
			cTagOri	 := 'CNPJ'
			cOrigem  := AllTrim( PLSPCONGR(Upper(cTagOri),"CABECALHO\ORIGEM\CODIGOPRESTADORNAOPERADORA",aMatRet[1],nil,nil,nil,nil,cCodPeg) )
			If Empty(cOrigem)
				cTagOri	 := 'cnpjPagador'
				cOrigem  := AllTrim( PLSPCONGR(Upper(cTagOri),"CABECALHO\ORIGEM",aMatRet[1],nil,nil,nil,nil,cCodPeg) )
				If Empty(cOrigem)
					cTagOri	 := 'codigoPrestadorNaOperadora'
					cOrigem  := PLSPCONGR(Upper(cTagOri),"CABECALHO\ORIGEM\CODIGOPRESTADORNAOPERADORA",aMatRet[1],nil,nil,nil,nil,cCodPeg)
				EndIf
			EndIf
		EndIf
	EndIf
ElseIf (TISVERS >= "3")
	cTpTran  := PVLRTAGXML(aDados, "TIPOTRANSACAO")
	cNumeSeq := PVLRTAGXML(aDados, "SEQUENCIALTRANSACAO")
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Dados para informacao do destino do retorno								 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cTagOri	 := "REGISTROANS"
	cOrigem  := PVLRTAGXML(aDados, "\CABECALHO\ORIGEM\" + cTagOri)
	If Empty(cOrigem)
		cTagOri	 := 'CPF'
		cOrigem  := PVLRTAGXML(aDados, "\CABECALHO\ORIGEM\IDENTIFICACAOPRESTADOR\" + cTagOri)
		If Empty(cOrigem)
			cTagOri	 := 'CNPJ'
			cOrigem  := PVLRTAGXML(aDados, "\CABECALHO\ORIGEM\IDENTIFICACAOPRESTADOR\" + cTagOri)
			If Empty(cOrigem)
				cTagOri	 := 'codigoPrestadorNaOperadora'
				cOrigem  := PVLRTAGXML(aDados, "\CABECALHO\ORIGEM\IDENTIFICACAOPRESTADOR\" + cTagOri)
			EndIf
		EndIf
	EndIf
EndIf


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tipo de transacao e retorno												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Do Case
   Case cTpTran $ "ENVIO_LOTE_GUIAS,RE_APRESENTACAO_GUIA"
	    cTranRet := "PROTOCOLO_RECEBIMENTO=protocoloRecebimento"
   Case cTpTran == "SOLICITACAO_PROCEDIMENTOS"
		If (TISVERS < "3")
	    	cTranRet := "RESPOSTA_SOLICITACAO=autorizacaoServico"//AUTORIZACAO_ODONTOLOGIA=autorizacaoServico
	    Else
	    	cTranRet := "RESPOSTA_SOLICITACAO=autorizacaoProcedimento"
	    EndIf
   Case cTpTran $ "SOLICITA_STATUS_AUTORIZACAO,STATUS_AUTORIZACAO"
	   	cTranRet := "STATUS_AUTORIZACAO=situacaoAutorizacao"
   Case cTpTran == "CANCELA_GUIA"
	   	cTranRet := "CANCELAMENTO_GUIA_RECIBO=reciboCancelaGuia"
   Case cTpTran == "VERIFICA_ELEGIBILIDADE"
		cTranRet := "SITUACAO_ELEGIBILIDADE=respostaElegibilidade"
   Case cTpTran == "SOLIC_STATUS_PROTOCOLO"
   		cTranRet := "SITUACAO_PROTOCOLO=situacaoProtocolo"
   Case cTpTran == "SOLIC_DEMONSTRATIVO_RETORNO"
   		cTranRet := "DEMONSTRATIVO_PAGAMENTO=demonstrativosRetorno_demosntrativoPagamento,"+;
   					"DEMONSTRATIVO_ANALISE_CONTA_MEDICA=demonstrativosRetorno_demosntrativoAnaliseContaMedica,"+;
   					"DEMONSTRATIVO_ODONTOLOGIA=demonstrativosRetorno_demosntrativoOdontologia"
   Case cTpTran == "RECURSO_GLOSA"
   		cTranRet := "RESPOSTA_RECURSO_GLOSA=reciboRecursoGlosa"
EndCase

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processamento															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lOk
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica tipo de transacao com a transacao								 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If At(cGuia,"GUIASOLICITACAOSADT,SOLICITACAOSP_SADT,GUIASOLICINTERNACAO,SOLICITACAOINTERNACAO,GUIASOLICITACAOPRORROGACAO,SOLICITACAOPRORROGACAO,GUIASOLICITACAOODONTOLOGIA,GUIAODONTO") > 0 .And. cTpTran=="ENVIO_LOTE_GUIAS"
		PLSLOGX(STR0069+cTpTran+STR0070+cGuia+STR0003,.F.)	 //"Tipo de transaГЦo ( "###" ) invalido para o tipo de guia ( "###" ) "
	EndIf

	If (TISVERS < "3")
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Mostra log de processamento
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		if !l974Xml
			If !lOnline
				If GetRpoRelease()=="R1.1"
					oSelf:SetRegua1(Len(aMatM))
				Else
					ProcRegua(Len(aMatM))
				EndIf
			EndIf
		endIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Case
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		Do Case

		   Case cTpTran $ "ENVIO_LOTE_GUIAS,RE_APRESENTACAO_GUIA"
				nTotGui := Len(aMatM)

				if l974Xml
					oProcess:setRegua2(nTotGui)
				endIf

		        For nI:=1 To nTotGui

			        If lOk
						if l974Xml
			        		oProcess:IncRegua2("Guia ["+cValToChar(nI)+"] do total ["+cValToChar(nTotGui)+"]")
	                    endIf

	                    xRft := PLSLGSP( cGuia,cNomeArq,cDatHor,aMatC,aMatM[nI],lHasAr,lHasCo, .F.,cCodPeg,lOk,nI)
						AaDd( aRet, xRft)
						If !lProcLog
							Exit
						EndIf
					EndIf
				Next
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Mostra log de processamento												 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

				If lProcLog
					PLSMOSPRC(aMatM,aRet,cCodPeg)
				EndIf

				lProcLog := .T.

		   Case cTpTran == "SOLICITACAO_PROCEDIMENTOS"
		        For nI:=1 To Len(aMatM)
			        If lOk
			        	xRft := PLSLGSP( cGuia,cNomeArq,cDatHor,aMatC,aMatM[nI],lHasAr,lHasCo,.F.,cCodPeg,lOk )
						AaDd( aRet, xRft )
						If !lProcLog
							Exit
						EndIf
					EndIf
				Next
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Mostra log de processamento												 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If lProcLog
					if l974Xml
			  			oProcess:IncRegua2("Gravando Log da Importacao!")
	            	endIf
					PLSMOSPRC(aMatM,aRet,cCodPeg)
				EndIf
				lProcLog := .T.

		   Case cTpTran == "SOLICITA_STATUS_AUTORIZACAO"
		        For nI:=1 To Len(aMatM)
			        If lOk
			            If nI<Len(aMatM)
					        AaDd(aMatM[nI], aMatM[ Len(aMatM) , Len(aMatM[Len(aMatM)]) ] )
					    EndIf
						AaDd( aRet, PLSSA( cGuia,cNomeArq,cDatHor,aMatC,aMatM[nI],lHasAr,lHasCo,cCodPeg ) )
					EndIf
				Next

		   Case cTpTran == "CANCELA_GUIA"
		        For nI:=1 To Len(aMatM)
			        If lOk
						AaDd( aRet, PLSCG( cGuia,cNomeArq,cDatHor,aMatC,aMatM[nI],lHasAr,lHasCo,cCodPeg ) )
					EndIf
				Next

		   Case cTpTran == "VERIFICA_ELEGIBILIDADE"
				AaDd( aRet, PLSVE( cGuia,cNomeArq,cDatHor,aMatC,aMatM[1],lHasAr,lHasCo,cCodPeg ) )

		   Case cTpTran == "SOLIC_STATUS_PROTOCOLO"
		        If lOk
					aRetAux := PLSSP( cGuia,cNomeArq,cDatHor,aMatC,aMatM[1],lHasAr,lHasCo,cCodPeg )
					For nI:=1 To Len(aRetAux[2])
						aRetAux[1,9] := aRetAux[2,nI,1]
						AaDd( aRet, { aClone(aRetAux[1]),aRetAux[2,nI,2]} )
					Next
				EndIf

		   Case cTpTran == "SOLIC_DEMONSTRATIVO_RETORNO"
		   OtherWise
				PLSLOGX(STR0071+cTpTran+STR0003,.F.)//"TransaГЦo nЦo definida nos Schemas ( "###" ) "
		EndCase
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Log do Fim da gravacao													 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Else // TISS 3.0
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё TISS 3.0													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If !PlsAliasExi("BVR") .AND. cTpTran $ "ENVIO_LOTE_GUIAS,RE_APRESENTACAO_GUIA,SOLICITACAO_PROCEDIMENTOS"
			nTotGui := Len(aMatM)
			// Ajusta posiГao do Array TISS 2 x TISS 3
			PlsAjsArT(@aMatC)
			if l974Xml
				oProcess:setRegua2(nTotGui)
			endIf

			For nI:=1 To nTotGui
				PlsAjsArT(@aMatM, nI)
			    If lOk
					If l974Xml
						oProcess:IncRegua2("Guia ["+cValToChar(nI)+"] do total ["+cValToChar(nTotGui)+"]")
					endIf

					xRft := PLSLGSP3( cGuia,cNomeArq,cDatHor,aMatC,aMatM[nI],lHasAr,lHasCo, .F.,cCodPeg,lOk,nI)
					AaDd( aRet, xRft)
					If !lProcLog
						Exit
					EndIf
				EndIf
			Next
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Mostra log de processamento												 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

			If lProcLog
				PLSMOSPRC(aMatM,aRet,cCodPeg)
			EndIf
			lProcLog := .T.
		Else
			If PlsAliasExi("BVR")
				BVR->(DbSelectArea("BVR"))
				BVR->(DbSetOrder(1)) //BVR_FILIAL+BVR_TISVER+BVR_TRANS
				If cTpTran $ "ENVIO_LOTE_GUIAS,RE_APRESENTACAO_GUIA,SOLICITACAO_PROCEDIMENTOS"
					lExisBVR := (BVR->(MsSeek(xFilial("BVR")+TISVERS+cTpTran)))
				EndIf
				If cTpTran $ "ENVIO_LOTE_GUIAS,RE_APRESENTACAO_GUIA,SOLICITACAO_PROCEDIMENTOS" .AND. !lExisBVR
					nTotGui := Len(aMatM)
					// Ajusta posiГao do Array TISS 2 x TISS 3
					PlsAjsArT(@aMatC)
					if l974Xml
						oProcess:setRegua2(nTotGui)
					endIf

					For nI:=1 To nTotGui
						PlsAjsArT(@aMatM, nI)
					    If lOk
							If l974Xml
								oProcess:IncRegua2("Guia ["+cValToChar(nI)+"] do total ["+cValToChar(nTotGui)+"]")
							endIf

							xRft := PLSLGSP3( cGuia,cNomeArq,cDatHor,aMatC,aMatM[nI],lHasAr,lHasCo, .F.,cCodPeg,lOk,nI)
							AaDd( aRet, xRft)
							If !lProcLog
								Exit
							EndIf
						EndIf
					Next
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Mostra log de processamento												 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

					If lProcLog
						PLSMOSPRC(aMatM,aRet,cCodPeg)
					EndIf
					lProcLog := .T.

				ElseIf (BVR->(MsSeek(xFilial("BVR")+TISVERS+cTpTran)))
					cExpVld := BVR->BVR_EXPVLD

					// Comentado o tratamento do erro pois conflitava com a execuГЦo de importaГao das guias anter
					//Begin Sequence
						xRetTrans := &(cExpVld)

						If (ValType(xRetTrans) == "C")
							//caso a funcao da transacao retorne um dado do tipo string, quer dizer que o cliente customizou a transacao na tabela BVR e retornou somente o XML
							Return { xRetTrans }
						ElseIf (ValType(xRetTrans) == "A")
							aRetTrans := xRetTrans
						EndIf
					//End Sequence
					//ErrorBlock(oError)
					cAteRN := ""
					For nI := 1 To Iif (len(aRetTrans) > 0, len(aRetTrans), 1)
						If (cTpTran == "VERIFICA_ELEGIBILIDADE" .OR. cTpTran == "CANCELA_GUIA" .OR. cTpTran == "SOLIC_STATUS_PROTOCOLO" .OR. cTpTran == "SOLICITA_STATUS_AUTORIZACAO")

							cCodRP := PVLRTAGXML(aDados, "\DADOSPRESTADOR\CPFCONTRATADO,\DADOSCONTRATADO\CPFCONTRATADO", nI)
							cCodRP := cCodRP+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCodRP) )
							nIdx := 4
							If (Empty(cCodRP))
								cCodRP := PVLRTAGXML(aDados, "\DADOSPRESTADOR\CNPJCONTRATADO,\DADOSCONTRATADO\CNPJCONTRATADO", nI)
								If (Empty(cCodRP))
									cCodRP := PVLRTAGXML(aDados, "\DADOSPRESTADOR\CODIGOPRESTADORNAOPERADORA,\DADOSCONTRATADO\CODIGOPRESTADORNAOPERADORA", nI)
									nIdx := 1
								EndIf
							EndIf

							cCodRda := ""
							cNomRda := ""
							cTpCab := ""
							cCCCab := ""
							cCNES := ""
							BAU->( DbSetOrder( nIdx ) ) //BAU_FILIAL + BAU_CPFCGC ou  BAU_CODIGO ou BAU_CODBB0
							If BAU->( MsSeek( xFilial("BAU")+cCodRP ) )
								cCodRda := BAU->BAU_CODIGO
				    			cNomRda := AllTrim(BAU->BAU_NOME)
				    			cTpCab  := AllTrim(BAU->BAU_TIPPE)
				    			cCCCab  := AllTrim(BAU->BAU_CPFCGC)
				    			cCNES 	:= AllTrim(BAU->BAU_CNES)
							EndIf

							cMatric := PVLRTAGXML(aDados, "\NUMEROCARTEIRA", nI)
							cNomeUsu := PVLRTAGXML(aDados, "\NOMEBENEFICIARIO", nI)
							dDatPro := PVLRTAGXML(aDados, "\DATAREGISTROTRANSACAO", nI)
							cAteRN := ""
							If (cTpTran == "CANCELA_GUIA" .OR. cTpTran == "SOLIC_STATUS_PROTOCOLO" .OR. cTpTran == "SOLICITA_STATUS_AUTORIZACAO")
								If (cTpTran == "SOLIC_STATUS_PROTOCOLO")
									cNumAut := aRetTrans[nI, 2]
									cNumeSeq := PVLRTAGXML(aDados, "\NUMEROPROTOCOLO", nI)
								Else
									cNumAut := PVLRTAGXML(aDados, "\NUMEROGUIAPRESTADOR", nI)
								EndIf

								If !Empty(cNumAut)
									BEA->( DbSetOrder(1) ) //BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT + DTOS(BEA_DATPRO) + BEA_HORPRO
									If !BEA->( MsSeek( xFilial("BEA")+cNumAut ) )
										PLSLOGX(STR0132+cNumAut+STR0003,.F.,,,"2906") //"Guia nЦo encontrada -> ( "###" ) "
									Else
										If (cTpTran == "SOLIC_STATUS_PROTOCOLO" .OR. cTpTran == "SOLICITA_STATUS_AUTORIZACAO")
											//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Se for atendimento de intercambio devolve a matricula antiga			 Ё
											//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
											cAteRN := If(BEA->BEA_ATERNA=='1','S','N')
											If BEA->BEA_TIPUSR == "01"
												cMatric := BEA->BEA_MATANT
											Else
												cMatric := BEA->(BEA_OPEUSR+BEA_CODEMP+BEA_MATRIC+BEA_TIPREG+BEA_DIGITO)
											EndIf
											cNomeUsu := BEA->BEA_NOMUSR

											If (cTpTran == "SOLIC_STATUS_PROTOCOLO")
												dDatPro := BEA->BEA_DTDIGI //Data de envio do lote de guias de cobranГa para a operadora
											EndIf
										Else
											dDatPro := BEA->BEA_DATPRO
										EndIf
									EndIf
								Else
									PLSLOGX(STR0132+cNumAut+STR0003,.F.,,,"2906") //"Guia nЦo encontrada -> ( "###" ) "
								EndIf
							EndIf
						EndIf

						aRetAux := {}
						aAdd(aRetAux, cTpCab) 					//1
						aAdd(aRetAux, cCCCab) 					//2
						aAdd(aRetAux, cCodRda) 				//3
						aAdd(aRetAux, cNomRda) 				//4
						aAdd(aRetAux, cTpCab) 					//5
						aAdd(aRetAux, cCCCab) 					//6
						aAdd(aRetAux, cMatric) 				//7
						aAdd(aRetAux, cNomeUsu) 				//8
						aAdd(aRetAux, cNumeSeq) 				//9
						aAdd(aRetAux, cNumAut) 				//10
						aAdd(aRetAux, lHonorario) 				//11
						aAdd(aRetAux, lResIntern) 				//12
						aAdd(aRetAux, cNumeSeq) 				//13
						aAdd(aRetAux, Iif(ValType(dDatPro) == "D",dDatPro, PLSAJUDAT(dDatPro))) 		//14
						aAdd(aRetAux, cCodRda) 				//15
						aAdd(aRetAux, cCNES)					//16
						aAdd(aRetAux, 0)//17
						aAdd(aRetAux, cAteRN)//18
						
						aAdd(aDadosRet, aRetAux)
					Next

					For nI := 1 To Len(aDadosRet)
						aAdd(aRet, { ;
							Iif(Len(aDadosRet) < nI, aDadosRet[Len(aDadosRet)], aDadosRet[nI]), ;
							Iif(Len(aRetTrans) == 0, Nil, Iif(Len(aRetTrans) < nI, aRetTrans[Len(aRetTrans)], aRetTrans[nI])) ;
						})
					Next
				EndIf
			EndIf
		EndIf
	EndIf
	PLSLOGX("",,.F.)
	PLSLOGX(STR0072+AllTrim( Str( (Seconds()-nIniSeg)/60,12,3) )+STR0003,,.F.) //### //### //"DuraГЦo do processamento da guia (checagem de regras e gravaГЦo da guia) ( "###" ) "
	PLSLOGX("",,.F.)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorno com dados mais nao consegue processar							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aMatM)>0 .And. Len(aRet)==0
	aRet := {{}}
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rorina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( { aRet,cTranRet,cNumeSeq,cOrigem,cTagOri,cNomApl,cVerApl,cFabApl } )
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSMOSPRC ЁAutor  Ё Alexander Santos            Ё Data Ё 22.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁMostra dados do processamento da guia								Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSMOSPRC(aMatM,aRet,cCodPeg)
LOCAL nI,nY
LOCAL lCab	  := .T.
LOCAL lIntRes := .F.
LOCAL aMatCri := {}
LOCAL aMatInf := {}
LOCAL aRetCri := {}
LOCAL cMsgS	  := ""
LOCAL cMsgN	  := ""
LOCAL cMsgAT  := ""
LOCAL cMsgNT  := "NAO AUTORIZADA"   //"NAO AUTORIZADA"
LOCAL cMsgAP  := "AUTORIZACAO PARCIAL"  //"AUTORIZACAO PARCIAL"
LOCAL nTotNGrv:= 0
LOCAL nTotAP  := 0
LOCAL nTotAT  := 0
LOCAL nTotNT  := 0
LOCAL nVAprTot:= 0
LOCAL cTexto := ""
LOCAL cCodInt := PlsIntPAd()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rorina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BXX->(DbSetORder(6))
If BXX->(MsSeek(xFilial("BXX")+cCodInt+cCodPeg))
	BXX->(Reclock("BXX",.F.))

	If Len(aRet) > 0 .And. Len(aRet[1]) > 0


		cTexto := "****** INICIO - INFORMACAO DO PROCESSAMENTO DO ARQUIVO ******"+CRLF
		cTexto += ""+CRLF

		For nI:=1 To Len(aRet)

		    If aRet[nI,1,11] .Or. aRet[nI,1,12]
		        lIntRes := .T.
		    	cMsgN   := "GUIA NAO ATUALIZADA"
		    	cMsgS   := "GUIA ATUALIZADA"
		    	cMsgAT  := ""
		    	cMsgNT  := ""
		    	cMsgAP  := ""
		    Else
		    	cMsgN   := "GUIA NAO GRAVADA"
		    	cMsgS   := "GUIA GRAVADA"
		    	cMsgAT  := ""
		    	cMsgNT  := ""
		    	cMsgAP  := ""
		    EndIf
		    If Len(aRet[nI,2]) > 0
			   	cTexto +=  IiF( Empty(aRet[nI,2,2]) , cMsgN+"  --  " , cMsgS + STR0084 + aRet[nI,2,2] + STR0085 )  + IiF( lIntRes , "" , Iif( aRet[nI,2,1] .And. Len(aRet[nI,2,4] ) > 0 , cMsgAP , IiF( aRet[nI,2,1] , cMsgAT , cMsgNT ) ) )+CRLF
			    If Empty(aRet[nI,2,2])
					nTotNGrv++
				EndIf
				If aRet[nI,2,1] .And. Len(aRet[nI,2,4])>0
					nTotAP++
				ElseIf aRet[nI,2,1]
					nTotAT++
				Else
					nTotNT++
				EndIf

		        aMatInf := aRet[nI,2,10]
		        If Len(aMatInf)>0
					cTexto += Space(3)+"** INFORMACOES COMPLEMENTARES"+CRLF
					For nY := 1 To Len(aMatInf)
					    If !Empty(AllTrim(aMatInf[nY,2]))
					        If AllTrim(aMatInf[nY,2]) == "NIL"
								cTexto +=  Space(3) + AllTrim(aMatInf[nY,1])+CRLF
							Else
								If AllTrim(aMatInf[nY,1]) == "VALOR TOTAL APR" //"VALOR TOTAL APR"
									cTexto +=   Space(3) + AllTrim(aMatInf[nY,1]) + Space( 25-Len( AllTrim(aMatInf[nY,1]) ) )+STR0088+AllTrim(TransForm( Val( aMatInf[nY,2] ),PLSMONEY) )+STR0089 +CRLF //### //### //" - [ "###" ]"
									nVAprTot += Val( aMatInf[nY,2] )
								Else
									If AllTrim(aMatInf[nY,1]) == 'NUM. GUIA PRESTADOR' .And. Len(aRet[nI,2,4])>0
										cTexto +=  Space(3) + AllTrim(aMatInf[nY,1]) + Space( 25-Len( AllTrim(aMatInf[nY,1]) ) )+STR0088+AllTrim(aMatInf[nY,2])+STR0089+CRLF   //### //### //" - [ "###" ]"
									Else
										cTexto +=  Space(3) + AllTrim(aMatInf[nY,1]) + Space( 25-Len( AllTrim(aMatInf[nY,1]) ) )+STR0088+AllTrim(aMatInf[nY,2])+STR0089+CRLF  //### //### //" - [ "###" ]"
									EndIf
								EndIf
							EndIf
						EndIf
			        Next
					cTexto +=""+CRLF
			    EndIf

				aMatCri := aRet[nI,2,4]
				lCab 	:= .T.
				For nY := 1 To Len(aMatCri)
					If !Empty( aMatCri[nY,2] )
						aRetCri := PLSRETCRI(aMatCri[nY,2])
						If lCab
							cTexto +=""+CRLF
							cTexto +=Space(3)+STR0090+CRLF   //"** CRITICA(S)"
							cTexto +=""+CRLF
							lCab := .F.
						EndIf
						cExiCri := aMatCri[nY,2]
						cTexto +=Space(3)+STR0091+AllTrim(aMatCri[nY,4])+"-"+AllTrim(aMatCri[nY,5])+STR0092+AllTrim(aMatCri[nY,2])+STR0023+AllTrim(aMatCri[nY,3])+CRLF //###### //###### //###### //"Sistema -> ("###") -  "###" - "
						cTexto +=Space(3)+STR0093+Space( 5+Len( AllTrim(aMatCri[nY,4])+"-"+AllTrim(aMatCri[nY,5]) ) )+AllTrim(aRetCri[1,1]+STR0023+aRetCri[1,2])+CRLF //### //### //### //"Tiss    -> "###" - "
					EndIf
				Next
				cTexto +=""+CRLF
			Else
			   	cTexto += cMsgN + "  --  " + IiF( lIntRes , "" , cMsgNT )+CRLF
				nTotNGrv := Len(aMatM)
			EndIf

		Next
	    cTexto +=""+CRLF
	    cTexto +="Numero de nota(s) no arquivo     ( "+StrZero(Len(aMatM),10)+STR0003+CRLF //"Numero de nota(s) no arquivo     ( "###" ) "
	    If lIntRes
		    cTexto +="Numero de nota(s) Atualizada(s)     ( "+StrZero(Len(aMatM)-nTotNGrv-nTotNT,10)+STR0003+CRLF //"Numero de nota(s) Atualizada(s)     ( "###" ) "
		    cTexto +="Numero de nota(s) nao Atualizada(s) ( "+StrZero(nTotNGrv+nTotNT,10)+STR0003+CRLF //"Numero de nota(s) nЦo Atualizada(s) ( "###" ) "
		Else
		    cTexto +="Numero de nota(s) Gravada(s)     ( "+StrZero(Len(aMatM)-nTotNGrv,10)+STR0003+CRLF //"Numero de nota(s) Gravada(s)     ( "###" ) "
		    cTexto +="Numero de nota(s) nao Gravada(s) ( "+StrZero(nTotNGrv,10)+STR0003+CRLF //"Numero de nota(s) nЦo Gravada(s) ( "###" ) "
		    cTexto +="--------------------------------------------------------------"+CRLF//"--------------------------------------------------------------"
		    cTexto +="Total Apr. Arqv.      ( "+AllTrim(TransForm(nVAprTot,PLSMONEY))+STR0003+CRLF//"Total Apr. Arqv.      ( "###" ) "
		EndIf
		cTexto +=""+CRLF
		cTexto +="****** FIM - INFORMACAO DO PROCESSAMENTO DO ARQUIVO ******"+CRLF//"****** FIM - INFORMAгцO DO PROCESSAMENTO DO ARQUIVO ******"
		cTexto +=""+CRLF

		MSMM(,TamSX3("BXX_DETREG")[1],,ansiToOem(cTexto),1,,,"BXX","BXX_CODREG")
	Else
		cTexto +=""+CRLF
		cTexto +="****** NADA FOI PROCESSADO ******"+CRLF//"****** NADA FOI PROCESSADO ******"
		cTexto +=""+CRLF

		MSMM(,TamSX3("BXX_DETREG")[1],,ansiToOem(cTexto),1,,,"BXX","BXX_CODREG")

	EndIf
	BXX->(MsUnlock())
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rorina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPLSLGSP   ЁAutor  Ё Alexander Santos            Ё Data Ё 22.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁProcessa guia.. no PLSXMOV  (Envio lote guias)                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSLGSP(cGuia,cNomeArq,cDatHor,aMatC,aMatM,lHasAr,lHasCo,lLotGui,cCodPeg,lOk,nSeqGui)
LOCAL nCont	  	:= 0
LOCAL nQtd		:= 0
LOCAL nIdx		:= 0
LOCAL nPos		:= 1
LOCAL nPosVlrApr:= 0
LOCAL nPosXX	:= 1
LOCAL cTpCab 	:= ""
LOCAL cCCCab	:= ""
LOCAL cTipo 	:= ""
LOCAL cOrigem	:= ""
LOCAL cObs		:= ""
LOCAL cSigla  	:= ""
LOCAL cCrm 	  	:= ""
LOCAL cUf 	  	:= ""
LOCAL cCodRP	:= ""
LOCAL cCodProf	:= ""
LOCAL cRdaPro  	:= ""
LOCAL cRdaCon  	:= ""
LOCAL cRdaOri  	:= ""
LOCAL cNomRda	:= ""
LOCAL cNomCont	:= ""
LOCAL cMatric	:= ""
LOCAL cNomeUsu	:= ""
LOCAL cData		:= ""
LOCAL cHora		:= ""
LOCAL cDataHora := ""
LOCAL cDtFimFat := ""
LOCAL cHrFimFat := ""
LOCAL cNumSen	:= ""
LOCAL cNumeLot  := ""
LOCAL cNumeSeq	:= ""
LOCAL cNumImp	:= ""
LOCAL cNumAut	:= ""
LOCAL cBAUSol 	:= ""
LOCAL cLocalExec:= "1"
LOCAL cTipoGrv  := "1"
LOCAL cNumEvo	:= ""
LOCAL cCodPad	:= ""
LOCAL cCodPadAlt:= ""
LOCAL cTpPessoa	:= ""
LOCAL cCPFCGC	:= ""
LOCAL cCNES		:= ""
LOCAL cIdenfic  := ""
LOCAL cNumImpOp	:= ""
LOCAL cNumEvoOp := ""
LOCAL cCrmRda   := ""
LOCAL cSlgRda   := ""
LOCAL cEstRda   := ""
LOCAL cNomPre	:= ""
LOCAL cPosPro	:= ""
LOCAL cOpeExe	:= ""
LOCAL cProExe	:= ""
LOCAL cCodPro   := ""
LOCAL cCodProAlt:= ""
LOCAL cNumSolInt:= ""
LOCAL cGuiPri	:= ""
LOCAL cNumeDNAux:= ""
LOCAL cNumeDN	:= ""
LOCAL cTipPro	:= ""
LOCAL cDescric	:= ""
LOCAL cConPrEx 	:= ""
LOCAL cNomRdEx 	:= ""
LOCAL cTagDia2  := ""
LOCAL cTagDia3	:= ""
LOCAL cTagDia4	:= ""
LOCAL cTagDia5	:= ""
LOCAL cTipPOr	:= ""
LOCAL cSeqBXX   := ""
LOCAL cVersao   := StrTran(TISVERS,"_",".")
LOCAL nTamObs   := (TamSX3("BEA_MSG01")[1])
LOCAL cOpeMov	:= PlsIntPad()
LOCAL cArqImp   := Left( cNomeArq,At(".",cNomeArq)-1 )
LOCAL lEvolu	:= .F.
LOCAL lInter	:= .F.
LOCAL lResInt   := .F.
LOCAL lHonor	:= .F.
LOCAL lAchouVlr := .F.
LOCAL lImpXml   := .T.
LOCAL aTpPRec	:= {}
LOCAL aRet    	:= {}
LOCAL aRetAux	:= {}
LOCAL aDados  	:= {}
LOCAL aMatIte 	:= {}
LOCAL aItens  	:= {}
LOCAL aRetTag	:= {}
LOCAL aMatPro	:= {}
LOCAL aMatEqu	:= {}
LOCAL bBlockXml := nil
Local cCodldp	:=	""
Local cChave	:=	""
LOCAL nIndUt	:=	0
LOCAL nInd1		:= 0
LOCAL nI		:= 1
LOCAL nE		:= 1
LOCAL nP		:= 1
LOCAL lNMudFs	:= .F.
LOCAL dDatAcat  := dDataBase
LOCAL nZ		:= 0
LOCAL nt		:= 0
LOCAL cCnpjPres :=""
LOCAL cTipFat	:= ""
LOCAL cEspBD6	:= ""
DEFAULT lLotGui	:= .F.
DEFAULT cCodPeg := ""
DEFAULT lOk		:= lOkXml
DEFAULT nSeqGui := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Indices																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BAX->( DbSetOrder(1) ) //BAX_FILIAL + BAX_CODIGO + BAX_CODINT + BAX_CODLOC + BAX_CODESP + BAX_CODSUB
BAQ->( DbSetOrder(4) ) //BAQ_FILIAL + BAQ_CODINT + BAQ_CBOS
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se em consulta ou sp-sadt ou internacao						 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Do Case
	Case cGuia $ "GUIACONSULTA,GUIACONSULTAREAPRESENTACAO"
	   cTipo 	:= "1"
	   cOrigem	:= "1" //Execucao
	   cTipGui	:= "01"
	Case cGuia == "GUIASOLICITACAOSADT"
	   cTipo 	:= "2"
	   cOrigem	:= "2" //Solicitacao
	   cTipGui	:= "02"
	   lImpXml	:= .F.
	Case cGuia $ "GUIASP_SADT,GUIASP_SADTREAPRESENTACAO"
	   cTipo 	:= "2"
	   cOrigem	:= "1" //ExecucЦo
	   cTipGui	:= "02"
	Case cGuia == "GUIASOLICINTERNACAO"
	   lInter   := .T.
	   cTipo 	:= "3"
	   cOrigem	:= "2" //Solicitacao
	   cTipGui	:= "03"
	   lImpXml	:= .F.
	Case cGuia == "GUIASOLICITACAOPRORROGACAO"
	   lInter   := .T.
	   lEvolu   := .T.
	   cTipo 	:= "3"
	   cOrigem	:= "2" //Solicitacao
	   cTipGui	:= "03"
	   lImpXml	:= .F.
	Case cGuia $ "GUIAHONORARIOINDIVIDUAL,GUIAHONORARIOINDIVIDUALREAPRESENTACAO"
	   lInter   := .T.
	   lHonor	:= .T.
	   cTipo 	:= "3"
	   cOrigem	:= "1" //Execucao
	   cTipGui	:= "06"
	Case cGuia $ "GUIARESUMOINTERNACAO,GUIARESUMOINTERNACAOREAPRESENTACAO"
	   lResInt  := .T.
	   cTipo 	:= "3"
	   cOrigem	:= "1" //Execucao
	   cTipGui	:= "05"
	Case cGuia $ "GUIAODONTOLOGIA,GUIAODONTOLOGIAREAPRESENTACAO"
EndCase
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verificando se a Peg JА existe  na ImportaГЦo do XML					 Ё
//Ё para nЦo criar duas BCI para a mesma RDA com BCI_CODLDP diferentes		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


If FUNNAME() == "PLSA974"

	BXX->(dbSetOrder(6))//BXX_FILIAL + BXX_CODINT +  BXX_CODPEG
	If BXX->(msSeek(xFilial("BXX")+cOpeMov+cCodPeg))
		cChave   := BXX->BXX_CHVPEG
		dDatAcat := BXX->BXX_DATMOV
	Endif

	BCI->(dbSetOrder(1))//BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODPEG + BCI_FASE + BCI_SITUAC
	If BCI->(msSeek(xFilial("BCI")+cChave)) .and. empty(BCI->BCI_PROCES)
		cCodldp	 := BCI->BCI_CODLDP
	Endif
	//se for imp xml tem q ser igual a 5
	cLocalExec:= "5"
Endif


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Matriz cabecalho da guia												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AaDd( aDados, {"DATACA"	, dDatAcat } )
AaDd( aDados, {"TP_CLIENTE"	, "XML" } )											//Tipo de Transacao
AaDd( aDados, {"CODLDP"		, If (!empty(cCodldp),cCodldp,If(PLSOBRPRDA(),PLSRETLDP(9),PLSRETLDP(2))) } )	//Local de Digitacao

AaDd( aDados, {"IMPXML"		, lImpXml } )  										//aqui ele define se vai gravar a guia somente ou se vai ter liberacao...

AaDd( aDados, {"AUDEMP"		, .T. } )  											//Critica da operadora se manda para auditoria
AaDd( aDados, {"GERSEN"		, Iif(lInter .Or. lEvolu ,.F.,.T.) } )				//Gerar senha de autorizacao
AaDd( aDados, {"TPGRV"		, "4" } )											//Tipo de Gravacao
AaDd( aDados, {"TIPOMAT"   	, "" } )											//Matricula Procura a antiga depois a nova
AaDd( aDados, {"LVALOR"		, .T. } ) 											//indica que o evento sera valorizado
AaDd( aDados, {"LRETVPF"	, .T. } ) 											//indica que devera ser retornado o valor da participacao financeira
AaDd( aDados, {"LREGPAGATO"	, .F. } ) 											//indica se ira checar regra de "pagar o evento no ato"
AaDd( aDados, {"INCAUTIE"  	, .T. } )											//Se o usuario for de intercambio e nao existir ele inclui
AaDd( aDados, {"TIPO"      	, AllTrim( cTipo ) } )								//Tipo de Guia
AaDd( aDados, {"ORIGEM"    	, cOrigem } )										//Origem
AaDd( aDados, {"CHKREG"    	, .T. } ) 											//Se vai checar regras ou nao
AaDd( aDados, {"ARQIMP"		, cArqImp} ) 										//Nome do Arquivo+Data e Hora
AaDd( aDados, {"NRAOPE"		, "" } )											//Numero autorizacao operadora
AaDd( aDados, {"NRAEMP"		, "" } )    										//Numero autorizacao empresa
AaDd( aDados, {"MSG01"		, "" } )											//Mensagem 1
AaDd( aDados, {"MSG02"		, "" } )											//Mensagem 2
AaDd( aDados, {"MSG03"		, "" } )											//Mensagem 3
AaDd( aDados, {"NATJURI"	, "" } )											//Natureza juridica
AaDd( aDados, {"AREAABR"	, "" } )								 			//Abrangencia
AaDd( aDados, {"INTERN" 	, lInter } )										//Interncao
AaDd( aDados, {"EVOLU"	, lEvolu } )										//Evolucao (Prorrogacao)
AaDd( aDados, {"HORIND" 	, lHonor } )										//Honorario Individual
AaDd( aDados, {"RESINT" 	, lResInt } )										//Resumo de Internacao
AaDd( aDados, {"LNMUDF" 	, .F. } )										//Se nao muda fase para processamento de XML
AaDd( aDados, {"TIPGUI" 	, cTipGui } )


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Data e hora																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ExistBlock("PLSXMLDAT")
	aRetTag := ExecBlock( "PLSXMLDAT",.F.,.F.,{cGuia} )
	cData 	:= PLSPCONGR(aRetTag[1],cGuia+AllTrim(aRetTag[2]),aMatM,nil,.T.,nil,nil,cCodPeg)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se entrou no ponto de entrada mais nao retornou nada 					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cTipo == "2" .And. Empty(cData)
	cDataHora := PLSPCONGR("DATAHORAATENDIMENTO",cGuia,aMatM,nil,.T.,nil,nil,cCodPeg)
	If !Empty(cDataHora)
		cData := SubStr(cDataHora,1,8)
		cHora := SubStr(cDataHora,10,6)
	EndIf
EndIf

If cTipo $ "1,2" .Or. (cTipo == "3" .And. cOrigem == "2") .Or. lHonor
	If Empty(cData)
		cData := PLSPCONGR("DATAEMISSAOGUIA",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)
		If Empty(cData)
			cData := PLSPCONGR("DATAREGISTROTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,.F.,nil,cCodPeg)
		EndIf
	EndIf
	If Empty(cHora)
		cHora := PLSPCONGR("HORAREGISTROTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,nil,nil,cCodPeg)
	EndIf
Else
	cDataHora := PLSPCONGR("DATAHORAINTERNACAO",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)
	If !Empty(cDataHora)
		cData := SubStr(cDataHora,1,8)
		cHora := SubStr(cDataHora,10,6)
	EndIf
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Data e Hora do Atendimento												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(cHora)>8
   cHora := SubStr(cHora,1,8)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Mesmo pegando a data no tratamento acima nao deixo atribuir para a matrizЁ
//Ё pois a data correta e vai ser retirada da tag DADOSATENDIMENTO 		 	Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cTipo <> "1"
	AaDd( aDados, {"DATPRO", PLSAJUDAT(cData) } )
EndIf
AaDd( aDados, {"HORAPRO", cHora } )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Numero da guia principal												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cGuiPri := PLSPCONGR("NUMEROGUIAPRINCIPAL",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)
AaDd( aDados, {"GUIPRI" , cGuiPri  } )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Identificador da guia													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lEvolu
	cNumImp 	:= PLSPCONGR("NUMEROGUIAPRESTADOR",cGuia+"\IDENTIFICACAOPRORROGACAO",aMatM,nil,nil,nil,nil,cCodPeg)
	cNumEvo 	:= PLSPCONGR("NUMEROGUIAPRESTADOR",cGuia+"\IDENTIFICACAOGUIAREFERENCIA",aMatM,nil,nil,nil,nil,cCodPeg)

	cNumImpOp 	:= PLSPCONGR("NUMEROGUIAOPERADORA",cGuia+"\IDENTIFICACAOPRORROGACAO",aMatM,nil,nil,nil,nil,cCodPeg)
	cNumEvoOp 	:= PLSPCONGR("NUMEROGUIAOPERADORA",cGuia+"\IDENTIFICACAOGUIAREFERENCIA",aMatM,nil,nil,nil,nil,cCodPeg)

	If !Empty(cNumImpOp)
		cNumImp := cNumImpOp
	EndIf

	If !Empty(cNumEvoOp)
		cNumEvo := cNumEvoOp
	EndIf
Else
	cNumImp		:= PLSPCONGR("NUMEROGUIAPRESTADOR",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)
	cNumImpOp	:= PLSPCONGR("NUMEROGUIAOPERADORA",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Numero da Senha de autorizacao											 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If (cTipo == "2" .Or. cTipo == "3") .And. cOrigem == "1"
		cSlvTag := ""
		If cTipo == "2"
			cSlvTag := "\DADOSAUTORIZACAO"
		Endif
		cNumSen := PLSPCONGR("SENHAAUTORIZACAO",cGuia+cSlvTag,aMatM,nil,nil,nil,nil,cCodPeg)

		If cTipGui $ "02"
			If Empty(cNumSen) .and. !Empty(cNumImpOp)
				cNumSen := cNumImpOp
			Endif
		Endif

	EndIf
EndIf
If GetNewPar("MV_PLSNUIM",.F.)   // Pega o numero da operado ao inves da prestadora para gravaГЦo
	cNumImp := cNumImpOp
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pega a solicitacao de internacao										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lResInt
	//este parametro indica se a operadora vai trabalhar com a senha ou com nro de autorizacao na internacao
	If GetNewPar("MV_PLSENIN",'1') == '1'
		cNumSen := PLSPCONGR("NUMEROGUIASOLICITACAO",cGuia,aMatM,,.T.,nil,nil,cCodPeg)
		If Empty(cNumSen)
			cSlvTag := "\DADOSAUTORIZACAO"
			cNumSen := PLSPCONGR("SENHAAUTORIZACAO",cGuia+cSlvTag,aMatM,nil,nil,nil,nil,cCodPeg)
			If Empty(cNumSen)
					cNumSen := PLSPCONGR("SENHAAUTORIZACAO",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)
			Endif
		Endif
	Else
		cSlvTag := "\DADOSAUTORIZACAO"
		cNumSen := PLSPCONGR("SENHAAUTORIZACAO",cGuia+cSlvTag,aMatM,nil,nil,nil,nil,cCodPeg)
		If Empty(cNumSen)
			cNumSen := PLSPCONGR("SENHAAUTORIZACAO",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)
			If Empty(cNumSen)
				cNumSen := PLSPCONGR("NUMEROGUIASOLICITACAO",cGuia,aMatM,,.T.)
			Endif
		Endif
	Endif
EndIf
If lHonor
	If Empty(cNumSen)
		If !Empty(cGuiPri)
			cNumSen := cGuiPri
		Endif
	Endif
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Codigo da Operadora ORIGEM												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRdaOri := AllTrim( PLSPCONGR("CPF,CNPJ","CABECALHO\ORIGEM\CODIGOPRESTADORNAOPERADORA",aMatC,nil,nil,nil,nil,cCodPeg) )
cRdaOri := cRdaOri+Space( TamSX3("BAU_CPFCGC")[1]-Len(cRdaOri) )
nIdx 	:= 4
If Empty(cRdaOri)
	cRdaOri := AllTrim( PLSPCONGR("cnpjPagador","CABECALHO\ORIGEM",aMatC,nil,nil,nil,nil,cCodPeg) )
	cRdaOri := cRdaOri+Space( TamSX3("BAU_CPFCGC")[1]-Len(cRdaOri) )
	If Empty(cRdaOri)
		xRdaOri  := PLSPCONGR("CODIGOPRESTADORNAOPERADORA","CABECALHO\ORIGEM\CODIGOPRESTADORNAOPERADORA",aMatC)
		cRdaOri  := xRdaOri
		If Len(alltrim(xRdaOri)) > TamSX3("BAU_CODIGO")[1]//se eh maior significa que o prestador mandou o cnpj na TAG  de codigo
			nIdx 	 := 4
		Else
			cRdaOri := padr(cRdaOri,6)
			nIdx 	 := 1
		Endif
	EndIf
EndIf

If !Empty(cRdaOri)
	BAW->(DbSetOrder(3))
	cRdaAnt := cRdaOri+Space( TamSX3("BAW_CODANT")[1]-Len(cRdaOri) )
	If BAW->(MsSeek(xFilial("BAW")+cOpeMov+cRdaAnt))
		cRdaOri := BAW->BAW_CODIGO
		nIdx 	:= 1
	Endif
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё RDA																		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSIVRDA(cRdaOri,nIdx,,aDados)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ponto de entrada														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSXPROF("R",cRdaOri,"1",cNumImp,cOrigem,nIdx,cData,cHora,,NIL,aMatC)
If BAU->( Found() )
	cRdaOri	  := BAU->BAU_CODIGO
	cNomRda   := AllTrim(BAU->BAU_NOME)
	cTpCab 	  := AllTrim(BAU->BAU_TIPPE)
	cCCCab	  := AllTrim(BAU->BAU_CPFCGC)
	cTipPOr	  := AllTrim(BAU->BAU_TIPPRE)
Else
	cRdaOri	  := GetNewPar("MV_PLSRDAG",'999999')
	cNomRda   := AllTrim(Posicione("BAU",1,xFilial("BAU")+GetNewPar("MV_PLSRDAG",'999999'),"BAU_NOME"))
	cTpCab 	  := AllTrim(BAU->BAU_TIPPE)
	cCCCab	  := AllTrim(BAU->BAU_CPFCGC)
	cTipPOr	  := AllTrim(BAU->BAU_TIPPRE)
Endif
cRdaGuia := cRdaOri
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Informacoes complementares para processamento no plsxmov				 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(cRdaOri)
	AaDd( aDados, {"RDAORI" , cRdaOri } )
	AaDd( aDados, {"ORINME" , cNomRda } )
	AaDd( aDados, {"ORITPE" , cTpCab } )
	AaDd( aDados, {"ORIDOC" , cCCCab } )
	cNomRda := ""
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Codigo da Operadora DESTINO												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRegAns  := PLSPCONGR("REGISTROANS","CABECALHO\DESTINO",aMatC,nil,nil,nil,nil,cCodPeg)
cCnpjPres:= PLSPCONGR("CNPJPAGADOR","CABECALHO\DESTINO",aMatC)
If !Empty(cRegAns)
	BA0->( DbSetOrder(5) ) //BA0_FILIAL+BA0_SUSEP
	If BA0->( MsSeek( xFilial("BA0")+cRegAns ) )
	    cOpeMov := BA0->(BA0_CODIDE+BA0_CODINT)
		AaDd( aDados, { "OPEMOV", cOpeMov } )
		AaDd( aDados, { "OPEINT", cOpeMov } )
	Else
		AaDd( aDados, { "OPEMOV", PlsIntPad() } )
		AaDd( aDados, { "OPEINT", PlsIntPad() } )
	EndIf
Elseif !Empty(cCnpjPres)   /// pega pelo CNPJPAGADOR
	BA0->( DbSetOrder(4) ) //BA0_FILIAL+BA0_SUSEP
	If BA0->( MsSeek( xFilial("BA0")+cCnpjPres ) )
	    cOpeMov := BA0->(BA0_CODIDE+BA0_CODINT)
		AaDd( aDados, { "OPEMOV", cOpeMov } )
		AaDd( aDados, { "OPEINT", cOpeMov } )

	Else
		AaDd( aDados, { "OPEMOV", PlsIntPad() } )
		AaDd( aDados, { "OPEINT", PlsIntPad() } )
	EndIf
Else
	AaDd( aDados, { "OPEMOV", PlsIntPad() } )
	AaDd( aDados, { "OPEINT", PlsIntPad() } )
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Rda e Profissiciona executante de cada guia								 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Do Case
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Consulta																 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Case cTipo == "1"
		cNomCont := AllTrim( PLSPCONGR("NOMECONTRATADO",cGuia+"\DADOSCONTRATADO",aMatM,nil,.T.,nil,nil,cCodPeg) )
		cCodRP 	 := AllTrim( PLSPCONGR("CPF,CNPJ,CODIGOPRESTADORNAOPERADORA",cGuia+"\DADOSCONTRATADO\IDENTIFICACAO",aMatM,nil,.T.,nil,nil,cCodPeg) )
		cCodRP 	 := cCodRP+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCodRP) )
		nIdx 	 := 4
		If Empty(cCodRP)
			xRdaOri  := PLSPCONGR("CODIGOPRESTADORNAOPERADORA",cGuia+"\DADOSCONTRATADO\IDENTIFICACAO",aMatM,,.T.,nil,nil,cCodPeg)
			cRdaOri  := xRdaOri
			If Len(alltrim(xRdaOri)) > TamSX3("BAU_CODIGO")[1]
				nIdx 	 := 4
			Else
				cRdaOri := padr(cRdaOri,6)
				nIdx 	 := 1
			Endif
		EndIf

		PLSIVRDA(cCodRP,nIdx,"E",aDados)
		PLSXPROF("R",cCodRP,"2",cNumImp,cOrigem,nIdx,cData,cHora,"E",aDados,aMatC)

		If BAU->( Found() )
			cCodRP	  := BAU->BAU_CODIGO
			cNomRda	  := Alltrim(BAU->BAU_NOME)
		Else
			cCodRP	  := cRdaOri
		Endif
		cRdaGuia := cCodRP
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Local de Atendimento													 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cIdenfic 	:= "DADOSCONTRATADO"

	   	cSigla		:= PLSPCONGR("SIGLACONSELHO",cGuia+"\PROFISSIONALEXECUTANTE\CONSELHOPROFISSIONAL",aMatM,,.T.,nil,nil,cCodPeg)
		cCrm		:= PLSPCONGR("NUMEROCONSELHO",cGuia+"\PROFISSIONALEXECUTANTE\CONSELHOPROFISSIONAL",aMatM,,.T.,nil,nil,cCodPeg)
		cUf			:= PLSPCONGR("UFCONSELHO",cGuia+"\PROFISSIONALEXECUTANTE\CONSELHOPROFISSIONAL",aMatM,,.T.,nil,nil,cCodPeg)
		cNome		:= PLSPCONGR("NOMEPROFISSIONAL",cGuia+"\PROFISSIONALEXECUTANTE",aMatM,,.T.,nil,nil,cCodPeg)
		cCbos		:= PLSPCONGR("CBOS",cGuia+"\PROFISSIONALEXECUTANTE",aMatM,nil,.T.,.F.,nil,cCodPeg)

		nIdx 	:= 4

		PLSIVPRO("",cSigla,cCrm,cUf,nIdx,"E",aDados,nil,cCbos)
		PLSXSCU("",cSigla,cCrm,cUf,"E",aDados,nil,nil,cNome,cCbos,cData,aMatM)

		If BB0->( Found() )
		    cSlgRda := BB0->BB0_CODSIG //Sigla
		    cCrmRda := BB0->BB0_NUMCR  //Numero
		    cEstRda := BB0->BB0_ESTADO //Estado
		    cNomPre := BB0->BB0_NOME
        EndIf

		BAQ->(DbSetORder(4))
		If !Empty(cCbos) .and. !Empty(cCodRP)
			If BAQ->( MsSeek( xFilial("BAQ")+cOpeMov+cCbos ) )
				cEspBD6 := BAQ->BAQ_CODESP
				If !Empty(cCodRP)
					aEsp := CBOSRda(cRdaGuia,PlsIntPad(),BAQ->BAQ_CODESP,cData,cCbos)
					If aEsp[1]
						AaDd( aDados, {"CODESP" , aEsp[3] } )
					EndIf
				EndIf
			Endif
		Endif

 	//sadt
	Case cTipo == "2"

		If cOrigem == "1"
			cNomCont := AllTrim( PLSPCONGR("NOMECONTRATADO",cGuia+"\PRESTADOREXECUTANTE",aMatM,nil,.T.,nil,nil,cCodPeg) )
			cCodRP   := AllTrim( PLSPCONGR("CPF,CNPJ,CODIGOPRESTADORNAOPERADORA",cGuia+"\PRESTADOREXECUTANTE\IDENTIFICACAO",aMatM,,.T.,nil,nil,cCodPeg) )
		Else
			cNomCont := AllTrim( PLSPCONGR("NOMECONTRATADO",cGuia+"\DADOSSOLICITANTE\CONTRATADO",aMatM,,.T.,nil,nil,cCodPeg) )
			cCodRP 	 := AllTrim( PLSPCONGR("CPF,CNPJ,CODIGOPRESTADORNAOPERADORA",cGuia+"\DADOSSOLICITANTE\CONTRATADO\IDENTIFICACAO",aMatM,,.T.,nil,nil,cCodPeg) )
		EndIf
		cCodRP := cCodRP+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCodRP) )
		nIdx 	:= 4
		If Empty(cCodRP)
			If cOrigem == "1"
				cCodRP := PLSPCONGR("CODIGOPRESTADORNAOPERADORA",cGuia+"\PRESTADOREXECUTANTE\IDENTIFICACAO",aMatM,,.T.,nil,nil,cCodPeg)
			Else
				cCodRP := PLSPCONGR("CODIGOPRESTADORNAOPERADORA",cGuia+"\DADOSSOLICITANTE\CONTRATADO\IDENTIFICACAO",aMatM,,.T.,nil,nil,cCodPeg)
			EndIf
			nIdx := 1
		EndIf
		PLSIVRDA(cCodRP,nIdx,,aDados)
		PLSXPROF("R",cCodRP,"5",cNumImp,cOrigem,nIdx,cData,cHora,,aDados,aMatC)

		If BAU->( Found() )
			cConPrEx := BAU->BAU_CODIGO
			cNomRdEx := BAU->BAU_NOME
		Else
			cConPrEx := ""
			cNomRdEx := ""
		Endif

		If cOrigem == "1"

			cIdenfic := "PRESTADOREXECUTANTE"
		   	cSigla 	:= PLSPCONGR("SIGLACONSELHO",cGuia+"\PRESTADOREXECUTANTE\PROFISSIONALEXECUTANTECOMPL\CONSELHOPROFISSIONAL",aMatM,,.T.,nil,nil,cCodPeg)
			cCrm 	:= PLSPCONGR("NUMEROCONSELHO",cGuia+"\PRESTADOREXECUTANTE\PROFISSIONALEXECUTANTECOMPL\CONSELHOPROFISSIONAL",aMatM,,.T.,nil,nil,cCodPeg)
			cUf 	:= PLSPCONGR("UFCONSELHO",cGuia+"\PRESTADOREXECUTANTE\PROFISSIONALEXECUTANTECOMPL\CONSELHOPROFISSIONAL",aMatM,,.T.,nil,nil,cCodPeg)
			cNome	:= PLSPCONGR("NOMEEXECUTANTE",cGuia+"\PRESTADOREXECUTANTE\PROFISSIONALEXECUTANTECOMPL",aMatM,,.T.,nil,nil,cCodPeg)
			cCbos 	:= PLSPCONGR("CODIGOCBOS",cGuia+"\PRESTADOREXECUTANTE\PROFISSIONALEXECUTANTECOMPL",aMatM,nil,.T.,.F.,nil,cCodPeg)

			nIdx 	:= 4
			cCodPCPL := ""

			PLSIVPRO("",cSigla,cCrm,cUf,nIdx,"E",aDados,nil,cCbos)
			PLSXSCU("",cSigla,cCrm,cUf,"E",aDados,nil,nil,cNome,cCbos,cData,aMatM)

			If BB0->( Found() )
				cCodPCPL := BB0->BB0_CODIGO
			Else
				cCodPCPL := ""
			Endif

			If Empty(cCodPCPL)
				cCodRP 	:= AllTrim( PLSPCONGR("CPF,CNPJ,CODIGOPRESTADORNAOPERADORA",cGuia+"\PRESTADOREXECUTANTE\PROFISSIONALEXECUTANTECOMPL\CODIGOPROFISSIONALCOMPL",aMatM,,.T.,nil,nil,cCodPeg) )
				cCodRP 	:= cCodRP+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCodRP) )
				nIdx 	:= 3
				If Empty(cCodRP)
					cCodRP 	:= PLSPCONGR("CODIGOPRESTADORNAOPERADORA",cGuia+"\PRESTADOREXECUTANTE\PROFISSIONALEXECUTANTECOMPL\CODIGOPROFISSIONALCOMPL",aMatM,,.T.,nil,nil,cCodPeg)
					nIdx	:= 1
					//significa que o meu cliente me mandou o BAU_CODRDA no CODIGOPRESTADORNAOPERADORA
					If Len(alltrim(cCodRP)) == 6
						nOrdBAU := BAU->(IndexOrd())
						nRecBAU := BAU->(Recno())
						BAU->(DbSetOrder(1))
						If  BAU->(MsSeek(xFilial("BAU")+padr(cCodRP,6))) .and. !Empty(BAU->BAU_CODBB0)
							cCodRP := BAU->BAU_CODBB0
						Endif
						BAU->(DbGoTo(nRecBAU))
						BAU->(DbSetOrder(nOrdBAU))
					Endif
				EndIf

				PLSIVPRO(cCodRP,'','','',nIdx,"E",aDados,nil,cCbos)
				PLSXSCU(cCodRP,'','','',"E",aDados,nil,nil,cNome,cCbos,cData,aMatM)

				If BB0->( Found() )
					cCodPCPL := BB0->BB0_CODIGO
				Else
					cCodPCPL := ""
				Endif

			Endif

			If !Empty(cCodPCPL)
				If BB0->( Found() )
					cCodRP  := PLSRETDAD( aDados,"CODRDA","" )
					cNomRda := PLSRETDAD( aDados,"NOMRDA","" )
				    cSlgRda := BB0->BB0_CODSIG
				    cCrmRda := BB0->BB0_NUMCR
				    cEstRda := BB0->BB0_ESTADO
				    cNomPre := BB0->BB0_NOME

					//Aqui eu faco um tratamento para que leve la para o BD7 o codigo
					//da RDA (se o profissional for uma RDA) executante no campo BD7_CDPFPR
					cCodBAU := ""
					cEspExe := ""
					nRecBAU := BAU->(Recno())
					nOrdBAU := BAU->(IndexOrd())
					BAU->(DbSetOrder(5))
					If BAU->(MsSeek(xFilial("BAU")+BB0->BB0_CODIGO))
						cCodBAU := BAU->BAU_CODBB0
						If PlsAliasExi("BQ1") .and. !Empty(cCbos)
							BAQ->(DbSetOrder(4))
							If BAQ->( MsSeek( xFilial("BAQ")+PlsIntPad()+cCbos ) )
								BQ1->(DbSetOrder(1))
								If BQ1->(MsSeek(xFilial("BQ1")+BB0->BB0_CODIGO+BAQ->BAQ_CODESP))
									cEspExe := BAQ->BAQ_CODESP
					    		Endif
					    	Endif
					    Endif
					Endif
					BAU->(DbGoTo(nRecBAU))
					BAU->(DbSetOrder(nOrdBAU))

	              aSlvBWT := aClone(aMatBWT)
					lEntrou := .F.
					while ( nPos := aScan( aMatBWT,{ |x|x[3]=='12' } ) ) > 0
						AaDd( aTpPRec,{ aMatBWT[nPos,2],If(Empty(cConPrEx),cCodRP,cConPrEx),If(Empty(cNomRdEx),cNomRda,cNomRdEx),cCrmRda,cSlgRda,cEstRda,cNomPre,.T.,cCodBAU,cEspExe,PlRetUnp(aMatBWT[nPos,2]) } )
						lEntrou := .T.

						nSize := Len(aMatBWT)
						aDel(aMatBWT,nPos)
						aSize(aMatBWT,nSize-1)
					Enddo
					If !lEntrou
						AaDd( aTpPRec,{ GetNewPar("MV_PLSNAPL","O"),If(Empty(cConPrEx),cCodRP,cConPrEx),If(Empty(cNomRdEx),cNomRda,cNomRdEx),cCrmRda,cSlgRda,cEstRda,cNomPre,.T.,cCodBAU,cEspExe,PlRetUnp(GetNewPar("MV_PLSNAPL","O"))  } )
					EndIf

					aMatBWT := aClone(aSlvBWT)
					AaDd( aDados, {"ATPARG" , aTpPRec } )
					aTpPRec := {}

					cNomRda := ""
					cCrmRda := ""
					cSlgRda := ""
					cEstRda := ""
					cNomPre := ""
				EndIf
			EndIf

			If !Empty(cCbos)
				BAQ->(DbSetORder(4))
				If BAQ->( MsSeek( xFilial("BAQ")+PlsIntPad()+cCbos ) )
					If !Empty(cRdaOri)
						aEsp := CBOSRda(cRdaGuia,cOpeMov,BAQ->BAQ_CODESP,cData,cCbos)
						If aEsp[1]
							AaDd( aDados, {"CODESP" , aEsp[3] } )
						EndIf
					EndIf
				Endif
			EndIf

			cSigla 	:= PLSPCONGR("SIGLACONSELHO",cGuia+"\DADOSSOLICITANTE\PROFISSIONAL\CONSELHOPROFISSIONAL",aMatM,nil,.T.,nil,nil,cCodPeg)
			cCrm 	:= PLSPCONGR("NUMEROCONSELHO",cGuia+"\DADOSSOLICITANTE\PROFISSIONAL\CONSELHOPROFISSIONAL",aMatM,nil,.T.,nil,nil,cCodPeg)
			cUf 	:= PLSPCONGR("UFCONSELHO",cGuia+"\DADOSSOLICITANTE\PROFISSIONAL\CONSELHOPROFISSIONAL",aMatM,nil,.T.,nil,nil,cCodPeg)
			cNome	:= PLSPCONGR("NOMEPROFISSIONAL",cGuia+"\DADOSSOLICITANTE\PROFISSIONAL",aMatM,nil,.T.,nil,nil,cCodPeg)
	        cCbos 	:= PLSPCONGR("CBOS",cGuia+"\DADOSSOLICITANTE\PROFISSIONAL",aMatM,nil,.T.,.F.,nil,cCodPeg)

	        nIdx 	:= 4

			PLSIVPRO("",cSigla,cCrm,cUf,nIdx,"S",aDados,.F.,cCbos )
			PLSXSCU("",cSigla,cCrm,cUf,"S",aDados,nil,.F.,cNome,cCbos,cData,aMatM)

		ElseIf cOrigem == "2"
			cIdenfic := "DADOSSOLICITANTE\CONTRATADO"

			cSigla 	:= PLSPCONGR("SIGLACONSELHO",cGuia+"\DADOSSOLICITANTE\PROFISSIONAL\CONSELHOPROFISSIONAL",aMatM,nil,.T.,nil,nil,cCodPeg)
			cCrm 	:= PLSPCONGR("NUMEROCONSELHO",cGuia+"\DADOSSOLICITANTE\PROFISSIONAL\CONSELHOPROFISSIONAL",aMatM,nil,.T.,nil,nil,cCodPeg)
			cUf 	:= PLSPCONGR("UFCONSELHO",cGuia+"\DADOSSOLICITANTE\PROFISSIONAL\CONSELHOPROFISSIONAL",aMatM,nil,.T.,nil,nil,cCodPeg)
			cNome	:= PLSPCONGR("NOMEPROFISSIONAL",cGuia+"\DADOSSOLICITANTE\PROFISSIONAL",aMatM,nil,.T.,nil,nil,cCodPeg)
	        cCbos   := PLSPCONGR("CBOS",cGuia+"\DADOSSOLICITANTE\PROFISSIONAL",aMatM,nil,.T.,.F.,nil,cCodPeg)

	        nIdx 	:= 4

			PLSIVPRO("",cSigla,cCrm,cUf,nIdx,"S",aDados,.T.,cCbos )
			PLSXSCU("",cSigla,cCrm,cUf,"S",aDados,nil,.T.,cNome,cCbos,cData,aMatM )

			cBAUSol := ""
			//tratamento para pegar a especialidade do solicitante
			If BB0->( Found() )
				nRecBAU := BAU->(Recno())
				nOrdBAU := BAU->(IndexOrd())
				BAU->(DbSetOrder(5))
				If BAU->(MsSeek(xFilial("BAU")+BB0->BB0_CODIGO))
					cBAUSol := BAU->BAU_CODIGO
				Endif
				BAU->(DbGoTo(nRecBAU))
				BAU->(DbSetOrder(nOrdBAU))
	        EndIf

			If !Empty(cCbos)
				BAQ->(DbSetORder(4))
				If BAQ->( MsSeek( xFilial("BAQ")+PlsIntPad()+cCbos ) )
					If BAU->( Found() ) .or. !Empty(cBAUSol)
						aEsp := CBOSRda(If(!Empty(cBAUSol),cBAUSol,cRdaGuia),PlsIntPad(),BAQ->BAQ_CODESP,cData,cCbos)
						If aEsp[1]
							AaDd( aDados, {"CODESP" , aEsp[3] } )
						EndIf
					EndIf
				Endif
			EndIf
		EndIf


	Case cTipo == "3" .And. !lHonor

	    If cOrigem == "1"
			cNomCont := AllTrim( PLSPCONGR("NOMECONTRATADO",cGuia+"\IDENTIFICACAOEXECUTANTE",aMatM,,.T.,nil,nil,cCodPeg) )
			cCodRP 	 := AllTrim( PLSPCONGR("CPF,CNPJ,CODIGOPRESTADORNAOPERADORA",cGuia+"\IDENTIFICACAOEXECUTANTE\IDENTIFICACAO",aMatM,,.T.,nil,nil,cCodPeg) )
		Else
			cNomCont := AllTrim( PLSPCONGR("NOMECONTRATADO",cGuia+"\DADOSSOLICITANTE\CONTRATADO",aMatM,,.T.,nil,nil,cCodPeg) )
			cCodRP 	 := AllTrim( PLSPCONGR("CPF,CNPJ,CODIGOPRESTADORNAOPERADORA",cGuia+"\DADOSSOLICITANTE\CONTRATADO\IDENTIFICACAO",aMatM,,.T.,nil,nil,cCodPeg) )
		EndIf
		cCodRP := cCodRP+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCodRP) )
		nIdx := 4

		If Empty(cCodRP)
		    If cOrigem == "1"
				cCodRP := PLSPCONGR("CODIGOPRESTADORNAOPERADORA",cGuia+"\IDENTIFICACAOEXECUTANTE\IDENTIFICACAO",aMatM,,.T.,nil,nil,cCodPeg)
			Else
				cCodRP := PLSPCONGR("CODIGOPRESTADORNAOPERADORA",cGuia+"\DADOSSOLICITANTE\CONTRATADO\IDENTIFICACAO",aMatM,,.T.,nil,nil,cCodPeg)
			EndIf
			nIdx := 1
		EndIf

		PLSIVRDA(cCodRP,nIdx,,aDados)
		PLSXPROF("R",cCodRP,"5",cNumImp,cOrigem,nIdx,cData,cHora,,aDados,aMatC)

		If BAU->( Found() )
			cCodRP	  := BAU->BAU_CODIGO
			cNomRda   := AllTrim(BAU->BAU_NOME)
		Else
			cCodRP	  := cRdaOri
			cNomRda   := AllTrim(Posicione("BAU",1,xFilial("BAU")+GetNewPar("MV_PLSRDAG",'999999'),"BAU_NOME"))
		EndIf
		cRdaGuia := cCodRP

		If cOrigem == "1"
			cIdenfic := "PRESTADOREXECUTANTE"

		ElseIf cOrigem == "2"

		   	cSigla 	:= PLSPCONGR("SIGLACONSELHO",cGuia+"\DADOSSOLICITANTE\PROFISSIONAL\CONSELHOPROFISSIONAL",aMatM,,.T.,nil,nil,cCodPeg)
			cCrm 	:= PLSPCONGR("NUMEROCONSELHO",cGuia+"\DADOSSOLICITANTE\PROFISSIONAL\CONSELHOPROFISSIONAL",aMatM,,.T.,nil,nil,cCodPeg)
			cUf 	:= PLSPCONGR("UFCONSELHO",cGuia+"\DADOSSOLICITANTE\PROFISSIONAL\CONSELHOPROFISSIONAL",aMatM,,.T.,nil,nil,cCodPeg)
			cNome	:= PLSPCONGR("NOMEPROFISSIONAL",cGuia+"\DADOSSOLICITANTE\PROFISSIONAL",aMatM,,.T.,nil,nil,cCodPeg)
		    cCbos 	:= PLSPCONGR("CBOS",cGuia+"\DADOSSOLICITANTE\PROFISSIONAL",aMatM,nil,.T.,.F.,nil,cCodPeg)

		    nIdx	:= 4

			PLSIVPRO("",cSigla,cCrm,cUf,nIdx,"S",aDados,nil,cCbos)
			PLSXSCU("",cSigla,cCrm,cUf,"S",aDados,nil,NIL,cNome,cCbos,cData,aMatM)
			cBAUSol := ""
			//tratamento para pegar a especialidade do solicitante
			If BB0->( Found() )
				nRecBAU := BAU->(Recno())
				nOrdBAU := BAU->(IndexOrd())
				BAU->(DbSetOrder(5))
				If BAU->(MsSeek(xFilial("BAU")+BB0->BB0_CODIGO))
					cBAUSol := BAU->BAU_CODIGO
				Endif
				BAU->(DbGoTo(nRecBAU))
				BAU->(DbSetOrder(nOrdBAU))
	        EndIf

			If !Empty(cCbos)  .and. (!Empty(cCodRP) .or. !Empty(cBAUSol))
				BAQ->(DbSetORder(4))
				If BAQ->( MsSeek( xFilial("BAQ")+PlsIntPad()+cCbos ) )
					If BAU->( Found() )
						aEsp := CBOSRda(If(!Empty(cBAUSol),cBAUSol,cRdaOri),PlsIntPad(),BAQ->BAQ_CODESP,cData,cCbos)
						If aEsp[1]
							AaDd( aDados, {"CODESP" , aEsp[3] } )
						EndIf
					EndIf
				Endif
			EndIf
	    EndIf

	Case cTipo == "3" .And. lHonor

		aTpPRec := {}
		cNomCont := AllTrim( PLSPCONGR("NOMECONTRATADO",cGuia+"\CONTRATADOEXECUTANTE",aMatM,nil,.T.,nil,nil,cCodPeg) )
		cCodRP 	 := AllTrim( PLSPCONGR("CPF,CNPJ,CODIGOPRESTADORNAOPERADORA",cGuia+"\CONTRATADOEXECUTANTE\IDENTIFICACAO",aMatM,nil,.T.,nil,nil,cCodPeg) )
		cCodRP 	 := cCodRP+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCodRP) )
		nIdx 	 := 4

		If Empty(cCodRP)
			nIdx 	:= 1
			cCodRP := PLSPCONGR("CODIGOPRESTADORNAOPERADORA",cGuia+"\CONTRATADOEXECUTANTE\IDENTIFICACAO",aMatM,nil,.T.,nil,nil,cCodPeg)
		EndIf

		PLSIVRDA(cCodRP,nIdx,,aDados)
		PLSXPROF("R",cCodRP,"6",cNumImp,cOrigem,nIdx,cData,cHora,,aDados,aMatC)

		If BAU->( Found() )
			cCodRP	  := BAU->BAU_CODIGO
			cNomRda   := AllTrim(BAU->BAU_NOME)
		Else
			cCodRP	  := cRdaOri
			cNomRda   := AllTrim(Posicione("BAU",1,xFilial("BAU")+GetNewPar("MV_PLSRDAG",'999999'),"BAU_NOME"))
		EndIf
		cRdaGuia := cCodRP

		cIdenfic := "CONTRATADOEXECUTANTE"
		cSigla 	:= PLSPCONGR("SIGLACONSELHO",cGuia+"\CONTRATADOEXECUTANTE\IDENTIFICACAOPROFISSIONAL\CONSELHOPROFISSIONAL",aMatM,,.T.,nil,nil,cCodPeg)
		cCrm 	:= PLSPCONGR("NUMEROCONSELHO",cGuia+"\CONTRATADOEXECUTANTE\IDENTIFICACAOPROFISSIONAL\CONSELHOPROFISSIONAL",aMatM,,.T.,nil,nil,cCodPeg)
		cUf 	:= PLSPCONGR("UFCONSELHO",cGuia+"\CONTRATADOEXECUTANTE\IDENTIFICACAOPROFISSIONAL\CONSELHOPROFISSIONAL",aMatM,,.T.,nil,nil,cCodPeg)
		cNome 	:= PLSPCONGR("NOMEEXECUTANTE",cGuia+"\CONTRATADOEXECUTANTE\IDENTIFICACAOPROFISSIONAL\",aMatM,,.T.,nil,nil,cCodPeg)
		cCbos 	:= PLSPCONGR("CODIGOCBOS",cGuia+"\CONTRATADOEXECUTANTE\IDENTIFICACAOPROFISSIONAL",aMatM,,.T.,.F.,nil,cCodPeg)

		nIdx	:= 4

		PLSIVPRO("",cSigla,cCrm,cUf,nIdx,"E",aDados,nil,cCbos)
		PLSXSCU("",cSigla,cCrm,cUf,"E",aDados,nil,nil,cNome,cCbos,cData,aMatM)
		cCodBAU := ""
		cEspExe := ""

		If BB0->( Found() )
		    cSlgRda := BB0->BB0_CODSIG
		    cCrmRda := BB0->BB0_NUMCR
		    cEstRda := BB0->BB0_ESTADO
		    cNomPre := BB0->BB0_NOME
        	//Aqui eu faco um tratamento para que leve la para o BD7 o codigo
			//da RDA (se o profissional for uma RDA) executante no campo BD7_CDPFPR
			nRecBAU := BAU->(Recno())
			nOrdBAU := BAU->(IndexOrd())
			BAU->(DbSetOrder(5))
			If BAU->(MsSeek(xFilial("BAU")+BB0->BB0_CODIGO))
				cCodBAU := BAU->BAU_CODBB0
				If PlsAliasExi("BQ1") .and. !Empty(cCbos)
						BAQ->(DbSetOrder(4))
						If BAQ->( MsSeek( xFilial("BAQ")+PlsIntPad()+cCbos ) )
							BQ1->(DbSetOrder(1))
							If BQ1->(MsSeek(xFilial("BQ1")+BB0->BB0_CODIGO+BAQ->BAQ_CODESP))
								cEspExe := BAQ->BAQ_CODESP
					   		Endif
					   	Endif
				Endif
			Endif
			BAU->(DbGoTo(nRecBAU))
			BAU->(DbSetOrder(nOrdBAU))
        EndIf

		If !Empty(cCbos)
			BAQ->(DbSetORder(4))
			If BAQ->( MsSeek( xFilial("BAQ")+PlsIntPad()+cCbos ) )
				aEsp := CBOSRda(cCodRP,PlsIntPad(),BAQ->BAQ_CODESP,cData,cCbos)
				If aEsp[1]
					AaDd( aDados, {"CODESP" , aEsp[3] } )
				EndIf
			Endif
		EndIf

		cPosPro := PLSPCONGR("POSICAOPROFISSIONAL",cGuia+"\CONTRATADOEXECUTANTE",aMatM,,.T.,.F.,nil,cCodPeg)


		aSlvBWT := aClone(aMatBWT)
		lEntrou := .F.
		while ( nPos := aScan( aMatBWT,{ |x|x[3]==cPosPro } ) ) > 0
			AaDd( aTpPRec,{ aMatBWT[nPos,2],cCodRP,cNomRda,cCrmRda,cSlgRda,cEstRda,cNomPre,.T.,cCodBAU,cEspExe,PlRetUnp(aMatBWT[nPos,2]) } )
			lEntrou := .T.

			nSize := Len(aMatBWT)
			aDel(aMatBWT,nPos)
			aSize(aMatBWT,nSize-1)
		Enddo
		If !lEntrou
			AaDd( aTpPRec,{ GetNewPar("MV_PLSNAPL","O"),cCodRP,cNomRda,cCrmRda,cSlgRda,cEstRda,cNomPre,.T.,cCodBAU,cEspExe,PlRetUnp(GetNewPar("MV_PLSNAPL","O")) } )
		EndIf
		aMatBWT := aClone(aSlvBWT)

EndCase

If !Empty(cIdenfic)

	SIX->( DbSetOrder(1) )
	If SIX->( MsSeek("BB84") )
	   	cTpLograd	:= PLSPCONGR("TIPOLOGRADOURO",cGuia+"\"+cIdenfic+"\ENDERECOCONTRATADO",aMatM,nil,.T.,.F.,nil,cCodPeg)
	   	cTpLograd   += Space( TamSX3("BB8_TIPLOG")[1]-Len( AllTrim(cTpLograd) ) )

	   	cLograd 	:= PLSPCONGR("LOGRADOURO",cGuia+"\"+cIdenfic+"\ENDERECOCONTRATADO",aMatM,nil,.T.,.F.,nil,cCodPeg)
	   	cNumero 	:= PLSPCONGR("NUMERO",cGuia+"\"+cIdenfic+"\ENDERECOCONTRATADO",aMatM,nil,.T.,.F.,nil,cCodPeg)
	   	cNumero   	+= Space( TamSX3("BB8_NR_END")[1]-Len( AllTrim(cNumero) ) )

	   	cCodUf 		:= PLSPCONGR("CODIGOUF",cGuia+"\"+cIdenfic+"\ENDERECOCONTRATADO",aMatM,nil,.T.,.F.,nil,cCodPeg)
	   	cCodUf   	+= Space( TamSX3("BB8_EST")[1]-Len( AllTrim(cCodUf) ) )


	   	cCep 		:= strtran(strtran(PLSPCONGR("CEP",cGuia+"\"+cIdenfic+"\ENDERECOCONTRATADO",aMatM,nil,.T.,.F.,nil,cCodPeg),'-',''),'.','')
	   	cCep   		+= Space( TamSX3("BB8_CEP")[1]-Len( AllTrim(cCep) ) )

		If !Empty( AllTrim(cTpLograd+cCep+cNumero+cCodUf) )

			BB8->(Dbgotop())
			lEntrou := .F.
			BB8->( DbSetOrder(4) )
			If nInd1 == 0
				nIndUt := PLSBUIND("BB8","BB8_FILIAL + BB8_TIPLOG + BB8_CEP + BB8_NR_END + BB8_EST + BB8_CODIGO + BB8_CODINT") /// Busca da Ordem do indice pela descriГЦo
				nInd1  := nIndUt
			Endif
			BB8->( DbSetOrder(nInd1) )//BB8_FILIAL + BB8_TIPLOG + BB8_CEP + BB8_NR_END + BB8_EST + BB8_CODIGO + BB8_CODINT                                          //sempre procuro um local na rda que eu vou gerar a guia
			If BB8->( MsSeek( xFilial("BB8")+cTpLograd+cCep+cNumero+cCodUf+cRdaOri+cOpeMov ) )
				while  !BB8->(Eof()) .and. BB8->(BB8_FILIAL+BB8_TIPLOG+BB8_CEP+BB8_NR_END+BB8_EST+BB8_CODIGO+BB8_CODINT) == ;
											xFilial("BB8")+cTpLograd+cCep+cNumero+cCodUf+cRdaOri+cOpeMov
					If Empty(BB8->BB8_DATBLO)
						AaDd( aDados, { "CODLOC", BB8->BB8_CODLOC } )
						lEntrou := .T.
						exit
					Endif
					BB8->(DbSkip())
				enddo
				If !lEntrou
					BB8->( DbSetOrder(1) )//pego a primeira
					If BB8->( MsSeek( xFilial("BB8")+cRdaOri))
						while  !BB8->(Eof()) .and. BB8->(BB8_FILIAL+BB8_CODIGO) == xFilial("BB8")+cRdaOri
							If Empty(BB8->BB8_DATBLO)
								AaDd( aDados, { "CODLOC", BB8->BB8_CODLOC } )
								exit
							Endif
							BB8->(DbSkip())
						Enddo
					Endif
				Endif
			Else
				BB8->( DbSetOrder(1) )//pego a primeira
				If BB8->( MsSeek( xFilial("BB8")+cRdaOri))
					while  !BB8->(Eof()) .and. BB8->(BB8_FILIAL+BB8_CODIGO) == xFilial("BB8")+cRdaOri
						If Empty(BB8->BB8_DATBLO)
							AaDd( aDados, { "CODLOC", BB8->BB8_CODLOC } )
							exit
						Endif
						BB8->(DbSkip())
					Enddo
				Endif
			Endif
		EndIf
	EndIf
	cIdenfic := ""
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados do Beneficiario													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cTipo == "1"
	cMatric  := PLSPCONGR("NUMEROCARTEIRA",cGuia+"\BENEFICIARIO",aMatM,nil,nil,nil,nil,cCodPeg)
	cNomeUsu := PLSPCONGR("NOMEBENEFICIARIO",cGuia+"\BENEFICIARIO",aMatM,nil,nil,.F.,nil,cCodPeg)
Else
	cMatric  := PLSPCONGR("NUMEROCARTEIRA",cGuia+"\DADOSBENEFICIARIO",aMatM,nil,nil,nil,nil,cCodPeg)
	cNomeUsu := PLSPCONGR("NOMEBENEFICIARIO",cGuia+"\DADOSBENEFICIARIO",aMatM,,,.F.,nil,cCodPeg)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ponto de entrada para matricula											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ExistBlock("PLSXMLMAT")
	cMatric := ExecBlock( "PLSXMLMAT",.F.,.F.,{cMatric,cNomeUsu} )
EndIf

If !Empty(cMatric)
	AaDd( aDados, {"USUARIO" , cMatric  } )
Else
	aRetuGe := PXMLUsrGe(PlsIntPad())
	AaDd( aDados, {"USUARIO" , aRetuGe[1]  } )
EndIf

AaDd( aDados, {"NOMUSR" , cNomeUsu } )
AaDd( aDados, {"VIACAR" , "" } )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Procura pelo numero do impresso o numero da liberacao					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ExistBlock("PLSTMLLIB")
	cNumAut := ExecBlock( "PLSTMLLIB",.F.,.F.,{ cNumSen,cOpeMov,cCodRP,cTipo,cMatric,cGuiPri,lHonor,lEvolu } )
Else
	cNumAut := cNumSen
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se existe a solicitacao										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lResInt .Or. lHonor .Or. lEvolu
	If !Empty(cNumAut)
		BE4->( DbSetOrder(2) ) //BE4_FILIAL + BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT
	    If BE4->( MsSeek( xFilial("BE4")+padr(cNumAut,18) ) )
    	 	AaDd( aDados, { "NUMSOL", cNumAut } )
    	 	AaDd( aDados, { "NUMPEG", BE4->( BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO ) } )
	    Else
	    	BE4->( DbSetOrder(7) )
			If BE4->( MsSeek( xFilial("BE4")+padr(cNumAut,9) ) )
		    	AaDd( aDados, { "NUMSOL", cNumAut } )
	    	 	AaDd( aDados, { "NUMPEG", BE4->( BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO ) } )
	    	Endif
	    Endif
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Numero do Lote															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cNumeLot := AllTrim(PLSPCONGR("NUMEROLOTE","\LOTEGUIAS",aMatM,nil,nil,nil,nil,cCodPeg))
cNumeSeq := AllTrim(PLSPCONGR("SEQUENCIALTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,nil,nil,cCodPeg))

If Empty(cNumeLot)
	cNumeLot := cNumeSeq
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados complementares													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AaDd( aDados, {"LOTGUI" , cNumeLot} )
AaDd( aDados, {"SEQTRA" , cNumeSeq} )
AaDd( aDados, {"NUMPRE"	, cNumImp } )
AaDd( aDados, {"TIPPAR"	, aTipPart } )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Consulta																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AaDd( aDados, {"TIPCON" , PLSPCONGR("TIPOCONSULTA",cGuia+"\DADOSATENDIMENTO",aMatM,nil,nil,.F.,nil,cCodPeg) } )
If cTipo=="1"
	AaDd( aDados, {"DATPRO" , PLSAJUDAT( PLSPCONGR("DATAATENDIMENTO",cGuia+"\DADOSATENDIMENTO",aMatM,nil,.T.,nil,nil,cCodPeg) ) } )
	AaDd( aDados, {"TIPSAI" , PLSPCONGR("TIPOSAIDA",cGuia+"\DADOSATENDIMENTO",aMatM,nil,nil,.F.,nil,cCodPeg) } )
Else
	AaDd( aDados, {"TIPSAI" , PLSPCONGR("TIPOSAIDA",cGuia,aMatM,,,.F.,nil,cCodPeg) } )
EndIf
AaDd( aDados, {"TIPATE" , PLSPCONGR("TIPOATENDIMENTO",cGuia,aMatM,,,.F.,nil,cCodPeg) } )
AaDd( aDados, {"INDCLI" , PLSPCONGR("INDICACAOCLINICA",cGuia,aMatM,,,.F.,nil,cCodPeg) } )
AaDd( aDados, {"TIPADM" , PLSPCONGR("CARATERATENDIMENTO",cGuia,aMatM,,,.F.,nil,cCodPeg) } )
If cTipo == "1"
 	cTagDiag := "\HIPOTESEDIAGNOSTICA"
	cTagDia2 := "\DIAGNOSTICO"
	cTagDia3 := "\HIPOTESESDIAGNOSTICAS\CIDPRINCIPAL\CID"
	cTagDia4 := "\DIAGNOSTICOGUIA"
	cTagDia5 := "\HIPOTESESDIAGNOSTICAS\CIDPRINCIPAL
Else
	 If cVersao >= "2.01.03"
	 	cTagDiag := "\DIAGNOSTICOATENDIMENTO"
	 	cTagDia2 := "\DIAGNOSTICO"
	 	cTagDia3 := "\HIPOTESESDIAGNOSTICAS\CIDPRINCIPAL\CID"
	 	cTagDia4 := "\DIAGNOSTICOGUIA"
	 	cTagDia5 := "\HIPOTESESDIAGNOSTICAS\CIDPRINCIPAL
	 Else
	 	cTagDiag := "\DIAGNOSTICOGUIA"
	 	cTagDia2 := "\DIAGNOSTICO"
	 	cTagDia3 := "\HIPOTESESDIAGNOSTICAS\CIDPRINCIPAL\CID"
	 	cTagDia4 := "\DIAGNOSTICOGUIA"
	 	cTagDia5 := "\HIPOTESESDIAGNOSTICAS\CIDPRINCIPAL
	 EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё tag - codigoDiagnostico													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCid := PLSPCONGR("CODIGODIAGNOSTICO",cGuia+cTagDiag+"\CID",aMatM,,,.F.,nil,cCodPeg)
If Empty(cCid)
	cCid := PLSPCONGR("CODIGODIAGNOSTICO",cGuia+cTagDia2,aMatM,,,.F.,nil,cCodPeg)
	If Empty(cCid)
		cCid := PLSPCONGR("CODIGODIAGNOSTICO",cGuia+cTagDia3,aMatM,,,.F.,nil,cCodPeg)
		If Empty(cCid)
			cCid := PLSPCONGR("CODIGODIAGNOSTICO",cGuia+cTagDia4+"\CID",aMatM,,,.F.,nil,cCodPeg)
    		If Empty(cCid)
    			cCid := PLSPCONGR("CODIGODIAGNOSTICO",cGuia+"\DIAGNOSTICOSSAIDAINTERNACAO\DIAGNOSTICOPRINCIPAL",aMatM,,,.F.,nil,cCodPeg)
			Endif
    	Endif
    Endif
Endif
If !Empty(cCid)
	AaDd( aDados, {"CIDPRI" , cCid } )
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё tag - tipoDoenca														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cTipDoe := PLSPCONGR("TIPODOENCA",cGuia+cTagDiag,aMatM,,,.F.,nil,cCodPeg)
If Empty(cTipDoe)
	cTipDoe := PLSPCONGR("TIPODOENCA",cGuia+cTagDia4,aMatM,,,.F.,nil,cCodPeg)
	If Empty(cTipDoe)
		cTipDoe := PLSPCONGR("TIPODOENCA",cGuia+cTagDia5,aMatM,,,.F.,nil,cCodPeg)
	Endif
Endif
IF !Empty(cTipDoe)
	AaDd( aDados, {"TIPDOE" , cTipDoe } )
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё tag - IndicadorAcidente													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cIndAci := PLSPCONGR("INDICADORACIDENTE",cGuia+cTagDiag,aMatM,,,.F.,nil,cCodPeg)
If Empty(cIndAci)
	cIndAci := PLSPCONGR("INDICADORACIDENTE",cGuia+cTagDia2,aMatM,,,.F.,nil,cCodPeg)
	If Empty(cIndAci)
		cIndAci := PLSPCONGR("INDICADORACIDENTE",cGuia+cTagDia3,aMatM,,,.F.,nil,cCodPeg)
		If Empty(cIndAci)
			cIndAci := PLSPCONGR("INDICADORACIDENTE",cGuia+cTagDia5,aMatM,,,.F.,nil,cCodPeg)
    	Endif
    Endif
Endif
If !Empty(cIndAci)
	AaDd( aDados, {"INDACI" , cIndAci } )
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё tag - unidadeTempo														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cUndDoe := PLSPCONGR("UNIDADETEMPO",cGuia+cTagDiag+"\TEMPOREFERIDOEVOLUCAODOENCA",aMatM,,,.F.,nil,cCodPeg)
If Empty(cUndDoe)
	cUndDoe := PLSPCONGR("UNIDADETEMPO",cGuia+cTagDia3+"\TEMPOREFERIDOEVOLUCAODOENCA",aMatM,,,.F.,nil,cCodPeg)
	If Empty(cUndDoe)
		cUndDoe := PLSPCONGR("UNIDADETEMPO",cGuia+cTagDia5+"\TEMPOREFERIDOEVOLUCAODOENCA",aMatM,,,.F.,nil,cCodPeg)
	Endif
Endif
If !Empty(cUndDoe)
	AaDd( aDados, {"UNDDOE" , cUndDoe } )
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё tag - Valor																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cTmpDoe := PLSPCONGR("VALOR",cGuia+cTagDiag+"\TEMPOREFERIDOEVOLUCAODOENCA",aMatM,,,.F.,nil,cCodPeg)
If Empty(cTmpDoe)
	cTmpDoe := PLSPCONGR("VALOR",cGuia+cTagDia3+"\TEMPOREFERIDOEVOLUCAODOENCA",aMatM,,,.F.,nil,cCodPeg)
	If Empty(cTmpDoe)
		cTmpDoe := PLSPCONGR("VALOR",cGuia+cTagDia5+"\TEMPOREFERIDOEVOLUCAODOENCA",aMatM,,,.F.,nil,cCodPeg)
	Endif
Endif
If !Empty(cTmpDoe)
	AaDd( aDados, {"TMPDOE" , Val( cTmpDoe ) } )
Endif

AaDd( aDados, {"NUMIMP" , cNumImp } )
AaDd( aDados, {"NUMLIB" , cNumAut } )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё InternaГЦo																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ctipo == "2"
	AaDd( aDados, {"CARSOL" , PLSPCONGR("CARATERSOLICITACAO",cGuia,aMatM,,,.F.,nil,cCodPeg) } )
ElseIf ctipo == "3"
	AaDd( aDados, {"AUNMED" , aUnMed } )
	AaDd( aDados, {"CARSOL" , PLSPCONGR("CARATERINTERNACAO",cGuia,aMatM,,,.F.,nil,cCodPeg) } )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Evolucao/Resumo															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lEvolu
		AaDd( aDados, {"PADCON" , PLSPCONGR("TIPOACOMODACAO",cGuia+"\DIARIAS",aMatM,,,.F.,nil,cCodPeg) } )
		AaDd( aDados, {"QDIEVO" , PLSPCONGR("QUANTIDADEDIARIA",cGuia+"\DIARIAS",aMatM,,,.F.,nil,cCodPeg) } )
	Else
		AaDd( aDados, {"PADCON" , PLSPCONGR("ACOMODACAO",cGuia,aMatM,,,.F.,nil,cCodPeg) } )
	EndIf

	cDataHora 	:= PLSDELIM( PLSPCONGR("DATAHORASAIDAINTERNACAO",cGuia,aMatM,,,.F.,nil,cCodPeg) )

	AaDd( aDados, {"DTALTA"	, PLSAJUDAT(SubStr(cDataHora,1,8)) } )
	AaDd( aDados, {"HRALTA"	, SubStr(cDataHora,10,6) } )

 	cTipFat := PLSPCONGR("TIPOFATURAMENTO",cGuia+"\DADOSINTERNACAO" ,aMatM,,,.F.,nil,cCodPeg)

	If cTipFat == "T"
		cDtFimFat 	:= PLSDELIM( PLSPCONGR("DATAFINALFATURAMENTO",cGuia,aMatM,,,.F.,nil,cCodPeg) )
		cHrFimFat 	:= PLSDELIM( PLSPCONGR("HORAFINALFATURAMENTO",cGuia,aMatM,,,.F.,nil,cCodPeg) )
		AaDd( aDados, {"DTALTA"	, PLSAJUDAT(SubStr(cDtFimFat,1,8)) } )
		AaDd( aDados, {"HRALTA"	, SubStr(cHrFimFat,1,8) } )
	EndIf

	cTipInt := ""
	cGrpInt := PLSPCONGR("TIPOINTERNACAO",cGuia,aMatM,,,.F.,nil,cCodPeg)


	cSql := " SELECT * FROM "+RetSqlName("BQR")
	cSql += " WHERE BQR_FILIAL = '"+xFilial("BQR")+"' "
	cSql += " AND BQR_CODEDI = '"+cGrpInt+"' "
	cSql += " AND D_E_L_E_T_ = ' ' "
	PlsQuery(cSql,'trbBQR')
	If trbBQR->(!Eof()) .and. !Empty(trbBQR->BQR_GRPINT)
			cTipInt := trbBQR->BQR_TIPINT
    Endif
	trbBQR->(DbCloseArea())

	AaDd( aDados, {"TPEVEN" , cGrpInt } )
	AaDd( aDados, {"TIPINT" , cTipInt } )

	cRegInt := PLSPCONGR("REGIMEINTERNACAO",cGuia,aMatM,,,.F.,nil,cCodPeg)
	If Empty(cRegInt)
		cRegInt := '1'
	Endif
	AaDd( aDados, {"REGINT" , cRegInt } )
	AaDd( aDados, {"EMGEST" , PLSPCONGR("EMGESTACAO",cGuia+"\INTERNACAOOBSTETRICA",aMatM,,,.F.,nil,cCodPeg) } )
	AaDd( aDados, {"ABORTO" , PLSPCONGR("ABORTO",cGuia+"\INTERNACAOOBSTETRICA",aMatM,,,.F.,nil,cCodPeg) } )
	AaDd( aDados, {"TRAGRA" , PLSPCONGR("TRANSTORNOMATERNORELGRAVIDEZ",cGuia+"\INTERNACAOOBSTETRICA",aMatM,,,.F.,nil,cCodPeg) } )
	AaDd( aDados, {"COMURP" , PLSPCONGR("COMPLICACAOPERIODOPUERPERIO",cGuia+"\INTERNACAOOBSTETRICA",aMatM,,,.F.,nil,cCodPeg) } )
	AaDd( aDados, {"ATESPA" , PLSPCONGR("ATENDIMENTORNSALAPARTO",cGuia+"\INTERNACAOOBSTETRICA",aMatM,,,.F.,nil,cCodPeg) } )
	AaDd( aDados, {"COMNAL" , PLSPCONGR("COMPLICACAONEONATAL",cGuia+"\INTERNACAOOBSTETRICA",aMatM,,,.F.,nil,cCodPeg) } )
	AaDd( aDados, {"BAIPES" , PLSPCONGR("BAIXOPESO",cGuia+"\INTERNACAOOBSTETRICA",aMatM,,,.F.,nil,cCodPeg) } )
	AaDd( aDados, {"PAAREO" , PLSPCONGR("PARTOCESAREO",cGuia+"\INTERNACAOOBSTETRICA",aMatM,,,.F.,nil,cCodPeg) } )
	AaDd( aDados, {"PATNOR" , PLSPCONGR("PARTONORMAL",cGuia+"\INTERNACAOOBSTETRICA",aMatM,,,.F.,nil,cCodPeg) } )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta numerdo de declaracaoes											 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While !Empty( ( cNumeDNAux := PLSPCONGR("NUMERODN",cGuia+"\INTERNACAOOBSTETRICA\DECLARACOESNASCIDOSVIVOS",aMatM,nil,.T.,nil,nil,cCodPeg) ) )
		cNumeDN += cNumeDNAux+","
	EndDo
	cNumeDN := Left( cNumeDN,Len(cNumeDN)-1 )
	AaDd( aDados, {"NRDCNV" , cNumeDN  } )

	AaDd( aDados, {"QTNASV" , Val(PLSPCONGR("QTDNASCIDOSVIVOSTERMO",cGuia+"\INTERNACAOOBSTETRICA",aMatM,,,.F.,nil,cCodPeg) ) } )
	AaDd( aDados, {"QTNASM" , Val(PLSPCONGR("QTDNASCIDOSMORTOS",cGuia+"\INTERNACAOOBSTETRICA",aMatM,,,.F.,nil,cCodPeg) ) } )
	AaDd( aDados, {"QTNASP" , Val(PLSPCONGR("QTDVIVOSPREMATUROS",cGuia+"\INTERNACAOOBSTETRICA",aMatM,,,.F.,nil,cCodPeg) ) } )
	AaDd( aDados, {"OBTMUL" , PLSPCONGR("OBITOMULHER",cGuia+"\INTERNACAOOBSTETRICA",aMatM,,,.F.,nil,cCodPeg) } )
	AaDd( aDados, {"QTOBTP" , Val(PLSPCONGR("QTDEOBITOPRECOCE",cGuia+"\OBITONEONATAL",aMatM,,,.F.,nil,cCodPeg) ) } )
	AaDd( aDados, {"QTOBAR" , Val(PLSPCONGR("QTDEOBITOTARDIO",cGuia+"\OBITONEONATAL",aMatM,,,.F.,nil,cCodPeg) ) } )

	cCid2 := PLSPCONGR("CODIGODIAGNOSTICO",cGuia+"\DIAGNOSTICOSSAIDAINTERNACAO\DIAGNOSTICOSSECUNDARIOS\CID",aMatM,,,.F.,nil,cCodPeg)
	If !Empty(cCid2)
		AaDd( aDados, {"CID2" 	, cCid2 } )
    Endif

	AaDd( aDados, {"QDISOL"	, Val(PLSPCONGR("DIASSOLICITADOS",cGuia,aMatM,,,.F.,nil,cCodPeg)) } )
	AaDd( aDados, {"DATPRVINT", PLSAJUDAT( PLSPCONGR("DATAPROVAVELADMISHOSP",cGuia,aMatM,,,.F.,nil,cCodPeg) ) } )

	AaDd( aDados, {"INDACI" , PLSPCONGR("INDICADORACIDENTE",cGuia+"\DIAGNOSTICOSSAIDAINTERNACAO",aMatM,,,.F.,nil,cCodPeg) } )


	cTipAlt := PLSPCONGR("MOTIVOSAIDAINTERNACAO",cGuia+"\DIAGNOSTICOSSAIDAINTERNACAO",aMatM,,,.F.,nil,cCodPeg)

	cSql := " SELECT BIY_CODSAI FROM "+RetSqlName("BIY")
	cSql += " WHERE BIY_FILIAL = '"+xFilial("BIY")+"' "
	cSql += " AND BIY_MOTSAI = '"+cTipAlt+"' "
	cSql += " AND D_E_L_E_T_ = ' ' "
	PlsQuery(cSql,'trbBiy')
	If trbBiy->(!Eof()) .and. !Empty(trbBiy->BIY_CODSAI)
		If BE4->( FieldPos("BE4_TIPALT") ) > 0
			cTipAlt:= trbBiy->BIY_CODSAI
		EndIf
    Endif
	trbBiy->(DbCloseArea())

	AaDd( aDados, {"TIPALT" ,cTipAlt } )

	AaDd( aDados, {"CIDOBT" , PLSPCONGR("CODIGODIAGNOSTICO",cGuia+"\DIAGNOSTICOSSAIDAINTERNACAO\OBITO\CID",aMatM,,,.F.,nil,cCodPeg) } )
	AaDd( aDados, {"NRDCOB" , PLSPCONGR("NUMERODECLARACAO",cGuia+"\DIAGNOSTICOSSAIDAINTERNACAO\OBITO",aMatM,,,.F.,nil,cCodPeg) } )
	AaDd( aDados, {"TIPFAT" , PLSPCONGR("TIPOFATURAMENTO",cGuia,aMatM,,,.F.,nil,cCodPeg) } )
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Observacao			  													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cObs := PLSPCONGR("OBSERVACAO",cGuia,aMatM,,,.F.,nil,cCodPeg)
AaDd( aDados, {"MSG01" , SubStr(cObs,1,nTamObs)  } )
AaDd( aDados, {"MSG02" , SubStr(cObs,nTamObs+1,Len(cObs)) } )
AaDd( aDados, {"CODPEG" , cCodPeg } )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Itens - consulta														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cTipo =="1"
	aMatIte := {}
	AaDd( aMatIte, {"SEQMOV" , "001" } )
	cCodPad := PLSPCONGR("CODIGOTABELA",cGuia+"\DADOSATENDIMENTO\PROCEDIMENTO",aMatM,,,.F.,nil,cCodPeg)
	cSlvPad := cCodPad
	cCodPro := PLSPCONGR("CODIGOPROCEDIMENTO",cGuia+"\DADOSATENDIMENTO\PROCEDIMENTO",aMatM,,,nil,nil,cCodPeg)
	cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
	cSlvPro := cCodPro
	cDescric:= PLSPCONGR("DESCRICAO",cGuia+"\DADOSATENDIMENTO\PROCEDIMENTO",aMatM,,,.F.,nil,cCodPeg)
	cSlvDes := cDescric
	dDatRea := PLSAJUDAT(Alltrim(PLSPCONGR("DATAATENDIMENTO",cGuia+"\DADOSATENDIMENTO\DATAATENDIMENTO",aMatM,nil,nil,nil,nil,cCodPeg)))  
	  
	If PLSPOSGLO(PLSINTPAD(),__aCdCri198[1],__aCdCri198[2],cLocalExec,"1",cTipoGrv)
		aRetTuss := PLSDPTUSS('E',cCodPad,cCodPro)
		If !Empty(aRetTuss[1])
			cCodPad := aRetTuss[1]
			cCodPro := aRetTuss[2]
			cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		EndIf
	EndIf

	PLSXPAD(@cCodPad,@cCodPro,@cDescric,,cTipGui,cVersao,dDatRea)

	BR8->(DbSetOrder(1))
	If !BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) ) .and. cOrigem <> '2' //nao eh uma solicitacao
		cCodPad := GetNewPar("MV_PLCDPXM","01")
		cCodPro := GetNewPar("MV_PLPSPXM","99999994")
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
	EndIf

	AaDd( aMatIte, {"CODPAD" , cCodPad } )
	AaDd( aMatIte, {"CODPRO" , cCodPro} )
	AaDd( aMatIte, {"ESPPRO" , cEspBD6} )	
	AaDd( aMatIte, {"SLVPAD" , cSlvPad } )
	AaDd( aMatIte, {"SLVPRO" , cSlvPro} )
	AaDd( aMatIte, {"SLVDES" , cSlvDes} )

	AaDd( aMatIte, {"QTD"	 , 1 } )
	AaDd( aMatIte, {"QTDAUT" , 1 } )
	AaDd( aMatIte, {"VLRAPR" , 0 } )
	AaDd(aItens,aMatIte)
Else

	cCont := "001"
	While !Empty( ( cCodPro := PLSPCONGR("CODIGO",cGuia+"\PROCEDIMENTOSEXAMESSOLICITADOS",aMatM,nil,.T.,nil,nil,cCodPeg) ) )
		aMatIte := {}
		AaDd( aMatIte, {"SEQMOV" , cCont } )
		cCont := soma1(cCont)

		cCodPad := PLSPCONGR("TIPOTABELA",cGuia+"\PROCEDIMENTOSEXAMESSOLICITADOS",aMatM,nil,.T.,.F.,nil,cCodPeg)
		cSlvPad := cCodPad
		cDescric:= PLSPCONGR("DESCRICAO",cGuia+"\PROCEDIMENTOSEXAMESSOLICITADOS",aMatM,nil,.T.,.F.,nil,cCodPeg)
		cSlvDes := cDescric
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		cSlvPro := cCodPro 
		
		If PLSPOSGLO(PLSINTPAD(),__aCdCri198[1],__aCdCri198[2],cLocalExec,"1",cTipoGrv)
			aRetTuss := PLSDPTUSS('E',cCodPad,cCodPro)
			If !Empty(aRetTuss[1])
					cCodPad := aRetTuss[1]
					cCodPro := aRetTuss[2]
					cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
			EndIf
		EndIf

		PLSXPAD(@cCodPad,@cCodPro,@cDescric,,cTipGui,cVersao)

		BR8->(DbSetOrder(1))
		If !BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) ) .and. cOrigem <> '2' //nao eh uma solicitacao
			cCodPad := GetNewPar("MV_PLCDPXM","01")
			cCodPro := GetNewPar("MV_PLPSPXM","99999994")
			cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		EndIf

		AaDd( aMatIte, {"CODPAD" , cCodPad } )
		AaDd( aMatIte, {"CODPRO" , cCodPro } )
		AaDd( aMatIte, {"DESPRO" , cDescric } )
		AaDd( aMatIte, {"SLVPAD" , cSlvPad } )
		AaDd( aMatIte, {"SLVPRO" , cSlvPro} )
		AaDd( aMatIte, {"SLVDES" , cSlvDes} )

		nQtd := Val( PLSPCONGR("QUANTIDADESOLICITADA",cGuia+"\PROCEDIMENTOSEXAMESSOLICITADOS",aMatM,,.T.,.F.,nil,cCodPeg) )
		AaDd( aMatIte, {"QTD" , nQtd } )
		AaDd( aMatIte, {"QTDAUT" , nQtd } )
		AaDd( aMatIte, {"VLRAPR" , 0 } )

		cViaAces := PLSPCONGR("VIAACESSO",cGuia+"\PROCEDIMENTOSEXAMESSOLICITADOS",aMatM,nil,.T.,.F.,nil,cCodPeg)
		If !Empty(cViaAces)
				cSql := " select R_E_C_N_O_ rec from "+RetSqlName("BGR")
				cSql += " where BGR_FILIAL = '"+xFilial('BGR')+"' "
				cSql += " and BGR_CODINT = '"+cOpeMov+"' "
				cSql += " and BGR_VIATIS = '"+cViaAces+"' "
				cSql += " and D_E_L_E_T_ = ' ' "
				PlsQuery(cSql,'trbBGR')
				If trbBGR->(!Eof()) .and. trbBGR->Rec > 0
					BGR->(DbGoTo(trbBGR->Rec))
					AaDd( aMatIte, {"PERVIA" , BGR->BGR_PERC } )
					AaDd( aMatIte, {"VIAACE" , BGR->BGR_CODVIA } )
				Endif
				trbBGR->(DbCloseArea())
		Endif

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Incluir tratamento quando for EVOLUCAO (PRORROGACAO)					 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lEvolu
			AaDd( aMatIte, {"NUMIMP" , cNumImp } )
		EndIf
		If Len(aTpPRec) >0
			AaDd( aMatIte, {"ATPPAR" , aTpPRec } )
		Endif

		AaDd(aItens,aMatIte)
	EndDo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Procedimentos Solicitados												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While !Empty( ( cCodPro := PLSPCONGR("CODIGO",cGuia+"\PROCEDIMENTOSSOLICITADOS",aMatM,,.T.,nil,nil,cCodPeg) ) )
	    aMatIte := {}
		AaDd( aMatIte, {"SEQMOV" , cCont } )
		cCont := soma1(cCont)

		cCodPad := PLSPCONGR("TIPOTABELA",cGuia+"\PROCEDIMENTOSSOLICITADOS",aMatM,,.T.,.F.,nil,cCodPeg)
		cSlvPad := cCodPad
		cDescric := PLSPCONGR("DESCRICAO",cGuia+"\PROCEDIMENTOSSOLICITADOS",aMatM,,.T.,.F.,nil,cCodPeg)
		cSlvDes := cDescric
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		cSlvPro := cCodPro                                            
		
		If PLSPOSGLO(PLSINTPAD(),__aCdCri198[1],__aCdCri198[2],cLocalExec,"1",cTipoGrv)
			aRetTuss := PLSDPTUSS('E',cCodPad,cCodPro)
			If !Empty(aRetTuss[1])
					cCodPad := aRetTuss[1]
					cCodPro := aRetTuss[2]
					cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
			EndIf
		EndIf

		PLSXPAD(@cCodPad,@cCodPro,@cDescric,,cTipGui,cVersao)

		BR8->(DbSetOrder(1))
		If !BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) ) .and. cOrigem <> '2' //nao eh uma solicitacao
			cCodPad := GetNewPar("MV_PLCDPXM","01")
			cCodPro := GetNewPar("MV_PLPSPXM","99999994")
			cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		EndIf

		AaDd( aMatIte, {"CODPAD" , cCodPad } )
		AaDd( aMatIte, {"CODPRO" , cCodPro } )
		AaDd( aMatIte, {"DESPRO" , cDescric } )

		AaDd( aMatIte, {"SLVPAD" , cSlvPad } )
		AaDd( aMatIte, {"SLVPRO" , cSlvPro} )
		AaDd( aMatIte, {"SLVDES" , cSlvDes} )

		nQtd := Val( PLSPCONGR("QUANTIDADESOLICITADA",cGuia+"\PROCEDIMENTOSSOLICITADOS",aMatM,,.T.,.F.,nil,cCodPeg) )
		AaDd( aMatIte, {"QTD" , nQtd } )
		AaDd( aMatIte, {"QTDAUT" , nQtd } )
		AaDd( aMatIte, {"VLRAPR" , 0 } )
		AaDd(aItens,aMatIte)
	EndDo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Procedimentos Realizados												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While !Empty( ( aMatPro := PLSPCONGR("CODIGO",cGuia+"\PROCEDIMENTOSREALIZADOS",aMatM,nil,.F.,nil,.T.,cCodPeg) )[1] )
        lAchouVlr  := .F. //Reinicializa a variavel de valor apresentado
	    nPosVlrApr := 0 //Reinicializa a posicao da tag CODIGO para verificar se foi informado o valor do procedimento

	    cCodPro := aMatPro[1]
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		cSlvPro := cCodPro
		aMatIte := {}
		AaDd( aMatIte, {"SEQMOV" , cCont } )
		cCont := soma1(cCont)

		cCodPad := PLSPCONGR("TIPOTABELA",cGuia+"\PROCEDIMENTOSREALIZADOS",aMatM,nil,.T.,.F.,nil,cCodPeg)
		cSlvPad := cCodPad
		cDescric := PLSPCONGR("DESCRICAO",cGuia+"\PROCEDIMENTOSREALIZADOS",aMatM,nil,.T.,.F.,nil,cCodPeg)
        cSlvDes := cDescric                                           
        dDatRea := PLSAJUDAT(Alltrim(PLSPCONGR("DATAEXECUCAO",cGuia+"\PROCEDIMENTOSREALIZADOS",aMatM,nil,nil,nil,nil,cCodPeg)))
        
		If PLSPOSGLO(PLSINTPAD(),__aCdCri198[1],__aCdCri198[2],cLocalExec,"1",cTipoGrv)
			aRetTuss := PLSDPTUSS('E',cCodPad,cCodPro)
			If !Empty(aRetTuss[1])
					cCodPad := aRetTuss[1]
					cCodPro := aRetTuss[2]
					cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
			EndIf
		EndIf

		PLSXPAD(@cCodPad,@cCodPro,@cDescric,,cTipGui,cVersao,dDatRea)

		BR8->(DbSetOrder(1))
		If !BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) ) .and. cOrigem <> '2' //nao eh uma solicitacao
			cCodPad := GetNewPar("MV_PLCDPXM","01")
			cCodPro := GetNewPar("MV_PLPSPXM","99999994")
			cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		EndIf

		AaDd( aMatIte, {"CODPAD" , cCodPad } )
		AaDd( aMatIte, {"CODPRO" , cCodPro } )
	 	AaDd( aMatIte, {"DESPRO" , cDescric } )

	    AaDd( aMatIte, {"SLVPAD" , cSlvPad } )
		AaDd( aMatIte, {"SLVPRO" , cSlvPro} )
		AaDd( aMatIte, {"SLVDES" , cSlvDes} )

		nQtd := Val( PLSPCONGR("QUANTIDADEREALIZADA",cGuia+"\PROCEDIMENTOSREALIZADOS",aMatM,nil,.T.,.F.,nil,cCodPeg) )
		AaDd( aMatIte, {"QTD" , nQtd } )
		AaDd( aMatIte, {"QTDAUT" , nQtd } )

		cViaAces := PLSPCONGR("VIAACESSO",cGuia+"\PROCEDIMENTOSREALIZADOS",aMatM,nil,.T.,.F.,nil,cCodPeg)
		If !Empty(cViaAces)
				cSql := " select R_E_C_N_O_ rec from "+RetSqlName("BGR")
				cSql += " where BGR_FILIAL = '"+xFilial("BGR")+"' "
				cSql += " and BGR_CODINT = '"+cOpeMov+"' "
				cSql += " and BGR_VIATIS = '"+cViaAces+"' "
				cSql += " and D_E_L_E_T_ = ' ' "
				PlsQuery(cSql,'trbBGR')
				If trbBGR->(!Eof()) .and. trbBGR->Rec > 0
					BGR->(DbGoTo(trbBGR->Rec))
					AaDd( aMatIte, {"PERVIA" , BGR->BGR_PERC } )
					AaDd( aMatIte, {"VIAACE" , BGR->BGR_CODVIA } )
				Endif
				trbBGR->(DbCloseArea())
		Endif
		//eu carrego todas as composicoes possiveis ou seja, vou pegar o que tiver no bd4 - nao mexer aqui - consultar daher
		aSlvTprec := aClone(aTpPRec)
		If Len(aTpPRec) == 0
			For nPos:=1 to Len (aMatBWT)
				AaDd( aTpPRec,{ aMatBWT[nPos,2],If(Empty(cConPrEx),cCodRP,cConPrEx),If(Empty(cNomRdEx),cNomRda,cNomRdEx),cCrmRda,cSlgRda,cEstRda,cNomPre,.T.,'','',PlRetUnp(aMatBWT[nPos,2]) } )
			Next
		Endif
		If Len(aTpPRec) > 0
			AaDd( aMatIte, {"ATPPAR" , aTpPRec } )
		Endif
		aTpPRec := aClone(aSlvTprec)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se foi informado valor ao procedimento processado  			 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nPosVlrApr := aScan (aMatM,{ |x|x[1] == "CODIGO" .and. alltrim(cSlvPro) == alltrim(x[2]) .And. "\PROCEDIMENTOSREALIZADOS" $ x[3]})
		If nPosVlrApr <> 0
		  nPosVlrApr ++
		   nVlrApr1 := 0
           nVlrApr  := 0
		  While nPosVlrApr <= len(aMatM) .And. aMatM[nPosVlrApr][1] <> "CODIGO"
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	         //Ё Se achar a tag de valor, alimenta o array com o que foi apresentado nela dennis2 Ё
	         //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
              If aMatM [nPosVlrApr][1] == "VALORTOTAL"
         	     nVlrTot := Val( strtran( PLSPCONGR("VALORTOTAL",cGuia+"\PROCEDIMENTOSREALIZADOS",aMatM,nil,.T.,.F.,nil,cCodPeg),',',"." ) )
                 nVlrApr1 := nVlrTot/nQtd
        		 AaDd( aMatIte, {"VLRAPR" , nVlrApr1 } )
        		 lAchouVlr := .T.
				 Exit
              EndIf

              If aMatM [nPosVlrApr][1] == "VALOR"
          	     nVlrApr := Val( strtran( PLSPCONGR("VALOR",cGuia+"\PROCEDIMENTOSREALIZADOS",aMatM,nil,.T.,.F.,nil,cCodPeg),',',"." ) )
          	     //nVlrApr1 := nVlrTot/nQtd
        		 //AaDd( aMatIte, {"VLRAPR" , nVlrApr1 } )
        		 //lAchouVlr := .T.
                 //Exit
              EndIf
               nDifIt := nVlrApr - nVlrApr1
               AaDd( aDados, {"VLRDIF" , nDifIt } )
              nPosVlrApr ++
           EndDo
               nDifIt := nVlrApr - nVlrApr1
               AaDd( aMatIte, {"VLRDIF" , nDifIt } )

        EndIf
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se nao achou a tag de valor alimenta o Array com o valor zerado			 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If !lAchouVlr
		   AaDd( aMatIte, {"VLRAPR" , 0 } )
		EndIf

		AaDd( aMatIte, {"HORINI" , SubStr(PLSPCONGR("HORAINICIO",cGuia+"\PROCEDIMENTOSREALIZADOS",aMatM,nil,.T.,nil,nil,cCodPeg),1,5) } )
		AaDd( aMatIte, {"HORFIM" , SubStr(PLSPCONGR("HORAFIM",cGuia+"\PROCEDIMENTOSREALIZADOS",aMatM,nil,.T.,nil,nil,cCodPeg),1,5) } )
		AaDd( aMatIte, {"DATPRO" , PLSAJUDAT( PLSPCONGR("DATA",cGuia+"\PROCEDIMENTOSREALIZADOS",aMatM,nil,.T.,nil,nil,cCodPeg) ) } )
		lMemEqui := .F.
		aTpPRe2  := {}
		aPosEnv  := {}
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Pega o tipo de participacao e equipe									 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		While !Empty( (aMatEqu := PLSPCONGR("POSICAOPROFISSIONAL",cGuia+"\PROCEDIMENTOSREALIZADOS\PROCEDIMENTOS\EQUIPE\MEMBROEQUIPE",aMatM,nil,nil,nil,.T.,cCodPeg) )[1] ) .And. aMatEqu[2] < aMatPro[2]

			cSigla 	:= ""
			cCrm 	:= ""
			cUf 	:= ""
			cNome   := ""

			AaDd( aPosEnv, aMatEqu[1]  )//posicao do profissional enviada pelo prestador

			aMatM[aMatEqu[2],1] := "*"+aMatM[aMatEqu[2],1]
			cCdMbEq := PLSPCONGR("CPF,CNPJ,CODIGOPRESTADORNAOPERADORA",cGuia+"\PROCEDIMENTOSREALIZADOS\PROCEDIMENTOS\EQUIPE\MEMBROEQUIPE\CODIGOPROFISSIONAL",aMatM,nil,.T.,.F.,nil,cCodPeg)
			cCdMbEq := cCdMbEq+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCdMbEq) )
			cCbos 	:= PLSPCONGR("CODIGOCBOS",cGuia+"\PROCEDIMENTOSREALIZADOS\PROCEDIMENTOS\EQUIPE\MEMBROEQUIPE\IDENTIFICACAOPROFISSIONAL",aMatM,,.T.,.F.,nil,cCodPeg)
			nIdx 	:= 3

			If Empty(cCdMbEq)
				cCdMbEq := PLSPCONGR("CODIGOPRESTADORNAOPERADORA",cGuia+"\PROCEDIMENTOSREALIZADOS\PROCEDIMENTOS\EQUIPE\MEMBROEQUIPE\CODIGOPROFISSIONAL",aMatM,nil,.T.,.F.,nil,cCodPeg)
				nIdx 	:= 1
				//significa que o meu cliente me mandou o BAU_CODRDA no CODIGOPRESTADORNAOPERADORA
				If Len(alltrim(cCdMbEq)) == 6
					nOrdBAU := BAU->(IndexOrd())
					nRecBAU := BAU->(Recno())
					BAU->(DbSetOrder(1))
					If  BAU->(MsSeek(xFilial("BAU")+padr(cCdMbEq,6))) .and. !Empty(BAU->BAU_CODBB0)
						cCdMbEq := BAU->BAU_CODBB0
					Endif
					BAU->(DbGoTo(nRecBAU))
					BAU->(DbSetOrder(nOrdBAU))
				Endif
			EndIf

			PLSIVPRO(cCdMbEq,'','','',nIdx,,aDados,nil,cCbos)
			PLSXSCU(cCdMbEq,'','','','',NIL,nil,nil,'',cCbos,cData,aMatM)

			If BB0->( Found() )
				cCdMbEq := BB0->BB0_CODIGO
			Else
				cCdMbEq := ""
			Endif

			If Empty(cCdMbEq)
			   	cSigla 	:= PLSPCONGR("SIGLACONSELHO",cGuia+"\PROCEDIMENTOSREALIZADOS\PROCEDIMENTOS\EQUIPE\MEMBROEQUIPE\CODIGOPROFISSIONAL\CONSELHOPROFISSIONAL",aMatM,,.T.,.F.,nil,cCodPeg)
			   	cCrm 	:= PLSPCONGR("NUMEROCONSELHO",cGuia+"\PROCEDIMENTOSREALIZADOS\PROCEDIMENTOS\EQUIPE\MEMBROEQUIPE\CODIGOPROFISSIONAL\CONSELHOPROFISSIONAL",aMatM,,.T.,.F.,nil,cCodPeg)
				cUf 	:= PLSPCONGR("UFCONSELHO",cGuia+"\PROCEDIMENTOSREALIZADOS\PROCEDIMENTOS\EQUIPE\MEMBROEQUIPE\CODIGOPROFISSIONAL\CONSELHOPROFISSIONAL",aMatM,,.T.,.F.,nil,cCodPeg)
				cNome   := PLSPCONGR("NOMEEXECUTANTE",cGuia+"\PROCEDIMENTOSREALIZADOS\PROCEDIMENTOS\EQUIPE\MEMBROEQUIPE\CODIGOPROFISSIONAL",aMatM,,.T.,.F.,nil,cCodPeg)
				nIdx 	:= 4

				PLSIVPRO("",cSigla,cCrm,cUf,nIdx,,aDados,nil,cCbos)
				PLSXSCU("",cSigla,cCrm,cUf,"",NIL,nil,nil,cNome,cCbos,cData,aMatM)

				If BB0->( Found() )
					cCdMbEq := BB0->BB0_CODIGO
		        EndIf
			EndIf

		   	If Empty(cCdMbEq)
			   	cSigla 	:= PLSPCONGR("SIGLACONSELHO",cGuia+"\PROCEDIMENTOSREALIZADOS\PROCEDIMENTOS\EQUIPE\MEMBROEQUIPE\IDENTIFICACAOPROFISSIONAL",aMatM,,.T.,.F.,nil,cCodPeg)
			   	cCrm 	:= PLSPCONGR("NUMEROCONSELHO",cGuia+"\PROCEDIMENTOSREALIZADOS\PROCEDIMENTOS\EQUIPE\MEMBROEQUIPE\IDENTIFICACAOPROFISSIONAL",aMatM,,.T.,.F.,nil,cCodPeg)
				cUf 	:= PLSPCONGR("UFCONSELHO",cGuia+"\PROCEDIMENTOSREALIZADOS\PROCEDIMENTOS\EQUIPE\MEMBROEQUIPE\IDENTIFICACAOPROFISSIONAL",aMatM,,.T.,.F.,nil,cCodPeg)
				cNome	:= PLSPCONGR("NOMEEXECUTANTE",cGuia+"\PROCEDIMENTOSREALIZADOS\PROCEDIMENTOS\EQUIPE\MEMBROEQUIPE",aMatM,,.T.,.F.,nil,cCodPeg)

				nIdx 	:= 4

				PLSIVPRO("",cSigla,cCrm,cUf,nIdx,"E",aDados,nil,cCbos)
				PLSXSCU("",cSigla,cCrm,cUf,"E",NIL,nil,nil,cNome,cCbos,cData,aMatM)

			Endif
			cCodBAU := ""
			cEspExe := ""

			If BB0->( Found() )
			    cSlgRda := BB0->BB0_CODSIG
			    cCrmRda := BB0->BB0_NUMCR
			    cEstRda := BB0->BB0_ESTADO
			    cNomPre := BB0->BB0_NOME
	      		//Aqui eu faco um tratamento para que leve la para o BD7 o codigo
				//da RDA (se o profissional for uma RDA) executante no campo BD7_CDPFPR
				nRecBAU := BAU->(Recno())
				nOrdBAU := BAU->(IndexOrd())
				BAU->(DbSetOrder(5))
				If BAU->(MsSeek(xFilial("BAU")+BB0->BB0_CODIGO))
					cCodBAU := BAU->BAU_CODBB0
					If PlsAliasExi("BQ1") .and. !Empty(cCbos)
							BAQ->(DbSetOrder(4))
							If BAQ->( MsSeek( xFilial("BAQ")+PlsIntPad()+cCbos ) )
								BQ1->(DbSetOrder(1))
								If BQ1->(MsSeek(xFilial("BQ1")+BB0->BB0_CODIGO+BAQ->BAQ_CODESP))
									cEspExe := BAQ->BAQ_CODESP
						   		Endif
						   	Endif
					Endif
				Endif
				BAU->(DbGoTo(nRecBAU))
				BAU->(DbSetOrder(nOrdBAU))
	        EndIf

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Monta o tipo de participacao conforme a tabela bwt de/para				 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			//manter legado... alteracao daher
			aSlvBWT := aClone(aMatBWT)
			lEntrou := .F.
			while ( nPos := aScan( aMatBWT,{ |x|x[3]==aMatEqu[1] } ) ) > 0
				AaDd( aTpPRe2,{ aMatBWT[nPos,2],If(Empty(cConPrEx),cCodRP,cConPrEx),If(Empty(cNomRdEx),cNomRda,cNomRdEx),cCrmRda,cSlgRda,cEstRda,cNomPre,.T.,cCodBAU,cEspExe,PlRetUnp(aMatBWT[nPos,2]) } )
				lEntrou := .T.
				nSize := Len(aMatBWT)
				aDel(aMatBWT,nPos)
				aSize(aMatBWT,nSize-1)
			Enddo
			If !lEntrou
				AaDd( aTpPRe2,{ GetNewPar("MV_PLSNAPL","O"),If(Empty(cConPrEx),cCodRP,cConPrEx),If(Empty(cNomRdEx),cNomRda,cNomRdEx),cCrmRda,cSlgRda,cEstRda,cNomPre,.T.,cCodBAU,cEspExe,PlRetUnp( GetNewPar("MV_PLSNAPL","O")) } )
			EndIf
			aMatBWT := aClone(aSlvBWT)

			cCdMbEq  := ""
			cCrmRda := ""
			cSlgRda := ""
			cEstRda := ""
			cNomPre := ""
		EndDo
		AaDd( aMatIte, {"POSENV" , aclone(aPosEnv) } ) //posicao profissional enviada para um determinado evento
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Marca no Array aMatM o Procedimento utilizado                 			 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cCodPro := PLSPCONGR("CODIGO",cGuia+"\PROCEDIMENTOSREALIZADOS",aMatM,nil,.T.,nil,.T.,cCodPeg)
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		aClonTp := {}

		If Len(aTpPRe2) > 0
			lMemEqui := .T.
			//se o cara mandou a participacao por mebro da equipe o sistema esquece todas as participacoes e so grava as participacaoes da equipe
			For nPosXX:=1 to Len(aMatIte)
				If alltrim(aMatIte[nPosXX][1]) == "ATPPAR"
					aClonTp := aClone(aMatIte[nPosXX][2])
					nSize := Len(aMatIte)
					aDel(aMatIte,nPosXX)
					aSize(aMatIte,nSize-1)
					exit
				Endif
			Next

			AaDd( aMatIte, {"ATPPAR" , aClone(aTpPRe2) } )

			// se a operadora quiser que independente dos membros de equipe o sistema sempre importe as demais unidades - referentes ao CUSTO e FILME (BD7's)
			// ela deve informar neste parametro as classes de operadora que ela deseja que esta regra seja valida.
			// IMPORTANTE - Se as classes que identificam as RDAS DE COOPERATIVAS estiverem neste parametro, pode dar problema
			// por exemplo, a COOPERATIVA DE ANESTESISTAS DE BELO HORIZONTE manda so o AUX no arquivo. Se ele entrar nesse if
			// o sistema ira importar o CUSTO e FILME por exemplo.
			// unidades referentes ao CUsto e Filme:
			// aUnidades := {"COP","COR","UCO","FIL","DOP","CRR","INC","TCR","VDI","VMD","VMT","VTX","REA"}

			If  alltrim(cTipPOr) $ GetNewPar("MV_PTRTAEV",'')
				xPt := aScan(aMatIte,{|x| x[1] == "ATPPAR"})

				aUnidades := {"COP","COR","UCO","FIL","DOP","CRR","INC","TCR","VDI","VMD","VMT","VTX","REA"}
				If ExistBlock("PLSXMLAUN")
					aUnidades := ExecBlock( "PLSXMLAUN",.F.,.F.,aUnidades )
				Endif

				For nI:=1 to Len(aClonTp)
					  If (nPos := aScan(aMatIte[xPt][2],{|x| alltrim(x[1]) == alltrim(aClonTp[nI][1])})) == 0
					        aadd(aMatIte[xPt][2],aClone(aClonTp[nI]))
					        aMatIte[xPt][2][Len(aMatIte[xPt][2])][11] := aClone(aUnidades)
					  Endif
				Next
			Endif
		Endif
		//se o prestador esta mandando participacoes que ele ja mandou de um determinado procedimento, eu sou obrigado a criar outro evento,
		//pois de fato sao 2 procedimentos distintos... mesmo que a hora e data seja a mesma (porque os hospitais erram mto a digitacao...)
		lForPro := .F.
		For nI:= 1 to Len(aPosEnv)
			If _RtPos('CODPAD',aMatIte) > 0 .and. _RtPos('CODPRO',aMatIte) > 0 .and. _RtPos('HORINI',aMatIte) > 0  .and. _RtPos('HORFIM',aMatIte) > 0 .and. ;
			   _RtPos('DATPRO',aMatIte) > 0 .and. _RtPos('QTDAUT',aMatIte) > 0 .and. _RtPos('ATPPAR',aMatIte) > 0  .and. _RtPos('VLRAPR',aMatIte) > 0
		       //VARIAVEIS DE POSICIONAMENTO

					For nT := 1 To Len(aItens)
					nPCODPAD1 := _RtPos('CODPAD',aItens[nT])
				   	   nPCODPAD2 := _RtPos('CODPAD',aMatIte)
				       nPCODPRO1 := _RtPos('CODPRO',aItens[nT])
				       nPCODPRO2 := _RtPos('CODPRO',aMatIte)
				       nPHORINI1 := _RtPos('HORINI',aItens[nT])
				       nPHORINI2 := _RtPos('HORINI',aMatIte)
				       nPHORFIM1 := _RtPos('HORFIM',aItens[nT])
				       nPHORFIM2 := _RtPos('HORFIM',aMatIte)
				       nPDATPRO1 := _RtPos('DATPRO',aItens[nT])
				       nPDATPRO2 := _RtPos('DATPRO',aMatIte)
				       nPQTDAUT1 := _RtPos('QTDAUT',aItens[nT])
				       nPQTDAUT2 := _RtPos('QTDAUT',aMatIte)
			           xVCODPAD2 := aMatIte[nPCODPAD2,2]
				       xVCODPRO2 := aMatIte[nPCODPRO2,2]
			    	   xVHORINI2 := aMatIte[nPHORINI2,2]
				       xVHORFIM2 := aMatIte[nPHORFIM2,2]
				       xVDATPRO2 := aMatIte[nPDATPRO2,2]
				       xVQTDAUT2 := aMatIte[nPQTDAUT2,2]

						If aItens[nT,nPCODPAD1, 2] == xVCODPAD2 .AND.;
		  					aItens[nT,nPCODPRO1][2] == xVCODPRO2   .and. ;//CODPRO
							aItens[nT,nPHORINI1][2] == xVHORINI2   .and. ;//HORINI
							aItens[nT,nPHORFIM1][2] == xVHORFIM2   .and. ;//HORFIN
							aItens[nT,nPDATPRO1][2] == xVDATPRO2  .and. ;//DATPRO
							aItens[nT,nPQTDAUT1][2] == xVQTDAUT2  .and. (nJ:=_RtPos('POSENV',aItens[nT])) > 0

						    If aScan(aItens[nT][nJ][2],{|x| x == aPosEnv[nI] }) > 0

							  	lForPro := .T.
							  	exit

							Endif
						EndIf
					Next nT

			Endif
		Next

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//| Indica se os eventos deverЦo ser aglutinados ou se ele     |
		//| ira criar um BD6 para cada evento enviado a regra de aglutinacao eh      |
		//| data + hora + evento + tipo tabela + qtd                                 |
		//| Nao se soma a quantidade pois o cara esta informando as parta	1234icipacoes    |
		//| em separado referente a um mesmo evento, ou seja, eh um evento so com    |
		//| com varias participacoes												 |
		//| O PADRAO EH SEMPRE AGLUTINAR - QUANDO TEM MEMBRO DE EQUIPE				 |
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lMemEqui .and. !lForPro .And. GetNewPar("MV_PLTISME",.T.)
			If _RtPos('CODPAD',aMatIte) > 0 .and. _RtPos('CODPRO',aMatIte) > 0 .and. _RtPos('HORINI',aMatIte) > 0  .and. _RtPos('HORFIM',aMatIte) > 0 .and. ;
			   _RtPos('DATPRO',aMatIte) > 0 .and. _RtPos('QTDAUT',aMatIte) > 0 .and. _RtPos('ATPPAR',aMatIte) > 0  .and. _RtPos('VLRAPR',aMatIte) > 0
			   lEnAqu := .F.
			   	For nT:=1 to Len(aItens)

				     	nPCODPAD1 := _RtPos('CODPAD',aItens[nT])
			           nPCODPAD2 := _RtPos('CODPAD',aMatIte)
				       nPCODPRO1 := _RtPos('CODPRO',aItens[nT])
				       nPCODPRO2 := _RtPos('CODPRO',aMatIte)
				       nPHORINI1 := _RtPos('HORINI',aItens[nT])
				       nPHORINI2 := _RtPos('HORINI',aMatIte)
				       nPHORFIM1 := _RtPos('HORFIM',aItens[nT])
				       nPHORFIM2 := _RtPos('HORFIM',aMatIte)
				       nPDATPRO1 := _RtPos('DATPRO',aItens[nT])
				       nPDATPRO2 := _RtPos('DATPRO',aMatIte)
				       nPQTDAUT1 := _RtPos('QTDAUT',aItens[nT])
				       nPQTDAUT2 := _RtPos('QTDAUT',aMatIte)
			           xVCODPAD2 := aMatIte[nPCODPAD2,2]
				       xVCODPRO2 := aMatIte[nPCODPRO2,2]
			    	   xVHORINI2 := aMatIte[nPHORINI2,2]
				       xVHORFIM2 := aMatIte[nPHORFIM2,2]
				       xVDATPRO2 := aMatIte[nPDATPRO2,2]
				       xVQTDAUT2 := aMatIte[nPQTDAUT2,2]

						If aItens[nT,nPCODPAD1, 2] == xVCODPAD2 .AND.;
		  					aItens[nT,nPCODPRO1][2] == xVCODPRO2   .and. ;//CODPRO
							aItens[nT,nPHORINI1][2] == xVHORINI2   .and. ;//HORINI
							aItens[nT,nPHORFIM1][2] == xVHORFIM2   .and. ;//HORFIN
							aItens[nT,nPDATPRO1][2] == xVDATPRO2  .and. ;//DATPRO
							aItens[nT,nPQTDAUT1][2] == xVQTDAUT2

						    nPos:=nT


							aItens[nPos][_RtPos('VLRAPR',aItens[nPos])][2] += aMatIte[_RtPos('VLRAPR',aMatIte)][2]    //VLRAPR
						//nesta regra eu garanto que vou importar todas as composicoes que foram de fato enviadas pelo prestador
						//se a posicao 11 do array estiver vazia significa que o prestador me mandou esta composicao
						//sei isso por causa deste For nI:=1 to Len(aClonTp) la encima
							If (nJ:=_RtPos('ATPPAR',aMatIte)) > 0 .and. (xPto:=_RtPos('ATPPAR',aItens[nPos])) > 0
								For nP:=1 to Len(aMatIte[nJ][2])
									If  (nZo := aScan(aItens[nPos][xPto][2],{|x| alltrim(x[1]) == alltrim(aMatIte[nJ][2][nP][1]) })) > 0
								    	 If Len(aItens[nPos][xPto][2][nZo][11]) > 0
								     		If Len(aMatIte[nJ][2][nP][11]) == 0
								     			For nE:=1 To Len(aItens[nPos][xPto][2][nZo])
									     			If ValType(aItens[nPos][xPto][2][nZo][nE]) <> 'A'
										     			aItens[nPos][xPto][2][nZo][nE] := aMatIte[nJ][2][nP][nE]
		                                            Else
										     			aItens[nPos][xPto][2][nZo][nE] := aClone(aMatIte[nJ][2][nP][nE])
									     			Endif
									     		Next
									     	Endif
									     Endif
									Else
								    	aadd(aItens[nPos][xPto][2],aClone(aMatIte[nJ][2][nP]))
									Endif

								Next
							Endif
						//neste array eu tenho efetivamente todas as participacoes que realmente foram enviadas para um determinado procedimento
							If (nJ:=_RtPos('POSENV',aItens[nPos])) > 0
								For nP:=1 to Len(aPosEnv)
									aadd(aItens[nPos][nJ][2],aPosEnv[nP])
								Next
							Endif
							lEnAqu := .T.
							exit
						Endif
				Next nT
				If !lEnAqu
				    aMatIte := aSort( aMatIte,,, { |x, y| x[1] < y[1] } )
					AaDd(aItens,aClone(aMatIte))
				Endif
			Else
				aMatIte := aSort( aMatIte,,, { |x, y| x[1] < y[1] } )
				AaDd(aItens,aClone(aMatIte))
			Endif
		Else
			aMatIte := aSort( aMatIte,,, { |x, y| x[1] < y[1] } )
			AaDd(aItens,aClone(aMatIte))
		Endif
	EndDo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Outras Despesas															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While !Empty( ( cCodPro := PLSPCONGR("CODIGO",cGuia+"\OUTRASDESPESAS",aMatM,nil,.F.,nil,nil,cCodPeg) ) )
	    lAchouVlr  := .F. //Reinicializa a variavel de valor apresentado
	    nPosVlrApr := 0 //Reinicializa a posicao da tag CODIGO para verificar se foi informado o valor do procedimento
   		cCodProxml	:=	""
		aMatIte := {}
		AaDd( aMatIte, {"SEQMOV" , cCont } )
		cCont := soma1(cCont)

		cCodPad := PLSPCONGR("TIPOTABELA",cGuia+"\OUTRASDESPESAS",aMatM,nil,.T.,.F.,nil,cCodPeg)
		cSlvPad := cCodPad
		cDescric := PLSPCONGR("DESCRICAO",cGuia+"\OUTRASDESPESAS",aMatM,nil,.T.,.F.,nil,cCodPeg)
        cSlvDes := cDescric
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		cSlvPro := cCodPro
		If PLSPOSGLO(PLSINTPAD(),__aCdCri198[1],__aCdCri198[2],cLocalExec,"1",cTipoGrv)
			aRetTuss := PLSDPTUSS('E',cCodPad,cCodPro)
			If !Empty(aRetTuss[1])
					cCodPad := aRetTuss[1]
					cCodPro := aRetTuss[2]
					cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
			EndIf
		EndIf


		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Tipo de Despesa															 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cTpProc := AllTrim(Str( Val( PLSPCONGR("TIPODESPESA",cGuia+"\OUTRASDESPESAS\DESPESA",aMatM,nil,.T.,.F.,nil,cCodPeg) ) ))
		Do Case
			Case cTpProc == "1"
				cTpProc := "7" 	//Gases Medicinais
			Case cTpProc == "2"
				cTpProc := "2" 	//Medicamento
			Case cTpProc == "3"
				cTpProc := "1" 	//Material
			Case cTpProc == "4"
				cTpProc := "3" 	//Taxas
			Case cTpProc == "5"
				cTpProc := "4" 	//Diarias
			Case cTpProc == "6"
				cTpProc := "8" 	//Alugueis
		EndCase
                                                                              
		dDatRea := PLSAJUDAT( PLSPCONGR("DATAEXECUCAO",cGuia+"\OUTRASDESPESAS\DESPESA\SERVICOSEXECUTADOS",aMatM,nil,nil,nil,nil,cCodPeg) )

		
		cCodProxml:=cCodPro
		PLSXPAD(@cCodPad,@cCodPro,@cDescric,@cTpProc,cTipGui,cVersao,dDatRea)

		BR8->(DbSetOrder(1))
		If !BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) ) .and. cOrigem <> '2' //nao eh uma solicitacao
			cCodPad := GetNewPar("MV_PLCDPXM","01")
			cCodPro := GetNewPar("MV_PLPSPXM","99999994")
			cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		EndIf


		AaDd( aMatIte, {"CODPAD" , cCodPad } )
		AaDd( aMatIte, {"CODPRO" , cCodPro } )
		AaDd( aMatIte, {"DESPRO" , cDescric } )

		AaDd( aMatIte, {"SLVPAD" , cSlvPad } )
		AaDd( aMatIte, {"SLVPRO" , cSlvPro} )
		AaDd( aMatIte, {"SLVDES" , cSlvDes} )

		nQtd := Val( PLSPCONGR("QUANTIDADE",cGuia+"\OUTRASDESPESAS",aMatM,,.T.,.F.,nil,cCodPeg) )
		AaDd( aMatIte, {"QTD" , nQtd } )
		AaDd( aMatIte, {"QTDAUT" , nQtd } )

		AaDd( aMatIte, {"HORINI" , SubStr(PLSPCONGR("HORAINICIAL",cGuia+"\OUTRASDESPESAS",aMatM,nil,.T.,nil,nil,cCodPeg),1,5) } )
		AaDd( aMatIte, {"HORFIM" , SubStr(PLSPCONGR("HORAFINAL",cGuia+"\OUTRASDESPESAS",aMatM,,.T.,nil,nil,cCodPeg),1,5) } )
		AaDd( aMatIte, {"DATPRO" , PLSAJUDAT( PLSPCONGR("DATAREALIZACAO",cGuia+"\OUTRASDESPESAS\DESPESA",aMatM,,.T.,nil,nil,cCodPeg) ) } )

		//eu carrego todas as composicoes possiveis ou seja, vou pegar o que tiver no bd4 - nao mexer aqui - consultar daher
		aSlvTprec := aClone(aTpPRec)
		If Len(aTpPRec) == 0
			For nPos:=1 to Len (aMatBWT)
				AaDd( aTpPRec,{ aMatBWT[nPos,2],If(Empty(cConPrEx),cCodRP,cConPrEx),If(Empty(cNomRdEx),cNomRda,cNomRdEx),cCrmRda,cSlgRda,cEstRda,cNomPre,.T.,'','',PlRetUnp(aMatBWT[nPos,2]) } )
			Next
		Endif
		If Len(aTpPRec) > 0
			AaDd( aMatIte, {"ATPPAR" , aTpPRec } )
		Endif
		aTpPRec := aClone(aSlvTprec)
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se foi informado valor da despesa processada  		        	 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nPosVlrApr := aScan (aMatM,{ |x|x[1] == "CODIGO" .and. (alltrim(cSlvPro) == alltrim(x[2]) .or. alltrim(cCodProxml) == alltrim(x[2]) ) .And. "\OUTRASDESPESAS" $ x[3]})
		If nPosVlrApr <> 0
		   nPosVlrApr ++
		   nVlrApr1 := 0
           nVlrApr  := 0
		   While nPosVlrApr <= len(aMatM) .And. aMatM[nPosVlrApr][1] <> "CODIGO"
              //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	          //Ё Se achar a tag de valor, alimenta o array com o que foi apresentado nela dennis Ё
	          //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
              If aMatM [nPosVlrApr][1] == "VALORTOTAL"
         	     nVlrTot := Val( strtran( PLSPCONGR("VALORTOTAL",cGuia+"\OUTRASDESPESAS",aMatM,nil,.T.,.F.,nil,cCodPeg),',',"." ) )
                 nVlrApr1 := nVlrTot/nQtd
        		 AaDd( aMatIte, {"VLRAPR" , nVlrApr1 } )
        		 lAchouVlr := .T.
				 Exit
              EndIf

              If aMatM [nPosVlrApr][1] == "VALORUNITARIO"
          	     nVlrApr := Val( strtran( PLSPCONGR("VALORUNITARIO",cGuia+"\OUTRASDESPESAS",aMatM,nil,.T.,.F.,nil,cCodPeg),',',"." ) )
          	     //nVlrApr1 := nVlrTot/nQtd
        		 //AaDd( aMatIte, {"VLRAPR" , nVlrApr1 } )
        		 //lAchouVlr := .T.
                 //Exit
              EndIf
               nDifIt := nVlrApr - nVlrApr1
               AaDd( aDados, {"VLRDIF" , nDifIt } )
              nPosVlrApr ++
           EndDo
               nDifIt := nVlrApr - nVlrApr1
               AaDd( aMatIte, {"VLRDIF" , nDifIt } )
        EndIf
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se nao achou a tag de valorunitario alimenta o Array com o valor zerado	 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If !lAchouVlr
		   AaDd( aMatIte, {"VLRAPR" , 0 } )
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Marca no Array aMatM a Despesa utilizada                    			 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cCodPro := PLSPCONGR("CODIGO",cGuia+"\OUTRASDESPESAS",aMatM,nil,.T.,nil,nil,cCodPeg)
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])

		AaDd( aMatIte, {"TPPROC" , cTpProc } )
		AaDd(aItens,aMatIte)
	EndDo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё OPM Solicitadas															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While !Empty( ( cCodPro := PLSPCONGR("CODIGO",cGuia+"\OPMSSOLICITADAS",aMatM,,.T.,nil,nil,cCodPeg) ) )
		aMatIte := {}
		AaDd( aMatIte, {"SEQMOV" , cCont } )
		cCont := soma1(cCont)

		cCodPad := PLSPCONGR("TIPOTABELA",cGuia+"\OPMSSOLICITADAS",aMatM,,.T.,.F.,nil,,cCodPeg)
		cSlvPad := cCodPad
		cDescric := PLSPCONGR("DESCRICAO",cGuia+"\OPMSSOLICITADAS",aMatM,,.T.,.F.,nil,cCodPeg)
		cSlvDes := cDescric
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
        cSlvPro := cCodPro                                            

		If PLSPOSGLO(PLSINTPAD(),__aCdCri198[1],__aCdCri198[2],cLocalExec,"1",cTipoGrv)
			aRetTuss := PLSDPTUSS('E',cCodPad,cCodPro)
			If !Empty(aRetTuss[1])
					cCodPad := aRetTuss[1]
					cCodPro := aRetTuss[2]
					cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
			EndIf
		EndIf

		PLSXPAD(@cCodPad,@cCodPro,@cDescric,,cTipGui,cVersao)

		BR8->(DbSetOrder(1))
		If !BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) ) .and. cOrigem <> '2' //nao eh uma solicitacao
			cCodPad := GetNewPar("MV_PLCDPXM","01")
			cCodPro := GetNewPar("MV_PLPSPXM","99999994")
			cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		EndIf

		AaDd( aMatIte, {"CODPAD" , cCodPad } )
		AaDd( aMatIte, {"CODPRO" , cCodPro } )
		AaDd( aMatIte, {"DESPRO" , cDescric } )

		AaDd( aMatIte, {"SLVPAD" , cSlvPad } )
		AaDd( aMatIte, {"SLVPRO" , cSlvPro} )
		AaDd( aMatIte, {"SLVDES" , cSlvDes} )

		nQtd := Val( PLSPCONGR("QUANTIDADESOLICITADA",cGuia+"\OPMSSOLICITADAS",aMatM,,.T.,.F.,nil,cCodPeg) )
		AaDd( aMatIte, {"QTD" , nQtd } )
		AaDd( aMatIte, {"QTDAUT" , nQtd } )
		nVlrApr := Val( strtran( PLSPCONGR("VALOR",cGuia+"\OPMSSOLICITADAS",aMatM,,.T.,.F.,nil,cCodPeg),',',"." ) )
		AaDd( aMatIte, {"VLRAPR" , nVlrApr } )
		AaDd(aItens,aMatIte)
	EndDo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё OPM Solicitada															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While !Empty( ( cCodPro := PLSPCONGR("CODIGO",cGuia+"\OPMSOLICITADA",aMatM,,.T.,nil,nil,cCodPeg) ) )
		aMatIte := {}
		AaDd( aMatIte, {"SEQMOV" , cCont } )
		cCont := soma1(cCont)

		cCodPad := PLSPCONGR("TIPOTABELA",cGuia+"\OPMSOLICITADA",aMatM,,.T.,.F.,nil,cCodPeg)
		cSlvPad := cCodPad
		cDescric := PLSPCONGR("DESCRICAO",cGuia+"\OPMSOLICITADA",aMatM,,.T.,.F.,nil,cCodPeg)
		cSlvDes := cDescric
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
        cSlvPro := cCodPro                                            
        
		If PLSPOSGLO(PLSINTPAD(),__aCdCri198[1],__aCdCri198[2],cLocalExec,"1",cTipoGrv)
			aRetTuss := PLSDPTUSS('E',cCodPad,cCodPro)
			If !Empty(aRetTuss[1])
					cCodPad := aRetTuss[1]
					cCodPro := aRetTuss[2]
					cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
			EndIf
		EndIf

		PLSXPAD(@cCodPad,@cCodPro,@cDescric,,cTipGui,cVersao)

		BR8->(DbSetOrder(1))
		If !BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) ) .and. cOrigem <> '2' //nao eh uma solicitacao
			cCodPad := GetNewPar("MV_PLCDPXM","01")
			cCodPro := GetNewPar("MV_PLPSPXM","99999994")
			cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		EndIf

		AaDd( aMatIte, {"CODPAD" , cCodPad } )
		AaDd( aMatIte, {"CODPRO" , cCodPro } )
		AaDd( aMatIte, {"DESPRO" , cDescric } )

		AaDd( aMatIte, {"SLVPAD" , cSlvPad } )
		AaDd( aMatIte, {"SLVPRO" , cSlvPro} )
		AaDd( aMatIte, {"SLVDES" , cSlvDes} )

		nQtd := Val( PLSPCONGR("QUANTIDADESOLICITADA",cGuia+"\OPMSOLICITADA",aMatM,,.T.,.F.,nil,cCodPeg) )
		AaDd( aMatIte, {"QTD" , nQtd } )
		AaDd( aMatIte, {"QTDAUT" , nQtd } )
		nVlrApr := Val( strtran( PLSPCONGR("VALOR",cGuia+"\OPMSOLICITADA",aMatM,,.T.,.F.,nil,cCodPeg),',',"." ) )
		AaDd( aMatIte, {"VLRAPR" , nVlrApr } )
		AaDd(aItens,aMatIte)
	EndDo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё OPM Utilizada Utilizadas												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While !Empty( ( cCodPro := PLSPCONGR("CODIGO",cGuia+Iif(cTipo=="2","\OPMUTILIZADA","\OPMUTILIZADAS"),aMatM,nil,.T.,nil,nil,cCodPeg) ) )
		aMatIte := {}
		AaDd( aMatIte, {"SEQMOV" , cCont } )
		cCont := soma1(cCont)

		cCodPad := PLSPCONGR("TIPOTABELA",cGuia+Iif(cTipo=="2","\OPMUTILIZADA","\OPMUTILIZADAS"),aMatM,,.T.,.F.,nil,cCodPeg)
		cSlvPad := cCodPad
		cDescric:= PLSPCONGR("DESCRICAO",cGuia+Iif(cTipo=="2","\OPMUTILIZADA","\OPMUTILIZADAS"),aMatM,,.T.,.F.,nil,cCodPeg)
		cSlvDes := cDescric
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		cSlvPro := cCodPro                                            
		dDatRea := PLSAJUDAT(Alltrim(PLSPCONGR("DATAEXECUCAO",cGuia+Iif(cTipo=="2","\OPMUTILIZADA","\OPMUTILIZADAS"),aMatM,nil,nil,nil,nil,cCodPeg)))
		
		If PLSPOSGLO(PLSINTPAD(),__aCdCri198[1],__aCdCri198[2],cLocalExec,"1",cTipoGrv)
			aRetTuss := PLSDPTUSS('E',cCodPad,cCodPro)
			If !Empty(aRetTuss[1])
					cCodPad := aRetTuss[1]
					cCodPro := aRetTuss[2]
					cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
			EndIf
		EndIf

		PLSXPAD(@cCodPad,@cCodPro,@cDescric,,cTipGui,cVersao,dDatRea)
		BR8->(DbSetOrder(1))
		If !BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) ) .and. cOrigem <> '2' //nao eh uma solicitacao
			cCodPad := GetNewPar("MV_PLCDPXM","01")
			cCodPro := GetNewPar("MV_PLPSPXM","99999994")
			cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		EndIf

		AaDd( aMatIte, {"CODPAD" , cCodPad } )
		AaDd( aMatIte, {"CODPRO" , cCodPro } )
		AaDd( aMatIte, {"DESPRO" , cDescric } )

		AaDd( aMatIte, {"SLVPAD" , cSlvPad } )
		AaDd( aMatIte, {"SLVPRO" , cSlvPro} )
		AaDd( aMatIte, {"SLVDES" , cSlvDes} )

		nQtd := Val( PLSPCONGR("QUANTIDADE",cGuia+Iif(cTipo=="2","\OPMUTILIZADA","\OPMUTILIZADAS"),aMatM,,.T.,.F.,nil,cCodPeg) )
		AaDd( aMatIte, {"QTD" , nQtd } )
		AaDd( aMatIte, {"QTDAUT" , nQtd } )
		nVlrApr := Val( strtran( PLSPCONGR("VALORUNITARIO",cGuia+Iif(cTipo=="2","\OPMUTILIZADA","\OPMUTILIZADAS"),aMatM,,.T.,.F.,nil,cCodPeg),',',"." ) )
		AaDd( aMatIte, {"VLRAPR" , nVlrApr } )

		//eu carrego todas as composicoes possiveis ou seja, vou pegar o que tiver no bd4 - nao mexer aqui - consultar daher
		aSlvTprec := aClone(aTpPRec)
		If Len(aTpPRec) == 0
			For nPos:=1 to Len (aMatBWT)
				AaDd( aTpPRec,{ aMatBWT[nPos,2],If(Empty(cConPrEx),cCodRP,cConPrEx),If(Empty(cNomRdEx),cNomRda,cNomRdEx),cCrmRda,cSlgRda,cEstRda,cNomPre,.T.,'','',PlRetUnp(aMatBWT[nPos,2]) } )
			Next
		Endif
		If Len(aTpPRec) > 0
			AaDd( aMatIte, {"ATPPAR" , aTpPRec } )
		Endif
		aTpRec := aClone(aSlvTpRec)

		AaDd(aItens,aMatIte)
	EndDo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Honorario																 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If lHonor
		While !Empty( ( cCodPro := PLSPCONGR("CODIGO",cGuia+"\PROCEDIMENTOSEXAMESREALIZADOS\PROCEDIMENTOREALIZADO",aMatM,,.T.,nil,nil,cCodPeg) ) )
			aMatIte := {}
			AaDd( aMatIte, {"SEQMOV" , cCont } )
			cCont := soma1(cCont)

			cCodPad := PLSPCONGR("TIPOTABELA",cGuia+"\PROCEDIMENTOSEXAMESREALIZADOS\PROCEDIMENTOREALIZADO",aMatM,,.T.,.F.,nil,cCodPeg)
			cSlvPad := cCodPad
			cDescric := PLSPCONGR("DESCRICAO",cGuia+"\PROCEDIMENTOSEXAMESREALIZADOS\PROCEDIMENTOREALIZADO",aMatM,,.T.,.F.,nil,cCodPeg)
			cSlvDes := cDescric
			cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
			cSlvPro := cCodPro                                            
			dDatRea := PLSAJUDAT(Alltrim(PLSPCONGR("DATAEXECUCAO",cGuia+"\PROCEDIMENTOSREALIZADOS",aMatM,nil,nil,nil,nil,cCodPeg)))
			
			If PLSPOSGLO(PLSINTPAD(),__aCdCri198[1],__aCdCri198[2],cLocalExec,"1",cTipoGrv)
				aRetTuss := PLSDPTUSS('E',cCodPad,cCodPro)
				If !Empty(aRetTuss[1])
					cCodPad := aRetTuss[1]
					cCodPro := aRetTuss[2]
					cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
				EndIf
			EndIf

			PLSXPAD(@cCodPad,@cCodPro,@cDescric,,cTipGui,cVersao,dDatRea)
			BR8->(DbSetOrder(1))
			If !BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) ) .and. cOrigem <> '2' //nao eh uma solicitacao
				cCodPad := GetNewPar("MV_PLCDPXM","01")
				cCodPro := GetNewPar("MV_PLPSPXM","99999994")
				cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
			EndIf

			AaDd( aMatIte, {"CODPAD" , cCodPad } )
			AaDd( aMatIte, {"CODPRO" , cCodPro } )
			AaDd( aMatIte, {"DESPRO" , cDescric } )

			AaDd( aMatIte, {"SLVPAD" , cSlvPad } )
			AaDd( aMatIte, {"SLVPRO" , cSlvPro} )
			AaDd( aMatIte, {"SLVDES" , cSlvDes} )

			nQtd := Val( PLSPCONGR("QUANTIDADEREALIZADA",cGuia+"\PROCEDIMENTOSEXAMESREALIZADOS\PROCEDIMENTOREALIZADO",aMatM,,.T.,.F.,nil,cCodPeg) )
			AaDd( aMatIte, {"QTD" , nQtd } )
			AaDd( aMatIte, {"QTDAUT" , nQtd } )

			cViaAces := PLSPCONGR("VIAACESSO",cGuia+"\PROCEDIMENTOSEXAMESREALIZADOS",aMatM,nil,.T.,.F.,nil,cCodPeg)
			If !Empty(cViaAces)
				cSql := " select R_E_C_N_O_ rec from "+RetSqlName("BGR")
				cSql += " where BGR_FILIAL = '"+xFilial('BGR')+"' "
				cSql += " and BGR_CODINT = '"+cOpeMov+"' "
				cSql += " and BGR_VIATIS = '"+cViaAces+"' "
				cSql += " and D_E_L_E_T_ = ' ' "
				PlsQuery(cSql,'trbBGR')
				If trbBGR->(!Eof()) .and. trbBGR->Rec > 0
					BGR->(DbGoTo(trbBGR->Rec))
					AaDd( aMatIte, {"PERVIA" , BGR->BGR_PERC } )
					AaDd( aMatIte, {"VIAACE" , BGR->BGR_CODVIA } )
				Endif
				trbBGR->(DbCloseArea())
			Endif
			//no honorario individual o cara manda a participacao la no cabecalho
			If Len(aTpPRec) > 0
				AaDd( aMatIte, {"ATPPAR" , aTpPRec } )
			Endif

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica se foi informado valor ao procedimento processado  			 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nPosVlrApr := aScan (aMatM,{ |x|x[1] == "*CODIGO" .and. alltrim(cSlvPro) == alltrim(x[2]) .And. cGuia+"\PROCEDIMENTOSEXAMESREALIZADOS\PROCEDIMENTOREALIZADO" $ x[3]})
			If nPosVlrApr <> 0
			  nPosVlrApr ++
		   	  nVlrApr1 := 0
           	  nVlrApr  := 0

			  While nPosVlrApr <= len(aMatM) .And. aMatM[nPosVlrApr][1] <> "CODIGO"
	             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		         //Ё Se achar a tag de valor, alimenta o array com o que foi apresentado nela dennis1Ё
		         //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
              If aMatM [nPosVlrApr][1] == "VALORTOTAL"
         	     nVlrTot := Val( strtran( PLSPCONGR("VALORTOTAL",cGuia+"\PROCEDIMENTOSEXAMESREALIZADOS\PROCEDIMENTOREALIZADO",aMatM,,.T.,.F.,nil,cCodPeg),',',"." ) )
                 nVlrApr1 := nVlrTot/nQtd
        		 AaDd( aMatIte, {"VLRAPR" , nVlrApr1 } )
        		 lAchouVlr := .T.
				 Exit
              EndIf

              If aMatM [nPosVlrApr][1] == "VALOR"
          	     nVlrApr := Val( strtran( PLSPCONGR("VALOR",cGuia+"\PROCEDIMENTOSEXAMESREALIZADOS\PROCEDIMENTOREALIZADO",aMatM,,.T.,.F.,nil,cCodPeg),',',"." ) )
          	     //nVlrApr1 := nVlrTot/nQtd
        		 //AaDd( aMatIte, {"VLRAPR" , nVlrApr1 } )
        		 //lAchouVlr := .T.
                 //Exit
              EndIf
               nDifIt := nVlrApr - nVlrApr1
               AaDd( aDados, {"VLRDIF" , nDifIt } )
              nPosVlrApr ++
           EndDo
               nDifIt := nVlrApr - nVlrApr1
               AaDd( aMatIte, {"VLRDIF" , nDifIt } )

	        EndIf
	        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Se nao achou a tag de valor alimenta o Array com o valor zerado			 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If !lAchouVlr
			   AaDd( aMatIte, {"VLRAPR" , 0 } )
			EndIf
			AaDd( aMatIte, {"HORINI" , SubStr(PLSPCONGR("HORAINICIO",cGuia+"\PROCEDIMENTOSEXAMESREALIZADOS\PROCEDIMENTOREALIZADO",aMatM,nil,.T.,nil,nil,cCodPeg),1,5) } )
			AaDd( aMatIte, {"HORFIM" , SubStr(PLSPCONGR("HORAFIM",cGuia+"\PROCEDIMENTOSEXAMESREALIZADOS\PROCEDIMENTOREALIZADO",aMatM,,.T.,nil,nil,cCodPeg),1,5) } )
			AaDd( aMatIte, {"DATPRO" , PLSAJUDAT( PLSPCONGR("DATA",cGuia+"\PROCEDIMENTOSEXAMESREALIZADOS\PROCEDIMENTOREALIZADO",aMatM,,.T.,nil,nil,cCodPeg) ) } )
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Participacao para os itens												 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

			AaDd(aItens,aMatIte)
		EndDo
	EndIf
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados do Retorno Aux													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AaDd(aRetAux,cTpCab)								//1
AaDd(aRetAux,cCCCab)								//2
AaDd(aRetAux,PLSRETDAD( aDados,"CODRDA",cCodRP ))  //3
AaDd(aRetAux,PLSRETDAD( aDados,"NOMRDA",cNomCont ))	//4
AaDd(aRetAux,PLSRETDAD( aDados,"TPCRDA","" ))  		//5
AaDd(aRetAux,PLSRETDAD( aDados,"CCRDA","" ))   		//6
AaDd(aRetAux,cMatric)                           	//7
AaDd(aRetAux,cNomeUsu)                          	//8
AaDd(aRetAux,cNumeLot)                          	//9
AaDd(aRetAux,cNumImp)                          		//10
AaDd(aRetAux,lHonor)                            	//11
AaDd(aRetAux,lResInt)                           	//12
AaDd(aRetAux,cNumeSeq)                          	//13
AaDd(aRetAux,PLSAJUDAT(cData))                  	//14
AaDd(aRetAux,cRdaOri)                           	//15
AaDd(aRetAux,"")                           	//16 CNES
AaDd(aRetAux,0)                           	//17 Valor Total da Guia
AaDd(aRetAux,"")                           	//18 RN
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё processa a guia															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lOk .And. lProcLog
    cNumLib := PLSRETDAD( aDados,"NUMLIB","" )
	If !Empty( cNumLib ) .And. PLSRETDAD( aDados,"ORIGEM","" ) == '1'
		PLSAJULIB(cNumLib,aItens)
	EndIf
	if !l974Xml
		If !lOnline
			If GetRpoRelease()=="R1.1"
		    	oSelf:incRegua1("RDA [" + AllTrim(cRdaOri) + "] Guia Prest. [" + cNumImp + "]")
		    Else
			    IncProc("Prestador [" + AllTrim(cRdaOri) + "] Guia Prest. [" + cNumImp + "]")
				ProcessMessage()
		    Endif
		EndIf
    endIf
	aRet := PLSXAUTP(aDados,aItens)

	//se estou importando um XML vou alimentar a nova tabela BXV com a chave da guia que acabei de criar
	If PlsAliasExi('BXV') .and. Funname() == "PLSA974" .and. nSeqGui > 0
		BXX->(dbSetOrder(6))//BXX_FILIAL + BXX_CODINT +  BXX_CODPEG
		If BXX->(msSeek(xFilial("BXX")+cOpeMov+cCodPeg))
			cSeqBXX   := padr(BXX->BXX_SEQUEN,tamsx3('BXV_CHVALI')[1])
		Endif

		cChvGuia := strtran(strtran(strtran(aRet[2],'-',''),space(2),''),space(1),'')
		cSeqGuia := strzero(nSeqGui,3)
		If !Empty(cSeqBXX)
			BXV->(DbSetOrder(1))
			If BXV->(MsSeek(xFilial("BXV")+"BXX"+cSeqBXX+cSeqGuia))
			     While !BXV->(Eof()) .and. BXV->(BXV_FILIAL+BXV_ALIAS+BXV_CHVALI+BXV_SEQGUI) == xFilial("BXV")+"BXX"+cSeqBXX+cSeqGuia

			        BXV->(Reclock("BXV",.F.))
			        BXV->BXV_CHVGUI := cChvGuia
			        BXV->(MsUnlock())

			      	BXV->(DbSkip())
			     Enddo
			Endif
		Endif
	Endif
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( { aRetAux,aRet } )
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSIVRDA  ЁAutor  Ё Alexander Santos            Ё Data Ё 25.06.08 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁVerifica a rda e inclui o solicitante								Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSIVRDA(cCodRP,nIdx,cES,aDados)
DEFAULT cES := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica a rda															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©дд©
//Ё Ponto de Entrada PLSCODRP para se verificar se o cCodRP foi passado errado  Ё
//Ё caso tenha sido passado errado o PE retorna a infomaГЦo desejada			   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддыдды
If Existblock("PLSCODRP")
	cCodRP := ExecBlock("PLSCODRP",.F.,.F.,{cCodRP,nIdx})
Endif
If !Empty(cCodRP)
	BAU->( DbSetOrder( nIdx ) ) //BAU_FILIAL + BAU_CPFCGC ou  BAU_CODIGO ou BAU_CODBB0
	If BAU->( MsSeek( xFilial("BAU")+cCodRP ) )

	    If aDados <> NIL
			AaDd( aDados, {"CODRDA",BAU->BAU_CODIGO } )
			AaDd( aDados, {"NOMRDA",AllTrim(BAU->BAU_NOME) } )
			AaDd( aDados, {"TPCRDA",AllTrim(BAU->BAU_TIPPE) } )
			AaDd( aDados, {"CCRDA",AllTrim(BAU->BAU_CPFCGC) } )
		EndIf

		If !Empty(cES) .and. !Empty(BAU->BAU_CODBB0)
			PLSIVPRO(BAU->BAU_CODBB0,"","","",1,cES,aDados)
			If !BAU->( Found() ) // esse item foi tratado para os casos de prestador pessoa fisica onde bau_codbb0 assim nЦo ocasionando a critica X24, item despocionando
	  			BAU->( MsSeek( xFilial("BAU")+cCodRP ) )
 			Endif
		EndIf

	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSIVPRO  ЁAutor  Ё Alexander Santos            Ё Data Ё 25.06.08 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁVerifica o profissional											Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSIVPRO(cCodProf,cSigla,cCrm,cUf,nIdx,cES,aDados,lInc,cCbos)
LOCAL cChave  := ""
LOCAL nOrdBAU := BAU->(IndexOrd())
LOCAL nRecBAU := BAU->(Recno())
DEFAULT cES   := ""
DEFAULT lInc  := .F.
DEFAULT cCbos := ''

cUf    := upper(padr(cUf,TamSX3("BB0_ESTADO")[1]))
cCrm   := upper(padr(cCrm,TamSX3("BB0_NUMCR")[1]))
cSigla := upper(padr(cSigla,TamSX3("BB0_CODSIG")[1]))

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Definindo a Chave														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nIdx == 4
	cChave := cUf+cCrm+cSigla
Else
	cChave := cCodProf
	If Empty(cChave) .and. !Empty(cUf) .and. !Empty(cCrm) .and. !Empty(cSigla)
		cChave := cUf+cCrm+cSigla
		nIdx   := 4
	Endif
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica o profissional													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(cChave)
	BB0->( DbSetOrder( nIdx ) ) //BB0_FILIAL + BB0_CODIGO ou BB0_CGC ou BB0_ESTADO + BB0_NUMCR + BB0_CODSIG + BB0_CODOPE
	If BB0->( MsSeek( xFilial("BB0")+cChave ) )
	    If cES == "S" .And. aDados <> NIL     //Solicitante
		   	AaDd( aDados, { "OPESOL" , BB0->BB0_CODOPE } )
			AaDd( aDados, { "CDPFSO" , BB0->BB0_CODIGO } )
			If PlsAliasExi("BQ1") .and. !Empty(cCbos)
				BAQ->(DbSetOrder(4))
				If BAQ->( MsSeek( xFilial("BAQ")+PlsIntPad()+cCbos ) )
					BQ1->(DbSetOrder(1))
					If BQ1->(MsSeek(xFilial("BQ1")+BB0->BB0_CODIGO+BAQ->BAQ_CODESP))
						AaDd( aDados, { "ESPSOL" , BAQ->BAQ_CODESP } )
		    		Endif
		    	Endif
		    Endif
		ElseIf cES == "E" .And. aDados <> NIL //Executante
			cCdPfEx1 := BB0->BB0_CODIGO
			xCdPfEx := PLSXPROFS(BB0->BB0_CODIGO,NIL,NIL,NIL)
			AaDd( aDados, { "CDOPEX" , BB0->BB0_CODOPE } )
			AaDd( aDados, { "CDPFEX" , Iif(!Empty(xCdPfEx) .And. ValType(xCdPfEx) != "L",xCdPfEx,cCdPfEx1) } )
			If PlsAliasExi("BQ1") .and. !Empty(cCbos)
				BAQ->(DbSetOrder(4))
				If BAQ->( MsSeek( xFilial("BAQ")+PlsIntPad()+cCbos ) )
					BQ1->(DbSetOrder(1))
					If BQ1->(MsSeek(xFilial("BQ1")+BB0->BB0_CODIGO+BAQ->BAQ_CODESP))
						AaDd( aDados, { "ESPEXE" , BAQ->BAQ_CODESP } )
					Endif
				Endif
			Endif
		EndIf
	EndIf
EndIf
BAU->(DbSetOrder(nOrdBAU))
BAU->(DbGoTo(nRecBAU))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSXPROF  ЁAutor  Ё Alexander Santos            Ё Data Ё 25.06.08 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁVerifica o profissional/Rda										Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSXPROF(cTipo,cCodRP,cNum,cNumImp,cOrigem,nIdx,cData,cHora,cES,aDados,aMatC)
DEFAULT cES    := ""
DEFAULT aDados := {}
DEFAULT aMatC  := {}

If !Empty(cCodRP)

	If !BAU->( Found() )

		If GetNewPar("MV_PCRDXML",'1') == '1'//se este parametro estiver ligado se ele nao acha a rda ele sempre pega a rda do cabecalho
			If Len(aMatC) <> 0
				cRet := AllTrim( PLSPCONGR("CPF,CNPJ,CODIGOPRESTADORNAOPERADORA","CABECALHO\ORIGEM\CODIGOPRESTADORNAOPERADORA",aMatC) )
				cRet := padr(cRet,TamSX3("BAU_CPFCGC")[1])
				nIdx 	:= 4
				If Empty(cRet)
					cRet := AllTrim( PLSPCONGR("cnpjPagador","CABECALHO\ORIGEM",aMatC) )
					cRet := padr(cRet,TamSX3("BAU_CPFCGC")[1])
					If Empty(cRet)
						cRet     := PLSPCONGR("CODIGOPRESTADORNAOPERADORA","CABECALHO\ORIGEM\CODIGOPRESTADORNAOPERADORA",aMatC)
						cRet     := padr(cRet,TamSX3("BAU_CPFCGC")[1])
						nIdx 	 := 1
					EndIf
				EndIf

				BAU->( DbSetOrder( nIdx ) ) //BAU_FILIAL + BAU_CPFCGC ou  BAU_CODIGO ou BAU_CODBB0
				BAU->( MsSeek( xFilial("BAU")+cRet ) )
			Endif
		Endif

		If ExistBlock("PLSXMLPROF") .and. !BAU->(Found())

		    If cTipo == "R"
		        If cES == "S"
		            cTipo := "S"
		        ElseIf cES == "E"
		            cTipo := "CE"
		        EndIf
		    EndIf

			cCodRP := ExecBlock( "PLSXMLPROF",.F.,.F.,{cTipo,cCodRP,cNum,cNumImp,cOrigem,nIdx,PLSAJUDAT(cData),cHora,aMatC} )

			PLSIVRDA(cCodRP,1,cES,aDados)

			If !BAU->( Found() )
				PLSIVRDA(GetNewPar("MV_PLSRDAG",'999999'),1,cES,aDados) //assumo RDA generica
			Endif

		Endif
	Endif
EndIf

Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao	 ЁPLSXPROFS  ЁAutor  Ё Totvs                        Ё Data Ё 10.12.14 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao ЁVerifica se BB0_CODIGO jА existe em uma outra RDA (BAU_CODIGO		Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSXPROFS(cCodBAU,aCrmXml,cCbosXml,aDados)

LOCAL   lRet			:= .F.
LOCAL	 lCrm			:= .F.
LOCAL   cCrmBAU			:= ""
LOCAL	 cCodBB0		:= ""
LOCAL	 cCdBauBb0		:= ""
LOCAL	 cCodSigla		:= ""
LOCAL	 cCodEstado		:= ""
LOCAL	 cCpfCgc		:= ""
LOCAL	 cNomeBB0		:= ""
LOCAL 	 nOrdBAU 		:= BAU->(IndexOrd())
LOCAL	 nRecBAU 		:= BAU->(Recno())
LOCAL	 nIndex			:= 0
LOCAL	 nI				:= 1
LOCAL	 cCrmBB0		:= ""
LOCAL 	 lAchou			:= .f.
DEFAULT aCrmXml			:= {}
DEFAULT cCodBAU			:= ""
DEFAULT cCbosXml		:= ""
DEFAULT aDados			:= {}

If !Empty(cCodBAU)
	BAU->( DbSetOrder(1) ) //BAU_FILIAL + BAU_CODIGO
	lAchou := BAU->( MsSeek( xFilial("BAU")+cCodBAU ) )
	//se naoa chou vou buscar tambem pelo CPF/cnpj
	If !lAchou
		BAU->( DbSetOrder(4) ) //BAU_FILIAL + BAU_CPFCGC
		lAchou := BAU->( MsSeek( xFilial("BAU")+cCodBAU ) )
	Endif
	
	If lAchou
		cCrmBAU 	:= BAU->BAU_CONREG
		cCdBauBb0	:= BAU->BAU_CODBB0
		//so faz sentido buscar por profissional se a rda for pessoa fisica
		If BAU->BAU_TIPPE == 'F'
			BB0->( DbSetOrder(1) ) //BB0_FILIAL + BB0_CODIGO
			If BB0->( MsSeek( xFilial("BB0")+cCodBAU ) )
				cCrmBB0	:= BB0->BB0_NUMCR
				cCodBB0	:= BB0->BB0_CODIGO
				cCodSigla	:= BB0->BB0_CODSIG
				cCodEstado	:= BB0->BB0_ESTADO
				cCpfCGC	:= BB0->BB0_CGC
				cNomeBB0	:= BB0->BB0_NOME
				If (cCrmBB0 != cCrmBAU) .And. (cCodBB0 != cCdBauBb0)
					lRet := .T. // Pq eh um BB0 com o mesmo codigo de uma outra RDA
					cCodRP := cCodBAU
					cCrm	:= cCrmBAU
					cSigla := cCodSigla
					cCodUf	:= cCodEstado
				Else
					BAU->( DbSetOrder(1) ) //BAU_FILIAL + BAU_CODIGO
					If BAU->( MsSeek( xFilial("BAU")+cCodBAU ) )
						lRet := .T.
					EndIf
				EndIf
			Else
				If BB0->(MsSeek(xFilial("BB0")+cCdBauBb0))
					cCodEstado	:= BB0->BB0_ESTADO
					cCrmBB0	:= BB0->BB0_NUMCR
					cCodSigla	:= BB0->BB0_CODSIG
	
					If ! Empty (aCrmXml) .And. cCrmBAU == cCrmBB0 .And. Len(aCrmXml) > 1
						For nI := 1 To Len(aCrmXml)
							nIndex := aScan(aCrmXml,{|x| alltrim(x[3]) == Alltrim(cCrmBB0)})
							lRet := .F.
							If (nIndex > 0)
								If cCrmBAU == cCrmBB0
								lRet := .T.
								EndIf
							EndIF
						Next
					Else
						lRet := .T.
					EndIf
	
				Else
					If ! Empty (aCrmXml)
						For nI := 1 To Len(aCrmXml)
							nIndex := aScan(aCrmXml,{|x| alltrim(x[3]) == Alltrim(cCrmBau)})
							lRet := .F.
							If (nIndex > 0)
								lRet := .T.
							EndIF
						Next
					Else
						lRet := .F.
					EndIf
				EndIf
			Endif
		Else
			lRet := .T.
		EndIf
	Else
		BAU->( DbSetOrder(5) ) //BB0_FILIAL + BAU_CODBB0
		If BAU->( MsSeek( xFilial("BAU")+cCodBAU ) )
			cCodBAU := BAU->BAU_CODIGO
			BB0->( DbSetOrder(1) ) //BB0_FILIAL + BB0_CODIGO
			If BB0->( MsSeek( xFilial("BB0")+cCodBAU ) )
				cCrmBB0	:= BB0->BB0_NUMCR
				cCodBB0	:= BB0->BB0_CODIGO
				cCodSigla	:= BB0->BB0_CODSIG
				cCodEstado	:= BB0->BB0_ESTADO
				cCpfCGC	:= BB0->BB0_CGC
				cNomeBB0	:= BB0->BB0_NOME
				If (cCrmBB0 != cCrmBAU) .And. (cCodBB0 != cCdBauBb0)
					lRet := .T.
					lCrm := .T.
					cCdPfEx := cCodBB0 // Tratamento para identificar o profissional de saЗde caso nЦo seja uma RDA
					cCrm	:= cCrmBB0
					cSigla := cCodSigla
					cCodUf	:= cCodEstado
				Else
					lRet := .T.
				EndIf
			Else
				lRet := .T.
			EndIf
		Else
			BB0->( DbSetOrder(1) ) //BB0_FILIAL + BB0_CODIGO
			If BB0->( MsSeek( xFilial("BB0")+cCodBAU ) )
				lRet := .T.
			Else
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf

If !lRet
	cCodRP := cCodBAU
	cCrm	:= cCrmBAU
	cSigla := cCodSigla
	cCodUf	:= cCodEstado
EndIf
BAU->(DbGoTo(nRecBAU))
BAU->(DbSetOrder(nOrdBAU))
Return (IIF(lCrm,cCdPfEx,lRet))
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSXSCU   ЁAutor  Ё Alexander Santos            Ё Data Ё 25.06.08 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁVerifica o crm													Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSXSCU(cCodProf,cSigla,cCrm,cUf,cES,aDados,cObsoleto,lInc,cNome,cCbos,cData,aMatM)
LOCAL aRetProf   := {}
LOCAL lCriou	 := .F.
LOCAL aRet	 	 := {.t.,{}}
DEFAULT cCodProf := ""
DEFAULT cObsoleto:= nil
DEFAULT lInc	 := .T.
DEFAULT cNome	 := ""
DEFAULT cCbos	 := ""
DEFAULT cData	 := ""
DEFAULT aMatM	 := {}

cCrm  	  := UPPER(padr(cCrm,TamSx3('BB0_NUMCR')[1]))   //atencao a alteracao que havia sido feita aqui causou efeito colateral na importacao xml.. nao voltar..
cSigla	  := UPPER(padr(cSigla,TamSx3('BB0_CODSIG')[1]))
cUf		  := UPPER(padr(cUf,TamSx3('BB0_ESTADO')[1]))
cCodOpe   := PlsIntPad()

If !Empty( AllTrim(cSigla)+AllTrim(cCrm)+AllTrim(cUf) ) .Or. !Empty(cCodProf)

	If GetNewPar("MV_PLINCSO",'1') == '1'
	
		BB0->( DbSetOrder(4) ) //BB0_FILIAL, BB0_ESTADO, BB0_NUMCR, BB0_CODSIG, BB0_CODOPE, R_E_C_N_O_, D_E_L_E_T_
		
		If !Empty(cUf) .and. !BB0->( MsSeek( xFilial("BB0")+cUf+cCrm+cSigla+cCodOpe ) )
			BB0->(RecLock("BB0",.T.))
			BB0->BB0_FILIAL	:= xFilial("BB0")
			BB0->BB0_ESTADO	:= Upper(cUf)
			BB0->BB0_UF		:= Upper(cUf)
			BB0->BB0_NUMCR	:= cCrm
			BB0->BB0_CODSIG	:= cSigla
			BB0->BB0_CODOPE	:= cCodOpe
			BB0->BB0_NOME	:= If(Empty(Upper(cNome)),"PROFISSIONAL GENERICO XML",Upper(cNome))
			BB0->BB0_VINC	:= '2'
			BB0->BB0_CODIGO	:= GetSx8Num("BB0","BB0_CODIGO")
			BB0->(MsUnlock())
			ConfirmSX8()
			lCriou := .T.
		EndIf

		//alem de criar o prestador eu tambem alimento a nova tabela BQ1 de especialidades dos profissionais de saude
		If (BB0->(Found()) .or. lCriou) .and. PLSALIASEXI('BQ1') .and. !Empty(cCbos)
			BQ1->(DbSetORder(1))
			BAQ->(DbSetOrder(4))
			
			If BAQ->( MsSeek( xFilial("BAQ")+cCodOpe+cCbos ) ) .AND. !BQ1->(MsSeek(xFilial('BQ1')+BB0->BB0_CODIGO+BAQ->BAQ_CODESP))
				BQ1->(Reclock("BQ1",.T.))
				BQ1->BQ1_FILIAL := xFilial("BQ1")
				BQ1->BQ1_CODINT := cCodOpe
				BQ1->BQ1_CODIGO := BB0->BB0_CODIGO
				BQ1->BQ1_CODESP := BAQ->BAQ_CODESP
				BQ1->BQ1_DESCRI := BAQ->BAQ_DESCRI
				BQ1->(MsUnlock())
			Endif
		Endif

		PLSIVPRO("",cSigla,cCrm,cUf,4,cES,aDados,nil,cCbos)
	Else

		BB0->( DbSetOrder(4) )
		BAU->( DbSetOrder(5) )
		BBF->( DbSetOrder(1) )
		BAQ->( DbSetOrder(4) )

		If !Empty(AllTrim(cCrm)) .And. BB0->(Eof())
			cSigla := PADR(cSigla,tamsx3("BB0_CODSIG")[1])
			cCrm   := PADR(cCrm,tamsx3("BB0_NUMCR")[1])
			cUF    := PADR(cUF,tamsx3("BB0_ESTADO")[1])
			
			BB0->(dbSeek(xFilial("BB0")+cUf+cCrm+cSigla))
		EndIf

		If !Empty(cCodProf) .And. BB0->(Eof())
			BB0->(dbSetOrder(1))//BB0_CODIGO
			If !BB0->(dbSeek(xFilial("BB0")+cCodProf))
				BB0->(dbSetOrder(3))//BB0_FILIAL+BB0_CGC
				BB0->(dbSeek(xFilial("BB0")+cCodProf))
			EndIf
		EndIf

		//se existe a nova tabela, se eu achei o profissional, esse profissional eh uma RDA esta especialidade estah no BBF ou ele nao eh uma RDA,
		//o prestador mandou no arquivo uma especialdade, esta especialidade esta no BAQ (Cadastro da RDA)
		//eu alimento a nova tabela BQ1
		if !BB0->( found() )
			BB0->( MsSeek( xFilial("BB0")+cUf+cCrm+cSigla+cCodOpe ) )
		endIf	

		If 	PLSALIASEXI('BQ1') .and. !Empty(cUf) .and. BB0->( found() ) .and. ;
			!Empty(cCbos) .and. BAQ->( MsSeek( xFilial("BAQ")+cCodOpe+cCbos ) ) .and.;
			!BQ1->(MsSeek(xFilial('BQ1')+BB0->BB0_CODIGO+BAQ->BAQ_CODESP)) .and.;
			((BAU->( MsSeek( xFilial("BB0")+BB0->BB0_CODIGO ) ) .and. pTemEspAtv(cCodOpe,cData))) .or. ;
			!BAU->( MsSeek( xFilial("BB0")+BB0->BB0_CODIGO ) )


			If ExistBlock("PLINCBQ1")
				ExecBlock( "PLINCBQ1",.F.,.F.,{cCodProf,cSigla,cCrm,cUf,cES,aDados,cObsoleto,lInc,cNome,cCbos} )
			Else
				BQ1->(dbSetOrder(1))
				If !BQ1->(msSeek(xFilial("BQ1")+BB0->BB0_CODIGO+BAQ->BAQ_CODESP)) .And. !BAQ->(Eof())
					BQ1->(Reclock("BQ1",.T.))
					BQ1->BQ1_FILIAL := xFilial("BQ1")
					BQ1->BQ1_CODINT := cCodOpe
					BQ1->BQ1_CODIGO := BB0->BB0_CODIGO
					BQ1->BQ1_CODESP := BAQ->BAQ_CODESP
					BQ1->BQ1_DESCRI := BAQ->BAQ_DESCRI
					BQ1->(MsUnlock())
				EndIf
			Endif
		Endif

	Endif

	If ExistBlock("PLSXMLSCU") .And. (!BB0->( Found() ) .and. !lCriou)

		aRetProf := ExecBlock( "PLSXMLSCU",.F.,.F.,{cSigla,cCrm,cUf,cCodProf,cEs,cNome,cCbos} )

		cSigla 	:= aRetProf[1]
		cCrm 	:= aRetProf[2]
		cUf 	:= aRetProf[3]

		If Len(aRetProf)>3
			cCbos 	:= aRetProf[4]
		Endif

		PLSIVPRO("",cSigla,cCrm,cUf,4,cES,aDados,nil,cCbos)

	EndIf
	
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return aRet
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSXPAD   ЁAutor  Ё Daher			              Ё Data Ё 25.06.08 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Verifica se tem especialidade ativa								Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
function pTemEspAtv(cCodOpe,cData)
LOCAL lRet := .F.
LOCAL cSql := ""
LOCAL dDatPro := cTod('')

If !Empty(cData)
	dDatPro := PLSAJUDAT(cData)
Endif
If BBF->( MsSeek(xFilial("BBF")+BAU->BAU_CODIGO+cCodOpe+BAQ->BAQ_CODESP) ) .and. (Empty(BBF->BBF_DATBLO) .or. (!Empty(BBF->BBF_DATBLO) .and. BBF->BBF_DATBLO <= dDatPro))
	cSql := " select R_E_C_N_O_ REC FROM "+RetSqlName("BAX")
	cSql += " where BAX_CODINT = '"+cCodOpe+"' "
	cSql += " and BAX_CODIGO   = '"+BAU->BAU_CODIGO+"' "
	cSql += " and BAX_CODESP   = '"+BAQ->BAQ_CODESP+"' "

	If !Empty(dDatPro)
		cSql += " and ((BAX_DATINC <= '"+dtos(dDatPro)+"' and BAX_DATBLO   = ' ') or ( BAX_DATINC <= '"+dtos(dDatPro)+"' and BAX_DATBLO > '"+dtos(dDatPro)+"'  ) )"
	Else
		cSql += " and BAX_DATBLO   = ' ' "
	Endif
	cSql += " and D_E_L_E_T_   = ' ' "
	PlsQuery(cSql,"ttrbBAX")
	If !ttrbBAX->(Eof())
		lRet := .T.
	Endif
	ttrbBAX->(DbCloseArea())
Endif

Return lRet

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSXPAD   ЁAutor  Ё Alexander Santos            Ё Data Ё 25.06.08 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Verifica o codpad e procedimento									Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSXPAD(cCodPad,cCodPro,cDescric,cTpProc,cTipGui,cVersao,dDatRea)
LOCAL aMatPad := {}
DEFAULT cTpProc := ""
DEFAULT cTipGui := '08'
DEFAULT cVersao := GetNewPar("MV_TISSVER","2.02.03")              
DEFAULT dDatRea := cTod("") 

IF Empty(cTpProc)
	BR8->(DbSetOrder(1))
	If BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) )
		cTpProc := BR8->BR8_TPPROC
	Endif
Endif

If ExistBlock("PLSXMLPAD")
	aMatPad := ExecBlock( "PLSXMLPAD",.F.,.F.,{cCodPad,cCodPro,cDescric,cTpProc,cTipGui,cVersao,dDatRea} )
	If ValType(aMatPad) == "A"
		cCodPad  := aMatPad[1]
		cCodPro  := padr(aMatPad[2],tamsx3("BR8_CODPSA")[1])
		cDescric := If(Len(aMatPad)>=3,aMatPad[3],cDescric)
	Else
		cCodPad := aMatPad
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSVE     ЁAutor  Ё Alexander Santos            Ё Data Ё 25.06.08 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁVerifica elegibilidade											Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSVE(cGuia,cNomeArq,cDatHor,aMatC,aMatM,lHasAr,lHasCo,cCodPeg)
LOCAL nIdx	   	:= 0
LOCAL cTpCab 	:= ""
LOCAL cCCCab 	:= ""
LOCAL cCodRda 	:= ""
LOCAL cNomRda 	:= ""
LOCAL cCodRP	:= ""
LOCAL cTpLograd	:= ""
LOCAL cLograd 	:= ""
LOCAL cNumero 	:= ""
LOCAL cCodUf   	:= ""
LOCAL cCep 		:= ""
LOCAL cMatric 	:= ""
LOCAL cNomeUsu	:= ""
LOCAL cNomePla	:= ""
LOCAL cValCar	:= ""
LOCAL cNumeroCns:= ""
LOCAL cIndBenf	:= ""
LOCAL cRegAns	:= ""
LOCAL cNumeSeq  := ""
LOCAL cHora 	:= ""
LOCAL dData 	:= SToD("")
LOCAL aRet		:= {}
LOCAL aRetAux	:= {}
LOCAL nIndUt	:=	0
LOCAL nInd2		:= 0
DEFAULT cCodPeg := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados da Solicitacao													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cNumeSeq := AllTrim(PLSPCONGR("SEQUENCIALTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,nil,nil,cCodPeg))
dData 	 := PLSAJUDAT(PLSPCONGR("DATAREGISTROTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,.F.,nil,cCodPeg))
cHora 	 := SubStr(PLSPCONGR("HORAREGISTROTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,nil,nil,cCodPeg),1,8)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados da Operadora														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRegAns  := PLSPCONGR("REGISTROANS","CABECALHO\DESTINO",aMatC,nil,nil,nil,nil,cCodPeg)
If !Empty(cRegAns)
	BA0->( DbSetOrder(5) ) //BA0_FILIAL+BA0_SUSEP
	If !BA0->( MsSeek( xFilial("BA0")+cRegAns ) )
		PLSLOGX(STR0106+cRegAns+STR0107,.F.) //"Operadora nЦo encontrada  -> ( "###" ) informaГЦo no  \CABECALHO\DESTINO "
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Local de Atendimento													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SIX->( DbSetOrder(1) )
If SIX->( MsSeek("BB85") )
   	cTpLograd	:= PLSPCONGR("TIPOLOGRADOURO",cGuia+"\DADOSPRESTADOR\ENDERECOCONTRATADO",aMatM,,.T.,.F.,nil,cCodPeg)
   	cTpLograd   += Space( TamSX3("BB8_TIPLOG")[1]-Len( AllTrim(cTpLograd) ) )

   	cLograd 	:= PLSPCONGR("LOGRADOURO",cGuia+"\DADOSPRESTADOR\ENDERECOCONTRATADO",aMatM,,.T.,.F.,nil,cCodPeg)
   	cNumero 	:= PLSPCONGR("NUMERO",cGuia+"\DADOSPRESTADOR\ENDERECOCONTRATADO",aMatM,,.T.,.F.,nil,cCodPeg)
   	cNumero   	+= Space( TamSX3("BB8_NR_END")[1]-Len( AllTrim(cNumero) ) )

   	cCodUf 		:= PLSPCONGR("CODIGOUF",cGuia+"\DADOSPRESTADOR\ENDERECOCONTRATADO",aMatM,,.T.,.F.,nil,cCodPeg)
   	cCodUf   	+= Space( TamSX3("BB8_EST")[1]-Len( AllTrim(cCodUf) ) )

   	cCep 		:= strtran(strtran(PLSPCONGR("CEP",cGuia+"\DADOSPRESTADOR\ENDERECOCONTRATADO",aMatM,nil,.T.,.F.,nil,cCodPeg),'-',''),'.','')
   	cCep   		+= Space( TamSX3("BB8_CEP")[1]-Len( AllTrim(cCep) ) )
//	BB8->( DbSetOrder(4) )
	If nInd2 == 0
		nIndUt := PLSBUIND("BB8","BB8_FILIAL + BB8_TIPLOG + BB8_CEP + BB8_NR_END + BB8_EST + BB8_CODIGO + BB8_CODINT") /// Busca da Ordem do indice pela descriГЦo
		nInd2  := nIndUt
	Endif
	BB8->( DbSetOrder(nInd2) )//BB8_FILIAL + BB8_TIPLOG + BB8_CEP + BB8_NR_END + BB8_EST + BB8_CODIGO + BB8_CODINT                                           //sempre procuro um local na rda que eu vou gerar a guia
	If BB8->( MsSeek( xFilial("BB8")+cTpLograd+cCep+cNumero+cCodUf ) )
		while  !BB8->(Eof()) .and. BB8->(BB8_FILIAL+BB8_TIPLOG+BB8_CEP+BB8_NR_END+BB8_EST) == ;
									xFilial("BB8")+cTpLograd+cCep+cNumero+cCodUf
			If Empty(BB8->BB8_DATBLO)
				exit
			Endif
			BB8->(DbSkip())
		enddo
	Endif
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё RDA Contratada															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCodRP := AllTrim( PLSPCONGR("CPF,CNPJ,CODIGOPRESTADORNAOPERADORA","\DADOSPRESTADOR\IDENTIFICACAO",aMatM,nil,.T.,nil,nil,cCodPeg) )
cCodRP := cCodRP+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCodRP) )
nIdx 	:= 4
If Empty(cCodRP)
	cCodRP := PLSPCONGR("CODIGOPRESTADORNAOPERADORA","\DADOSPRESTADOR\IDENTIFICACAO",aMatM,nil,.T.,nil,nil,cCodPeg)
	nIdx 	:= 1
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё RDA																		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSIVRDA(cCodRP,nIdx,,NIL)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ponto de entrada														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSXPROF("R",cCodRP,"2","","",nIdx,DToS(dData),cHora,,NIL,aMatC)
If BAU->( Found() )
    cCodRda := BAU->BAU_CODIGO
    cNomRda := AllTrim(BAU->BAU_NOME)
    cTpCab  := AllTrim(BAU->BAU_TIPPE)
    cCCCab  := AllTrim(BAU->BAU_CPFCGC)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pegando dados do beneficiario											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cMatric 	:= PLSPCONGR("NUMEROCARTEIRA",cGuia+"\DADOSBENEFICIARIO",aMatM,nil,nil,nil,nil,cCodPeg)
cNomeUsu	:= PLSPCONGR("NOMEBENEFICIARIO",cGuia+"\DADOSBENEFICIARIO",aMatM,nil,nil,nil,nil,cCodPeg)
cNomePla	:= PLSPCONGR("NOMEPLANO",cGuia+"\DADOSBENEFICIARIO",aMatM,nil,nil,nil,nil,cCodPeg)
cValCar		:= PLSPCONGR("VALIDADECARTEIRA",cGuia+"\DADOSBENEFICIARIO",aMatM,nil,nil,nil,nil,cCodPeg)
cNumeroCns	:= PLSPCONGR("NUMEROCNS",cGuia+"\DADOSBENEFICIARIO",aMatM,nil,nil,nil,nil,cCodPeg)
cIndBenf	:= PLSPCONGR("IDENTIFICADORBENEFICIARIO",cGuia+"\DADOSBENEFICIARIO",aMatM,nil,nil,nil,nil,cCodPeg)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados do Retorno Aux													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AaDd(aRetAux,cTpCab)	//1
AaDd(aRetAux,cCCCab)	//2
AaDd(aRetAux,cCodRda)	//3
AaDd(aRetAux,cNomRda)	//4
AaDd(aRetAux,cTpCab)	//5
AaDd(aRetAux,cCCCab)	//6
AaDd(aRetAux,cMatric)	//7
AaDd(aRetAux,cNomeUsu)	//8
AaDd(aRetAux,cNumeSeq)	//9
AaDd(aRetAux,"")		//10
AaDd(aRetAux,.F.)		//11
AaDd(aRetAux,.F.)		//12
AaDd(aRetAux,cNumeSeq)	//13
AaDd(aRetAux,dData)		//14
AaDd(aRetAux,cCodRda)	//15
AaDd(aRetAux,"")                           	//16 CNES
AaDd(aRetAux,0)                           	//17 Valor Total da Guia
AaDd(aRetAux,"")                           	//18 RN
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё processa a guia															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lOkXml
	aRet := PLSA090USR(cMatric,dData,cHora,"BE1",.F.,.T.,nil,nil,nil,nil,"","",.T.,cNomeUsu,CtoD(""),,.T.)
	aRet := { aRet[1],"","",aRet[2],{},{},0,"","",{} }
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( { aRetAux,aRet } )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPLSVEB    ЁAutor  Ё Alexander Santos            Ё Data Ё 25.06.08 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁVerifica elegibilidade                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSVEB(aDados)
Local dData 		:= PLSAJUDAT(PVLRTAGXML(aDados, "\CABECALHO\IDENTIFICACAOTRANSACAO\DATAREGISTROTRANSACAO"))
Local cHora 		:= SubStr(PVLRTAGXML(aDados, "\CABECALHO\IDENTIFICACAOTRANSACAO\HORAREGISTROTRANSACAO"),1,8)
Local cMatric 		:= PVLRTAGXML(aDados, "\VERIFICAELEGIBILIDADE\NUMEROCARTEIRA")
Local cNomeUsu 	:= PVLRTAGXML(aDados, "\VERIFICAELEGIBILIDADE\NOMEBENEFICIARIO")
Local cRegAns		:= PVLRTAGXML(aDados, "\CABECALHO\DESTINO\REGISTROANS")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados da Operadora														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(cRegAns)
	BA0->( DbSetOrder(5) ) //BA0_FILIAL+BA0_SUSEP
	If !BA0->( MsSeek( xFilial("BA0")+cRegAns ) )
		PLSLOGX(STR0106+cRegAns+STR0107,.F.,,,"5006") //"Operadora nЦo encontrada  -> ( "###" ) informaГЦo no  \CABECALHO\DESTINO "
	EndIf
EndIf

aRet := PLSA090USR(cMatric,dData,cHora,"BE1",.F.,.T.,nil,nil,nil,nil,"","",.T.,cNomeUsu,CtoD(""),,.T.)
aRet := { aRet[1],"","",aRet[2],{},{},0,"","",{} }

Return( { aRet } )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSCG     ЁAutor  Ё Alexander Santos            Ё Data Ё 25.06.08 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁCancela Guia														Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSCG(cGuia,cNomeArq,cDatHor,aMatC,aMatM,lHasAr,lHasCo,cCodPeg)
LOCAL nIdx	   	:= 0
LOCAL cTpCab 	:= ""
LOCAL cCCCab 	:= ""
LOCAL cCodRda 	:= ""
LOCAL cNomRda 	:= ""
LOCAL cCodRP	:= ""
LOCAL cTpLograd	:= ""
LOCAL cLograd 	:= ""
LOCAL cNumero 	:= ""
LOCAL cCodIbgeM	:= ""
LOCAL cCodUf   	:= ""
LOCAL cCep 		:= ""
LOCAL cMatric 	:= ""
LOCAL cNomeUsu	:= ""
LOCAL cRegAns	:= ""
LOCAL cNumeSeq  := ""
LOCAL cOpeMov	:= ""
LOCAL cNumAut 	:= ""
LOCAL cNumAutOp	:= ""
LOCAL cMsg		:= ""
LOCAL cRet		:= ""
LOCAL cHora 	:= ""
LOCAL cTipoGuia := ""
LOCAL dData 	:= SToD("")
LOCAL dDatPro 	:= Date()
LOCAL aRet		:= {}
LOCAL aRetAux	:= {}
LOCAL nIndUt	:=	0
LOCAL nInd3		:= 0
DEFAULT cCodPeg := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados da Solicitacao													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cNumeSeq := AllTrim(PLSPCONGR("SEQUENCIALTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,nil,nil,cCodPeg))
dData 	 := PLSAJUDAT(PLSPCONGR("DATAREGISTROTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,.F.,nil,cCodPeg))
cHora 	 := SubStr(PLSPCONGR("HORAREGISTROTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,nil,nil,cCodPeg),1,8)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Codigo da Operadora														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRegAns  := PLSPCONGR("REGISTROANS","CABECALHO\DESTINO",aMatC)
If !Empty(cRegAns)
	BA0->( DbSetOrder(5) ) //BA0_FILIAL+BA0_SUSEP
	If BA0->( MsSeek( xFilial("BA0")+cRegAns ) )
	    cOpeMov := BA0->(BA0_CODIDE+BA0_CODINT)
	Else
		PLSLOGX(STR0106+cRegAns+STR0107,.F.) //"Operadora nЦo encontrada  -> ( "###" ) informaГЦo no  \CABECALHO\DESTINO "
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Local de Atendimento													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SIX->( DbSetOrder(1) )
If SIX->( MsSeek("BB84") )
   	cTpLograd	:= PLSPCONGR("TIPOLOGRADOURO",cGuia+"\DADOSPRESTADOR\ENDERECOCONTRATADO",aMatM,nil,.T.,.F.,nil,cCodPeg)
   	cTpLograd   += Space( TamSX3("BB8_TIPLOG")[1]-Len( AllTrim(cTpLograd) ) )

   	cLograd 	:= PLSPCONGR("LOGRADOURO",cGuia+"\DADOSPRESTADOR\ENDERECOCONTRATADO",aMatM,nil,.T.,.F.,nil,cCodPeg)
   	cNumero 	:= PLSPCONGR("NUMERO",cGuia+"\DADOSPRESTADOR\ENDERECOCONTRATADO",aMatM,nil,.T.,.F.,nil,cCodPeg)
   	cNumero   	+= Space( TamSX3("BB8_NR_END")[1]-Len( AllTrim(cNumero) ) )

   	cCodIbgeM	:= PLSPCONGR("CODIGOIBGEMUNICIPIO",cGuia+"\DADOSPRESTADOR\ENDERECOCONTRATADO",aMatM,nil,.T.,.F.,nil,cCodPeg)

   	cCodUf 		:= PLSPCONGR("CODIGOUF",cGuia+"\DADOSPRESTADOR\ENDERECOCONTRATADO",aMatM,nil,.T.,.F.,nil,cCodPeg)
   	cCodUf   	+= Space( TamSX3("BB8_EST")[1]-Len( AllTrim(cCodUf) ) )

   	cCep 		:= strtran(strtran(PLSPCONGR("CEP",cGuia+"\DADOSPRESTADOR\ENDERECOCONTRATADO",aMatM,nil,.T.,.F.,nil,cCodPeg),'-',''),'.','')
   	cCep   		+= Space( TamSX3("BB8_CEP")[1]-Len( AllTrim(cCep) ) )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Procura o Local de Atendimento											 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//	BB8->( DbSetOrder(4) ) //BB8_FILIAL + BB8_TIPLOG + BB8_CEP + BB8_NR_END + BB8_EST
	If nInd3 == 0
		nIndUt := PLSBUIND("BB8","BB8_FILIAL + BB8_TIPLOG + BB8_CEP + BB8_NR_END + BB8_EST + BB8_CODIGO + BB8_CODINT") /// Busca da Ordem do indice pela descriГЦo
		nInd3  := nIndUt
	Endif
	BB8->( DbSetOrder(nInd3) )//BB8_FILIAL + BB8_TIPLOG + BB8_CEP + BB8_NR_END + BB8_EST + BB8_CODIGO + BB8_CODINT                                          //sempre procuro um local na rda que eu vou gerar a guia
	If BB8->( MsSeek( xFilial("BB8")+cTpLograd+cCep+cNumero+cCodUf ) )
		while  !BB8->(Eof()) .and. BB8->(BB8_FILIAL+BB8_TIPLOG+BB8_CEP+BB8_NR_END+BB8_EST) == ;
									xFilial("BB8")+cTpLograd+cCep+cNumero+cCodUf
			If Empty(BB8->BB8_DATBLO)
				AaDd( aDados, {"CODLOC" , BB8->BB8_CODLOC } )
				exit
			Endif
			BB8->(DbSkip())
		enddo
	ElseIf !Empty(AllTrim(cTpLograd+cCep+cNumero+cCodUf))
		PLSLOGX(STR0130+cTpLograd+"-"+cCep+"-"+cNumero+"-"+cCodUf+STR0003)//"Local de Atendimento nЦo encontrado com base no EndereГo do Prestador -> ( "###" ) "
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё RDA Contratada															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCodRP := AllTrim( PLSPCONGR("CPF,CNPJ,CODIGOPRESTADORNAOPERADORA","\DADOSPRESTADOR\IDENTIFICACAO",aMatM,nil,.T.,nil,nil,cCodPeg) )
cCodRP := cCodRP+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCodRP) )
nIdx 	:= 4
If Empty(cCodRP)
	cCodRP := PLSPCONGR("CODIGOPRESTADORNAOPERADORA","\DADOSPRESTADOR\IDENTIFICACAO",aMatM,nil,.T.,nil,nil,cCodPeg)
	nIdx 	:= 1
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё RDA																		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSIVRDA(cCodRP,nIdx,,NIL)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ponto de entrada														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSXPROF("R",cCodRP,"2","","",nIdx,DToS(dData),cHora,,NIL,aMatC)
If BAU->( Found() )
    cCodRda := BAU->BAU_CODIGO
    cNomRda := AllTrim(BAU->BAU_NOME)
    cTpCab  := AllTrim(BAU->BAU_TIPPE)
    cCCCab  := AllTrim(BAU->BAU_CPFCGC)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pegando dados da Guia													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cTipoGuia	:= PLSPCONGR("TIPOGUIA",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)
cTipoGuia   := Iif( cTipoGuia=="1","SolicitaГЦo",Iif( cTipoGuia=="2","Faturamento",Iif( cTipoGuia=="3","Re-apresentaГЦo","" ) ) )
cNumAutOp	:= PLSPCONGR("NUMEROGUIAOPERADORA",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)
cNumAut		:= PLSPCONGR("NUMEROGUIAPRESTADOR",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)

If !Empty(cNumAutOp)
	cNumAut := cNumAutOp
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Procura pelo numero do impresso o numero da liberacao					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ExistBlock("PLSTMLLIB")
	cNumAut := ExecBlock( "PLSTMLLIB",.F.,.F.,{ cNumAut,cOpeMov,cCodRda,"","","" } )
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona na Guia														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(cNumAut)
	BEA->( DbSetOrder(1) ) //BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT + DTOS(BEA_DATPRO) + BEA_HORPRO
	If !BEA->( MsSeek( xFilial("BEA")+cNumAut ) )
		cRet 	:= "3" 		//Guia inexistente
		cMsg 	:= STR0131 	//"Guia inexistente"
	Else
		dDatPro := BEA->BEA_DATPRO
	EndIf
Else
	PLSLOGX(STR0132+cNumAut+STR0003,.F.) //"Guia nЦo encontrada -> ( "###" ) "
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados do Retorno Aux													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AaDd(aRetAux,cTpCab)	//1
AaDd(aRetAux,cCCCab)	//2
AaDd(aRetAux,cCodRda)	//3
AaDd(aRetAux,cNomRda)	//4
AaDd(aRetAux,cTpCab)	//5
AaDd(aRetAux,cCCCab)	//6
AaDd(aRetAux,cMatric)	//7
AaDd(aRetAux,cNomeUsu)	//8
AaDd(aRetAux,cNumeSeq)	//9
AaDd(aRetAux,cNumAut)	//10
AaDd(aRetAux,.F.)		//11
AaDd(aRetAux,.F.)		//12
AaDd(aRetAux,cNumeSeq)	//13
AaDd(aRetAux,dDatPro)	//14
AaDd(aRetAux,cCodRda)	//15
AaDd(aRetAux,"")                           	//16 CNES
AaDd(aRetAux,0)                           	//17 Valor Total da Guia
AaDd(aRetAux,"")                           	//18 RN
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё processa a guia															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Empty(cMsg)
	If lOkXml
		cMsg := PLSA090CAN(.T.)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica o processamento do cancelamento								 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If Empty(cMsg)
			cRet := "1" //Cancelado com sucesso
			cMsg := STR0133 + " Guia de [ "+cTipoGuia+" ]" //"Cancelado com sucesso"
		Else
			cRet := "2" //NЦo cancelado
			cMsg := STR0134+cMsg+STR0089 + " Guia de [ "+cTipoGuia+" ]"  //"NЦo cancelado - [ "###" ]"
		EndIf
		AaDd( aRet,{cRet,cMsg,"","","","",""} )
		aRet := { Iif(cRet<>"1",.F.,.T.),cNumAut,"",aRet,{},{},0,"","",{} }
	EndIf
Else
	AaDd( aRet,{cRet,cMsg,"","","","",""} )
	aRet := { Iif(cRet<>"1",.F.,.T.),cNumAut,"",aRet,{},{},0,"","",{} }
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( { aRetAux,aRet } )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPLSCGB    ЁAutor  Ё Bruno Iserhardt             Ё Data Ё 29.10.13 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁCancela Guia                                                      Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSCGB(aDados)
LOCAL nI		:= 1
LOCAL cCodRP	:= ""
LOCAL nIdx		:= 4
LOCAL cCodRda	:= ""
LOCAL cOpeMov	:= ""
LOCAL cNumAut 	:= ""
LOCAL cMsg		:= ""
LOCAL cRet		:= ""
LOCAL cCodTpGuia := ""
LOCAL cTipoGuia := ""
LOCAL aRet		:= {}
LOCAL aRetAux	:= {}
LOCAL nCountTag := PLCOUNTTAG({"\NUMEROGUIAPRESTADOR"}, aDados)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё RDA Contratada															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCodRP := AllTrim( PVLRTAGXML(aDados, "\DADOSPRESTADOR\CPFCONTRATADO,\DADOSPRESTADOR\CNPJCONTRATADO"))
cCodRP := cCodRP+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCodRP) )
nIdx 	:= 4
If Empty(cCodRP)
	cCodRP := PVLRTAGXML(aDados, "\DADOSPRESTADOR\CODIGOPRESTADORNAOPERADORA")
	nIdx 	:= 1
EndIf

BAU->( DbSetOrder( nIdx ) ) //BAU_FILIAL + BAU_CPFCGC ou  BAU_CODIGO ou BAU_CODBB0
If BAU->( MsSeek( xFilial("BAU")+cCodRP ) )
    cCodRda := BAU->BAU_CODIGO
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Codigo da Operadora														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRegAns  := PVLRTAGXML(aDados, "\CABECALHO\DESTINO\REGISTROANS")
If !Empty(cRegAns)
	BA0->( DbSetOrder(5) ) //BA0_FILIAL+BA0_SUSEP
	If BA0->( MsSeek( xFilial("BA0")+cRegAns ) )
	    cOpeMov := BA0->(BA0_CODIDE+BA0_CODINT)
	Else
		PLSLOGX(STR0106+cRegAns+STR0107,.F.,,,"5006") //"Operadora nЦo encontrada  -> ( "###" ) informaГЦo no  \CABECALHO\DESTINO "
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pegando dados da Guia													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCodTpGuia	:= PVLRTAGXML(aDados, "\TIPOGUIA")
cTipoGuia   := Iif( cCodTpGuia=="1","SolicitaГЦo",Iif( cCodTpGuia=="2","Faturamento","" ) )

For nI := 1 To nCountTag
	cRet := ""
	cMsg := ""

	cNumAut := PVLRTAGXML(aDados, "NUMEROGUIAPRESTADOR", nI)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Procura pelo numero do impresso o numero da liberacao					 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If ExistBlock("PLSTMLLIB")
		cNumAut := ExecBlock( "PLSTMLLIB",.F.,.F.,{ cNumAut,cOpeMov,cCodRda,"","","" } )
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona na Guia														 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !Empty(cNumAut)
		BEA->( DbSetOrder(1) ) //BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT + DTOS(BEA_DATPRO) + BEA_HORPRO
		If !BEA->( MsSeek( xFilial("BEA")+cNumAut ) )
			cRet 	:= "3" 		//Guia inexistente
			cMsg 	:= STR0131 	//"Guia inexistente"
		EndIf
	Else
		PLSLOGX(STR0132+cNumAut+STR0003,.F.,,,"2906") //"Guia nЦo encontrada -> ( "###" ) "
	EndIf

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё processa a guia															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Empty(cMsg)
		If lOkXml
			cMsg := PLSA090CAN(.T.)
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica o processamento do cancelamento								 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If Empty(cMsg)
				cRet := "1" //Cancelado com sucesso
				cMsg := STR0133 + " Guia de [ "+cTipoGuia+" ]" //"Cancelado com sucesso"
			Else
				cRet := "2" //NЦo cancelado
				cMsg := STR0134+cMsg+STR0089 + " Guia de [ "+cTipoGuia+" ]"  //"NЦo cancelado - [ "###" ]"
			EndIf
			aRetAux := { {cRet,cMsg,"","","","",""} }
			aAdd(aRet, { Iif(cRet<>"1",.F.,.T.),cNumAut,cCodTpGuia,aRetAux,{},{},0,"","",{} } )
		EndIf
	Else
		aRetAux := { {cRet,cMsg,"","","","",""} }
		aAdd(aRet, { Iif(cRet<>"1",.F.,.T.),cNumAut,cCodTpGuia,aRetAux,{},{},0,"","",{} } )
	EndIf
Next

Return( aRet )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSSP     ЁAutor  Ё Alexander Santos            Ё Data Ё 25.06.08 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁSituacao do Protocolo												Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSSP(cGuia,cNomeArq,cDatHor,aMatC,aMatM,lHasAr,lHasCo,cCodPeg)
LOCAL nIdx	   	:= 0
LOCAL cHora 	:= ""
LOCAL cTpCab 	:= ""
LOCAL cCCCab 	:= ""
LOCAL cCodRda 	:= ""
LOCAL cNomRda 	:= ""
LOCAL cCodRP	:= ""
LOCAL cRegAns	:= ""
LOCAL cNumeSeq  := ""
LOCAL dData 	:= SToD("")
LOCAL dDataSol	:= SToD("")
LOCAL aRet		:= {}
LOCAL aRetAux	:= {}
LOCAL aMatGui	:= {}
DEFAULT cCodPeg := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados da Solicitacao													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cNumeSeq := AllTrim(PLSPCONGR("SEQUENCIALTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,nil,nil,cCodPeg))
dData 	 := PLSAJUDAT(PLSPCONGR("DATAREGISTROTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,.F.,nil,cCodPeg))
cHora 	 := SubStr(PLSPCONGR("HORAREGISTROTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,nil,nil,cCodPeg),1,8)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Codigo da Operadora														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRegAns  := PLSPCONGR("REGISTROANS","CABECALHO\DESTINO",aMatC,nil,nil,nil,nil,cCodPeg)
If !Empty(cRegAns)
	BA0->( DbSetOrder(5) ) //BA0_FILIAL+BA0_SUSEP
	If BA0->( MsSeek( xFilial("BA0")+cRegAns ) )
	    cOpeMov := BA0->(BA0_CODIDE+BA0_CODINT)
	Else
		PLSLOGX(STR0106+cRegAns+STR0107,.F.) //"Operadora nЦo encontrada  -> ( "###" ) informaГЦo no  \CABECALHO\DESTINO "
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё RDA contratada															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCodRP := AllTrim( PLSPCONGR("CPF,CNPJ,CODIGOPRESTADORNAOPERADORA","\DADOSPRESTADOR\IDENTIFICACAO",aMatM,nil,.T.,nil,nil,cCodPeg) )
cCodRP := cCodRP+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCodRP) )
nIdx 	:= 4
If Empty(cCodRP)
	cCodRP := PLSPCONGR("CODIGOPRESTADORNAOPERADORA","\DADOSPRESTADOR\IDENTIFICACAO",aMatM,nil,.T.,nil,nil,cCodPeg)
	nIdx 	:= 1
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё RDA																		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSIVRDA(cCodRP,nIdx,,NIL)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ponto de entrada														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSXPROF("R",cCodRP,"2","","",nIdx,DToS(dData),cHora,,NIL,aMatC)
If BAU->( Found() )
    cCodRda := BAU->BAU_CODIGO
    cNomRda := AllTrim(BAU->BAU_NOME)
    cTpCab  := AllTrim(BAU->BAU_TIPPE)
    cCCCab  := AllTrim(BAU->BAU_CPFCGC)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados da Solicitacao													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dDataSol := PLSAJUDAT(PLSPCONGR("DATASOLICITACAO","\SOLICITACAOSTATUSPROTOCOLO",aMatM,nil,nil,nil,nil,cCodPeg))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Numeros dos Protocolos													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lOkXml
	SIX->( DbSetOrder(1) )
	If SIX->( MsSeek("BEA16") )
		While !Empty( ( cNumPro := PLSPCONGR("NUMEROPROTOCOLO","\SOLICITACAOSTATUSPROTOCOLO",aMatM,nil,.T.,nil,nil,cCodPeg) ) )

			BEA->( DbSetOrder(16) ) //BEA_FILIAL + BEA_OPERDA + BEA_CODRDA + BEA_LOTGUI
			If BEA->( MsSeek( xFilial("BEA")+cOpeMov+cCodRda+cNumPro ) )

				While !BEA->( Eof() ) .And. AllTrim(BEA->(BEA_CODRDA+BEA_LOTGUI)) == AllTrim(cCodRda+cNumPro)

					lConSadt := IiF( Empty( AllTrim(BEA->(BEA_ANOINT+BEA_MESINT+BEA_NUMINT)) ),.T.,.F. )
					aRet 	 := MontaGUIA( BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT) , lConSadt)

					AaDd(aMatGui,{cNumPro,aRet})

				BEA->( DbSkip() )
				EndDo

			Else
				AaDd(aMatGui,{ cNumPro,{} })
				PLSLOGX("Lote nЦo encontrado -> ( "+cNumPro+" ) para este Prestador ( "+cCodRda+" ) ")
			EndIf

		EndDo
	Else
		PLSLOGX("NЦo existe o indice 16 na tabela BEA",.F.)
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados do Retorno Aux													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AaDd(aRetAux,cTpCab)	//1
AaDd(aRetAux,cCCCab)	//2
AaDd(aRetAux,cCodRda)  	//3
AaDd(aRetAux,cNomRda)  	//4
AaDd(aRetAux,cTpCab)  	//5
AaDd(aRetAux,cCCCab)   	//6
AaDd(aRetAux,"")        //7  //Matric
AaDd(aRetAux,"")        //8  //NomUsr
AaDd(aRetAux,"")        //9  //NumLote
AaDd(aRetAux,"")        //10 //NumGuia
AaDd(aRetAux,.F.)       //11
AaDd(aRetAux,.F.)       //12
AaDd(aRetAux,cNumeSeq)  //13
AaDd(aRetAux,dDataSol)  //14
AaDd(aRetAux,cCodRda)   //15
AaDd(aRetAux,"")                           	//16 CNES
AaDd(aRetAux,0)                           	//17 Valor Total da Guia
AaDd(aRetAux,"")                           	//18 RN
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( { aRetAux,aMatGui } )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPLSSPB    ЁAutor  Ё Bruno Iserhardt             Ё Data Ё 29.10.13 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁSituacao do Protocolo                                             Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSSPB(aDados)
LOCAL nIdx	   	:= 0
LOCAL cCodRda 	:= ""
LOCAL cCodRP	:= ""
LOCAL cRegAns	:= ""
LOCAL aRet		:= {}
LOCAL aMatGui	:= {}
LOCAL aValores	:= {}
LOCAL nI 		:= 1
LOCAL nCountTag := PLCOUNTTAG({"\NUMEROPROTOCOLO"}, aDados)
LOCAL cTpTrans	:= PVLRTAGXML(aDados, "TIPOTRANSACAO")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё RDA Contratada															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCodRP := AllTrim( PVLRTAGXML(aDados, "\DADOSPRESTADOR\CPFCONTRATADO,\DADOSPRESTADOR\CNPJCONTRATADO"))
cCodRP := cCodRP+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCodRP) )
nIdx 	:= 4
If Empty(cCodRP)
	cCodRP := PVLRTAGXML(aDados, "\DADOSPRESTADOR\CODIGOPRESTADORNAOPERADORA")
	nIdx 	:= 1
EndIf

BAU->( DbSetOrder( nIdx ) ) //BAU_FILIAL + BAU_CPFCGC ou  BAU_CODIGO ou BAU_CODBB0
If BAU->( MsSeek( xFilial("BAU")+cCodRP ) )
    cCodRda := BAU->BAU_CODIGO
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Codigo da Operadora														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRegAns  := PVLRTAGXML(aDados, "\CABECALHO\DESTINO\REGISTROANS")
If !Empty(cRegAns)
	BA0->( DbSetOrder(5) ) //BA0_FILIAL+BA0_SUSEP
	If BA0->( MsSeek( xFilial("BA0")+cRegAns ) )
	    cOpeMov := BA0->(BA0_CODIDE+BA0_CODINT)
	Else
		PLSLOGX(STR0106+cRegAns+STR0107,.F.,,,"5006") //"Operadora nЦo encontrada  -> ( "###" ) informaГЦo no  \CABECALHO\DESTINO "
	EndIf
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Numeros dos Protocolos													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lOkXml
	SIX->( DbSetOrder(1) )
	If SIX->( MsSeek("BEA16") )
		For nI := 1 To nCountTag
			cNumPro := PVLRTAGXML(aDados, "\NUMEROPROTOCOLO", nI)
			cNumPro := cNumPro+Space( TamSX3("BEA_LOTGUI")[1]-Len(cNumPro) )

			BEA->( DbSetOrder(16) ) //BEA_FILIAL + BEA_OPERDA + BEA_CODRDA + BEA_LOTGUI
			If BEA->( MsSeek( xFilial("BEA")+cOpeMov+cCodRda+cNumPro ) )

				While !BEA->( Eof() ) .And. AllTrim(BEA->(BEA_CODRDA+BEA_LOTGUI)) == AllTrim(cCodRda+cNumPro)

					lConSadt	:= IiF( Empty( AllTrim(BEA->(BEA_ANOINT+BEA_MESINT+BEA_NUMINT)) ),.T.,.F. )
					aMatGui		:= MontaGUIA( BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT) , lConSadt)

					If (cTpTrans == "SOLIC_STATUS_PROTOCOLO")
					    //             (cCodOpe,    cRdaDe,       cRdaAte,       cAno,          cMes,          cClaPre, cLocRda , cNFSSDe, cNFSSAte,cNmTitPg,cPEGDe, cPEGAte)
						aRetDad := PLSDACM(PlsIntPad(), BEA->BEA_CODRDA, BEA->BEA_CODRDA, BEA->BEA_ANOAUT, BEA->BEA_MESAUT, , , , ,,BEA->BEA_CODPEG, BEA->BEA_CODPEG, .T.)

						aValores := {}
						aAdd(aValores, aRetDad[29])//29 Valor Processado Guia 1
						aAdd(aValores, aRetDad[30])//30 Valor Liberado Guia 2
						aAdd(aValores, aRetDad[31])//31 Valor Glosa Guia 3
						aAdd(aValores, aRetDad[33])//33 Valor Processado Fatura 4
						aAdd(aValores, aRetDad[34])//34 Valor Liberado Fatura 5
						aAdd(aValores, aRetDad[35])//35 Valor Glosa Fatura 6
						aAdd(aValores, aRetDad[36])//36 Valor Processado Protocolo 7
						aAdd(aValores, aRetDad[37])//37 Valor Liberado Protocolo 8
						aAdd(aValores, aRetDad[38])//38 Valor Glosa Protocolo 9
					EndIf
					aAdd(aMatGui, aValores)

					aAdd(aRet, aMatGui)

				BEA->( DbSkip() )
				EndDo
			Else
				PLSLOGX("Lote nЦo encontrado -> ( "+cNumPro+" ) para este Prestador ( "+cCodRda+" ) ")
			EndIf
		Next
	Else
		PLSLOGX("NЦo existe o indice 16 na tabela BEA",.F.)
	EndIf
EndIf

Return( aRet )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSSA     ЁAutor  Ё Alexander Santos            Ё Data Ё 25.06.08 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁStatus Autorizacao												Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSSA(cGuia,cNomeArq,cDatHor,aMatC,aMatM,lHasAr,lHasCo,cCodPeg)
LOCAL nIdx	   	:= 0
LOCAL cRegAns	:= ""
LOCAL cNumeSeq  := ""
LOCAL cMatric   := ""
LOCAL cNumAut	:= ""
LOCAL cNGuiOri	:= ""
LOCAL cNomeUsu	:= ""
LOCAL dData 	:= SToD("")
LOCAL cHora 	:= ""
LOCAL cTpCab 	:= ""
LOCAL cCCCab 	:= ""
LOCAL cCodRda 	:= ""
LOCAL cNomRda 	:= ""
LOCAL cCodRP	:= ""
LOCAL dDatPro 	:= SToD("")
LOCAL aRet		:= {}
LOCAL aRetAux	:= {}
DEFAULT cCodPeg	:= ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro												   			 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados da Solicitacao													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cNumeSeq := AllTrim(PLSPCONGR("SEQUENCIALTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,nil,nil,cCodPeg))
dData 	 := PLSAJUDAT(PLSPCONGR("DATAREGISTROTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,.F.,nil,cCodPeg))
cHora 	 := SubStr(PLSPCONGR("HORAREGISTROTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,nil,nil,cCodPeg),1,8)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Codigo da Operadora														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRegAns  := PLSPCONGR("REGISTROANS","CABECALHO\DESTINO",aMatC,nil,nil,nil,nil,cCodPeg)
If !Empty(cRegAns)
	BA0->( DbSetOrder(5) ) //BA0_FILIAL+BA0_SUSEP
	If BA0->( MsSeek( xFilial("BA0")+cRegAns ) )
	    cOpeMov := BA0->(BA0_CODIDE+BA0_CODINT)
	Else
		PLSLOGX(STR0106+cRegAns+STR0107,.F.) //"Operadora nЦo encontrada  -> ( "###" ) informaГЦo no  \CABECALHO\DESTINO "
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados da Solicitacao													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cDataSol	:= PLSPCONGR("DATASOLICITASTATUS","\SOLICITASTATUSAUTORIZACAO",aMatM,nil,nil,nil,nil,cCodPeg)
cNumAut		:= PLSPCONGR("NUMEROGUIAPRESTADOR",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)
cNGuiOri	:= cNumAut
cNumAutOp	:= PLSPCONGR("NUMEROGUIAOPERADORA",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)
If !Empty(cNumAutOp)
	cNumAut := cNumAutOp
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Procura pelo numero do impresso o numero da liberacao					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ExistBlock("PLSTMLLIB")
	cNumAut := ExecBlock( "PLSTMLLIB",.F.,.F.,{ cNumAut,cOpeMov,"","","","" } )
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё RDA Contratado Solicitante												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCodRP := AllTrim( PLSPCONGR("CPF,CNPJ,CODIGOPRESTADORNAOPERADORA","\PROFISSIONALSOLICITANTE\IDENTIFICACAO",aMatM,nil,.T.,nil,nil,cCodPeg) )
cCodRP := cCodRP+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCodRP) )
nIdx 	:= 4
If Empty(cCodRP)
	cCodRP := PLSPCONGR("CODIGOPRESTADORNAOPERADORA","\PROFISSIONALSOLICITANTE\IDENTIFICACAO",aMatM,nil,.T.,nil,nil,cCodPeg)
	nIdx 	:= 1
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё RDA																		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSIVRDA(cCodRP,nIdx,,NIL)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ponto de entrada														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSXPROF("R",cCodRP,"2",cNumAut,"",nIdx,DToS(dData),cHora,,NIL,aMatC)
If BAU->( Found() )
    cCodRda := BAU->BAU_CODIGO
    cNomRda := AllTrim(BAU->BAU_NOME)
	cTpCab 	:= AllTrim(BAU->BAU_TIPPE)
    cCCCab  := AllTrim(BAU->BAU_CPFCGC)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Procura a Guia															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lOkXml
	If !Empty(cNumAut)
		BEA->( DbSetOrder(1) ) //BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT + DTOS(BEA_DATPRO) + BEA_HORPRO
		If BEA->( MsSeek( xFilial("BEA")+cNumAut ) )
			lConSadt := Iif( Empty( AllTrim(BEA->(BEA_ANOINT+BEA_MESINT+BEA_NUMINT)) ),.T.,.F. )
			aRet 	 := MontaGUIA(cNumAut,lConSadt)
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Se for atendimento de intercambio devolve a matricula antiga			 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If BEA->BEA_TIPUSR == "01"
				cMatric := BEA->BEA_MATANT
			Else
				cMatric := BEA->(BEA_OPEUSR+BEA_CODEMP+BEA_MATRIC+BEA_TIPREG+BEA_DIGITO)
			EndIf
			cNomeUsu := BEA->BEA_NOMUSR
			dDatPro  := BEA->BEA_DATPRO
		Else
			PLSLOGX(STR0132+cNumAut+STR0003) //"Guia nЦo encontrada -> ( "###" ) "
		EndIf
	Else
		PLSLOGX(STR0132+cNumAut+STR0003) //"Guia nЦo encontrada -> ( "###" ) "
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados do Retorno Aux													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AaDd(aRetAux,cTpCab)	//1
AaDd(aRetAux,cCCCab)	//2
AaDd(aRetAux,cCodRda)	//3
AaDd(aRetAux,cNomRda)	//4
AaDd(aRetAux,cTpCab)	//5
AaDd(aRetAux,cCCCab)	//6
AaDd(aRetAux,cMatric)	//7
AaDd(aRetAux,cNomeUsu)	//8
AaDd(aRetAux,cNumeSeq)	//9
AaDd(aRetAux,cNGuiOri)	//10
AaDd(aRetAux,.F.)		//11
AaDd(aRetAux,.F.)		//12
AaDd(aRetAux,cNumeSeq)	//13
AaDd(aRetAux,dDatPro)	//14
AaDd(aRetAux,cCodRda)	//15
AaDd(aRetAux,"")                           	//16 CNES
AaDd(aRetAux,0)                           	//17 Valor Total da Guia
AaDd(aRetAux,"")                           	//18 RN
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( { aRetAux,aRet } )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	   ЁPLSSAB    ЁAutor  Ё Bruno Iserhardt            Ё Data Ё 25.10.13 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁStatus Autorizacao												Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSSAB(aDados)
LOCAL cRegAns	:= ""
LOCAL cOpeMov	:= ""
LOCAL cNumAut	:= ""
LOCAL nI		:= 1
LOCAL nCountTag := PLCOUNTTAG({"\IDENTIFICACAOSOLICITACAO\NUMEROGUIAPRESTADOR"}, aDados)
LOCAL aRet		:= {}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados da Operadora														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRegAns		:= PVLRTAGXML(aDados, "\CABECALHO\DESTINO\REGISTROANS")
If !Empty(cRegAns)
	BA0->( DbSetOrder(5) ) //BA0_FILIAL+BA0_SUSEP
	If BA0->( MsSeek( xFilial("BA0")+cRegAns ) )
		cOpeMov := BA0->(BA0_CODIDE+BA0_CODINT)
	Else
		PLSLOGX(STR0106+cRegAns+STR0107,.F.,,,"5006") //"Operadora nЦo encontrada  -> ( "###" ) informaГЦo no  \CABECALHO\DESTINO "
	EndIf
EndIf

For nI := 1 To nCountTag
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Dados da Solicitacao													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cNumAut := PVLRTAGXML(aDados, "\IDENTIFICACAOSOLICITACAO\NUMEROGUIAPRESTADOR", nI)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Procura pelo numero do impresso o numero da liberacao					 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If ExistBlock("PLSTMLLIB")
		cNumAut := ExecBlock( "PLSTMLLIB",.F.,.F.,{ cNumAut,cOpeMov,"","","","" } )
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Procura a Guia															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !Empty(cNumAut)
		BEA->( DbSetOrder(1) ) //BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT + DTOS(BEA_DATPRO) + BEA_HORPRO
		If BEA->( MsSeek( xFilial("BEA")+cNumAut ) )
			lConSadt := Iif( Empty( AllTrim(BEA->(BEA_ANOINT+BEA_MESINT+BEA_NUMINT)) ),.T.,.F. )
			aAdd(aRet, MontaGUIA(cNumAut,lConSadt))
		Else
			PLSLOGX(STR0132+cNumAut+STR0003,,,,"2906") //"Guia nЦo encontrada -> ( "###" ) "
		EndIf
	Else
		PLSLOGX(STR0132+cNumAut+STR0003,,,,"2906") //"Guia nЦo encontrada -> ( "###" ) "
	EndIf
Next

Return( aRet )

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё MontaGUIA  Ё Autor Ё Alexander Santos     Ё Data Ё 28.04.2008 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Monta dados da guia procedimento e criticas					 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function MontaGUIA(cNumAut,lConSadt)
LOCAL cSql    		:= ""
LOCAL cAliasCOld	:= ""
LOCAL cCodGlo 		:= ""
LOCAL cDesGlo 		:= ""
LOCAL nI      		:= 0
LOCAL cOpeMov 		:= IiF( lConSadt ,"OPEMOV", "CODOPE" )
LOCAL cComp   		:= IiF( lConSadt ,"AUT", "INT" )
LOCAL aAlias  		:= IiF( lConSadt ,{"BE2"}, {"BEJ","BQV"} )
LOCAL aAliasC 		:= IiF( lConSadt ,{"BEG"}, {"BEL","BQZ"} )
LOCAL aRet    		:= {}
LOCAL aEventosAut	:= {}
LOCAL aEventosNeg	:= {}
LOCAL aCriticas 	:= {}
LOCAL aRetDad		:= ""
local nProcGui 	:= 0
LOCAL nLibGui  	:= 0
LOCAL nGloGui  	:= 0
LOCAL nProcFat 	:= 0
LOCAL nLibFat  	:= 0
LOCAL nGloFat  	:= 0
LOCAL nProcGer 	:= 0
LOCAL nLibGer  	:= 0
LOCAL nGloGer  	:= 0

BR8->( DbSetOrder(1) )//BR8_FILIAL + BR8_CODPAD + BR8_CODPSA + BR8_ANASIN
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pega os Procedimentos													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nI := 1 To Len(aAlias)

    cAlias  := aAlias[nI]
    cAliasC := aAliasC[nI]

    cSQL := "SELECT "+cAlias+"_SEQUEN,"+cAlias+"_CODPAD,"+cAlias+"_CODPRO,"+cAlias+"_QTDPRO,"+cAlias+"_QTDSOL,"+cAlias+"_STATUS FROM "+BE2->(RetSQLName(cAlias))+" WHERE "
    cSQL += cAlias+"_FILIAL = '"+xFilial(cAlias)+"' AND "
    cSQL += cAlias+"_"+cOpeMov+" = '"+Subs(cNumAut,1,4)+"' AND "
    cSQL += cAlias+"_ANO"+cComp+" = '"+Subs(cNumAut,5,4)+"' AND "
    cSQL += cAlias+"_MES"+cComp+" = '"+Subs(cNumAut,9,2)+"' AND "
    cSQL += cAlias+"_NUM"+cComp+" = '"+Subs(cNumAut,11,8)+"' AND "
    cSQL += "D_E_L_E_T_ = ' '"
    PLSQuery(cSQL,"TRBSQL")
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Set indice das Criticas													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	&( cAliasC+"->( DbSetOrder(1) )" )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Area																	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    While ! TRBSQL->( Eof() )
	    cSeqMov := &("TRBSQL->"+cAlias+"_SEQUEN")
	    cCodPad := &("TRBSQL->"+cAlias+"_CODPAD")
	    cCodPro := &("TRBSQL->"+cAlias+"_CODPRO")
	    nQtdAut := &("TRBSQL->"+cAlias+"_QTDPRO")
	    nQtdSol := &("TRBSQL->"+cAlias+"_QTDSOL")
	    lAutori := Iif(&("TRBSQL->"+cAlias+"_STATUS")=="1",.T.,.F.)
		BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) )
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Eventos Autorizados														 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    If lAutori
			AaDd(aEventosAut,{cSeqMov,cCodPad,cCodPro,nQtdSol,BR8->BR8_DESCRI,nQtdAut,"1"})
		Else
		    AaDd(aEventosNeg,{cSeqMov,cCodPad,cCodPro,nQtdSol,BR8->BR8_DESCRI,nQtdAut})
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Criticas																 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If &( cAliasC+"->( MsSeek( '"+xFilial(cAliasC)+cNumAut+"' ) )" )
				While ! &(cAliasC+"->(Eof())") .And.;
					 &(cAliasC+"->("+cAliasC+"_"+cOpeMov+"+"+cAliasC+"_ANO"+cComp+"+"+cAliasC+"_MES"+cComp+"+"+cAliasC+"_NUM"+cComp+")") == cNumAut
					cCodGlo := &( cAliasC+"->"+cAliasC+"_CODGLO" )
					If !Empty(cCodGlo)
						cDesGlo := &( cAliasC+"->"+cAliasC+"_DESGLO" )
						AaDd( aCriticas,{cSeqMov,cCodGlo,cDesGlo,cCodPad,cCodPro} )
					EndIf
				&(cAliasC+"->(DbSkip())")
				EndDo
			EndIf
		EndIf

      TRBSQL->( DbSkip() )
    Enddo
    TRBSQL->( DbCloseArea() )
Next

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorno																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aRet := {	Len(aEventosAut)>0,;	//1
			BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT),;   					//2
			BEA->BEA_SENHA,;       	//3
			aCriticas,;            	//4
			aEventosAut,;          	//5
			aEventosNeg,;          	//6
			0,;		               	//7
			"",;            		//8
			"",;          			//9
			{}}               		//10
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( aRet )
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSAJUDAT  Ё Autor Ё Alexander Santos     Ё Data Ё 28.04.2008 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Ajusta Data													 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSAJUDAT(cData)
dData := StrTran(cData,"-","")

If At('/',dData) == 0
	If !Empty( dData ) .And. Empty( StoD( dData ) )
	   	dData := CtoD(Left(dData,2)+"/"+SubStr(dData,3,2)+"/"+Right(dData,4))
	Else
		dData := StoD( dData )
	EndIf
Else
	dData := CtoD( dData )
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(dData)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSPEGCON  Ё Autor Ё Alexander Santos     Ё Data Ё 26.05.2007 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Pega o conteudo do campo da matriz							 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSPEGCON(cVar,aDad,cCodPeg)
LOCAL nPos
LOCAL lObrig := ( Right(cVar,3) <> "_OP" )
LOCAL lCampo := ( Left(cVar,3) == "CP_" )
LOCAL cVal 	 := ""
LOCAL bBlockXml   := nil
DEFAULT cCodPeg	:= ""


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁPesquisa na matriz e pega o valor									   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nPos := aScan( aDad,{|x|AllTrim(x[1]) == AllTrim(cVar) } )
If nPos > 0
   If Len( aDad[nPos] ) >= 2
	   cVal := aDad[nPos,2]
	   If Empty(cVal) .And. lCampo .And. lObrig
		   cVal := "NIL"
	   EndIf
   ElseIf lObrig
	   cVal := "NIL"
   EndIf
ElseIf lObrig
	cVal := "NIL"
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁFim da Rotina														   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return cVal
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSPCONGR  Ё Autor Ё Alexander Santos     Ё Data Ё 26.05.2007 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Pega o conteudo do campo da matriz e verifica origem			 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSPCONGR(cChave,cOrigem,aDad,cTp,lLimp,lAjus,lMat,cCodPeg,nLimitPes)
LOCAL nI
LOCAL nPos		:= 0
LOCAL nPosOld	:= 0
LOCAL cVal 		:= ""
LOCAL aMatPes 	:= {}
DEFAULT cTp		:= "C"
DEFAULT lLimp	:= .F.
DEFAULT lMat	:= .F.
DEFAULT lAjus	:= .T.
DEFAULT cCodPeg	:= ""
DEFAULT nLimitPes := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁImplementa o delimitador												   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If At(",",cChave) == 0
	cChave+=","
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁMonta matriz de pesquisa												   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aMatPes :=	PLSARRAY( cChave,"," )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁVerifica se a chave encontrada esta na origem correta				   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nI:=1 To Len(aMatPes[3])
    If ( nPos := aScan( aDad,{|x|AllTrim(x[1]) == AllTrim(aMatPes[3,nI]) .And. Iif( !Empty(cOrigem),AllTrim(cOrigem) $ AllTrim(x[3]),.T.) } ) ) > 0 .and. ;
       (nLimitPes == 0 .or. nPos < nLimitPes)
	   cVal := AllTrim(aDad[nPos,2])
	   If cTp == "E"
		  cVal := AllTrim(aDad[nPos,1])
	   EndIf
	   If lLimp
		  aDad[nPos,1] := "*"+aDad[nPos,1]
	   EndIf
       Exit
    EndIf
	If !Empty(cVal)
		Exit
	EndIf
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retira caracteres especiais												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lAjus
	cVal := PLSDELIM(cVal)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁFim da Rotina														   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( IiF(lMat,{cVal,nPos},cVal) )
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSDELIM  ЁAutor  Ё Alexander Santos            Ё Data Ё 31.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁRetira Caracteres especiais										Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSDELIM(cString,cDecimal)
LOCAL nI
LOCAL nTam
LOCAL cCar       := ""
LOCAL cCaracter  := "!@#$%╗&*()_+{}^~><:;/][|\.',-"
DEFAULT cDecimal := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁVerifica se foi informado com uma ou duas posicoes					   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(cDecimal)
	nPosV := Len(SubStr(cString,RAT(",",cString),Len(cString)))
	nPosP := Len(SubStr(cString,RAT(".",cString),Len(cString)))
	nTam := Iif(nPosP==nPosV,0,Iif(nPosP<nPosV, nPosP-1 , nPosV-1 ))
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRetira caracteres													   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nI:=1 To Len(cCaracter)
    cCar 	:= AllTrim( SubStr(cCaracter,nI,1) )
	cString := StrTran( cString,cCar,"" )
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁPara valores com decimais											   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(cDecimal)
	cString := Left(cString,Len(cString)-nTam) + cDecimal + Iif( Empty(Right(cString,nTam)),"00",Right(cString,nTam) )
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁFim da Rotina														   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(cString)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPLSPROCRESЁAutor  Ё Alexander Santos            Ё Data Ё 12.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁMonta xml de retorno                                              Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSPROCRES(aRetZ,cEncod,lFault,cCodErro,cDesErro,cObsErro,cFTmp,cRdaOri,cDirOnline,lOnL,aDados)
LOCAL nI,nY      	:= 0
LOCAL nCont		:= 0
LOCAL lCriCab 	 	:= .F.
LOCAL lCriDir	 	:= .T.
LOCAL lInc		 	:= .T.
LOCAL lFaultLoc  	:= .F.
LOCAL cTpCab   	:= ""
LOCAL cCCCab	 	:= ""
LOCAL cArqRet	 	:= ""
LOCAL cHash		:= ""
LOCAL cPlano	 	:= ""
LOCAL cRda	  	 	:= ""
LOCAL cNomeRda 	:= ""
LOCAL cMatric 	 	:= ""
LOCAL cNomeUsu	 	:= ""
LOCAL cNumeLot	 	:= ""
LOCAL cNumAut 	 	:= ""
LOCAL cNumGui 	 	:= ""
LOCAL cNumSen 		:= "" 
LOCAL cAteRN		:= ""
LOCAL aMatAut 	 	:= ""
LOCAL aMatNeg 	 	:= ""
LOCAL cStatus	 	:= ""
LOCAL cNumeAux	 	:= ""
LOCAL cVersao    	:= StrTran(TISVERS,"_",".")
LOCAL cTranRet	 	:= SubStr(aRetZ[2],1,At("=",aRetZ[2])-1)
LOCAL cTagRet	 	:= SubStr(aRetZ[2],At("=",aRetZ[2])+1)
LOCAL cOrigem	 	:= aRetZ[4]
LOCAL cTagOri	 	:= aRetZ[5]
LOCAL cData   	 	:= DtoS(Date())
LOCAL dDatPro 	 	:= SToD("")
LOCAL cTime   	 	:= Time()
LOCAL aMatCri	 	:= {}
LOCAL aMatAux    	:= {}
LOCAL aRet		 	:= {}
LOCAL aTrb		 	:= {}
LOCAL aValores		:= {}
LOCAL cNumeSeq 	:= aRetZ[3]
LOCAL cNomApl  	:= Iif(lVerTISS,aRetZ[6],"")
LOCAL cVerApl	 	:= Iif(lVerTISS,aRetZ[7],"")
LOCAL cFabApl	 	:= Iif(lVerTISS,aRetZ[8],"")
LOCAL cTipoGuia 	:= ""
Local cErro 		:= ""
Local cAviso 		:= ""          
Local cTipGui		:= '01'
Local nVlrUnit		:= 0
local nVlrProcLot	:= 0
local nVlrGlosLot	:= 0
local nVlrLibeLot	:= 0
Local cObs := ""
DEFAULT cEncod	:= "ISO-8859-1"
DEFAULT lFault   	:= .F.
DEFAULT cCodErro 	:= "9999"
DEFAULT cDesErro 	:= ""
DEFAULT cObsErro 	:= ""
DEFAULT cFTmp    	:= cFileTmp
DEFAULT cRdaOri  	:= PlsIntPad()
DEFAULT lOnL	  	:= lOnline
DEFAULT cDirOnline	:= cDirOnl

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Implementa mensagens informativas										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !lFault

	For nI:=1 To Len(aResultado)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Pega mensagens informativas												 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If aResultado[nI,2] == 2
		    If !Empty(aResultado[nI,1])
				cObsErro += AllTrim(aResultado[nI,1])+", "
			EndIf
			//seleciona sempre o primeiro codigo de erro que encontrar
			If !Empty(aResultado[nI,5]) .AND. Empty(cCodErro)
				cCodErro := aResultado[nI,5]
			EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Pega erro no processamento												 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		ElseIf aResultado[nI,2] == 4
		    If !Empty(aResultado[nI,1])
				cDesErro += AllTrim(aResultado[nI,1])+", "
			EndIf
			//seleciona sempre o primeiro codigo de erro que encontrar
			If !Empty(aResultado[nI,5]) .AND. Empty(cCodErro)
				cCodErro := aResultado[nI,5]
			EndIf
		EndIf
	Next

	cDesErro := AllTrim(SubStr(Left(cDesErro,Len(cDesErro)-2),1,500))
	cObsErro := AllTrim(SubStr(Left(cObsErro,Len(cObsErro)-2),1,240))
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se existe mensagem de erro												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !Empty(cDesErro)
		lFault := .T.
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Titulo do erro															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Empty(cDesErro) .And. !Empty(cObsErro)
		lFaultLoc:= .T.
		cDesErro := "Mensagem Informativa"
	ElseIf !Empty(cDesErro) .And. Empty(cObsErro)
		cObsErro := "Observacao nao informada"
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pega somente os dados													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aRet := aRetZ[1]
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Redefine Variaveis														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cNumeLot := cNumeSeq
cRda	 := cRdaOri
cFileTmp := cFTmp
lOnline  := lOnL
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se for on-line redefino as pastas										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lOnL .And. At(cDirOnline,cDirProce)==0
	cDirOnl		:= cDirOnline
	cDirCaiEn	:= StrTran(cDirCaiEn,cDirRaiz,cDirRaiz+cDirOnl)
	cDirCaiSa	:= StrTran(cDirCaiSa,cDirRaiz,cDirRaiz+cDirOnl)
	cDirProce	:= StrTran(cDirProce,cDirRaiz,cDirRaiz+cDirOnl)
	cDirNaPro  	:= StrTran(cDirNaPro,cDirRaiz,cDirRaiz+cDirOnl)
	cDirLog		:= StrTran(cDirLog,cDirRaiz,cDirRaiz+cDirOnl)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁDados que nao devem ser diferentes									   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !lFault
	If Len(aRet) > 0
		cTpCab   := AllTrim(aRet[1,1,1])
		cCCCab	 := AllTrim(aRet[1,1,2])
		cNumeLot := AllTrim(aRet[1,1,9])
		cNumeSeq := AllTrim(aRet[1,1,13])
		cRdaOri	 := AllTrim(aRet[1,1,15])
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁAjusta Data															   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cData := PLSXMLDTV(cData)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados da Operadora														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA0->( DbSetOrder(1) ) //BA0_FILIAL+BA0_CODIDE+BA0_CODINT
BA0->( MsSeek( xFilial("BA0")+PlsIntPad() ) )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Raiz Mais Cabecalho														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Cabecalho(cEncod,cTranRet,cNumeSeq,cData,cTime,lFault,lFaultLoc,cCodErro,cDesErro,cObsErro,AllTrim(BA0->BA0_SUSEP),cTpCab,cCCCab,cVersao,cOrigem,cTagOri)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados tag principal com base no conteudo ctagret						 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If (!lFault .AND. TISVERS < "3") .OR. (!lFaultLoc .AND. !lFault .AND. TISVERS >= "3")
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDados do corpo do xml												   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Do Case
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁDados do LOTEGUIAS													   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    	Case cTranRet == "PROTOCOLO_RECEBIMENTO"
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁProcessa guia por guia												   Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			For nI:=1 To Len(aRet)
				aMatCri	    := {}
				aMatAux     := {}
				aMatCri 	:= {}
				aMatAut 	:= {}
				aMatNeg 	:= {}

				cRda 	 	:= AllTrim(aRet[nI,1,3])
				cNomeRda 	:= AllTrim(aRet[nI,1,4])
				cTpPessoa	:= AllTrim(aRet[nI,1,5])
				cCPFCGC	 	:= AllTrim(aRet[nI,1,6])
				cMatric 	:= aRet[nI,1,7]
				cNomeUsu	:= aRet[nI,1,8]
				cNumGui  	:= aRet[nI,1,10]
				If Len(aRet[nI,1]) > 16
					cValTot 	:= Alltrim(Str(aRet[nI,1,17]))
				Else
					cValTot 	:= "0"
				EndIf
				If Len(aRet[nI,1]) > 17
					cAtenRN 	:= AllTrim(aRet[nI,1,18])
				Else
					cAtenRN 	:= "N"
				EndIf

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁMatriz de processamento												   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If Len(aRet[nI,2])>0
					cNumAut 	:= aRet[nI,2,2] 	//Numero da Autorizacao
					cNumSen 	:= aRet[nI,2,3] 	//Senha
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁMatric dados,itens e criticas										   Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					aMatCri 	:= aRet[nI,2,4] 	//Criticas
					aMatAut 	:= aRet[nI,2,5] 	//Autorizados
					aMatNeg 	:= aRet[nI,2,6] 	//Negados
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Ajusta criticas															 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					aMatAux := AjCriticas(aMatCri)
					aMatCri := aMatAux[1]
					lCriCab := aMatAux[2]
				Else
					lFault := .T.
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Se o retorno do processamento foi ok									 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If !lFault
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Inclui somente uma vez													 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If lInc
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Raiz da Resposta														 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						CorpoRaiz(cTranRet,cTagRet,.T.)
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Sub Raiz															     Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						PLSGRVXML( "A","protocoloRecebimento" )

						If TISVERS < "3"

							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Protocolo																 Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							PLSGRVXML( "AF","numeroProtocoloRecebimento",cNumeLot )
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё DadosOperadora															 Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							DadosOperadora("dadosOperadora")
						Else
							PLSGRVXML( "AF","registroANS",AllTrim(BA0->BA0_SUSEP) )
						EndIf
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё DadosPrestador															 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						DadosPrestador("dadosPrestador",cTpPessoa,cCPFCGC,cNomeRda,cRda)

						PLSGRVXML( "AF","numeroLote",cNumeLot )
						PLSGRVXML( "AF","dataEnvioLote",cData )
						If TISVERS < "3"
							PLSGRVXML( "A","mensagemDetalheProtocolo" )
							PLSGRVXML( "AF","numeroProtocolo",cNumeLot )
							PLSGRVXML( "A","guias" )
						Else
							PLSGRVXML( "A","detalheProtocolo" )
							PLSGRVXML( "AF","numeroProtocolo",cNumeLot )
							PLSGRVXML( "AF","valorTotalProtocolo",cValTot )
							PLSGRVXML( "A","dadosGuiasProtocolo" )
						EndIf
						lInc := .F.
					EndIf

					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Msg de Protocolo														 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					PLSGRVXML( "A","dadosGuia" + IIf(TISVERS >= "3", "s","" ))
					PLSGRVXML( "AF","numeroGuiaPrestador",cNumGui )
					If !Empty(cNumAut)
						PLSGRVXML( "AF","numeroGuiaOperadora",cNumAut )
					EndIf
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Beneficiario															 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					Beneficiario("dadosBeneficiario",cMatric,cNomeUsu, cAtenRN)
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Data realizacao															 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					PLSGRVXML( "AF","dataRealizacao",cData )

					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Opcional somente se tiver critica da nota								 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If lCriCab .AND. TISVERS >= "3"
					    For nY:=1 To Len(aMatCri)
					    	Glosa("glosaGuia",aMatCri[nY,2],aMatCri[nY,3])
						Next
					EndIf

					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Matriz de procedimentos													 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					PLSGRVXML( "A",IIf(TISVERS >= "3", "procedimentosRealizados","procedimentos" ) )
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Procedimentos Autorizados												 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						For nY:=1 To Len(aMatAut)
							PLSGRVXML( "A",IIf(TISVERS >= "3", "procedimentoRealizado","dadosProcedimento" ) )
								If TISVERS >= "3"
									PLSGRVXML( "AF","dataExecucao", cData )
								EndIf

								cSlvPad := If(Len(aMatAut[nY])>=10,aMatAut[nY][10],'')
								cSlvPro := If(Len(aMatAut[nY])>=10,aMatAut[nY][11],'')
								Procedimento("procedimento",aMatAut[nY,3],aMatAut[nY,2],nil,aMatAut[nY,5],cVersao,cSlvPad,cSlvPro)

								PLSGRVXML( "AF","quantidadeExecutada",AllTrim( Str( aMatAut[nY,6] ) ) )

								If TISVERS >= "3"
									nVlrUnit := P973VlrPro(cRda,aMatAut[nY,2],aMatAut[nY,3],cMatric)
									PLSGRVXML( "AF","valorUnitario", Str(nVlrUnit))
									PLSGRVXML( "AF","valorTotal", Str(nVlrUnit * aMatAut[nY,6]))
								EndIf
							PLSGRVXML( "F",IIf(TISVERS >= "3", "procedimentoRealizado","dadosProcedimento" ) )
						Next
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Matriz de procedimentos negados											 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						For nY:=1 To Len(aMatNeg)
							PLSGRVXML( "A",IIf(TISVERS >= "3", "procedimentoRealizado","dadosProcedimento" ) )
								If TISVERS >= "3"
									PLSGRVXML( "AF","dataExecucao", cData )
								EndIf
								cSlvPad := If(Len(aMatNeg[nY])>=10,aMatNeg[nY][10],'')
								cSlvPro := If(Len(aMatNeg[nY])>=10,aMatNeg[nY][11],'')
								Procedimento("procedimento",aMatNeg[nY,3],aMatNeg[nY,2],nil,aMatNeg[nY,5],cVersao,cSlvPad,cSlvPro)

								PLSGRVXML( "AF","quantidadeExecutada","0" )

								If TISVERS >= "3"
									PLSGRVXML( "AF","valorUnitario", "0")
									PLSGRVXML( "AF","valorTotal", "0")
								EndIf
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Se nao for critica de sistema											 Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								If !lCriCab
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Procura a critica correspondente										 Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									If ( nPos := aScan(aMatCri,{|x|x[1] == AllTrim(aMatNeg[nY,1]+aMatNeg[nY,3]) } ) ) > 0
										PLSGRVXML( "A",IIf(TISVERS >= "3", "glosasProcedimento","relacaoGlosa" ) )
										    While ( nPos := aScan(aMatCri,{|x|x[1] == AllTrim(aMatNeg[nY,1]+aMatNeg[nY,3]) } ) ) > 0
										    	aMatCri[nPos,1] := "*"+aMatCri[nPos,1]

										    	If TISVERS >= "3"
													PLSGRVXML( "A","motivoGlosa" )
													PLSGRVXML( "AF","codigoGlosa",aMatCri[nPos,2] )
													PLSGRVXML( "AF","descricaoGlosa",aMatCri[nPos,3] )
													PLSGRVXML( "F","motivoGlosa" )
										    	Else
										    		Glosa("tipoGlosa",aMatCri[nPos,2],aMatCri[nPos,3])
										    	EndIf
											EndDo
										If TISVERS >= "3"
											PLSGRVXML( "AF","valorGlosaProcedimento", "0")
										EndIf
										PLSGRVXML( "F",IIf(TISVERS >= "3", "glosasProcedimento","relacaoGlosa" ) )
									EndIf
							    EndIf
							PLSGRVXML( "F",IIf(TISVERS >= "3", "procedimentoRealizado","dadosProcedimento" ) )
						Next
					PLSGRVXML( "F",IIf(TISVERS >= "3", "procedimentosRealizados","procedimentos" ) )
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Opcional somente se tiver critica da nota								 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If lCriCab .AND. TISVERS < "3"
					    For nY:=1 To Len(aMatCri)
					    	Glosa("codigoGlosaGuia",aMatCri[nY,2],aMatCri[nY,3])
						Next
					EndIf
					PLSGRVXML( "F","dadosGuia" + IIf(TISVERS >= "3", "s","" ))
		  		EndIf
			Next
			If !lFault
				If !lInc
					PLSGRVXML( "F","guias" )
					PLSGRVXML( "F","mensagemDetalheProtocolo" )
					PLSGRVXML( "F","protocoloRecebimento" )
				EndIf
			EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁDados do Solicitacao de Servico e Status Autorizacao					   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    	Case cTranRet $ "RESPOSTA_SOLICITACAO,STATUS_AUTORIZACAO,AUTORIZACAOPROCEDIMENTO"
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁProcessa guia por guia												   Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			For nI:=1 To Len(aRet)
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁCarga dos Dados														   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aMatCri	    := {}
				aMatAux     := {}
				aMatCri 	:= {}
				aMatAut 	:= {}
				aMatNeg 	:= {}

				cRda 	 	:= AllTrim(aRet[nI,1,3])
				cNomeRda 	:= AllTrim(aRet[nI,1,4])
				cTpPessoa	:= AllTrim(aRet[nI,1,5])
				cCPFCGC	 	:= AllTrim(aRet[nI,1,6])
				If Len(aRet[nI,1]) >= 16
					cCNES	 	:= AllTrim(aRet[nI,1,16])
  				Else
  					cCNES	 	:= ''
  				Endif
				cMatric 	:= aRet[nI,1,7]
				cNomeUsu	:= aRet[nI,1,8]
				cNumGui  	:= aRet[nI,1,10]
				dDatPro		:= aRet[nI,1,14]     //Data Procedimento
				cAteRN 		:= "" 
				If Len(aRet[nI,1]) >= 18
					cAteRN 	:= AllTrim(aRet[nI,1,18])
				Endif
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁMatriz de processamento												   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If Len(aRet[nI,2])> 0
					cNumAut 	:= aRet[nI,2,2] 	//Numero da Autorizacao
					cNumSen 	:= aRet[nI,2,3] 	//Senha
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁMatric dados,itens e criticas										   Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					aMatCri 	:= aRet[nI,2,4] 	//Criticas
					aMatAut 	:= aRet[nI,2,5] 	//Autorizados
					aMatNeg 	:= aRet[nI,2,6] 	//Negados
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Ajusta criticas															 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					aMatAux := AjCriticas(aMatCri)
					aMatCri := aMatAux[1]
				Else
					lFault := .T.
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Se o retorno do processamento foi ok									 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If !lFault
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Inclui somente uma vez													 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If lInc
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Raiz da Resposta														 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						cTagAux := CorpoRaiz(cTranRet,cTagRet,.T.)
						lInc := .F.
                    EndIf
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁAutorizacao de Servico												   Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					PLSGRVXML( "A",cTagAux )
						If (TISVERS < "3")
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё IdentificacaoAutorizacao 												 Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				    	    IdentAutorizacao("identificacaoAutorizacao",DtoS(dDatPro),cNumGui,cNumAut)
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Beneficiario 															 Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							Beneficiario("beneficiario",cMatric,cNomeUsu)
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё DadosPrestador															 Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							DadosPrestador("prestadorAutorizado",cTpPessoa,cCPFCGC,cNomeRda,cRda)
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Informa a Senha da autorizacao											 Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							If !Empty(cNumSen)
								PLSGRVXML( "A","dadosAutorizacao" )
										PLSGRVXML( "AF","senhaAutorizacao",cNumSen )
								PLSGRVXML( "F","dadosAutorizacao" )
							EndIf
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Procedimentos													 		 Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							If Len(aMatAut)>0 .Or. Len(aMatNeg) > 0
								PLSGRVXML( "A","procedimentos" )
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Procedimentos Autorizados												 Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									For nY:=1 To Len(aMatAut)
										PLSGRVXML( "A","procedimento" )

											cSlvPad := If(Len(aMatAut[nY])>=10,aMatAut[nY][10],'')
											cSlvPro := If(Len(aMatAut[nY])>=10,aMatAut[nY][11],'')
											Procedimento("identificacaoProcedimentos",aMatAut[nY,3],aMatAut[nY,2],nil,aMatAut[nY,5],cVersao,cSlvPad,cSlvPro)

											PLSGRVXML( "AF","quantidadeSolicitada",AllTrim( Str( aMatAut[nY,4] ) ) )
											PLSGRVXML( "AF","quantidadeAutorizada",AllTrim( Str( aMatAut[nY,6] ) ) )
											PLSGRVXML( "AF","statusSolicitacaoProcedimento","1" )
											//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©дд©
											//Ё Ponto de Entrada PLSOBSXML para manipulaГЦo da TAG de ObservaГЦo do XML     Ё
											//Ё DENNIS - Chamado TPVCAE                                        			   Ё
											//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддыдды
											If Existblock("PLSOBSXML")
												cObs := ExecBlock("PLSOBSXML",.F.,.F.,{aRet})
											Endif

											If !Empty(cObs)
												PLSGRVXML( "AF","observacao",AllTrim(cObs) )
											Endif
										PLSGRVXML( "F","procedimento" )
									Next
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Matriz de procedimentos negados											 Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									For nY:=1 To Len(aMatNeg)

										PLSGRVXML( "A","procedimento" )

											cSlvPad := If(Len(aMatNeg[nY])>=10,aMatNeg[nY][10],'')
											cSlvPro := If(Len(aMatNeg[nY])>=10,aMatNeg[nY][11],'')
											Procedimento("identificacaoProcedimentos",aMatNeg[nY,3],aMatNeg[nY,2],nil,aMatNeg[nY,5],cVersao,cSlvPad,cSlvPro)

											PLSGRVXML( "AF","quantidadeSolicitada",AllTrim( Str( aMatNeg[nY,4] ) ) )
											PLSGRVXML( "AF","quantidadeAutorizada","0" )

										    If aScan(aMatCri,{|x|x[1] == AllTrim(aMatNeg[nY,1]+aMatNeg[nY,3]) .And. x[4] == .T. } ) > 0
												cStatus := "2"	//"Em anАlise"
											Else
												cStatus := "3"	//"Negado"
											EndIf

											PLSGRVXML( "AF","statusSolicitacaoProcedimento",cStatus )
											//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Procura a critica correspondente										 Ё
											//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
											If ( nPos := aScan(aMatCri,{|x|x[1] == AllTrim(aMatNeg[nY,1]+aMatNeg[nY,3]) } ) ) > 0
												PLSGRVXML( "A","glosas" )
												    While ( nPos := aScan(aMatCri,{|x|x[1] == AllTrim(aMatNeg[nY,1]+aMatNeg[nY,3]) } ) ) > 0
												    	aMatCri[nPos,1] := "*"+aMatCri[nPos,1]
														Glosa("motivoGlosa",aMatCri[nPos,2],aMatCri[nPos,3])
													EndDo
												PLSGRVXML( "F","glosas" )
										    EndIf
										PLSGRVXML( "F","procedimento" )
									Next
								PLSGRVXML( "F","procedimentos" )
							EndIf
						Else                 	
							If (nPO:= aScan(aDados,{|x| 'SP_SADT' $ alltrim(x[1]) })) > 0
								cTipGui := '02'
							Elseif (nPO:= aScan(aDados,{|x| 'INTERNACAO' $ alltrim(x[1]) })) > 0
								cTipGui := '03'
							Endif
							
							If cTipGui $ '02'
								PLSGRVXML( "A","autorizacaoServico" )
							ElseIF cTipGui $ '03'
								PLSGRVXML( "A","autorizacaoInternacao" )
							Endif
							
							If cTipGui $ '03'
								PLSGRVXML( "A","autorizacaoDosServicos" )
							Endif
									
							DadosAutorizacao("dadosAutorizacao", cNumGui, cNumAut, cNumSen)
                            
							If Empty(cAteRN)
	                            If (nPO:= aScan(aDados,{|x| alltrim(x[1]) == 'ATENDIMENTORN'})) > 0
									cAteRn := aDados[nPO][2]
								Else
									cAteRn := 'N'
								Endif
							Endif
							Beneficiario("dadosBeneficiario",cMatric,cNomeUsu,cAteRn)

							PLSGRVXML( "A","prestadorAutorizado" )
								DadosPrestador("dadosContratado",cTpPessoa,cCPFCGC,cNomeRda,cRda)
								PLSGRVXML( "AF","cnesContratado", If (Empty(cCNES), "9999999", cCNES))
							PLSGRVXML( "F","prestadorAutorizado" )

							If (Len(aMatNeg) > 0)
								If aScan(aMatCri,{|x| x[4] == .T. } ) > 0
									cStatus := "2"	//"Em anАlise"
								Else
									cStatus := "3"	//"Negado"
								EndIf

								PLSGRVXML( "AF","statusSolicitacao",cStatus )
							Else
								PLSGRVXML( "AF","statusSolicitacao","1" )
							EndIf

							If (Len(aMatNeg) > 0 .OR. Len(aMatAut)>0)
								
								PLSGRVXML( "A","servicosAutorizados" )
								If (Len(aMatNeg) > 0)
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Matriz de procedimentos negados											 Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									For nY:=1 To Len(aMatNeg)
										
										PLSGRVXML( "A","servicoAutorizado" )

											cSlvPad := If(Len(aMatNeg[nY])>=10,aMatNeg[nY][10],'')
											cSlvPro := If(Len(aMatNeg[nY])>=10,aMatNeg[nY][11],'')
											Procedimento("procedimento",aMatNeg[nY,3],aMatNeg[nY,2],nil,aMatNeg[nY,5],cVersao,cSlvPad,cSlvPro)

											PLSGRVXML( "AF","quantidadeSolicitada",AllTrim( Str( aMatNeg[nY,4] ) ) )
											PLSGRVXML( "AF","quantidadeAutorizada","0" )

											//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Procura a critica correspondente										 Ё
											//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
											PLSGRVXML( "A", "motivosNegativa")
											If ( nPos := aScan(aMatCri,{|x|x[1] == AllTrim(aMatNeg[nY,1]+aMatNeg[nY,3]) } ) ) > 0
											    While ( nPos := aScan(aMatCri,{|x|x[1] == AllTrim(aMatNeg[nY,1]+aMatNeg[nY,3]) } ) ) > 0
											    	aMatCri[nPos,1] := "*"+aMatCri[nPos,1]
													Glosa("motivoNegativa",aMatCri[nPos,2],aMatCri[nPos,3])
												EndDo
										    EndIf
										    PLSGRVXML( "F", "motivosNegativa")

										PLSGRVXML( "F","servicoAutorizado" )
									Next
									
								EndIf

								If (Len(aMatAut)>0)
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Procedimentos Autorizados												 Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									
									For nY:=1 To Len(aMatAut)
										PLSGRVXML( "A","servicoAutorizado" )


											cSlvPad := If(Len(aMatAut[nY])>=10,aMatAut[nY][10],'')
											cSlvPro := If(Len(aMatAut[nY])>=10,aMatAut[nY][11],'')
											Procedimento("procedimento",aMatAut[nY,3],aMatAut[nY,2],,aMatAut[nY,5],cVersao,cSlvPad,cSlvPro)

											PLSGRVXML( "AF","quantidadeSolicitada",AllTrim( Str( aMatAut[nY,4] ) ) )
											PLSGRVXML( "AF","quantidadeAutorizada",AllTrim( Str( aMatAut[nY,6] ) ) )

										PLSGRVXML( "F","servicoAutorizado" )
									Next             
									
								EndIf
								PLSGRVXML( "F","servicosAutorizados" )
							EndIf
							If cTipGui $ '03'
								PLSGRVXML( "F","autorizacaoDosServicos" )
							Endif
							
							If cTipGui $ '02'
								PLSGRVXML( "F","autorizacaoServico" )
							ElseIF cTipGui $ '03'
								PLSGRVXML( "F","autorizacaoInternacao" )
							Endif
							
							
						EndIf
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁAutorizacao de Servico												   Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					PLSGRVXML( "F",cTagAux )
				EndIf
			Next
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁDados do Solicitacao de Servico e Status Autorizacao					   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    	Case cTranRet $ "SITUACAO_PROTOCOLO"
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁProcessa guia por guia												   Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			For nI:=1 To Len(aRet)
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁCarga dos Dados														   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aMatCri	    := {}
				aMatAux     := {}
				aMatCri 	:= {}
				aMatAut 	:= {}
				aMatNeg 	:= {}

				cRda 	 	:= AllTrim(aRet[nI,1,3])
				cNomeRda 	:= AllTrim(aRet[nI,1,4])
				cTpPessoa	:= AllTrim(aRet[nI,1,5])
				cCPFCGC	 	:= AllTrim(aRet[nI,1,6])
				cNumGui  	:= aRet[nI,1,10]

				cMatric 	:= aRet[nI,1,7]
				cNomeUsu	:= aRet[nI,1,8]
				cNumeLot 	:= AllTrim(aRet[nI,1,9])
				cNumeSeq 	:= AllTrim(aRet[nI,1,13])
				dDatPro		:= aRet[nI,1,14]     //Data de envio do lote de guias de cobranГa para a operadora
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁMatriz de processamento												   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If Len(aRet[nI,2])>0
					cNumAut 	:= aRet[nI,2,2] 	//Numero da Autorizacao
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁMatric dados,itens e criticas										   Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					aMatCri 	:= aRet[nI,2,4] 	//Criticas
					aMatAut 	:= aRet[nI,2,5] 	//Autorizados
					aMatNeg 	:= aRet[nI,2,6] 	//Negados
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Ajusta criticas															 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					aMatAux := AjCriticas(aMatCri)
					aMatCri := aMatAux[1]
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Valores do Protocolo, Guia															 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					aValores := aRet[nI,2,11]
					//1 Valor Processado Guia
					//2 Valor Liberado Guia
					//3 Valor Glosa Guia
					//4 Valor Processado Fatura
					//5 Valor Liberado Fatura
					//6 Valor Glosa Fatura
					//7 Valor Processado Protocolo
					//8 Valor Liberado Protocolo
					//9 Valor Glosa Protocolo
				Else
					lFault := .T.
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Se o retorno do processamento foi ok									 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If !lFault
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Inclui somente uma vez													 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If lInc
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Raiz da Resposta														 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						CorpoRaiz(cTranRet,cTagRet,.T.)

						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё DadosOperadora															 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If (TISVERS < "3")
							DadosOperadora("identificacaoFontePagadora")
						Else
							PLSGRVXML( "A", cTagRet)
							PLSGRVXML( "AF","identificacaoOperadora",AllTrim(BA0->BA0_SUSEP) )
						EndIf
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё DadosPrestador															 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						DadosPrestador("dadosPrestador",cTpPessoa,cCPFCGC,cNomeRda,cRda)

						PLSGRVXML( "A","lote" )
						lInc := .F.
					EndIf
					If (TISVERS < "3")
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Detalhe do lote															 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If cNumeLot <> cNumeAux
							cNumeAux := cNumeLot
							PLSGRVXML( "A","detalheLote" )

							PLSGRVXML( "AF","numeroProtocolo",cNumeLot )
							PLSGRVXML( "AF","numeroLote",cNumeLot )
							cData := DtoS(dDatPro)
							cData := PLSXMLDTV(cData)
							PLSGRVXML( "AF","dataEnvioLote",cData )
							PLSGRVXML( "AF","status",Iif( Len(aMatAut)==0 .And. Len(aMatNeg)==0,"7",Iif(Len(aMatNeg)>0,"2","1") ) )

							PLSGRVXML( "A","guias")
						EndIf
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Todos as guias do lote												     Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If Len(aMatAut)>0 .Or. Len(aMatNeg)>0
							PLSGRVXML( "A","detalheguiaMedica")
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Identificacao guia														 Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								PLSGRVXML( "A","identificacaoGuia")
									PLSGRVXML( "AF","registroANS",AllTrim(BA0->BA0_SUSEP) )
									cData := DtoS(dDatPro)
									cData := PLSXMLDTV(cData)
									PLSGRVXML( "AF","dataEmissaoGuia", cData )
									PLSGRVXML( "AF","numeroGuiaPrestador",cNumGui )
									If !Empty(cNumAut)
										PLSGRVXML( "AF","numeroGuiaOperadora",cNumAut )
									EndIf
								PLSGRVXML( "F","identificacaoGuia")
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Procedimentos 															 Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								PLSGRVXML( "A","procedimentosAnalisados" )
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Procedimentos Autorizados												 Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									For nY:=1 To Len(aMatAut)
										PLSGRVXML( "A","procedimento" )

											cSlvPad := If(Len(aMatAut[nY])>=10,aMatAut[nY][10],'')
											cSlvPro := If(Len(aMatAut[nY])>=10,aMatAut[nY][11],'')

											Procedimento("identificacaoProcedimentos",aMatAut[nY,3],aMatAut[nY,2],nil,aMatAut[nY,5],cVersao,cSlvPad,cSlvPro)

											PLSGRVXML( "AF","quantidadeSolicitada",AllTrim( Str( aMatAut[nY,4] ) ) )
											PLSGRVXML( "AF","quantidadeAutorizada",AllTrim( Str( aMatAut[nY,6] ) ) )
											PLSGRVXML( "AF","statusSolicitacaoProcedimento","1" )
										PLSGRVXML( "F","procedimento" )
									Next
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Matriz de procedimentos negados											 Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									For nY:=1 To Len(aMatNeg)

										PLSGRVXML( "A","procedimento" )

											cSlvPad := If(Len(aMatNeg[nY])>=10,aMatNeg[nY][10],'')
											cSlvPro := If(Len(aMatNeg[nY])>=10,aMatNeg[nY][11],'')

											Procedimento("identificacaoProcedimentos",aMatNeg[nY,3],aMatNeg[nY,2],nil,aMatNeg[nY,5],cVersao,cSlvPad,cSlvPro)

											PLSGRVXML( "AF","quantidadeSolicitada",AllTrim( Str( aMatNeg[nY,4] ) ) )
											PLSGRVXML( "AF","quantidadeAutorizada", "0")

										    If aScan(aMatCri,{|x|x[1] == AllTrim(aMatNeg[nY,1]+aMatNeg[nY,3]) .And. x[4] == .T. } ) > 0
												cStatus := "2"	//"Em anАlise"
											Else
												cStatus := "3"	//"Negado"
											EndIf

											PLSGRVXML( "AF","statusSolicitacaoProcedimento",cStatus )
											//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Procura a critica correspondente										 Ё
											//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
											If ( nPos := aScan(aMatCri,{|x|x[1] == AllTrim(aMatNeg[nY,1]+aMatNeg[nY,3]) } ) ) > 0
												PLSGRVXML( "A","glosas" )
												    While ( nPos := aScan(aMatCri,{|x|x[1] == AllTrim(aMatNeg[nY,1]+aMatNeg[nY,3]) } ) ) > 0
												    	aMatCri[nPos,1] := "*"+aMatCri[nPos,1]
														Glosa("motivoGlosa",aMatCri[nPos,2],aMatCri[nPos,3])
													EndDo
												PLSGRVXML( "F","glosas" )
										    EndIf
										PLSGRVXML( "F","procedimento" )
									Next
								PLSGRVXML( "F","procedimentosAnalisados" )
							PLSGRVXML( "F","detalheguiaMedica")
						EndIf

						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//ЁFecha o lote															   Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If Len(aRet)>=(nI+1)
							 If AllTrim(aRet[nI+1,1,9]) <> cNumeAux
								PLSGRVXML( "F","guias")
								PLSGRVXML( "F","detalheLote" )
							 EndIf
						Else
							 PLSGRVXML( "F","guias")
							 PLSGRVXML( "F","detalheLote" )
						EndIf
					Else
						If cNumeLot <> cNumeAux
							cNumeAux := cNumeLot

							PLSGRVXML( "A", "detalheLote")

								PLSGRVXML( "AF","statusProtocolo",Iif( Len(aMatAut)==0 .And. Len(aMatNeg)==0,"7",Iif(Len(aMatNeg)>0,"2","1") ) )
								PLSGRVXML( "AF","numeroProtocolo",cNumeLot )
								PLSGRVXML( "AF","numeroLote",cNumeLot )

								cData := DtoS(dDatPro)
								cData := PLSXMLDTV(cData)
								PLSGRVXML( "AF","dataEnvioLote",cData )

								nVlrProcLot := 0
								nVlrGlosLot := 0
								nVlrLibeLot := 0
								For nY := 1 To Len(aRet)
									If cNumeLot == AllTrim(aRet[nY,1,9])
										nVlrProcLot	+= aRet[nY,2,11,1]
										nVlrGlosLot	+= aRet[nY,2,11,3]
										nVlrLibeLot += aRet[nY,2,11,2]
									EndIf
								Next

								ValorTotal("valorTotalLote",Str(nVlrProcLot),Str(nVlrGlosLot),Str(nVlrLibeLot))

								PLSGRVXML( "A", "guiasTISS")
						EndIf

						PLSGRVXML( "A", "guiasMedicas")
						PLSGRVXML( "A", "guias")

							PLSGRVXML( "AF","numeroGuiaPrestador",cNumGui )
							If !Empty(cNumAut)
								PLSGRVXML( "AF","numeroGuiaOperadora",cNumAut )
							EndIf
							Beneficiario("dadosBeneficiario",cMatric,cNomeUsu,"N")

							PLSGRVXML( "AF", "dataRealizacao", cData)
							ValorTotal("vlInformadoGuia",Str(aValores[1]),Str(aValores[3]),Str(aValores[2]))

							If Len(aMatAut)>0 .Or. Len(aMatNeg)>0
									PLSGRVXML( "A", "procedimentosRealizados")

									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Procedimentos Autorizados												 Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									For nY:=1 To Len(aMatAut)
										PLSGRVXML( "A","procedimentoRealizado" )

											PLSGRVXML( "AF","dataExecucao", "2013-01-01")

											cSlvPad := If(Len(aMatAut[nY])>=10,aMatAut[nY][10],'')
											cSlvPro := If(Len(aMatAut[nY])>=10,aMatAut[nY][11],'')

											Procedimento("procedimento",aMatAut[nY,3],aMatAut[nY,2],nil,aMatAut[nY,5],cVersao,cSlvPad,cSlvPro)

											PLSGRVXML( "AF","quantidadeExecutada",AllTrim( Str( aMatAut[nY,6] ) ) )

											nVlrUnit := P973VlrPro(cRda,aMatAut[nY,2],aMatAut[nY,3],cMatric)
											PLSGRVXML( "AF","valorUnitario", Str(nVlrUnit))
											PLSGRVXML( "AF","valorTotal", Str(nVlrUnit * aMatAut[nY,6]))
										PLSGRVXML( "F","procedimentoRealizado" )
									Next

									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Matriz de procedimentos negados											 Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									For nY:=1 To Len(aMatNeg)

										PLSGRVXML( "A","procedimentoRealizado" )

											PLSGRVXML( "AF","dataExecucao", )

											cSlvPad := If(Len(aMatAut[nY])>=10,aMatAut[nY][10],'')
											cSlvPro := If(Len(aMatAut[nY])>=10,aMatAut[nY][11],'')
											Procedimento("procedimento",aMatNeg[nY,3],aMatNeg[nY,2],nil,aMatAut[nY,5],cVersao,cSlvPad,cSlvPro)

											PLSGRVXML( "AF","quantidadeExecutada",AllTrim( Str( aMatNeg[nY,6] ) ) )

											nVlrUnit := P973VlrPro(cRda,aMatNeg[nY,2],aMatNeg[nY,3],cMatric)
											PLSGRVXML( "AF","valorUnitario", Str(nVlrUnit))
											PLSGRVXML( "AF","valorTotal", Str(nVlrUnit * aMatNeg[nY,6]))
											//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Procura a critica correspondente										 Ё
											//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
											If ( nPos := aScan(aMatCri,{|x|x[1] == AllTrim(aMatNeg[nY,1]+aMatNeg[nY,3]) } ) ) > 0
												PLSGRVXML( "A","glosasProcedimento" )
												    While ( nPos := aScan(aMatCri,{|x|x[1] == AllTrim(aMatNeg[nY,1]+aMatNeg[nY,3]) } ) ) > 0
												    	aMatCri[nPos,1] := "*"+aMatCri[nPos,1]
														Glosa("motivoGlosa",aMatCri[nPos,2],aMatCri[nPos,3])
													EndDo
													PLSGRVXML( "AF","valorGlosaProcedimento", )
												PLSGRVXML( "F","glosasProcedimento" )
										    EndIf
										PLSGRVXML( "F","procedimentoRealizado" )
									Next

									PLSGRVXML( "F", "procedimentosRealizados")
							EndIf

						PLSGRVXML( "F", "guias")
						PLSGRVXML( "F", "guiasMedicas")

						If Len(aRet)>=(nI+1)
							If AllTrim(aRet[nI+1,1,9]) <> cNumeAux
								PLSGRVXML( "F", "guiasTISS")
							EndIf
						Else

							PLSGRVXML( "F", "guiasTISS")
						EndIf
					EndIf
				EndIf
			Next
			If !lFault
				PLSGRVXML( "F","detalheLote")
				PLSGRVXML( "F","lote" )
				If (TISVERS >= "3")
					PLSGRVXML( "F", cTagRet)
				EndIf
			EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁDados do VERIFICA ELEGIBILIDADE										   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    	Case cTranRet == "SITUACAO_ELEGIBILIDADE"
			cMatric 	:= aRet[1,1,7]
			cNomeUsu	:= aRet[1,1,8]
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Raiz da Resposta														 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If !lFault
				CorpoRaiz(cTranRet,cTagRet,.T.)

				If (TISVERS < "3")
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё DadosOperadora 															 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					DadosOperadora("dadosOperadora")
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Beneficiario															 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					Beneficiario("dadosBeneficiario",cMatric,cNomeUsu)
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Resposta Solicitacao													 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					PLSGRVXML( "AF","respostaSolicitacao",Iif(aRet[1,2,1],"true","false"),,,,.F. )
				Else
					PLSGRVXML( "A", "reciboElegibilidade")
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё DadosOperadora 															       Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					PLSGRVXML( "AF","registroANS",AllTrim(BA0->BA0_SUSEP) )
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Beneficiario                                                             Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					PLSGRVXML( "AF","numeroCarteira",cMatric )
					PLSGRVXML( "AF","nomeBeneficiario",cNomeUsu )
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Resposta Solicitacao                                                     Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					PLSGRVXML( "AF","respostaSolicitacao",Iif(aRet[1,2,1],"S","N"),,,,.F. )
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Pega as criticas                                                         Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If !Empty(aRet[1,2,4])
				    aTrb := aRet[1,2,4]
					For nY := 1 To Len(aTrb)
					    If !Empty(aTrb[nY,1])
							AaDd( aMatAux,{StrZero(nY,3),aTrb[nY,1],aTrb[nY,2],"",StrZero(nY,3),""} )
						EndIf
					Next
					aMatAux := AjCriticas(aMatAux)
					aMatCri := aMatAux[1]
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Motivo da Negativa														 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If Len(aMatCri)>=1
					    If (TISVERS < "3")
					    	Glosa("motivoNegacao",aMatCri[1,2],aMatCri[1,3])
					    Else
					    	Glosa("motivosNegativa_motivoNegativa",aMatCri[1,2],aMatCri[1,3])
					    EndIf
					EndIf
				EndIf
 				If !(TISVERS < "3")
				PLSGRVXML( "F", "reciboElegibilidade")
				EndiF
			EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁDados do CANCELAMENTO_GUIA_RECIBO									   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    	Case cTranRet == "CANCELAMENTO_GUIA_RECIBO"
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁProcessa guia por guia												   Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			For nI:=1 To Len(aRet)
				aMatCri	:= {}
				dDatPro	:= aRet[nI,1,14]     //Data Procedimento
				cNumGui	:= aRet[nI,1,10]     //Numero guia prestador

				cRda 	 	:= AllTrim(aRet[nI,1,3])
				cNomeRda 	:= AllTrim(aRet[nI,1,4])
				cTpPessoa	:= AllTrim(aRet[nI,1,5])
				cCPFCGC	 	:= AllTrim(aRet[nI,1,6])
				cTipoGuia 	:= aRet[nI,2,3]

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁMatriz de processamento												   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If Len(aRet[nI,2])>0

					cNumAut := aRet[nI,2,2] 	//Numero da Autorizacao
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁMatric dados,itens e criticas										   Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					aMatCri := aRet[nI,2,4] 	//Criticas
				Else
					lFault := .T.
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Se o retorno do processamento foi ok									 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If !lFault
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Inclui somente uma vez													 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If lInc
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Raiz da Resposta														 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						CorpoRaiz(cTranRet,cTagRet,.T.)
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё DadosOperadora 															 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If (TISVERS < "3")
							DadosOperadora("operadora")
						Else
							PLSGRVXML( "A", cTagRet)
							PLSGRVXML( "AF","registroANS",AllTrim(BA0->BA0_SUSEP) )
							DadosPrestador("dadosPrestador",cTpPessoa,cCPFCGC,cNomeRda,cRda)
						EndIf
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё operadora FIM															 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						PLSGRVXML( "A","guiasCanceladas" )
						lInc := .F.
					EndIf
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Dados da guia															 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					PLSGRVXML( "A","dadosGuia" )
						If (TISVERS < "3")
					   		PLSGRVXML( "A","identificacaoFontePagadora" )
								PLSGRVXML( "AF","registroANS",AllTrim(BA0->BA0_SUSEP) )
							PLSGRVXML( "F","identificacaoFontePagadora" )
							cData := DtoS(dDatPro)
							cData := PLSXMLDTV(cData)
							PLSGRVXML( "AF","dataEmissaoGuia", cData )
							PLSGRVXML( "AF","numeroGuiaPrestador",cNumGui )
							If !Empty(cNumAut)
								PLSGRVXML( "AF","numeroGuiaOperadora",cNumAut )
							EndIf
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Status do cancelamento													 Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							PLSGRVXML( "AF","statusCancelamento",aMatCri[1,1] )
							PLSGRVXML( "AF","observacao",Left(AllTrim(aMatCri[1,2]),240) )
						Else
							PLSGRVXML( "AF","numeroGuiaPrestador",cNumGui )
							PLSGRVXML( "AF","tipoGuia", cTipoGuia)
							PLSGRVXML( "AF","statusCancelamento",aMatCri[1,1] )
						EndIf
					PLSGRVXML( "F","dadosGuia" )
				EndIf
			Next
			If !lFault
				PLSGRVXML( "F","guiasCanceladas" )
				PLSGRVXML( "F", cTagRet)
			EndIf
	EndCase
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fechamento da tag raiz do corpo											 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !lFault
		CorpoRaiz(cTranRet,cTagRet,.F.)
	EndIf
EndIf

If ((lFault .OR. lFaultLoc) .AND. TISVERS >= "3")
	CorpoRaiz(cTranRet,cTagRet,.T.)
		PLSGRVXML( "A", "mensagemErro")
			PLSGRVXML( "AF","codigoGlosa", cCodErro)
			PLSGRVXML( "AF","descricaoGlosa", cDesErro + " " + cObsErro)
		PLSGRVXML( "F", "mensagemErro")
	CorpoRaiz(cTranRet,cTagRet,.F.)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se a origem nao foi encontrada como rda pego o conteudo do arquivo		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cRdaOri == PlsIntPad() .And. !Empty(cOrigem)
	cRdaOri := cOrigem
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Epilogo																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cHash := Epilogo()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Para garantir que o lbuffer da logfil coloca o conteudo restante abuffer no arquivo
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
PlsLogFil("",cFileTmp,.F.,,.T.,cDirTemp,.F.)

//teste para verificar se o XML de retorno esta de acordo com o XSD
//If (!XmlFVldSch(cDirTemp+cFileTmp, "\TISS\SCHEMAS\TISSwebservicesV3_01_00.XSD", @cErro,@cAviso) .AND. !Empty(cErro))
//	cErro := cErro
//EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Renomeia arquivo														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If File(cDirTemp+cFileTmp)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁCria diretorio se nao existir										   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !ExistDir(cDirCaiSa+cRdaOri)
		If MakeDir(cDirCaiSa+cRdaOri) <> 0
			PLSLOGX(STR0002+cDirCaiSa+cRdaOri+STR0003) //"ImpossМvel criar diretorio ( "###" ) "
			If fREname(cDirTemp+cFileTmp , cDirLog+"XMLERROGRA.TXT" ) == -1
			   PLSLOGX(STR0135+cDirLog+"XMLERROGRA.TXT ) ") //"NЦo foi possМvel criar arquivo de errolog ( "
			EndIf
		    If File(cDirTemp+cFileTmp) .And. FErase(cDirTemp+cFileTmp) == -1
			   PLSLOGX(STR0136) //"NЦo foi possМvel deletar arquivo temporario XMLTMP"
		    EndIf
			lCriDir := .F.
		EndIf
	EndIf
	If lCriDir
		cArqRet := PLSMUDSIS( cRdaOri+"\"+StrZero(Val(cNumeLot),20)+"_"+cHash+".XML" )
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Para garantir que o arquivo ja esta fechado								 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		While fREname(cDirTemp+cFileTmp , cDirCaiSa+cArqRet ) == -1 .And. nCont<=10
			nCont++
		EndDo
		If nCont>10
		   PLSLOGX(STR0137+PLSMUDSIS( cDirCaiSa+cRdaOri+"\"+StrZero(Val(cNumeLot),20)+"_"+cHash ) + STR0003) //### //### //"NЦo foi possМvel criar arquivo ( "###" ) "
		EndIf

	    If File(cDirTemp+cFileTmp) .And. FErase(cDirTemp+cFileTmp) == -1
		   PLSLOGX(STR0136) //"NЦo foi possМvel deletar arquivo temporario XMLTMP"
	    EndIf
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Registra a transacao													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If SIX->( MsSeek("BSA2") )
	BSA->( DbSetOrder(2) )//BSA_FILIAL + BSA_CONTEU
	If !BSA->( MsSeek( xFilial("BSA") + AllTrim(cRdaOri) + StrZero( Val(cNumeLot),20 ) + StrZero( Val(cNumeSeq),12 ) ) )
		BSA->( RecLock("BSA",.T.) )
			BSA->BSA_FILIAL := xFilial("BSA")
			BSA->BSA_NUMSEQ := DToS( Date() ) + StrTran( Time(),":","" )
			BSA->BSA_IDENT  := "XML"
			BSA->BSA_VARIAV := ""
			BSA->BSA_CONTEU := AllTrim(cRdaOri) + StrZero( Val(cNumeLot),20 ) + StrZero( Val(cNumeSeq),12 )
			If lVerTISS .And. BSA->( FieldPos("BSA_NOMAPL") ) > 0 .And. BSA->( FieldPos("BSA_VERAPL") ) > 0 .And. BSA->( FieldPos("BSA_FABAPL") ) > 0
			  	BSA->BSA_NOMAPL	:= cNomApl
				BSA->BSA_VERAPL	:= cVerApl
				BSA->BSA_FABAPL	:= cFabAPl
			EndIf
		BSA->( MsUnLock() )
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rorina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return cArqRet
/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё Cabecalho   Ё Autor Ё Alexander			 Ё Data Ё 04.02.08 Ё╠╠
╠╠цдддддддддддедддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Cabecalho do Retorno									   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
*/
Static function Cabecalho(cEncod,cTranRet,cNumeSeq,cData,cTime,lFault,lFaultLoc,;
						  cCodErro,cDesErro,cObsErro,cSusep,cTpCab,cCCCab,cVersao,cOrigem,cTagOri)
LOCAL cNomPLS := STR0146
LOCAL cVerPLS := GetBuild()
LOCAL cFabPLS := STR0147
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Raiz																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSGRVXML( "A","mensagemTISS",,,.T.,cEncod )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicio CABECALHO														 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PLSGRVXML( "A","cabecalho_identificacaoTransacao" )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Identificacao Transacao													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PLSGRVXML( "AF","tipoTransacao",cTranRet)
		PLSGRVXML( "AF","sequencialTransacao",AllTrim( cNumeSeq ) )
		PLSGRVXML( "AF","dataRegistroTransacao",cData )
		PLSGRVXML( "AF","horaRegistroTransacao",cTime )
	PLSGRVXML( "F","identificacaoTransacao" )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Falha Negocio															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lFault .Or. lFaultLoc
		If (TISVERS < "3")
			PLSGRVXML( "A","falhaNegocio" )
				PLSGRVXML( "AF","codigoGlosa",AllTrim(cCodErro) )
				PLSGRVXML( "AF","descricaoGlosa",AllTrim(cDesErro) )
				PLSGRVXML( "AF","observacao",Left(AllTrim(cObsErro),240) )
			PLSGRVXML( "F","falhaNegocio" )
		Else
			//5002	NAO FOI POSSIVEL VALIDAR O ARQUIVO XML
			PLSGRVXML( "AF","falhaNegocio",Iif (AllTrim(cCodErro) == "9999", "5002", AllTrim(cCodErro)))
		EndIf
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Origem																	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PLSGRVXML( "A","origem" )
		PLSGRVXML( "AF","registroANS",cSusep )
	PLSGRVXML( "F","origem" )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Destino																	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lFault
		PLSGRVXML( "A","destino" )
		    If !Empty(cOrigem)
				PLSGRVXML( "AF",cTagOri,cOrigem )
			Else
				PLSGRVXML( "AF","registroANS",cSusep )
			EndIf
		PLSGRVXML( "F","destino" )

	Else
		If (TISVERS < "3")
			PLSGRVXML( "A","destino_codigoPrestadorNaOperadora" )
		Else
			PLSGRVXML( "A","destino_identificacaoPrestador" )
		EndIf
		If !Empty(cTpCab)
			If cTpCab == "J"
				PLSGRVXML( "AF","CNPJ",AllTrim(cCCCab) )
			Else
				PLSGRVXML( "AF","CPF",AllTrim(cCCCab) )
			EndIf
		EndIf
		If (TISVERS < "3")
			PLSGRVXML( "F","codigoPrestadorNaOperadora" )
		Else
			PLSGRVXML( "F","identificacaoPrestador" )
		EndIf
		PLSGRVXML( "F","destino" )
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Versao														 			 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PLSGRVXML( "AF","versaoPadrao",cVersao )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se a versao for >= 2.02.02 cria a tag identificacaoSoftwareGerador       |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lVerTISS .AND. TISVERS < "3"
		IdenSWGer("identificacaoSoftwareGerador",cNomPLS,cVerPLS,cFabPLS)
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Final do CABECALHO														 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PLSGRVXML( "F","cabecalho" )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё CorpoRaiz   Ё Autor Ё Alexander			 Ё Data Ё 04.02.08 Ё╠╠
╠╠цдддддддддддедддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Tag Raiz inicio e fim do conteudo da resposta			   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
*/
Static function CorpoRaiz(cTranRet,cTagRet,lTipo)
LOCAL cTagAux := ""

If lTipo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Dados do OperadoraParaPrestador, cTagRet  INICIO						 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If cTranRet == "RESPOSTA_SOLICITACAO"
		PLSGRVXML( "A","operadoraParaPrestador" )
		cTagAux := cTagRet
	Else
		PLSGRVXML( "A","operadoraParaPrestador_"+cTagRet)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁStatus da Autorizacao												   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If cTranRet == "STATUS_AUTORIZACAO"
			If (TISVERS < "3")
				cTagAux := "dadosAutorizacao"
			Else
				cTagAux := "autorizacaoServico"
			EndIf
		EndIf
	EndIf
Else
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fechamento Tag 															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If cTranRet <> "RESPOSTA_SOLICITACAO"
		PLSGRVXML( "F",cTagRet)
	EndIf

	PLSGRVXML( "F","operadoraParaPrestador")
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(cTagAux)
/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё Epilogo     Ё Autor Ё Alexander			 Ё Data Ё 04.02.08 Ё╠╠
╠╠цдддддддддддедддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Fim do retorno 											   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
*/
Static function Epilogo()
LOCAL cHash := ""
	PLSGRVXML( "A","epilogo")
		cHash := PLSGRVXML( "AF","hash","" )
	PLSGRVXML( "F","epilogo")
	PLSGRVXML( "F","mensagemTISS")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(cHash)

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё BeneficiarioЁ Autor Ё Alexander			 Ё Data Ё 04.02.08 Ё╠╠
╠╠цдддддддддддедддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Implementa dados da tag Beneficiario					   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
*/
Static function Beneficiario(cTag,cMatric,cNomeUsu,cAtendRn)
LOCAL cPlano := "PLANO NAO ENCONTRADO"

DEFAULT cAtendRn := "N"

If (TISVERS < "3")
	BA3->( DbSetOrder(1) ) //BA3_FILIAL + BA3_CODINT + BA3_CODEMP + BA3_MATRIC + BA3_CONEMP + BA3_VERCON + BA3_SUBCON + BA3_VERSUB
	If BA3->( MsSeek( xFilial("BA3")+Subs( PPLTROMAT(cMatric) ,1,14 ) ) )
		BI3->( DbSetOrder(1) )//BI3_FILIAL + BI3_CODINT + BI3_CODIGO + BI3_VERSAO
		If BI3->(MsSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO) ) )
		   cPlano := AllTrim(BI3->BI3_NREDUZ)
		EndIf
	Endif
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Beneficiario INICIO														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSGRVXML( "A",cTag )
	PLSGRVXML( "AF","numeroCarteira",cMatric )
	If (TISVERS >= "3")
		PLSGRVXML( "AF","atendimentoRN",cAtendRn )
	EndIf
	PLSGRVXML( "AF","nomeBeneficiario",cNomeUsu )
	If (TISVERS < "3")
		PLSGRVXML( "AF","nomePlano",cPlano )
	EndIf
PLSGRVXML( "F",cTag )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Beneficiario Fim														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддддбдддддддбддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё DadosOperadoraЁ Autor Ё Alexander		 Ё Data Ё 04.02.08 Ё╠╠
╠╠цдддддддддддедддддддддддддддадддддддаддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Implementa a tag dados da operadora						   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
*/
Static function DadosOperadora(cTag)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё DadosOperadora INICIO													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(cTag)
	PLSGRVXML( "A",cTag )
EndIf

If !Empty(BA0->BA0_SUSEP)
	PLSGRVXML( "A","operadoraRegulada")
		PLSGRVXML( "AF","registroANS",AllTrim(BA0->BA0_SUSEP) )
		PLSGRVXML( "AF","CNPJ",AllTrim(BA0->BA0_CGC) )
		PLSGRVXML( "AF","nomeOperadora",AllTrim(BA0->BA0_NOMINT) )
	PLSGRVXML( "F","operadoraRegulada")
Else
	PLSGRVXML( "A","entidadeNaoRegulada")
		PLSGRVXML( "AF","CNPJ",AllTrim(BA0->BA0_CGC) )
		PLSGRVXML( "AF","nomeOperadoraEntidade",AllTrim(BA0->BA0_NOMINT) )
	PLSGRVXML( "F","entidadeNaoRegulada")
EndIf

If !Empty(cTag)
	PLSGRVXML( "F",cTag )
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё DadosOperadora FIM														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддддбдддддддбддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё DadosPrestadorЁ Autor Ё Alexander		 Ё Data Ё 04.02.08 Ё╠╠
╠╠цдддддддддддедддддддддддддддадддддддаддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Implementa a tag dados da prestador						   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
*/
Static function DadosPrestador(cTag,cTpPessoa,cCPFCGC,cNomeRda,cRda)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё DadosPrestador INICIO													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSGRVXML( "A",cTag )
	If (TISVERS < "3")
		PLSGRVXML( "A","identificacao" )
		If !Empty(cTpPessoa)
			If cTpPessoa == "J"
				PLSGRVXML( "AF","CNPJ",cCPFCGC )
			Else
				PLSGRVXML( "AF","CPF",cCPFCGC )
			Endif
		Else
			PLSGRVXML( "AF","codigoPrestadorNaOperadora",cRda )
		EndIf
		PLSGRVXML( "F","identificacao" )
	Else
		If !Empty(cTpPessoa)
			If cTpPessoa == "J"
				PLSGRVXML( "AF","cnpjContratado",cCPFCGC )
			Else
				PLSGRVXML( "AF","cpfContratado",cCPFCGC )
			Endif
		Else
			PLSGRVXML( "AF","codigoPrestadorNaOperadora",cRda )
		EndIf
	EndIf
	PLSGRVXML( "AF","nomeContratado",cNomeRda )
PLSGRVXML( "F",cTag )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё DadosPrestador FIM														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддддбдддддддбддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё Procediemento Ё Autor Ё Alexander		 Ё Data Ё 04.02.08 Ё╠╠
╠╠цдддддддддддедддддддддддддддадддддддаддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Implementa a tag de procedimento						   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
*/
Static function Procedimento(cTag,cCodpro,cCodPad,cOpeMov,cDescric,cVersao,cSlvPad,cSlvPro)
LOCAL cLocalExec	:= "5"
LOCAL cTipoGrv		:= "1"
LOCAL cCodTabela	:= ""
LOCAL cCodProc		:= ""
DEFAULT cDescric	:= ''
DEFAULT cCodpro 	:= ''
DEFAULT cCodPad 	:= ''
DEFAULT cOpeMov		:= PlsIntPad()
DEFAULT cVersao     := GetNewPar("MV_TISSVER","2.02.03")
DEFAULT cSlvPad		:= ''
DEFAULT cSlvPro     := '' 
PRIVATE aTabDup := PlsBusTerDup(SuperGetMv("MV_TISSCAB", .F. ,"87"))

If (TISVERS < "3")
	If PLSPOSGLO(cOpeMov,__aCdCri198[1],__aCdCri198[2],cLocalExec,"1",cTipoGrv)
		aRetTuss := PLSDPTUSS('S',cCodPad,cCodPro)
		If !Empty(aRetTuss[1])
			cCodPad := aRetTuss[1]
			cCodPro := aRetTuss[2]
			cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		EndIf
	EndIf
	PLSXPAD(@cCodPad,@cCodPro,@cDescric,nil,nil,cVersao)
Endif
//Ё Procedimento INICIO														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSGRVXML( "A",cTag )
	If (TISVERS < "3")
		PLSGRVXML( "AF","codigo",cCodpro )
		PLSGRVXML( "AF","tipoTabela",cCodPad )
	Else
        //retorno sempre o que foi enviado no xml
        If !Empty(cSlvPad+cSlvPro)
        	PLSGRVXML( "AF","codigoTabela",  cSlvPad)
        	PLSGRVXML( "AF","codigoProcedimento", cSlvPro)
        	If Empty(cDescric)
        		BR8->(DbSetOrder(1)) //BR8_FILIAL+BR8_CODPSA+BR8_CODPAD
				If BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodpro))
        			cDescric := BR8->BR8_DESCRI
        		Endif
        	Endif
        	PLSGRVXML( "AF","descricaoProcedimento", cDescric )
        Else

			BR8->(DbSetOrder(3)) //BR8_FILIAL+BR8_CODPSA+BR8_CODPAD
			If (BR8->(MsSeek(xFilial("BR8")+cCodpro+cCodPad)))
			
				cPadBkp 	:= PLSGETVINC("BTU_CDTERM", "BR4", .F., "87",  cCodPad,.T.)
				
		   	   	cCodProc 	:= PLSGETVINC("BTU_CDTERM", "BR8", .F., cCodPad,  Alltrim(cCodPad+cCodpro), .F. ,aTabDup, @cPadBkp)
		   	   	cCodTabela  := cPadBkp
		   	   	cDescric 	:= PLSGETVINC("BTQ_DESTER", "BR8", .F., cCodTabela,  Alltrim(cCodPad+cCodpro))
		

				If (Empty(cCodTabela))
					// NцO PODE RETORNAR PARA O PRESTADOR QUE NцO TEM DE/PARA POIS ESSA и UMA INFORMAгцO
					// PERTINENTE AO CADASTRO DA OPERADORA DEVE SER VERIFICADO DENTRO DO PLS PLSLOGFIL
					//PLSLOGX("Codigo da Tabela nao encontrado no De/Para.",.F.)
					PLSLOGFIL( "TransacoesOnline: Codigo da Tabela nao encontrado no De/Para. " + Time(),DIRLOG+"ONLINELOG.TXT" )
					PLSGRVXML( "AF","codigoTabela",  cCodPad)
				Else
					PLSGRVXML( "AF","codigoTabela",  cCodTabela)
				EndIf
				If (Empty(cCodProc))
					// NцO PODE RETORNAR PARA O PRESTADOR QUE NцO TEM DE/PARA POIS ESSA и UMA INFORMAгцO
					// PERTINENTE AO CADASTRO DA OPERADORA DEVE SER VERIFICADO DENTRO DO PLS PLSLOGFIL
					//PLSLOGX("Codigo do Procedimento nao encontrado no De/Para. "+BR8->(BR8_CODPAD+BR8_CODPSA),.F.)
					PLSLOGFIL( "TransacoesOnline: Codigo do Procedimento nao encontrado no De/Para. "+BR8->(BR8_CODPAD+BR8_CODPSA) + " " + Time(),DIRLOG+"ONLINELOG.TXT" )
					PLSGRVXML( "AF","codigoProcedimento", cCodPro)
					cDescric := "PROCEDIMENTO GENиRICO"
				Else
					PLSGRVXML( "AF","codigoProcedimento", cCodProc)
				EndIf
			Else
				//PLSLOGX("Procedimento nao encontrado. "+cCodPad+cCodpro,.F.)
				PLSLOGFIL( "Procedimento nao encontrado. "+cCodPad+cCodpro + " " + Time(),DIRLOG+"ONLINELOG.TXT" )
			EndIf
			PLSGRVXML( "AF","descricaoProcedimento", cDescric )
		Endif
	EndIf
PLSGRVXML( "F",cTag )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Procedimento INICIO														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддддбдддддддбддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё Glosa         Ё Autor Ё Alexander		 Ё Data Ё 04.02.08 Ё╠╠
╠╠цдддддддддддедддддддддддддддадддддддаддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Implementa a tag de Glosa   						   	   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
*/
Static function Glosa(cTag,cCodGlo,cDesGlo)
Local aTag := StrTokarr(cTag, "_")
Local nI := Len(aTag)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Glosa INICIO														 	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSGRVXML( "A",cTag )

PLSGRVXML( "AF","codigoGlosa",cCodGlo )
PLSGRVXML( "AF","descricaoGlosa",cDesGlo )

For nI := Len(aTag) To 1 Step -1
	PLSGRVXML( "F",aTag[nI] )
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Glosa FIM															 	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддддддбдддддддбддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё IdentAutorizacaoЁ Autor Ё Alexander	     Ё Data Ё 04.02.08 Ё╠╠
╠╠цдддддддддддедддддддддддддддддадддддддаддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Implementa a tag de Glosa   						   	   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
*/
Static function IdentAutorizacao(cTag,cData,cNumGui,cNumAut)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё IdentificacaoAutorizacao INICIO											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSGRVXML( "A",cTag )

	PLSGRVXML( "A","identificacaoFontePagadora" )
		PLSGRVXML( "AF","registroANS",AllTrim(BA0->BA0_SUSEP) )
	PLSGRVXML( "F","identificacaoFontePagadora" )
	cData := PLSXMLDTV(cData)
	PLSGRVXML( "AF","dataEmissaoGuia", cData )
	PLSGRVXML( "AF","numeroGuiaPrestador",cNumGui )
	If !Empty(cNumAut)
		PLSGRVXML( "AF","numeroGuiaOperadora",cNumAut )
	EndIf

PLSGRVXML( "F",cTag )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддддддбдддддддбддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё DadosAutorizacaoЁ Autor Ё Bruno Iserhardt| Data Ё 25.10.13 Ё╠╠
╠╠цдддддддддддедддддддддддддддддадддддддаддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Implementa a tag de dadosAutorizacao                       Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
*/
Static Function DadosAutorizacao(cTag, cNumGui, cNumAut, cNumSen)
PLSGRVXML( "A",cTag )
	PLSGRVXML( "AF", "numeroGuiaPrestador", cNumGui)
	If (!Empty(cNumAut))
		PLSGRVXML( "AF", "numeroGuiaOperadora", cNumAut)
	EndIF
	If (!Empty(cNumSen))
		PLSGRVXML( "AF", "senha", cNumSen)
	EndIf
PLSGRVXML( "F",cTag )
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSGRVXML ЁAutor  Ё Alexander Santos            Ё Data Ё 31.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁGrava arquivo xml													Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSGRVXML(cTp,cDescri,cConteudo,cNameSpace,lRaiz,cEncod,lUpper)
LOCAL nI			:= 0
LOCAL lHash 		:= Iif(cDescri=="hash",.T.,.F.)
LOCAL aRet 			:= PLSARRAY(cDescri,"_")[3]
DEFAULT lRaiz		:= .F.
DEFAULT cNameSpace	:= Iif(lVerTISS,"ansTISS","ans")
DEFAULT cConteudo	:= ""
DEFAULT cEncod	 	:= "ISO-8859-1"
DEFAULT lUpper		:= .T.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria ou abre o arquivo													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nI:=1 To Len(aRet)
 	cDescri := aRet[nI]
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Retirna acentuacao														 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 	If !Empty(cConteudo)
 		If lUpper
		 	cConteudo := Upper( PLSXMLTACE( AllTrim( cConteudo) ) )
		Else
		 	cConteudo := PLSXMLTACE( AllTrim( cConteudo) )
		EndIf
	Else
	 	cConteudo := Upper( PLSXMLTACE( 'NULL' ) )
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Ajusta tag																 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Do Case
		Case cTp == "A"
			If lRaiz
				If lVerTISS
					cDescri := '<?xml version="1.0" encoding="'+AllTrim(cEncod)+'"?>'+Chr(10)+'<'+cNameSpace+':'+cDescri+' xsi:schemaLocation="http://www.ans.gov.br/padroes/tiss/schemas http://www.ans.gov.br/padroes/tiss/schemas" xmlns:'+StrTran(cPrefANS,":","")+'="http://www.ans.gov.br/padroes/tiss/schemas" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">'
				Else
					cDescri := '<?xml version="1.0" encoding="'+AllTrim(cEncod)+'"?>'+Chr(10)+'<'+cNameSpace+':'+cDescri+' xmlns:ans="http://www.ans.gov.br/padroes/tiss/schemas">'
				EndIF
			Else
				cDescri := "<"+cNameSpace+":"+cDescri+">"
            EndIf
		Case cTp == "F"
			cDescri := "</"+cNameSpace+":"+cDescri+">"
		Case cTp == "AF"
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Junta o conteudo para calculo do HASH									 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If !Empty( cConteudo ) .And. cConteudo <> 'NULL'
				cValHash += cConteudo
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Calcula o HASH															 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If lHash
				cConteudo := Upper( MD5(cValHash,2) )
				cValHash  := ""
	        EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Monta elemento e conteudo												 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If !Empty( cConteudo )
				cDescri := "<"+cNameSpace+":"+cDescri+">" + cConteudo + "</"+cNameSpace+":"+cDescri+">"
			Else
				cDescri := ""
			EndIf
	EndCase
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Insere elementos e tags													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !Empty(cDescri)
	    If At("ISO",Upper(cEncod) ) > 0
			PlsLogFil(cDescri,cFileTmp,.T.,,.T.,cDirTemp,.F.)
		Else
			PlsLogFil(EncodeUtf8(cDescri),cFileTmp,.T.,,.T.,cDirTemp,.F.)
		EndIf
	EndIf
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento de erro														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ErroBlock																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(cConteudo)
/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё AjCriticasЁ Autor Ё Alexander			 Ё Data Ё 04.02.08 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Ajusta criticas											   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
*/
Static function AjCriticas(aMatCri)
LOCAL nY 	  := 0
LOCAL lCriCab := .F.
LOCAL aMatAux := {}
LOCAL aRetCri := {}

For nY := 1 To Len(aMatCri)
	If !Empty( aMatCri[nY,2] )
		If Empty( aMatCri[nY,5] )
			lCriCab := .T.
		EndIf
		aRetCri := PLSRETCRI(aMatCri[nY,2])
		AaDd( aMatAux,{ AllTrim(aMatCri[nY,1]+aMatCri[nY,5]),aRetCri[1,1],aRetCri[1,2],aRetCri[1,3] } )
	EndIf
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( { aMatAux,lCriCab } )
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSXMLTACEЁAutor  Ё Alexander Santos            Ё Data Ё 13.06.08 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁRetira acentuacao													Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSXMLTACE(cTexto)
Default cTexto = Space(1)

cTexto := StrTran(cTexto,'Ц','A')
cTexto := StrTran(cTexto,'У','O')

cTexto := StrTran(cTexto,'Б','a')
cTexto := StrTran(cTexto,'Й','e')
cTexto := StrTran(cTexto,'Н','i')
cTexto := StrTran(cTexto,'Т','o')
cTexto := StrTran(cTexto,'Ш','u')

cTexto := StrTran(cTexto,'А','a')
cTexto := StrTran(cTexto,'И','e')
cTexto := StrTran(cTexto,'М','i')
cTexto := StrTran(cTexto,'С','o')
cTexto := StrTran(cTexto,'З','u')

cTexto := StrTran(cTexto,'Ю','a')
cTexto := StrTran(cTexto,'Х','e')
cTexto := StrTran(cTexto,'Л','i')
cTexto := StrTran(cTexto,'Р','o')
cTexto := StrTran(cTexto,'Ы','u')

cTexto := StrTran(cTexto,'ц','A')
cTexto := StrTran(cTexto,'у','O')

cTexto := StrTran(cTexto,'б','A')
cTexto := StrTran(cTexto,'й','E')
cTexto := StrTran(cTexto,'н','I')
cTexto := StrTran(cTexto,'т','O')
cTexto := StrTran(cTexto,'ш','U')

cTexto := StrTran(cTexto,'а','A')
cTexto := StrTran(cTexto,'и','E')
cTexto := StrTran(cTexto,'м','I')
cTexto := StrTran(cTexto,'с','O')
cTexto := StrTran(cTexto,'з','U')

cTexto := StrTran(cTexto,'ю','A')
cTexto := StrTran(cTexto,'х','E')
cTexto := StrTran(cTexto,'л','I')
cTexto := StrTran(cTexto,'р','O')
cTexto := StrTran(cTexto,'ы','U')

cTexto := StrTran(cTexto,'Г','c')
cTexto := StrTran(cTexto,'г','C')
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Funcao															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(cTexto)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSXMLDTV ЁAutor  Ё Alexander Santos            Ё Data Ё 13.06.08 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁAjusta data conforme versao										Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSXMLDTV(cData)

If StrTran(TISVERS,"_",".") == "2.01.03"
	cData := SubStr(cData,7,2)+"/"+SubStr(cData,5,2)+"/"+SubStr(cData,1,4)
Else
	cData := SubStr(cData,1,4)+"-"+SubStr(cData,5,2)+"-"+SubStr(cData,7,2)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Funcao															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(cData)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPLSAJULIB ЁAutor  Ё Alexander Santos            Ё Data Ё 13.06.08 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁAjusta sequen conforme liberacao									Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSAJULIB(cNumLib,aItens)
LOCAL nI	  := 0
LOCAL cSeqMax := '001'
LOCAL aAuxSeq := {}
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona na liberacao														Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BEA->( DbSetOrder(1) ) //BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT
If BEA->( MsSeek(xFilial("BEA")+cNumLib) )
	BE2->( DbSetOrder(1) )//BE2_FILIAL + BE2_OPEMOV + BE2_ANOAUT + BE2_MESAUT + BE2_NUMAUT + BE2_SEQUEN
	If BE2->( MsSeek(xFilial("BE2")+BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT)) )
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Limpa as sequencias															Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		For nI:=1 To Len(aItens)
			PLSPUTDAD(aItens[nI],"SEQMOV","")
		Next
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Atualiza a sequencia														Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		While ! BE2->( Eof() ) .And. BE2->(BE2_FILIAL+BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT) == ;
		   							  xFilial("BE2")+BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT)
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Atualiza ou limpa a sequencia												Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			For nI:=1 To Len(aItens)
				cSeqMov := PLSRETDAD(aItens[nI],"SEQMOV")

				If !Empty(cSeqMov)
					Loop
				EndIf

				cCodPad := PLSRETDAD(aItens[nI],"CODPAD")
				cCodPro := PLSRETDAD(aItens[nI],"CODPRO")

				If AllTrim( cCodPad+cCodPro ) == AllTrim( BE2->(BE2_CODPAD+BE2_CODPRO) )
			    	PLSPUTDAD(aItens[nI],"SEQMOV",BE2->BE2_SEQUEN)
			    	aAdd(aAuxSeq,BE2->BE2_SEQUEN)
					If BE2->BE2_SEQUEN > cSeqMax
						cSeqMax := BE2->BE2_SEQUEN
					EndIf
					Exit
				EndIf
			Next

		BE2->(DbSkip())
		EndDo
    EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se tem algum item sem sequencia e coloca o max + 1					Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aSort(aAuxSeq)
	cSeqMov := "001"
	
	For nI := 1 TO Len(aItens)
		If Empty(PLSRETDAD(aItens[nI],"SEQMOV"))
			cSeqMov := NextSeq(aAuxSeq,cSeqMov)
			PLSPUTDAD(aItens[nI],"SEQMOV",cSeqMov)
			cSeqMov := Soma1(cSeqMov)
		EndIf
	Next
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Funcao															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*Retorna a proxima sequencia para o aItens*/
Static Function NextSeq(aAuxSeq,cSeqMov)
Local nFor	:= 0
Default aAuxSeq := {}
Default cSeqMov := "001"

For nFor := 1 TO Len(aAuxSeq)
	If aScan(aAuxSeq,{|x| AllTrim (x) == AllTrim(cSeqMov)}) > 0
		cSeqMov := Soma1(cSeqMov)
	EndIf
Next nFor

Return cSeqMov
/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддддбдддддддбддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё IdenSWGer     | Autor Ё TOTVS 		     Ё Data Ё 10/12/10 Ё╠╠
╠╠цдддддддддддедддддддддддддддадддддддаддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Implementa a tag identificacaoSoftwareGerador			   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
*/
Static function IdenSWGer(cTag,cNomApl,cVerApl,cFabApl)

PLSGRVXML("A",cTag)

	PLSGRVXML("AF","nomeAplicativo",cNomApl)
	PLSGRVXML("AF","versaoAplicativo",cVerApl)
	PLSGRVXML("AF","fabricanteAplicativo",cFabApl)

PLSGRVXML("F",cTag)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da Funcao
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
Return
/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддддбдддддддбддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё IdenSWGer     | Autor Ё TOTVS 	        Ё Data Ё 30/10/13 Ё╠╠
╠╠цдддддддддддедддддддддддддддадддддддаддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Implementa o ComplexType ct_valorTotal                     Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
*/
Static function ValorTotal(cTag,cVlrProces,cVlrGlosa,cVlrLibera)

PLSGRVXML("A",cTag)

	PLSGRVXML("AF","valorProcessado",cVlrProces)
	PLSGRVXML("AF","valorGlosa",cVlrGlosa)
	PLSGRVXML("AF","valorLiberado",cVlrLibera)

PLSGRVXML("F",cTag)
Return
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  | CBOSRda  ╨Autor  ЁMicrosiga           ╨ Data Ё  05/04/12   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Retorna o CBOS e codigo da especialidade principal da RDA, ╨╠╠
╠╠╨          Ё senao tem principal a primeira encontrada e retornada      ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function CBOSRda(cCodRda,cCodInt,cCodEsp,cData,cCbosArq)
Local cEspe 	:= ""  //Codigo da especialidade encontrada no RDA
Local lEspe 	:= .F. //Indica se encontrou especialidade na RDA
Local cCBOS		:= ""
Local cEspAll 	:= GetNewPAr("MV_PESPPLA","'094','055'")
Local aAreaBAQ	:= BAQ->(GetArea())
Local aRetEsp	:= {}
Local nI		:= 0
DEFAULT cCBOSArq:= ""
DEFAULT cCodEsp	:= ""
DEFAULT cData  	:= ''

cSql := " SELECT BAX_CODESP, BAX_ESPPRI, R_E_C_N_O_ REC FROM "+RetSqlName("BAX")
cSql += " WHERE BAX_CODINT = '"+cCodInt+"' "
cSql += " AND BAX_CODIGO   = '"+cCodRda+"' "

If Empty(cEspAll)
	cSql += " AND BAX_CODESP IN ("+"'"+cCodEsp+"'"+") "
Else
	cSql += " AND BAX_CODESP IN ("+"'"+cCodEsp+"',"+cEspAll+") "
Endif

cSql += " AND (BAX_DATBLO   = ' ' OR (BAX_DATBLO <> ' ' and BAX_DATBLO > '"+cData+"'))"
cSql += " AND D_E_L_E_T_   = ' ' "

PlsQuery(cSql,"TrbBAX")

If Empty(cCBOSArq)

	If !TrbBAX->(Eof())
		While !TrbBAX->(Eof())
		    BAX->(DbGoTo(TrbBAX->(REC)))
		    cEspe := BAX->BAX_CODESP
			TrbBAX->(DbSkip())
		Enddo
	Endif

	If !Empty(cEspe)
		dbSelectArea("BAQ")
		BAQ->(dbSetOrder(1))
		If BAQ->(MsSeek(xFilial("BAQ")+cCodInt+cEspe))
			cCBOS := BAQ->BAQ_CBOS
			lEspe := .T.
		Else
			lEspe := .F.
		EndIf
	Else
		lEspe := .F.
	Endif

Else
	If !TrbBAX->(Eof())
		While !TrbBAX->(Eof())
		    aAdd(aRetEsp,TrbBAX->BAX_CODESP)
			TrbBAX->(DbSkip())
		EndDo
	Endif

	If Len(aRetEsp) > 0
		dbSelectArea("BAQ")
		BAQ->(dbSetOrder(1))
		For nI := 1 to Len(aRetEsp)
			If BAQ->(MsSeek(xFilial("BAQ")+cCodInt+aRetEsp[nI]))
				cEspe := BAQ->BAQ_CODESP
				cCBOS := BAQ->BAQ_CBOS
				lEspe := .T.
				If AllTrim(BAQ->BAQ_CBOS) == AllTrim(cCBOSArq)
					Exit
				Endif
			Else
				lEspe := .F.
			EndIf
		Next nI
	Else
		lEspe := .F.
	Endif
Endif

TrbBAX->(DbCloseArea())

RestArea(aAreaBAQ)

Return({lEspe,cCBOS,cEspe})

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Programa  Ё PlRConTPA  Ё Autor Ё Daher		        Ё Data Ё 17.01.2005 Ё╠╠
╠╠цдддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o Ё Carga inicial de dados					                    Ё╠╠
╠╠юдддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PlRConTPA()
LOCAL aLista    := {}
LOCAL aTpPart	:= {}

BKC->(DbSetOrder(1))
BD3->(DbSetOrder(1))
BD3->(DbGotop())

While ! BD3->(Eof())
	aLista := {}
	If BKC->(DbSeek(xFilial("BKC")+BD3->BD3_CODIGO+PLSINTPAD()))
		While ! BKC->(Eof()) .And. BKC->(BKC_FILIAL+BKC_CODIGO+BKC_CODOPE) == xFilial("BKC")+BD3->BD3_CODIGO+PLSINTPAD()
  			aadd(aLista,{AllTrim(BKC->BKC_CODPAR),AllTrim(BKC->BKC_CODIGO)})
     		BKC->(DbSkip())
  		Enddo
	Endif
	aadd(aTpPart,{BD3->BD3_CODIGO,aLista})
	BD3->(DbSkip())
Enddo

Return aTpPart

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Programa  Ё PXMLUSRGE  Ё Autor Ё Daher		        Ё Data Ё 17.01.2005 Ё╠╠
╠╠цдддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o Ё 										                    Ё╠╠
╠╠юдддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PXMLUsrGe(cOpeOri)
LOCAL cMatric
LOCAL cCodInt
LOCAL cCodEmp 		:= GetNewPar("MV_PLSGEIN","0001")
LOCAL cModulo   	:= Modulo11(cOpeOri+cCodEmp+"99999999")
LOCAL cMatrAntGen   := cOpeOri+cCodEmp+"99999999"+cModulo
LOCAL cNomeUsr 		:= "USUARIO GENERICO"
LOCAL aRet		    := {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se existe o usuario generico...                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   BA1->(DbSetOrder(5))
   If ! BA1->(MsSeek(xFilial("BA1")+cMatrAntGen))
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Se nao existir inclui...                                                 Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      cCodInt := PLSINTPAD()
      cMatric := PLPROXMAT(cCodInt,cCodEmp)

      BA3->(RecLock("BA3",.T.))
      BA3->BA3_FILIAL := xFilial("BA3")
      BA3->BA3_CODINT := cCodInt
      BA3->BA3_CODEMP := cCodEmp
      BA3->BA3_ROTINA := "IMPXML"
      BA3->BA3_MATRIC := cMatric
      BA3->BA3_MATANT := cMatrAntGen
      BA3->BA3_HORACN := StrTran(SubStr(Time(),1,5),":","")
      BA3->BA3_COBNIV := "0"
      BA3->BA3_VENCTO := 0
      BA3->BA3_DATBAS := dDataBase
      BA3->BA3_DATCIV := dDataBase
      BA3->BA3_TIPOUS := "2"
      BA3->BA3_USUOPE := PLSRtCdUsr()
      BA3->BA3_MODPAG := "2"
      BA3->BA3_CODPLA := GetNewPar("MV_PLSPLPE","0001")
      BA3->BA3_VERSAO := GetNewPar("MV_PLSVRPE","0001")
      BA3->BA3_FORPAG := GetNewPar("MV_PLSFCPE","101")
      BA3->BA3_DATCON := Date()
      BA3->BA3_HORCON := StrTran(SubStr(Time(),1,5),":","")
      BA3->(MsUnLock())

      BA1->(RecLock("BA1",.T.))
      BA1->BA1_FILIAL := xFilial("BA1")
      BA1->BA1_CODINT := BA3->BA3_CODINT
      BA1->BA1_CODEMP := BA3->BA3_CODEMP
      BA1->BA1_MATRIC := BA3->BA3_MATRIC
      BA1->BA1_CONEMP := BA3->BA3_CONEMP
      BA1->BA1_VERCON := BA3->BA3_VERCON
      BA1->BA1_SUBCON := BA3->BA3_SUBCON
      BA1->BA1_VERSUB := BA3->BA3_VERSUB
      BA1->BA1_IMAGE  := "ENABLE"
      BA1->BA1_TIPREG := "00"//MUDAR
      BA1->BA1_DIGITO := Modulo11(BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG)
      BA1->BA1_NOMUSR := cNomeUsr
      BA1->BA1_TIPUSU := SuperGetMv("MV_PLCDTIT")
      BA1->BA1_GRAUPA := GetMv("MV_PLCDTGP")
      If BA1->(FieldPos("BA1_ENDCLI")) > 0
      	BA1->BA1_ENDCLI := "0"
      Endif
      BA1->BA1_SEXO   := ""
      BA1->BA1_MATEMP := ""
      BA1->BA1_MATANT := cMatrAntGen
      BA1->BA1_ESTCIV := ""
      BA1->BA1_CPFUSR := ""
      BA1->BA1_DRGUSR := ""
      BA1->BA1_DATINC := ctod("")
      BA1->BA1_DATNAS := ctod("")
      BA1->BA1_DATCAR := ctod("")
      BA1->BA1_CBTXAD := "1"
      BA1->BA1_OPEORI := cOpeOri
      BA1->BA1_OPEDES := cCodInt
      BA1->BA1_OPERES := cCodInt
      BA1->BA1_LOCATE := "2"
      BA1->BA1_LOCCOB := "2"
      BA1->BA1_LOCEMI := "2"
      BA1->BA1_LOCANS := "2"
      BA1->(MsUnLock())
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Esta funcao analise a criacao de uma nova vida ou nao...                 Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      PLSA766ANV(nil,.F.)
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Grava no usuario a vida criada ou a ja existente...                      Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      BA1->(RecLock("BA1",.F.))
	  BA1->BA1_MATVID := BTS->BTS_MATVID
      BA1->(MsUnLock())
   Endif

Return(aRet)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Programa  Ё _RtPos  Ё Autor Ё Daher		        Ё Data Ё 17.01.2005 Ё╠╠
╠╠цдддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o Ё 										                    Ё╠╠
╠╠юдддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function _RtPos(cCampo,aArray)
LOCAL nPos := 0

Return aScan(aArray,{|x| x[1] == cCampo})
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Programa  Ё PlRetUnp  Ё Autor Ё totvs		        Ё Data Ё 17.01.2005 Ё╠╠
╠╠цдддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o Ё Carga inicial de dados					                    Ё╠╠
╠╠юдддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function P973VlrPro(cCodRda,cCodPad,cCodPro,cMatric)
LOCAL nValor		:= 0
LOCAL cAno			:= ""
LOCAL cMes			:= ""
LOCAL aDadUsr		:= PLSDADUSR(cMatric,'1',.F.,dDatabase,,,"NAO_VALIDAR_CARTAO")
LOCAL aDadRDA		:= PLSDADRDA(PlsIntPad(),cCodRda,"1",dDataBase,"","")

cAno := Alltrim(Str(Year(dDataBase)))
cMes := Alltrim(Str(month(dDataBase)))

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorna Valor										                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aValor := PLSCALCEVE(cCodPad,cCodPro,cMes,cAno,;
					PlsIntPad(),cCodRda,aDadRDA[15],"",;
					aDadRDA[12],1,dDataBase,"1",/*cPadInt*/ "",/*::RegAte*/,0,aDadUsr,"",;
					{},nil,nil,nil,nil,"",{},nil,"",0,{},nil,dDataBase,"",{},"",.F.,0,{},nil,;
					.F.,100,"","",1,1,{},"","",,,/*::RegInt*/,"","")

If ValType(aValor) == "A"
	If Len(aValor) >= 2
		nValor := aValor[2]
	Endif
Endif

Return nValor
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Programa  Ё PlRetUnp  Ё Autor Ё Daher		        Ё Data Ё 17.01.2005 Ё╠╠
╠╠цдддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o Ё Carga inicial de dados					                    Ё╠╠
╠╠юдддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
//dada uma participacao eu retorno as unidades que estao a ela relacionadas
Function PlRetUnp(cTipPar)
LOCAL aRet  := {}
LOCAL aUnds := {}

If Type('__Xudns') == 'U'
	PUBLIC __Xudns := {}
Endif

nI:= aScan(__Xudns,{|x| alltrim(x[1]) == alltrim(cTipPar) })
If nI > 0
	aRet := __Xudns[nI][2]
Else
	cSql := " SELECT BKC_CODIGO FROM "+RetSqlName('BKC')
	cSql += " WHERE BKC_FILIAL = '"+xFilial('BKC')+"' "
	cSql += " AND BKC_CODPAR = '"+cTipPar+"' "
	cSql += " AND D_E_L_E_T_ = ' ' "
	cSql═:=═ChangeQuery(cSql)
═══dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"PLBKC",.F.,.T.)

	While !PLBKC->(Eof())
	    aadd(aUnds,alltrim(PLBKC->BKC_CODIGO))
		PLBKC->(DbSkip())
	Enddo
	aadd(__Xudns,{alltrim(cTipPar),aUnds})
	aRet := __Xudns[Len(__Xudns)][2]
	PLBKC->(DbCloseArea())
Endif

Return aRet

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Programa  Ё PlsAjsArT  Ё Autor Ё RogИrio Tabosa     Ё Data Ё 15/01/2014 Ё╠╠
╠╠цдддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o Ё Ajusta a posiГЦo do Array que na TISS 2 esta dif da TISS 3    Ё╠╠
╠╠юдддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function PlsAjsArT(aMatAjus, nPos)
Local nI 		:= 0
Local cPos2	:= ""
Local cPos3	:= ""

Default nPos := 0
If nPos > 0
	For nI := 1 to Len(aMatAjus[nPos])
		cPos2	:= aMatAjus[nPos,nI,2]
		If "\" $ cPos2
			cPos3	:= aMatAjus[nPos,nI,3]
			aMatAjus[nPos,nI,2] := cPos3
			aMatAjus[nPos,nI,3] := cPos2
		EndIf
	Next nI
Else
	For nI := 1 to Len(aMatAjus)
		cPos2	:= aMatAjus[nI,2]
		If "\" $ cPos2
			cPos3	:= aMatAjus[nI,3]
			aMatAjus[nI,2] := cPos3
			aMatAjus[nI,3] := cPos2
		EndIf
	Next nI
EndIf

Return()

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPLSLGSP3   ЁAutor  Ё SaЗde                    Ё Data Ё 16/01/2014 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁTISS 3.0 Processa guia.. no PLSXMOV  (TISS 3.0 Envio lote guias)  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSLGSP3(cGuia,cNomeArq,cDatHor,aMatC,aMatM,lHasAr,lHasCo,lLotGui,cCodPeg,lOk,nSeqGui)
LOCAL nCont	  	:= 0
LOCAL nQtd		:= 0
LOCAL nIdx		:= 0
LOCAL nPos		:= 1
LOCAL nPosVlrApr:= 0
LOCAL nPosXX	:= 1
LOCAL cTpCab 	:= ""
LOCAL cCCCab	:= ""
LOCAL cTipo 	:= ""
LOCAL cOrigem	:= ""
LOCAL cObs		:= ""
LOCAL cSigla  	:= ""
LOCAL cCrm 	  	:= ""
LOCAL cUf 	  	:= ""
LOCAL cCodRP	:= ""
LOCAL cCodProf	:= ""
LOCAL cRdaPro  	:= ""
LOCAL cRdaCon  	:= ""
LOCAL cRdaOri  	:= ""
LOCAL cNomRda	:= ""
LOCAL cNomCont	:= ""
LOCAL cMatric	:= ""
LOCAL cNomeUsu	:= ""
LOCAL cData		:= ""
LOCAL cHora		:= ""
LOCAL cDataHora := ""
LOCAL cDtFimFat := ""
LOCAL cHrFimFat := ""
LOCAL cDtIniFat := ""
LOCAL cHrIniFat := ""
LOCAL cNumSen	:= ""
LOCAL cNumeLot  := ""
LOCAL cNumeSeq	:= ""
LOCAL cNumImp	:= ""
LOCAL cNumAut	:= ""
LOCAL cBAUSol 	:= ""
LOCAL cLocalExec:= "1"
LOCAL cTipoGrv  := "1"
LOCAL cNumEvo	:= ""
LOCAL cCodPad	:= ""
LOCAL cCodPadAlt:= ""
LOCAL cTpPessoa	:= ""
LOCAL cCPFCGC	:= ""
LOCAL cCNES		:= ""
LOCAL cIdenfic  := ""
LOCAL cNumImpOp	:= ""
LOCAL cNumEvoOp := ""
LOCAL cCrmRda   := ""
LOCAL cSlgRda   := ""
LOCAL cEstRda   := ""
LOCAL cNomPre	:= ""
LOCAL cPosPro	:= ""
LOCAL cOpeExe	:= ""
LOCAL cProExe	:= ""
LOCAL cCodPro   := ""
LOCAL cCodProAlt:= ""
LOCAL cNumSolInt:= ""
LOCAL cGuiPri	:= ""
LOCAL cNumeDNAux:= ""
LOCAL cNumeDN	:= ""
LOCAL cTipPro	:= ""
LOCAL cDescric	:= ""
LOCAL cConPrEx 	:= ""
LOCAL cNomRdEx 	:= ""
LOCAL cTagDia2  := ""
LOCAL cTagDia3	:= ""
LOCAL cTagDia4	:= ""
LOCAL cTagDia5	:= ""
LOCAL cTipPOr	:= ""
LOCAL cSeqBXX   := ""
LOCAL cVersao   := StrTran(TISVERS,"_",".")
LOCAL nTamObs   := (TamSX3("BEA_MSG01")[1])
LOCAL cOpeMov	:= PlsIntPad()
LOCAL cArqImp   := Left( cNomeArq,At(".",cNomeArq)-1 )
LOCAL lEvolu	:= .F.
LOCAL lInter	:= .F.
LOCAL lResInt   := .F.
LOCAL lHonor	:= .F.
LOCAL lAchouVlr := .F.
LOCAL lImpXml   := .T.
LOCAL aTpPRec	:= {}
LOCAL aRet    	:= {}
LOCAL aRetAux	:= {}
LOCAL aDados  	:= {}
LOCAL aMatIte 	:= {}
LOCAL aItens  	:= {}
LOCAL aRetTag	:= {}
LOCAL aMatPro	:= {}
LOCAL aMatEqu	:= {}
LOCAL bBlockXml	:= nil
Local cCodldp	:=	""
Local cChave	:=	""
LOCAL nIndUt	:=	0
LOCAL nInd1		:= 0
LOCAL nI		:= 1
LOCAL nE		:= 1
LOCAL nP		:= 1
LOCAL lNMudFs	:= .F.
LOCAL dDatAcat  := dDataBase
LOCAL nZ		:= 0
LOCAL nt		:= 0
LOCAL cCnpjPres :=""
LOCAL nJ	    :=0
LOCAL nValorTotG:= 0
LOCAL nVlrTotPrc:= 0
LOCAL cPadConSol:= ""
LOCAL cCidSol	:= ""
LOCAL nDiasSol	:= 0
LOCAL nOrdemBAQ	:=1
LOCAL nRedAcr 	:= 0
LOCAL cEspPro	:= ""
LOCAL cCbos		:= ""
LOCAL cCbosExe	:= ""
LOCAL cCbosSol	:= ""      
DEFAULT lLotGui	:= .F.
DEFAULT cCodPeg := ""
DEFAULT lOk		:= lOkXml
DEFAULT nSeqGui := 0       
PRIVATE aErrVarVin:= {.F., "", "", ""}
PRIVATE aTabDup := PlsBusTerDup(SuperGetMv("MV_TISSCAB",.F.,"87"))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Indices																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BAX->( DbSetOrder(1) ) //BAX_FILIAL + BAX_CODIGO + BAX_CODINT + BAX_CODLOC + BAX_CODESP + BAX_CODSUB
BAQ->( DbSetOrder(4) ) //BAQ_FILIAL + BAQ_CODINT + BAQ_CBOS

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se em consulta ou sp-sadt ou internacao						 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Do Case
Case cGuia $ "GUIACONSULTA,GUIACONSULTAREAPRESENTACAO"
	cTipo 	:= "1"
	cOrigem	:= "1" //Execucao
	cTipGui	:= "01"
Case cGuia $ "GUIASOLICITACAOSADT,SOLICITACAOSP_SADT,SOLICITACAOSP-SADT"
	cTipo 	:= "2"
	cOrigem	:= "2" //Solicitacao
	cTipGui	:= "02"
	lImpXml	:= .F.
Case cGuia $ "GUIASP_SADT,GUIASP_SADTREAPRESENTACAO"
	cTipo 	:= "2"
	cOrigem	:= "1" //ExecucЦo
	cTipGui	:= "02"
Case cGuia $ "GUIASOLICINTERNACAO,SOLICITACAOINTERNACAO"
	lInter   := .T.
	cTipo 	:= "3"
	cOrigem	:= "2" //Solicitacao
	cTipGui	:= "03"
	lImpXml	:= .F.
Case cGuia $ "GUIASOLICITACAOPRORROGACAO, SOLICITACAOPRORROGACAO"
	lInter   := .T.
	lEvolu   := .T.
	cTipo 	:= "3"
	cOrigem	:= "2" //Solicitacao
	cTipGui	:= "03"
	lImpXml	:= .F.
Case cGuia $ "GUIAHONORARIOINDIVIDUAL,GUIAHONORARIOINDIVIDUALREAPRESENTACAO,GUIAHONORARIOS"
	lInter   := .T.
	lHonor	:= .T.
	cTipo 	:= "3"
	cOrigem	:= "1" //Execucao
	cTipGui	:= "06"
Case cGuia $ "GUIARESUMOINTERNACAO,GUIARESUMOINTERNACAOREAPRESENTACAO"
	lResInt  := .T.
	cTipo 	:= "3"
	cOrigem	:= "1" //Execucao
	cTipGui	:= "05"
Case cGuia $ "GUIAODONTOLOGIA,GUIAODONTOLOGIAREAPRESENTACAO"
EndCase
//******** TAMANHO DO CAMPO CODIGO DA SIGLA DO CONSELHO *****//
BTP->(DbSetOrder(1))
If BTP->(msSeek(xFilial("BTP")+"26"))
	nTamSigla := BTP->BTP_TAMCOD
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verificando se a Peg JА existe  na ImportaГЦo do XML					 Ё
//Ё para nЦo criar duas BCI para a mesma RDA com BCI_CODLDP diferentes		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


If FUNNAME() == "PLSA974"

	BXX->(dbSetOrder(6))//BXX_FILIAL + BXX_CODINT +  BXX_CODPEG
	If BXX->(msSeek(xFilial("BXX")+cOpeMov+cCodPeg))
		cChave   := BXX->BXX_CHVPEG
		dDatAcat := BXX->BXX_DATMOV
	Endif

	BCI->(dbSetOrder(1))//BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODPEG + BCI_FASE + BCI_SITUAC
	If BCI->(msSeek(xFilial("BCI")+cChave)) .and. empty(BCI->BCI_PROCES)
		cCodldp	 := BCI->BCI_CODLDP
	Endif
	//se for imp xml tem q ser igual a 5
	cLocalExec:= "5"
Endif


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Matriz cabecalho da guia												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AaDd( aDados, {"DATACA"	, dDatAcat } )
AaDd( aDados, {"TP_CLIENTE"	, "XML" } )											//Tipo de Transacao
AaDd( aDados, {"CODLDP"		, If (!empty(cCodldp),cCodldp,If(PLSOBRPRDA(),PLSRETLDP(9),PLSRETLDP(2))) } )	//Local de Digitacao

AaDd( aDados, {"IMPXML"		, lImpXml } )  										//aqui ele define se vai gravar a guia somente ou se vai ter liberacao...

AaDd( aDados, {"AUDEMP"		, .T. } )  											//Critica da operadora se manda para auditoria
AaDd( aDados, {"GERSEN"		, Iif(lInter .Or. lEvolu ,.F.,.T.) } )				//Gerar senha de autorizacao
AaDd( aDados, {"TPGRV"		, "4" } )											//Tipo de Gravacao
AaDd( aDados, {"TIPOMAT"   	, "" } )											//Matricula Procura a antiga depois a nova
AaDd( aDados, {"LVALOR"		, .T. } ) 											//indica que o evento sera valorizado
AaDd( aDados, {"LRETVPF"	, .T. } ) 											//indica que devera ser retornado o valor da participacao financeira
AaDd( aDados, {"LREGPAGATO"	, .F. } ) 											//indica se ira checar regra de "pagar o evento no ato"
AaDd( aDados, {"INCAUTIE"  	, .T. } )											//Se o usuario for de intercambio e nao existir ele inclui
AaDd( aDados, {"TIPO"      	, AllTrim( cTipo ) } )								//Tipo de Guia
AaDd( aDados, {"ORIGEM"    	, cOrigem } )										//Origem
AaDd( aDados, {"CHKREG"    	, .T. } ) 											//Se vai checar regras ou nao
AaDd( aDados, {"ARQIMP"		, cArqImp} ) 										//Nome do Arquivo+Data e Hora
AaDd( aDados, {"NRAOPE"		, "" } )											//Numero autorizacao operadora
AaDd( aDados, {"NRAEMP"		, "" } )    										//Numero autorizacao empresa
AaDd( aDados, {"MSG01"		, "" } )											//Mensagem 1
AaDd( aDados, {"MSG02"		, "" } )											//Mensagem 2
AaDd( aDados, {"MSG03"		, "" } )											//Mensagem 3
AaDd( aDados, {"NATJURI"	, "" } )											//Natureza juridica
AaDd( aDados, {"AREAABR"	, "" } )								 			//Abrangencia
AaDd( aDados, {"INTERN" 	, lInter } )										//Interncao
AaDd( aDados, {"EVOLU"	, lEvolu } )										//Evolucao (Prorrogacao)
AaDd( aDados, {"HORIND" 	, lHonor } )										//Honorario Individual
AaDd( aDados, {"RESINT" 	, lResInt } )										//Resumo de Internacao
AaDd( aDados, {"LNMUDF" 	, .F. } )										//Se nao muda fase para processamento de XML
AaDd( aDados, {"TIPGUI" 	, cTipGui } )


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Data e hora																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ExistBlock("PLSXMLDAT")
	aRetTag := ExecBlock( "PLSXMLDAT",.F.,.F.,{cGuia} )
	cData 	:= PLSPCONGR(aRetTag[1],cGuia+AllTrim(aRetTag[2]),aMatM,nil,.F.,nil,nil,cCodPeg)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se entrou no ponto de entrada mais nao retornou nada 					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cTipo == "1" .And. Empty(cData)
	cData := PLSPCONGR("DATAATENDIMENTO",cGuia + "\DADOSATENDIMENTO\DATAATENDIMENTO",aMatM,nil,.F.,nil,nil,cCodPeg)
EndIf

If cTipo $ "1,2" .Or. (cTipo == "3" .And. cOrigem == "2") .Or. lHonor
	If Empty(cData)
		cData := PLSPCONGR("DATAEXECUCAO",cGuia + "\PROCEDIMENTOSEXECUTADOS\PROCEDIMENTOEXECUTADO",aMatM,nil,nil,nil,nil,cCodPeg)
		If Empty(cData)
			cData := PLSPCONGR("DATAEXECUCAO",cGuia + "\OUTRASDESPESAS\DESPESA\SERVICOSEXECUTADOS",aMatM,nil,nil,nil,nil,cCodPeg)
		EndIf
		If Empty(cData)
			cData := PLSPCONGR("DATASOLICITACAO",cGuia,aMatM,nil,nil,.F.,nil,cCodPeg)
		EndIf
		If Empty(cData)
			cData := PLSPCONGR("DATAEMISSAOGUIA",cGuia,aMatM,nil,nil,.F.,nil,cCodPeg)
		EndIf
	EndIf
	If Empty(cData)
		cHora := PLSPCONGR("DATAREGISTROTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,nil,nil,cCodPeg)
	EndIf
	If Empty(cHora)
		cHora := PLSPCONGR("HORAREGISTROTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,nil,nil,cCodPeg)
	EndIf
Else
	cData := PLSPCONGR("DATAINICIOFATURAMENTO",cGuia + "\DADOSINTERNACAO",aMatM,nil,nil,nil,nil,cCodPeg)
	cHora := PLSPCONGR("HORAINICIOFATURAMENTO",cGuia + "\DADOSINTERNACAO",aMatM,nil,nil,nil,nil,cCodPeg)
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Data e Hora do Atendimento												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(cHora)>8
	cHora := SubStr(cHora,1,8)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Mesmo pegando a data no tratamento acima nao deixo atribuir para a matrizЁ
//Ё pois a data correta e vai ser retirada da tag DADOSATENDIMENTO 		 	Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cTipo <> "1"
	AaDd( aDados, {"DATPRO", PLSAJUDAT(cData) } )
EndIf
AaDd( aDados, {"HORAPRO", cHora } )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Numero da guia principal												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cTipo == "2"
	cGuiPri := PLSPCONGR("GUIAPRINCIPAL,NUMEROGUIAPRESTADOR",cGuia + "\CABECALHOGUIA\",aMatM,nil,nil,nil,nil,cCodPeg)
ElseIf cTipo == "3" .AND. lEvolu
	cGuiPri := PLSPCONGR("NRGUIAREFERENCIADA",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)
EndIf

AaDd( aDados, {"GUIPRI" , cGuiPri  } )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Identificador da guia													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lEvolu
	cNumImp 	:= PLSPCONGR("NUMEROGUIAPRESTADOR",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)
	cNumEvo 	:= PLSPCONGR("NUMEROGUIAPRESTADOR",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)

	cNumImpOp 	:= PLSPCONGR("NUMEROGUIAOPERADORA",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)
	cNumEvoOp 	:= PLSPCONGR("NUMEROGUIAOPERADORA",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)

	If !Empty(cNumImpOp)
		cNumImp := cNumImpOp
	EndIf

	If !Empty(cNumEvoOp)
		cNumEvo := cNumEvoOp
	EndIf
Else
	cNumImp		:= PLSPCONGR("NUMEROGUIAPRESTADOR",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)
	cNumImpOp	:= PLSPCONGR("NUMEROGUIAOPERADORA",cGuia,aMatM,nil,nil,nil,nil,cCodPeg)
	If Empty(cNumImp) .AND. cTipo = "1"
		cNumImp		:= PLSPCONGR("NUMEROGUIAPRESTADOR",cGuia+ "\CABECALHOCONSULTA",aMatM,nil,nil,nil,nil,cCodPeg)
	EndIf
	If Empty(cNumImp) .AND. cTipo = "2"
		cNumImp		:= PLSPCONGR("NUMEROGUIAPRESTADOR",cGuia+ "\CABECALHOSOLICITACAO",aMatM,nil,nil,nil,nil,cCodPeg)
		If Empty(cNumImp)
			cNumImp		:= PLSPCONGR("NUMEROGUIAPRESTADOR",cGuia+ "\CABECALHOGUIA",aMatM,nil,nil,nil,nil,cCodPeg)
		EndIf
	EndIf
	If Empty(cNumImp) .AND. cTipo = "3"
		cNumImp		:= PLSPCONGR("NUMEROGUIAPRESTADOR",cGuia+ "\CABECALHOGUIA",aMatM,nil,nil,nil,nil,cCodPeg)
	EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Numero da Senha de autorizacao											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If (cTipo == "2" .Or. cTipo == "3") .And. cOrigem == "1"

		cNumSen := PLSPCONGR("SENHA",cGuia+"\DADOSAUTORIZACAO",aMatM,nil,nil,nil,nil,cCodPeg)

		If cTipGui $ "02"
			If Empty(cNumSen) .and. !Empty(cNumImpOp)
				cNumSen := cNumImpOp
			Endif
		Endif

	EndIf
EndIf
If GetNewPar("MV_PLSNUIM",.F.)   // Pega o numero da operado ao inves da prestadora para gravaГЦo
	cNumImp := cNumImpOp
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pega a solicitacao de internacao										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lResInt
//este parametro indica se a operadora vai trabalhar com a senha ou com nro de autorizacao na internacao
	If GetNewPar("MV_PLSENIN",'1') == '1'
		cNumSen := PLSPCONGR("NUMEROGUIASOLICITACAOINTERNACAO",cGuia,aMatM,,.T.,nil,nil,cCodPeg)
		If Empty(cNumSen)
			cSlvTag := "\DADOSAUTORIZACAO"
			cNumSen := PLSPCONGR("SENHA",cGuia+cSlvTag,aMatM,nil,nil,nil,nil,cCodPeg)
		Endif
	Else
		cSlvTag := "\DADOSAUTORIZACAO"
		cNumSen := PLSPCONGR("SENHA",cGuia+cSlvTag,aMatM,nil,nil,nil,nil,cCodPeg)
		If Empty(cNumSen)
			cNumSen := PLSPCONGR("NUMEROGUIASOLICITACAOINTERNACAO",cGuia,aMatM,,.T.)
		Endif
	Endif
EndIf
If lHonor
	If Empty(cNumSen)
		If !Empty(cGuiPri)
			cNumSen := cGuiPri
		Endif
		If Empty(cNumSen)
			cNumSen := PLSPCONGR("SENHA",cGuia,aMatM,,.T.)
		EndIf
	Endif
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Codigo da Operadora ORIGEM												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//PLAJUSTRDA(PVLRTAGXML(ADADOSUNIC, '[%\ORIGEM\IDENTIFICACAOPRESTADOR\CNPJ,
//\ORIGEM\IDENTIFICACAOPRESTADOR\CPF,
//\ORIGEM\IDENTIFICACAOPRESTADOR\CODIGOPRESTADORNAOPERADORA%]'))

cRdaOri := AllTrim( PLSPCONGR("CPF,CNPJ,CODIGOPRESTADORNAOPERADORA","CABECALHO\ORIGEM\IDENTIFICACAOPRESTADOR",aMatC,nil,nil,nil,nil,cCodPeg) )
If Len(alltrim(cRdaOri)) == TamSX3("BAU_CODIGO")[1]
	nIdx 	 := 1
Else
	cRdaOri := cRdaOri+Space( TamSX3("BAU_CPFCGC")[1]-Len(cRdaOri) )
	nIdx 	:= 4
EndIf
If Empty(cRdaOri)
	xRdaOri  := PLSPCONGR("CODIGOPRESTADORNAOPERADORA","CABECALHO\ORIGEM\IDENTIFICACAOPRESTADOR",aMatC)
	cRdaOri  := xRdaOri
	If Len(alltrim(xRdaOri)) > TamSX3("BAU_CODIGO")[1]//se eh maior significa que o prestador mandou o cnpj na TAG  de codigo
		nIdx 	 := 4
	Else
		cRdaOri := padr(cRdaOri,6)
		nIdx 	 := 1
	Endif
EndIf


If !Empty(cRdaOri)
	BAW->(DbSetOrder(3))
	cRdaAnt := cRdaOri+Space( TamSX3("BAW_CODANT")[1]-Len(cRdaOri) )
	If BAW->(MsSeek(xFilial("BAW")+cOpeMov+cRdaAnt))
		cRdaOri := BAW->BAW_CODIGO
		nIdx 	:= 1
	Endif
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё RDA																		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSIVRDA(cRdaOri,nIdx,,aDados)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ponto de entrada														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSXPROF("R",cRdaOri,"1",cNumImp,cOrigem,nIdx,cData,cHora,,aDados,aMatC)
If BAU->( Found() )
	cRdaOri	  := BAU->BAU_CODIGO
	cNomRda   := AllTrim(BAU->BAU_NOME)
	cTpCab 	  := AllTrim(BAU->BAU_TIPPE)
	cCCCab	  := AllTrim(BAU->BAU_CPFCGC)
	cTipPOr	  := AllTrim(BAU->BAU_TIPPRE)
Else
	cRdaOri	  := GetNewPar("MV_PLSRDAG",'999999')
	cNomRda   := AllTrim(Posicione("BAU",1,xFilial("BAU")+GetNewPar("MV_PLSRDAG",'999999'),"BAU_NOME"))
	cTpCab 	  := AllTrim(BAU->BAU_TIPPE)
	cCCCab	  := AllTrim(BAU->BAU_CPFCGC)
	cTipPOr	  := AllTrim(BAU->BAU_TIPPRE)
Endif
cRdaGuia := cRdaOri
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Informacoes complementares para processamento no plsxmov				 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(cRdaOri)
	AaDd( aDados, {"RDAORI" , cRdaOri } )
	AaDd( aDados, {"ORINME" , cNomRda } )
	AaDd( aDados, {"ORITPE" , cTpCab } )
	AaDd( aDados, {"ORIDOC" , cCCCab } )
	cNomRda := ""
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Codigo da Operadora DESTINO												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRegAns   := PLSPCONGR("REGISTROANS","CABECALHO\DESTINO",aMatC,nil,nil,nil,nil,cCodPeg)
cCnpjPres := PLSPCONGR("CNPJ","CABECALHO\DESTINO\IDENTIFICACAOPRESTADOR",aMatC)
If !Empty(cRegAns)
	BA0->( DbSetOrder(5) ) //BA0_FILIAL+BA0_SUSEP
	If BA0->( MsSeek( xFilial("BA0")+cRegAns ) )
		cOpeMov := BA0->(BA0_CODIDE+BA0_CODINT)
		AaDd( aDados, { "OPEMOV", cOpeMov } )
		AaDd( aDados, { "OPEINT", cOpeMov } )
	Else
		AaDd( aDados, { "OPEMOV", PlsIntPad() } )
		AaDd( aDados, { "OPEINT", PlsIntPad() } )
	EndIf
Elseif !Empty(cCnpjPres)   /// pega pelo CNPJPAGADOR
	BA0->( DbSetOrder(4) ) //BA0_FILIAL+BA0_SUSEP
	If BA0->( MsSeek( xFilial("BA0")+cCnpjPres ) )
		cOpeMov := BA0->(BA0_CODIDE+BA0_CODINT)
		AaDd( aDados, { "OPEMOV", cOpeMov } )
		AaDd( aDados, { "OPEINT", cOpeMov } )

	Else
		AaDd( aDados, { "OPEMOV", PlsIntPad() } )
		AaDd( aDados, { "OPEINT", PlsIntPad() } )
	EndIf
Else
	AaDd( aDados, { "OPEMOV", PlsIntPad() } )
	AaDd( aDados, { "OPEINT", PlsIntPad() } )
Endif
nOrdemBAQ:= 1 // TRATAMENTO PARA O SETORDER DA BAQ ANTES ESTAVA VINDO CBOS AGORA ESPECIALIDADE
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Rda e Profissiciona executante de cada guia								 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Do Case
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Consulta																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Case cTipo == "1"
	cNomCont := AllTrim( PLSPCONGR("NOMECONTRATADO",cGuia+"\CONTRATADOEXECUTANTE",aMatM,nil,.F.,nil,nil,cCodPeg) )
	cCodRP 	 := AllTrim( PLSPCONGR("CPFCONTRATADO,CNPJCONTRATADO",cGuia+"\CONTRATADOEXECUTANTE",aMatM,nil,.T.,nil,nil,cCodPeg) )
	cCodRP 	 := cCodRP+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCodRP) )
	nIdx 	 := 4
	If Empty(cCodRP)
		xRdaOri  := PLSPCONGR("CODIGOPRESTADORNAOPERADORA",cGuia+"\CONTRATADOEXECUTANTE",aMatM,,.F.,nil,nil,cCodPeg)
		cRdaOri  := xRdaOri
		If Len(alltrim(xRdaOri)) > TamSX3("BAU_CODIGO")[1]
			nIdx 	 := 4
		Else
			cRdaOri := padr(cRdaOri,6)
			nIdx 	 := 1
		Endif
	EndIf

	If !Empty(cCodRP)
		PLSIVRDA(cCodRP,nIdx,"E",aDados)
		PLSXPROF("R",cCodRP,"2",cNumImp,cOrigem,nIdx,cData,cHora,"E",aDados,aMatC)
	EndIf

	If BAU->( Found() ) .AND. !Empty(cCodRP)
		cCodRP	  := BAU->BAU_CODIGO
		cNomRda	  := Alltrim(BAU->BAU_NOME)
	Else
		cCodRP	  := cRdaOri
	Endif
	cRdaGuia := cCodRP
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Local de Atendimento													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cSigla 	:= PLSPCONGR("CONSELHOPROFISSIONAL",cGuia+"\PROFISSIONALEXECUTANTE",aMatM,,.F.,nil,nil,cCodPeg)
	cVincBkp	:= PLSVARVINC('26', , STRZERO(VAL(cSigla),2))
	If !Empty(cVincBkp)
		cSigla := cVincBkp
	EndIf
	cCrm 	:= PLSPCONGR("NUMEROCONSELHOPROFISSIONAL",cGuia+"\PROFISSIONALEXECUTANTE",aMatM,,.F.,nil,nil,cCodPeg)
	cUf 	:= PLSPCONGR("UF",cGuia+"\PROFISSIONALEXECUTANTE",aMatM,,.T.,nil,nil,cCodPeg)
	cVincBkp	:= PLSVARVINC('59', nil, cUf)
	If !Empty(cVincBkp)
		cUf := cVincBkp
	EndIf

	cNome   := PLSPCONGR("NOMEPROFISSIONAL",cGuia+"\PROFISSIONALEXECUTANTE",aMatM,,.F.,nil,nil,cCodPeg)

	If Empty(cCbosExe)
		cCbosExe:= PLSPCONGR("CBOS",cGuia+"\PROFISSIONALEXECUTANTE",aMatM,nil,.T.,.F.,nil,cCodPeg)
	Endif
	
	If Empty(cEspPro)
		cEspPro	:= PLSVARVINC('24', 'BAQ', cCbosExe)
	Endif

	cCbos := cCbosExe

	nIdx 	:= 4
	
	PLSIVPRO("",cSigla,cCrm,cUf,nIdx,"E",aDados,nil,cCbos)
	PLSXSCU("",cSigla,cCrm,cUf,"E",aDados,nil,nil,cNome,cCbos,cData)

	If BB0->( Found() )
		cSlgRda := BB0->BB0_CODSIG //Sigla
		cCrmRda := BB0->BB0_NUMCR  //Numero
		cEstRda := BB0->BB0_ESTADO //Estado
		cNomPre := BB0->BB0_NOME
	EndIf

	BAQ->(DbSetORder(nOrdemBAQ))
	If !Empty(cCbos) .and. !Empty(cCodRP)
		If BAQ->( MsSeek( xFilial("BAQ")+cOpeMov+cCbos ) )
			If !Empty(cCodRP)
				aEsp := CBOSRda(cRdaGuia,PlsIntPad(),BAQ->BAQ_CODESP,cData,cCbos)
				If aEsp[1]
					AaDd( aDados, {"CODESP" , aEsp[3] } )
				EndIf
			EndIf
		Endif
	Endif

//sadt
Case cTipo == "2"

	If cOrigem == "1"
		cNomCont := AllTrim( PLSPCONGR("NOMECONTRATADO",cGuia+"\DADOSEXECUTANTE\CONTRATADOEXECUTANTE",aMatM,nil,.F.,nil,nil,cCodPeg) )
		cCodRP   := AllTrim( PLSPCONGR("CPFCONTRATADO,CNPJCONTRATADO",cGuia+"\DADOSEXECUTANTE\CONTRATADOEXECUTANTE",aMatM,,.F.,nil,nil,cCodPeg) )
	Else
		cNomCont := AllTrim( PLSPCONGR("NOMECONTRATADO",cGuia+"\DADOSSOLICITANTE\CONTRATADOSOLICITANTE	",aMatM,,.F.,nil,nil,cCodPeg) )
		cCodRP 	 := AllTrim( PLSPCONGR("CPFCONTRATADO,CNPJCONTRATADO",cGuia+"\DADOSSOLICITANTE\CONTRATADOSOLICITANTE",aMatM,,.F.,nil,nil,cCodPeg) )
	EndIf
	cCodRP := cCodRP+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCodRP) )
	nIdx 	:= 4
	If Empty(cCodRP)
		If cOrigem == "1"
			cCodRP := PLSPCONGR("CODIGOPRESTADORNAOPERADORA",cGuia+"\DADOSEXECUTANTE\CONTRATADOEXECUTANTE",aMatM,,.F.,nil,nil,cCodPeg)
		Else
			cCodRP := PLSPCONGR("CODIGOPRESTADORNAOPERADORA",cGuia+"\DADOSSOLICITANTE\CONTRATADOSOLICITANTE",aMatM,,.F.,nil,nil,cCodPeg)

			If Empty(cCbosSol)
				cCbosSol:= AllTrim( PLSPCONGR("CBOS",cGuia+"\DADOSSOLICITANTE\PROFISSIONALSOLICITANTE",aMatM,,.F.,nil,nil,cCodPeg) )
			Endif
		
			cCbos := cCbosSol
			
			cSigla := PLSPCONGR("CONSELHOPROFISSIONAL",cGuia+"\DADOSSOLICITANTE\PROFISSIONALSOLICITANTE",aMatM,,.F.,.F.,nil,cCodPeg)
			cVincBkp	:= PLSVARVINC('26', , STRZERO(VAL(cSigla),2))
			If !Empty(cVincBkp)
				cSigla := cVincBkp
				cVincBkp := ""
			EndIf
			cCrm 	:= PLSPCONGR("NUMEROCONSELHOPROFISSIONAL",cGuia+"\DADOSSOLICITANTE\PROFISSIONALSOLICITANTE",aMatM,,.F.,.F.,nil,cCodPeg)
			cUf 	:= PLSPCONGR("UF",cGuia+"\DADOSSOLICITANTE\PROFISSIONALSOLICITANTE",aMatM,,.T.,.F.,nil,cCodPeg)
			cVincBkp	:= PLSVARVINC('59', nil, cUf)
			If !Empty(cVincBkp)
				cSigla := cVincBkp
			EndIf

		EndIf
		nIdx := 1
	EndIf
	PLSIVRDA(cCodRP,nIdx,,aDados)
	PLSXPROF("R",cCodRP,"5",cNumImp,cOrigem,nIdx,cData,cHora,,aDados,aMatC)

	If BAU->( Found() )
		cConPrEx := BAU->BAU_CODIGO
		cNomRdEx := BAU->BAU_NOME
	Else
		cConPrEx := ""
		cNomRdEx := ""
	Endif

	If cOrigem == "1"

		nIdx 	:= 4
		cCodPCPL := ""

		cCodRP 	:= 	 AllTrim( PLSPCONGR("CPFCONTRATADO,CNPJCONTRATADO",cGuia+"\DADOSEXECUTANTE\CONTRATADOEXECUTANTE",aMatM,,.F.,nil,nil,cCodPeg) )
		cCodRP 	:= cCodRP+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCodRP) )
		cNome 		:= 	 AllTrim( PLSPCONGR("NOMECONTRATADO",cGuia+"\DADOSEXECUTANTE\CONTRATADOEXECUTANTE",aMatM,,.F.,nil,nil,cCodPeg) )

		nIdx 	:= 3

		If Empty(cCodRP)
			cCodRP 	:= PLSPCONGR("CODIGOPRESTADORNAOPERADORA",cGuia+"\DADOSEXECUTANTE\CONTRATADOEXECUTANTE",aMatM,,.F.,nil,nil,cCodPeg)
			nIdx	:= 1
			//significa que o meu cliente me mandou o BAU_CODRDA no CODIGOPRESTADORNAOPERADORA
			If Len(alltrim(cCodRP)) == 6
				nOrdBAU := BAU->(IndexOrd())
				nRecBAU := BAU->(Recno())
				BAU->(DbSetOrder(1))
				If  BAU->(MsSeek(xFilial("BAU")+padr(cCodRP,6))) .and. !Empty(BAU->BAU_CODBB0)
					cCodRP := BAU->BAU_CODBB0
				Endif
				BAU->(DbGoTo(nRecBAU))
				BAU->(DbSetOrder(nOrdBAU))
			Endif
		EndIf

		PLSIVPRO("",'','','',nIdx,"E",aDados,nil,cCbos)
		PLSXSCU("",'','','',"E",aDados,nil,nil,cNome,cCbos,cData,aMatM)

		If BB0->( Found() )
			cCodPCPL := BB0->BB0_CODIGO
		Else
			cCodPCPL := ""
		Endif

		If !Empty(cCodPCPL)
			If BB0->( Found() )
				cCodRP  := PLSRETDAD( aDados,"CODRDA","" )
				cNomRda := PLSRETDAD( aDados,"NOMRDA","" )
				cSlgRda := BB0->BB0_CODSIG
				cCrmRda := BB0->BB0_NUMCR
				cEstRda := BB0->BB0_ESTADO
				cNomPre := BB0->BB0_NOME

				cCodBAU := ""
				cEspExe := ""
				nRecBAU := BAU->(Recno())
				nOrdBAU := BAU->(IndexOrd())
				BAU->(DbSetOrder(5))
				If BAU->(MsSeek(xFilial("BAU")+BB0->BB0_CODIGO))
					cCodBAU := BAU->BAU_CODBB0
					If PlsAliasExi("BQ1") .and. !Empty(cCbos)
						BAQ->(DbSetOrder(nOrdemBAQ))
						If BAQ->( MsSeek( xFilial("BAQ")+PlsIntPad()+cCbos ) )
							BQ1->(DbSetOrder(1))
							If BQ1->(MsSeek(xFilial("BQ1")+BB0->BB0_CODIGO+BAQ->BAQ_CODESP))
								cEspExe := BAQ->BAQ_CODESP
							Endif
						Endif
					Endif
				Endif
				BAU->(DbGoTo(nRecBAU))
				BAU->(DbSetOrder(nOrdBAU))

				aSlvBWT := aClone(aMatBWT)
				lEntrou := .F.
				while ( nPos := aScan( aMatBWT,{ |x|x[3]=='12' } ) ) > 0
					AaDd( aTpPRec,{ aMatBWT[nPos,2],If(Empty(cConPrEx),cCodRP,cConPrEx),If(Empty(cNomRdEx),cNomRda,cNomRdEx),cCrmRda,cSlgRda,cEstRda,cNomPre,.T.,cCodBAU,cEspExe,PlRetUnp(aMatBWT[nPos,2]) } )
					lEntrou := .T.

					nSize := Len(aMatBWT)
					aDel(aMatBWT,nPos)
					aSize(aMatBWT,nSize-1)
				Enddo
				If !lEntrou
					AaDd( aTpPRec,{ GetNewPar("MV_PLSNAPL","O"),If(Empty(cConPrEx),cCodRP,cConPrEx),If(Empty(cNomRdEx),cNomRda,cNomRdEx),cCrmRda,cSlgRda,cEstRda,cNomPre,.T.,cCodBAU,cEspExe,PlRetUnp(GetNewPar("MV_PLSNAPL","O"))  } )
				EndIf

				aMatBWT := aClone(aSlvBWT)
				AaDd( aDados, {"ATPARG" , aTpPRec } )
				aTpPRec := {}

				cNomRda := ""
				cCrmRda := ""
				cSlgRda := ""
				cEstRda := ""
				cNomPre := ""
			EndIf
		EndIf

		If !Empty(cCbos)
			BAQ->(DbSetORder(nOrdemBAQ))
			If BAQ->( MsSeek( xFilial("BAQ")+PlsIntPad()+cCbos ) )
				If !Empty(cRdaOri)
					aEsp := CBOSRda(cRdaGuia,cOpeMov,BAQ->BAQ_CODESP,cData,cCbos)
					If aEsp[1]
						AaDd( aDados, {"CODESP" , aEsp[3] } )
					EndIf
				EndIf
			Endif
		EndIf

		cSigla 	:= PLSPCONGR("CONSELHOPROFISSIONAL",cGuia+"\DADOSSOLICITANTE\PROFISSIONALSOLICITANTE",aMatM,nil,.F.,nil,nil,cCodPeg)
		cVincBkp	:= PLSVARVINC('26', , STRZERO(VAL(cSigla),2))
		If !Empty(cVincBkp)
			cSigla := cVincBkp
		EndIf
		cCrm 	:= PLSPCONGR("NUMEROCONSELHOPROFISSIONAL",cGuia+"\DADOSSOLICITANTE\PROFISSIONALSOLICITANTE",aMatM,nil,.F.,nil,nil,cCodPeg)
		cUf 	:= PLSPCONGR("UF",cGuia+"\DADOSSOLICITANTE\PROFISSIONALSOLICITANTE",aMatM,nil,.T.,nil,nil,cCodPeg)
		cVincBkp	:= PLSVARVINC('59', nil, cUf)
		If !Empty(cVincBkp)
			cUf := cVincBkp
		EndIf
		cNome	:= PLSPCONGR("NOMEPROFISSIONAL",cGuia+"\DADOSSOLICITANTE\PROFISSIONALSOLICITANTE",aMatM,nil,.F.,nil,nil,cCodPeg)

		If Empty(cCbosSol)
			cCbosSol:= PLSPCONGR("CBOS",cGuia+"\DADOSSOLICITANTE\PROFISSIONALSOLICITANTE",aMatM,nil,.F.,.F.,nil,cCodPeg)
		Endif
	
		cCbos := cCbosSol

		nIdx 	:= 4

		PLSIVPRO("",cSigla,cCrm,cUf,nIdx,"S",aDados,.F.,cCbos )
		PLSXSCU("",cSigla,cCrm,cUf,"S",aDados,nil,.F.,cNome,cCbos,cData,aMatM )

	ElseIf cOrigem == "2"
		//cIdenfic := "DADOSSOLICITANTE\PROFISSIONALSOLICITANTE" NцO TEM ENDEREгO NA TISS 3.0

		cSigla 	:= PLSPCONGR("CONSELHOPROFISSIONAL",cGuia+"\DADOSSOLICITANTE\PROFISSIONALSOLICITANTE",aMatM,nil,.F.,nil,nil,cCodPeg)
		cVincBkp	:= PLSVARVINC('26', , STRZERO(VAL(cSigla),2))
		If !Empty(cVincBkp)
			cSigla := cVincBkp
		EndIf
		cCrm 	:= PLSPCONGR("NUMEROCONSELHOPROFISSIONAL",cGuia+"\DADOSSOLICITANTE\PROFISSIONALSOLICITANTE",aMatM,nil,.F.,nil,nil,cCodPeg)
		cUf 	:= PLSPCONGR("UF",cGuia+"\DADOSSOLICITANTE\PROFISSIONALSOLICITANTE",aMatM,nil,.F.,nil,nil,cCodPeg)
		cVincBkp	:= PLSVARVINC('59', nil, cUf)
		If !Empty(cVincBkp)
			cUf := cVincBkp
		EndIf
		cNome	:= PLSPCONGR("NOMEPROFISSIONAL",cGuia+"\DADOSSOLICITANTE\PROFISSIONALSOLICITANTE",aMatM,nil,.F.,nil,nil,cCodPeg)
		
		If Empty(cCbosSol)
			cCbosSol:= PLSPCONGR("CBOS",cGuia+"\DADOSSOLICITANTE\PROFISSIONALSOLICITANTE",aMatM,nil,.F.,.F.,nil,cCodPeg)
		Endif
	
		cCbos := cCbosSol
		
		nIdx 	:= 4

		PLSIVPRO("",cSigla,cCrm,cUf,nIdx,"S",aDados,.T.,cCbos )
		PLSXSCU("",cSigla,cCrm,cUf,"S",aDados,nil,.T.,cNome,cCbos,cData )

		cBAUSol := ""
		//tratamento para pegar a especialidade do solicitante
		If BB0->( Found() )
			nRecBAU := BAU->(Recno())
			nOrdBAU := BAU->(IndexOrd())
			BAU->(DbSetOrder(5))
			If BAU->(MsSeek(xFilial("BAU")+BB0->BB0_CODIGO))
				cBAUSol := BAU->BAU_CODIGO
			Endif
			BAU->(DbGoTo(nRecBAU))
			BAU->(DbSetOrder(nOrdBAU))
		EndIf

		If !Empty(cCbos)
			BAQ->(DbSetORder(nOrdemBAQ))
			If BAQ->( MsSeek( xFilial("BAQ")+PlsIntPad()+cCbos ) )
				If BAU->( Found() ) .or. !Empty(cBAUSol)
					aEsp := CBOSRda(If(!Empty(cBAUSol),cBAUSol,cRdaGuia),PlsIntPad(),BAQ->BAQ_CODESP,cData,cCbos)
					If aEsp[1]
						AaDd( aDados, {"CODESP" , aEsp[3] } )
					EndIf
				EndIf
			Endif
		EndIf
	EndIf


Case cTipo == "3" .And. !lHonor

	If cOrigem == "1"
		cNomCont := ""//AllTrim( PLSPCONGR("NOMECONTRATADO",cGuia+"\IDENTIFICACAOEXECUTANTE",aMatM,,.T.,nil,nil,cCodPeg) )
		cCodRP 	 := AllTrim( PLSPCONGR("CPFCONTRATADO,CNPJCONTRATADO",cGuia+"\DADOSEXECUTANTE\CONTRATADOEXECUTANTE",aMatM,,.F.,nil,nil,cCodPeg) )
	Else
		cNomCont := AllTrim( PLSPCONGR("NOMEPROFISSIONAL",cGuia+"\IDENTIFICACAOSOLICITANTE\DADOSPROFISSIONALCONTRATADO",aMatM,,.F.,nil,nil,cCodPeg) )
		cCodRP 	 := AllTrim( PLSPCONGR("CPFCONTRATADO,CNPJCONTRATADO",cGuia+"\IDENTIFICACAOSOLICITANTE\DADOSCONTRATADO",aMatM,,.F.,nil,nil,cCodPeg) )
	EndIf
	cCodRP := cCodRP+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCodRP) )
	nIdx := 4

	If Empty(cCodRP)
		If cOrigem == "1"
			cCodRP := AllTrim( PLSPCONGR("CODIGOPRESTADORNAOPERADORA",cGuia+"\DADOSEXECUTANTE\CONTRATADOEXECUTANTE",aMatM,,.F.,nil,nil,cCodPeg) )
		Else
			cCodRP := PLSPCONGR("CODIGOPRESTADORNAOPERADORA",cGuia+"\IDENTIFICACAOSOLICITANTE\DADOSCONTRATADO",aMatM,,.F.,nil,nil,cCodPeg)
		EndIf
		nIdx := 1
	EndIf

	PLSIVRDA(cCodRP,nIdx,,aDados)
	PLSXPROF("R",cCodRP,"5",cNumImp,cOrigem,nIdx,cData,cHora,,aDados,aMatC)

	If BAU->( Found() )
		cCodRP	  := BAU->BAU_CODIGO
		cNomRda   := AllTrim(BAU->BAU_NOME)
	Else
		cCodRP	  := cRdaOri
		cNomRda   := AllTrim(Posicione("BAU",1,xFilial("BAU")+GetNewPar("MV_PLSRDAG",'999999'),"BAU_NOME"))
	EndIf
	cRdaGuia := cCodRP

	If cOrigem == "2"

		cSigla 	:= PLSPCONGR("CONSELHOPROFISSIONAL",cGuia+"\IDENTIFICACAOSOLICITANTE\DADOSPROFISSIONALCONTRATADO",aMatM,,.F.,nil,nil,cCodPeg)
		cVincBkp	:= PLSVARVINC('26', , STRZERO(VAL(cSigla),2))
		If !Empty(cVincBkp)
			cSigla := cVincBkp
		EndIf
		cCrm 	:= PLSPCONGR("NUMEROCONSELHOPROFISSIONAL",cGuia+"\IDENTIFICACAOSOLICITANTE\DADOSPROFISSIONALCONTRATADO",aMatM,,.F.,nil,nil,cCodPeg)
		cUf 	:= PLSPCONGR("UF",cGuia+"\IDENTIFICACAOSOLICITANTE\DADOSPROFISSIONALCONTRATADO",aMatM,,.T.,nil,nil,cCodPeg)
		cVincBkp	:= PLSVARVINC('59', nil, cUf)
		If !Empty(cVincBkp)
			cUf := cVincBkp
		EndIf
		cNome	:= PLSPCONGR("NOMEPROFISSIONAL",cGuia+"\IDENTIFICACAOSOLICITANTE\DADOSPROFISSIONALCONTRATADO",aMatM,,.F.,nil,nil,cCodPeg)
		
		If Empty(cCbosSol)
			cCbosSol:= PLSPCONGR("CBOS",cGuia+"\IDENTIFICACAOSOLICITANTE\DADOSPROFISSIONALCONTRATADO",aMatM,nil,.F.,.F.,nil,cCodPeg)
		Endif
		
		cCbos := cCbosSol
		
		nIdx	:= 4

		PLSIVPRO("",cSigla,cCrm,cUf,nIdx,"S",aDados,nil,cCbos)
		PLSXSCU("",cSigla,cCrm,cUf,"S",aDados,nil,NIL,cNome,cCbos,cData)
		cBAUSol := ""
		//tratamento para pegar a especialidade do solicitante
		If BB0->( Found() )
			nRecBAU := BAU->(Recno())
			nOrdBAU := BAU->(IndexOrd())
			BAU->(DbSetOrder(5))
			If BAU->(MsSeek(xFilial("BAU")+BB0->BB0_CODIGO))
				cBAUSol := BAU->BAU_CODIGO
			Endif
			BAU->(DbGoTo(nRecBAU))
			BAU->(DbSetOrder(nOrdBAU))
		EndIf

		If !Empty(cCbos)  .and. (!Empty(cCodRP) .or. !Empty(cBAUSol))
			BAQ->(DbSetORder(nOrdemBAQ))
			If BAQ->( MsSeek( xFilial("BAQ")+PlsIntPad()+cCbos ) )
				If BAU->( Found() )
					aEsp := CBOSRda(If(!Empty(cBAUSol),cBAUSol,cRdaOri),PlsIntPad(),BAQ->BAQ_CODESP,cData,cCbos)
					If aEsp[1]
						AaDd( aDados, {"CODESP" , aEsp[3] } )
					EndIf
				EndIf
			Endif
		EndIf
	EndIf

Case cTipo == "3" .And. lHonor

	aTpPRec := {}
	cNomCont 	:= AllTrim( PLSPCONGR("NOMECONTRATADOEXECUTANTE",cGuia+"\DADOSCONTRATADOEXECUTANTE",aMatM,nil,.F.,nil,nil,cCodPeg) )
	cCodRP 	:= PLSPCONGR("CODIGONAOPERADORA",cGuia+"\DADOSCONTRATADOEXECUTANTE",aMatM,nil,.F.,nil,nil,cCodPeg)
//cCodRP 	 := AllTrim( PLSPCONGR("CPF,CNPJ,CODIGOPRESTADORNAOPERADORA",cGuia+"\CONTRATADOEXECUTANTE\IDENTIFICACAO",aMatM,nil,.T.,nil,nil,cCodPeg) )
//cCodRP 	 := cCodRP+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCodRP) )
	nIdx 	 := 1

	//Copiei a mesma logica do PLSA973L. Mudo o indice para procurar no BAU pelo CPF/CNPJ
	If Len(alltrim(cCodRP)) > TamSX3("BAU_CODIGO")[1]
		nIdx 	 := 4
	else
		cCodRP := padr(cCodRP,6)
	endif

	PLSIVRDA(cCodRP,nIdx,,aDados)
	PLSXPROF("R",cCodRP,"6",cNumImp,cOrigem,nIdx,cData,cHora,,aDados,aMatC)

	If BAU->( Found() )
		cCodRP	  := BAU->BAU_CODIGO
		cNomRda   := AllTrim(BAU->BAU_NOME)
	Else
		cCodRP	  := cRdaOri
		cNomRda   := AllTrim(Posicione("BAU",1,xFilial("BAU")+GetNewPar("MV_PLSRDAG",'999999'),"BAU_NOME"))
	EndIf
	cRdaGuia := cCodRP

//cIdenfic := "CONTRATADOEXECUTANTE" NAO TEM ENDEREгO NA TISS 3.0

EndCase

//Tratamento para substituir o CNPJ/CPF do prestador pelo codigo do sistema
If Len(alltrim(cCodRP)) > 6
	nOrdBAU := BAU->(IndexOrd())
	nRecBAU := BAU->(Recno())
	BAU->(DbSetOrder(4))
	If  BAU->(MsSeek(xFilial("BAU")+cCodRP)) .And. !Empty(BAU->BAU_CODBB0)
		cCodRP := BAU->BAU_CODBB0
	Endif
	BAU->(DbGoTo(nRecBAU))
	BAU->(DbSetOrder(nOrdBAU))
Endif

//If !Empty(cIdenfic) // RETIRADO NA TISS 3.0

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados do Beneficiario													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lHonor
	cMatric  	:= PLSPCONGR("NUMEROCARTEIRA",cGuia+"\BENEFICIARIO",aMatM,nil,nil,nil,nil,cCodPeg)
	cNomeUsu 	:= PLSPCONGR("NOMEBENEFICIARIO",cGuia+"\BENEFICIARIO",aMatM,nil,nil,.F.,nil,cCodPeg)
	cAtenRN	:= PLSPCONGR("ATENDIMENTORN",cGuia+"\BENEFICIARIO",aMatM,nil,nil,.F.,nil,cCodPeg)
Else // 1, 2, 3
	cAtenRN	:= "N"
	cMatric  := PLSPCONGR("NUMEROCARTEIRA",cGuia+"\DADOSBENEFICIARIO",aMatM,nil,nil,nil,nil,cCodPeg)
	cNomeUsu := PLSPCONGR("NOMEBENEFICIARIO",cGuia+"\DADOSBENEFICIARIO",aMatM,,,.F.,nil,cCodPeg)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ponto de entrada para matricula											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ExistBlock("PLSXMLMAT")
	cMatric := ExecBlock( "PLSXMLMAT",.F.,.F.,{cMatric,cNomeUsu} )
EndIf

If !Empty(cMatric)
	AaDd( aDados, {"USUARIO" , cMatric  } )
Else
	aRetuGe := PXMLUsrGe(PlsIntPad())
	If Len(aRetuGe) > 0
		AaDd( aDados, {"USUARIO" , aRetuGe[1]  } )
	EndIf
EndIf

AaDd( aDados, {"NOMUSR" , cNomeUsu } )
AaDd( aDados, {"VIACAR" , "" } )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Procura pelo numero do impresso o numero da liberacao					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ExistBlock("PLSTMLLIB")
	cNumAut := ExecBlock( "PLSTMLLIB",.F.,.F.,{ cNumSen,cOpeMov,cCodRP,cTipo,cMatric,cGuiPri,lHonor,lEvolu } )
Else
	cNumAut := cNumSen
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se existe a solicitacao										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lResInt .Or. lHonor .Or. lEvolu
	If !Empty(cNumAut)
		BE4->( DbSetOrder(2) ) //BE4_FILIAL + BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT
		If BE4->( MsSeek( xFilial("BE4")+padr(cNumAut,18) ) )
			AaDd( aDados, { "NUMSOL", cNumAut } )
			AaDd( aDados, { "NUMPEG", BE4->( BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO ) } )
		Else
			BE4->( DbSetOrder(7) )
			If BE4->( MsSeek( xFilial("BE4")+padr(cNumAut,9) ) )
				AaDd( aDados, { "NUMSOL", cNumAut } )
				AaDd( aDados, { "NUMPEG", BE4->( BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO ) } )
			Endif
		Endif
		If BE4->(Found())
			cPadConSol	:= BE4->BE4_PADINT
			cCidSol	:= BE4->BE4_CID
			nDiasSol	:= BE4->BE4_DIASIN
		EndIf
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Numero do Lote															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cNumeLot := AllTrim(PLSPCONGR("NUMEROLOTE","\PRESTADORPARAOPERADORA\LOTEGUIAS",aMatC,nil,nil,nil,nil,cCodPeg))
cNumeSeq := AllTrim(PLSPCONGR("SEQUENCIALTRANSACAO","\CABECALHO\IDENTIFICACAOTRANSACAO",aMatC,nil,nil,nil,nil,cCodPeg))

If Empty(cNumeLot)
	cNumeLot := cNumeSeq
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados complementares													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AaDd( aDados, {"LOTGUI" , cNumeLot} )
AaDd( aDados, {"SEQTRA" , cNumeSeq} )
AaDd( aDados, {"NUMPRE"	, cNumImp } )
AaDd( aDados, {"TIPPAR"	, aTipPart } )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Consulta																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cTipCon := PLSPCONGR("TIPOCONSULTA",cGuia+"\DADOSATENDIMENTO",aMatM,nil,nil,.F.,nil,cCodPeg)
cVincBkp	:= PLSVARVINC('52', , cTipCon)
If !Empty(cVincBkp)
	cTipCon := cVincBkp
EndIf
AaDd( aDados, {"TIPCON" , cTipCon } )
If cTipo=="1"
	AaDd( aDados, {"DATPRO" , PLSAJUDAT( PLSPCONGR("DATAATENDIMENTO",cGuia+"\DADOSATENDIMENTO",aMatM,nil,.F.,nil,nil,cCodPeg) ) } )
//AaDd( aDados, {"TIPSAI" , PLSPCONGR("TIPOSAIDA",cGuia+"\DADOSATENDIMENTO",aMatM,nil,nil,.F.,nil,cCodPeg) } )
Else
	cTipCon := PLSPCONGR("TIPOCONSULTA",cGuia+"\DADOSATENDIMENTO",aMatM,nil,nil,.F.,nil,cCodPeg)
	cVincBkp	:= PLSVARVINC('52', , cTipCon)
	If !Empty(cVincBkp)
		cTipCon := cVincBkp
	EndIf
	AaDd( aDados, {"TIPCON" , cTipCon} )
	cTipAte := PLSPCONGR("TIPOATENDIMENTO",cGuia+"\DADOSATENDIMENTO",aMatM,,,.F.,nil,cCodPeg)
	cVincBkp	:= PLSVARVINC('52',, cTipAte)
	If !Empty(cVincBkp)
		cTipAte := cVincBkp
	EndIf
	AaDd( aDados, {"TIPATE" ,cTipAte  } )
EndIf

If cTipo == "2"
	AaDd( aDados, {"INDCLI" , PLSPCONGR("INDICACAOCLINICA",cGuia,aMatM,,,.F.,nil,cCodPeg) } )
	cCarAte := PLSPCONGR("CARATERATENDIMENTO",cGuia,aMatM,,,.F.,nil,cCodPeg)
	cVincBkp	:= PLSVARVINC('23',, cCarAte)
	If !Empty(cVincBkp)
		cCarAte := cVincBkp
	EndIf
	AaDd( aDados, {"TIPADM" , cCarAte } )
ElseIf cTipo == "2" // SADT ExecuГЦo
	AaDd( aDados, {"INDCLI" , PLSPCONGR("INDICACAOCLINICA",cGuia + "\DADOSSOLICITACAO",aMatM,,,.F.,nil,cCodPeg) } )
	cCarAte := PLSPCONGR("CARATERATENDIMENTO",cGuia + "\DADOSSOLICITACAO",aMatM,,,.F.,nil,cCodPeg)
	cVincBkp	:= PLSVARVINC('23',, cCarAte)
	If !Empty(cVincBkp)
		cCarAte := cVincBkp
	EndIf
	AaDd( aDados, {"TIPADM" , cCarAte } ) //AaDd( aDados, {"TIPADM" , PLSPCONGR("CARATERATENDIMENTO",cGuia + "\DADOSSOLICITACAO",aMatM,,,.F.,nil,cCodPeg) } )
ElseIf cTipo == "3" .AND. cOrigem = "2" // InternaГЦo SolicitaГЦo
	cCarAte := PLSPCONGR("CARATERATENDIMENTO",cGuia + "\DADOSINTERNACAO",aMatM,,,.F.,nil,cCodPeg)
	cVincBkp	:= PLSVARVINC('23',, cCarAte)
	If !Empty(cVincBkp)
		cCarAte := cVincBkp
	EndIf
	AaDd( aDados, {"TIPADM" , cCarAte } )
	AaDd( aDados, {"INDCLI" , PLSPCONGR("INDICACAOCLINICA",cGuia + "\DADOSINTERNACAO",aMatM,,,.F.,nil,cCodPeg) } )
ElseIf cTipo == "3" .AND. !lHonor

	cCarAte := PLSPCONGR("CARATERATENDIMENTO",cGuia + "\DADOSINTERNACAO",aMatM,,,.F.,nil,cCodPeg)
	cVincBkp	:= PLSVARVINC('23',, cCarAte)
	If !Empty(cVincBkp)
		cCarAte := cVincBkp
	EndIf
	AaDd( aDados, {"TIPADM" , cCarAte } )

EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё tag - codigo Diagnostico													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cTipo == "3" .AND. cOrigem == "1" .AND. !lHonor
	cCid := PLSPCONGR("DIAGNOSTICO",cGuia+"\DADOSSAIDAINTERNACAO",aMatM,,,.F.,nil,cCodPeg)
	If Empty(cCid)
		cCid := cCidSol
	EndIf
ElseIf cTipo == "3" .AND. !lHonor
	cCid := PLSPCONGR("DIAGNOSTICOCID",cGuia+"\HIPOTESESDIAGNOSTICAS",aMatM,,,.F.,nil,cCodPeg)
	If Empty(cCid)
		cCid := cCidSol
	EndIf
Else
	cCid := ""
EndIf

If !Empty(cCid)
	AaDd( aDados, {"CIDPRI" , cCid } )
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё tag - IndicadorAcidente													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cTipo == "1"
	cIndAci := PLSPCONGR("INDICACAOACIDENTE",cGuia,aMatM,,,.F.,nil,cCodPeg)
	cVincBkp	:= PLSVARVINC('36',, cIndAci)
	If !Empty(cVincBkp)
		cIndAci := cVincBkp
	EndIf

ElseIf cTipo == "3" .AND. cOrigem == "1" .AND. !lHonor
	cIndAci := PLSPCONGR("INDICADORACIDENTE",cGuia + "\DADOSSAIDAINTERNACAO",aMatM,,,.F.,nil,cCodPeg)

	cVincBkp	:= PLSVARVINC('36',, cIndAci)
	If !Empty(cVincBkp)
		cIndAci := cVincBkp
	EndIf

ElseIf cTipo == "3" .AND. !lHonor
	cIndAci := PLSPCONGR("INDICADORACIDENTE",cGuia+"\HIPOTESESDIAGNOSTICAS",aMatM,,,.F.,nil,cCodPeg)
	cVincBkp	:= PLSVARVINC('36',, cIndAci)
	If !Empty(cVincBkp)
		cIndAci := cVincBkp
	EndIf
Else
	cIndAci := ""
EndIf

If !Empty(cIndAci)
	AaDd( aDados, {"INDACI" , cIndAci } )
Endif

AaDd( aDados, {"NUMIMP" , cNumImp } )
AaDd( aDados, {"NUMLIB" , cNumAut } )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё InternaГЦo																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cTipo == "2"

	cCarAte := PLSPCONGR("CARATERATENDIMENTO",cGuia + "\DADOSSOLICITACAO",aMatM,,,.F.,nil,cCodPeg)
	cVincBkp	:= PLSVARVINC('23',, cCarAte)
	If !Empty(cVincBkp)
		cCarAte := cVincBkp
	EndIf

	AaDd( aDados, {"CARSOL" , cCarAte } )
ElseIf ctipo == "3"
	AaDd( aDados, {"AUNMED" , aUnMed } )

	cCarAte := PLSPCONGR("CARATERATENDIMENTO",cGuia + "\DADOSINTERNACAO",aMatM,,,.F.,nil,cCodPeg)
	cVincBkp	:= PLSVARVINC('23',, cCarAte)
	If !Empty(cVincBkp)
		cCarAte := cVincBkp
	EndIf

	AaDd( aDados, {"CARSOL" , cCarAte } )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Evolucao/Resumo															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lEvolu

		cTipAco := PLSPCONGR("TIPOACOMODACAOSOLICITADA",cGuia+"\DADOSINTERNACAO",aMatM,,,.F.,nil,cCodPeg)
		cVincBkp	:= PLSVARVINC('49',, cTipAco)
		If !Empty(cVincBkp)
			cTipAco := cVincBkp
		EndIf

		If Empty(cTipAco)
			cTipAco := cPadConSol
		EndIf
		cQtdDia := PLSPCONGR("QTDIARIASADICIONAIS",cGuia+"\DADOSINTERNACAO",aMatM,,,.F.,nil,cCodPeg)
		If Empty(cQtdDia)
			cQtdDia := Alltrim(Str(nDiasSol))
		EndIf
		AaDd( aDados, {"PADCON" , cTipAco } )
		AaDd( aDados, {"QDIEVO" ,  cQtdDia } )
	Else
		If !Empty(cPadConSol)
			AaDd( aDados, {"PADCON" , cPadConSol } ) // Pego a informaГao da SolicitaГao assim como И feito no remote quando a GRI И referenciada
		EndIf
	EndIf

	//cDataHora 	:= PLSDELIM( PLSPCONGR("DATAHORASAIDAINTERNACAO",cGuia,aMatM,,,.F.,nil,cCodPeg) ) //FOI RETIRADO NA TISS 3.0
	//AaDd( aDados, {"DTALTA"	, PLSAJUDAT(SubStr(cDataHora,1,8)) } )  //FOI RETIRADO NA TISS 3.0 // caso for faturamento total pegar a data final do faturamento

	cTipInt := ""
	cGrpInt := PLSPCONGR("TIPOINTERNACAO",cGuia + "\DADOSINTERNACAO",aMatM,,,.F.,nil,cCodPeg)
	cTipInt := PLSVARVINC('57', 'BQR', cGrpInt) // Vinculo Terminologia de TIPO de Atendimento Tabela 57 TISS

	AaDd( aDados, {"TPEVEN" , cGrpInt } )
	AaDd( aDados, {"TIPINT" , cTipInt } )

	cRegInt := PLSPCONGR("REGIMEINTERNACAO",cGuia + "\DADOSINTERNACAO",aMatM,,,.F.,nil,cCodPeg)

	cVincBkp	:= PLSVARVINC('49',, cRegInt)
	If !Empty(cVincBkp)
		cRegInt := cVincBkp
	EndIf

	If Empty(cRegInt)
		cRegInt := '1'
	Endif

	AaDd( aDados, {"REGINT" , cRegInt } )
	AaDd( aDados, {"EMGEST" , PLSPCONGR("EMGESTACAO",cGuia+"\INTERNACAOOBSTETRICA",aMatM,,,.F.,nil,cCodPeg) } )

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta numerdo de declaracaoes											 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nQtdNV 	:= 0
	nQtdNM 	:= 0
	cNumeDN 	:= ""
	cNumeOB 	:= ""
	cCidOB		:= ""
	//cRNSimNao	:= PLSPCONGR("INDICADORDORN",cGuia+"\DADOSINTERNACAO\DECLARACOES",aMatM,nil,.T.,nil,nil,cCodPeg)

	//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
	// Array criado para diferenciar a estrutura do RN ou do Paciente principal		+
	//  da Guia pois a declaracao de obito por exemplo pode ser tanto do RN como		+
	// da mЦe de acordo com a Tag: IndicadorDORN (Sim ou Nao)							+
	// aDeclaracoes [1] = declaracaoNascido												+
	// aDeclaracoes [2] = diagnosticoObito													+
	// aDeclaracoes [3] = declaracaoObito													+
	// aDeclaracoes [4] = indicadorDORN													+
	//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

	While !Empty( ( aMatNasc := PLSPCONGR("DECLARACAONASCIDO",cGuia+"\DADOSINTERNACAO\DECLARACOES",aMatM,nil,.T.,nil,.T.,cCodPeg) )[1] )
		nPosDec := aMatNasc[2]
		cNumeDN += aMatNasc[1]+","
		nQtdNV ++
		aMatM[nPosDec,1] := "*"+aMatM[nPosDec,1]
	EndDo
	While !Empty( ( aMatOb := PLSPCONGR("DIAGNOSTICOOBITO",cGuia+"\DADOSINTERNACAO\DECLARACOES",aMatM,nil,.T.,nil,.T.,cCodPeg) )[1] )
		nQtdNM ++
		cCidOB := aMatOb[1]
		nPosDec := aMatOb[2]
		For nI := (nPosDec+1) To (nPosDec + 2)
			If aMatM[nPosDec][1] == "DECLARACAOOBITO"
				cNumeOB += aMatM[nPosDec][2]+","
			EndIf
			If aMatM[nPosDec][1] == "INDICADORDORN"
				 If Alltrim(Upper(aMatM[nPosDec][2])) == "S" // Quer dizer que o indicador И do RN
				 	nQtdNM ++
				 	cCidOB := ""
				 EndIf
			EndIf
		Next nI
		aMatM[nPosDec,1] := "*"+aMatM[nPosDec,1]

	EndDo

	cNumeDN := Left( cNumeDN,Len(cNumeDN)-1 )
	AaDd( aDados, {"NRDCNV" , cNumeDN  } )

	cNumeOB := Left( cNumeDN,Len(cNumeOB)-1 )
	AaDd( aDados, {"NRDCOB" , cNumeOB  } )

	AaDd( aDados, {"QTNASV" , nQtdNV	} )
	AaDd( aDados, {"QTNASM" , nQtdNM 	} )

	cCid2 := PLSPCONGR("DIAGNOSTICO",cGuia+"\DADOSSAIDAINTERNACAO",aMatM,,,.F.,nil,cCodPeg)
	If !Empty(cCid2)
		AaDd( aDados, {"CID2" 	, cCid2 } )
	Endif

	AaDd( aDados, {"QDISOL"	, Val(PLSPCONGR("QTDIARIASSOLICITADAS",cGuia + "\DADOSINTERNACAO",aMatM,,,.F.,nil,cCodPeg)) } )
	AaDd( aDados, {"DATPRVINT", PLSAJUDAT( PLSPCONGR("DATASUGERIDAINTERNACAO",cGuia + "\DADOSHOSPITALSOLICITADO",aMatM,,,.F.,nil,cCodPeg) ) } )

	cIndAci := PLSPCONGR("INDICADORACIDENTE",cGuia+"\DADOSSAIDAINTERNACAO",aMatM,,,.F.,nil,cCodPeg)
	cVincBkp	:= PLSVARVINC('36',, cIndAci)
	If !Empty(cVincBkp)
		cIndAci := cVincBkp
	EndIf
	AaDd( aDados, {"INDACI" ,  cIndAci} )


	cTipAlt := PLSPCONGR("MOTIVOENCERRAMENTO",cGuia+"\DADOSSAIDAINTERNACAO",aMatM,,,.F.,nil,cCodPeg)
	cTipAlt := PLSVARVINC('39','BIY', cTipAlt) //Tabela 39 TISS - Motivo de encerramento

	AaDd( aDados, {"CIDOBT" , cCidOB } )
	AaDd( aDados, {"NRDCOB" , IIf(Substr(cNumeOB,Len(cNumeOB),1) == ",", Substr(cNumeOB,1,Len(cNumeOB)-1),cNumeOB) } )
	AaDd( aDados, {"TIPALT" ,cTipAlt } )

	cTipFat := alltrim(PLSPCONGR("TIPOFATURAMENTO",cGuia+"\DADOSINTERNACAO" ,aMatM,,,.F.,nil,cCodPeg))
	cVincBkp := alltrim(PLSVARVINC('55', , cTipFat))
	If !Empty(cVincBkp)
		cTipFat := cVincBkp
	Else //<!--1- Parcial-->	<!--2- Final-->	<!--3- Complementar-->	<!--4- Total-->
		If cTipFat == "1"
			cTipFat := "P"
		ElseIf cTipFat == "2"
			cTipFat := "T"
		ElseIf cTipFat == "3"
			cTipFat := "P"
		ElseIf cTipFat == "4"
			cTipFat := "T"
		EndIf
	EndIf

	//mesmo quando o faturamento 'e parcal eu tenho que preencher a data de alta no resumo, senao eu nao consigo mudar a fase
	cDtFimFat 	:= PLSDELIM( PLSPCONGR("DATAFINALFATURAMENTO",cGuia,aMatM,,,.F.,nil,cCodPeg) )
	cHrFimFat 	:= PLSDELIM( PLSPCONGR("HORAFINALFATURAMENTO",cGuia,aMatM,,,.F.,nil,cCodPeg) )
	AaDd( aDados, {"DTALTA"	, PLSAJUDAT(SubStr(cDtFimFat,1,8)) } )
	AaDd( aDados, {"HRALTA"	, SubStr(cHrFimFat,1,8) } )
	
	AaDd( aDados, {"DTFIMFAT" , PLSAJUDAT(SubStr(cDtFimFat,1,8)) } )
	AaDd( aDados, {"HRFIMFAT" , SubStr(cHrFimFat,1,8) } )
	
	cDtIniFat 	:= PLSDELIM( PLSPCONGR("DATAINICIOFATURAMENTO",cGuia,aMatM,,,.F.,nil,cCodPeg) )
	cHrIniFat 	:= PLSDELIM( PLSPCONGR("HORAINICIOFATURAMENTO",cGuia,aMatM,,,.F.,nil,cCodPeg) )
	AaDd( aDados, {"DTINIFAT" , PLSAJUDAT(SubStr(cDtIniFat,1,8)) } )
	AaDd( aDados, {"HRINIFAT" , SubStr(cHrIniFat,1,8) } )



	AaDd( aDados, {"TIPFAT" , cTipFat } )

EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Observacao			  													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cObs := PLSPCONGR("OBSERVACAO",cGuia,aMatM,,,.F.,nil,cCodPeg)
AaDd( aDados, {"MSG01" , SubStr(cObs,1,nTamObs)  } )
AaDd( aDados, {"MSG02" , SubStr(cObs,nTamObs+1,Len(cObs)) } )
AaDd( aDados, {"CODPEG" , cCodPeg } )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Itens - consulta														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cTipo =="1"
	aMatIte := {}
	AaDd( aMatIte, {"SEQMOV" , "001" } )
	cSlvDes := ""
	cCodPad := PLSPCONGR("CODIGOTABELA",cGuia+"\DADOSATENDIMENTO\PROCEDIMENTO",aMatM,,,.F.,nil,cCodPeg)
	cSlvPad := cCodPad
	cCodPro := PLSPCONGR("CODIGOPROCEDIMENTO",cGuia+"\DADOSATENDIMENTO\PROCEDIMENTO",aMatM,,,nil,nil,cCodPeg)
	cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
	cSlvPro := cCodPro

	cCodPad := Alltrim(PLSVARVINC('87', 'BR4', cCodPad)) // Vinculo Terminologia de TIPO de Atendimento Tabela 57 TISS
	cCodPad := padr(cCodPad,tamsx3("BR8_CODPAD")[1])
	cCodPro := PLSVARVINC(cSlvPad, 'BR8', cCodPro,cSlvPad+cCodPro) // Vinculo Terminologia de TIPO de Atendimento Tabela 57 TISS
	cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
	dDatRea := PLSAJUDAT(Alltrim(PLSPCONGR("DATAEXECUCAO",cGuia+"\DADOSATENDIMENTO\DATAATENDIMENTO",aMatM,nil,nil,nil,nil,cCodPeg)))
	
	If Empty(cCbosExe)
		cCbosExe:= PLSPCONGR("CBOS",cGuia+ "\PROFISSIONALEXECUTANTE\CBOS" ,aMatM,,.T.,.F.,nil,cCodPeg)
	Endif
	
	If Empty(cEspPro)
		cEspPro	:= PLSVARVINC('24', 'BAQ', cCbosExe)
	Endif

	cCbos := cCbosExe

	// Mantido o Ponto de Entrada
	PLSXPAD(@cCodPad,@cCodPro,@cDescric,,cTipGui,cVersao,dDatRea)

	BR8->(DbSetOrder(1))
	If !BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) ) .and. cOrigem <> '2' //nao eh uma solicitacao
		If !PChkTabDup(@cCodPad,cCodPro,cSlvPad) // Caso nao encontre com uma tabela И porque И a outra (criado por casos de mais de uma tabela padrao vinculado a mesma terminologia ex.: 01 e 02 -->> 22
			cCodPad := GetNewPar("MV_PLCDPXM","01")
			cCodPro := GetNewPar("MV_PLPSPXM","99999994")
			cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		Else
			cDescric := Alltrim(BR8->BR8_DESCRI)
		EndIf
	Elseif Empty(cDescric)
		cDescric := Alltrim(BR8->BR8_DESCRI)
	EndIf

	AaDd( aMatIte, {"CODPAD" , cCodPad } )
	AaDd( aMatIte, {"CODPRO" , cCodPro} )
	AaDd( aMatIte, {"SLVPAD" , cSlvPad } )
	AaDd( aMatIte, {"SLVPRO" , cSlvPro} )
	AaDd( aMatIte, {"SLVDES" , cSlvDes} )
	
	If Len(AllTrim(cEspPro)) <= 3
		AaDd( aMatIte, {"ESPPRO" , cEspPro } )
	Endif

	AaDd( aMatIte, {"QTD"	 , 1 } )
	AaDd( aMatIte, {"QTDAUT" , 1 } )
	cVlrPro := StrTran( PLSPCONGR("VALORPROCEDIMENTO",cGuia+"\DADOSATENDIMENTO\PROCEDIMENTO",aMatM,,,.F.,nil,cCodPeg),',',"." )
	AaDd( aMatIte, {"VLRAPR" , Val(cVlrPro) } )
	//::::::::::::::: Somatoria do Valor Total da Guia ::::::::::::::: \\
	nValorTotG += Val(cVlrPro)
	AaDd(aItens,aMatIte)
Else

	cCont := "001"
	While !Empty( ( cCodPro := PLSPCONGR("CODIGOPROCEDIMENTO",cGuia+"\PROCEDIMENTOSSOLICITADOS\PROCEDIMENTO",aMatM,nil,.T.,nil,nil,cCodPeg) ) )
		aMatIte := {}
		AaDd( aMatIte, {"SEQMOV" , cCont } )
		cCont := soma1(cCont)

		cCodPad := PLSPCONGR("CODIGOTABELA",cGuia+"\PROCEDIMENTOSSOLICITADOS\PROCEDIMENTO",aMatM,nil,.T.,.F.,nil,cCodPeg)
		cSlvPad := cCodPad
		cDescric:= PLSPCONGR("DESCRICAOPROCEDIMENTO",cGuia+"\PROCEDIMENTOSSOLICITADOS\PROCEDIMENTO",aMatM,nil,.T.,.F.,nil,cCodPeg)
		cSlvDes := cDescric
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		cSlvPro := cCodPro 

		cCodPad := Alltrim(PLSVARVINC('87', 'BR4', cCodPad)) // Vinculo Terminologia de TIPO de Atendimento Tabela 57 TISS
		cCodPad := padr(cCodPad,tamsx3("BR8_CODPAD")[1])
		cCodPro := PLSVARVINC(cSlvPad, 'BR8', cCodPro,cSlvPad+cCodPro) // Vinculo Terminologia de TIPO de Atendimento Tabela 57 TISS
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])

		PLSXPAD(@cCodPad,@cCodPro,@cDescric,,cTipGui,cVersao)

		BR8->(DbSetOrder(1))
		If !BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) ) .and. cOrigem <> '2' //nao eh uma solicitacao
			If !PChkTabDup(@cCodPad,cCodPro,cSlvPad) // Caso nao encontre com uma tabela И porque И a outra (criado por casos de mais de uma tabela padrao vinculado a mesma terminologia ex.: 01 e 02 -->> 22
				cCodPad := GetNewPar("MV_PLCDPXM","01")
				cCodPro := GetNewPar("MV_PLPSPXM","99999994")
				cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
			Else
				cDescric := Alltrim(BR8->BR8_DESCRI)
			EndIf
		Elseif Empty(cDescric)
			cDescric := Alltrim(BR8->BR8_DESCRI)
		EndIf


		AaDd( aMatIte, {"CODPAD" , cCodPad } )
		AaDd( aMatIte, {"CODPRO" , cCodPro } )
		AaDd( aMatIte, {"DESPRO" , cDescric } )
		AaDd( aMatIte, {"SLVPAD" , cSlvPad } )
		AaDd( aMatIte, {"SLVPRO" , cSlvPro} )
		AaDd( aMatIte, {"SLVDES" , cSlvDes} )

		nQtd := Val( PLSPCONGR("QUANTIDADESOLICITADA",cGuia+"\PROCEDIMENTOSSOLICITADOS",aMatM,,.T.,.F.,nil,cCodPeg) )
		AaDd( aMatIte, {"QTD" , nQtd } )
		AaDd( aMatIte, {"QTDAUT" , nQtd } )
		AaDd( aMatIte, {"VLRAPR" , 0 } )

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Incluir tratamento quando for EVOLUCAO (PRORROGACAO)					 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lEvolu
			AaDd( aMatIte, {"NUMIMP" , cNumImp } )
		EndIf
		If Len(aTpPRec) >0
			AaDd( aMatIte, {"ATPPAR" , aTpPRec } )
		Endif

		AaDd(aItens,aMatIte)
	EndDo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Procedimentos Solicitados												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While !Empty( ( cCodPro := PLSPCONGR("CODIGOPROCEDIMENTO",cGuia+"\PROCEDIMENTOSADICIONAIS\PROCEDIMENTO",aMatM,nil,.T.,nil,nil,cCodPeg) ) )
		aMatIte := {}
		AaDd( aMatIte, {"SEQMOV" , cCont } )
		cCont := soma1(cCont)
		cSlvDes := ""
		cCodPad := PLSPCONGR("CODIGOTABELA",cGuia+"\PROCEDIMENTOSADICIONAIS\PROCEDIMENTO",aMatM,nil,.T.,.F.,nil,cCodPeg)
		cSlvPad := cCodPad

		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		cSlvPro := cCodPro

		cCodPad := Alltrim(PLSVARVINC('87', 'BR4', cCodPad)) // Vinculo Terminologia de TIPO de Atendimento Tabela 57 TISS
		cCodPad := padr(cCodPad,tamsx3("BR8_CODPAD")[1])
		cCodPro := PLSVARVINC(cSlvPad, 'BR8', cCodPro,cSlvPad+cCodPro) // Vinculo Terminologia de TIPO de Atendimento Tabela 57 TISS
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])

		PLSXPAD(@cCodPad,@cCodPro,@cDescric,,cTipGui,cVersao)

		BR8->(DbSetOrder(1))
		If !BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) ) .and. cOrigem <> '2' //nao eh uma solicitacao
			If !PChkTabDup(@cCodPad,cCodPro,cSlvPad) // Caso nao encontre com uma tabela И porque И a outra (criado por casos de mais de uma tabela padrao vinculado a mesma terminologia ex.: 01 e 02 -->> 22
				cCodPad := GetNewPar("MV_PLCDPXM","01")
				cCodPro := GetNewPar("MV_PLPSPXM","99999994")
				cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
			Else
				cDescric := Alltrim(BR8->BR8_DESCRI)
			EndIf
		Elseif Empty(cDescric)
			cDescric := Alltrim(BR8->BR8_DESCRI)
		EndIf

		AaDd( aMatIte, {"CODPAD" , cCodPad } )
		AaDd( aMatIte, {"CODPRO" , cCodPro } )
		AaDd( aMatIte, {"DESPRO" , cDescric } )
		AaDd( aMatIte, {"SLVPAD" , cSlvPad } )
		AaDd( aMatIte, {"SLVPRO" , cSlvPro} )
		AaDd( aMatIte, {"SLVDES" , cSlvDes} )

		nQtd := Val( PLSPCONGR("QUANTIDADESOLICITADA",cGuia+"\PROCEDIMENTOSADICIONAIS",aMatM,,.T.,.F.,nil,cCodPeg) )
		AaDd( aMatIte, {"QTD" , nQtd } )
		AaDd( aMatIte, {"QTDAUT" , nQtd } )
		AaDd( aMatIte, {"VLRAPR" , 0 } )

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Incluir tratamento quando for EVOLUCAO (PRORROGACAO)					 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lEvolu
			AaDd( aMatIte, {"NUMIMP" , cNumImp } )
		EndIf
		If Len(aTpPRec) >0
			AaDd( aMatIte, {"ATPPAR" , aTpPRec } )
		Endif

		AaDd(aItens,aMatIte)
	EndDo
	cTagPart2 := ""
	If lHonor
		cTagProc 		:= "\PROCEDIMENTOSREALIZADOS\PROCEDIMENTOREALIZADO\PROCEDIMENTO"
		cTagMae		:= "\PROCEDIMENTOSREALIZADOS\PROCEDIMENTOREALIZADO"
		cTagVo			:= "\PROCEDIMENTOSREALIZADOS"
		cTagEquip		:= "\PROFISSIONAIS"
		cTagPart		:= "GRAUPARTICIPACAO"
	Else
		cTagProc 		:= "\PROCEDIMENTOSEXECUTADOS\PROCEDIMENTOEXECUTADO\PROCEDIMENTO"
		cTagMae		:= "\PROCEDIMENTOSEXECUTADOS\PROCEDIMENTOEXECUTADO"
		cTagVo			:= "\PROCEDIMENTOSEXECUTADOS"
		cTagPart		:= "GRAUPART"
		cTagPart2		:= "NOMEPROF"
		If cTipo == "2"
			cTagEquip		:= "\EQUIPESADT"
		Else
			cTagEquip		:= "\IDENTEQUIPE\IDENTIFICACAOEQUIPE"
		EndIf
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Procedimentos Realizados\Executados												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While !Empty( ( aMatPro := PLSPCONGR("CODIGOPROCEDIMENTO",cGuia+cTagProc,aMatM,nil,.F.,nil,.T.,cCodPeg) )[1] )
		lAchouVlr  := .F. //Reinicializa a variavel de valor apresentado
		nPosVlrApr := 0 //Reinicializa a posicao da tag CODIGO para verificar se foi informado o valor do procedimento

		cCodPro := aMatPro[1]
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		cSlvPro := cCodPro
		cSlvDes := ""
		aMatIte := {}
		AaDd( aMatIte, {"SEQMOV" , cCont } )
		cCont := soma1(cCont)

		cCodPad := Alltrim(PLSPCONGR("CODIGOTABELA",cGuia+cTagProc,aMatM,nil,.T.,.F.,nil,cCodPeg))
		cSlvPad := cCodPad

		cCodPad := Alltrim(PLSVARVINC('87', 'BR4', cCodPad)) // Vinculo Terminologia de TIPO de Atendimento Tabela 57 TISS
		cCodPad := padr(cCodPad,tamsx3("BR8_CODPAD")[1])
		cCodPro := Alltrim(PLSVARVINC(cSlvPad, 'BR8', cCodPro,cSlvPad+cCodPro)) // Vinculo Terminologia
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
        dDatRea := PLSAJUDAT(Alltrim(PLSPCONGR("DATAEXECUCAO",cGuia+cTagVo,aMatM,nil,nil,nil,nil,cCodPeg)))

		PLSXPAD(@cCodPad,@cCodPro,@cDescric,,cTipGui,cVersao,dDatRea)

		BR8->(DbSetOrder(1))
		If !BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) ) .and. cOrigem <> '2' //nao eh uma solicitacao
			If !PChkTabDup(@cCodPad,cCodPro,cSlvPad) // Caso nao encontre com uma tabela И porque И a outra (criado por casos de mais de uma tabela padrao vinculado a mesma terminologia ex.: 01 e 02 -->> 22
				cCodPad := GetNewPar("MV_PLCDPXM","01")
				cCodPro := GetNewPar("MV_PLPSPXM","99999994")
				cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
			Else
				cDescric := Alltrim(BR8->BR8_DESCRI)
			EndIf
		Elseif Empty(cDescric)
			cDescric := Alltrim(BR8->BR8_DESCRI)
		EndIf

		AaDd( aMatIte, {"CODPAD" , cCodPad } )
		AaDd( aMatIte, {"CODPRO" , cCodPro } )
		AaDd( aMatIte, {"DESPRO" , cDescric } )

		If Empty(cCbosExe)
			cCbosExe:= PLSPCONGR(IIf(lHonor,"CBO","CBOS"),cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
		Endif
		
		If Empty(cEspPro)
			cEspPro	:= PLSVARVINC('24', 'BAQ', cCbosExe)
		Endif
		
		If Len(AllTrim(cEspPro)) <= 3
			AaDd( aMatIte, {"ESPPRO" , cEspPro } )
		Endif
		
		AaDd( aMatIte, {"SLVPAD" , cSlvPad } )
		AaDd( aMatIte, {"SLVPRO" , cSlvPro} )
		AaDd( aMatIte, {"SLVDES" , cSlvDes} )

		nQtd := Val( PLSPCONGR("QUANTIDADEEXECUTADA",cGuia+cTagMae,aMatM,nil,.T.,.F.,nil,cCodPeg) )
		AaDd( aMatIte, {"QTD" , nQtd } )
		AaDd( aMatIte, {"QTDAUT" , nQtd } )
		nRedAcr := Val( PLSPCONGR("REDUCAOACRESCIMO",cGuia+cTagMae,aMatM,nil,.T.,.F.,nil,cCodPeg) )

		cViaAces := PLSPCONGR("VIAACESSO",cGuia+cTagMae,aMatM,nil,.T.,.F.,nil,cCodPeg)
		cVincBkp := PLSVARVINC('61', 'BGR', cViaAces) // Vinculo Terminologia de Via de Acesso Tabela 61 TISS

		If !Empty(cVincBkp)
			cViaAces := cVincBkp
		EndIf

		If !Empty(cViaAces)
			BGR->(DbSetOrder(1))
			If BGR->(MsSeek(xFilial("BGR") + cOpeMov + cViaAces))
				AaDd( aMatIte, {"PERVIA" , BGR->BGR_PERC } )
				AaDd( aMatIte, {"VIAACE" , BGR->BGR_CODVIA } )
			EndIf
		Endif
		//eu carrego todas as composicoes possiveis ou seja, vou pegar o que tiver no bd4
		aSlvTprec := aClone(aTpPRec)
		If Len(aTpPRec) == 0
			For nPos:=1 to Len (aMatBWT)
				AaDd( aTpPRec,{ aMatBWT[nPos,2],If(Empty(cConPrEx),cCodRP,cConPrEx),If(Empty(cNomRdEx),cNomRda,cNomRdEx),cCrmRda,cSlgRda,cEstRda,cNomPre,.T.,'','',PlRetUnp(aMatBWT[nPos,2]) } )
			Next
		Endif
		If Len(aTpPRec) > 0
			AaDd( aMatIte, {"ATPPAR" , aTpPRec } )
		Endif
		aTpPRec := aClone(aSlvTprec)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se foi informado valor ao procedimento processado  			 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nPosVlrApr := aScan (aMatM,{ |x|x[1] == "CODIGOPROCEDIMENTO" .and. alltrim(cSlvPro) == alltrim(x[2]) .And. cTagVo $ x[3]})
		If nPosVlrApr <> 0
			nPosVlrApr ++
			While nPosVlrApr <= len(aMatM) .And. aMatM[nPosVlrApr][1] <> "CODIGOPROCEDIMENTO"
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Se achar a tag de valor, alimenta o array com o que foi apresentado nela Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If aMatM [nPosVlrApr][1] == "VALORUNITARIO"
					nVlrApr := Val( strtran( PLSPCONGR("VALORUNITARIO",cGuia+cTagMae,aMatM,nil,.T.,.F.,nil,cCodPeg),',',"." ) )
					nVlrTotPrc := Val( strtran( PLSPCONGR("VALORTOTAL",cGuia+cTagMae,aMatM,nil,.T.,.F.,nil,cCodPeg),',',"." ) )
					//::::::::::::::: Somatoria do Valor Total da Guia ::::::::::::::: \\
					nValorTotG += (nQtd * nVlrApr)
					If nRedAcr > 0 .And. nVlrTotPrc > nValorTotG
						nVlrApr := nVlrApr * nRedAcr * nQtd
					EndIf
					AaDd( aMatIte, {"VLRAPR" , nVlrApr } )
					lAchouVlr := .T.
					Exit
				EndIf
				nPosVlrApr ++
			EndDo
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se nao achou a tag de valor alimenta o Array com o valor zerado			 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If !lAchouVlr
			AaDd( aMatIte, {"VLRAPR" , 0 } )
		EndIf

		AaDd( aMatIte, {"HORINI" , SubStr(PLSPCONGR("HORAINICIAL",cGuia+cTagMae,aMatM,nil,.T.,nil,nil,cCodPeg),1,5) } )
		AaDd( aMatIte, {"HORFIM" , SubStr(PLSPCONGR("HORAFINAL",cGuia+cTagMae,aMatM,nil,.T.,nil,nil,cCodPeg),1,5) } )
		AaDd( aMatIte, {"DATPRO" , PLSAJUDAT( PLSPCONGR("DATAEXECUCAO",cGuia+cTagMae,aMatM,nil,.T.,nil,nil,cCodPeg) ) } )
		lMemEqui := .F.
		aTpPRe2  := {}
		aPosEnv  := {}
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Pega o tipo de participacao e equipe									 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		While !Empty( (aMatEqu := PLSPCONGR(If(Empty(cTagPart2),cTagPart,cTagPart+','+cTagPart2),cGuia+cTagMae + cTagEquip,aMatM,nil,nil,nil,.T.,cCodPeg) )[1] ) .And. VerMembro(aMatEqu[2],aMatPro[2],aMatM,cTipGui)

			cSigla 	:= ""
			cCrm 	:= ""
			cUf 	:= ""
			cNome   := ""
			//se o prestador nao mandou a posicao do profissional eu devo considerar que pode ser qualquer uma!!
			If Len(aMatEqu[1]) > 2
				aMatEqu[1] := "" //quando ele nao manda o grau de participacao eu gravo vazio para ele considerar todas 
				For nJ:=0 to 13
					AaDd( aPosEnv, strzero(nJ,2)  )
				Next
				//eu pego o nome do profssional aqui pois ele vai marcar com *e nao pegar o profisisonal 2 vezes
				cNome   	:= PLSPCONGR("NOMEPROFISSIONAL,NOMEPROF",cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
			Else
				AaDd( aPosEnv, aMatEqu[1]  )//posicao do profissional enviada pelo prestador
				//eu pego o nome do profssional aqui pois ele vai marcar com *e nao pegar o profisisonal 2 vezes
           		cNome   	:= PLSPCONGR("NOMEPROFISSIONAL,NOMEPROF",cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
           Endif
			aMatM[aMatEqu[2],1] := "*"+aMatM[aMatEqu[2],1]
			
			If !lHonor
				cCdMbEq := PLSPCONGR("CPFCONTRATADO",cGuia+cTagMae + cTagEquip + "\CODPROFISSIONAL",aMatM,nil,.T.,.F.,nil,cCodPeg)
				cCdMbEq := cCdMbEq+Space( TamSX3("BAU_CPFCGC")[1]-Len(cCdMbEq) )
			Else
				cCdMbEq := ""
			EndIf

			If Empty(cCbosExe)
				cCbosExe:= PLSPCONGR(IIf(lHonor,"CBO","CBOS"),cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
			Endif

			nIdx 	:= 3

			If Empty(cCdMbEq)
				If !lHonor
					cCdMbEq := PLSPCONGR("CODIGOPRESTADORNAOPERADORA",cGuia+cTagMae + cTagEquip + "\CODPROFISSIONAL",aMatM,nil,.T.,.F.,nil,cCodPeg)
				Else
					cCdMbEq := PLSPCONGR("CODIGOCONTRATADO,CODIGOPRESTADORNAOPERADORA",cGuia+cTagMae + cTagEquip+ "\CODPROFISSIONAL",aMatM,nil,.T.,.F.,nil,cCodPeg)
				EndIf
				nIdx 	:= 1
				//significa que o meu cliente me mandou o BAU_CODRDA no CODIGOPRESTADORNAOPERADORA
				If Len(alltrim(cCdMbEq)) == 6
					nOrdBAU := BAU->(IndexOrd())
					nRecBAU := BAU->(Recno())
					BAU->(DbSetOrder(1))
					If  BAU->(MsSeek(xFilial("BAU")+padr(cCdMbEq,6))) .and. !Empty(BAU->BAU_CODBB0)
						cCdMbEq := BAU->BAU_CODBB0
					Endif
					BAU->(DbGoTo(nRecBAU))
					BAU->(DbSetOrder(nOrdBAU))
				Endif
			EndIf

			PLSIVPRO(cCdMbEq,'','','',nIdx,"E",aDados,nil,cCbosExe)
			PLSXSCU(cCdMbEq,'','','','E',NIL,nil,nil,'',cCbosExe,cData)

			If BB0->( Found() )
				cCdMbEq := BB0->BB0_CODIGO
			Else
				cCdMbEq := ""
			EndIf

			If Empty(cCdMbEq)
				If !lHonor


					cSigla 	:= PLSPCONGR("CONSELHOPROFISSIONAL,CONSELHO",cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
					cVincBkp	:= PLSVARVINC('26', , STRZERO(VAL(cSigla),2))
					If !Empty(cVincBkp)
						cSigla := cVincBkp
					EndIf
					cCrm 		:= PLSPCONGR("NUMEROCONSELHOPROFISSIONAL",cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
					cUf 		:= PLSPCONGR("UF",cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
					cVincBkp	:= PLSVARVINC('59',, cUf)
					If !Empty(cVincBkp)
						cUf := cVincBkp
					EndIf
					
				Else
					cSigla 	:= PLSPCONGR("CONSELHOPROFISSIONAL,CONSELHO",cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
					cVincBkp	:= PLSVARVINC('26', , STRZERO(VAL(cSigla),2))
					If !Empty(cVincBkp)
						cSigla := cVincBkp
					EndIf

					cCrm 		:= PLSPCONGR("NUMEROCONSELHOPROFISSIONAL",cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
					cUf 		:= PLSPCONGR("UF",cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
					cVincBkp	:= PLSVARVINC('59',, cUf)
					If !Empty(cVincBkp)
						cUf := cVincBkp
					EndIf
					
				EndIf
				nIdx 	:= 4

				PLSIVPRO("",cSigla,cCrm,cUf,nIdx,"E",aDados,nil,cCbosExe)
				PLSXSCU("",cSigla,cCrm,cUf,"E",NIL,nil,nil,cNome,cCbosExe,cData)

				If BB0->( Found() )
					cCdMbEq := BB0->BB0_CODIGO
				EndIf
			EndIf

			If Empty(cCdMbEq)
				If !lHonor
					cSigla 	:= PLSPCONGR("CONSELHOPROFISSIONAL",cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
					cVincBkp	:= PLSVARVINC('26', , STRZERO(VAL(cSigla),2))
					If !Empty(cVincBkp)
						cSigla := cVincBkp
					EndIf

					cCrm 		:= PLSPCONGR("NUMEROCONSELHOPROFISSIONAL",cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
					cUf 		:= PLSPCONGR("UF",cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
					cVincBkp	:= PLSVARVINC('59',, cUf)
					If !Empty(cVincBkp)
						cUf := cVincBkp
					EndIf

				Else
					cSigla 	:= PLSPCONGR("CONSELHOPROFISSIONAL,CONSELHO",cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
					cVincBkp	:= PLSVARVINC('26', , STRZERO(VAL(cSigla),2))
					If !Empty(cVincBkp)
						cSigla := cVincBkp
					EndIf
					cCrm 		:= PLSPCONGR("NUMEROCONSELHOPROFISSIONAL",cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
					cUf 		:= PLSPCONGR("UF",cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
					cVincBkp	:= PLSVARVINC('59',, cUf)
					If !Empty(cVincBkp)
						cUf := cVincBkp
					EndIf
				EndIf

				nIdx 	:= 4

				PLSIVPRO("",cSigla,cCrm,cUf,nIdx,"E",aDados,nil,cCbosExe)
				PLSXSCU("",cSigla,cCrm,cUf,"E",NIL,nil,nil,cNome,cCbosExe,cData)

			Endif
			cCodBAU := ""
			cEspExe := ""

			If BB0->( Found() )
				cSlgRda := BB0->BB0_CODSIG
				cCrmRda := BB0->BB0_NUMCR
				cEstRda := BB0->BB0_ESTADO
				cNomPre := BB0->BB0_NOME
				//Aqui eu faco um tratamento para que leve la para o BD7 o codigo
				//da RDA (se o profissional for uma RDA) executante no campo BD7_CDPFPR
				nRecBAU := BAU->(Recno())
				nOrdBAU := BAU->(IndexOrd())
				BAU->(DbSetOrder(5))
				If BAU->(MsSeek(xFilial("BAU")+BB0->BB0_CODIGO))
					cCodBAU := BAU->BAU_CODBB0
					If PlsAliasExi("BQ1") .and. !Empty(cCbosExe)
						BAQ->(DbSetOrder(4))
						If BAQ->( MsSeek( xFilial("BAQ")+PlsIntPad()+cCbosExe ) )
							BQ1->(DbSetOrder(1))
							If BQ1->(MsSeek(xFilial("BQ1")+BB0->BB0_CODIGO+BAQ->BAQ_CODESP))
								cEspExe := BAQ->BAQ_CODESP
							Endif
						Endif
					Endif
				Endif
				BAU->(DbGoTo(nRecBAU))
				BAU->(DbSetOrder(nOrdBAU))
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Limpa as variaveis de Especialidade e CBOs do exec. e sol. do evento	  Ё 
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды			
			cCbosSol	:= ""
			cCbosExe	:= ""
			cEspPro 	:= ""

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Monta o tipo de participacao conforme a tabela bwt de/para				 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aSlvBWT := aClone(aMatBWT)
			lEntrou := .F.
			while Len(aMatBWT) > 0 .and. ( nPos := aScan( aMatBWT,{ |x|x[3]==aMatEqu[1] .or. Empty(aMatEqu[1]) } ) ) > 0
				AaDd( aTpPRe2,{ aMatBWT[nPos,2],If(Empty(cConPrEx),cCodRP,cConPrEx),If(Empty(cNomRdEx),cNomRda,cNomRdEx),cCrmRda,cSlgRda,cEstRda,cNomPre,.T.,cCodBAU,cEspExe,PlRetUnp(aMatBWT[nPos,2]) } )
				lEntrou := .T.
				nSize := Len(aMatBWT)
				aDel(aMatBWT,nPos)
				aSize(aMatBWT,nSize-1)
			Enddo
			If !lEntrou
				AaDd( aTpPRe2,{ GetNewPar("MV_PLSNAPL","O"),If(Empty(cConPrEx),cCodRP,cConPrEx),If(Empty(cNomRdEx),cNomRda,cNomRdEx),cCrmRda,cSlgRda,cEstRda,cNomPre,.T.,cCodBAU,cEspExe,PlRetUnp( GetNewPar("MV_PLSNAPL","O")) } )
			EndIf
			aMatBWT := aClone(aSlvBWT)

			cCdMbEq  := ""
			cCrmRda := ""
			cSlgRda := ""
			cEstRda := ""
			cNomPre := ""
		EndDo
		AaDd( aMatIte, {"POSENV" , aClone(aPosEnv) } ) //posicao profissional enviada para um determinado evento
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Marca no Array aMatM o Procedimento utilizado                 			 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cCodPro := PLSPCONGR("CODIGOPROCEDIMENTO",cGuia+cTagProc,aMatM,nil,.T.,nil,nil,cCodPeg)
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		aClonTp := {}

		If Len(aTpPRe2) > 0
			lMemEqui := .T.
			//se o cara mandou a participacao por mebro da equipe o sistema esquece todas as participacoes e so grava as participacaoes da equipe
			For nPosXX:=1 to Len(aMatIte)
				If alltrim(aMatIte[nPosXX][1]) == "ATPPAR"
					aClonTp := aClone(aMatIte[nPosXX][2])
					nSize := Len(aMatIte)
					aDel(aMatIte,nPosXX)
					aSize(aMatIte,nSize-1)
					exit
				Endif
			Next

			AaDd( aMatIte, {"ATPPAR" , aClone(aTpPRe2) } )

			// se a operadora quiser que independente dos membros de equipe o sistema sempre importe as demais unidades - referentes ao CUSTO e FILME (BD7's)
			// ela deve informar neste parametro as classes de operadora que ela deseja que esta regra seja valida.
			// IMPORTANTE - Se as classes que identificam as RDAS DE COOPERATIVAS estiverem neste parametro, pode dar problema
			// por exemplo, a COOPERATIVA DE ANESTESISTAS DE BELO HORIZONTE manda so o AUX no arquivo. Se ele entrar nesse if
			// o sistema ira importar o CUSTO e FILME por exemplo.
			// unidades referentes ao CUsto e Filme:
			// aUnidades := {"COP","COR","UCO","FIL","DOP","CRR","INC","TCR","VDI","VMD","VMT","VTX","REA"}

			If  alltrim(cTipPOr) $ GetNewPar("MV_PTRTAEV",'')
				xPt := aScan(aMatIte,{|x| x[1] == "ATPPAR"})

				aUnidades := {"COP","COR","UCO","FIL","DOP","CRR","INC","TCR","VDI","VMD","VMT","VTX","REA"}
				If ExistBlock("PLSXMLAUN")
					aUnidades := ExecBlock( "PLSXMLAUN",.F.,.F.,aUnidades )
				Endif

				For nI:=1 to Len(aClonTp)
					If (nPos := aScan(aMatIte[xPt][2],{|x| alltrim(x[1]) == alltrim(aClonTp[nI][1])})) == 0
						aadd(aMatIte[xPt][2],aClone(aClonTp[nI]))
						aMatIte[xPt][2][Len(aMatIte[xPt][2])][11] := aClone(aUnidades)
					Endif
				Next
			Endif
		Endif
		//se o prestador esta mandando participacoes que ele ja mandou de um determinado procedimento, eu sou obrigado a criar outro evento,
		//pois de fato sao 2 procedimentos distintos... mesmo que a hora e data seja a mesma (porque os hospitais erram mto a digitacao...)
		lForPro := .F.
		For nI:= 1 to Len(aPosEnv)
			If _RtPos('CODPAD',aMatIte) > 0 .and. _RtPos('CODPRO',aMatIte) > 0 .and. _RtPos('HORINI',aMatIte) > 0  .and. _RtPos('HORFIM',aMatIte) > 0 .and. ;
					_RtPos('DATPRO',aMatIte) > 0 .and. _RtPos('QTDAUT',aMatIte) > 0 .and. _RtPos('ATPPAR',aMatIte) > 0  .and. _RtPos('VLRAPR',aMatIte) > 0
				//VARIAVEIS DE POSICIONAMENTO

				For nT := 1 To Len(aItens)
					nPCODPAD1 := _RtPos('CODPAD',aItens[nT])
					nPCODPAD2 := _RtPos('CODPAD',aMatIte)
					nPCODPRO1 := _RtPos('CODPRO',aItens[nT])
					nPCODPRO2 := _RtPos('CODPRO',aMatIte)
					nPHORINI1 := _RtPos('HORINI',aItens[nT])
					nPHORINI2 := _RtPos('HORINI',aMatIte)
					nPHORFIM1 := _RtPos('HORFIM',aItens[nT])
					nPHORFIM2 := _RtPos('HORFIM',aMatIte)
					nPDATPRO1 := _RtPos('DATPRO',aItens[nT])
					nPDATPRO2 := _RtPos('DATPRO',aMatIte)
					nPQTDAUT1 := _RtPos('QTDAUT',aItens[nT])
					nPQTDAUT2 := _RtPos('QTDAUT',aMatIte)
					xVCODPAD2 := aMatIte[nPCODPAD2,2]
					xVCODPRO2 := aMatIte[nPCODPRO2,2]
					xVHORINI2 := aMatIte[nPHORINI2,2]
					xVHORFIM2 := aMatIte[nPHORFIM2,2]
					xVDATPRO2 := aMatIte[nPDATPRO2,2]
					xVQTDAUT2 := aMatIte[nPQTDAUT2,2]

					If aItens[nT,nPCODPAD1, 2] == xVCODPAD2 .AND.;
							aItens[nT,nPCODPRO1][2] == xVCODPRO2   .and. ;//CODPRO
						aItens[nT,nPHORINI1][2] == xVHORINI2   .and. ;//HORINI
						aItens[nT,nPHORFIM1][2] == xVHORFIM2   .and. ;//HORFIN
						aItens[nT,nPDATPRO1][2] == xVDATPRO2  .and. ;//DATPRO
						aItens[nT,nPQTDAUT1][2] == xVQTDAUT2  .and. (nJ:=_RtPos('POSENV',aItens[nT])) > 0

						If aScan(aItens[nT][nJ][2],{|x| x == aPosEnv[nI] }) > 0

							lForPro := .T.
							exit

						Endif
					EndIf
				Next nT

			Endif
		Next

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//| Indica se os eventos deverЦo ser aglutinados ou se ele     |
		//| ira criar um BD6 para cada evento enviado a regra de aglutinacao eh      |
		//| data + hora + evento + tipo tabela + qtd                                 |
		//| Nao se soma a quantidade pois o cara esta informando as parta	1234icipacoes    |
		//| em separado referente a um mesmo evento, ou seja, eh um evento so com    |
		//| com varias participacoes												 |
		//| O PADRAO EH SEMPRE AGLUTINAR - QUANDO TEM MEMBRO DE EQUIPE				 |
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lMemEqui .and. !lForPro .And. GetNewPar("MV_PLTISME",.T.)
			If _RtPos('CODPAD',aMatIte) > 0 .and. _RtPos('CODPRO',aMatIte) > 0 .and. _RtPos('HORINI',aMatIte) > 0  .and. _RtPos('HORFIM',aMatIte) > 0 .and. ;
					_RtPos('DATPRO',aMatIte) > 0 .and. _RtPos('QTDAUT',aMatIte) > 0 .and. _RtPos('ATPPAR',aMatIte) > 0  .and. _RtPos('VLRAPR',aMatIte) > 0
				lEnAqu := .F.
				For nT:=1 to Len(aItens)

					nPCODPAD1 := _RtPos('CODPAD',aItens[nT])
					nPCODPAD2 := _RtPos('CODPAD',aMatIte)
					nPCODPRO1 := _RtPos('CODPRO',aItens[nT])
					nPCODPRO2 := _RtPos('CODPRO',aMatIte)
					nPHORINI1 := _RtPos('HORINI',aItens[nT])
					nPHORINI2 := _RtPos('HORINI',aMatIte)
					nPHORFIM1 := _RtPos('HORFIM',aItens[nT])
					nPHORFIM2 := _RtPos('HORFIM',aMatIte)
					nPDATPRO1 := _RtPos('DATPRO',aItens[nT])
					nPDATPRO2 := _RtPos('DATPRO',aMatIte)
					nPQTDAUT1 := _RtPos('QTDAUT',aItens[nT])
					nPQTDAUT2 := _RtPos('QTDAUT',aMatIte)
					xVCODPAD2 := aMatIte[nPCODPAD2,2]
					xVCODPRO2 := aMatIte[nPCODPRO2,2]
					xVHORINI2 := aMatIte[nPHORINI2,2]
					xVHORFIM2 := aMatIte[nPHORFIM2,2]
					xVDATPRO2 := aMatIte[nPDATPRO2,2]
					xVQTDAUT2 := aMatIte[nPQTDAUT2,2]

					If aItens[nT,nPCODPAD1, 2] == xVCODPAD2 .AND.;
						aItens[nT,nPCODPRO1][2] == xVCODPRO2   .and. ;//CODPRO
						aItens[nT,nPHORINI1][2] == xVHORINI2   .and. ;//HORINI
						aItens[nT,nPHORFIM1][2] == xVHORFIM2   .and. ;//HORFIN
						aItens[nT,nPDATPRO1][2] == xVDATPRO2  .and. ;//DATPRO
						aItens[nT,nPQTDAUT1][2] == xVQTDAUT2

						nPos:=nT


						aItens[nPos][_RtPos('VLRAPR',aItens[nPos])][2] += aMatIte[_RtPos('VLRAPR',aMatIte)][2]    //VLRAPR
						//nesta regra eu garanto que vou importar todas as composicoes que foram de fato enviadas pelo prestador
						//se a posicao 11 do array estiver vazia significa que o prestador me mandou esta composicao
						//sei isso por causa deste For nI:=1 to Len(aClonTp) la encima
						If (nJ:=_RtPos('ATPPAR',aMatIte)) > 0 .and. (xPto:=_RtPos('ATPPAR',aItens[nPos])) > 0
							For nP:=1 to Len(aMatIte[nJ][2])
								If  (nZo := aScan(aItens[nPos][xPto][2],{|x| alltrim(x[1]) == alltrim(aMatIte[nJ][2][nP][1]) })) > 0
									If Len(aItens[nPos][xPto][2][nZo][11]) > 0 .and. Empty(aItens[nPos][xPto][2][nZo][7])//testo se o profissional ainda nao foi preenchido, se nao foi ainda significa que a participacao ta livre, entao eu uso ela
										//If Len(aMatIte[nJ][2][nP][11]) == 0 //----------------esse if aqui com passar do tempo passou a gerar problema em nao gravar todas as composicoes enviadas, mudei pelo Empty(aItens[nPos][xPto][2][nZo][7]) ali acima
											For nE:=1 To Len(aItens[nPos][xPto][2][nZo])
												If ValType(aItens[nPos][xPto][2][nZo][nE]) <> 'A'
													aItens[nPos][xPto][2][nZo][nE] := aMatIte[nJ][2][nP][nE]
												Else
													aItens[nPos][xPto][2][nZo][nE] := aClone(aMatIte[nJ][2][nP][nE])
												Endif
											Next
										//Endif
									Endif
								Else
									aadd(aItens[nPos][xPto][2],aClone(aMatIte[nJ][2][nP]))
								Endif

							Next
						Endif
						//neste array eu tenho efetivamente todas as participacoes que realmente foram enviadas para um determinado procedimento
						If (nJ:=_RtPos('POSENV',aItens[nPos])) > 0
							For nP:=1 to Len(aPosEnv)
								aadd(aItens[nPos][nJ][2],aPosEnv[nP])
							Next
						Endif
						lEnAqu := .T.
						exit
					Endif
				Next nT
				If !lEnAqu
					aMatIte := aSort( aMatIte,,, { |x, y| x[1] < y[1] } )
					AaDd(aItens,aClone(aMatIte))
				Endif
			Else
				aMatIte := aSort( aMatIte,,, { |x, y| x[1] < y[1] } )
				AaDd(aItens,aClone(aMatIte))
			Endif
		Else
			aMatIte := aSort( aMatIte,,, { |x, y| x[1] < y[1] } )
			AaDd(aItens,aClone(aMatIte))
		Endif
	EndDo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Outras Despesas															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While !Empty( ( cCodPro := PLSPCONGR("CODIGOPROCEDIMENTO",cGuia+"\OUTRASDESPESAS\DESPESA\SERVICOSEXECUTADOS",aMatM,nil,.F.,nil,nil,cCodPeg) ) )
		lAchouVlr  := .F. //Reinicializa a variavel de valor apresentado
		nPosVlrApr := 0 //Reinicializa a posicao da tag CODIGO para verificar se foi informado o valor do procedimento
		cCodProxml	:=	""
		aMatIte := {}
		AaDd( aMatIte, {"SEQMOV" , cCont } )
		cCont := soma1(cCont)

		cCodPad := PLSPCONGR("CODIGOTABELA",cGuia+"\OUTRASDESPESAS\DESPESA\SERVICOSEXECUTADOS",aMatM,nil,.T.,.F.,nil,cCodPeg)
		cSlvPad := cCodPad
		cDescric := PLSPCONGR("DESCRICAOPROCEDIMENTO",cGuia+"\OUTRASDESPESAS\DESPESA\SERVICOSEXECUTADOS",aMatM,nil,.T.,.F.,nil,cCodPeg)
		cSlvDes := cDescric
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		cSlvPro := cCodPro

		cCodPad := PLSVARVINC('87', 'BR4', cCodPad) // Vinculo Terminologia de tipo de tabelas Tabela 87 TISS
		cCodPad := padr(cCodPad,tamsx3("BR8_CODPAD")[1])
		cCodPro := PLSVARVINC(cSlvPad, 'BR8', cCodPro,cSlvPad+cCodPro) // Vinculo Terminologia de procedimento Tabela 22 TISS


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tipo de Despesa															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cTpProc := AllTrim(PLSPCONGR("CODIGODESPESA",cGuia+"\OUTRASDESPESAS\DESPESA",aMatM,nil,.T.,.F.,nil,cCodPeg))
		cSlvTpPr:= cTpProc
		cVincBkp := PLSVARVINC('25', "", cTpProc) // Vinculo Terminologia de Codigo da despesa Tabela 25 TISS
		If Empty(cVincBkp) // Se nao tem terminologia executa a regra antiga
			Do Case
			Case cTpProc == "01"
				cTpProc := "7" 	//Gases Medicinais
			Case cTpProc == "02"
				cTpProc := "2" 	//Medicamento
			Case cTpProc == "03"
				cTpProc := "1" 	//Material
			Case cTpProc == "04"
				cTpProc := "3" 	//Taxas
			Case cTpProc == "05"
				cTpProc := "4" 	//Diarias
			Case cTpProc == "06"
				cTpProc := "8" 	//Alugueis
			EndCase
		Else
			cTpProc := cVincBkp
		EndIf

		cCodProxml:=cCodPro      
    	dDatRea := PLSAJUDAT( PLSPCONGR("DATAEXECUCAO",cGuia+"\OUTRASDESPESAS\DESPESA\SERVICOSEXECUTADOS",aMatM,nil,nil,nil,nil,cCodPeg) )
		
		PLSXPAD(@cCodPad,@cCodPro,@cDescric,@cTpProc,cTipGui,cVersao,dDatRea)

		BR8->(DbSetOrder(1))
		If !BR8->( MsSeek(xFilial("BR8")+cCodPad+Alltrim(cCodPro)) ) .and. cOrigem <> '2' //nao eh uma solicitacao
			If !PChkTabDup(@cCodPad,Alltrim(cCodPro),cSlvPad) // Caso nao encontre com uma tabela И porque И a outra (criado por casos de mais de uma tabela padrao vinculado a mesma terminologia ex.: 01 e 02 -->> 22
				cCodPad := GetNewPar("MV_PLCDPXM","01")
				cCodPro := GetNewPar("MV_PLPSPXM","99999994")
				cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
			Else
				cDescric := Alltrim(BR8->BR8_DESCRI)
			EndIf
		Elseif Empty(cDescric)
			cDescric := Alltrim(BR8->BR8_DESCRI)
		EndIf


		AaDd( aMatIte, {"CODPAD" , cCodPad } )
		AaDd( aMatIte, {"CODPRO" , cCodPro } )
		AaDd( aMatIte, {"DESPRO" , cDescric } )
		
		If Empty(cCbosExe)
			cCbosExe:= PLSPCONGR(IIf(lHonor,"CBO","CBOS"),cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
		Endif
		
		If Empty(cEspPro)
			cEspPro	:= PLSVARVINC('24', 'BAQ', cCbosExe)
		Endif
		
		If Len(AllTrim(cEspPro)) <= 3
			AaDd( aMatIte, {"ESPPRO" , cEspPro } )
		Endif

		AaDd( aMatIte, {"SLVPAD" , cSlvPad } )
		AaDd( aMatIte, {"SLVPRO" , cSlvPro} )
		AaDd( aMatIte, {"SLVDES" , cSlvDes} )

		nQtd := Val( PLSPCONGR("QUANTIDADEEXECUTADA",cGuia + "\OUTRASDESPESAS\DESPESA\SERVICOSEXECUTADOS",aMatM,,.T.,.F.,nil,cCodPeg) )
		AaDd( aMatIte, {"QTD" , nQtd } )
		AaDd( aMatIte, {"QTDAUT" , nQtd } )
		nRedAcr := Val( PLSPCONGR("REDUCAOACRESCIMO",cGuia+cTagMae,aMatM,nil,.T.,.F.,nil,cCodPeg) )

		AaDd( aMatIte, {"HORINI" , SubStr(PLSPCONGR("HORAINICIAL",cGuia+"\OUTRASDESPESAS\DESPESA\SERVICOSEXECUTADOS",aMatM,nil,.T.,nil,nil,cCodPeg),1,5) } )
		AaDd( aMatIte, {"HORFIM" , SubStr(PLSPCONGR("HORAFINAL",cGuia+"\OUTRASDESPESAS\DESPESA\SERVICOSEXECUTADOS",aMatM,,.T.,nil,nil,cCodPeg),1,5) } )
		AaDd( aMatIte, {"DATPRO" , PLSAJUDAT( PLSPCONGR("DATAEXECUCAO",cGuia+"\OUTRASDESPESAS\DESPESA\SERVICOSEXECUTADOS",aMatM,,.T.,nil,nil,cCodPeg) ) } )


		aSlvTprec := aClone(aTpPRec)
		If Len(aTpPRec) == 0
			For nPos:=1 to Len (aMatBWT)
				AaDd( aTpPRec,{ aMatBWT[nPos,2],If(Empty(cConPrEx),cCodRP,cConPrEx),If(Empty(cNomRdEx),cNomRda,cNomRdEx),cCrmRda,cSlgRda,cEstRda,cNomPre,.T.,'','',PlRetUnp(aMatBWT[nPos,2]) } )
			Next
		Endif
		If Len(aTpPRec) > 0
			AaDd( aMatIte, {"ATPPAR" , aTpPRec } )
		Endif
		aTpPRec := aClone(aSlvTprec)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se foi informado valor da despesa processada  		        	 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nPosVlrApr := aScan (aMatM,{ |x|x[1] == "CODIGOPROCEDIMENTO" .and. (alltrim(cSlvPro) == alltrim(x[2]) .or. alltrim(cCodProxml) == alltrim(x[2]) ) .And. "\OUTRASDESPESAS" $ x[3]})
		If nPosVlrApr <> 0
			nPosVlrApr ++
			While nPosVlrApr <= len(aMatM) .And. aMatM[nPosVlrApr][1] <> "CODIGO"
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Se achar a tag de valor, alimenta o array com o que foi apresentado nela Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If aMatM [nPosVlrApr][1] == "VALORUNITARIO"
					nVlrApr := Val( strtran( PLSPCONGR("VALORUNITARIO",cGuia+"\OUTRASDESPESAS\DESPESA\SERVICOSEXECUTADOS",aMatM,nil,.T.,.F.,nil,cCodPeg),',',"." ) )
					nVlrTotPrc := Val( strtran( PLSPCONGR("VALORTOTAL",cGuia+cTagMae,aMatM,nil,.T.,.F.,nil,cCodPeg),',',"." ) )
					//::::::::::::::: Somatoria do Valor Total da Guia ::::::::::::::: \\
					nValorTotG += (nQtd * nVlrApr)
					If nRedAcr == 1 .And. nVlrTotPrc > nValorTotG
						nVlrApr := nVlrTotPrc / nQtd
					EndIf
					AaDd( aMatIte, {"VLRAPR" , nVlrApr } )
					lAchouVlr := .T.
					Exit
				EndIf
				nPosVlrApr ++
			EndDo
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se nao achou a tag de valorunitario alimenta o Array com o valor zerado	 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If !lAchouVlr
			AaDd( aMatIte, {"VLRAPR" , 0 } )
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Marca no Array aMatM a Despesa utilizada                    			 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cCodPro := PLSPCONGR("CODIGOPROCEDIMENTO",cGuia+"\OUTRASDESPESAS\DESPESA\SERVICOSEXECUTADOS",aMatM,nil,.T.,nil,nil,cCodPeg)
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])

		AaDd( aMatIte, {"TPPROC" , cTpProc } )
		AaDd(aItens,aMatIte)
	EndDo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё OPM Solicitadas	-- OPMESOLICITADAS\OPMESOLICITADA\IDENTIFICACAOOPME\CODIGOPROCEDIMENTO
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

	If cTipo == "3" .AND. cOrigem == "2"
		cTagMae 	:= "\ANEXOCLINICOPRORROGACAO"
		cTagFull	:= ""
	Else
		cTagMae 	:= "\ANEXOCLINICO"
		cTagFull	:= cTagMae + "\SOLICITACAOOPME\OPMESOLICITADAS\OPMESOLICITADA\IDENTIFICACAOOPME"
	EndIf
	While !Empty( ( cCodPro := PLSPCONGR("CODIGOPROCEDIMENTO",cGuia+cTagFull,aMatM,,.T.,nil,nil,cCodPeg) ) )
		aMatIte := {}
		AaDd( aMatIte, {"SEQMOV" , cCont } )
		cCont := soma1(cCont)

		cCodPad := PLSPCONGR("CODIGOTABELA",cGuia+cTagFull,aMatM,,.T.,.F.,nil,,cCodPeg)
		cSlvPad := cCodPad
		cDescric := PLSPCONGR("DESCRICAOPROCEDIMENTO",cGuia+cTagFull,aMatM,,.T.,.F.,nil,cCodPeg)
		cSlvDes := cDescric
		cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
		cSlvPro := cCodPro

		cCodPad := PLSVARVINC('87', 'BR4', cCodPad) // Vinculo Terminologia de tipo de tabelas Tabela 87 TISS
		cCodPad := padr(cCodPad,tamsx3("BR8_CODPAD")[1])
		cCodPro := PLSVARVINC(cSlvPad, 'BR8', cCodPro,cSlvPad+cCodPro) // Vinculo Terminologia de procedimento Tabela 22 TISS

		PLSXPAD(@cCodPad,@cCodPro,@cDescric,,cTipGui,cVersao)

		BR8->(DbSetOrder(1))
		If !BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) ) .and. cOrigem <> '2' //nao eh uma solicitacao
			If !PChkTabDup(@cCodPad,cCodPro,cSlvPad) // Caso nao encontre com uma tabela И porque И a outra (criado por casos de mais de uma tabela padrao vinculado a mesma terminologia ex.: 01 e 02 -->> 22
				cCodPad := GetNewPar("MV_PLCDPXM","01")
				cCodPro := GetNewPar("MV_PLPSPXM","99999994")
				cCodPro := padr(cCodPro,tamsx3("BR8_CODPSA")[1])
			Else
				cDescric := Alltrim(BR8->BR8_DESCRI)
			EndIf
		Elseif Empty(cDescric)
			cDescric := Alltrim(BR8->BR8_DESCRI)
		EndIf

		AaDd( aMatIte, {"CODPAD" , cCodPad } )
		AaDd( aMatIte, {"CODPRO" , cCodPro } )
		AaDd( aMatIte, {"DESPRO" , cDescric } )

		If Empty(cCbosExe)
			cCbosExe:= PLSPCONGR(IIf(lHonor,"CBO","CBOS"),cGuia+cTagMae + cTagEquip,aMatM,,.T.,.F.,nil,cCodPeg)
		Endif
		
		If Empty(cEspPro)
			cEspPro	:= PLSVARVINC('24', 'BAQ', cCbosExe)
		Endif
		
		If Len(AllTrim(cEspPro)) <= 3
			AaDd( aMatIte, {"ESPPRO" , cEspPro } )
		Endif

		AaDd( aMatIte, {"SLVPAD" , cSlvPad } )
		AaDd( aMatIte, {"SLVPRO" , cSlvPro} )
		AaDd( aMatIte, {"SLVDES" , cSlvDes} )

		nQtd := Val( PLSPCONGR("QUANTIDADESOLICITADA",cGuia+cTagMae+"\SOLICITACAOOPME\OPMESOLICITADAS\OPMESOLICITADA",aMatM,,.T.,.F.,nil,cCodPeg) )
		AaDd( aMatIte, {"QTD" , nQtd } )
		AaDd( aMatIte, {"QTDAUT" , nQtd } )
		nVlrApr := Val( strtran( PLSPCONGR("VALORSOLICITADO",cGuia+cTagMae+"\SOLICITACAOOPME\OPMESOLICITADAS\OPMESOLICITADA",aMatM,,.T.,.F.,nil,cCodPeg),',',"." ) )
		AaDd( aMatIte, {"VLRAPR" , nVlrApr } )
		AaDd(aItens,aMatIte)
	EndDo
EndIf

// Em alguns casos no XMOV estava indo a RDA em branco, ocasionava geraГЦo indevida de PEGs
If Empty(PLSRETDAD( aDados,"CODRDA","" ))
	AaDd( aDados, {"CODRDA" , Iif(Empty(cCodRP),cRdaOri,cCodRP)  } )
EndIf

If BE4->( FieldPos("BE4_CNES") ) > 0 .AND. BD5->( FieldPos("BD5_CNES") ) > 0 // Tratamento para alguns clientes И essencia essa informaГЦo na Guia.
	AaDd( aDados, {"CNES" , PLSPCONGR("CNES","\MENSAGEMTISS\PRESTADORPARAOPERADORA\LOTEGUIAS\GUIASTISS\GUIACONSULTA\CONTRATADOEXECUTANTE\",aMatM,nil,.T.,.F.,nil,cCodPeg) } )
EndIf


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AaDd(aRetAux,cTpCab)								//1
AaDd(aRetAux,cCCCab)								//2
AaDd(aRetAux,PLSRETDAD( aDados,"CODRDA",cCodRP ))  //3
AaDd(aRetAux,PLSRETDAD( aDados,"NOMRDA",cNomCont ))	//4
AaDd(aRetAux,PLSRETDAD( aDados,"TPCRDA","" ))  		//5
AaDd(aRetAux,PLSRETDAD( aDados,"CCRDA","" ))   		//6
AaDd(aRetAux,cMatric)                           	//7
AaDd(aRetAux,cNomeUsu)                          	//8
AaDd(aRetAux,cNumeLot)                          	//9
AaDd(aRetAux,cNumImp)                          		//10
AaDd(aRetAux,lHonor)                            	//11
AaDd(aRetAux,lResInt)                           	//12
AaDd(aRetAux,cNumeSeq)                          	//13
AaDd(aRetAux,PLSAJUDAT(cData))                  	//14
AaDd(aRetAux,cRdaOri)                           	//15
AaDd(aRetAux,"")                           	//16 CNES
AaDd(aRetAux, nValorTotG )                       //17 Valor Total da Guia
AaDd(aRetAux, cAtenRN )                       //18 Atendimento RN
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё processa a guia															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lOk .And. lProcLog
	cNumLib := PLSRETDAD( aDados,"NUMLIB","" )
	If !Empty( cNumLib ) .And. PLSRETDAD( aDados,"ORIGEM","" ) == '1'
		PLSAJULIB(cNumLib,aItens)
	EndIf
	if !l974Xml
		If !lOnline
			If GetRpoRelease()=="R1.1"
				oSelf:incRegua1("RDA [" + AllTrim(cRdaOri) + "] Guia Prest. [" + cNumImp + "]")
			Else
				IncProc("Prestador [" + AllTrim(cRdaOri) + "] Guia Prest. [" + cNumImp + "]")
				ProcessMessage()
			Endif
		EndIf
	endIf
	aRet := PLSXAUTP(aDados,aItens)
	If Len(aRet) > 0 .AND. Len(aRet[10]) > 0
		If (nPos := aScan( aRet[10], {|x| Alltrim(x[1]) == "LOCAL DIGITACAO" .AND. Empty(x[2]) } )) > 0
			aRet[10,nPos,2] := PLSRETDAD( aDados,"CODLDP","" )
		EndIf
		If (nPos := aScan( aRet[10], {|x| Alltrim(x[1]) == "PROTOCOLO" .AND. Empty(x[2]) } )) > 0
			aRet[10,nPos,2] := cCodPeg
		EndIf
	EndIf
	BXX->(dbSetOrder(6))//BXX_FILIAL + BXX_CODINT +  BXX_CODPEG
	If BXX->(msSeek(xFilial("BXX")+cOpeMov+cCodPeg)) // ATUALIZO O VALOR DA BXX
		If BXX->BXX_VLRTOT == 0 .AND. nValorTotG > 0 // Atualizo o valor total
			BXX->(Reclock("BXX",.F.))
				BXX->BXX_VLRTOT := nValorTotG
			BXX->(MsUnlock())
		EndIf
	EndIf
	//se estou importando um XML vou alimentar a nova tabela BXV com a chave da guia que acabei de criar
	If PlsAliasExi('BXV') .and. Funname() == "PLSA974" .and. nSeqGui > 0
		BXX->(dbSetOrder(6))//BXX_FILIAL + BXX_CODINT +  BXX_CODPEG
		If BXX->(msSeek(xFilial("BXX")+cOpeMov+cCodPeg))
			cSeqBXX   := Padr(BXX->BXX_SEQUEN,tamsx3('BXV_CHVALI')[1])
		Endif

		cChvGuia := strtran(strtran(strtran(aRet[2],'-',''),space(2),''),space(1),'')
		cSeqGuia := strzero(nSeqGui,3)
		If !Empty(cSeqBXX)
			BXV->(DbSetOrder(1))
			If BXV->(MsSeek(xFilial("BXV")+"BXX"+cSeqBXX+cSeqGuia))
				While !BXV->(Eof()) .and. BXV->(BXV_FILIAL+BXV_ALIAS+BXV_CHVALI+BXV_SEQGUI) == xFilial("BXV")+"BXX"+cSeqBXX+cSeqGuia

					BXV->(Reclock("BXV",.F.))
					BXV->BXV_CHVGUI := cChvGuia
					BXV->(MsUnlock())

					BXV->(DbSkip())
				Enddo
			Endif
		Endif
	Endif
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( { aRetAux,aRet } )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    VerMembro   ЁAutor  Ё Daher                    Ё Data Ё 04/11/2014 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁValida membro de equipe  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
// o objetivo dessa funcao eh verificar se o membro de equipe em questao eh daquele procedimento ou nao
static Function VerMembro(nIndMat,nIndPro,aMatM,cTipGui)
LOCAL nI 	 := 0
LOCAL nMenor := 0
LOCAL nMaior := 0
LOCAL lRet	 := .T.

If nIndMat > nIndPro
	nMenor := nIndPro
	nMaior := nIndMat
Else
	nMenor := nIndMat
	nMaior := nIndPro
Endif
//percorro do menor para o maior, se todos eles tiverem dentro da TAG PROCEDIMENTOEXECUTADO significa que o membro de equipe
//faz parte daquele procedimnto
For nI:=nMenor to nMaior                               //se eu passei pela tag codigo procedimento ja to em outro procedimento
	If cTipGui <> '06'
		If !("PROCEDIMENTOEXECUTADO" $ aMatM[nI][3]) .OR. ("CODIGOPROCEDIMENTO" $ alltrim(aMatM[nI][1]) .AND. nI <>nIndPro)
		     lRet := .F.
		     exit
		Endif
	else
		If !("PROCEDIMENTOREALIZADO" $ aMatM[nI][3] .AND. "PROCEDIMENTOSREALIZADOS" $ aMatM[nI][3]) .OR. ("CODIGOPROCEDIMENTO" $ alltrim(aMatM[nI][1]) .AND. nI <>nIndPro)
		     lRet := .F.
		     exit
		Endif
	Endif
Next

return  lRet
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    PlsIsSen   ЁAutor  Ё                           Ё Data Ё 04/11/2014 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁValida liberacao  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
// o objetivo dessa funcao eh verificar se o membro de equipe em questao eh daquele procedimento ou nao
Function PlsIsSen(cTipo)
Local 	lRet	:= .T.
DEFAULT cTipo 	:= '2'

If cTipo == '2'
	BEA->(DBSETORDER(1))
	If !BEA->( MSSEEK(XFILIAL('BEA')+PADR(ALLTRIM(CNUMSEN),18)))
		BEA->(DBSETORDER(14))
		If !BEA->( MSSEEK(XFILIAL('BEA')+PADR(ALLTRIM(CNUMSEN),9)))

			If BEA->(FieldPos("BEA_GUIPRE"))> 0
				cAliasTrb	:= GetNextAlias()
				BeginSql Alias cAliasTrb
					SELECT BEA.R_E_C_N_O_ FROM %table:BEA% BEA
					WHERE BEA_FILIAL = %exp:xFilial("BEA")%
					AND BEA_GUIPRE 	= %exp:cNumImp%
					AND BEA.%NotDel%
				Endsql

				If (cAliasTrb)->(Eof())
					lRet:=.F.
					lFoundAut := .f.
					nRecnoAut := 0
				Else
					BEA->(DbGoto((cAliasTrb)->R_E_C_N_O_))
					(cAliasTrb)->(DbCloseArea())
					lFoundAut := .t.
					nRecnoAut := BEA->(Recno())
				Endif
			Else
				lRet:=.F.              
				lFoundAut := .f.
				nRecnoAut := 0
			Endif

		Else
			lFoundAut := .t.
			nRecnoAut := BEA->(Recno())
		Endif
	Else
		lFoundAut := .t.
		nRecnoAut := BEA->(Recno())
	Endif
Else
	BE4->(DbSetOrder(2))
	If !BE4->( MSSEEK( XFILIAL('BE4')+PADR(CNUMSEN,18)))
		BE4->(DbSetOrder(7))
		If !BE4->( MSSEEK( XFILIAL('BE4')+PADR(CNUMSEN,9)))
			lRet:=.F.
			lFoundAut := .f.
			nRecnoAut := 0
		Else
			lFoundAut := .t.
			nRecnoAut := BE4->(Recno())
		Endif
	Else
		lFoundAut := .t.
		nRecnoAut := BE4->(Recno())
	Endif
Endif

return lRet

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao	 ЁPBusProfs  ЁAutor  Ё Daher                      Ё Data Ё 04.02.15 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё																	Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PBusProfs(cCodigo,lOnlyRDA,cSigla,cCrm,cCodUf,cNome,cCbos,cData)
LOCAL lAchou := .f.


If !Empty(cCodigo)
	//quando a variavel lOnlyRDA estiver .t. eh porque somente devo procurar na RDA
	If lOnlyRDA
		BAU->( DbSetOrder(1) ) //BAU_FILIAL + BAU_CODIGO
		lAchou := BAU->( MsSeek( xFilial("BAU")+cCodigo ) )
		//se naoa chou vou buscar tambem pelo CPF/cnpj
		If !lAchou
			BAU->( DbSetOrder(4) ) //BAU_FILIAL + BAU_CPFCGC
			lAchou := BAU->( MsSeek( xFilial("BAU")+cCodigo ) )
		Endif
		If lAchou
			//retorno true e alimento as variais para serem utilizadas pela rotina
			CCODRP 	:= BAU->BAU_CODIGO 
			CNOMRDA := BAU->BAU_NOME 
			CNOMPRE := BAU->BAU_NOME 
		Else
			CCODRP 	:= ""
			CNOMRDA := ""
			CNOMPRE := ""
		Endif
	Else
	
		BB0->( DbSetOrder(1) ) //BB0_FILIAL + BB0_CODIGO
		lAchou := BB0->( MsSeek( xFilial("BB0")+cCodigo ) )
		//se naoa chou vou buscar tambem pelo CPF/cnpj
		If !lAchou
			BB0->( DbSetOrder(3) ) //BB0_FILIAL + BB0_CPF
			lAchou := BB0->( MsSeek( xFilial("BB0")+cCodigo ) )
		Endif
		If lAchou			
			cCrm	:= BB0->BB0_NUMCR
			cCodRP	:= BB0->BB0_CODIGO
			cSigla	:= BB0->BB0_CODSIG
			cCodUf	:= BB0->BB0_ESTADO
			cCpfCGC	:= BB0->BB0_CGC
			cNome	:= BB0->BB0_NOME		              										
		Else
			//se eu nao achei pode ser que ele tenha me mandado uma rda
			//mas eu nao vou desposicionar minha rda principal
			nRecBAU := BAU->(Recno())
			nOrdBAU := BAU->(Indexord())
			BAU->( DbSetOrder(1) ) //BAU_FILIAL + BAU_CODIGO
			lAchou := BAU->( MsSeek( xFilial("BAU")+cCodigo ) )
			//se naoa chou vou buscar tambem pelo CPF/cnpj
			If !lAchou
				BAU->( DbSetOrder(4) ) //BAU_FILIAL + BAU_CPFCGC
				lAchou := BAU->( MsSeek( xFilial("BAU")+cCodigo ) )
			Endif
			//ai pela RDA eu chego no BB0
			If lAchou
				BB0->( DbSetOrder(1) ) //BB0_FILIAL + BB0_CPF
				lAchou := BB0->( MsSeek( xFilial("BB0")+BAU->BAU_CODBB0 ) )
				If lAchou
					cCrm	:= BB0->BB0_NUMCR
					cCodRP	:= BB0->BB0_CODIGO
					cSigla	:= BB0->BB0_CODSIG
					cCodUf	:= BB0->BB0_ESTADO
					cCpfCGC	:= BB0->BB0_CGC
					cNome	:= BB0->BB0_NOME
				Endif
			Endif
			BAU->(DbGoTo(nRecBAU))
			BAU->(DbSetOrder(nOrdBAU))
			If !lAchou
				cCrm	:= ""
				cCodRP	:= ""
				cSigla	:= ""
				cCodUf	:= ""
				cCpfCGC	:= ""
				cNome	:= ""
			Endif
		Endif
	Endif
Else
	//se eu nao passei o codigo significa que vou buscar o profissional com base nos dados de crm, cUf enviados...
	PLSIVPRO("",cSigla,cCrm,cCodUf,4,,aDados,nil,cCbos)
	PLSXSCU("",cSigla,cCrm,cCodUf,"",NIL,nil,nil,cNome,cCbos,cData)
	lAchou := BB0->( Found() )
Endif

Return lAchou  

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao	 ЁPLSTRCBOS ЁAutor  Ё TOTVS                       Ё Data Ё 04.02.15 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё																	Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/                 
Function PLSTRCBOS(xcCBOS,lTiss3,dData,cCodRda,cCodCrm,cUfCrm,aDadCbo,cSigCrm,cDatLo,cCpf)
Local cCodBB0	:= ""
Local cEspec 	:= ""
Local cVincBkp	:= ""
Local cEspAll 	:= GetNewPar("MV_PESPPLA","'094','055'") //Especialidades genericas a serem utilizadas quando a RDA nao possuir a especialidade enviada no XML.
Local aRetEsp	:= {}
Local aAreaBAQ	:= BAQ->(GetArea())
Local aAreaBB0	:= BB0->(GetArea())
Local aAreaBQ1	:= BQ1->(GetArea())
Local aAreaBAX	:= BAX->(GetArea())
Local nI		:= 0
Local lRet	 	:= .F.
Default cCodRda := ""
Default cCodCrm := ""
Default cUfCrm 	:= ""
Default xcCBOS	:= ""
Default aDadCbo := aClone(aDados)
Default lTiss3	:= .F.
Default dData  := StoD("")
Default cSigCrm:= ""	
Default cDatLo := ""
Default cCpf		:= ""

//senhores, 
//devemos evitar sempre que possivel utilizar caminho de tags dentro do fonte (ex.: \ORIGEM\IDENTIFICACAOPRESTADOR\CPF etc etc)..
//na tiss3 existe o psload3 exatamente para que nao ocorra isso... pois se isso virar rotina a cada mudanca de versao 
//tera que ser alterado todos os fontes com cada tag..

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Localizando a especialidade correspondente ao codigo enviado no XML.     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lTiss3
	If !Empty(xcCBOS)
		cEspec	:= AllTrim(PLSVARVINC('24','BAQ',xcCBOS))
		If Len(AllTrim(cEspec)) > 3
			cEspec := ""
		Endif
	Endif
		
	If !Empty(cUfCrm)
		cVincBkp := AllTrim(PLSVARVINC('59',nil,cUfCrm))
		If !Empty(cVincBkp)
			cUfCrm := cVincBkp
		EndIf
	Endif
	
Else
	If !Empty(xcCBOS)
		BAQ->(DbSetORder(4))//BAQ_FILIAL+BAQ_CODINT+BAQ_CBOS
		If 	BAQ->(MsSeek(xFilial("BAQ") + PlsIntPad() + xcCBOS)) .Or.;
			BAQ->(MsSeek(xFilial("BAQ") + PlsIntPad() + SubStr(xcCBOS,1,4) + "." + SubStr(xcCBOS,5,2)))
			cEspec	:= AllTrim(BAQ->BAQ_CODESP)
		Endif
	Endif
Endif

//tecricamente o sistema nunca deverА entrar aqui pois o cadastro de-para tem que estar preenchido
If Empty(cEspec)
	cSql := " SELECT BAX_CODESP, BAX_ESPPRI, R_E_C_N_O_ REC FROM "+RetSqlName("BAX")
	cSql += " WHERE BAX_FILIAL	= 	'" + xFilial("BAX") + "' "
	cSql += " AND BAX_CODINT 	= 	'" + PlsIntPad() +"' "
	cSql += " AND BAX_CODIGO   	= 	'" + cCodRda + "' "
	cSql += " AND BAX_CODESP 	IN 	(" + cEspAll + ") "
	cSql += " AND (BAX_DATBLO	= 	' ' OR (BAX_DATBLO <> ' ' and BAX_DATBLO > '" + Iif(ValType(dData) == "D",DtoC(dData),dData) + "'))"
	cSql += " AND D_E_L_E_T_   	= 	' ' "
	
	PlsQuery(cSql,"TrbBAX")
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verificando qual a principal especialidade dentre as informadas no parametro "MV_PESPPLA" Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !TrbBAX->(Eof())
		While !TrbBAX->(Eof())
		    aAdd(aRetEsp,{TrbBAX->BAX_CODESP,TrbBAX->BAX_ESPPRI})
			TrbBAX->(DbSkip())
		Enddo
	
		dbSelectArea("BAQ")
		BAQ->(dbSetOrder(1))//BAQ_FILIAL+BAQ_CODINT+BAQ_CODESP
		For nI := 1 to Len(aRetEsp)
			If BAQ->(MsSeek(xFilial("BAQ")+cCodInt+aRetEsp[nI][1]))
				cEspec 	:= AllTrim(BAQ->BAQ_CODESP)
				lRet 	:= .T.
				If aRetEsp[nI][2] == "1"
					Exit
				Endif
			Else
				lRet := .F.
			EndIf
		Next nI
	Endif
	
	TrbBAX->(DbCloseArea())
Else

	PLSIVPRO(cCpf,cSigCrm,cCodCrm,cUfCrm,3,nil,aDadCbo,nil,xcCBOS)
	PLSXSCU("",cSigCrm,cCodCrm,cUfCrm,"",NIL,nil,nil,nil,xcCBOS,cDatLo)
	//eu sempre tenho que considerar o profissional que as funcoes acima acharam,
	//inclusive essas funcoes criam a bq1 tambem
	If BB0->( found() ) 

		cCodBB0	:= BB0->BB0_CODIGO
		//999999 - CBO desconhecido ou nЦo informado pelo solicitante 
		//La na tabela de dominio tem um codigo de especialidade '999999' que deve ser usado
		//quando o prestador desconhece qual eh a especialidade que foi utilizada pelo prestador
		//se o cara informou 99999 siginifa que ele nao quer informar a especialidade,
		//mas nem por isso eu deveri criticar... eu acato e escolho uma especialidade...
		If lTiss3 .and. alltrim(xcCBOS) == '999999'
			lRet := .T.
			BQ1->(dbSetOrder(1))
			If BQ1->(MsSeek(xFilial("BQ1")+cCodBB0))
				cEspec	:= BQ1->BQ1_CODESP
			Endif
		Else		
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Buscando a especialidade no Profissional de Saude      Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea("BQ1")
			BQ1->(dbSetOrder(1))//BQ1_FILIAL + BQ1_CODIGO + BQ1_CODESP
			If BQ1->(MsSeek(xFilial("BQ1")+cCodBB0+cEspec))
				lRet := .T.
			Else
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Buscando a especialidade na Rede de Atendimento        Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				dbSelectArea("BAX")
				BAX->(dbSetOrder(3))//BAX_FILIAL+BAX_CODINT+BAX_CODESP+BAX_CODIGO
				If  BAX->(MsSeek(xFilial("BAX")+PlsIntPad()+cEspec+cCodRda)) .And.;
					(BAX->BAX_DATBLO == StoD("") .Or. (BAX->BAX_DATBLO <> StoD("") .And. BAX->BAX_DATBLO > Iif(ValType(dData) == "D",dData,StoD(dData))))
					lRet := .T.
				Endif
			Endif
		Endif
	Endif
Endif

RestArea(aAreaBAQ)
RestArea(aAreaBB0)
RestArea(aAreaBQ1)
RestArea(aAreaBAX)

Return {lRet,xcCBOS,cEspec}
