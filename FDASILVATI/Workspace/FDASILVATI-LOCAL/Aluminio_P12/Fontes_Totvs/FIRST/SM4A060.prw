#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SM4A060.CH"
#INCLUDE "SDIC.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM4A060
Exportação de arquivo texto para Série 3"
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM4A060()
Local aPerg     := {}
Local aArrayDir := M4A060List()
Local aButtons  := {}
Local cPerg     := "M4A060"
Local oBrw
Local oBtn
Local oOk       := LoadBitmap( GetResources(), "LBOK")
Local oNo       := LoadBitmap( GetResources(), "LBNO")
Local nX	    := 0
Local nDesTodos := 1 //Desmarca a seleção de todos os arquivos
Local nDesPosici:= 2 //Desmarca a seleção do arquivo posicionado
Local nOpca     := 0
Local oDlg  
   
If Len(aArrayDir) > 0 
	Aadd(aPerg,{cPerg,"01","Diretório ?","Diretório ?","Diretório ?","mv_ch1","C",40,0,0, "G"," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})//"Diretório ?"
	
	CreateSX1(aPerg)
	
	If Pergunte(cPerg,.T.)
		DEFINE MSDIALOG oDlg FROM 10,10  TO 250,490 TITLE STR0001 PIXEL //Exportação para Série 3

		@ 1,1 LISTBOX oBrw Fields HEADER "",STR0002 SIZE 230,100 ON DBLCLICK (InvSelecao(aArrayDir,oBrw:nAt,oBrw,nDesPosici) ) 
				oBrw:SetArray( aArrayDir )
				oBrw:bLine := { || {If(aArrayDir[ oBrw:nAT,1 ],oOk,oNo), aArrayDir[ oBrw:nAT,2]} }
		
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,;
					{||nOpca:=1,If(GrvTxt(aArrayDir),oDlg:End(),nOpca := 0)},;
					{||nOpca:=2,oDlg:End()},,) ;
					VALID nOpca != 0 CENTERED
						
	EndIf
Else 
	HELP(2,"",STR0003,STR0004)//"Não existe Layout para ser exportados","Configure o layout de exportação para Série 3"
EndIf
 	 	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M4A060List
Carrega o array com o nome do arquivo
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4A060List ()
Local oModel     := FwLoadModel("SM4A050")
Local aDir       := {}
Local aRet       := {}
Local nI         := 0
Local nHandle1   := 0
Local cDirLay    := "\cfg_exps3\"
Local cBuffer    := ""
Local nTamArq    := 0

aDir :=  Directory(cDirLay+"*.XML*","D")

For nI := 1 To Len(aDir)
	nHandle1 := FOpen(cDirLay+aDir[nI][1],64)
	If nHandle1 > 0
		FSEEK(nHandle1,0,0)
		nTamArq  := FSEEK(nHandle1,0,2)
		FSEEK(nHandle1,0,0)   
		FREAD(nHandle1,@cBuffer,nTamArq)
	EndIf
		
	If !Empty(cBuffer)
		oModel:DeActivate()
		oModel:SetLoadXML({ || cBuffer})
		oModel:Activate()
		If oModel:GetValue("TRAMASTER","TRA_ATIVO") == "1"
			aAdd(aRet,{.T.,oModel:GetValue("TRAMASTER","TRA_NOME"),aDir[nI][1]})
		EndIf
	EndIf
	nHandle1   := 0
	nTamArq    := 0
	cBuffer    := ""
Next nI
 
Return aRet
//-------------------------------------------------------------------
/*/{Protheus.doc} InvSelecao
Inverte seleção dos arquivos
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function InvSelecao(aArray,nAt,oBrw,nSelecao)
Local nX := 0

If nSelecao == 1 // Seleciona todos
	For nX := 1 To Len(aArray)
		aArray[nX,1] := !aArray[nX,1] 
		oBrw:Refresh()
	Next nX
Else
	aArray[nAt,1] := !aArray[nAt,1] 
	oBrw:Refresh()  
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GrvTxt
Exporta para TXT os arquivos do Layout
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function GrvTxt(aArq)
Local oModel     := FwLoadModel("SM4A050")
Local oMdlTRA    
Local lCab1      := .T.
Local lCab2      := .T.
Local lDelim     := .T.
Local cDelim     := ""
Local cAlias1    := ""
Local cAlias2    := ""
Local nOrdem1    := 0
Local nOrdem2    := 0
Local cFilter1   := ""
Local cFilter2   := ""
Local cAgrup1    := ""
Local cAgrup2    := ""
Local cCabec     := ""
Local aStrTxt    := {}
Local nI         := 0
Local nJ         := 0
Local nHandle1   := 0
Local nHandle2   := 0
Local cBuffer    := ""
Local cDirLay    := "\cfg_exps3\"
Local cNomeArq   := ""
Local lRet       := .F.
Local cAliasFil1 := ""
Local cAliasFil2 := ""
Local cArq1      := ""
Local cArq2      := ""
		 
For nI := 1 To len(aArq)
	If aArq[nI][1]
		nHandle1 := FOpen(cDirLay+aArq[nI][3],64)
		If nHandle1 > 0
			FSEEK(nHandle1,0,0)
			nTamArq  := FSEEK(nHandle1,0,2)
			FSEEK(nHandle1,0,0)   
			FREAD(nHandle1,@cBuffer,nTamArq)
		EndIf
		If !Empty(cBuffer) 
			oModel:DeActivate()
			oModel:SetLoadXML({ || cBuffer})
			oModel:Activate()
			
			oMdlTRA    := oModel:GetModel("TRAMASTER")         
			cNomeArq   := AllTrim(oMdlTRA:GetValue("TRA_ARQ")) //Nome do Arquivo
			lCab1      := oMdlTRA:GetValue("TRA_REGCA1") == "1"//Gera registro com o nome do Campo Principal
			lCab2      := oMdlTRA:GetValue("TRA_REGCA2") == "1"//Gera registro com o nome do Campo Detalhe
			lDelim     := oMdlTRA:GetValue("TRA_REGLIM") == "1"//Gera registro com Delimitador
			cDelim     := oMdlTRA:GetValue("TRA_DELIM")        //Caracter com o delimitador
			cAlias1    := oMdlTRA:GetValue("TRA_ALIAS1")       //Alias Principal
			cAlias2    := oMdlTRA:GetValue("TRA_ALIAS2")       //Alias Detalhe
			nOrdem1    := oMdlTRA:GetValue("TRA_ORDEM1")       //Ordem Principal
 			nOrdem2    := oMdlTRA:GetValue("TRA_ORDEM2")       //Ordem Detalhe
			cFilter1   := oMdlTRA:GetValue("TRA_FILTR1")       //Filtro Principal
			cFilter2   := oMdlTRA:GetValue("TRA_FILTR2")       //Filtro Principal
			cAgrup1    := oMdlTRA:GetValue("TRA_AGRUP1")       //Agrupamento Principal
			cAgrup2    := oMdlTRA:GetValue("TRA_AGRUP2")	   //Agrupamento Detalhe
			aStrTxt    := StrTxt( oModel )	
			cAliasFil1 := cAlias1
			cAliasFil2 := cAlias2
			
			DbSelectArea(cAlias1)
			DbSetOrder(nOrdem1)
			If !Empty(cFilter1)
				DbSetFilter({|| &cFilter1 },cFilter1)
			EndIf
			DbSeek(xFilial(cAlias1))	
			nHandle2 := FCreate(Lower(AllTrim(MV_PAR01)+cNomeArq+".txt"),0 )
			cCabec := "1" 
			If lCab1
				cBufferTxt := GrvLinha(aStrTxt[1],cDelim,lDelim,cCabec)
				                
				FWrite(nHandle2,cBufferTxt + CRLF )  
			EndIf
			
			If !Empty(cAlias2) .And. lCab2 
				cCabec     := "1" 
				cBufferTxt := GrvLinha(aStrTxt[2],cDelim,lDelim,cCabec)
		              
				FWrite(nHandle2,cBufferTxt + CRLF )  
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Função de Agrupamento                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cAgrup1)
				cArq1   := CriaTemp(aStrTxt[1],cAlias1,cAgrup1)
				cAlias1 := "TRB"+cAlias1
				DbGoTop()								
			EndIf
			
			While (cAlias1)->(!Eof()) .And. (cAlias1)->&(Prefixo(cAliasFil1)+"_FILIAL") == xFilial(cAliasFil1)
				cCabec     := "2" 
				cBufferTxt := GrvLinha(aStrTxt[1],cDelim,lDelim,cCabec)
				
				FWrite(nHandle2,cBufferTxt + CRLF )
								
				If !Empty(cAlias2)
					DbSelectArea(cAlias2)
					DbSetOrder(nOrdem2)
					If !Empty(cFilter2)
						DbSetFilter({|| &cFilter2 },cFilter2)
					EndIf
					DbSeek(xFilial(cAlias2))	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Função de Agrupamento                                ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !Empty(cAgrup2)
						cArq2    := CriaTemp(aStrTxt[2],cAlias2,cAgrup2)
						cAlias2  := "TRB"+cAlias2						
						DbGoTop()								
					EndIf
			
					//Incluir a função para exportar a aba detalhe
					While (cAlias2)->(!Eof()) .And. (cAlias2)->&(Prefixo(cAliasFil2)+"_FILIAL") == xFilial(cAliasFil2)
						cCabec     := "2" 
						cBufferTxt := GrvLinha(aStrTxt[2],cDelim,lDelim,cCabec)
						
						FWrite(nHandle2,cBufferTxt + CRLF )
										
						(cAlias2)->(DbSkip())
					EndDo
					If !Empty(cAgrup2) 
						DbSelectArea(cAlias2)
						DbCloseArea()
						FErase(cArq2+GetDbExtension())
						FErase(cArq2+OrdBagExt())
						cAlias2  := oMdlTRA:GetValue("TRA_ALIAS2")       //Alias Detalhe
					EndIf			
				EndIf							
								
				DbSelectArea(cAlias1)
				(cAlias1)->(DbSkip())
			EndDo		
			
			If !Empty(cAgrup1) 
				DbSelectArea(cAlias1)
				DbCloseArea()
				FErase(cArq1+GetDbExtension())
				FErase(cArq1+OrdBagExt())
			EndIf			

			cAlias1     := oMdlTRA:GetValue("TRA_ALIAS1")
			DbSelectArea(cAlias1)			
						
			If !Empty(cFilter1)
				DbClearFilter()
			EndIf
			DbCloseArea()
			FClose(nHandle2)			
		EndIf
		lRet := .T.
	EndIf
Next nI

If !lRet 
	HELP(2,"",STR0005,STR0006)//"Nenhum arquivo foi selecionado,"Favor selecionar um arquivo ou cancelar a operação."
Else
	MsgInfo(STR0007+MV_PAR01)//"Os arquivos foram gravados no diretório: "
EndIf

Return lRet 

//-------------------------------------------------------------------
/*/{Protheus.doc} StrTxt
Retorna o Array com as informções do Folder
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function StrTxt( oModel )
Local nI         := 0
Local aRet       := {{},{}}
Local oMdlTRB    := oModel:GetModel("TRBDETAIL")
Local oMdlTRC    := oModel:GetModel("TRCDETAIL")

For nI := 1 To oMdlTRB:GetQtdLine()
	oMdlTRB:GoLine(nI)
	If !oMdlTRB:IsDeleted()
		aAdd(aRet[1],{oMdlTRB:GetValue("TRB_CAMPO"),oMdlTRB:GetValue("TRB_CONT"),oMdlTRB:GetValue("TRB_TAM"),oMdlTRB:GetValue("TRB_CABEC")})	 	
	EndIf
Next nI

For nI := 1 To oMdlTRC:GetQtdLine()
	oMdlTRC:GoLine(nI)
	If !oMdlTRC:IsDeleted()
		aAdd(aRet[2],{oMdlTRC:GetValue("TRC_CAMPO"),oMdlTRC:GetValue("TRC_CONT"),oMdlTRC:GetValue("TRC_TAM"),oMdlTRC:GetValue("TRC_CABEC")})	 	
	EndIf
Next nI

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GrvLinha
Grava o cabeçalho e linha
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GrvLinha(aStrTxt,cDelim,lDelim,cCabec)
Local nJ         := 0
Local cRet       := ""
Local cConteudo  := ""
Local cCont      := ""

For nJ := 1 To Len(aStrTxt)
	If cCabec == "1"
		cConteudo := AllTrim(aStrTxt[nJ][4])
	Else
		cConteudo := Eval(&( '{|x| ' + aStrTxt[nJ][2] + '} ' ))
	EndIf
	 
	If lDelim 
		If !Empty(cRet)
			cRet += cDelim
		EndIf
		cRet += AllTrim(cConteudo) 
	Else
		If Len(AllTrim(cConteudo)) > aStrTxt[nJ][3] 
			cRet += SubStr(AllTrim(cConteudo),1,aStrTxt[nJ][3])
		ElseIf  Len(AllTrim(cConteudo)) == aStrTxt[nJ][3]
			cRet += AllTrim(cConteudo)
		Else
			If Type(AllTrim(cConteudo)) == 'N' .And. cCabec <> "1"
				cConteudo := STRTran(cConteudo,".","")
				cRet += Replicate("0",aStrTxt[nJ][3]- Len(AllTrim(cConteudo))) + AllTrim(cConteudo)
			Else
				cRet += AllTrim(cConteudo)+Space(aStrTxt[nJ][3]- Len(AllTrim(cConteudo)))
			EndIf
		EndIf	
	EndIf
Next nJ

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} Prefixo
Retorna o prefixo do alias
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Prefixo(cAlias)
Local cRet       := "" 

If Left(cAlias,1) == "S" 
	cRet := Right(cAlias,2)
Else
	cRet := cAlias 
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaTemp
Cria estrutura para arquivo temporario   
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CriaTemp(aStr,cAlias, cAgrup)
Local aStruct     := {}
Local aTamSx3     := {}  
Local cArq        := ""
Local cAliasTRB   := "TRB"+cAlias
Local nI          := 0     

cArq := CriaTrab(,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria estrutura para arquivo temporario               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Cria campo filial
aAdd(aStruct,{Prefixo(cAlias)+"_FILIAL","C",Len(xFilial()),0})

For nI := 1 To Len(aStr)
	aTamSx3 := TamSx3(Alltrim(aStr[nI][1]))
	aAdd(aStruct,{Alltrim(aStr[nI][1]),aTamSx3[3],aTamSx3[1],aTamSx3[2]})
Next nI

DbCreate(cArq,aStruct)
DbUseArea(.T.,,cArq,cAliasTRB,.F.,.F.)
IndRegua(cAliasTRB,cArq,Prefixo(cAlias)+"_FILIAL+"+Alltrim(cAgrup),,,OemToAnsi("Indexando Arquivo...")) //"Indexando Arquivo..."

While (cAlias)->(!Eof()) .And. (cAlias)->&(Prefixo(cAlias)+"_FILIAL") == xFilial(cAlias)
	If DbSeek(xFilial(cAlias)+(cAlias)->(&(Alltrim(cAgrup))))
		RecLock(cAliasTRB,.F.)
		For nI := 1 To Len(aStruct)
			If !(aStruct[nI][1] $ Alltrim(cAgrup) + "+" + Prefixo(cAlias)+"_FILIAL")
				&(aStruct[nI][1]) += Eval(&( '{|x| ' + cAlias + '->' + aStruct[nI][1] + '} ' ))
			EndIf
		Next nI
		MsUnlock()
	Else	
		RecLock(cAliasTRB,.T.)
		For nI := 1 To Len(aStruct)
			FieldPut ( FieldPos(aStruct[nI][1]),Eval(&( '{|x| ' + cAlias + '->' + Alltrim(aStruct[nI][1]) + '} ' )))
		Next nI
		MsUnlock()
	EndIf
	(cAlias)->(DbSkip())
EndDo

Return cArq 

//-------------------------------------------------------------------
/*/{Protheus.doc} M4060DePar
Converte o Tipo da tabela de Cliente|Fornecedor|Produto para o padrão do Protheus
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4060DePar(cConteudo, cTipo, lImport)
Local aTipo     := {}
Local cRet      := ""
Default lImport := .F.

If cTipo == "C" //Cliente
	aTipo := {	{"1", "F"},; // Consumidor Final
				{"2", "L"},; // Produtor
				{"3", "R"},; // Revendedor
				{"4", "S"},; // Solidario
				{"5", "X"},; // Exportação
				{"6", "X"},; // Importação
				{"7", "F"}; // Nâo se aplica
				}
ElseIf cTipo == "P" //Produto
	aTipo := {	{"1", "MC"},; // Material de Consumo
				{"2", "MP"},; // Matéria Prima
				{"3", "PA"},; // Produto Acabado
				{"4", "PI"},; // Produto Intermediário  
				{"5", "OI"},; // Outros
				{"6", "PI"},; // Serviço Intermediário
				{"7", "PA"};  // Serviços				
				}
EndIf
		   		
If cTipo == "F"
	If lImport .And. Empty(cConteudo) 
		cRet := "X"
	Else
		cRet := cConteudo
	EndIf
ElseIf (nPos := aScan(aTipo, {|x| x[1] == cConteudo })) > 0
	cRet := aTipo[nPos][2]
EndIf 

Return cRet