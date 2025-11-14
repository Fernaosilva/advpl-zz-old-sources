#INCLUDE "Protheus.ch"
#INCLUDE "FILEIO.CH"
#INCLUDE "TSMTXT.CH"

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥CONVTXTXML≥ Autor ≥Marcelo Alexandre      ≥ Data ≥03.07.2009≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥Funcao para ler arquivo TXT e converter para o XML no modelo≥±±
±±≥          ≥da SEFAZ.                                                   ≥±±
±±≥          ≥Versao de layout contemplado 1.0.4                          ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TRANSMISSAO TSM                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ PROGRAMADOR  ≥ DATA   ≥ BOPS ≥  MOTIVO DA ALTERACAO                   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥              ≥        ≥      ≥                                        ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/

Function ConvTxtXml(cArqTXT,cDir,cTpArq,cDrive,cLogProc,aInfXML,lConverteu,cCNPJEnt,cModalidade,cVersao,aConting,cModalConv)                     

Local cLinha	:= ""
Local cString  	:= "" 
Local cArquivo	:= ""
Local cDirConv  := GetSrvProfString("TSMCONVERT","\CONVERT\")
Local cRootPath := GetSrvProfString("ROOTPATH","")
Local cStartPath:= GetSrvProfString("STARTPATH","")
Local cDirErro  := GetSrvProfString("TSMDIRERRO","")
Local cChave	:= ""
Local cTotal	:= ""
Local cTransp	:= ""
Local cRebTransp:= ""
Local cCobr		:= ""
Local cDup      := ""
Local cInfAdic	:= ""
Local cInfAdFis	:= ""
Local cInfCpl	:= ""
Local cObsCont	:= ""
Local cObsFisc	:= ""
Local cProcRef	:= ""
Local cexporta  := ""
Local cVol		:= ""
Local cLacre	:= ""
Local cXJust	:= ""
Local cNfRef    := ""
Local cEmail    := ""
Local cCompra   := ""

Local nTamanho	:=	0 
Local nHandle	:=	0
Local n1023		:= 1023                            
Local n2046		:= 2046
Local nQbrLin	:= 1023
Local nY		:= 0
Local cCana 	:= ""

Local n01A		:= 0
Local n60B		:= 0
Local n61A		:= 0
Local n62A		:= 0
Local n63A		:= 0
Local n64A		:= 0
Local n65A		:= 0
Local n65B		:= 0
Local n65C		:= 0
Local n65D		:= 0
Local n65E		:= 0
Local n65F		:= 0
Local n65G		:= 0
Local n65H		:= 0
Local n65I		:= 0
Local n66A		:= 0
Local n66B		:= 0
Local n66C		:= 0
Local n67A		:= 0
Local n68A		:= 0
Local n68B		:= 0
Local n68C		:= 0
Local n68D		:= 0
Local n68E		:= 0
Local n69A		:= 0
Local n69B		:= 0
Local n69C		:= 0
Local n69D		:= 0
Local n69E		:= 0
Local n70A		:= 0
Local n71A	    := 0
Local n72A		:= 0
Local n72B 		:= 0
Local n72C 		:= 0
Local n72D 		:= 0
Local n83A 		:= 0					

Local a01A		:= {}
Local a60A		:= {}
Local a60B		:= {}
Local a60C		:= {}
Local a61A		:= {}
Local a62A		:= {}
Local a63A		:= {}
Local a64A		:= {}
Local a65A		:= {}
Local a65B		:= {}
Local a65C		:= {}
Local a65D		:= {}
Local a65E		:= {}
Local a65F		:= {}
Local a65G		:= {}
Local a65H		:= {}
Local a65I		:= {}
Local a66A		:= {}
Local a66B		:= {}
Local a66C		:= {}
Local a67A		:= {}
Local a68A		:= {}
Local a68B		:= {}
Local a68C		:= {}
Local a68D		:= {}
Local a68E		:= {}
Local a69A		:= {}
Local a69B		:= {}
Local a69C		:= {}
Local a69D		:= {}
Local a69E		:= {}
Local a70A		:= {}
Local a71A	    := {}
Local a72A		:= {}
Local a7BA 		:= {}
Local a72C 		:= {}
Local a72D 		:= {}
Local a80A 		:= {}
Local a81A 		:= {}
Local a82A 		:= {}
Local a83A 		:= {}

Local cNewFile  := ""         
Local lIcms     := .F.
Local lIPI      := .F.
Local lPIS      := .F.
Local lCofins   := .F.
Local lII       := .F.
Local lISSQN    := .F.
Local lCopy     := .F.
Local lArqValido	:= .F.

Local cDefICMS  	:= GetPvProfString( "ICMS"   ,"TAG"  ,"" ,cRootPath+cStartPath+"TSM_TXT.INI")
Local cDefIPI   	:= GetPvProfString( "IPI"    ,"TAG"  ,"" ,cRootPath+cStartPath+"TSM_TXT.INI")
Local cDefII    	:= GetPvProfString( "II"     ,"TAG"  ,"" ,cRootPath+cStartPath+"TSM_TXT.INI")
Local cDefPIS   	:= GetPvProfString( "PIS"    ,"TAG"  ,"" ,cRootPath+cStartPath+"TSM_TXT.INI")
Local cDefCOFINS	:= GetPvProfString( "COFINS" ,"TAG"  ,"" ,cRootPath+cStartPath+"TSM_TXT.INI")
Local cDefISSQN		:= GetPvProfString( "ISSQN"  ,"TAG"  ,"" ,cRootPath+cStartPath+"TSM_TXT.INI")
Local cTSM_MODALID 	:= GetSrvProfString("TSM_MODALIDADE","0")
Local cModal		:=	""
Local cStrB20		:=	""
Local cLinAnt		:=	""
Local nBytesArq		:=	0
Local aReg54A		:=	{}
Local aReg55A		:=	{}

Default cArqTXT 	:= ""
Default cTpArq		:= "2"  
Default cLogProc	:= ""
Default aInfXML		:= {}
Default	lConverteu	:=.T.
Default	cModalidade	:=	""
Default	cVersao		:=	"2.00"
Default cModalConv	:=	cModalidade
Default	aConting	:=	{}

lConverteu	:=	.T.
cDir		:=	AllTrim(cDir)
cArqTXT		:=	AllTrim(cArqTXT)
     
If !Empty(cDirConv)
	cDirConv := StrTran(cDirConv,"/","\")
	cDirConv +=	Iif(Right(cDirConv,1)=="\","","\")
Else
	cDirConv :="\CONVERT\"
EndIf


If !ExistDir(cDirConv)
	Makedir(cDirConv)
EndIf

If Empty(cDirErro)
	cDirErro := "\REJEITADOS\"
EndIf

cDirErro 	:= 	StrTran(cDirErro,"/","\")
cDirErro 	+=	Iif(Right(cDirErro,1)=="\","","\")

If !ExistDir(cDirErro)
	Makedir(cDirErro)
EndIf

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Tratamento utilizado para nao permitir a conversao de arquivos maiores que 400KB, sem este tratamento≥
//≥   temos dois problemas:                                                                             ≥
//≥- Quando chegar a +/- 1MB, a leitura do arquivo aborta por "string size overflow"                    ≥
//≥- Se passar por esta etapa, serah gerado um XML baseado neste arquivo maior ainda,                   ≥
//≥  onde a transmissao do mesmo (passo seguinte a conversao) nao serah efetuada devido                 ≥
//≥  ao tamanho jah tratado na conversao.                                                               ≥
//≥                                                                                                     ≥
//≥Este tratamento eh para manter o aqruivo da forma que recebemos, sem efetuar nenhuma conversao.      ≥
//≥Se este arquivo apresentar este problema de tamanho, o mesmo serah movido para a pasta rejeitados com≥
//|  o respectivo erro (arquivo de log).                                                                |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
nHandle	:=	FOpen(cDir+cArqTXT)
If nHandle>=0
	nBytesArq	:= 	FSeek(nHandle,0,FS_END)
	FClose(nHandle)

	If nBytesArq>400000
		lConverteu	:=	.F.
		cLogProc 	+= STR0018+"("+AllTrim(Str(nBytesArq))+" bytes). "+STR0019+cDirErro+STR0020 + CRLF	//"Nao foi possivel efetuar a conversao deste arquivo devido ao seu tamanho ser superior aos 400000 bytes permitidos."###"Este arquivo est· sendo movido para o diretorio "###" a fim de nao comprometer a fila de processamento."
		
		cNewFile	:=	StrTran(AllTrim(cArqTXT),".TXT","")
		MemoWrit(cDirErro+cNewFile+".LOG",STR0018+"("+AllTrim(Str(nBytesArq))+" bytes)")	//"Nao foi possivel efetuar a conversao deste arquivo devido ao seu tamanho ser superior aos 400000 bytes permitidos."
		MemoWrit(cDirErro+cNewFile+".xml","")
	
		If Empty(cDrive)
			If __CopyFile(cDir+cArqTXT,cDirConv+cArqTXT) 
				nErase := FErase(cDir+cArqTXT)
				lCopy := .T.
			EndIF
		Else
			If CpyT2S(cDir+cArqTXT,cDirConv)
				nErase := FErase(cDir+cArqTXT)
				lCopy := .T.
			EndIf
		EndIf
		
		If !lCopy 
			cLogProc 	+= 	STR0007+cDir+cArqTXT+STR0008+cDirConv+cArqTXT+']' + CRLF	//'] Nao foi possivel copiar o arquivo ['###'] para a pasta ['
		EndIf
	        
	  	If nErase < 0
			cLogProc += STR0009+AllTrim(cDir+cArqTXT)+']: FERROR = '+str(FError(),4) + CRLF	//'] (EM USO) Nao foi possivel remover o arquivo ['
		EndIf		 
		
		Return({cArqTXT,cDir,"1"})
	EndIf
EndIf

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Verifica se È um arquivo TXT≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
nHandle	:= FT_FUse(cDir+cArqTXT)
If nHandle<0 
	cLogProc 	+= STR0001+AllTrim(cDir+cArqTXT)+']: FERROR = '+str(FError(),4) + CRLF	//'] (EM USO) Nao foi possivel abrir o arquivo ['
	lConverteu	:=	.F.
	Return({cArqTXT,cDir,"1"})
EndIf

nTamanho	:= 	FT_FLastRec()
If nTamanho<=0
	lConverteu	:=	.F.
	cLogProc 	+= STR0002+AllTrim(cDir+cArqTXT)+STR0003+str(nTamanho,8) + CRLF	//'] Arquivo ['###'] com tamanho invalido: '
	FClose(nHandle) 
	Return({cArqTXT,cDir,"1"})
EndIf

cLinha 	:= FT_FREADLN()

If At("1.0.5",cLinha)>0 .Or. At("1.0.4",cLinha)>0 .Or. At("1.0.3",cLinha)>0
	FT_FSkip()
	cLinha 		:= 	FT_FREADLN()
	lArqValido 	:= 	.T.     
EndIf		

If	!lArqValido .or. !(SubStr(cLinha,1,3) $ "01A")
	lArqValido 	:= 	.F.
	lConverteu	:=	.F.     
	cLogProc 	+= 	STR0004+cArqTXT+" - "+STR0005 + CRLF	//'] Arquivo:'###"Versao de layout invalida."
	FT_FUse()
   	lCopy 		:= 	.F.
	nErase		:= 	0

	cNewFile	:=	StrTran(AllTrim(cArqTXT),".TXT","")
	MemoWrit(cDirErro+cNewFile+".LOG",STR0006)	//"Versao de layout invalida."
	MemoWrit(cDirErro+cNewFile+".xml","")

	If Empty(cDrive)
		If __CopyFile(cDir+cArqTXT,cDirConv+cArqTXT) 
			nErase := FErase(cDir+cArqTXT)
			lCopy := .T.
		EndIF
	Else
		If CpyT2S(cDir+cArqTXT,cDirConv)
			nErase := FErase(cDir+cArqTXT)
			lCopy := .T.
		EndIf
	EndIf

	If !lCopy 
		cLogProc 	+= 	STR0007+cDir+cArqTXT+STR0008+cDirConv+cArqTXT+']' + CRLF	//'] Nao foi possivel copiar o arquivo ['###'] para a pasta ['
	EndIf
        
  	If nErase < 0
		cLogProc += STR0009+AllTrim(cDir+cArqTXT)+']: FERROR = '+str(FError(),4) + CRLF	//'] (EM USO) Nao foi possivel remover o arquivo ['
	EndIf
EndIf
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥      Inutilizacao          ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If lArqValido .And. "PED-INU" $ Upper(cArqTXT)
	If SubStr(cLinha,1,3) $ "01A"
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Controle para garantia de processamento do arquivo da versao correta≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		If StrTran(cVersao,".","")<>SubStr(cLinha,86,3)
			cLogProc 	+= 	"Versao do arquivo texto ["+cArqTXT+"] est· diferente da selecionada na aplicaÁ„o. (Arquivo: "+SubStr(cLinha,86,3)+" # AplicaÁ„o: "+StrTran(cVersao,".","")+")." + CRLF
			lConverteu	:=	.F.
			Return({cArqTXT,cDir,"1"})
		EndIf
		
		a01A := leArq01A(cLinha)
		cLinha := FT_FReadLn()
	EndIf
	
	If SubStr(cLinha,1,3) $ "01B"
		cXJust += '<xJust>'+AllTrim(SubStr(cLinha,4,255))+'</xJust>' 
		FT_FSkip()
		cLinha := FT_FREADLN()				
	EndIf

    If a01A[1][7]==cCNPJEnt
		For n01A := Val(a01A[1][1])  to Val(a01A[1][11])

	      	cString += '<inutNFe xmlns="http://www.portalfiscal.inf.br/nfe" versao="'+cVersao+'">'
	      	
	      	If cVersao>="2.00"
		      	cChave  := a01A[1][3]+a01A[1][10]+a01A[1][7]+a01A[1][13]+a01A[1][2]+a01A[1][1]+a01A[1][1]
	      	Else
				cChave  := a01A[1][3]+a01A[1][7]+a01A[1][13]+a01A[1][2]+a01A[1][1]+a01A[1][1]
			EndIf
			
			cString += '<infInut Id='+'"ID'+cChave+'">'
			cString += '<tpAmb>'+a01A[1][12]+'</tpAmb>'
			cString += '<xServ>'+"INUTILIZAR"+'</xServ>'
			cString += '<cUF>'+a01A[1][3]+'</cUF>'
			cString += '<ano>'+a01A[1][10]+'</ano>'
			cString += '<CNPJ>'+a01A[1][7]+'</CNPJ>'
			cString += '<mod>'+a01A[1][13]+'</mod>'
			cString += '<serie>'+ Iif ( Val(a01A[1][2]) > 0 , AllTrim( Str(Val(a01A[1][2])) ),'0' )+ '</serie>'
			cString += '<nNFIni>'+Alltrim(str(Val(a01A[1][1])))+'</nNFIni>' 
			cString += '<nNFFin>'+Alltrim(str(Val(a01A[1][1])))+'</nNFFin>'
			cString += cXJust
			cString += '</infInut>'
			cString += '</inutNFe>'
			
			//Array de retorno de algumas informacoes para que nao seja necessario executar o XMLPARSER no momento da preparacao dos XMLs(LeXMLsDir)
		 	aAdd(aInfXML,{"I",;
		 		Alltrim(str(Val(a01A[1][1]))),;
		 		Iif(Val(a01A[1][2])>0,AllTrim(Str(Val(a01A[1][2]))),'0'),;
		 		cChave,;
		 		a01A[1][7],;
		 		a01A[1][12]})
	            
			cNewFile := StrTran(upper(cArqTXT+"-"+a01A[1][1]),".TXT",".XML")
			MemoWrit(cDir+cNewFile,cString)
				
			a01A[1][1] := STRZERO(Val(a01A[1][1])+1,9)
			cString := ""
		Next n01A

		FT_Use()
	
		lArqValido	:= 	.F.
	   	lCopy 		:= 	.F.
		nErase		:= 	0
	
		If Empty(cDrive)
			If __CopyFile(cDir+cArqTXT,cDirConv+cArqTXT) 
				nErase := FErase(cDir+cArqTXT)
				lCopy := .T.
			EndIF
		Else
			If CpyT2S(cDir+cArqTXT,cDirConv)
				nErase := FErase(cDir+cArqTXT)
				lCopy := .T.
			EndIf
		EndIf
        
		If !lCopy 
			cLogProc 	+= 	STR0010+cDir+cArqTXT+STR0008+cDirConv+cArqTXT + CRLF	//'] Nao foi possivel copiar o arquivo ['###'] para a pasta ['
		EndIf
	        
	  	If nErase < 0
			cLogProc += STR0009+AllTrim(cDir+cArqTXT)+']: FERROR = '+str(FError(),4) + CRLF	//'] (EM USO) Nao foi possivel remover o arquivo ['
		EndIf
	Else
		cLogProc 	+= 	STR0002+cDir+cArqTXT+STR0011+a01A[1][7]+STR0012+cCNPJEnt+STR0013 + CRLF	//'] Arquivo ['###'] da entidade ['###'] na pertence a entidade em processamento ['###']. Portando est· sendo desconsiderada atÈ que a entidade em processamento seja a mesma do arquivo selecionado.'
		FT_FUse()
		lConverteu	:=	.F.
	EndIf 
EndIf
                     
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥      Cancelamento          ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If lArqValido .And. "PED-CAN" $ Upper(cArqTXT)    
	cProt := ""
	If SubStr(cLinha,1,3) $ "01A"
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Controle para garantia de processamento do arquivo da versao correta≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		If StrTran(cVersao,".","")<>SubStr(cLinha,86,3)
			cLogProc 	+= 	"Versao do arquivo texto ["+cArqTXT+"] est· diferente da selecionada na aplicaÁ„o. (Arquivo: "+SubStr(cLinha,86,3)+" # AplicaÁ„o: "+StrTran(cVersao,".","")+")." + CRLF
			lConverteu	:=	.F.
			Return({cArqTXT,cDir,"1"})
		EndIf
	
		//Para a versao 2.00 em diante, o cNF tem 8 digitos ao inves de 9 da versao anterior
		If cVersao>="2.00"
			cInverte:= GENInverte(Strzero(Val(SubStr(cLinha,18,9)),9),8)
		Else
			cInverte:= GENInverte(Strzero(Val(SubStr(cLinha,18,9)),9))
		EndIf
		a01A := leArq01A(cLinha)
		cLinha := FT_FReadLn()
	EndIf
	
	If SubStr(cLinha,1,3) $ "01B"
		cXJust += '<xJust>'+AllTrim(SubStr(cLinha,4,255))+'</xJust>' 
		FT_FSkip()
		cLinha := FT_FREADLN()				
	EndIf

	If SubStr(cLinha,1,3) $ "01C"
		cProt  := AllTrim(SubStr(cLinha,4,15))
		FT_FSkip()
		cLinha := FT_FREADLN()				
	EndIf

	If a01A[1][7]==cCNPJEnt    
		If !Empty(cProt) .And. Len(cProt)==15
	 		cChave  := a01A[1][3]+SubStr(a01A[1][4],7,2)+SubStr(a01A[1][4],3,2)+a01A[1][7]+a01A[1][13]+a01A[1][2]+a01A[1][1]+Iif(Empty(SubStr(cLinha,10,9)),cInverte,SubStr(cLinha,10,9))
	       	cString += '<cancNFe xmlns="http://www.portalfiscal.inf.br/nfe" versao="'+cVersao+'">'
	       	cString += '<infCanc Id='+'"ID'+cChave+Modulo11(cChave)+'">'
			cString += '<tpAmb>'+a01A[1][12]+'</tpAmb>'
	       	cString += '<xServ>CANCELAR</xServ>'
	       	cString += '<chNFe>'+cChave+Modulo11(cChave)+'</chNFe>'
	       	cString += '<nProt>'+cProt+'</nProt>'
	       	cString += cXJust
	       	cString += '</infCanc>'
	       	cString += '</cancNFe>'
		      
		 	//Array de retorno de algumas informacoes para que nao seja necessario executar o XMLPARSER no momento da preparacao dos XMLs(LeXMLsDir)
		 	aAdd(aInfXML,{"C",a01A[1][12],cChave+Modulo11(cChave)})
		       	
			FT_FSkip()
			cLinha := FT_FREADLN()					
	
			FT_FUse()        
	 
			cNewFile 	:= 	StrTran(upper(cArqTXT),".TXT",".XML")
			MemoWrit(cDir+cNewFile,cString)
			
	      	lCopy 		:= 	.F.
			nErase		:= 	0
			lArqValido	:=	.F.
			
			//Caso o arquivo XML convertido esteja no sistem eu o removo, pois a rotina de transmissao faz uma copia (temporaria) e o utiliza.
			If File(cNewFile)
				FErase(cNewFile)
		    EndIf
			
			If Empty(cDrive)
				If __CopyFile(cDir+cArqTXT,cDirConv+cArqTXT) 
					nErase:= FErase(cDir+cArqTXT)
					lCopy := .T.
				EndIF
			Else
				If CpyT2S(cDir+cArqTXT,cDirConv)
					nErase:= FErase(cDir+cArqTXT)
					lCopy := .T.
				EndIf
			EndIf
	
			If !lCopy 
				cLogProc 	+= 	STR0010+cDir+cArqTXT+STR0008+cDirConv+cArqTXT+"]" + CRLF	//'] Nao foi possivel copiar o arquivo ['###'] para a pasta ['
			EndIf
		        
		  	If nErase < 0
				cLogProc += STR0009+AllTrim(cDir+cArqTXT)+']: FERROR = '+str(FError(),4) + CRLF	//'] (EM USO) Nao foi possivel remover o arquivo ['
			EndIf
	
		Else
			cLogProc += STR0014+AllTrim(cDir+cArqTXT)+"]" + CRLF	//'] (ERRO) Arquivo de cancelamento sem protocolo valido ['
			lArqValido	:= .F.
		EndIf
   	Else
		cLogProc 	+= 	STR0002+cDir+cArqTXT+STR0011+a01A[1][7]+STR0015+cCNPJEnt+STR0016 + CRLF	//'] Arquivo ['###'] da entidade ['###'] nao pertence a entidade em processamento ['###']. Portando est· sendo desconsiderada atÈ que a entidade em processamento seja a mesma do arquivo selecionado.'
		FT_FUse()
		lConverteu	:=	.F.
	EndIf
EndIf


//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥            NF-e            ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If lArqValido .And. "PED-NFE" $ Upper(cArqTXT)
	IncProc()

	If SubStr(cLinha,1,3) $ "01A"
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Controle para garantia de processamento do arquivo da versao correta≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		If StrTran(cVersao,".","")<>SubStr(cLinha,86,3)
			cLogProc 	+= 	"Versao do arquivo texto ["+cArqTXT+"] est· diferente da selecionada na aplicaÁ„o. (Arquivo: "+SubStr(cLinha,86,3)+" # AplicaÁ„o: "+StrTran(cVersao,".","")+")."
			lConverteu	:=	.F.
			Return({cArqTXT,cDir,"1"})
		EndIf
	
		cString += '<NFe xmlns="http://www.portalfiscal.inf.br/nfe">'
		//Para a versao 2.00 em diante, o cNF tem 8 digitos ao inves de 9 da versao anterior
		If cVersao>="2.00"
			cInverte:= GENInverte(Strzero(Val(SubStr(cLinha,18,9)),9),8)
		Else
			cInverte:= GENInverte(Strzero(Val(SubStr(cLinha,18,9)),9))
		EndIf
		cChave  := SubStr(cLinha,30,2)+SubStr(cLinha,38,2)+SubStr(cLinha,34,2)+SubStr(cLinha,42,14)+SubStr(cLinha,83,2)+SubStr(cLinha,27,3)+SubStr(cLinha,18,9)

		If !SubStr(cLinha,42,14)==cCNPJEnt
			cLogProc 	+= 	STR0002+cDir+cArqTXT+STR0011+SubStr(cLinha,42,14)+STR0012+cCNPJEnt+STR0013 + CRLF	//'Arquivo ['###'] da entidade ['###'] nao pertence a entidade em processamento ['###']. Portando est· sendo desconsiderada atÈ que a entidade em processamento seja a mesma do arquivo selecionado.'
			FT_FUse()
			lConverteu	:=	.F.
			Return({cArqTXT,cDir,"1"})			
		EndIf
		
		FT_FSkip()
		cLinha := FT_FREADLN()
	EndIf
		
	If SubStr(cLinha,1,3) $ "01B"
		FT_FSkip()
		cLinha := FT_FREADLN()				
	EndIf
						
	If SubStr(cLinha,1,3) $ "50A"
	
		//-------------------------<INFNFE>

		If cVersao>="2.00"
			cTpEmis	:=	Iif(cTSM_MODALID=="1",cModalConv,SubStr(cLinha,298,1))
			cChave  += cTpEmis+Right(Iif(Empty(SubStr(cLinha,70,8)),cInverte,SubStr(cLinha,70,8)),8)
			cString += '<infNFe Id="'+"NFe"+cChave+Modulo11(cChave)+'" versao="'+cVersao+'">'
		Else
			cTpEmis	:=	Iif(cTSM_MODALID=="1",cModalConv,SubStr(cLinha,119,1))		
			cChave  += Iif(Empty(SubStr(cLinha,10,9)),cInverte,SubStr(cLinha,10,9))
			cString += '<infNFe versao="'+cVersao+'" Id="'+"NFe"+cChave+Modulo11(cChave)+'">'
		EndIf
       
		//-------------------------<IDE>

		cString += '<ide>'
		If cVersao>="2.00"
			cString += NfdsTag('<cUF>',			SubStr(cLinha,068,02))
			cString += NfdsTag('<cNF>',			Iif(Empty(SubStr(cLinha,70,8)),cInverte,SubStr(cLinha,70,8)))
			cString += NfdsTag('<natOp>',		SubStr(cLinha,078,60))
			cString += NfdsTag('<indPag>',		SubStr(cLinha,138,01))
			cString += NfdsTag('<mod>',			SubStr(cLinha,139,02))
			cString += '<serie>'+Iif(Val(SubStr(cLinha,141,03))>0,AllTrim(Str(Val(SubStr(cLinha,141,03)))),'0')+'</serie>'
			cString += NfdsTag('<nNF>',			Str(Val(SubStr(cLinha,144,09))))
			cString += NfdsTag('<dEmi>',		SubStr(cLinha,157,04)+"-"+SubStr(cLinha,155,02)+"-"+SubStr(cLinha,153,02))
			cString += '<dSaiEnt>'+SubStr(cLinha,165,04)+"-"+SubStr(cLinha,163,02)+"-"+SubStr(cLinha,161,02)+'</dSaiEnt>'
			cString += '<hSaiEnt>'+SubStr(cLinha,169,02)+":"+SubStr(cLinha,171,02)+":"+SubStr(cLinha,173,02)+'</hSaiEnt>'
			cString += CharTagConv('<tpNF>',	SubStr(cLinha,175,01))
			cString += NfdsTag('<cMunFG>',		SubStr(cLinha,176,07))
			
			//As informacoes de NFref estao mais abaixo, pois utiliza o registro 51A e 51B
			
			//Novo registro inserido no layout 2.00
			If !Empty(Val(SubStr(cLinha,183,02)))
				cStrB20	:=	"<refNFP>"
				cStrB20	+=	NfdsTag("<cUF>",	SubStr(cLinha,183,02))
				cStrB20	+=	NfdsTag("<AAMM>",	SubStr(cLinha,185,04))
				If !Empty(SubStr(cLinha,189,14))
					cStrB20 += CharTagConv('<CNPJ>',SubStr(cLinha,189,14))
				Else
					cStrB20	+=	NfdsTag("<CPF>",SubStr(cLinha,203,11))
				EndIf
				cStrB20	+=	NfdsTag("<IE>",		SubStr(cLinha,214,14))
				cStrB20	+=	NfdsTag("<mod>",	SubStr(cLinha,228,02))
				cStrB20	+=	NfdsTag("<serie>",	AllTrim(Str(Val(SubStr(cLinha,230,03)))))
				cStrB20	+=	NfdsTag("<nNF>",	AllTrim(Str(Val(SubStr(cLinha,233,09)))))
				cStrB20	+=	"</refNFP>"
			EndIf
			
			//Novo registro inserido no layout 2.00
			If !Empty(SubStr(cLinha,242,44))
				cStrB20	+=	NfdsTag("<refCTe>",SubStr(cLinha,242,44))
			EndIf
			
			//Novo registro inserido no layout 2.00
			If !Empty(SubStr(cLinha,286,02))
				cStrB20	+=	"<refECF>"
				cStrB20	+=	NfdsTag("<mod>",	SubStr(cLinha,286,02))
				cStrB20	+=	NfdsTag("<nECF>",	AllTrim(Str(Val(SubStr(cLinha,288,03)))))
				cStrB20	+=	NfdsTag("<nCOO>",	AllTrim(Str(Val(SubStr(cLinha,291,06)))))
				cStrB20	+=	"</refECF>"
			EndIf
			
			cString += NfdsTag('<tpImp>',		SubStr(cLinha,297,01))
			cString += NfdsTag('<tpEmis>',		cTpEmis)
			cString += '<cDV>'+Modulo11(cChave)+'</cDV>'
			cString += NfdsTag('<tpAmb>',		SubStr(cLinha,300,01))					
			cString += NfdsTag('<finNFe>',		SubStr(cLinha,301,01))					
			cString += '<procEmi>'+SubStr(cLinha,302,01)+'</procEmi>'
			If !Empty(SubStr(cLinha,303,20))
				cString += NfdsTag('<verProc>',	SubStr(cLinha,303,20))
	        Else
				cString += NfdsTag('<verProc>','TSM-1.01')					
			EndIf
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Nao utilizo as informaÁıes do arquivo texto, porque utilizo o que foi configurado na ferramenta TSM ao se alterar a modadlidade de transmissao.≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			If Len(aConting)>0 .And. cVersao=="2.00"
				cString	+=	"<dhCont>"+Str(Year(aConting[6]),4)+"-"+StrZero(Month(aConting[6]),2)+"-"+StrZero(Day(aConting[6]),2)+"T"+AllTrim(aConting[3])+"</dhCont>"
				cString	+=	"<xJust>"+AllTrim(aConting[4])+"</xJust>"
			EndIf
		Else
			cString += NfdsTag('<cUF>',SubStr(cLinha,8,2))
			cString += NfdsTag('<cNF>',Iif(Empty(SubStr(cLinha,10,9)),cInverte,SubStr(cLinha,10,9)) )
			cString += NfdsTag('<natOp>',SubStr(cLinha,19,60))					
			cString += '<indPag>'+SubStr(cLinha,79,1)+'</indPag>'					
			cString += NfdsTag('<mod>',SubStr(cLinha,80,2))					
			cString += '<serie>'+ Iif ( Val(SubStr(cLinha,82,3)) > 0 , AllTrim(Str(Val(SubStr(cLinha,82,3)))),'0' )+ '</serie>'
			cString += NfdsTag('<nNF>',AllTrim(str(Val(SubStr(cLinha,85,9)))))
			cString += NfdsTag('<dEmi>',SubStr(cLinha,98,4)+"-"+SubStr(cLinha,96,2)+"-"+SubStr(cLinha,94,2))					
			cString += NfdsTag('<dSaiEnt>',SubStr(cLinha,106,4)+"-"+SubStr(cLinha,104,2)+"-"+SubStr(cLinha,102,2))					
			cString += CharTagConv('<tpNF>',SubStr(cLinha,110,1))
			cString += NfdsTag('<cMunFG>',SubStr(cLinha,111,7))
			
			
			cString += NfdsTag('<tpImp>',SubStr(cLinha,118,1))
			cString += NfdsTag('<tpEmis>',cTpEmis)
			cString += '<cDV>'+Modulo11(cChave)+'</cDV>'
			cString += NfdsTag('<tpAmb>',SubStr(cLinha,121,1))					
			cString += NfdsTag('<finNFe>',SubStr(cLinha,122,1))					
			cString += '<procEmi>'+SubStr(cLinha,123,1)+'</procEmi>'
			If Empty(SubStr(cLinha,124,20))
				cString += NfdsTag('<verProc>',SubStr(cLinha,124,20))					
	        Else
				cString += NfdsTag('<verProc>','TSM-1.01')					
			EndIf
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Nao utilizo as informaÁıes do arquivo texto, porque utilizo o que foi configurado na ferramenta TSM ao se alterar a modadlidade de transmissao.≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			If Len(aConting)>0 .And. cVersao=="2.00"
				cString	+=	"<dhCont>"+Str(Year(aConting[6]),4)+"-"+StrZero(Month(aConting[6]),2)+"-"+StrZero(Day(aConting[6]),2)+"T"+AllTrim(aConting[3])+"</dhCont>"
				cString	+=	"<xJust>"+AllTrim(aConting[4])+"</xJust>"
			EndIf
		EndIf
		cString += '</ide>'

		//-------------------------<EMIT>
				
		cString += '<emit>'
		If cVersao>="2.00"
			If !Empty(SubStr(cLinha,594,14))
				cString += CharTagConv('<CNPJ>',SubStr(cLinha,594,14))
			Else
				cString += CharTagConv('<CPF>',	SubStr(cLinha,608,11))
			EndIf
			cString += NfdsTag('<xNome>',		SubStr(cLinha,619,60))
			If !Empty(SubStr(cLinha,679,60))
				cString += NfdsTag('<xFant>',	SubStr(cLinha,679,60))
			Else
				cString += NfdsTag('<xFant>',	SubStr(cLinha,619,60))
			EndIf
			cString += '<enderEmit>'
			cString += NfdsTag('<xLgr>',		SubStr(cLinha,739,60))
			cString += NfdsTag('<nro>',			SubStr(cLinha,799,60))
			If !Empty(SubStr(cLinha,859,60))
				cString += NfdsTag('<xCpl>',	SubStr(cLinha,859,60))
			EndIf
			cString += NfdsTag('<xBairro>',		cLinAnt+SubStr(cLinha,919,60))
			cString += NfdsTag('<cMun>',		SubStr(cLinha,979,7))
			
			//Array de retorno de algumas informacoes para que nao seja necessario executar o XMLPARSER no momento da preparacao dos XMLs(LeXMLsDir)		
		 	aAdd(aInfXML,{"N",;
		 		AllTrim(str(Val(SubStr(cLinha,144,9)))),;
		 		Iif (Val(SubStr(cLinha,141,3))>0,AllTrim(Str(Val(SubStr(cLinha,141,3)))),'0'),;
		 		Iif(!Empty(SubStr(cLinha,679,60)),SubStr(cLinha,679,60),SubStr(cLinha,619,60)),;
		 		Iif(!Empty(SubStr(cLinha,594,14)),SubStr(cLinha,594,14),SubStr(cLinha,608,11)),;
		 		SubStr(cLinha,300,1),;
		 		cTpEmis})

			//Devido ao limite de 1024 caracteres por linha, o arquivo quebra automaticamente, entao devo tratar isso na leitura tambem.
			cLinAnt	:=	SubStr(cLinha,986,1023-985)
			FT_FSkip()
			cLinha := FT_FREADLN()
			
			cString += NfdsTag('<xMun>',		SubStr(cLinAnt+cLinha,1,22))
			cString += NfdsTag('<UF>',			SubStr(cLinha,1046-nQbrLin,2))
			cString += NfdsTag('<CEP>',			SubStr(cLinha,1048-nQbrLin,8))
			cString += CharTagConv('<cPais>',	SubStr(cLinha,1056-nQbrLin,4))
			cString += CharTagConv('<xPais>',	SubStr(cLinha,1060-nQbrLin,60))
			If !Empty(SubStr(cLinha,1120-nQbrLin,14))
				cString += CharTagConv('<fone>',Str(Val(SubStr(cLinha,1120-nQbrLin,14))),.F.)
		    EndIf
			cString += '</enderEmit>'
			cString += NfdsTag('<IE>',			Upper(SubStr(cLinha,1134-nQbrLin,14)))
			If !Empty(SubStr(cLinha,1148-nQbrLin,14))
				cString += NfdsTag('<IEST>',	SubStr(cLinha,1148-nQbrLin,14))
			EndIf
			If !Empty(SubStr(cLinha,1162-nQbrLin,15))
				cString += NfdsTag('<IM>',		SubStr(cLinha,1162-nQbrLin,15))
			EndIf
			If !Empty(SubStr(cLinha,1177-nQbrLin,7)) .And. !Empty(SubStr(cLinha,1162-nQbrLin,15))
				cString += NfdsTag('<CNAE>',	SubStr(cLinha,1177-nQbrLin,7))
			EndIf
			cString += NfdsTag('<CRT>',			SubStr(cLinha,1184-nQbrLin,1))
		Else
			cString += NfdsTag('<CNPJ>',SubStr(cLinha,144,14))
			cString += NfdsTag('<xNome>',SubStr(cLinha,169,60))
			If !Empty(SubStr(cLinha,229,60))
				cString += NfdsTag('<xFant>',SubStr(cLinha,229,60))
			Else
				cString += NfdsTag('<xFant>',SubStr(cLinha,169,60))
			EndIf
			cString += '<enderEmit>'	
			cString += NfdsTag('<xLgr>',SubStr(cLinha,289,60))
			cString += NfdsTag('<nro>',SubStr(cLinha,349,60))
			If !Empty(SubStr(cLinha,409,60))
				cString += NfdsTag('<xCpl>',SubStr(cLinha,409,60))
			EndIf
			cString += NfdsTag('<xBairro>',SubStr(cLinha,469,60))
			cString += NfdsTag('<cMun>',SubStr(cLinha,529,7))
			cString += NfdsTag('<xMun>',SubStr(cLinha,536,60))
			cString += NfdsTag('<UF>',SubStr(cLinha,596,2))
			cString += NfdsTag('<CEP>',SubStr(cLinha,598,8))
			cString += CharTagConv('<cPais>',SubStr(cLinha,606, 4))
			cString += CharTagConv('<xPais>',SubStr(cLinha,610,60))
			If Val(SubStr(cLinha,670,10)) > 0                            
				cString += CharTagConv('<fone>'   ,Str(Val(SubStr(cLinha,670,10))),.F.)
		    EndIf
			cString += '</enderEmit>'
			cString += NfdsTag('<IE>',Upper(SubStr(cLinha,680,14)))
			If !Empty(SubStr(cLinha,694,14))
				cString += NfdsTag('<IEST>',SubStr(cLinha,694,14))
			EndIf
			If !Empty(SubStr(cLinha,708,15))
				cString += NfdsTag('<IM>',SubStr(cLinha,708,15))
			EndIf
			If !Empty(SubStr(cLinha,723,7)) .And. !Empty(SubStr(cLinha,708,15))
				cString += NfdsTag('<CNAE>',SubStr(cLinha,723,7))
			EndIf
			
			//Array de retorno de algumas informacoes para que nao seja necessario executar o XMLPARSER no momento da preparacao dos XMLs(LeXMLsDir)		
		 	aAdd(aInfXML,{"N",;
		 		AllTrim(str(Val(SubStr(cLinha,85,9)))),;
		 		Iif(Val(SubStr(cLinha,82,3))>0,AllTrim(Str(Val(SubStr(cLinha,82,3)))),'0'),;
		 		IIf(!Empty(SubStr(cLinha,229,60)),SubStr(cLinha,229,60),SubStr(cLinha,169,60)),;
		 		SubStr(cLinha,144,14),;
		 		SubStr(cLinha,121,1),;
		 		cTpEmis})
			
			FT_FSkip()
			cLinha := FT_FREADLN()
		EndIf
		cString += '</emit>'
		
		//-------------------------<AVULSA>
		If cVersao>="2.00" .And. !Empty(SubStr(cLinha,242,14))
			cString += '<avulsa>'
			cString += NfdsTag('<CNPJ>',		SubStr(cLinha,1185-nQbrLin,14))
			cString += NfdsTag('<xOrgao>',		SubStr(cLinha,1199-nQbrLin,60))
			cString += NfdsTag('<matr>',		SubStr(cLinha,1259-nQbrLin,60))
			cString += NfdsTag('<xAgente>',		SubStr(cLinha,1319-nQbrLin,60))
			cString += NfdsTag('<fone>',		SubStr(cLinha,1379-nQbrLin,14))
			cString += NfdsTag('<UF>',			SubStr(cLinha,1393-nQbrLin,2))
			cString += NfdsTag('<nDAR>',		SubStr(cLinha,1395-nQbrLin,60))
			cString += NfdsTag('<dEmi>',		SubStr(cLinha,1459-nQbrLin,4)+SubStr(cLinha,1457-nQbrLin,2)+SubStr(cLinha,1455-nQbrLin,2))
			cString += NfdsTag('<vDAR>',		Str(Val(SubStr(cLinha,1463-nQbrLin,15)),15,2))
			cString += NfdsTag('<repEmi>',		SubStr(cLinha,1478-nQbrLin,60))
			cString += NfdsTag('<dPag>',		SubStr(cLinha,1542-nQbrLin,4)+SubStr(cLinha,1540-nQbrLin,2)+SubStr(cLinha,1538-nQbrLin,2))
			cString += '</avulsa>'
		EndIf
		
		//-------------------------<DEST>

		cString += '<dest>'
		If cVersao>="2.00"		
		    If AllTrim(Upper(SubStr(cLinha,1878-nQbrLin,60)))=="EXTERIOR"
				cString += CharTagConv('<CNPJ>',SubStr(cLinha,1546-nQbrLin,14),.T.)
			Else
				If !Empty(SubStr(cLinha,1546-nQbrLin,14))
					cString += CharTagConv('<CNPJ>',SubStr(cLinha,1546-nQbrLin,14))
				Else
					cString += CharTagConv('<CPF>' ,SubStr(cLinha,1560-nQbrLin,11))
				EndIf					
			EndIf
			cString += CharTagConv('<xNome>',SubStr(cLinha,1571-nQbrLin,60),.T.)
			cString += '<enderDest>'
			cString += CharTagConv('<xLgr>'   ,SubStr(cLinha,1631-nQbrLin,60),.T.)
			cString += CharTagConv('<nro>'    ,SubStr(cLinha,1691-nQbrLin,60),.T.)
			cString += CharTagConv('<xCpl>'   ,SubStr(cLinha,1751-nQbrLin,60),.F.)
			cString += CharTagConv('<xBairro>',SubStr(cLinha,1811-nQbrLin,60),.T.)
			cString += CharTagConv('<cMun>'   ,SubStr(cLinha,1871-nQbrLin,7) ,.T.)
			cxMun	:=	SubStr(cLinha,1878-nQbrLin,60)
			cString += CharTagConv('<xMun>'   ,cxMun,.T.)
			cString += CharTagConv('<UF>'     ,SubStr(cLinha,1938-nQbrLin,2) ,.T.)
			cString += CharTagConv('<CEP>'    ,SubStr(cLinha,1940-nQbrLin,8) ,.F.)
			cString += CharTagConv('<cPais>'  ,SubStr(cLinha,1948-nQbrLin,4) ,.F.)
			cString += CharTagConv('<xPais>'  ,SubStr(cLinha,1952-nQbrLin,41),.F.)
			
			If Val(SubStr(cLinha,2012-nQbrLin,14))>0
				cString += CharTagConv('<fone>',Str(Val(SubStr(cLinha,2012-nQbrLin,14))),.F.)
		    EndIf
		    
			cString += '</enderDest>'			
		    If AllTrim(Upper(cxMun))=="EXTERIOR"
				cString += '<IE></IE>'
			Else
				cString += CharTagConv('<IE>',	Upper(SubStr(cLinha,2026-nQbrLin,14)),.T.)
			EndIf
			
			cString += CharTagConv('<ISUF>',	SubStr(cLinha,2040-nQbrLin,9),.F.)
						
			//Devido ao limite de 1024 caracteres por linha, o arquivo quebra automaticamente, entao devo tratar isso na leitura tambem.
			//cLinAnt	:=	SubStr(cLinha,nQbrLin-2030,19)
			FT_FSkip()
			nProxCalc	:=	nQbrLin*2
			cLinha := FT_FREADLN()
			
			cString += CharTagConv('<email>',SubStr(cLinha,1,60),.F.)
		Else
		    If AllTrim(Upper(SubStr(cLinha,1419-n1023,60)))=="EXTERIOR"
				cString += CharTagConv('<CNPJ>',SubStr(cLinha,1087-n1023,14),.T.)
			Else
				cString += CharTagConv('<CNPJ>',SubStr(cLinha,1087-n1023,14))
				If Empty(SubStr(cLinha,1087-n1023,14))
					cString += CharTagConv('<CPF>' ,SubStr(cLinha,1101-n1023,11))
				EndIf					
			EndIf							
			cString += CharTagConv('<xNome>',SubStr(cLinha,1112-n1023,60),.T.)
			cString += '<enderDest>'	
			cString += CharTagConv('<xLgr>'   ,SubStr(cLinha,1172-n1023,60),.T.)
			cString += CharTagConv('<nro>'    ,SubStr(cLinha,1232-n1023,60),.T.)
			cString += CharTagConv('<xCpl>'   ,SubStr(cLinha,1292-n1023,60),.F.)
			cString += CharTagConv('<xBairro>',SubStr(cLinha,1352-n1023,60),.T.)
			cString += CharTagConv('<cMun>'   ,SubStr(cLinha,1412-n1023,7) ,.T.)
			cString += CharTagConv('<xMun>'   ,SubStr(cLinha,1419-n1023,60),.T.)
			cString += CharTagConv('<UF>'     ,SubStr(cLinha,1479-n1023,2) ,.T.)
			cString += CharTagConv('<CEP>'    ,SubStr(cLinha,1481-n1023,8) ,.F.)
			cString += CharTagConv('<cPais>'  ,SubStr(cLinha,1489-n1023,4) ,.F.)
			cString += CharTagConv('<xPais>'  ,SubStr(cLinha,1493-n1023,60),.F.)
			If Val(SubStr(cLinha,1553-n1023,10)) > 0                            
				cString += CharTagConv('<fone>'   ,Str(Val(SubStr(cLinha,1553-n1023,10))),.F.)
		    EndIf
			cString += '</enderDest>'
		    If AllTrim(Upper(SubStr(cLinha,1419-n1023,60)))=="EXTERIOR"
				cString += '<IE></IE>'
			Else
				cString += CharTagConv('<IE>'  ,Upper(SubStr(cLinha,1563-n1023,14)),.T.)						
			EndIf
			cString += CharTagConv('<ISUF>',SubStr(cLinha,1577-n1023,9),.F.)
		EndIf
   		cString += '</dest>'
                         
		//-------------------------<RETIRADA>
		
		If cVersao>="2.00"
			If !Empty(SubStr(cLinha,2109-nProxCalc,14)) .Or. !Empty(SubStr(cLinha,2123-nProxCalc,11))
				cString += '<retirada>'
					If !Empty(SubStr(cLinha,2109-nProxCalc,14))
						cString += CharTagConv('<CNPJ>',SubStr(cLinha,2109-nProxCalc,14),.T.)
					Else
						cString += NfdsTag('<CPF>',SubStr(cLinha,2123-nProxCalc,11))
					EndIf
					cString += CharTagConv('<xLgr>'   ,SubStr(cLinha,2134-nProxCalc,60),.T.)
					cString += CharTagConv('<nro>'    ,SubStr(cLinha,2194-nProxCalc,60),.T.)
					cString += CharTagConv('<xCpl>'   ,SubStr(cLinha,2254-nProxCalc,60),.F.)
					cString += CharTagConv('<xBairro>',SubStr(cLinha,2314-nProxCalc,60),.T.)
					cString += CharTagConv('<cMun>'   ,SubStr(cLinha,2374-nProxCalc,07),.T.)
					cString += CharTagConv('<xMun>'   ,SubStr(cLinha,2381-nProxCalc,60),.T.)
					cString += CharTagConv('<UF>'     ,SubStr(cLinha,2441-nProxCalc,02),.T.)
				cString += '</retirada>'
			EndIf
		Else
			If !Empty(SubStr(cLinha,1586-n1023,14))
				cString += '<retirada>'					
					cString += CharTagConv('<CNPJ>'   ,SubStr(cLinha,1586-n1023,14),.T.)
					cString += CharTagConv('<xLgr>'   ,SubStr(cLinha,1600-n1023,60),.T.)
					cString += CharTagConv('<nro>'    ,SubStr(cLinha,1660-n1023,60),.T.)
					cString += CharTagConv('<xCpl>'   ,SubStr(cLinha,1720-n1023,60),.F.)
					cString += CharTagConv('<xBairro>',SubStr(cLinha,1780-n1023,60),.T.)
					cString += CharTagConv('<cMun>'   ,SubStr(cLinha,1840-n1023, 7),.T.)
					cString += CharTagConv('<xMun>'   ,SubStr(cLinha,1847-n1023,60),.T.)
					cString += CharTagConv('<UF>'     ,SubStr(cLinha,1907-n1023, 2),.T.)
				cString += '</retirada>'
			EndIf
		EndIf

		//-------------------------<ENTREGA>
		
		If cVersao>="2.00"
			If !Empty(SubStr(cLinha,2443-nProxCalc,14)) .Or. !Empty(SubStr(cLinha,2457-nProxCalc,11))
				cString += '<entrega>'
				If !Empty(SubStr(cLinha,2443-nProxCalc,14))
					cString += CharTagConv('<CNPJ>',SubStr(cLinha,2443-nProxCalc,14),.T.)
				Else
					cString += NfdsTag('<CPF>',SubStr(cLinha,2457-nProxCalc,11))
				EndIf
				cString += CharTagConv('<xLgr>'   ,SubStr(cLinha,2468-nProxCalc,60),.T.)
				cString += CharTagConv('<nro>'    ,SubStr(cLinha,2528-nProxCalc,60),.T.)
				cString += CharTagConv('<xCpl>'   ,SubStr(cLinha,2588-nProxCalc,60),.F.)
				cString += CharTagConv('<xBairro>',SubStr(cLinha,2648-nProxCalc,60),.T.)
				cString += CharTagConv('<cMun>'   ,SubStr(cLinha,2708-nProxCalc,07),.T.)
				cString += CharTagConv('<xMun>'   ,SubStr(cLinha,2715-nProxCalc,60),.T.)
				cString += CharTagConv('<UF>'     ,SubStr(cLinha,2775-nProxCalc,02),.T.)
				cString += '</entrega>'
			EndIf
		Else
			If !Empty(SubStr(cLinha,1909-n1023,14))
				cString += '<entrega>'
				cString += CharTagConv('<CNPJ>'   ,SubStr(cLinha,1909-n1023,14),.T.)
				If cVersao>="2.00" .And. !Empty(SubStr(cLinha,1909-n1023,14))
					cString += NfdsTag('<CPF>',)	//???
				EndIf
				cString += CharTagConv('<xLgr>'   ,SubStr(cLinha,1923-n1023,60),.T.)
				cString += CharTagConv('<nro>'    ,SubStr(cLinha,1983-n1023,60),.T.)
				
				cCplEnt := SubStr(cLinha,2043-n1023,60)
	
				FT_FSkip()             
				cLinha := FT_FREADLN()
				
				cCplEnt += SubStr(cLinha,2047-n2046,54)
	
				cString += CharTagConv('<xCpl>'   ,SubStr(cLinha,2043-n1023,60),.F.)
				cString += CharTagConv('<xBairro>',SubStr(cLinha,2103-n2046,60),.T.)
				cString += CharTagConv('<cMun>'   ,SubStr(cLinha,2163-n2046, 7),.T.)
				cString += CharTagConv('<xMun>'   ,SubStr(cLinha,2170-n2046,60),.T.)
				cString += CharTagConv('<UF>'     ,SubStr(cLinha,2230-n2046, 2),.T.)
				cString += '</entrega>'
			Else
				FT_FSkip()             
				cLinha := FT_FREADLN()
			EndIf    
		EndIf
					
		//-------------------------<TOTAL>
		cTotal += '<total>'
		If cVersao>="2.00"
			cTotal += '<ICMSTot>'					
			cTotal += CharTagConv('<vBC>',		IIF(!Empty(SubStr(cLinha,2777-nProxCalc,15)),ValTagConv( SubStr(cLinha,2777-nProxCalc,15), 15, 2 ),"0.00"))
			cTotal += CharTagConv('<vICMS>',	IIF(!Empty(SubStr(cLinha,2792-nProxCalc,15)),ValTagConv( SubStr(cLinha,2792-nProxCalc,15), 15, 2 ),"0.00"))
			cTotal += CharTagConv('<vBCST>',	IIF(!Empty(SubStr(cLinha,2807-nProxCalc,15)),ValTagConv( SubStr(cLinha,2807-nProxCalc,15), 15, 2 ),"0.00"))
			cTotal += CharTagConv('<vST>',		IIF(!Empty(SubStr(cLinha,2822-nProxCalc,15)),ValTagConv( SubStr(cLinha,2822-nProxCalc,15), 15, 2 ),"0.00"))
			cTotal += CharTagConv('<vProd>',	IIF(!Empty(SubStr(cLinha,2837-nProxCalc,15)),ValTagConv( SubStr(cLinha,2837-nProxCalc,15), 15, 2 ),"0.00"))
			cTotal += CharTagConv('<vFrete>',	IIF(!Empty(SubStr(cLinha,2852-nProxCalc,15)),ValTagConv( SubStr(cLinha,2852-nProxCalc,15), 15, 2 ),"0.00"))
			cTotal += CharTagConv('<vSeg>',		IIF(!Empty(SubStr(cLinha,2867-nProxCalc,15)),ValTagConv( SubStr(cLinha,2867-nProxCalc,15), 15, 2 ),"0.00"))
			cTotal += CharTagConv('<vDesc>',	IIF(!Empty(SubStr(cLinha,2882-nProxCalc,15)),ValTagConv( SubStr(cLinha,2882-nProxCalc,15), 15, 2 ),"0.00"))
			cTotal += CharTagConv('<vII>',		IIF(!Empty(SubStr(cLinha,2897-nProxCalc,15)),ValTagConv( SubStr(cLinha,2897-nProxCalc,15), 15, 2 ),"0.00"))
			cTotal += CharTagConv('<vIPI>',		IIF(!Empty(SubStr(cLinha,2912-nProxCalc,15)),ValTagConv( SubStr(cLinha,2912-nProxCalc,15), 15, 2 ),"0.00"))
			cTotal += CharTagConv('<vPIS>',		IIF(!Empty(SubStr(cLinha,2927-nProxCalc,15)),ValTagConv( SubStr(cLinha,2927-nProxCalc,15), 15, 2 ),"0.00"))
			cTotal += CharTagConv('<vCOFINS>',	IIF(!Empty(SubStr(cLinha,2942-nProxCalc,15)),ValTagConv( SubStr(cLinha,2942-nProxCalc,15), 15, 2 ),"0.00"))
			cTotal += CharTagConv('<vOutro>',	IIF(!Empty(SubStr(cLinha,2957-nProxCalc,15)),ValTagConv( SubStr(cLinha,2957-nProxCalc,15), 15, 2 ),"0.00"))
			cTotal += CharTagConv('<vNF>',		IIF(!Empty(SubStr(cLinha,2972-nProxCalc,15)),ValTagConv( SubStr(cLinha,2972-nProxCalc,15), 15, 2 ),"0.00"))
			cTotal += '</ICMSTot>'
			
			If Val(SubStr(cLinha,2987-nProxCalc,15))<>0
				cTotal += '<ISSQNtot>'
				cTotal += NfdsTag('<vServ>',	ValTagConv(SubStr(cLinha,2987-nProxCalc,15), 15, 2))
				cTotal += NfdsTag('<vBC>',		ValTagConv(SubStr(cLinha,3002-nProxCalc,15), 15, 2))
				cTotal += NfdsTag('<vISS>',		ValTagConv(SubStr(cLinha,3017-nProxCalc,15), 15, 2))
				cTotal += NfdsTag('<vPIS>',		ValTagConv(SubStr(cLinha,3032-nProxCalc,15), 15, 2))
				cTotal += NfdsTag('<vCOFINS>',	ValTagConv(SubStr(cLinha,3047-nProxCalc,15), 15, 2))
				cTotal += '</ISSQNtot>'
			EndIf
			
			//Devido ao limite de 1024 caracteres por linha, o arquivo quebra automaticamente, entao devo tratar isso na leitura tambem.
			cLinAnt	:=	SubStr(cLinha,3062-nProxCalc,8)
			FT_FSkip()
			nProxCalc	:=	nQbrLin*3
			cLinha := FT_FREADLN()
	
			If Val(cLinAnt+SubStr(cLinha,1,7))<>0 .Or. Val(SubStr(cLinha,3077-nProxCalc,15))<>0 .Or. Val(SubStr(cLinha,3092-nProxCalc,15))<>0 .Or.;
			   Val(SubStr(cLinha,3107-nProxCalc,15))<>0 .Or. Val(SubStr(cLinha,3122-nProxCalc,15))<>0 .Or. Val(SubStr(cLinha,3137-nProxCalc,15))<>0 .Or.;
			   Val(SubStr(cLinha,3152-nProxCalc,15))<>0
				cTotal += '<retTrib>'
				cTotal += NfdsTag('<vRetPIS>',		ValTagConv(cLinAnt+SubStr(cLinha,1,7), 15, 2 ))
				cTotal += NfdsTag('<vRetCOFINS>',	ValTagConv(SubStr(cLinha,3077-nProxCalc,15), 15, 2 ))
				cTotal += NfdsTag('<vRetCSLL>',		ValTagConv(SubStr(cLinha,3092-nProxCalc,15), 15, 2 ))
				cTotal += NfdsTag('<vBCIRRF>',		ValTagConv(SubStr(cLinha,3107-nProxCalc,15), 15, 2 ))
				cTotal += NfdsTag('<vIRRF>',		ValTagConv(SubStr(cLinha,3122-nProxCalc,15), 15, 2 ))
				cTotal += NfdsTag('<vBCRetPrev>',	ValTagConv(SubStr(cLinha,3137-nProxCalc,15), 15, 2 ))
				cTotal += NfdsTag('<vRetPrev>',		ValTagConv(SubStr(cLinha,3152-nProxCalc,15), 15, 2 ))
				cTotal += '</retTrib>'
			EndIf					
		Else
			cTotal += '<ICMSTot>'					
			cTotal += '<vBC>'    +IIF(!Empty(SubStr(cLinha,2232-n2046,15)),ValTagConv( SubStr(cLinha,2232-n2046,15), 15, 2 ),"0.00")+'</vBC>'	
			cTotal += '<vICMS>'  +IIF(!Empty(SubStr(cLinha,2247-n2046,15)),ValTagConv( SubStr(cLinha,2247-n2046,15), 15, 2 ),"0.00")+'</vICMS>'
			cTotal += '<vBCST>'  +IIF(!Empty(SubStr(cLinha,2262-n2046,15)),ValTagConv( SubStr(cLinha,2262-n2046,15), 15, 2 ),"0.00")+'</vBCST>'
			cTotal += '<vST>'    +IIF(!Empty(SubStr(cLinha,2277-n2046,15)),ValTagConv( SubStr(cLinha,2277-n2046,15), 15, 2 ),"0.00")+'</vST>'
			cTotal += '<vProd>'  +IIF(!Empty(SubStr(cLinha,2292-n2046,15)),ValTagConv( SubStr(cLinha,2292-n2046,15), 15, 2 ),"0.00")+'</vProd>'
			cTotal += '<vFrete>' +IIF(!Empty(SubStr(cLinha,2307-n2046,15)),ValTagConv( SubStr(cLinha,2307-n2046,15), 15, 2 ),"0.00")+'</vFrete>'
			cTotal += '<vSeg>'   +IIF(!Empty(SubStr(cLinha,2322-n2046,15)),ValTagConv( SubStr(cLinha,2322-n2046,15), 15, 2 ),"0.00")+'</vSeg>'
			cTotal += '<vDesc>'  +IIF(!Empty(SubStr(cLinha,2337-n2046,15)),ValTagConv( SubStr(cLinha,2337-n2046,15), 15, 2 ),"0.00")+'</vDesc>
			cTotal += '<vII>'    +IIF(!Empty(SubStr(cLinha,2352-n2046,15)),ValTagConv( SubStr(cLinha,2352-n2046,15), 15, 2 ),"0.00")+'</vII>'
			cTotal += '<vIPI>'   +IIF(!Empty(SubStr(cLinha,2367-n2046,15)),ValTagConv( SubStr(cLinha,2367-n2046,15), 15, 2 ),"0.00")+'</vIPI>'
			cTotal += '<vPIS>'   +IIF(!Empty(SubStr(cLinha,2382-n2046,15)),ValTagConv( SubStr(cLinha,2382-n2046,15), 15, 2 ),"0.00")+'</vPIS>'
			cTotal += '<vCOFINS>'+IIF(!Empty(SubStr(cLinha,2397-n2046,15)),ValTagConv( SubStr(cLinha,2397-n2046,15), 15, 2 ),"0.00")+'</vCOFINS>'
			cTotal += '<vOutro>' +IIF(!Empty(SubStr(cLinha,2412-n2046,15)),ValTagConv( SubStr(cLinha,2412-n2046,15), 15, 2 ),"0.00")+'</vOutro>'
			cTotal += '<vNF>'    +IIF(!Empty(SubStr(cLinha,2427-n2046,15)),ValTagConv( SubStr(cLinha,2427-n2046,15), 15, 2 ),"0.00")+'</vNF>'
			cTotal += '</ICMSTot>'
			
			If Val(SubStr(cLinha,2442-n2046,15))<>0
				cTotal += '<ISSQNtot>'
					cTotal += '<vServ>'   + ValTagConv(SubStr(cLinha,2442-n2046,15), 15, 2)  + '</vServ>' 							
					cTotal += '<vBC>'     + ValTagConv(SubStr(cLinha,2457-n2046,15), 15, 2)  + '</vBC>'							
					cTotal += '<vISS>'    + ValTagConv(SubStr(cLinha,2472-n2046,15), 15, 2)  + '</vISS>'							
					cTotal += '<vPIS>'    + ValTagConv(SubStr(cLinha,2487-n2046,15), 15, 2)  + '</vPIS>'							
					cTotal += '<vCOFINS>' + ValTagConv(SubStr(cLinha,2502-n2046,15), 15, 2)  + '</vCOFINS>'							
				cTotal += '</ISSQNtot>'
			EndIf
	
			If Val(SubStr(cLinha,2517-n2046,15))<>0 .Or. Val(SubStr(cLinha,2532-n2046,15))<>0 .Or. Val(SubStr(cLinha,2547-n2046,15))<>0 .Or.;
			   Val(SubStr(cLinha,2562-n2046-n2046,15))<>0 .Or. Val(SubStr(cLinha,2577-n2046,15))<>0 .Or. Val(SubStr(cLinha,2592-n2046,15))<>0 .Or.;
			   Val(SubStr(cLinha,2607-n2046,15))<>0 
				cTotal += '<retTrib>'					
				cTotal += '<vRetPIS>'   + ValTagConv(SubStr(cLinha,2517-n2046,15), 15, 2 ) + '</vRetPIS>'						
				cTotal += '<vRetCOFINS>'+ ValTagConv(SubStr(cLinha,2532-n2046,15), 15, 2 ) + '</vRetCOFINS>'							
				cTotal += '<vRetCSLL>'  + ValTagConv(SubStr(cLinha,2547-n2046,15), 15, 2 ) + '</vRetCSLL>'							
				cTotal += '<vBCIRRF>'   + ValTagConv(SubStr(cLinha,2562-n2046,15), 15, 2 ) + '</vBCIRRF>'						
				cTotal += '<vIRRF>'     + ValTagConv(SubStr(cLinha,2577-n2046,15), 15, 2 ) + '</vIRRF>'						
				cTotal += '<vBCRetPrev>'+ ValTagConv(SubStr(cLinha,2592-n2046,15), 15, 2 ) + '</vBCRetPrev>'							
				cTotal += '<vRetPrev>'  + ValTagConv(SubStr(cLinha,2607-n2046,15), 15, 2 ) + '</vRetPrev>'	
				cTotal += '</retTrib>'
			EndIf
		EndIf
   		cTotal += '</total>'
   		
		//-------------------------<MODFRETE>
		
		If cVersao>="2.00"
			cTransp += '<modFrete>'+(SubStr(cLinha,3167-nProxCalc,1))+'</modFrete>'
		Else
			cTransp += '<modFrete>'+(SubStr(cLinha,2622-n2046,1))+'</modFrete>'
		EndIf
		
		//-------------------------<TRANSPORTADORA>
		
		If cVersao>="2.00"
			If !Empty(SubStr(cLinha,3168-nProxCalc,14)) .Or. !Empty(SubStr(cLinha,3182-nProxCalc,11))
				cTransp += '<transporta>' 
				cTransp += CharTagConv('<CNPJ>'  ,SubStr(cLinha,3168-nProxCalc,14)        ,.F. )
				cTransp += CharTagConv('<CPF>'   ,SubStr(cLinha,3182-nProxCalc,11)        ,.F. )
				cTransp += CharTagConv('<xNome>' ,SubStr(cLinha,3193-nProxCalc,60)        ,.F. )
				cTransp += CharTagConv('<IE>'    ,Upper(SubStr(cLinha,3253-nProxCalc,14)) ,.F. )
				cTransp += CharTagConv('<xEnder>',SubStr(cLinha,3267-nProxCalc,60)        ,.F. )
				cTransp += CharTagConv('<xMun>'  ,SubStr(cLinha,3327-nProxCalc,60)        ,.F. )
				cTransp += CharTagConv('<UF>'    ,SubStr(cLinha,3387-nProxCalc, 2)        ,.F. )
				cTransp += '</transporta>'
				
				If Val(SubStr(cLinha,3389-nProxCalc,15))>0
					cTransp += '<retTransp>' 
					cTransp += NfdsTag('<vServ>',		ValTagConv(SubStr(cLinha,3389-nProxCalc,15),15,2))
					cTransp += NfdsTag('<vBCRet>',		ValTagConv(SubStr(cLinha,3404-nProxCalc,15),15,2))
					cTransp += NfdsTag('<pICMSRet>',	ValTagConv(SubStr(cLinha,3419-nProxCalc,05),05,2))
					cTransp += NfdsTag('<vICMSRet>',	ValTagConv(SubStr(cLinha,3424-nProxCalc,15),15,2))
					cTransp += NfdsTag('<CFOP>',		SubStr(cLinha,3439-nProxCalc,4))
					cTransp += NfdsTag('<cMunFG>',		SubStr(cLinha,3443-nProxCalc,7))
					cTransp += '</retTransp>'
				EndIf
				
				If !Empty(SubStr(cLinha,3450-nProxCalc,8)) .And. !Empty(SubStr(cLinha,3458-nProxCalc,2))
					cTransp += '<veicTransp>' 
					cTransp += NfdsTag('<placa>',		SubStr(cLinha,3450-nProxCalc,8))
					cTransp += NfdsTag('<UF>',			SubStr(cLinha,3458-nProxCalc,2))
					cTransp += CharTagConv('<RNTC>',	SubStr(cLinha,3460-nProxCalc,20),.F.)
					cTransp += '</veicTransp>'
				EndIf
			EndIf
		Else
			If !Empty(SubStr(cLinha,2623-n2046,221))						
				cTransp += '<transporta>' 
				cTransp += CharTagConv('<CNPJ>'  ,SubStr(cLinha,2623-n2046,14)        ,.F. )
				cTransp += CharTagConv('<CPF>'   ,SubStr(cLinha,2637-n2046,11)        ,.F. )
				cTransp += CharTagConv('<xNome>' ,SubStr(cLinha,2648-n2046,60)        ,.F. )
				cTransp += CharTagConv('<IE>'    ,Upper(SubStr(cLinha,2708-n2046,14)) ,.F. )
				cTransp += CharTagConv('<xEnder>',SubStr(cLinha,2722-n2046,60)        ,.F. )
				cTransp += CharTagConv('<xMun>'  ,SubStr(cLinha,2782-n2046,60)        ,.F. )
				cTransp += CharTagConv('<UF>'    ,SubStr(cLinha,2842-n2046, 2)        ,.F. )
				cTransp += '</transporta>'
				If Val(SubStr(cLinha,2844-n2046,15))>0
					cTransp += '<retTransp>' 
					cTransp += '<vServ>'    + ValTagConv(SubStr(cLinha,2844-n2046,15),15,2) + '</vServ>'
					cTransp += '<vBCRet>'   + ValTagConv(SubStr(cLinha,2859-n2046,15),15,2) + '</vBCRet>'
					cTransp += '<pICMSRet>' + ValTagConv(SubStr(cLinha,2874-n2046, 5), 5,2) + '</pICMSRet>'
					cTransp += '<vICMSRet>' + ValTagConv(SubStr(cLinha,2879-n2046,15),15,2) + '</vICMSRet>'
					cTransp += NfdsTag('<CFOP>',SubStr(cLinha,2894-n2046,4))
					cTransp += NfdsTag('<cMunFG>',SubStr(cLinha,2898-n2046,7))
					cTransp += '</retTransp>'
				EndIf
				If !Empty(SubStr(cLinha,2905-n2046,8)) .And. !Empty(SubStr(cLinha,2913-n2046,2))
					cTransp += '<veicTransp>' 
					cTransp += NfdsTag('<placa>',SubStr(cLinha,2905-n2046,8))
					cTransp += NfdsTag('<UF>',SubStr(cLinha,2913-n2046,2))
					cTransp += CharTagConv('<RNTC>',SubStr(cLinha,2915-n2046,20),.F.)
					cTransp += '</veicTransp>'
				EndIf
			EndIf
		EndIf
		
		//-------------------------<FAT>
		
		If cVersao>="2.00"
			If !Empty(SubStr(cLinha,3480-nProxCalc,60))
				cCobr += '<fat>' 
				cCobr += NfdsTag('<nFat>',Alltrim(str(Val(SubStr(cLinha,3480-nProxCalc,60)))))
				cCobr += '<vOrig>'+ ValTagConv(SubStr(cLinha,3540-nProxCalc,15) ) + '</vOrig>'
				cCobr += CharTagConv('<vDesc>',Iif (Val(SubStr(cLinha,3555-nProxCalc,15) ) >0, ValTagConv(SubStr(cLinha,3555-n2046,15) ),""))
				cCobr += '<vLiq>' + ValTagConv(SubStr(cLinha,3570-nProxCalc,15) ) + '</vLiq>'
				cCobr += '</fat>' 
			EndIf
		Else
			If !Empty(SubStr(cLinha,2935-n2046,60))
				cCobr += '<fat>' 
				cCobr += NfdsTag('<nFat>',Alltrim(str(Val(SubStr(cLinha,2935-n2046,60)))))
				cCobr += '<vOrig>'+ ValTagConv(SubStr(cLinha,2995-n2046,15) ) + '</vOrig>'
				cCobr += CharTagConv('<vDesc>',Iif (Val(SubStr(cLinha,3010-n2046,15) ) >0, ValTagConv(SubStr(cLinha,3010-n2046,15) ),""))
				cCobr += '<vLiq>' + ValTagConv(SubStr(cLinha,3025-n2046,15) ) + '</vLiq>'
				cCobr += '</fat>' 
			EndIf
		EndIf
		
		//-------------------------<EXPORTA>
		
		If cVersao>="2.00"
			If !Empty(SubStr(cLinha,3585-nProxCalc,2))
				cExporta += '<exporta>' 
				cExporta += NfdsTag('<UFEmbarq>',SubStr(cLinha,3585-nProxCalc,2))
				cExporta += NfdsTag('<xLocEmbarq>',SubStr(cLinha,3587-nProxCalc,60))
				cExporta += '</exporta>' 
			EndIf
		Else
			If !Empty(SubStr(cLinha,3040-n2046,2))
				cExporta += '<exporta>' 
				cExporta += NfdsTag('<UFEmbarq>',SubStr(cLinha,3040-n2046,2))
				cExporta += NfdsTag('<xLocEmbarq>',SubStr(cLinha,3042-n2046,60))
				cExporta += '</exporta>' 
			EndIf
		EndIf
        
		If !cVersao>="2.00"
			FT_FSkip()
			cLinha := FT_FREADLN()
		EndIf
	EndIf

	FT_FSkip()
	cLinha := FT_FREADLN()
    
	//Tratamento implementado para corrigir um erro de layout da SOFTEAM, pois ha clientes que estao enviando os registros 51 antes do 50, por isso o motivo desta chamada.
	If SubStr(cLinha,1,3) $ "51A,51B"
		cNfRef := leArq51(cLinha,cStrB20)
		cLinha := FT_FREADLN()				 
	EndIf		
    
	//-------------------------<INFADIC / INFADFISCO>
	
	If SubStr(cLinha,1,3) $ "50B"
		If cVersao>="2.00"
			cInfAdFis += AllTrim(SubStr(cLinha,4,1021))
			
			FT_FSkip()
			
			cLinha := FT_FREADLN()
			cInfAdFis += AllTrim(SubStr(cLinha,1))
		Else
			cInfAdFis += AllTrim(SubStr(cLinha,4))
		EndIf
		
		FT_FSkip()
		cLinha := FT_FREADLN()				
	EndIf

	//-------------------------<INFADIC / INFCPL>
	
  	If SubStr(cLinha,1,3) $ "50C"
  		cInfCpl += AllTrim(SubStr(cLinha,4,1020))

		FT_FSkip()
		cLinha := FT_FREADLN()				
		cInfCpl += AllTrim(SubStr(cLinha,1023-n1023,1024))

		FT_FSkip()
		cLinha := FT_FREADLN()				
		cInfCpl += AllTrim(SubStr(cLinha,2047-n1023,1024))

		FT_FSkip()
		cLinha := FT_FREADLN()				
		cInfCpl += AllTrim(SubStr(cLinha,3071-n1023,1024))

		FT_FSkip()
		cLinha := FT_FREADLN()				
		cInfCpl += AllTrim(SubStr(cLinha,4095-n1023,1024))

		FT_FSkip()
		cLinha := FT_FREADLN()				
	EndIf

	If SubStr(cLinha,1,3) $ "51A,51B"
		cNfRef := leArq51(cLinha,cStrB20)
		cLinha := FT_FREADLN()
	EndIf
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥Se houver ocorrencias de notas complementares, insere no grupo ID logo apos a tag </cMunFG>'.≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If !Empty(cNfRef)
		nAt1 := At('<tpImp>',cString)
		If nAt1 > 0
			cString := Stuff(cString,nAt1,0,cNfRef)
		Endif
	EndIf

	//-------------------------<DUP>
	
	If SubStr(cLinha,1,3) $ "52A"
		cDup := "" 
		Do While SubStr(cLinha,1,3) == "52A"
			cDup += '<dup>' 
			cDup += NfdsTag('<nDup>',SubStr(cLinha,9,60))
			cDup += NfdsTag('<dVenc>',SubStr(cLinha,73,4)+"-"+SubStr(cLinha,71,2)+"-"+SubStr(cLinha,69,2))
			cDup += '<vDup>'+ValTagConv(SubStr(cLinha,77,15),15,2)+'</vDup>'
			cDup += '</dup>' 
			FT_FSkip()
			cLinha := FT_FREADLN()				 
		EndDo
	EndIf
			
	//-------------------------<REBOQUE> 
	
	If SubStr(cLinha,1,3) $ "53A" 
		If  !Empty(SubStr(cLinha,9,8)) .And. !Empty(SubStr(cLinha,17,2)) .And. !Empty(SubStr(cLinha,19,20))
			cRebTransp += '<reboque>' 
			cRebTransp += NfdsTag('<placa>',SubStr(cLinha,9,8))
			cRebTransp += NfdsTag('<UF>',SubStr(cLinha,17,2))
			cRebTransp += CharTagConv('<RNTC>',SubStr(cLinha,19,20),.F.)

			If cVersao>="2.00"
				cRebTransp += CharTagConv('<vagao>',SubStr(cLinha,39,20),.F.)
				cRebTransp += CharTagConv('<balsa>',SubStr(cLinha,59,20),.F.)			
			EndIf
			
			cRebTransp += '</reboque>' 
		EndIf
		FT_FSkip()
		cLinha := FT_FREADLN()				 
	EndIf
	   
	//-------------------------<VOL>
	aReg54A	:=	{}
	If SubStr(cLinha,1,3) $ "54A"
		Do While SubStr(cLinha,1,3) == "54A"
			cVol	:=	""
			If !Empty(SubStr(cLinha,9,15)) .And. Val(SubStr(cLinha,9,15)) > 0
				cVol += NfdsTag('<qVol>',Str(Val(SubStr(cLinha,9,15))))
				If !Empty(SubStr(cLinha,24,60))
					cVol += NfdsTag('<esp>',SubStr(cLinha,24,60))
				EndIF
				If !Empty(SubStr(cLinha,84,60))
					cVol += NfdsTag('<marca>',SubStr(cLinha,84,60))
				EndIf
				If !Empty(SubStr(cLinha,144,60))
					cVol += NfdsTag('<nVol>',SubStr(cLinha,144,60))
				EndIf
				cVol += '<pesoL>'+ ValTagConv(SubStr(cLinha,204,15),15,3)+'</pesoL>'
				cVol += '<pesoB>'+ ValTagConv(SubStr(cLinha,219,15),15,3)+'</pesoB>'
				
				aAdd(aReg54A,{SubStr(cLinha,4,5),cVol})
			EndIf
			FT_FSkip()
			cLinha := FT_FREADLN()					
   		EndDo
	EndIf

	//-------------------------<LACRES>
	
	aReg55A	:=	{}
	If SubStr(cLinha,1,3) $ "55A"			
		Do While SubStr(cLinha,1,3) == "55A"
			cLacre	:=	""
			If !Empty(SubStr(cLinha,14,60))
				cLacre += '<lacres>' 
				cLacre += NfdsTag('<nLacre>',SubStr(cLinha,14,60))
				cLacre += '</lacres>'
				
				aAdd(aReg55A,{SubStr(cLinha,4,5),cLacre})
			EndIf
			FT_FSkip()
			cLinha := FT_FREADLN()				
		EndDo
	EndIf

	//-------------------------<Informacoes da impressao>
	If SubStr(cLinha,1,3) $ "56A"
		aInpNFE	:=	{SubStr(cLinha,29,50),;	//Caminho impressora
			SubStr(cLinha,79,1),;				//Nr. de copias
			SubStr(cLinha,100,1)}				//Imprime no verso - 0=nao, 1=sim
		
		//Adiciono nas informacoes adicionais do XML uma clausula que serah interpretada pelo TSS e gravada na tabela SPED050, para depois poder recuperar isso, pois o TSS retira do XML para transmitir.
		If !Empty(aInpNFE)
			cInfCpl := "[IMPDANFE="+AllTrim(aInpNFE[1])+"#"+AllTrim(aInpNFE[2])+"#"+AllTrim(aInpNFE[3])+"]"+AllTrim(cInfCpl)
		Endif

	    //Este while eh utilizado para descartar mais registro 56A que possam vir no arquivo. Assumo sempre o primeiro como correto e utilizo as informacoes de impressora dele para imprimir o DANFE
		Do While SubStr(cLinha,1,3) == "56A"
			FT_FSkip()
			cLinha := FT_FREADLN()				
		EndDo
	EndIf

	//-------------------------<COMPRA>
	
	If SubStr(cLinha,1,3) $ "57A"
		cCompra += '<compra>' 
		cCompra += NfdsTag('<xNEmp>',SubStr(cLinha,4,17))
		cCompra += NfdsTag('<xPed>',SubStr(cLinha,21,60))
		cCompra += NfdsTag('<xCont>',SubStr(cLinha,81,60))
		cCompra += '</compra>'
		FT_FSkip()
		cLinha := FT_FREADLN()				
	EndIf

	//-------------------------<email para envio do XML>
	
	If SubStr(cLinha,1,3) $ "59A"
		Do While SubStr(cLinha,1,3) == "59A"
			If SubStr(cLinha,949,1) == "1"
				cEmail += Iif(!Empty(cEmail),";","")
				cEmail += AllTrim(SubStr(cLinha,349,200))
				cEmail += Iif( !Empty( AllTrim (SubStr (cLinha,549,200) ) ),";"+AllTrim (SubStr (cLinha,549,200)),"")				
			EndIf
			FT_FSkip()
			cLinha := FT_FREADLN()				
		EndDo
		If !Empty(cEmail)
			cInfCpl	:=	"[EMAIL="+AllTrim(cEmail)+"]"+AllTrim(cInfCpl)
		Endif		
	EndIf

	If SubStr(cLinha,1,3) $ "60A"
		a60A := leArq60A(cLinha,cVersao)
		cLinha := FT_FReadLn() 
		
		If SubStr(cLinha,1,3) $ "60B"
			a60B := leArq60B(cLinha)
			cLinha := FT_FReadLn()					
    			EndIf
		
		If SubStr(cLinha,1,3) $ "60C"
			nX := 1
			Do While SubStr(cLinha,1,3) == "60C"
				aadd(a60C,{"",""})
				a60C[nX][1] := SubStr(cLinha,  4,  3) 		//Item
				a60C[nX][2] := SubStr(cLinha,  7,500);  	//Informacao

				nX ++
				FT_FSkip()
				cLinha := FT_FREADLN()				
		    EndDo					
		EndIf			
	
		If SubStr(cLinha,1,3) $ "61A"
			Do While SubStr(cLinha,1,3) == "61A"
				aadd(a61A,{ SubStr(cLinha,  4, 3),; //Item
							SubStr(cLinha,  7, 5),; //Seq
							SubStr(cLinha, 12,10),; 													//nDI
							SubStr(cLinha, 26, 4)+"-"+SubStr(cLinha,24,2)+"-"+SubStr(cLinha,22,2),; 	//dDi  
							SubStr(cLinha, 30,60),; 													//xLocDesemb
							SubStr(cLinha, 90, 2),; 													//UFDesemb
							SubStr(cLinha, 96, 4)+"-"+SubStr(cLinha,94,2)+"-"+SubStr(cLinha,92,2),;  	//dDesemb
							SubStr(cLinha,100,60),; 													//cExportador
							})
				FT_FSkip()
				cLinha := FT_FREADLN()				
		    EndDo
		EndIf			
				
		If SubStr(cLinha,1,3) $ "62A"
			Do While SubStr(cLinha,1,3) == "62A"
				aadd(a62A,{ SubStr(cLinha,  4, 3),;                    // Item
							SubStr(cLinha,  7, 5),;                    // Item 61A
							AllTrim(Str(Val(SubStr(cLinha, 17, 3)))),; 	//Num Adicao
							AllTrim(Str(Val(SubStr(cLinha, 20, 3)))),; 	//Seq Adicao
							SubStr(cLinha, 23,60),;                    		//Cod Fab
							ValTagConv(SubStr(cLinha, 83,15), 15, 2),; 	//Val desc DI
							AllTrim(SubStr(cLinha, 98,15)),;				//xPed				-	Inserido pelo layout 2.0
							AllTrim(SubStr(cLinha, 113,6)),;				//nItemPed			-	Inserido pelo layout 2.0
							})
				FT_FSkip()
				cLinha := FT_FREADLN()				
		    EndDo
		EndIf						
	
		If SubStr(cLinha,1,3) $ "63A"
			a63A := leArq63A(cLinha)
			cLinha := FT_FReadLn()
		EndIf			
		If SubStr(cLinha,1,3) $ "64A"
			a64A := leArq64A(cLinha)
			cLinha := FT_FREADLN()				
		EndIf
		If SubStr(cLinha,1,3) $ "65A"
			a65A := leArq65A(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf										
		If SubStr(cLinha,1,3) $ "65B"
			a65B := leArq65B(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf
		If SubStr(cLinha,1,3) $ "65C"
			a65C := leArq65C(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf
		If SubStr(cLinha,1,3) $ "65D"
			a65D := leArq65D(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf
		If SubStr(cLinha,1,3) $ "65E"
			a65E := leArq65E(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf    			    			
		If SubStr(cLinha,1,3) $ "65F"
			a65F := leArq65F(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf
		If SubStr(cLinha,1,3) $ "65G"
			a65G := leArq65G(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf    			
		If SubStr(cLinha,1,3) $ "65H"
			a65H := leArq65H(cLinha)
			cLinha := FT_FREADLN()								
  		EndIf
		If SubStr(cLinha,1,3) $ "65I"
			a65I := leArq65I(cLinha,cVersao)
			cLinha := FT_FREADLN()								
		EndIf
		If SubStr(cLinha,1,3) $ "66A"
			a66A := leArq66A(cLinha)
			cLinha := FT_FREADLN()								
		EndIf
		If SubStr(cLinha,1,3) $ "66B"
			a66B := leArq66B(cLinha,cVersao)
			cLinha := FT_FREADLN()								
		EndIf    			    			
		If SubStr(cLinha,1,3) $ "66C"
			a66C := leArq66C(cLinha)
			cLinha := FT_FREADLN()								
   		EndIf
		If SubStr(cLinha,1,3) $ "67A"
			a67A := leArq67A(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf
		If SubStr(cLinha,1,3) $ "68A"
			a68A := leArq68A(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf
		If SubStr(cLinha,1,3) $ "68B"
			a68B := leArq68B(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf
		If SubStr(cLinha,1,3) $ "68C"
			a68C := leArq68C(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf
		If SubStr(cLinha,1,3) $ "68D"
			a68D := leArq68D(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf
		If SubStr(cLinha,1,3) $ "68E"
			a68E := leArq68E(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf    			    			    			
		If SubStr(cLinha,1,3) $ "69A"
			a69A := leArq69A(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf    			     
		If SubStr(cLinha,1,3) $ "69B"
			a69B := leArq69B(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf
		If SubStr(cLinha,1,3) $ "69C"
			a69C := leArq69C(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf
		If SubStr(cLinha,1,3) $ "69D"
			a69D := leArq69D(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf
		If SubStr(cLinha,1,3) $ "69E"
			a69E := leArq69E(cLinha)
			cLinha := FT_FREADLN()								
    	EndIf
		If SubStr(cLinha,1,3) $ "70A"
			a70A := leArq70A(cLinha,cVersao)
			cLinha := FT_FREADLN()								
		EndIf
		If SubStr(cLinha,1,3) $ "71A"
			a71A := leArq71A(cLinha,cVersao)
			cLinha := FT_FREADLN()								
		EndIf
		If SubStr(cLinha,1,3) $ "72A"
			a72A := leArq72A(cLinha)
			cLinha := FT_FREADLN()								
		EndIf
		If !cVersao>="2.00"		//Registros tratados somente nas versoes anteriores a 2.00
			If SubStr(cLinha,1,3) $ "72B"
				a7BA := leArq72B(cLinha)
				cLinha := FT_FREADLN()								
			EndIf
			If SubStr(cLinha,1,3) $ "72C"
				a72C := leArq72C(cLinha)
				cLinha := FT_FREADLN()								
			EndIf
			If SubStr(cLinha,1,3) $ "72D"
				a72D := leArq72D(cLinha)
				cLinha := FT_FREADLN()								
			EndIf
		Else	//Na versao 2.00 eles podem existir, e se existirem devem ser desconsiderados, pois nao sao utilizados
			If SubStr(cLinha,1,3) $ "72B"
				FT_FSkip()
				cLinha := FT_FREADLN()	
			EndIf
			If SubStr(cLinha,1,3) $ "72C"
				FT_FSkip()
				cLinha := FT_FREADLN()	
			EndIf
			If SubStr(cLinha,1,3) $ "72D"
				FT_FSkip()
				cLinha := FT_FREADLN()	
			EndIf				
		EndIf
		If SubStr(cLinha,1,3) $ "80A"
			a80A := leArq80A(cLinha)
			cLinha := FT_FREADLN()								
		EndIf
		If SubStr(cLinha,1,3) $ "81A"
			a81A := leArq81A(cLinha)
			cLinha := FT_FREADLN()								
		EndIf
		If SubStr(cLinha,1,3) $ "82A"
			a82A := leArq82A(cLinha)
			cLinha := FT_FREADLN()								
		EndIf
		If cVersao>="2.00"	//Este registro somente irah existir na versao 2.00
			If SubStr(cLinha,1,3) $ "83A"
				a83A := leArq83A(cLinha)
				cLinha := FT_FREADLN()								
			EndIf
		EndIf

		For nY := 1 to Len(a60A)

			cString += '<det nItem="'+Alltrim(str(Val(a60A[nY][1])))+'">'  //fazer tratamento
			
			//-------------------------<PROD>
			
			cString += '<prod>' 
			cString += NfdsTag('<cProd>',a60A[nY][2])
			cString += '<cEAN>'+AllTrim(a60A[nY][3])+'</cEAN>'
			cString += NfdsTag('<xProd>',a60A[nY][4])
            If !Empty(a60A[nY][5])
				cString += NfdsTag('<NCM>',a60A[nY][5])
            EndIf
			If !Empty(a60A[nY][6])
				cString += NfdsTag('<EXTIPI>',a60A[nY][6])
			EndIf
			If !cVersao>="2.00"
				cString += CharTagConv('<genero>'  ,a60A[nY][7]  ,.F.)
			EndIf
			cString += CharTagConv('<CFOP>'    ,a60A[nY][8]  ,.T.)
			cString += CharTagConv('<uCom>'    ,a60A[nY][9]  ,.T.)
			cString += CharTagConv('<qCom>'    ,a60A[nY][10] ,.T.)
			cString += CharTagConv('<vUnCom>'  ,a60A[nY][11] ,.T.)
			cString += CharTagConv('<vProd>'   ,a60A[nY][12] ,.T.)
			cString += CharTagConv('<cEANTrib>',AllTrim(a60A[nY][13]),.T. )
			cString += CharTagConv('<uTrib>'   ,a60A[nY][14] ,.T.)
			cString += CharTagConv('<qTrib>'   ,a60A[nY][15] ,.T.)
			cString += CharTagConv('<vUnTrib>' ,a60A[nY][16] ,.T.)
		    If a60A[nY][17] <> "0.00"
				cString += CharTagConv('<vFrete>'  ,a60A[nY][17] ,.F.)
		    EndIf
		    If a60A[nY][18] <> "0.00"
				cString += CharTagConv('<vSeg>'    ,a60A[nY][18] ,.F.)
		    EndIf
		    If a60A[nY][19] <> "0.00"
				cString += CharTagConv('<vDesc>'   ,a60A[nY][19] ,.F.)
		    EndIf		    
		    If cVersao>="2.00"
		    	If a60A[nY][20] <> "0.00"
				    cString += CharTagConv('<vOutro>'   ,a60A[nY][20] ,.F.)
				EndIf
			    cString += CharTagConv('<indTot>'   ,a60A[nY][21] ,.F.)			    
		    EndIf
					
			//-------------------------<DI>
			
			If Len(a61A)>0
				For n61A := 1 To Len(a61A)
					If a61A[n61A][1] == a60A[nY][1]
						cString += '<DI>'
						cString += CharTagConv('<nDI>'        ,a61A[n61A][3],.T.)
						cString += CharTagConv('<dDI>'        ,a61A[n61A][4],.T.)
						cString += CharTagConv('<xLocDesemb>' ,a61A[n61A][5],.T.)
						cString += CharTagConv('<UFDesemb>'   ,a61A[n61A][6],.T.)
						cString += CharTagConv('<dDesemb>'    ,a61A[n61A][7],.T.)
						cString += CharTagConv('<cExportador>',a61A[n61A][8],.T.) 
						If Len(a62A) > 0              
							For n62A := 1 To Len(a62A)
								If a62A[n62A][1] == a61A[n61A][1] .And. a62A[n62A][2] == a61A[n61A][2]
    	    						cString += '<adi>'
									cString += CharTagConv('<nAdicao>'    ,a62A[n62A][3],.T.)
									cString += CharTagConv('<nSeqAdic>'   ,a62A[n62A][4],.T.)
									cString += CharTagConv('<cFabricante>',a62A[n62A][5],.T.)
									cString += CharTagConv('<vDescDI>'    ,Iif(a62A[n62A][6]=="0.00","",a62A[n62A][6]),.F.) 
									If cVersao>="2.00"
										cString += CharTagConv('<xPed>',a62A[n62A][7],.T.)
										cString += CharTagConv('<nItemPed>',a62A[n62A][8],.T.)
									EndIf
									cString += '</adi>' 
								EndIf
							Next
						EndIf
						cString += '</DI>'                    
					EndIF
     			Next
    		EndIf
					
			//-------------------------<VEICPROD>		
			If Len(a60B)>0
				For n60B := 1 to Len(a60B)					
					If a60B[n60B][1]==a60A[nY][1]
						cString += '<veicProd>' 
						cString += NfdsTag('<tpOp>',a60B[n60B][2])
						cString += NfdsTag('<chassi>',a60B[n60B][3])
						cString += NfdsTag('<cCor>',a60B[n60B][4])
						cString += NfdsTag('<xCor>',a60B[n60B][5])
						cString += NfdsTag('<pot>',a60B[n60B][6])
						If cVersao>="2.00"
							cString += NfdsTag('<cilin>',a60B[n60B][7])
						Else
							cString += NfdsTag('<CM3>',a60B[n60B][7])
						EndIf
						cString += NfdsTag('<pesoL>',a60B[n60B][8])
						cString += NfdsTag('<pesoB>',a60B[n60B][9])
						cString += NfdsTag('<nSerie>',a60B[n60B][10])
						cString += NfdsTag('<tpComb>',a60B[n60B][11])
						cString += NfdsTag('<nMotor>',a60B[n60B][12])
						If cVersao>="2.00"
							cString += NfdsTag('<CMT>',a60B[n60B][13])
						Else
							cString += NfdsTag('<CMKG>',a60B[n60B][13])
						EndIf
						cString += NfdsTag('<dist>',a60B[n60B][14])
						If !cVersao>="2.00"
							cString += NfdsTag('<RENAVAM>',a60B[n60B][15])
						EndIf
						cString += NfdsTag('<anoMod>',a60B[n60B][16])
						cString += NfdsTag('<anoFab>',a60B[n60B][17])
						cString += NfdsTag('<tpPint>',a60B[n60B][18])
						cString += NfdsTag('<tpVeic>',a60B[n60B][19])
						cString += NfdsTag('<espVeic>',a60B[n60B][20])
						cString += NfdsTag('<VIN>',a60B[n60B][21])
						cString += NfdsTag('<condVeic>',a60B[n60B][22])
						cString += NfdsTag('<cMod>',a60B[n60B][23])
						If cVersao>="2.00"
							cString += NfdsTag('<cCorDENATRAN>',a60B[n60B][24])
							cString += NfdsTag('<lota>',a60B[n60B][25])
							cString += NfdsTag('<tpRest>',a60B[n60B][26])
						EndIf
						cString += '</veicProd>'
					EndIF
				Next n60B
    		EndIf
    		
   			//-------------------------<MED>
    		If Len(a63A)>0
				For n63A := 1 to Len(a63A)
					If a63A[n63A][1]==a60A[nY][1]
	    				cString += '<med>' 
						cString += NfdsTag('<nLote>',a63A[n63A][2])
						cString += NfdsTag('<qLote>',a63A[n63A][5])
						cString += NfdsTag('<dFab>',a63A[n63A][6])
						cString += NfdsTag('<dVal>',a63A[n63A][3])
						cString += NfdsTag('<vPMC>',a63A[n63A][4])
						cString += '</med>'
					EndIf
				Next n63A
			EndIf    
			
			//-------------------------<ARMA>
   			If Len(a64A)>0
				For n64A := 1 to Len(a64A)
					If a64A[n64A][1]==a60A[nY][1]
						cString += '<arma>' 
						cString += NfdsTag('<tpArma>',a64A[n63A][2])
						cString += NfdsTag('<nSerie>',a64A[n63A][3])
						cString += NfdsTag('<nCano>' ,a64A[n63A][4])
						cString += NfdsTag('<descr>' ,a64A[n63A][5])
						cString += '</arma>'
					EndIf
				Next n64A
			EndIf
			
			//-------------------------<COMBUSTIVEL / CIDE>
   			If Len(a71A)>0
				For n71A := 1 to Len(a71A)
					If a71A[n71A][1]==a60A[nY][1]
						cString += '<comb>' 
						cString += NfdsTag('<cProdANP>',	a71A[n71A][2])
						cString += NfdsTag('<CODIF>', 		a71A[n71A][3])
						cString += NfdsTag('<qTemp>' ,		a71A[n71A][4])
						If cVersao>="2.00"
							cString += NfdsTag('<UFCons>' ,		a71A[n71A][5])		//Inserido atraves do layout 2.00
						EndIf
						
						If Len(a72A)>0
							For n72A := 1 to Len(a72A)
								If a72A[n72A][1]==a60A[nY][1]
									cString += '<CIDE>' 
									cString += NfdsTag('<qBCProd>',		a72A[n72A][2])
									cString += NfdsTag('<vAliqProd>',	a72A[n72A][3])
									cString += NfdsTag('<vCIDE>',		a72A[n72A][4])
									cString += '</CIDE>' 
								EndIf
							Next n72A
						EndIf
						//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
						//≥Na versao 2.00 nao possui mais as informacoes abaixo≥
						//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
						If !cVersao>="2.00"
							If Len(a72B)>0
								For n72B := 1 to Len(a72B)
									If a72B[n72B][1]==a60A[nY][1]
										cString += '<ICMSComb>' 
										cString += NfdsTag('<vBCICMS>',		a72B[n72B][2])
										cString += NfdsTag('<vICMS>',		a72B[n72B][3])
										cString += NfdsTag('<vBCICMSST>',	a72B[n72B][4])
										cString += NfdsTag('<vICMSST>',		a72B[n72B][5])
										cString += '</ICMSComb>' 
									EndIf
								Next n72B
							EndIf
							
							If Len(a72C)>0
								For n72C := 1 to Len(a72C)
									If a72C[n72C][1]==a60A[nY][1]
										cString += '<ICMSInter>' 
										cString += NfdsTag('<vBCICMSSTDest>',	a72C[n72C][2])
										cString += NfdsTag('<vICMSSTDest>',		a72C[n72C][3])
										cString += '</ICMSInter>' 
									EndIf
								Next n72C
							EndIf
							
							If Len(a72D)>0
								For n72D := 1 to Len(a72D)
									If a72D[n72D][1]==a60A[nY][1]
										cString += '<ICMSCons>' 
										cString += NfdsTag('<vBCICMSSTCons>',	a72D[n72D][2])
										cString += NfdsTag('<vICMSSTCons>',		a72D[n72D][3])
										cString += NfdsTag('<UFcons>',			a72D[n72D][4])
										cString += '</ICMSCons>' 
									EndIf
								Next n72D
							EndIf
						EndIf
						cString += '</comb>'
					EndIf
				Next n71A
			EndIf
			cString += '</prod>'
			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Controla a geracao de tags default de isentos                    ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			lIcms     := .F.
			lIPI      := .F.
			lPIS      := .F.
			lCofins   := .F.
			lII       := .F.
			
			//-------------------------<IMPOSTO>
			
			cString += '<imposto>'			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ I C M S                                                          ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			If Len(a65A)>0
				For n65A := 1 to Len(a65A)					
					If a65A[n65A][1]==a60A[nY][1]
						cString += '<ICMS>' 				
						cString += '<ICMS00>' 
						cString += CharTagConv('<orig>' ,a65A[n65A][2],.T.)
						cString += CharTagConv('<CST>'  ,a65A[n65A][3],.T.)
						cString += CharTagConv('<modBC>',a65A[n65A][4],.T.)
						cString += CharTagConv('<vBC>'  ,a65A[n65A][5],.T.)				
						cString += CharTagConv('<pICMS>',a65A[n65A][6],.T.)				
						cString += CharTagConv('<vICMS>',a65A[n65A][7],.T.)				
						cString += '</ICMS00>'
						cString += '</ICMS>'
						lIcms   := .T.
					EndIF
				Next n65A
    		EndIf
			If Len(a65B)>0
				For n65B := 1 to Len(a65B)					
					If a65B[n65B][1]==a60A[nY][1]
						cString += '<ICMS>' 				
						cString += '<ICMS10>' 
						cString += '<orig>'+a65B[n65B][2]+'</orig>'
						cString += '<CST>'+a65B[n65B][3]+'</CST>'
						cString += '<modBC>'+a65B[n65B][4]+'</modBC>'
						cString += '<vBC>'+a65B[n65B][5]+'</vBC>'
						cString += '<pICMS>'+a65B[n65B][6]+'</pICMS>'
						cString += '<vICMS>'+a65B[n65B][7]+'</vICMS>'
						cString += '<modBCST>'+a65B[n65B][8]+'</modBCST>'
						If a65B[n65B][9] <> "0.00"
							cString += CharTagConv('<pMVAST>',a65B[n65B][9])				
						EndIf	
						If a65B[n65B][10] <> "0.00"
							cString += CharTagConv('<pRedBCST>',a65B[n65B][10])				
						EndIf	
						cString += CharTagConv('<vBCST>'  ,a65B[n65B][11],.T.)				
						cString += CharTagConv('<pICMSST>',a65B[n65B][12],.T.)				
						cString += CharTagConv('<vICMSST>',a65B[n65B][13],.T.)				
  						cString += '</ICMS10>'
						cString += '</ICMS>'				
						lIcms   := .T.		
					EndIF
				Next n65B
    		EndIf
			If Len(a65C)>0
				For n65C := 1 to Len(a65C)					
					If a65C[n65C][1]==a60A[nY][1]
						cString += '<ICMS>' 				
						cString += '<ICMS20>' 
						cString += '<orig>'+a65C[n65C][2]+'</orig>'
						cString += '<CST>'+a65C[n65C][3]+'</CST>'
						cString += '<modBC>'+a65C[n65C][4]+'</modBC>'
						cString += '<pRedBC>'+a65C[n65C][5]+'</pRedBC>'
						cString += '<vBC>'+a65C[n65C][6]+'</vBC>'
						cString += '<pICMS>'+a65C[n65C][7]+'</pICMS>'
						cString += '<vICMS>'+a65C[n65C][8]+'</vICMS>'
						cString += '</ICMS20>'
						cString += '</ICMS>'				
						lIcms   := .T.
					EndIF
				Next n65C
    		EndIf 
			If Len(a65D)>0
				For n65D := 1 to Len(a65D)					
					If a65D[n65D][1]==a60A[nY][1]
						cString += '<ICMS>' 				
						cString += '<ICMS30>' 
						cString += '<orig>'+a65D[n65D][2]+'</orig>'
						cString += '<CST>'+a65D[n65D][3]+'</CST>'
						cString += '<modBCST>'+a65D[n65D][4]+'</modBCST>'
						iF a65D[n65D][5] <>"0.00"
							cString += '<pMVAST>'+a65D[n65D][5]+'</pMVAST>'
						eNDiF
						iF a65D[n65D][6] <>"0.00"
							cString += '<pRedBCST>'+a65D[n65D][6]+'</pRedBCST>'
						EndIf
						cString += '<vBCST>'+a65D[n65D][7]+'</vBCST>'
						cString += '<pICMSST>'+a65D[n65D][8]+'</pICMSST>'
						cString += '<vICMSST>'+a65D[n65D][9]+'</vICMSST>'
						cString += '</ICMS30>'
						cString += '</ICMS>'				
						lIcms   := .T.		
					EndIF
				Next n65D
    		EndIf
			If Len(a65E)>0
				For n65E := 1 to Len(a65E)					
					If a65E[n65E][1]==a60A[ny][1]
						cString += '<ICMS>' 				
			   			cString += '<ICMS40>'
						cString += '<orig>'+a65E[n65E][2]+'</orig>'
						cString += '<CST>'+a65E[n65E][3]+'</CST>'
						If cVersao>="2.00"
							cString += '<vICMS>'+a65E[n65E][4]+'</vICMS>'
							cString += '<motDesICMS>'+a65E[n65E][5]+'</motDesICMS>'
						EndIf
						cString += '</ICMS40>'
						cString += '</ICMS>'
						lIcms   := .T.
					EndIF
				Next n65E
    		EndIf
			If Len(a65F)>0
				For n65F := 1 to Len(a65F)					
					If a65F[n65F][1]==a60A[nY][1]
						cString += '<ICMS>' 
						cString += '<ICMS51>' 
						cString += '<orig>'+a65F[n65F][2]+'</orig>'
						cString += '<CST>'+a65F[n65F][3]+'</CST>'
						cString += '<modBC>'+a65F[n65F][4]+'</modBC>'
						If a65F[n65F][5] <> "0.00"
							cString += '<pRedBC>'+a65F[n65F][5]+'</pRedBC>'
						EndIf
						cString += '<vBC>'+a65F[n65F][6]+'</vBC>'
						cString += '<pICMS>'+a65F[n65F][7]+'</pICMS>'
						cString += '<vICMS>'+a65F[n65F][8]+'</vICMS>'
						cString += '</ICMS51>'
						cString += '</ICMS>'
						lIcms   := .T.								
					EndIF
				Next n65F
    		EndIf
			If Len(a65G)>0
				For n65G := 1 to Len(a65G)					
					If a65G[n65G][1]==a60A[nY][1]
						cString += '<ICMS>' 				
						cString += '<ICMS60>' 
						cString += '<orig>'+a65G[n65G][2]+'</orig>'
						cString += '<CST>'+a65G[n65G][3]+'</CST>'
						If cVersao>="2.00"
							cString += '<vBCSTRet>'+a65G[n65G][4]+'</vBCSTRet>'
							cString += '<vICMSSTRet>'+a65G[n65G][5]+'</vICMSSTRet>'
						Else
							cString += '<vBCST>'+a65G[n65G][4]+'</vBCST>'
							cString += '<vICMSST>'+a65G[n65G][5]+'</vICMSST>'
						EndIf
						cString += '</ICMS60>'
						cString += '</ICMS>'				
						lIcms   := .T.
					EndIF
				Next n65G
    		EndIf
			If Len(a65H)>0
				For n65H := 1 to Len(a65H)					
					If a65H[n65H][1]==a60A[nY][1]
						cString += '<ICMS>' 				
						cString += '<ICMS70>' 
						cString += '<orig>'+a65H[n65H][2]+'</orig>'
						cString += '<CST>'+a65H[n65H][3]+'</CST>'
						cString += '<modBC>'+a65H[n65H][4]+'</modBC>'
						If a65H[n65H][5] <> "0.00"
							cString += '<pRedBC>'+a65H[n65H][5]+'</pRedBC>'
						EndIf
						cString += '<vBC>'+a65H[n65H][6]+'</vBC>'
						cString += '<pICMS>'+a65H[n65H][7]+'</pICMS>'
						cString += '<vICMS>'+a65H[n65H][8]+'</vICMS>'
						cString += '<modBCST>'+a65H[n65H][9]+'</modBCST>
						If a65H[n65H][10]  <> "0.00"
							cString += '<pMVAST>'+a65H[n65H][10]+'</pMVAST>'
						endIf
						If a65H[n65H][11]  <> "0.00"
							cString += '<pRedBCST>'+a65H[n65H][11]+'</pRedBCST>'
						EndIf
						cString += '<vBCST>'+a65H[n65H][12]+'</vBCST>'
						cString += '<pICMSST>'+a65H[n65H][13]+'</pICMSST>'
						cString += '<vICMSST>'+a65H[n65H][14]+'</vICMSST>'
						cString += '</ICMS70>'
						cString += '</ICMS>'				
						lIcms   := .T.			
					EndIF
				Next n65H
    		EndIf    			
			If Len(a65I)>0
				For n65I := 1 to Len(a65I)					
					If a65I[n65I][1]==a60A[nY][1]
						cString += '<ICMS>' 				
						cString += '<ICMS90>' 
						cString += '<orig>'+a65I[n65I][2]+'</orig>'
						cString += '<CST>'+a65I[n65I][3]+'</CST>'
						cString += '<modBC>'+a65I[n65I][4]+'</modBC>'
						cString += '<vBC>'+a65I[n65I][6]+'</vBC>'
						If a65I[n65I][5] <> "0.00"
							cString += '<pRedBC>'+a65I[n65I][5]+'</pRedBC>'
						EndIf
						cString += '<pICMS>'+a65I[n65I][7]+'</pICMS>'
						cString += '<vICMS>'+a65I[n65I][8]+'</vICMS>'
						cString += '<modBCST>'+a65I[n65I][9]+'</modBCST>'
						If a65I[n65I][10] <> "0.00"
							cString += '<pMVAST>'+a65I[n65I][10]+'</pMVAST>'
						EndIf
						If a65I[n65I][11] <> "0.00"	
							cString += '<pRedBCST>'+a65I[n65I][11]+'</pRedBCST>'
						EndIf
						cString += '<vBCST>'+a65I[n65I][12]+'</vBCST>'
						cString += '<pICMSST>'+a65I[n65I][13]+'</pICMSST>'
						cString += '<vICMSST>'+a65I[n65I][14]+'</vICMSST>'
						cString += '</ICMS90>'
						
						If cVersao>="2.00"
							If a65I[n65I][18]<>"0.00" .Or. a65I[n65I][25]<>"0.00"
								cString += '<ICMSPart>'
								cString += CharTagConv('<orig>',	a65I[n65I][15],.T.)
								cString += CharTagConv('<CST>',		a65I[n65I][16],.T.)
								cString += CharTagConv('<modBC>',	a65I[n65I][17],.T.)
								cString += CharTagConv('<vBC>',		a65I[n65I][18],.T.)
								cString += CharTagConv('<pRedBC>',	a65I[n65I][19],.F.)
								cString += CharTagConv('<pICMS>',	a65I[n65I][20],.T.)
								cString += CharTagConv('<vICMS>',	a65I[n65I][21],.T.)
								cString += CharTagConv('<modBCST>',	a65I[n65I][22],.T.)
								cString += CharTagConv('<pMVAST>',	a65I[n65I][23],.F.)
								cString += CharTagConv('<pRedBCST>',a65I[n65I][24],.F.)
								cString += CharTagConv('<vBCST>',	a65I[n65I][25],.T.)
								cString += CharTagConv('<pICMSST>',	a65I[n65I][26],.T.)
								cString += CharTagConv('<vICMSST>',	a65I[n65I][27],.T.)
								cString += CharTagConv('<pBCOp>',	a65I[n65I][28],.T.)
								cString += CharTagConv('<UFST>',	a65I[n65I][29],.T.)
								cString += '</ICMSPart>'
							EndIf
							
							If a65I[n65I][32]<>"0.00" .Or. a65I[n65I][34]<>"0.00"
								cString += '<ICMSST>'
								cString += CharTagConv('<orig>',		a65I[n65I][30],.T.)
								cString += CharTagConv('<CST>',			a65I[n65I][31],.T.)
								cString += CharTagConv('<vBCSTRet>',	a65I[n65I][32],.T.)
								cString += CharTagConv('<vICMSSTRet>',	a65I[n65I][33],.T.)
								cString += CharTagConv('<vBCSTDest>',	a65I[n65I][34],.T.)
								cString += CharTagConv('<vICMSSTDest>',	a65I[n65I][35],.T.)
								cString += '</ICMSST>'
							EndIf
							
							If a65I[n65I][38]<>"0.00" .Or. a65I[n65I][39]<>"0.00"							
								cString += '<ICMSSN101>'
								cString += CharTagConv('<orig>',		a65I[n65I][36],.T.)
								cString += CharTagConv('<CSOSN>',		a65I[n65I][37],.T.)
								cString += CharTagConv('<pCredSN>',		a65I[n65I][38],.T.)
								cString += CharTagConv('<vCredICMSSN>',	a65I[n65I][39],.T.)
								cString += '</ICMSSN101>'
							EndIf
							
							If a65I[n65I][40]<>"000"
								cString += '<ICMSSN102>'
								cString += CharTagConv('<orig>',		a65I[n65I][40],.T.)
								cString += CharTagConv('<CSOSN>',		a65I[n65I][41],.T.)
								cString += '</ICMSSN102>'
							EndIf
							
							If a65I[n65I][47]<>"0.00" .Or. a65I[n65I][50]<>"0.00"	.Or. a65I[n65I][51]<>"0.00"	
								cString += '<ICMSSN201>'
								cString += CharTagConv('<orig>',		a65I[n65I][42],.T.)
								cString += CharTagConv('<CSOSN>',		a65I[n65I][43],.T.)
								cString += CharTagConv('<modBCST>',		a65I[n65I][44],.T.)
								cString += CharTagConv('<pMVAST>',		a65I[n65I][45],.F.)
								cString += CharTagConv('<pRedBCST>',	a65I[n65I][46],.F.)
								cString += CharTagConv('<vBCST>',		a65I[n65I][47],.T.)
								cString += CharTagConv('<pICMSST>',		a65I[n65I][48],.T.)
								cString += CharTagConv('<vICMSST>',		a65I[n65I][49],.T.)
								cString += CharTagConv('<pCredSN>',		a65I[n65I][50],.T.)
								cString += CharTagConv('<vCredICMSSN>',	a65I[n65I][51],.T.)
								cString += '</ICMSSN201>
							EndIf
							
							If a65I[n65I][57]<>"0.00"
								cString += '<ICMSSN202>'
								cString += CharTagConv('<orig>',		a65I[n65I][52],.T.)
								cString += CharTagConv('<CSOSN>',		a65I[n65I][53],.T.)
								cString += CharTagConv('<modBCST>',		a65I[n65I][54],.T.)
								cString += CharTagConv('<pMVAST>',		a65I[n65I][55],.F.)
								cString += CharTagConv('<pRedBCST>',	a65I[n65I][56],.F.)
								cString += CharTagConv('<vBCST>',		a65I[n65I][57],.T.)
								cString += CharTagConv('<pICMSST>',		a65I[n65I][58],.T.)
								cString += CharTagConv('<vICMSST>',		a65I[n65I][59],.T.)
								cString += '</ICMSSN202>'
							EndIf
							
							If a65I[n65I][62]<>"0.00"
								cString += '<ICMSSN500>'
								cString += CharTagConv('<orig>',		a65I[n65I][60],.T.)
								cString += CharTagConv('<CSOSN>',		a65I[n65I][61],.T.)
								cString += CharTagConv('<vBCSTRet>',	a65I[n65I][62],.T.)
								cString += CharTagConv('<vICMSSTRet>',	a65I[n65I][63],.T.)
								cString += '</ICMSSN500>'
							EndIf
							
							If a65I[n65I][67]<>"0.00" .Or. a65I[n65I][74]<>"0.00"	.Or. a65I[n65I][77]<>"0.00"	.Or. a65I[n65I][78]<>"0.00"
								cString += '<ICMSSN900>'
								cString += CharTagConv('<orig>',		a65I[n65I][64],.T.)
								cString += CharTagConv('<CSOSN>',		a65I[n65I][65],.T.)
								cString += CharTagConv('<modBC>',		a65I[n65I][66],.T.)
								cString += CharTagConv('<vBC>',			a65I[n65I][67],.T.)
								cString += CharTagConv('<pRedBC>',		a65I[n65I][68],.F.)
								cString += CharTagConv('<pICMS>',		a65I[n65I][69],.T.)
								cString += CharTagConv('<vICMS>',		a65I[n65I][70],.T.)
								cString += CharTagConv('<modBCST>',		a65I[n65I][71],.T.)
								cString += CharTagConv('<pMVAST>',		a65I[n65I][72],.F.)
								cString += CharTagConv('<pRedBCST>',	a65I[n65I][73],.F.)
								cString += CharTagConv('<vBCST>',  		a65I[n65I][74],.T.)
								cString += CharTagConv('<pICMSST>',		a65I[n65I][75],.T.)
								cString += CharTagConv('<vICMSST>',		a65I[n65I][76],.T.)
								cString += CharTagConv('<pCredSN>',		a65I[n65I][77],.T.)
								cString += CharTagConv('<vCredICMSSN>',	a65I[n65I][78],.T.)
								cString += '</ICMSSN900>'
							EndIf
						EndIf
						cString += '</ICMS>' 				
						lIcms   := .T.		
					EndIF
				Next n65I
    		EndIf  
			If !lIcms 
				cString += cDefICMS
    		EndIf
         

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ I P I                                                            ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			If Len(a66A)>0
				For n66A := 1 to Len(a66A)					
					If a66A[n66A][1]==a60A[nY][1]
						cString += '<IPI>'
						If !Empty(a66A[n66A][2])
							cString += NfdsTag('<clEnq>',a66A[n66A][2])
						EndIf
						If !Empty(a66A[n66A][3])
							cString += NfdsTag('<CNPJProd>',a66A[n66A][3])
						EndIf
						If !Empty(a66A[n66A][4])
							cString += NfdsTag('<cSelo>',a66A[n66A][4])					
						EndIf
						cString += NfdsTag('<qSelo>',a66A[n66A][5])
						cString += NfdsTag('<cEnq>',a66A[n66A][6])
						lIPI    := .T.
					EndIF
				Next n66A
    		EndIf  
			If Len(a66B)>0
				For n66B := 1 to Len(a66B)					
					If a66B[n66B][1]==a60A[nY][1]
						cString += '<IPITrib>' 						
						cString += '<CST>'+a66B[n66B][2]+'</CST>'
						If Val(a66B[n66B][4]) > 0
							cString += '<qUnid>'+a66B[n66B][4]+'</qUnid>'
							cString += '<vUnid>'+a66B[n66B][5]+'</vUnid>'
						Else
							cString += '<vBC>'+a66B[n66B][3]+'</vBC>'
							cString += '<pIPI>'+a66B[n66B][6]+'</pIPI>'
						EndIf																
						cString += '<vIPI>'+a66B[n66B][7]+'</vIPI>'
						cString += '</IPITrib>' 						
						cString += '</IPI>'
						lIPI    := .T.
					EndIF
				Next n66B
    		EndIf
			If Len(a66C)>0
				For n66C := 1 to Len(a66c)					
					If a66C[n66C][1]==a60A[nY][1]
						cString += '<IPINT>' 
						cString += NfdsTag('<CST>',a66C[n66C][2]) 
						cString += '</IPINT>'
						cString += '</IPI>'
						lIPI    := .T.
					EndIF
				Next n66C
    		EndIf	
			If !lIPI 
				cString += cDefIPI
			EndIf
					

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ II                                                               ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			If Len(a67A)>0
				For n67A := 1 to Len(a67A)					
					If a67A[n67A][1]==a60A[nY][1]
						cString += '<II>'
						cString += CharTagConv('<vBC>'     ,a67A[n67A][2] ,.T.)
						cString += CharTagConv('<vDespAdu>',a67A[n67A][3] ,.T.)
						cString += CharTagConv('<vII>'     ,a67A[n67A][4] ,.T.)				
						cString += CharTagConv('<vIOF>'    ,a67A[n67A][5] ,.T.)
						cString += '</II>'
						lII     := .T.
					EndIF
				Next n67A
    		EndIf
			If !lII
				cString += cDefII
    		EndIf


			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ P I S                                                            ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ		                   
			If Len(a68A)>0
				For n68A := 1 to Len(a68A)					
					If a68A[n68A][1]==a60A[nY][1]
						cString += '<PIS>'			
						cString += '<PISAliq>' 
						cString += CharTagConv('<CST>',a68A[n68A][2] ,.T.)
						cString += CharTagConv('<vBC>',a68A[n68A][3] ,.T.)
						cString += CharTagConv('<pPIS>',a68A[n68A][4],.T.)
						cString += CharTagConv('<vPIS>',a68A[n68A][5],.T.)
						cString += '</PISAliq>' 
						cString += '</PIS>'
                        lPis    := .T.
					EndIF
				Next n68A
    		EndIf
			If Len(a68B)>0
				For n68B := 1 to Len(a68B)					
					If a68B[n68B][1]==a60A[nY][1]
						cString += '<PIS>'			
						cString += '<PISQtde>' 
						cString += NfdsTag('<CST>',a68B[n68B][2])
						cString += NfdsTag('<qBCProd>',a68B[n68B][3])					
						cString += NfdsTag('<vAliqProd>',a68B[n68B][4])
						cString += NfdsTag('<vPIS>',a68B[n68B][5])
						cString += '</PISQtde>'
						cString += '</PIS>'
                        lPis    := .T.		
					EndIF
				Next n68B
    		EndIf
			If Len(a68C)>0
				For n68C := 1 to Len(a68C)					
					If a68C[n68C][1]==a60A[nY][1]
						cString += '<PIS>'						
						cString += '<PISNT>'
						cString += NfdsTag('<CST>',a68C[n68C][2])
						cString += '</PISNT>' 
						cString += '</PIS>'
                        lPis    := .T.	
					EndIF
				Next n68C
			EndIf
			If Len(a68D)>0
				For n68D := 1 to Len(a68D)					
					If a68D[n68D][1]==a60A[nY][1]
						cString += '<PIS>'						
						cString += '<PISOutr>' 
						cString += NfdsTag('<CST>',a68D[n68D][2])
						cString += NfdsTag('<vBC>',a68D[n68D][3])
						cString += NfdsTag('<pPIS>',a68D[n68D][4])
						cString += NfdsTag('<qBCProd>',a68D[n68D][5])
						cString += NfdsTag('<vAliqProd>',a68D[n68D][6])
						cString += NfdsTag('<vPIS>',a68D[n68D][7])
						cString += '</PISOutr>'
						cString += '</PIS>' 								
                        lPis    := .T.		
					EndIF
				Next n68D
    		EndIf				
			If Len(a68E)>0
				For n68E := 1 to Len(a68E)					
					If a68E[n68E][1]==a60A[nY][1]
						cString += '<PIS>'						
						cString += '<PISST>' 
						cString += NfdsTag('<vBC>',a68E[n68E][2])
						cString += NfdsTag('<pPIS>',a68E[n68E][3])
						cString += NfdsTag('<qBCProd>',a68E[n68E][4])
						cString += NfdsTag('<vAliqProd>',a68E[n68E][5])
						cString += NfdsTag('<vPIS>',a68E[n68E][6])
						cString += '</PISST>' 
						cString += '</PIS>'
                        lPis    := .T.		
					EndIF
				Next n68E
    		EndIf				
			If !lPis
				cString += cDefPIS
   			EndIf
                    

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ C O F I N S                                                      ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ		                   
			If Len(a69A)>0
				For n69A := 1 to Len(a69A)					
					If a69A[n69A][1]==a60A[nY][1]
						cString += '<COFINS>'
						cString += '<COFINSAliq>' 
						cString += NfdsTag('<CST>',a69A[n69A][2])
						cString += NfdsTag('<vBC>',a69A[n69A][3])					
						cString += NfdsTag('<pCOFINS>',a69A[n69A][4])
						cString += NfdsTag('<vCOFINS>',a69A[n69A][5])
						cString += '</COFINSAliq>' 
						cString += '</COFINS>'
                        lCofins := .T.
					EndIF
				Next n69A
    		EndIf
			If Len(a69B)>0
				For n69B := 1 to Len(a69B)					
					If a69B[n69B][1]==a60A[nY][1]
						cString += '<COFINS>'
						cString += '<COFINSQtde>' 
						cString += NfdsTag('<CST>',a69B[n69B][2])
						cString += NfdsTag('<qBCProd>',a69B[n69B][3])
						cString += NfdsTag('<vAliqProd>',a69B[n69B][4])
						cString += NfdsTag('<vCOFINS>',a69B[n69B][5])
						cString += '</COFINSQtde>' 
						cString += '</COFINS>'
                        lCofins := .T.		
					EndIF
				Next n69B
    		EndIf	
			If Len(a69C)>0
				For n69C := 1 to Len(a69C)					
					If a69C[n69C][1]==a60A[nY][1]
						cString += '<COFINS>'
						cString += '<COFINSNT>' 
						cString += NfdsTag('<CST>',a69C[n69C][2])
						cString += '</COFINSNT>' 
						cString += '</COFINS>'
                        lCofins := .T.		
					EndIF
				Next n69C
			EndIf
			If Len(a69D)>0
				For n69D := 1 to Len(a69D)					
					If a69D[n69D][1]==a60A[nY][1]
						cString += '<COFINS>'
						cString += '<COFINSOutr>' 
						cString += NfdsTag('<CST>',a69D[n69D][2])
						cString += NfdsTag('<vBC>',a69D[n69D][3])
						cString += NfdsTag('<pCOFINS>',a69D[n69D][4])
						cString += NfdsTag('<qBCProd>',a69D[n69D][5])
						cString += NfdsTag('<vAliqProd>',a69D[n69D][6])
						cString += NfdsTag('<vCOFINS>',a69D[n69D][7])
						cString += '</COFINSOutr>' 
						cString += '</COFINS>'
                        lCofins := .T.		
					EndIF
				Next n69D
    		EndIf
			If Len(a69E)>0
				For n69E := 1 to Len(a69E)					
					If a69E[n69E][1]==a60A[nY][1]
						cString += '<COFINS>'
						cString += '<COFINSST>' 
						cString += NfdsTag('<vBC>',a69E[n69E][2])
						cString += NfdsTag('<pCOFINS>',a69E[n69E][3])
						cString += NfdsTag('<qBCProd>',a69E[n69E][4])
						cString += NfdsTag('<vAliqProd>',a69E[n69E][5])
						cString += NfdsTag('<vCOFINS>',a69E[n69E][6])
						cString += '</COFINSST>' 
						cString += '</COFINS>'
                        lCofins := .T.		
					EndIF
				Next n69E
    		EndIf    			
			If !lCofins
				cString += cDefCOFINS
			EndIf
			
			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ I S S Q N                                                        ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			If Len(a70A)>0
				For n70A := 1 to Len(a70A)					
					If a70A[n70A][1]==a60A[nY][1]
						cString += '<ISSQN>' 
						cString += NfdsTag('<vBC>',a70A[n70A][2])
						cString += NfdsTag('<vAliq>',a70A[n70A][3])
						cString += NfdsTag('<vISSQN>',a70A[n70A][4])
						cString += NfdsTag('<cMunFG>',a70A[n70A][5])
						cString += NfdsTag('<cListServ>',a70A[n70A][6])
						If cVersao>="2.00"
							cString += NfdsTag('<cSitTrib>',a70A[n70A][7])
						EndIf
						cString += '</ISSQN>'	
						lISSQN	:=	.T.
					EndIF
				Next n70A
    		EndIf
    		If !lISSQN
	    		cString	+=	cDefISSQN
	    	EndIf
			cString += '</imposto>'
					
			//-------------------------<INFADPROD>
			If Len(a60C)>0
				nFind := aScan(a60C,{|x| x[1]==a60A[nY][1]}) 
				If nFind > 0                        
					cString += CharTagConv('<infAdProd>',a60C[nFind][2])
				EndIF
   			EndIf
					
			cString += '</det>'
		Next nY
	EndIf
   
	//-------------------------------<INFADIC / OBSCONT>
	If Len(a80A)>0
		cObsCont	+=	CharTagConv("<xCampo>",		a80A[1],.T.)
		cObsCont	+=	CharTagConv("<xTexto>",		a80A[2],.T.)
	EndIf

	//-------------------------------<INFADIC / OBSFISCO>	
	If Len(a81A)>0
		cObsFisc	+=	CharTagConv("<xCampo>",		a81A[1],.T.)
		cObsFisc	+=	CharTagConv("<xTexto>",		a81A[2],.T.)
	EndIf
	
	//-------------------------------<INFADIC / PROCREF>
	If Len(a81A)>0
		cProcRef	+=	CharTagConv("<nProc>",		a82A[1],.T.)
		cProcRef	+=	CharTagConv("<indProc>",	a82A[2],.T.)
	EndIf	
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥Tratamento para contemplar uma exigencia da legislacao que solicita enviar≥
	//≥  a justificativa da entrada em contingencia na tag INFCPL                ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If Len(aConting)>0
		If !Empty(cInfCpl) .And. Right(cInfCpl,1)<>"]"
			cInfCpl	+=	" "
		EndIf
		cInfCpl	+=	"Motivo Contingencia: "+AllTrim(aConting[4])+", com inicio em "+StrZero(Day(aConting[6]),2)+"-"+StrZero(Month(aConting[6]),2)+"-"+Str(Year(aConting[6]),4)+" as "+AllTrim(aConting[3])  
	Endif
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥Montagem da TAG infAdic≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	cInfAdic	:=	""
	If !Empty(cInfAdFis) .Or. !Empty(cInfCpl) .Or. !Empty(cObsCont) .Or. !Empty(cObsFisc) .Or. !Empty(cProcRef)
		cInfAdic	+=	"<infAdic>"
	EndIf
	
	If !Empty(cInfAdFis)
		cInfAdic	+=	CharTagConv("<infAdFisco>",cInfAdFis,.F.)
	EndIf
	
	If !Empty(cInfCpl)
		cInfAdic	+=	CharTagConv("<infCpl>",cInfCpl,.F.)
	EndIf
	
	If !Empty(cObsCont)
		cInfAdic	+=	CharTagConv("<obsCont>",cObsCont,.F.)
	EndIf	

	If !Empty(cObsFisc)
		cInfAdic	+=	CharTagConv("<obsFisco>",cObsFisc,.F.)
	EndIf
	
	If !Empty(cProcRef)
		cInfAdic	+=	CharTagConv("<procRef>",cProcRef,.F.)
	EndIf
	
	If !Empty(cInfAdFis) .Or. !Empty(cInfCpl) .Or. !Empty(cObsCont) .Or. !Empty(cObsFisc) .Or. !Empty(cProcRef)
		cInfAdic	+=	"</infAdic>"
	EndIf

	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥novo registro para 2.00 - Informacoes de aquisicao de cana≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If Len(a83A)>0
		cCana	:=	""
		For n83A := 1 to Len(a83A)					
			cCana += '<cana>' 
			cCana += NfdsTag('<safra>',	a83A[n83A][1])
			cCana += NfdsTag('<ref>',	a83A[n83A][2])
			
			cCana += 		'<forDia>' 
			cCana += 		NfdsTag('<dia>',	a83A[n83A][3])
			cCana += 		NfdsTag('<qtde>',	a83A[n83A][4])
			cCana += 		NfdsTag('<qTotMes>',a83A[n83A][5])
			cCana += 		NfdsTag('<qTotAnt>',a83A[n83A][6])
			cCana += 		NfdsTag('<qTotGer>',a83A[n83A][7])
			cCana += 		'</forDia>' 
			
			cCana += 		'<deduc>' 
			cCana += 		NfdsTag('<xDed>',a83A[n83A][8])
			cCana += 		NfdsTag('<vDed>',a83A[n83A][9])
			cCana += 		NfdsTag('<vFor>',a83A[n83A][10])
			cCana += 		NfdsTag('<vTotDed>',a83A[n83A][11])
			cCana += 		NfdsTag('<vLiqFor>',a83A[n83A][12])
			cCana += 		'</deduc>' 
			cCana += '</cana>'
		Next n83A
 	EndIf
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥Finalizando a construcao do XML.≥
	//≥                                ≥
	//≥Inserindo as TAGs finais...     ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If !(SubStr(cLinha,1,3) $ "00001A50A")
		//cTotal
		cString += IIF(!Empty(cTotal),cTotal,"")
		
		//cTransp
		cString += '<transp>'
		cString += IIF(!Empty(cTransp),cTransp,"")
	    cString += IIf(!Empty(cRebTransp),cRebTransp,"")
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Processando as amarracoes entre os registros 54A e 55A≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		For nY := 1 To Len(aReg54A)
			cString	+=	"<vol>"+aReg54A[nY,2]
			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Processo o registro 55A correspondente≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			If aScan(aReg55A,{|aX|aX[1]==aReg54A[nY,1]})>0
				cString	+=	aReg55A[aScan(aReg55A,{|aX|aX[1]==aReg54A[nY,1]}),2]
			EndIf
			cString	+=	"</vol>"
		Next nII
		cString += '</transp>'			
		
		//cCobr
		cString += IIF(!Empty(cCobr) .OR. !Empty(cDup),CharTagConv('<cobr>',cCobr+cDup,.F.),"")
		
		//cInfAdic
		cString += IIF(!Empty(cInfAdic),cInfAdic,"")
		
		//cExporta
		cString += IIF(!Empty(cExporta),cExporta,"")
		
		//cCompra
		cString += IIF(!Empty(cCompra),cCompra,"")
		
		//novo registro para 2.00 - Informacoes de aquisicao de cana
		cString += cCana
		
		cString += '</infNFe>'
		
		cString += '</NFe>'
  	EndIf
		
	FT_FSkip()
            
	DelNOTags(@cString)

	FT_FUse()

	cNewFile := StrTran(upper(cArqTXT),".TXT",".XML")                  
	MemoWrit(cDir+cNewFile,cString)

  	lCopy := .F.
	nErase:= 0

	If Empty(cDrive)
		If __CopyFile(cDir+cArqTXT,cDirConv+cArqTXT) 
			nErase := FErase(cDir+cArqTXT)
			lCopy := .T.
		EndIF
	Else
		If CpyT2S(cDir+cArqTXT,cDirConv)
			nErase := FErase(cDir+cArqTXT)
			lCopy := .T.
		EndIf
	EndIf
    
	//Caso o arquivo XML convertido esteja no sistem eu o removo, pois a rotina de transmissao faz uma copia (temporaria) e o utiliza.
	If File(cNewFile)
		FErase(cNewFile)
    EndIf
	        
	If !lCopy 
		cLogProc 	+= 	STR0007+cDir+cArqTXT+STR0008+cDirConv+cArqTXT+']' + CRLF	//'] Nao foi possivel copiar o arquivo ['###'] para a pasta ['
	EndIf
        
  	If nErase < 0
		cLogProc += STR0009+AllTrim(cDir+cArqTXT)+']: FERROR = '+str(FError(),4) + CRLF	//'] (EM USO) Nao foi possivel remover o arquivo ['
	EndIf
Endif	
                                                  
If lArqValido .And. !"PED-INU" $ Upper(cArqTXT) .And. !"PED-NFE" $ Upper(cArqTXT) .And. !"PED-CAN" $ Upper(cArqTXT)
	cLogProc += STR0017+AllTrim(cDir+cArqTXT)+'].' + CRLF	//'] (ERRO) Nome de arquivo invalido ['
	lConverteu	:=	.F.
EndIf

Return ({cNewFile,cDir,"1"})






Static Function NfdsTag(cTag,cConteudo)
Local cRetorno := ""

If (!Empty(AllTrim(cConteudo)) .And. IsAlpha(AllTrim(cConteudo))) .Or. Val(AllTrim(cConteudo))<>0
	cRetorno := cTag+AllTrim(cConteudo)+SubStr(cTag,1,1)+"/"+SubStr(cTag,2)
ElseIf Empty(AllTrim(cConteudo))
	cRetorno := cTag+AllTrim(cConteudo)+SubStr(cTag,1,1)+"/"+SubStr(cTag,2)
EndIf

Return(cRetorno)    

Static Function leArq60A(cLinha,cVersao)

Local a60A	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "60A"
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "60A" 		
		aadd(a60A,{"","","","","","","","","",0,0,0,"","",0,0,0,0,0,0,""})
		a60A[nX][1] += SubStr(cLinha,4,3) 						  		//nItem
		a60A[nX][2] += SubStr(cLinha,7,60)						  		//cProd
		a60A[nX][3] := SubStr(cLinha,67,14)					  		//cEAN
		a60A[nX][4] := SubStr(cLinha,81,120)					  		//xProd
		a60A[nX][5] := SubStr(cLinha,201,8)					  		//NCM
		If !Empty(SubStr(cLinha,209,3))							
			a60A[nX][6] := SubStr(cLinha,209,3)				  		//EXTIPI
		EndIf
		a60A[nX][7] := SubStr(cLinha,212,2)					  		//genero	-	soh utiliza nas versoes anteriores a 2.00
		a60A[nX][8] := SubStr(cLinha,214,4)					  		//CFOP
		a60A[nX][9] := SubStr(cLinha,218,6)					  		//uCom

		If cVersao>="2.00"
			a60A[nX][10] := ValTagConv(SubStr(cLinha,224,15), 15, 04)	//qCom
			a60A[nX][11] := ValTagConv(SubStr(cLinha,239,21), 21, 10)	//vUnCom
			a60A[nX][12] := ValTagConv(SubStr(cLinha,260,15), 15, 02)	//vProd
			a60A[nX][13] := SubStr(cLinha,275,14)						//cEANTrib
			a60A[nX][14] := SubStr(cLinha,289,6)						//uTrib
			a60A[nX][15] := ValTagConv(SubStr(cLinha,295,15), 15, 04)	//qTrib
			a60A[nX][16] := ValTagConv(SubStr(cLinha,310,21), 21, 10)	//vUnTrib
			a60A[nX][17] := ValTagConv(SubStr(cLinha,331,15), 15, 02)	//vFrete
			a60A[nX][18] := ValTagConv(SubStr(cLinha,346,15), 15, 02)	//vSeg
			a60A[nX][19] := ValTagConv(SubStr(cLinha,361,15), 15, 02)	//vDesc
			a60A[nX][20] := ValTagConv(SubStr(cLinha,376,15), 15, 02)	//vOutro	-	Inserido pelo layout 2.0
			a60A[nX][21] := SubStr(cLinha,391,1)						//indTot	-	Inserido pelo layout 2.0
		Else		
			a60A[nX][10] := ValTagConv(SubStr(cLinha,224,12), 12, 4)	//qCom
			a60A[nX][11] := ValTagConv(SubStr(cLinha,236,16), 16, 4)	//vUnCom
			a60A[nX][12] := ValTagConv(SubStr(cLinha,252,15), 15, 2)	//vProd
			a60A[nX][13] := SubStr(cLinha,267,14)						//cEANTrib
			a60A[nX][14] := SubStr(cLinha,281,6)						//uTrib
			a60A[nX][15] := ValTagConv(SubStr(cLinha,287,12), 12, 4)	//qTrib
			a60A[nX][16] := ValTagConv(SubStr(cLinha,299,16), 16, 4)	//vUnTrib
			a60A[nX][17] := ValTagConv(SubStr(cLinha,315,15), 15, 2)	//vFrete
			a60A[nX][18] := ValTagConv(SubStr(cLinha,330,15), 15, 2)	//vSeg
			a60A[nX][19] := ValTagConv(SubStr(cLinha,345,15), 15, 2)	//vDesc
		EndIf
		FT_FSkip()
		cLinha := FT_FREADLN()
		nX += 1
	EndDo
EndIf
Return(cLinha,a60A)

Static Function leArq60B(cLinha)

Local a60B	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "60B" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "60B" 		
		aadd(a60B,{"",0,"","","","","","","","","","","","",0,0,0,"",0,0,"",0,0,"","",""})
		a60B[nX][1] += SubStr(cLinha,4,3)					//nItem
		a60B[nX][2] += SubStr(cLinha,7,1)					//tpOp
		a60B[nX][3] += SubStr(cLinha,6,17)					//chassi
		a60B[nX][4] += SubStr(cLinha,25,4)					//Cor
		a60B[nX][5] += SubStr(cLinha,29,40)				//xCor
		a60B[nX][6] += SubStr(cLinha,69,4)					//pot
		a60B[nX][7] += SubStr(cLinha,73,4)					//cilin
		a60B[nX][8] += SubStr(cLinha,77,9)					//pesoL
		a60B[nX][9] += SubStr(cLinha,86,9)					//pesoB
		a60B[nX][10] += SubStr(cLinha,95,9)				//nSerie
		a60B[nX][11] += AllTrim(SubStr(cLinha,104,8))		//tpComb
		a60B[nX][12] += SubStr(cLinha,112,21)				//nMotor
		a60B[nX][13] += SubStr(cLinha,133,9)				//CMT
		a60B[nX][14] += SubStr(cLinha,142,4)				//dist
		a60B[nX][15] += SubStr(cLinha,146,9)				//RENAVAM		-	soh utiliza nas versoes anteriores a 2.00
		a60B[nX][16] += SubStr(cLinha,155,4)				//anoMod
		a60B[nX][17] += SubStr(cLinha,159,4)				//anoFab
		a60B[nX][18] += SubStr(cLinha,163,1)				//tpPint
		a60B[nX][19] += SubStr(cLinha,164,2)				//tpVeic
		a60B[nX][20] += SubStr(cLinha,166,1)				//espVeic
		a60B[nX][21] += SubStr(cLinha,167,1)				//VIN
		a60B[nX][22] += SubStr(cLinha,168,1)				//condVeic
		a60B[nX][23] += SubStr(cLinha,169,6)				//cMod
		a60B[nX][24] += SubStr(cLinha,175,2)				//cCorDENATRAN	-	Inserido pelo layout 2.0
		a60B[nX][25] += SubStr(cLinha,177,3)				//lota			-	Inserido pelo layout 2.0
		a60B[nX][26] += SubStr(cLinha,180,1)				//tpRest		-	Inserido pelo layout 2.0
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a60B)

Static Function leArq63A(cLinha)

Local a63A	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "63A" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "63A" 		
		aadd(a63A,{"","","","","",""})
		a63A[nX][1] += SubStr(cLinha,4,3)														//nItem
		a63A[nX][2] += SubStr(cLinha,12,20)													//nLote
		a63A[nX][3] += SubStr(cLinha,36,4)+"-"+SubStr(cLinha,34,2)+"-"+SubStr(cLinha,32,2)	//dVal
		a63A[nX][4] += ValTagConv(SubStr(cLinha,40,15),15,2)									//vPMC
		a63A[nX][5] += ValTagConv(SubStr(cLinha,55,11),11,3)									//qLote
		a63A[nX][6] += SubStr(cLinha,70,4)+"-"+SubStr(cLinha,68,2)+"-"+SubStr(cLinha,66,2)	//dFab
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a63A)					
            
Static Function leArq64A(cLinha)

Local a64A	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "64A" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "64A" 		
		aadd(a64A,{"","","","","",""})
		a64A[nX][1] += SubStr(cLinha,4,3)			//nItem
		a64A[nX][2] += SubStr(cLinha,12,1)			//tpArma
		a64A[nX][3] += SubStr(cLinha,13,9)			//nSerie
		a64A[nX][4] += SubStr(cLinha,22,9)			//nCano
		a64A[nX][5] += SubStr(cLinha,31,256)		//descr
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a64A)


Static Function leArq65A(cLinha)

Local a65A	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "65A" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "65A" 		
		aadd(a65A,{"","","","","","",""})
		a65A[nX][1] += SubStr(cLinha,4,3)							//nItem
		a65A[nX][2] += Alltrim(str(Val(SubStr(cLinha,7,1))))		//orig
		a65A[nX][3] += SubStr(cLinha,8,2)							//CST
		a65A[nX][4] += Alltrim(str(Val(SubStr(cLinha,10,1))))		//modBC
		a65A[nX][5] += ValTagConv(SubStr(cLinha,11,15),15,2)		//vBC
		a65A[nX][6] += ValTagConv(SubStr(cLinha,26, 5), 5,2)		//pICMS
		a65A[nX][7] += ValTagConv(SubStr(cLinha,31,15),15,2)		//vICMS
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a65A)


Static Function leArq65B(cLinha)

Local a65B	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "65B" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "65B" 		
		aadd(a65B,{"","","","","","","","","","","","",""})
		a65B[nX][1]  += SubStr(cLinha,4,3)							//nItem
		a65B[nX][2]  += Alltrim(str(Val(SubStr(cLinha,7,1))))		//orig
		a65B[nX][3]  += SubStr(cLinha,8,2)							//CST
		a65B[nX][4]  += SubStr(cLinha,10,1)						//modBC
		a65B[nX][5]  += ValTagConv(SubStr(cLinha,11,15),15,2)		//vBC
		a65B[nX][6]  += ValTagConv(SubStr(cLinha,26, 5), 5,2)		//pICMS
		a65B[nX][7]  += ValTagConv(SubStr(cLinha,31,15),15,2)		//vICMS
		a65B[nX][8]  += Alltrim(str(Val(SubStr(cLinha,46,1))))	//modBCST
		a65B[nX][9]  += ValTagConv(SubStr(cLinha,47, 5), 5,2)		//pMVAST
		a65B[nX][10] += ValTagConv(SubStr(cLinha,52, 5), 5,2)		//pRedBCST
		a65B[nX][11] += ValTagConv(SubStr(cLinha,57,15),15,2)		//vBCST
		a65B[nX][12] += ValTagConv(SubStr(cLinha,72, 5), 5,2)		//pCISMST
		a65B[nX][13] += ValTagConv(SubStr(cLinha,77,15),15,2)		//vICMSST
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a65B)

Static Function leArq65C(cLinha)

Local a65C	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "65C" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "65C" 		
		aadd(a65C,{"","","","","","","",""})
		a65C[nX][1] += SubStr(cLinha,4,3)							//nItem
		a65C[nX][2] += Alltrim(str(Val(SubStr(cLinha,7,1))))		//orig
		a65C[nX][3] += Alltrim(str(Val(SubStr(cLinha,8,2))))		//CST
		a65C[nX][4] += Alltrim(str(Val(SubStr(cLinha,10,1))))		//modBC
		a65C[nX][5] += ValTagConv(SubStr(cLinha,11, 5), 5,2)		//pRedBC
		a65C[nX][6] += ValTagConv(SubStr(cLinha,16,15),15,2)		//vBC
		a65C[nX][7] += ValTagConv(SubStr(cLinha,31, 5), 5,2)		//pICMS
		a65C[nX][8] += ValTagConv(SubStr(cLinha,36,15),15,2)		//vICMS
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a65C)

Static Function leArq65D(cLinha)

Local a65D	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "65D" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "65D" 		
		aadd(a65D,{"","","","","","","","",""})
		a65D[nX][1] += SubStr(cLinha,4,3)							//nItem
		a65D[nX][2] += Alltrim(str(Val(SubStr(cLinha,7,1))))		//orig
		a65D[nX][3] += Alltrim(str(Val(SubStr(cLinha,8,2))))		//CST
		a65D[nX][4] += Alltrim(str(Val(SubStr(cLinha,10,1))))		//modBCST
		a65D[nX][5] += ValTagConv(SubStr(cLinha,11 ,5), 5,2 )		//pMVAST
		a65D[nX][6] += ValTagConv(SubStr(cLinha,16, 5), 5,2 )		//pRedBCST
		a65D[nX][7] += ValTagConv(SubStr(cLinha,21,15),15,2 )		//vBCST
		a65D[nX][8] += ValTagConv(SubStr(cLinha,36, 5), 5,2 )		//pICMSST
		a65D[nX][9] += ValTagConv(SubStr(cLinha,41,15),15,2 )		//vICMSST
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a65D)

Static Function leArq65E(cLinha)

Local a65E	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "65E" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "65E" 		
		aadd(a65E,{"","","","",""})
		a65E[nX][1] += SubStr(cLinha,4,3)							//nItem
		a65E[nX][2] += Alltrim(str(Val(SubStr(cLinha,7,1))))		//orig
		a65E[nX][3] += Alltrim(str(Val(SubStr(cLinha,8,2))))		//CST
		a65E[nX][4] += ValTagConv(SubStr(cLinha,10,15),15,2)		//vICMS			-	Inserido pelo layout 2.0
		a65E[nX][5] += SubStr(cLinha,25,1)							//motDesICMS	-	Inserido pelo layout 2.0
		
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a65E)

Static Function leArq65F(cLinha)

Local a65F	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "65F" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "65F" 		
		aadd(a65F,{"","","","","","","",""})
		a65F[nX][1] += SubStr(cLinha,4,3)							//nItem
		a65F[nX][2] += SubStr(cLinha,7,1)							//orig
		a65F[nX][3] += SubStr(cLinha,8,2)							//CST
		a65F[nX][4] += SubStr(cLinha,10,1)							//modBC
		a65F[nX][5] += ValTagConv(SubStr(cLinha,11, 5), 5,2)		//pRedBC
		a65F[nX][6] += ValTagConv(SubStr(cLinha,16,15),15,2)		//vBC
		a65F[nX][7] += ValTagConv(SubStr(cLinha,31, 5), 5,2)		//pICMS
		a65F[nX][8] += ValTagConv(SubStr(cLinha,36,15),15,2)		//vICMS
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a65F)

Static Function leArq65G(cLinha)

Local a65G	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "65G" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "65G" 		
		aadd(a65G,{"","","","",""})
		a65G[nX][1] += SubStr(cLinha,4,3)							//nItem
		a65G[nX][2] += Alltrim(str(Val(SubStr(cLinha,7,1))))		//orig
		a65G[nX][3] += Alltrim(str(Val(SubStr(cLinha,8,2))))		//CST
		a65G[nX][4] += ValTagConv(SubStr(cLinha,10,15),15,2)		//vBCSTRet		-	Inserido pelo layout 2.0
		a65G[nX][5] += ValTagConv(SubStr(cLinha,25,15),15,2)		//vICMSSTRet	-	Inserido pelo layout 2.0
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a65G)

Static Function leArq65H(cLinha)

Local a65H	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "65H" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "65H" 		
		aadd(a65H,{"","","","","","","","","","","","","",""})
		a65H[nX][1]  += SubStr(cLinha,4,3)							//nItem
		a65H[nX][2]  += Alltrim(str(Val(SubStr(cLinha,7,1))))		//orig
		a65H[nX][3]  += Alltrim(str(Val(SubStr(cLinha,8,2))))		//CST
		a65H[nX][4]  += Alltrim(str(Val(SubStr(cLinha,10,1))))	//modBC
		a65H[nX][5]  += ValTagConv(SubStr(cLinha,11, 5), 5,2)		//pRedBC
		a65H[nX][6]  += ValTagConv(SubStr(cLinha,16,15),15,2)		//vBC
		a65H[nX][7]  += ValTagConv(SubStr(cLinha,31, 5), 5,2)		//pICMS
		a65H[nX][8]  += ValTagConv(SubStr(cLinha,36,15),15,2)		//vICMS
		a65H[nX][9]  += SubStr(cLinha,51,1)						//modBCST
		a65H[nX][10] += ValTagConv(SubStr(cLinha,52, 5), 5,2)		//pMVAST
		a65H[nX][11] += ValTagConv(SubStr(cLinha,57, 5), 5,2)		//pRedBCST
		a65H[nX][12] += ValTagConv(SubStr(cLinha,62,15),15,2)		//vBCST
		a65H[nX][13] += ValTagConv(SubStr(cLinha,77, 5), 5,2)		//pICMSST
		a65H[nX][14] += ValTagConv(SubStr(cLinha,82,15),15,2)		//vICMSST
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a65H)

Static Function leArq65I(cLinha,cVersao)

Local a65I	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "65I" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "65I" 		
	
		aadd(a65I,Array(78))
		aFill(a65I,"")
		
		a65I[nX][1]  += SubStr(cLinha,4,3)							//nItem
		a65I[nX][2]  += Alltrim(str(Val(SubStr(cLinha,7,1))))		//orig
		a65I[nX][3]  += Alltrim(str(Val(SubStr(cLinha,8,2))))		//CST
		a65I[nX][4]  += Alltrim(str(Val(SubStr(cLinha,10,1))))	//modBC
		a65I[nX][5]  += ValTagConv(SubStr(cLinha,11, 5), 5,2)		//pRedBC	-	Inverteu com o posterior na versao 2.0
		a65I[nX][6]  += ValTagConv(SubStr(cLinha,16,15),15,2)		//vBC		-	Inverteu com o anterior na versao 2.0
		a65I[nX][7]  += ValTagConv(SubStr(cLinha,31, 5), 5,2)		//pICMS
		a65I[nX][8]  += ValTagConv(SubStr(cLinha,36,15),15,2)		//vICMS
		a65I[nX][9]  += SubStr(cLinha,51,1)						//modBCST
		a65I[nX][10] += ValTagConv(SubStr(cLinha,52, 5), 5,2)		//pMVAST
		a65I[nX][11] += ValTagConv(SubStr(cLinha,57, 5), 5,2)		//pRedBCST
		a65I[nX][12] += ValTagConv(SubStr(cLinha,62,15),15,2)		//vBCST
		a65I[nX][13] += ValTagConv(SubStr(cLinha,77, 5), 5,2)		//pICMSST
		a65I[nX][14] += ValTagConv(SubStr(cLinha,82,15),15,2)		//vICMSST
		
		If cVersao>="2.00"
			//⁄ƒƒƒƒƒƒƒƒø
			//≥ICMSPart≥
			//¿ƒƒƒƒƒƒƒƒŸ
			a65I[nX][15] += SubStr(cLinha,91,1)							//orig
			a65I[nX][16] += SubStr(cLinha,98,2)							//CST
			a65I[nX][17] += SubStr(cLinha,100,1)							//modBC
			a65I[nX][18] += ValTagConv(SubStr(cLinha,101,15),15,02)		//vBC
			a65I[nX][19] += ValTagConv(SubStr(cLinha,116,05),05,02)		//pRedBC
			a65I[nX][20] += ValTagConv(SubStr(cLinha,121,05),05,02)		//pICMS
			a65I[nX][21] += ValTagConv(SubStr(cLinha,126,15),15,2)		//vICMS
			a65I[nX][22] += SubStr(cLinha,141,1)							//modBCST
			a65I[nX][23] += ValTagConv(SubStr(cLinha,142,05),05,02)		//pMVAST
			a65I[nX][24] += ValTagConv(SubStr(cLinha,147,05),05,02)		//pRedBCST
			a65I[nX][25] += ValTagConv(SubStr(cLinha,152,15),15,02)		//vBCST
			a65I[nX][26] += ValTagConv(SubStr(cLinha,167,05),05,02)		//pICMSST
			a65I[nX][27] += ValTagConv(SubStr(cLinha,172,15),15,02)		//vICMSST
			a65I[nX][28] += ValTagConv(SubStr(cLinha,187,05),05,02)		//pBCOp
			a65I[nX][29] += SubStr(cLinha,192,2)							//UFST
			//⁄ƒƒƒƒƒƒø
			//≥ICMSST≥
			//¿ƒƒƒƒƒƒŸ			
			a65I[nX][30] += SubStr(cLinha,194,1)							//orig
			a65I[nX][31] += SubStr(cLinha,195,2)							//CST
			a65I[nX][32] += ValTagConv(SubStr(cLinha,197,15),15,02)		//vBCSTRet
			a65I[nX][33] += ValTagConv(SubStr(cLinha,212,15),15,02)		//vICMSSTRet
			a65I[nX][34] += ValTagConv(SubStr(cLinha,227,15),15,02)		//vBCSTDest
			a65I[nX][35] += ValTagConv(SubStr(cLinha,242,15),15,02)		//vICMSSTDest
			//⁄ƒƒƒƒƒƒƒƒƒø
			//≥ICMSSN101≥
			//¿ƒƒƒƒƒƒƒƒƒŸ
			a65I[nX][36] += SubStr(cLinha,257,1)							//orig
			a65I[nX][37] += SubStr(cLinha,258,3)							//CSOSN
			a65I[nX][38] += ValTagConv(SubStr(cLinha,261,05),05,02)		//pCredSN
			a65I[nX][39] += ValTagConv(SubStr(cLinha,266,15),15,02)		//vCredICMSSN
			//⁄ƒƒƒƒƒƒƒƒƒø
			//≥ICMSSN102≥
			//¿ƒƒƒƒƒƒƒƒƒŸ
			a65I[nX][40] += SubStr(cLinha,281,1)							//orig
			a65I[nX][41] += SubStr(cLinha,282,3)							//CSOSN
			//⁄ƒƒƒƒƒƒƒƒƒø
			//≥ICMSSN201≥
			//¿ƒƒƒƒƒƒƒƒƒŸ
			a65I[nX][42] += SubStr(cLinha,285,1)							//orig
			a65I[nX][43] += SubStr(cLinha,286,3)							//CSOSN
			a65I[nX][44] += SubStr(cLinha,289,1)							//modBCST
			a65I[nX][45] += ValTagConv(SubStr(cLinha,290,05),05,02)		//pMVAST
			a65I[nX][46] += ValTagConv(SubStr(cLinha,295,05),05,02)		//pRedBCST
			a65I[nX][47] += ValTagConv(SubStr(cLinha,300,15),15,02)		//vBCST
			a65I[nX][48] += ValTagConv(SubStr(cLinha,315,05),05,02)		//pICMSST
			a65I[nX][49] += ValTagConv(SubStr(cLinha,320,15),15,02)		//vICMSST
			a65I[nX][50] += ValTagConv(SubStr(cLinha,235,05),05,02)		//pCredSN
			a65I[nX][51] += ValTagConv(SubStr(cLinha,340,15),15,02)		//vCredICMSSN
			//⁄ƒƒƒƒƒƒƒƒƒø
			//≥ICMSSN202≥
			//¿ƒƒƒƒƒƒƒƒƒŸ
			a65I[nX][52] += SubStr(cLinha,355,1)							//orig
			a65I[nX][53] += SubStr(cLinha,356,3)							//CSOSN
			a65I[nX][54] += SubStr(cLinha,359,1)							//modBCST
			a65I[nX][55] += ValTagConv(SubStr(cLinha,360,05),05,02)		//pMVAST
			a65I[nX][56] += ValTagConv(SubStr(cLinha,365,05),05,02)		//pRedBCST
			a65I[nX][57] += ValTagConv(SubStr(cLinha,370,15),15,02)		//vBCST
			a65I[nX][58] += ValTagConv(SubStr(cLinha,385,05),05,02)		//pICMSST
			a65I[nX][59] += ValTagConv(SubStr(cLinha,390,15),15,02)		//vICMSST
			//⁄ƒƒƒƒƒƒƒƒƒø
			//≥ICMSSN500≥
			//¿ƒƒƒƒƒƒƒƒƒŸ
			a65I[nX][60] += SubStr(cLinha,405,1)							//orig
			a65I[nX][61] += SubStr(cLinha,406,3)							//CSOSN
			a65I[nX][62] += ValTagConv(SubStr(cLinha,409,15),15,02)		//vBCSTRet
			a65I[nX][63] += ValTagConv(SubStr(cLinha,424,15),15,02)		//vICMSSTRet
			//⁄ƒƒƒƒƒƒƒƒƒø
			//≥ICMSSN900≥
			//¿ƒƒƒƒƒƒƒƒƒŸ
			a65I[nX][64] += SubStr(cLinha,439,1)							//orig
			a65I[nX][65] += AllTrim(SubStr(cLinha,440,3))					//CSOSN
			a65I[nX][66] += SubStr(cLinha,443,1)							//modBC
			a65I[nX][67] += ValTagConv(SubStr(cLinha,444,15),15,02)		//vBC
			a65I[nX][68] += ValTagConv(SubStr(cLinha,459,05),05,02)		//pRedBC
			a65I[nX][69] += ValTagConv(SubStr(cLinha,464,05),05,02)		//pICMS
			a65I[nX][70] += ValTagConv(SubStr(cLinha,469,15),15,2)		//vICMS
			a65I[nX][71] += SubStr(cLinha,484,1)							//modBCST
			a65I[nX][72] += ValTagConv(SubStr(cLinha,485,05),05,02)		//pMVAST
			a65I[nX][73] += ValTagConv(SubStr(cLinha,490,05),05,02)		//pRedBCST
			a65I[nX][74] += ValTagConv(SubStr(cLinha,495,15),15,02)		//vBCST
			a65I[nX][75] += ValTagConv(SubStr(cLinha,510,05),05,02)		//pICMSST
			a65I[nX][76] += ValTagConv(SubStr(cLinha,515,15),15,02)		//vICMSST
			a65I[nX][77] += ValTagConv(SubStr(cLinha,530,05),05,02)		//pCredSN
			a65I[nX][78] += ValTagConv(SubStr(cLinha,535,15),15,02)		//vCredICMSSN
		EndIf
		
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a65I)

Static Function leArq66A(cLinha)

Local a66A	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "66A" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "66A" 		
		aadd(a66A,{"","","","","",""})
		a66A[nX][1] += SubStr(cLinha,4,3)									//nItem
		a66A[nX][2] += Alltrim(str(Val(SubStr(cLinha,7,5))))				//clEnq
		a66A[nX][3] += Alltrim(str(Val(SubStr(cLinha,12,14))))			//CNPJProd
		a66A[nX][4] += Alltrim(str(Val(SubStr(cLinha,26,60))))			//cSelo
		a66A[nX][5] += Alltrim(str(Val(SubStr(cLinha,86,12))))			//qSelo
		a66A[nX][6] += Alltrim(str(Val(SubStr(cLinha,98,3))))				//cEnq
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a66A)

Static Function leArq66B(cLinha,cVersao)

Local a66B	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "66B" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "66B" 		
		aadd(a66B,{"","","","","","",""})
		a66B[nX][1] += SubStr(cLinha,4,3)
		a66B[nX][2] += SubStr(cLinha,7,2)									//CST
		a66B[nX][3] += ValTagConv(SubStr(cLinha, 9,15) ,15,2)				//vBC
		a66B[nX][4] += ValTagConv(SubStr(cLinha,24,16) ,16,4)				//qUnid
		a66B[nX][5] += ValTagConv(SubStr(cLinha,40,15) ,15,4)				//vUnid
		a66B[nX][6] += ValTagConv(SubStr(cLinha,55, 5) , 5,2)				//pIPI		-	Para o layout 2.0, este item deve vir antes do qUnid
		a66B[nX][7] += ValTagConv(SubStr(cLinha,60,15) ,15,2)	 			//vIPI
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a66B)

Static Function leArq66C(cLinha)

Local a66C	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "66C" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "66C" 		
		aadd(a66C,{"",""})
		a66C[nX][1] += SubStr(cLinha,4,3)									//nItem
		a66C[nX][2] += SubStr(cLinha,7,2)									//CST
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a66C)

Static Function leArq67A(cLinha)

Local a67A	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "67A" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "67A" 		
		aadd(a67A,{"","","","",""})
		a67A[nX][1] += SubStr(cLinha,4,3)
		a67A[nX][2] += ValTagConv(SubStr(cLinha, 7,15),15,2 )				//vBC
		a67A[nX][3] += ValTagConv(SubStr(cLinha,22,15),15,2 )				//vDespAdu
		a67A[nX][4] += ValTagConv(SubStr(cLinha,37,15),15,2 )				//vII
		a67A[nX][5] += ValTagConv(SubStr(cLinha,52,15),15,2 )				//vIOF
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a67A)

Static Function leArq68A(cLinha)

Local a68A	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "68A" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "68A" 		
		aadd(a68A,{"","","","",""})
		a68A[nX][1] += SubStr(cLinha,4,3)									//nItem
		a68A[nX][2] += SubStr(cLinha,7,2)									//CST
		a68A[nX][3] += ValTagConv(SubStr(cLinha, 9,15),15,2)				//vBC
		a68A[nX][4] += ValTagConv(SubStr(cLinha,24, 5), 5,2)				//pPIS
		a68A[nX][5] += ValTagConv(SubStr(cLinha,29,15),15,2)				//vPIS
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a68A)

Static Function leArq68B(cLinha)

Local a68B	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "68B" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "68B" 		
		aadd(a68B,{"","","","",""})
		a68B[nX][1] += SubStr(cLinha,4,3)									//nItem
		a68B[nX][2] += SubStr(cLinha,7,2)									//CST
		a68B[nX][3] += ValTagConv(SubStr(cLinha, 9,16),16,4)				//qBCProd
		a68B[nX][4] += ValTagConv(SubStr(cLinha,25,15),15,4)				//vAliqProd
		a68B[nX][5] += ValTagConv(SubStr(cLinha,40,15),15,2)				//vPIS
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a68B)

Static Function leArq68C(cLinha)

Local a68C	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "68C" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "68C" 		
		aadd(a68C,{"",""})                                          	
		a68C[nX][1] += SubStr(cLinha,4,3)									//nItem
		a68C[nX][2] += SubStr(cLinha,7,2)						   			//CST
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a68C)
            
Static Function leArq68D(cLinha)

Local a68D	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "68D" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "68D" 		
		aadd(a68D,{"","","","","","",""})
		a68D[nX][1] += SubStr(cLinha,4,3)									//nItem
		a68D[nX][2] += SubStr(cLinha,7,2)									//CST
		a68D[nX][3] += ValTagConv(SubStr(cLinha, 9,15), 15, 2)			//vBC
		a68D[nX][4] += ValTagConv(SubStr(cLinha,24, 5),  5, 2)			//pPIS
		a68D[nX][5] += ValTagConv(SubStr(cLinha,29,16), 16, 4)			//qBCProd
		a68D[nX][6] += ValTagConv(SubStr(cLinha,45,15), 15, 4)			//vAliqProd
		a68D[nX][7] += ValTagConv(SubStr(cLinha,60,15), 15, 2)			//vPIS
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a68D)

Static Function leArq68E(cLinha)

Local a68E	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "68E" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "68E" 		
		aadd(a68D,{"","","","","",""})
		a68E[nX][1] += SubStr(cLinha,4,3)									//nItem
		a68E[nX][2] += ValTagConv(SubStr(cLinha, 7,15), 15,2 )			//vBC		
		a68E[nX][3] += ValTagConv(SubStr(cLinha,22, 5),  5,2 )			//pPIS
		a68E[nX][4] += ValTagConv(SubStr(cLinha,27,16), 16,4 )			//qBCProd
		a68E[nX][5] += ValTagConv(SubStr(cLinha,43,15), 15,4 )			//vAliqProd
		a68E[nX][6] += ValTagConv(SubStr(cLinha,58,15), 15,2 )			//vPIS
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a68E)

Static Function leArq69A(cLinha)

Local a69A	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "69A" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "69A" 		
		aadd(a69A,{"","","","",""})
		a69A[nX][1] += SubStr(cLinha,4,3)									//nItem
		a69A[nX][2] += Alltrim(SubStr(cLinha,7,2))							//CST
		a69A[nX][3] += ValTagConv(SubStr(cLinha, 9,15), 15,2 ) 			//vBC
		a69A[nX][4] += ValTagConv(SubStr(cLinha,24, 5),  5,2 )			//pCOFINS
		a69A[nX][5] += ValTagConv(SubStr(cLinha,29,15), 15,2 )			//vCOFINS
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a69A)

Static Function leArq69B(cLinha)

Local a69B	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "69B" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "69B" 		
		aadd(a69B,{"","","","",""})
		a69B[nX][1] += SubStr(cLinha,4,3)									//nItem
		a69B[nX][2] += Alltrim(SubStr(cLinha,7,2))							//CST
		a69B[nX][3] += ValTagConv(SubStr(cLinha, 9,16),16,4)				//qBCProd
		a69B[nX][4] += ValTagConv(SubStr(cLinha,25,15),15,4)				//vAliqProd
		a69B[nX][5] += ValTagConv(SubStr(cLinha,40,15),15,2)				//vCOFINS
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a69B)

Static Function leArq69C(cLinha)

Local a69C	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "69C" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "69C" 		
		aadd(a69C,{"",""})
		a69C[nX][1] += SubStr(cLinha,4,3)									//nItem
		a69C[nX][2] += Alltrim(SubStr(cLinha,7,2))							//CST
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a69C)
            
Static Function leArq69D(cLinha)

Local a69D	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "69D" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "69D" 		
		aadd(a69D,{"","","","","","",""})
		a69D[nX][1] += SubStr(cLinha,4,3)									//nItem
		a69D[nX][2] += SubStr(cLinha,7,2)									//CST
		a69D[nX][3] += ValTagConv(SubStr(cLinha, 9,15), 15, 2 )			//vBC
		a69D[nX][4] += ValTagConv(SubStr(cLinha,24, 5),  5, 2 )			//pCOFINS
		a69D[nX][5] += ValTagConv(SubStr(cLinha,29,16), 16, 4 )			//qBCProd
		a69D[nX][6] += ValTagConv(SubStr(cLinha,45,15), 15, 4 )			//vAliqProd
		a69D[nX][7] += ValTagConv(SubStr(cLinha,60,15), 15, 2 )			//vCOFINS
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a69D)

Static Function leArq69E(cLinha)

Local a69E	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "69E" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "69E" 		
		aadd(a69D,{"","","","","",""})
		a69E[nX][1] += SubStr(cLinha,4,3)									//nItem
		a69E[nX][2] += ValTagConv(SubStr(cLinha, 7,15), 15, 2 )			//vBC
		a69E[nX][3] += ValTagConv(SubStr(cLinha,22, 5),  5, 2 )			//pCOFINS
		a69E[nX][4] += ValTagConv(SubStr(cLinha,27,16), 16, 4 )			//qBCProd
		a69E[nX][5] += ValTagConv(SubStr(cLinha,43,15), 15, 4 )			//vAliqProd
		a69E[nX][6] += ValTagConv(SubStr(cLinha,58,15), 15, 2 )			//vCOFINS
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a69E)

Static Function leArq70A(cLinha,cVersao)

Local a70A	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "70A" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "70A" 		
		aadd(a70A,{"","","","","","",""})
		a70A[nX][1] += SubStr(cLinha,4,3)									//nItem
		a70A[nX][2] += ValTagConv(SubStr(cLinha, 7,15),15,2)				//vBC
		a70A[nX][3] += ValTagConv(SubStr(cLinha,22, 5), 5,2)				//vAliq
		a70A[nX][4] += ValTagConv(SubStr(cLinha,27,15),15,2)				//vISSQN
		a70A[nX][5] += Alltrim(str(Val(SubStr(cLinha,42,7))))				//cMunFG
		a70A[nX][6] += Alltrim(str(Val(SubStr(cLinha,49,4))))				//cListServ
		If cVersao>="2.00"
			a70A[nX][7] += Alltrim(str(Val(SubStr(cLinha,53,1))))			//cSitTrib		-	Inserido pelo layout 2.0
		EndIf
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a70A)
 

Static Function leArq71A(cLinha,cVersao)

Local a71A	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "71A" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "71A"
		aadd(a71A,{"","","",""})

		a71A[nX][1] += SubStr(cLinha,4,3)									//nItem
		a71A[nX][2] += SubStr(cLinha,7,9)									//cProdANP
		a71A[nX][3] += SubStr(cLinha,16,21)								//CODIF
		a71A[nX][4] += ValTagConv(SubStr(cLinha,37,16),16,4)				//qTemp
		If cVersao>="2.00"
			a71A[nX][5] += SubStr(cLinha,1,2)									//UFCons	-	Inserido pelo layout 2.0
		EndIf
	
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf

Return(a71A)

Static Function leArq72A(cLinha)

Local a72A	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "72A" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "72A"
		aadd(a72A,{"","","",""})

		a72A[nX][1] += SubStr(cLinha,4,3)									//nItem
		a72A[nX][2] += ValTagConv(SubStr(cLinha, 7,16),16,4)				//qBCprod
		a72A[nX][3] += ValTagConv(SubStr(cLinha,23,15),15,4)				//vAliqProd
		a72A[nX][4] += ValTagConv(SubStr(cLinha,38,15),15,2)				//vCIDE

		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf

Return(a72A)
     

Static Function leArq72B(cLinha)

Local a72B	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "72B" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "72B"
		aadd(a72B,{"","","","",""})

		a72B[nX][1] += SubStr(cLinha,4,3)									//nItem
		a72B[nX][2] += ValTagConv(SubStr(cLinha, 7,15),15,2)				//vBCICMS
		a72B[nX][3] += ValTagConv(SubStr(cLinha,22,15),15,2)				//vICMS
		a72B[nX][4] += ValTagConv(SubStr(cLinha,37,15),15,2)				//vBCICMSST
		a72B[nX][5] += ValTagConv(SubStr(cLinha,52,15),15,2)				//vICMSST

		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf

Return(a72B)

Static Function leArq72C(cLinha)

Local a72C	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "72C" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "72C"
		aadd(a72C,{"","",""})

		a72C[nX][1] += SubStr(cLinha,4,3)									//nItem
		a72C[nX][2] += ValTagConv(SubStr(cLinha, 7,15),15,2)				//vBCICMSSTDest
		a72C[nX][3] += ValTagConv(SubStr(cLinha,22,15),15,2)				//vICMSSTDest

		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf

Return(a72C)   


Static Function leArq72D(cLinha)

Local a72D	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "72D" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "72D"
		aadd(a72D,{"","","",""})

		a72D[nX][1] += SubStr(cLinha,4,3)									//nItem
		a72D[nX][2] += ValTagConv(SubStr(cLinha, 7,15),15,2)				//vBCICMSSTCons
		a72D[nX][3] += ValTagConv(SubStr(cLinha,22,15),15,2)				//vICMSSTCons
		a72D[nX][4] += SubStr(cLinha,37,2)									//UFcons

		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf

Return(a72D) 	   

Static Function leArq80A(cLinha)
Local a80A	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "80A" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "80A"
		a80A	:=	{"",""}
		
		a80A[1] += SubStr(cLinha, 09,20)								//xCampo
		a80A[2] += SubStr(cLinha, 29,60)								//xTexto

		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf

Return(a80A)


Static Function leArq81A(cLinha)
Local a81A	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "81A" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "81A"
		a81A	:=	{"",""}
		
		a81A[1] += SubStr(cLinha, 09,20)								//xCampo
		a81A[2] += SubStr(cLinha, 29,60)								//xTexto

		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf

Return(a81A)


Static Function leArq82A(cLinha)
Local a82A	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "82A" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "82A"
		a82A	:=	{"",""}
		
		a82A[1] += SubStr(cLinha, 09,60)								//nProc
		a82A[2] += SubStr(cLinha, 69,01)								//indProc

		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf

Return(a82A)


Static Function leArq83A(cLinha)

Local a83A	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "83A" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "83A"
		aadd(a83A,{"","","","","","","","","","","",""})

		a83A[nX][01] += SubStr(cLinha,04,09)								//safra
		a83A[nX][02] += SubStr(cLinha,13,06)								//ref
		a83A[nX][03] += SubStr(cLinha,19,02)								//dia
		a83A[nX][04] += ValTagConv(SubStr(cLinha,021,11),11,10)			//qtde
		a83A[nX][05] += ValTagConv(SubStr(cLinha,032,11),11,10)			//qTotMes
		a83A[nX][06] += ValTagConv(SubStr(cLinha,043,11),11,10)			//qTotAnt
		a83A[nX][07] += ValTagConv(SubStr(cLinha,054,11),11,10)			//qTotGer
		a83A[nX][08] += SubStr(cLinha,65,60)								//xDed
		a83A[nX][09] += ValTagConv(SubStr(cLinha,125,15),15,02)			//vDed
		a83A[nX][10] += ValTagConv(SubStr(cLinha,140,15),15,02)			//vFor
		a83A[nX][11] += ValTagConv(SubStr(cLinha,155,15),15,02)			//vTotDed
		a83A[nX][12] += ValTagConv(SubStr(cLinha,170,15),15,02)			//vLiqFor
		
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf

Return(a83A)


Static Function leArq01A(cLinha)

Local a01A	:= {}
Local nX	:= 1

If SubStr(cLinha,1,3) $ "01A" 
	While (!FT_FEof()) .And. SubStr(cLinha,1,3) $ "01A" 		
		aadd(a01A,{"","","","","","","","","","","","","",""})
		a01A[nX][1] += SubStr(cLinha,18,9) // 1 numero documento inicial
		a01A[nX][2] += SubStr(cLinha,27,3) // 2 Serie
		a01A[nX][3] += SubStr(cLinha,30,2) // 3 UF Origem
		a01A[nX][4] += SubStr(cLinha,32,8) // 4 Data de emissao NFe
		a01A[nX][5] += SubStr(cLinha,40,1) // 5 Tipo de documento
		a01A[nX][6] += SubStr(cLinha,41,1) // 6 imprimir DANFE
		a01A[nX][7] += SubStr(cLinha,42,14) //7 CNPJ Emitente
		a01A[nX][8] += SubStr(cLinha,56,14) //8 CNPJ / CPF Destinatario
		a01A[nX][9] += SubStr(cLinha,70,1)  //9 Orientacao do Papel
		a01A[nX][10] += SubStr(cLinha,71,2) //10 Ano Documento a ser inutilizado
		a01A[nX][11] += SubStr(cLinha,73,9) //11 Numero Final da NFe
		a01A[nX][12] += SubStr(cLinha,82,1) //12 Tipo de ambiente
		a01A[nX][13] += SubStr(cLinha,83,2) //13 Modelo do documento
		a01A[nX][14] += SubStr(cLinha,85,4) //14 Versao vigente da SEFAZ
		FT_FSkip()
		cLinha := FT_FREADLN()				
		nX += 1
	EndDo
EndIf
Return(a01A) 



Static Function leArq51(cLinha,cStrB20)

Local cNfRef  := ""
Local cNfRefA := ""
Local cNfRefB := ""
 


If SubStr(cLinha,1,3) $ "51A"
	Do While SubStr(cLinha,1,3) == "51A"
		cNfRefA += '<refNF>' 
		cNfRefA += CharTagConv('<cUF>'  ,SubStr(cLinha, 9, 2) ,.T.)
		cNfRefA += CharTagConv('<AAMM>' ,SubStr(cLinha,11, 4) ,.T.)
		cNfRefA += CharTagConv('<CNPJ>' ,SubStr(cLinha,15,14) ,.T.)
		cNfRefA += CharTagConv('<mod>'  ,SubStr(cLinha,29, 2) ,.T.)
		cNfRefA += '<serie>'+ Iif ( Val(SubStr(cLinha,31,3)) > 0 , AllTrim(Str(Val(SubStr(cLinha,31,3)))),'0' )+ '</serie>'
		cNfRefA += CharTagConv('<nNF>',AllTrim(Str(Val(SubStr(cLinha,34,9)))),.T.)
		cNfRefA += '</refNF>' 
		FT_FSkip()
		cLinha := FT_FREADLN()				 
	EndDo
EndIf

If SubStr(cLinha,1,3) $ "51B"
	Do While SubStr(cLinha,1,3) == "51B"
		cNfRefB += CharTagConv('<refNFe>',SubStr(cLinha,9,44),.T.)
		FT_FSkip()
		cLinha := FT_FREADLN()				 
	EndDo
EndIf			

cNfRef += '<NFref>'
cNfRef += cNfRefB
cNfRef += cNfRefA
cNfRef += cStrB20
cNfRef += '</NFref>'


Return(cNfRef)
                

Static Function ValTagConv(cConteudo, nMaxTam, nDecimal)
Local cRetorno  := ""
Default cConteudo := "000000000000000"
Default nMaxTam := 15
Default nDecimal:= 2 

If cConteudo $ '.'
	cRetorno  := cConteudo
Else
	cDecimal := Right(cConteudo,nDecimal) 
	cInteiro := Str(Val(Substr(cConteudo,1,Len(cConteudo)-nDecimal)))
	cInteiro := Iif(Empty(cInteiro),'0',cInteiro)
	cDecimal := Iif(Empty(cDecimal),Replicate('0',nDecimal),cDecimal)
	cRetorno := cInteiro+"."+cDecimal
	cRetorno := AllTrim(Right(cRetorno,nMaxTam+1))
EndIf

Return(cRetorno)


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥CharTagConv≥ Autor ≥Roberto Souza         ≥ Data ≥22.08.2009≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥Funcao Gera estrutura da tag de acordo com a obrigatoriedade≥±±
±±≥          ≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Conversao TXT - XML                                        ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function CharTagConv(cTag,cConteudo,lObrigat)
Local cRetorno := ""
Default lObrigat := .F.

If Empty(AllTrim(cConteudo)) 
	If lObrigat
		cRetorno := cTag+SubStr(cTag,1,1)+"/"+SubStr(cTag,2)
    Else
		cRetorno := ""
    EndIf
Else
	cRetorno := cTag+AllTrim(cConteudo)+SubStr(cTag,1,1)+"/"+SubStr(cTag,2)
EndIf

Return(cRetorno)    



/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥DelNOTags  ≥ Autor ≥Roberto Souza         ≥ Data ≥22.08.2009≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥Funcao Gera exclui estrutura de tags geradas e que nao sao  ≥±±
±±≥          ≥obrigatorias e/ou nao precisam ser enviadas.                ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Conversao TXT - XML                                        ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/

Static Function DelNOTags(cString)
cString := StrTran(cString,"<infAdic><infAdFisco></infAdFisco><infCpl></infCpl></infAdic>","")
cString := StrTran(cString,"<infAdic><infAdFisco></infAdFisco></infAdic>","")
cString := StrTran(cString,"<infAdic><infCpl></infCpl></infAdic>","")
cString := StrTran(cString,"<infCpl></infCpl>","")
Return