#INCLUDE "SM2A121.ch"
#INCLUDE 'SM2A121.CH'
#INCLUDE 'SDIC.CH'
#INCLUDE 'PROTHEUS.CH'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     SM2A121   ³ Autor ³ Rafael O. de Almeida  ³ Data ³ 19/08/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro de Opcoes de Grade                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function SM2A121()
/*****************
* Tabelas de Grade.
*
**/
Private cCadastro	:= STR0001 //"Opcoes para Itens de Grade"
Private aRotina		:= MenuDef()

dbSelectArea('SBV')

Return mBrowse('SBV',cCadastro,aRotina)   

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{STR0002,'AxPesqui'	  ,1})  //"Pesquisar"
Aadd(aRotina,{STR0003,'A121CadSBV(2)',2})  //"Visualizar"
Aadd(aRotina,{STR0004,'A121CadSBV(3)',3})  //"Incluir"
Aadd(aRotina,{STR0005,'A121CadSBV(4)',4})  //"Alterar"
Aadd(aRotina,{STR0006,'A121CadSBV(5)',5})   //"Excluir"
							
return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o  A121CadSBV   ³ Autor ³ Rafael O. de Almeida  ³ Data ³ 19/08/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao do cadastro das opcoes de grade (SBV)           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A121CadSBV(ExpN1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - opcao selecionada 	  	                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A121CadSBV(nOpc)
/*************************
*Manutenção nas 
*Tabelas de Grade.
*
**/
Local oDlg
Local lWhen		:= (nOpc == 3) // Inclusão
Local lGDWhen	:= (nOpc == 3) .Or. (nOpc == 4) //Inclusão ou alteração.
Local aSize		:={}
Local aInfo		:={}
Local aObjects	:={}
Local aPosObj	:={}
Local nField	:= 0
Local aAcho		:= {}
Local aTipo		:= STRTOKARR(FieldDic('BV_TIPO',SD_FCOMBOBOX,'SBV'),';')
Local oPanel         
Local lGrvSBV	:= .t.   
Local nMode		:= If(nOpc == 3,VM_INSERT,If(nOpc == 4,VM_UPDATE,-1))

Local aNoFields := {'BV_TABELA','BV_TIPO','BV_DESCTAB'}
Local i 
Local aColsReg	:= {}  
Local nPosAuxCmp:= 0          

Private nTipo	:= 1
Private aTela[0][0]
Private aGets[0]
Private cDesc 	:= ''

Private nLinAtu	:= 0
Private aHeader	:= {}
Private aCols	:= {}
Private oGet
RegToMemory('SBV', nOpc == 3)    


If (nOpc <> 3) .And. Empty(AllTrim(M->BV_DESCTAB))
	M->BV_DESCTAB := FRetDescTab(M->BV_TABELA,M->BV_CHAVE)	
EndIf


Aadd(aObjects,{100,028,.F.,.F.,.F.}) // Indica dimensoes x e y e indica que redimensiona x e y e assume que retorno sera em linha final coluna final (.F.)
Aadd(aObjects,{100,100,.T.,.T.,.F.}) // Indica dimensoes x e y e indica que redimensiona x e y

aSize		:= MsAdvSize()
aInfo		:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
aPosObj	:= MsObjSize(aInfo,aObjects,.T.)

DEFINE MSDIALOG oDlg TITLE OemToAnsi(cCadastro) From aSize[7],0 TO aSize[6],aSize[5] OF oMainWnd PIXEL

	@ 000,000 MSPANEL oPanel OF oDlg
	
	@ 002, aPosObj[1, 2]      Say   oSayTab Prompt FieldDic('BV_TABELA',SD_FTITLE,'SBV') + ':'  Size 70, 6 Of oPanel Pixel
	@ 002, aPosObj[1, 2] + 34 MsGet oGetTab Var M->BV_TABELA  Valid &(FieldFunction(FieldDic('BV_TABELA',SD_FVALID,'SBV'),nMode)) Picture PesqPict('SBV', 'BV_TABELA') Size 100,5 Of oPanel Pixel When lWhen
	
	@ 002, aPosObj[1, 2] + 200 Say   oSayTipo Prompt FieldDic('BV_TIPO',SD_FTITLE,'SBV')  + ':'  Size 70, 6 Of oPanel Pixel
	@ 002, aPosObj[1, 2] + 234 MSCOMBOBOX oCbxTipo Var M->BV_TIPO  Items aTipo WHEN lWhen Size 105, 5 Of oPanel Pixel 

	oCbxTipo:bChange := {|| nTipo := oCbxTipo:nAt}
	
	@ 016, aPosObj[1, 2]      Say   oSayDes Prompt FieldDic('BV_DESCTAB',SD_FTITLE,'SBV') + ':'Size 70, 6 Of oPanel Pixel
	@ 016, aPosObj[1, 2] + 34 MsGet oGetTab Var M->BV_DESCTAB Picture PesqPict('SBV', 'BV_DESCTAB') Size 100,5 Of oPanel Pixel When lGDWhen
	
	oGet:= MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],'SBV',nOpc,,aNoFields,'V121aCols("L")','V121TUDOK',,,,,,,,,)  
	
	/*Apresetação do Cabeçalho*/
	oPanel:nHeight 		:= 55
	oPanel:Align 			:= CONTROL_ALIGN_TOP
	oGet:oBrowse:Align 	:= CONTROL_ALIGN_ALLCLIENT
	
	nPosAuxCmp := aScan(oGet:aHeader,{|x|Alltrim(x[2])=='BV_CHAVE'}) 
	If nPosAuxCmp > 0
		oGet:aHeader[nPosAuxCmp][6] := 'V121aCols("C").And.FValMskGrd(M->BV_CHAVE,M->BV_TIPO)'
	EndIf
	
	nLinAtu	:= oGet:nAt
	aHeader	:= oGet:aHeader
	If nOpc <> 3
		oGet:aCols := FRetItem(M->BV_TABELA)
	EndIf
	aCols		:= oGet:aCols
	
ACTIVATE MSDIALOG oDlg ON INIT ( EnchoiceBar(oDlg,{||If(oGet:TudoOk().And.A121BtnOk(nOpc),(lGrvSBV:=.T.,oDlg:End()),lGrvSBV:=.F.)}  ,{||lGrvSBV:=.F.,oDlg:End()}),)

If lGrvSBV
	FGrv121A(aHeader,aCols,nOpc)/*Grava SBV*/
EndIf

dbSelectArea('SBV')

Return Nil           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    FRetIten    ³ Autor ³ Rafael Almeida      ³ Data ³25/08/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o conteudo do acols para visualização e alteração  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FRetItem(cTabela)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºParametros³ ExpC1 - Tabela                                             º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array com as linhas do aCols                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FRetItem(cTabela)        
/***************************************
*
*
***/
Local aAreaOld		:= GetArea()    
Local aItens    	:= {}

dbSelectArea('SBV')
dbSetOrder(1)//Filial+Tabela+Chave
dbSeek(xFilial('SBV')+cTabela)
While (SBV->(!Eof())) .And. (cTabela == SBV->BV_TABELA) 
	Aadd(aItens,{SBV->BV_CHAVE,SBV->BV_DESCRI,.F.})
	SBV->(dbSkip())
EndDo

RestArea(aAreaOld)

Return(aItens)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FGrv121A    ³ Autor ³ Rafael Almeida      ³ Data ³25/08/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava SBV                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FGrv121A()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FGrv121A(aHeader,aCols,nOpc)
/*******************************************
*
*
***/ 
Local aAreaOld		:= GetArea()     
Local cCampAuxi	:= ''
Local	nPosiCamp 	:= 0
Local nXi 			:= 0
Local nXj 			:= 0   
Local cTabela		:= M->BV_TABELA  
Local nTipo			:= M->BV_TIPO 
Local cDescTab		:= M->BV_DESCTAB

dbSelectArea('SBV')   
dbSetOrder(1)//Filial+Tabela+Chave

If nOpc == 4 .Or. nOpc == 5 //Alterar e excluir
	dbSelectArea('SBV')
	dbSetOrder(1)//Filial+Tabela+Chave
	dbSeek(xFilial('SBV')+cTabela)
	While (SBV->(!Eof())) .And. (cTabela == SBV->BV_TABELA) 
		If RecLock('SBV',.F.)
				dbDelete()
				MsUnlock()        
		EndIf	
		SBV->(dbSkip())
	EndDo
	
EndIf

If nOpc == 4 .Or. nOpc == 3   //Alterar e incluir
	
	For nXi := 1 To Len(aCols)        
		If !aCols[nXi,Len(aHeader)+1]   
			RecLock('SBV',.T.)
			If (nXi == 1)
				Replace BV_DESCTAB	With cDescTab				         
			EndIf
			Replace BV_FILIAL		With xFilial('SBV') 
			Replace BV_TABELA		With cTabela
			Replace BV_TIPO		With nTipo	
			For nXj := 1 To Len(aHeader)	
				cCampAuxi := AllTrim(Upper(aHeader[nXj,2]))
				nPosiCamp := FieldPos(cCampAuxi) 
				FieldPut(nPosiCamp,aCols[nXi,nXj])               
			Next nXj
			MsUnLock()

		Endif                                                                                 
	Next nXi            
	
EndIf

RestArea(aAreaOld)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³V121aCols      ³ Autor ³ Rafael Almeida   ³ Data ³26/08/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao da linha na GetDados                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ V121aCols(cTipo)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºParametros³ cTipo - Tipo da validação L = Linha, C = Campo             º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. ou .F.                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function V121aCols(cTipo)
/**************************
*
*
***/

Local aHeader		:= oGet:aHeader
Local aCols			:= oGet:aCols   
Local lRetorno		:= .T.
Local nLinAtu		:= oGet:nAt
Local nXi			:= 1    
Local nPosDel		:= Len(aHeader)+1  
Local cChavSBV		:= M->BV_CHAVE

If (cTipo $ 'L')
	For nXi := 1 To Len(aHeader)
		If Empty(aCols[nLinAtu][nXi]).And.!(aCols[nLinAtu][nPosDel])
			Help(' ',1,STR0007+FieldDic(aHeader[nXi,2],SD_FTITLE,'SBV')+STR0008,; //"Campo "###" vazio!"
			STR0009, FieldDic(aHeader[nXi,2],SD_FTITLE,'SBV'), 3, 0) //"Preencha o campo"
			lRetorno := .F.
			Exit
		Endif
	Next     

Else
	For nXi := 1 to Len(aCols)      
		If !(aCols[nXi][nPosDel]) .And. (aCols[nXi][1] == cChavSBV) .And. !(nXi == nLinAtu) .And. !Empty(aCols[nXi][1])
	 		Help(' ',1,STR0010,; //"Chave já cadastrada!"
			STR0011, aCols[nXi][1], 3, 0) //"Cadastre outra chave"
			lRetorno := .F.
		
		EndIf              
	  	
	Next                   
EndIf
	
Return (lRetorno)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³V121TUDOK       ³Autor ³ Rafael Almeida   ³ Data ³26/08/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao TudoOk da GetDados                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ V121TUDOK()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. ou .F.                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function V121TUDOK()

Local lRet := .T.
If Empty(M->BV_TABELA)
	Help(' ',1,STR0007+FieldDic('BV_TABELA',SD_FTITLE,'SBV')+STR0008,; //"Campo "###" vazio!"
		STR0009, FieldDic('BV_TABELA',SD_FTITLE,'SBV'), 3, 0) //"Preencha o campo"
	lRet := .F.
Endif
If lRet .And. Empty(M->BV_DESCTAB)
	Help(' ',1,STR0007+FieldDic('BV_DESCTAB',SD_FTITLE,'SBV')+STR0008,; //"Campo "###" vazio!"
		STR0009, FieldDic('BV_TABELA',SD_FTITLE,'SBV'), 3, 0) //"Preencha o campo"
	lRet := .F.
Endif
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A121BtnOk      ³ Autor ³ Rafael Almeida   ³ Data ³01/09/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao no botao Ok da Dialog                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A121BtnOK(ExpN1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Opcao do aRotina                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. ou .F.                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A121BtnOk(nOpc)
Local lRet :=.T.
If nOpc == 5
	If A121ChavUso(M->BV_TABELA, M->BV_TIPO)
		lRet := .F.
	Endif
Endif		
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FValMskGrd     ³ Autor ³ Rafael Almeida   ³ Data ³29/08/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida do tamanho do campo BV_CHAVE na GetDados            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A551ChkTam()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cStrCmp - Conteúdo que será validado. 	  	                 ³±±
±±³            cTipo	  - R = Radical     	  	                             ³±±
±±³                      L = Linha      	  	                             ³±±
±±³            			 C = Coluna     	  	                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. ou .F.                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FValMskGrd(cStrCmp,cTipo)
/*********************************
*
*
**/
Local cMascGrd := GetMV('MV_MASCGRD')
Local nTamLin  := Val(Substr(cMascGrd,4,2))
Local nTamCol  := Val(Substr(cMascGrd,7,2))
Local lRetorno := .T.	

If Upper(cTipo) $ '1/3' .And. 	Len(AllTrim(cStrCmp)) <> nTamLin
	Help(' ',1,STR0012,STR0013, STR0014+Str(nTamLin), 3, 0) //"Tamanho da linha invalido!"###"Preencha com o tamanho correto!"###"O tamanho correto é "
	lRetorno := .F.                         
	
EndIf
If Upper(cTipo) $ '2/3' .And. 	Len(AllTrim(cStrCmp)) <> nTamCol
	Help(' ',1,STR0015,STR0013, STR0014+Str(nTamCol), 3, 0) //"Tamanho da coluna invalido!"###"Preencha com o tamanho correto!"###"O tamanho correto é "
	lRetorno := .F.                         
	
EndIf

Return(lRetorno)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A121ChavUso    ³ Autor ³ Rafael Almeida   ³ Data ³01/09/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se a tabela ja esta em uso para validar exclusao  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A551ChavUso(ExpC1,ExpN1)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ ExpC1 - Tabela a ser analisada                          	  ³±±
±±³          ³ ExpC1 - Tipo de uso (1=Linha;2=Coluna;3=Ambos)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. ou .F.                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A121ChavUso(cTabela, cTipo)

Local lExist  := .F.

dbSelectArea('SB4')
If cTipo $ '1/3'
	dbSetOrder(2)
	lExist := dbSeek(xFilial('SB4') + cTabela)
Endif
If (! lExist) .And. cTipo $ '2/3'
	dbSetOrder(3)
	lExist := dbSeek(xFilial('SB4') + cTabela)
EndIf
If lExist
	Help(' ',1,STR0016,'Tabela em uso', FieldDic('BV_CHAVE',SD_FTITLE,'SBV')+ ':  ' + cTabela, 2, 0)        //"Não pode ser excluída!"
EndIf	
Return(lExist)	


Static Function FRetDescTab(cTabela,cChave)
/******************************************
*
*
***/
Local aAreaOld := GetArea()
Local cDescTab := ''        

dbSelectArea('SBV')
dbSetOrder(1)//BV_FILIAL+BV_TABELA+BV_CHAVE

If DbSeek(xFilial("SBV")+cTabela)
	cDescTab := SBV->BV_DESCTAB
EndIf

RestArea(aAreaOld)

Return(cDescTab)