#INCLUDE "sm4c080.ch"
#Include "Protheus.ch"
#Define CRLF chr(13)+chr(10)
Function U_SMEXPTXT()
	SMEXPTXT()
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ SMEXPTXT ณ Autor ณ Alexandre Silva       ณ Data ณ 17.08.2007 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao que exporta dados da versao Small para um arquivo txt ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SmallERP                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function SMExpTXT()
	local cSeparador:= ";"
	local cDirAtu	:= SPACE(254)
	local cCmbOpt	:= "1"
	local aIteCmb 	:= {STR0001,STR0002,STR0003,STR0004} //"1=Escolha uma op็ao"###"2=Documento de entrada"###"3=Documenta de saํda"###"4=Tabelas"
	local bDuplCli	:= nil
	local oOk 		:= LoadBitmap(GetResources(),'lbtik')
	local oNo 		:= LoadBitmap(GetResources(),'lbno')
	local oCmbOption:= nil
	local oLblSep	:= nil
	local oDataDe	:= nil
	local oDataAte	:= nil
	local dDataDe	:= date()
	local dDataAte	:= date()
	local aArea		:= getArea()
	private oDlg 	:= nil
	
	DEFINE MSDIALOG oDlg FROM 102,98  TO 355,584 TITLE STR0018 PIXEL  //"SmallERP" //"Exporta็ใo de dados"
		oCmbOption			:=	TComboBox():New(5,5,{|u|if(PCount()>0,cCmbOpt:=u,cCmbOpt)},aIteCmb,170,10,oDlg,,,,,,.T.,,,,,,,,,)
		oCmbOption:cName	:= 	"CMB_TABLE"
		oCmbOption:bChange 	:=	{||onCmbOptionChange(oDlg,cCmbOpt)}

  		oLblSep 		:=	TSay():New(5,190,{||STR0005},oDlg,,,,,,.t.,,,30,10) //"Separador:"
		oGetSep			:=	TGet():New(5,225, bSETGET(cSeparador),oDlg,10,10,,/*"<{ValidFunc}>"*/,,,,,,.t.,,,/*<{uWhen}>*/)
		oGetSep:cName	:= "GET_SEPARADOR"

		//Tabela
        oBroTable 		:= TCBrowse():New(20,5,235,50,,,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
		oBroTable:cName	:= "BRO_TABLES"
		oBroTable:SetArray({{.f.,"","",""}})
		oBroTable:AddColumn(TCColumn():New(""		,{||if(oBroTable:aArray[oBroTable:nAt,01],oOK,oNo)},,,,,50,.t.,.F.,,,,,))//"Campo"
		oBroTable:AddColumn(TCColumn():New(STR0006,{||oBroTable:aArray[oBroTable:nAt,02]},,,,,50,.F.,.F.,,,,,))//"Itens para exportacao" //"Itens para exporta็ใo"
		oBroTable:bLDblClick :=  {|| oBroTable:aArray[oBroTable:nAt][1] := ! oBroTable:aArray[oBroTable:nAt][1],oBroTable:DrawSelect()}

		IF !SmIsHtml()
			oLblDir			:= TSay():New(75,05,{||STR0007},oDlg,,,,,,.t.,,,30,10) //"Local: "
		
			oGetDir			:= TGet():New(75,35,bSetGet(cDirAtu),oDlg,180,10,,/*"<{ValidFunc}>"*/,,,,,,.t.,,,/*<{uWhen}>*/)
			oGetDir:cName	:= "GET_DIRETORIO"
			
			oBtnDir 		:=  TButton():New(75,220,"...",oDlg,{||cDirAtu := cGetDir()}/*<{uAction}>*/,20,12,,,,.t.,,,, /*<{WhenFunc}>*/,/*<{uValid}>*/)
		EnDif

		oLblDateDe 		:=  TSay():New(90,5,{||STR0008},oDlg,,,,,,.t.,,,40,10) //"Data de:"
		oLblDateDe:cName:= "LBL_DATADE"
		oLblDateDe:lVisible := .f.		
		
		oGetDataDe		:=	TGet():New(90,35, bSETGET(dDataDe),oDlg,40,10,,/*"<{ValidFunc}>"*/,,,,,,.t.,,, /*<{uWhen}>*/)
		oGetDataDe:cName:= "GET_DATADE"
		oGetDataDe:lVisible := .f.

		oLblDtAte		:=  TSay():New(90,80,{||STR0009},oDlg,,,,,,.t.,,,40,10) //"Data at้:"
		oLblDtAte:cName	:= 	"LBL_DATAATE"
		oLblDtAte:lVisible:= .f.				

	   	oGetDataAt		:=	TGet():New(90,110, bSETGET(dDataAte),oDlg,40,10,,/*"<{ValidFunc}>"*/,,,,,,.t.,,,/*<{uWhen}>*/)
		oGetDataAt:cName:= "GET_DATAATE"
		oGetDataAt:lVisible:= .f.

		//Botoes
		TBtnBmp2():New(220,415,30,30,"OK",,, ,{|Self| Processa({||ExpTabTxt(oDlg)}) },oDlg,,/*{uWhen}*/)
		TBtnBmp2():New(220,450,30,30,"CANCEL",,, ,{|Self|oDlg:End()},oDlg,,/*{uWhen}*/)		

	ACTIVATE MSDIALOG oDlg CENTERED

	RestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณcGetDir   บAuthor ณAlexandre Silva     บ Date ณ  17/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Adiciona as tabelas do sistema na combo para selecao       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpC = Nome do local selecionado                            ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑบUse       ณ First                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function cGetDir()
	local cDirAtu := cGetFile("",STR0010,0,"",.T.,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY) 	 //"Seleciona o local para grava็ใo"
return cDirAtu	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ ExpTabTxt ณ Autor ณ Alexandre Silva      ณ Data ณ 21.08.2007 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao de exportacao das tabelas do first para TXT.          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SmallERP                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function ExpTabTxt(oDlg)
	local oBroTable := oGetObjByName(oDlg,"BRO_TABLES")
	local cDirAtu	:= "\system\tmptransf\"
	local cDirDest  := IIF(SmIsHtml(), "c:\", alltrim(getObjValue(oGetObjByName(oDlg,"GET_DIRETORIO"))))
	local aTblSel	:= oBroTable:aArray
	local nX 		:= 0	
	local cOpcSele	:= getObjValue(oGetObjByName(oDlg,"CMB_TABLE"))
	local cEndMsg	:= STR0011  //"Lista dos arquivos crํados: "
	local cFileName := "" 	
	local lRet      := .T.
	Local cTxtCabNa := ""
	Local cTxtIteNa := ""
	Local nHdlCab	
	Local nHdlIte	
	Local lCop1		:= .F.
	Local lCop2		:= .F.
	Local oLogger   := Logger():new("Exportar Dados")
	
	//Correcao da barra de endere็o.
	if ! (right(alltrim(cDirDest),1) == "\")  
		cDirDest := "\"
	endif
	
	If !SmIsHtml() 
		lRet := chkDir(cDirDest)
	EndIf 
	if lRet .and. lValData()
		procRegua(Len(aTblSel))
		for nX := 1 to len(aTblSel)
			incProc()
			if aTblSel[nX][1]
				cFileName := cDirAtu + cClearChars(alltrim(aTblSel[nX][2])) + ".txt" 
				if nX != 1
					cEndMsg += " ,"
				endif
				cEndMsg +=  cClearChars(alltrim(aTblSel[nX][2]))+".txt" 
		        if cOpcSele == "4"		        	
			        expTabFile(cFileName,aTblSel[nX][3], @nHdlCab)			        
			        fClose(nHdlCab)
					If SmMoveFile(cFileName, cDirDest+JustFName(cFileName))
						oLogger:put("Arquivos gerados com sucesso:", HtmlFName(cDirDest+JustFName(cFileName))) //gera็ใo de log para as tabelas exportadas
					Else
						oLogger:put("Arquivos que nใo puderam ser gerados.", HtmlFName(cDirDest+JustFName(cFileName))) 
					EndIf
					
		        elseif cOpcSele == "2" .or. cOpcSele == "3"
					expCabItens(cDirAtu, aTblSel, @cTxtCabNa, @cTxtIteNa, @nHdlCab, @nHdlIte)					
					exit
		        endif
			endif
		next nX				
	
		oDlg:End()	
					
	endif	
	
	If cOpcSele == "2" .or. cOpcSele == "3"
		fClose(nHdlCab)
		fClose(nHdlIte)
	
		lCop1 := SmMoveFile(cTxtCabNa, cDirDest+JustFName(cTxtCabNa)) //move arquivo do servidor para pasta local
		lCop2 := SmMoveFile(cTxtIteNa, cDirDest+JustFName(cTxtIteNa))
				
		If lCop1
			IIf(SmIsHtml(), MsgInfo (STR0021), MsgInfo(STR0012 + cDirDest +".")) //"Arquivos de cabe็alho gerado com sucesso"##"Arquivos foram gerados com sucesso na pasta: "		
		EndIf
		
		If lCop2
			IIf(SmIsHtml(), MsgInfo (STR0022), MsgInfo(STR0012 + cDirDest +".")) //"Arquivos de itens gerado com sucesso"##"Arquivos foram gerados com sucesso na pasta: "		
		EndIf		
				
	Else
		oLogger:Show() //apresenta o log
	EndIf		
	
Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณexpCabItenบAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a exportacao das tabelas dos documentos de entrada e    บฑฑ
ฑฑบ          ณsaida.                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpC1:Endereco onde sera gravado o arquivo texto.           ณฑฑ
ฑฑณ          ณExpA1:[1]Indica se devo gravar o item.                      ณฑฑ
ฑฑณ          ณ     :[2]Descricao do item                                  ณฑฑ
ฑฑณ          ณ     :[3]Nome da tabela associada.                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpL=.T. Se gravar.                                         ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function expCabItens(cDirAtu,aTables,cTxtCabNa,cTxtIteNa,nHdlCab,nHdlIte)
	local dDataDe	:= getObjValue(oGetObjByName(oDlg,"GET_DATADE"))
	local dDataAte	:= getObjValue(oGetObjByName(oDlg,"GET_DATAATE"))
	local cTabCab	:= aTables[1][3]
	local cTabItem	:= aTables[2][3]
	local cFldKeyCab:= cTabCab+"->"+right(cTabCab,2)
	local cFldKeyIte:= cTabItem+"->"+right(cTabItem,2)	
	local cCabKey	:= cFldKeyCab+"_DOC+"+cFldKeyCab+"_SERIE+"+cFldKeyCab+"_PESSOA"
	local cFldData	:= cFldKeyCab+"_EMISSAO"		
	local cIteKey	:= cFldKeyIte+"_DOC+"+cFldKeyIte+"_SERIE+"+cFldKeyIte+"_PESSOA"//+D1_TIPO+D1_ITEM
	local cTxtCabNa	:= cDirAtu+"DOCSAI_CR_"+dToS(dDataDe)+"-"+dToS(dDataAte)+".txt"
	local cTxtIteNa	:= cDirAtu+"DOCSAI_D_"+dToS(dDataDe)+"-"+dToS(dDataAte)+".txt"
	local cSeparador:= getObjValue(oGetObjByName(oDlg,"GET_SEPARADOR"))			
	local aCabStru	:= &(cTabCab)->(dbStruct())
	local aIteStru	:= &(cTabItem)->(dbStruct())
	local aCabArea	:= {}
	local nTmpPos	:= 0	
	local nHdlCab	:= 0
	local nHdlIte	:= 0

	Default cTxtCabNa	:= cDirAtu+"DOCSAI_CR_"+dToS(dDataDe)+"-"+dToS(dDataAte)+".txt"
	Default cTxtIteNa	:= cDirAtu+"DOCSAI_D_"+dToS(dDataDe)+"-"+dToS(dDataAte)+".txt"
	if aTables[1][3] == "SF1"
		cTxtCabNa	:= cDirAtu+"DOCENT_CR_"+dToS(dDataDe)+"-"+dToS(dDataAte)+".txt"
		cTxtIteNa	:= cDirAtu+"DOCENT_D_"+dToS(dDataDe)+"-"+dToS(dDataAte)+".txt"
	endif

	//Criando os arquivos	
	if aTables[1][1]
		nHdlCab	:= creatTxtFile(cTxtCabNa,cTabCab)
	endif		

	if aTables[2][1]
		nHdlIte	:= creatTxtFile(cTxtIteNa,cTabItem)
	endif		
	
	dbSelectArea(cTabCab)  
	dbSetOrder(5)
	dbSeek(xFilial(cTabCab)+dToS(dDataDe),.t.)
	
	do while !eof() .and. (&(cFldData) <= dDataAte .And. xFilial(cTabCab) == &(cFldKeyCab+"_FILIAL")  )
		aCabArea:= getArea(cTabCab)
		if nHdlCab > 0
			writeTxtLine(nHdlCab,cSeparador)
		endif
		
		dbSelectArea(cTabItem)
		dbSetOrder(1)		
		if dbSeek(xFilial(cTabItem)+&(cCabKey))        
			do while ! eof() .and. &(cCabKey) == &(cIteKey) .And. xFilial(cTabCab) == &(Right(cTabItem,2)+"_FILIAL")
        		if nHdlIte > 0
        			writeTxtLine(nHdlIte,cSeparador)
				endif        			
				skip()
			enddo
		endif
		restArea(aCabArea)
		skip()
	enddo
		
return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณexpTabFileบAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a exportacao das tabelas do sistema.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpC1:Endereco do arquivo texto.                            ณฑฑ
ฑฑณ          ณExpC2:Nome da tabela para exportacao                        ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpL=.T. Se gravar.                                         ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function expTabFile(cFileName, cTable, nHdl)
	local nField 	:= 1
    local nTotFld	:=	0	
	local cTmpLine	:= ""
	local cFldValue	:= ""
	local cSeparador:= getObjValue(oGetObjByName(oDlg,"GET_SEPARADOR"))		
	
	//Cria o arquivo texto e imprime o cabecalho.	
	nHdl := creatTxtFile(cFileName,cTable)	
	dbSelectArea(cTable) 
	dbGoTop()    
    nTotFld	:=	fCount()
	
	if nHdl != -1
	    //Gravando o valor dos campos
	    do while ! eof()
			writeTxtLine(nHdl,cSeparador)
			skip
		endDo
		fClose(nHdl)
	endif
	
return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณcreatTxtFiบAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria o arquivo texto e grava a 1 linha do cabecalho.        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpC1:Nome do arquivo para criacao                          ณฑฑ
ฑฑณ          ณExpC2:Nome da tabela para gravacao da 1 linha.              ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpN= Apontador para o arquivo.                             ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function creatTxtFile(cFileName,cTable)
	local nHdl 		:= 0
   	local aTblStru	:= {}
	local nTotFld	:= 0
	local nField	:= 0
	local cFldName:= ""
	local cTmpLine	:= ""
	local cSeparador:= getObjValue(oGetObjByName(oDlg,"GET_SEPARADOR"))		

	if File(cFileName)
    	fErase(cFileName)
	endif
	
	nHdl := FCreate(cFileName,0)
    if nHdl != -1
		dbSelectArea(cTable) 
		aTblStru := dbStruct()
	    nTotFld	:=	len(aTblStru)
	    for nField := 1 to nTotFld
			cFldName := aTblStru[nField][1]	
			if nField+1 <= nTotFld
				cFldName += cSeparador 
			endif
			cTmpLine += cFldName
	    next nField
		cTmpLine+=CRLF
		FWrite(nHdl,cTmpLine,len(cTmpLine))			        
	endif		

return nHdl	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณwriteTxtLiบAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava uma linha no arquivo texto.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpN1:Endereco do arquivo texto.                            ณฑฑ
ฑฑณ          ณExpC1:Separador do rquivo texto.                            ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpL=.T. Se gravar.                                         ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function writeTxtLine(nHdl, cSeparador)
	local nField  	:= 1
	local cTmpLine	:= ""
	local nTotFld	:= fCount()
	
	for nField := 1 to nTotFld
	    cFldValue := alltrim(cToStr(FieldGet(nField)))
		if nField+1 <= nTotFld
			cFldValue += cSeparador 
		endif
		cTmpLine += cFldValue
	next nField
	
	cTmpLine+=CRLF
	FWrite(nHdl,cTmpLine,len(cTmpLine))	  

return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณlExisteDirบAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o nome de um diretorio e valido.                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpC1: Nome do diretorio.                                   ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpL=.T. Se o diretorio existir.                            ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function chkDir(cDirAtu)
	local lDirOk 	:= .t.
	local cMsg		:= ""
	local cSolution	:= STR0013 //"Verifique o caminho informado."
	
	if Empty(cDirAtu)
		cMsg 		:= STR0014 //"Caminho invแlido."
		lDirOk		:= .F.
	else
        if ! lExisteDir(cDirAtu)
			cMsg 	:= STR0015	 //"O Caminho nใo existe."
			lDirOk	:= .F.
		endif
	EndIf

	if ! lDirOk  
		Help(2,"DIRERRO",cMsg,cSolution)	
	endif

Return lDirOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณonCmbOptioบAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecucao do metodo change da combo.         				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpO1: Janela que cont้m a combo                            ณฑฑ
ฑฑณ          ณExpC1: Valor da combo.                                      ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpL= .T. execucao sem erro.   							  ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function onCmbOptionChange(oDlg,cOpc)
	local oBroTable := oGetObjByName(oDlg,"BRO_TABLES")
	local aTables  	:= {}
	local aValores	:= {}
	local aSisTab 	:= {}
	local nTab		:= 	0
	local nPosFound	:=	0
	local lVisivel	:= .t.

	if cOpc == "1"
	
	elseif cOpc == "2"//Doc. Entrada
		aadd(aValores,{.t.,STR0016	,"SF1"})	                                              //"Cabe็alho\Rosap้"
		aadd(aValores,{.t.,STR0017	,"SD1"})	 //"Itens"
	elseif cOpc == "3"//Doc. Saํda
		aadd(aValores,{.t.,STR0016	,"SF2"})	 //"Cabe็alho\Rosap้"
		aadd(aValores,{.t.,STR0017	,"SD2"})	 //"Itens"
	elseif cOpc == "4"//Tabelas
		aTables	:= {"SA1","SA2","SA6","SED","SEB","SM2","SA7","SA9","ST3","SAH","SAG","SBM","SB1","SE6","SF4","SFF","SF3","SB2","CT2"}
		aSisTab := SmallDic()
	    for nTab := 1 to len(aTables)
			nPosFound := ascan(aSisTab,{|x| alltrim(x[1]) ==  alltrim(aTables[nTab])})		
			if nPosFound > 0
				aadd(aValores,{.f.,aSisTab[nPosFound,2],aTables[nTab],aSisTab[nPosFound,1]})
			endif
	    next nTab
		lVisivel := .f.
	else
		aValores := {{.f.,""}}		    
		lVisivel := .f.		
	endif
	
	//Setando os campos de data como visiveis ou invisiveis.
	oGetObjByName(oDlg,"LBL_DATADE"):lVisible 	:= lVisivel
	oGetObjByName(oDlg,"GET_DATADE"):lVisible 	:= lVisivel
	oGetObjByName(oDlg,"LBL_DATAATE"):lVisible 	:= lVisivel
	oGetObjByName(oDlg,"GET_DATAATE"):lVisible 	:= lVisivel
    
	oBroTable:aArray := aValores   
	oBroTable:Refresh()

return .t.

/*/ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณoGetObjByNณ Autor ณ Alexandre Silva       ณ Data ณ30.07.2006 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณRetorna o nome de um objeto recebendo com parametro o nome   ณฑฑ
ฑฑณ          ณda tela que ele esta contido e seu nome.                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณExpO1: Tela com os objetos                                   ณฑฑ
ฑฑณ          ณExpC2: Nome do objeto                                        ณฑฑ
ฑฑณ          ณ                                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณNenhum                                                       ณฑฑ
ฑฑณ          ณ                                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Generico                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function oGetObjByName(oDlg,cObjName)
Local oTempObj	:=	nil
Local nObjPos	:=	ascan(oDlg:aControls, {|x| if(valtype(x)=="U",0,upper(x:cName) == alltrim(cObjName))})

if nObjPos > 0
	oTempObj := oDlg:aControls[nObjPos]
endif

return oTempObj

/*/ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณgetObjValu| Autor ณ Alexandre Silva       ณ Data ณ21.08.2007 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณRetorna o valor de um objeto.recebendo com parametro o nome  ณฑฑ
ฑฑณ          ณda tela que ele esta contido e seu nome.                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณExpO1: Objeto que conteo o valor.      				       ณฑฑ
ฑฑณ          ณ                                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณExpO1=Valor de retorno do objeto                             ณฑฑ
ฑฑณ          ณ                                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Generico                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function getObjValue(oObjeto)
	local xRetorno := nil
	
	if valtype(oObjeto) == "O"
		xRetorno :=	Eval(oObjeto:bSetGet)
	endif
	
return xRetorno


/*/ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณcToStr    | Autor ณ Alexandre Silva       ณ Data ณ21.08.2007 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณConverte um valor de qualquer tipo em String.				   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณExpX1 - Qualquer valor que queira se converter em String.    ณฑฑ
ฑฑณ          ณ                                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณExpC=String resultante da conversใo.                         ณฑฑ
ฑฑณ          ณ                                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Generico                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function cToStr(xValue)
	local cRet := ""
	local cValType := valType(xValue)
	
	do case
		case cValType == "C" .or. cValType == "M"
			cRet := xValue
			
			//Verifica se houve quebra de linha no campo memo
			If AT(chr(13)+chr(10),cRet) > 0
	        cRet := STRTRAN(cRet, chr(13)+chr(10),' ')
	    	Endif			
			
		case cValType == "N"
			cRet := allTrim(str(xValue))
		case cValType == "D"
			cRet := dtoc(xValue)
		case cValType == "L"
			cRet := if(xValue, "T", "F" )
	endcase
return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณlExisteDirบAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica a existencia de um diretorio                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpC1: Nome do diretorio.                                   ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpL=.T. Se o diretorio existir.                            ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function lExisteDir(cDirName)
	local cLastChar	:= right(alltrim(cDirName),1)
	local aDirs 	:= {}
	local lExist	:= .f.
	local cFolder	:= alltrim(cDirName)
	
	if cLastChar == "\" 
		cFolder  := left(cDirName, len(cDirName)-1)
	endif
	
	aDirs := Directory(cFolder,"D")
	if len(aDirs) > 0
		lExist := .t.
	endif

return lExist   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณlValData  บAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica a data digitada ้ valida.                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณ                                                            ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpL=.T. Se a data for valida.                              ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function lValData()
	local lDtValida := .t.
	local dDataDe	:= getObjValue(oGetObjByName(oDlg,"GET_DATADE"))
	local dDataAte	:= getObjValue(oGetObjByName(oDlg,"GET_DATAATE"))
	local cOpcSele	:= getObjValue(oGetObjByName(oDlg,"CMB_TABLE"))
	
	if ! (cOpcSele == "4") .and. dDataAte < dDataDe
		lDtValida := .f.
		Help(2,"",STR0019,STR0020) //"A data final precisa ser maior ou igual a data inicial."###"Por favor, corrija as datas digitas."
	endif

return lDtValida

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณcClearCharบAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetira os caracteres especiais de uma string				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpC1: Texto para ser limpo.                                ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpC= Texto limpo 										  ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function cClearChars(cTexto)
	local cNewTexto := StrTran(cTexto, "/", "")
	cNewTexto := StrTran(cNewTexto, "\", "")
	cNewTexto := StrTran(cNewTexto, "็", "")
	cNewTexto := StrTran(cNewTexto, "ใ", "")
	cNewTexto := StrTran(cNewTexto, "๕", "")
	cNewTexto := StrTran(cNewTexto, ".", "")
	cNewTexto := StrTran(cNewTexto, "้", "")
	cNewTexto := StrTran(cNewTexto, " ", "")
	cNewTexto := StrTran(cNewTexto, "+", "")
	cNewTexto := StrTran(cNewTexto, "-", "")
	cNewTexto := StrTran(cNewTexto, "*", "")
	cNewTexto := StrTran(cNewTexto, "?", "")
	cNewTexto := StrTran(cNewTexto, ":", "")
	cNewTexto := StrTran(cNewTexto, "(", "")
	cNewTexto := StrTran(cNewTexto, ")", "")
	cNewTexto := StrTran(cNewTexto, "{", "")
	cNewTexto := StrTran(cNewTexto, "}", "")
	cNewTexto := StrTran(cNewTexto, "[", "")
	cNewTexto := StrTran(cNewTexto, "]", "")
	cNewTexto := StrTran(cNewTexto, "@", "")
	cNewTexto := StrTran(cNewTexto, "#", "")
	cNewTexto := StrTran(cNewTexto, "$", "")
	cNewTexto := StrTran(cNewTexto, "%", "")
	cNewTexto := StrTran(cNewTexto, "จ", "")
	cNewTexto := StrTran(cNewTexto, "ง", "")
	cNewTexto := StrTran(cNewTexto, "=", "")
	cNewTexto := StrTran(cNewTexto, "!", "")
	cNewTexto := StrTran(cNewTexto, ",", "")
	cNewTexto := StrTran(cNewTexto, ";", "")
	cNewTexto := StrTran(cNewTexto, "<", "")
	cNewTexto := StrTran(cNewTexto, ">", "")
	cNewTexto := StrTran(cNewTexto, "ฐ", "")
	cNewTexto := StrTran(cNewTexto, "บ", "")
	cNewTexto := StrTran(cNewTexto, "ช", "")

return cNewTexto