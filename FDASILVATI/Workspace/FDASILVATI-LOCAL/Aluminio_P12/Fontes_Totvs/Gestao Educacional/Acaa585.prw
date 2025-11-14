#INCLUDE "ACAA585.CH"
#INCLUDE "Protheus.CH"
//Static aPrefixo := ACPrefixo()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ Acaa585  ณ Autor ณ Flavia Monzano        ณ Data ณ 07/07/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Cadastro de Formas de Pagamentos                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Acaa585()

Private aRotina   := MenuDef() //Implementa menu funcional					  	  	
Private aMemosJF6 := { { "JF6_MEMO1", "JF6_OBS" } }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()

dbSelectArea("JF6")
dbSelectArea("JF7")
dbSelectArea("JI7")

AjustaSX()

mBrowse( 6, 1,22,75,"JF6",,,,,,)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณAC585Man   ณ Autor ณ Rafael Rodrigues     ณ Data ณ 08/06/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Rotina de Manutencao do Cadastro de Formas de Pagamento    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Acaa585                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC585Man(cAlias,nReg,nOpc)
Local oDlg                        	// Janela de Dados      
Local nInd                          // Utilizado no For-Next
Local nOpca  	:= 0				// Recebe o valor de saida da DIALOG - Quando "1" operacao foi confirmada.
Local lDup   	:= nOpc == 6	   	// Identifica se a opcao "Duplicar"
Local nLenSX8	:= GetSX8Len()

Local aPosObj	:= {}
Local aInfo     := {}
Local aObjects  := {}
Local aSizeAut  := MsAdvSize()
Local aSize	  	:= MsAdvSize(,.F.,430)
Local aButtons	:= {}

Private aTela[0][0]
Private aGets[0]
Private aHeader 	:= {}
Private aCols		:= {}
Private oGetDados

// Variaveis da tela de cursos
Private aColsCur	:= {}
Private aHeaderCur	:= {}
Private aItens		:= {}		// array contendo os Itens das parcelas (nao aparece no aCols)
aAdd( aButtons, {"POSCLI", {|| if( M->JF6_CODSER $ "001/002/003", AC585Cur(cAlias, nReg, nOpc), MsgAlert("Esta op็ใo s๓ pode ser acessada para formas de pagamento relativas a CURSO.") )}, "Cursos x Formas", "Cursos" })	// Cursos

//
// Calcula tamanho dos objetos de tela
//
aAdd( aObjects, { 100, 042, .T., .T. } )
aAdd( aObjects, { 100, 120, .T., .T. } )

aInfo   := { aSizeAut[1], aSizeAut[2], aSizeAut[3], aSizeAut[4], 1, 1 } 
aPosObj := MsObjSize( aInfo, aObjects ) 

//******************************************************************************************************************
//Gera o aHeader para os campos da GetDados
//******************************************************************************************************************
SX3->( dbSetOrder(1) )
SX3->( dbSeek("JF7") )
While SX3->( !Eof() .And. X3_ARQUIVO == "JF7" )
	
	If X3USO(SX3->X3_USADO) .And. ( cNivel >= SX3->X3_NIVEL )

		Aadd( aHeader,	{ alltrim( X3Titulo() )	,;
							SX3->X3_CAMPO	,; 
							SX3->X3_PICTURE	,;
							SX3->X3_TAMANHO	,;
							SX3->X3_DECIMAL	,;
							SX3->X3_VALID	,;
							SX3->X3_USADO	,;
							SX3->X3_TIPO	,;
							SX3->X3_ARQUIVO	,;
							SX3->X3_CONTEXT } )
	EndIf

	SX3->( dbSkip() )
Enddo

RegToMemory("JF6", nOpc == 3)

//******************************************************************************************************************
//Gera o aCols para os campos da GetDados
//******************************************************************************************************************
JF7->( dbSetOrder( 1 ) )
if JF7->( dbSeek( xFilial("JF7")+M->JF6_CODFOR ) )
	While JF7->( !eof() .and. JF7_FILIAL+JF7_CODFOR == xFilial("JF7")+M->JF6_CODFOR )
		
		aAdd( aCols, Array( Len(aHeader)+1 ) )
		aAdd( aItens, JF7->JF7_ITEMPA)	// tbb - adiciona o item da parcela ao array
		For nInd := 1 To Len(aHeader)
			if aHeader[nInd,10] == "V"
				aCols[Len(aCols),nInd] := CriaVar( Alltrim(aHeader[nInd,2]) )
			else
				aCols[Len(aCols),nInd] := JF7->( FieldGet(FieldPos(Alltrim(aHeader[nInd,2]))) )
			endif
		Next nInd
		
		aCols[Len(aCols),Len(aHeader)+1] := .F.
		
		JF7->( dbSkip() )
	End
Else

	aAdd( aCols, Array( Len(aHeader)+1 ) )
	
	For nInd := 1 To Len(aHeader)
		If	AllTrim(aHeader[nInd,2]) == "JF7_PARCEL"
			aCols[1,nInd] := StrZero( 1, TamSX3("JF7_PARCEL")[1] )
		Else
		 	aCols[Len(aCols),nInd] := CriaVar( Alltrim(aHeader[nInd,2]) )
		Endif
	Next nInd
	
	aCols[Len(aCols)][Len(aHeader)+1] := .F.
	
Endif

// aCols e aHeader de cursos
if Empty(aHeaderCur)
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("JIX") )
	while SX3->( !Eof() .And. X3_ARQUIVO == "JIX" )
		if X3USO(SX3->X3_USADO) .And. ( cNivel >= SX3->X3_NIVEL )
			Aadd( aHeaderCur, { alltrim( X3Titulo() )	,;
								SX3->X3_CAMPO	,; 
								SX3->X3_PICTURE	,;
								SX3->X3_TAMANHO	,;
								SX3->X3_DECIMAL	,;
								SX3->X3_VALID	,;
								SX3->X3_USADO	,;
								SX3->X3_TIPO	,;
								SX3->X3_ARQUIVO	,;
								SX3->X3_CONTEXT } )
		endif
		SX3->( dbSkip() )
	end
endif

JIX->( dbSetOrder(2) )
JIX->( dbSeek( xFilial("JIX")+M->JF6_CODFOR ) )
while JIX->( !eof() .and. JIX_FILIAL+JIX_CODFOR == xFilial("JIX")+M->JF6_CODFOR )
	aAdd( aColsCur, Array( Len(aHeaderCur)+1 ) )
	For nInd := 1 To Len(aHeaderCur)
		if aHeaderCur[nInd,10] <> "V"
		 	aColsCur[Len(aColsCur),nInd] := JIX->( FieldGet( FieldPos( aHeaderCur[nInd,2] ) ) )
		else
		 	aColsCur[Len(aColsCur),nInd] := CriaVar( Alltrim(aHeaderCur[nInd,2]) )
		endif		 	
	Next nInd
	
	aColsCur[Len(aColsCur)][Len(aHeaderCur)+1] := .F.
	
	JIX->( dbSkip() )
end

if Empty(aColsCur)
	aAdd( aColsCur, Array( Len(aHeaderCur)+1 ) )
	For nInd := 1 To Len(aHeaderCur)
	 	aColsCur[Len(aColsCur),nInd] := CriaVar( Alltrim(aHeaderCur[nInd,2]) )
	Next nInd
	
	aColsCur[Len(aColsCur)][Len(aHeaderCur)+1] := .F.
endif

//
//
//


If lDup
	nOpc := 3
	Inclui := .T.
	Altera := .F.
	M->JF6_CODFOR := CriaVar( "JF6_CODFOR")
Endif

DEFINE MSDIALOG oDlg TITLE STR0001 From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL	//"Formas de Pagamento"
EnChoice( cAlias, nReg, nOpc,,,,, aPosObj[1],, , , , , , ,.T. )
oGetDados := MsGetDados():New(aPosObj[2,1], aPosObj[2,2], aPosObj[2,3]*1.1, aPosObj[2,4], nOpc, "AC585LOk",,"+JF7_PARCEL", .T., , , , , , , , , oDlg )

ACTIVATE MSDIALOG oDlg ON INIT ( AC585Valor( .T. ), EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. AC585TOk(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()},,aButtons) )

If nOpca == 1
	begin transaction
	
	AC585Grv(nOpc) 

	// Confirma todos os SXE
	while GetSX8Len() > nLenSX8
		ConfirmSX8()
	end
	
	end transaction
	
ElseIf nOpc == 3
	
	// Cancela todos os SXE
	while GetSX8Len() > nLenSX8
		RollBackSX8()
	end
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณAC585Grv   ณ Autor ณRafael Rodrigues      ณ Data ณ 08/06/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณRotina de Gravacao das Tabelas que envolve Formas de		  ณฑฑ
ฑฑณ          |Pagamento (JF6 / JF7 / JIX)								  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ ACAA585                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC585Grv(nOpc)
Local i, j, nInd, nMem
Local cItemParc	 := "0"		// Item da parcela que sera gravado
Local cMaiorItem := "0"		// Maior item da Parcela
Local cQuery	 := ""
Local cArqJF7	 := CriaTrab(,.F.)		// Nome de arquivo de trabalho para a query
Local lRet		 := .T.

If nOpc == 5
	// Verifica se forma de pagamento estแ sendo utilizada
    cQuery	:= " SELECT JIG_CODPLA FROM " + RetSqlName("JIG") 
    cQuery	+= " WHERE JIG_FILIAL = '" + xFilial("JIG") + "' "
    cQuery	+= " AND JIG_CODFOR = '" + M->JF6_CODFOR + "' "
    cQuery	+= " AND D_E_L_E_T_ = ' ' "                                                
    cQuery  := changeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRBJIG", .F., .F. )	    
	If TRBJIG->( !Eof() )
		Aviso(STR0014, STR0016,{"Ok"} ) //"Esta forma de pagamento nใo pode ser excluํda pois estแ sendo utilizada." 
		lret := .F.
	EndIf
                          
	TRBJIG->( DBCloseArea() )  
	
	If !lRet                                                                                            
	   	Return        
   	EndiF
EndIf

JF6->( dbSetOrder(1) )
if JF6->( dbSeek( xFilial("JF6")+M->JF6_CODFOR ) )
	RecLock("JF6",.F.)
else
	RecLock("JF6",.T.)
	JF6->JF6_FILIAL	:= xFilial("JF6")
endif

if nOpc <> 5
	for i := 1 to JF6->( FCount() )
		if JF6->( !AllTrim(Field(i)) $ "JF6_FILIAL" .and. Type( "M->"+(Field(i)) ) <> "U")
			JF6->( FieldPut( i,  &("M->"+(Field(i)))) )
		endif                         
	Next
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Atualiza campos memo se for inclusao ou alteracao ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Type("aMemosJF6") == "A"
		For nInd := 1 To Len(aMemosJF6)
			cMemo := aMemosJF6[nInd][2]
			If	nOpc == 3		//Inclusao
				MSMM(,TamSx3(aMemosJF6[nInd][2])[1],,&cMemo,1,,,"JF6",aMemosJF6[nInd][1])
			Else
				MSMM(&(aMemosJF6[nInd,1]),TamSx3(aMemosJF6[nInd][2])[1],,&cMemo,1,,,"JF6",aMemosJF6[nInd][1])
			EndIf
		Next
	EndIf
	JF6->( msUnLock() )
endif

JF7->( dbSetOrder(1) )
// Verifica qual o maior item de parcela
For nInd := 1 To Len(aItens)
	If Val(aItens[nInd]) > Val(cMaiorItem)
		cMaiorItem := aItens[nInd]
	EndIf 
Next nInd
for i := 1 to len( aCols )

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se existe valores para os campos dos itens |
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If i > Len(aItens)
		cMaiorItem := Str(Val(cMaiorItem) + 1)
		cItemParc := AllTrim(Str(Val(cMaiorItem)))	
	Else			
		// Validacao do item da parcela
		If ValType(aItens[i]) == "N" .Or. (ValType(aItens[i]) <> "N" .And. Empty(aItens[i]))
			cMaiorItem := Str(Val(cMaiorItem) + 1)
			cItemParc := AllTrim(Str(Val(cMaiorItem)))
		Else
			cItemParc := AllTrim(aItens[i])
		EndIf					
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFaz a busca na tabela de planos de pagamentos X servicos (JIG)ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := "SELECT JF7_FILIAL FILIAL, JF7_CODFOR CODFOR, JF7_PARCEL PARCEL, JF7_ITEMPA ITEMPA "
	cQuery += " FROM " + RetSQLName("JF7") + " JF7 "
	cQuery += " WHERE JF7_FILIAL = '"+xFilial("JF7")+"' AND JF7.D_E_L_E_T_ = ' ' "
	cQuery += "AND JF7_CODFOR = '"+JF6->JF6_CODFOR+"' "
	cQuery += "AND JF7_ITEMPA = '"+StrZero(Val(cItemParc), TamSX3("JF7_ITEMPA")[1])+"' "
	
	dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqJF7, .F., .F. )	
	
	If (cArqJF7)->(!Eof())
		JF7->( dbSeek( (cArqJF7)->FILIAL+(cArqJF7)->CODFOR+(cArqJF7)->PARCEL+(cArqJF7)->ITEMPA) )
		RecLock("JF7", .F.)
	else
		RecLock("JF7", .T.)
		JF7->JF7_FILIAL	:= xFilial("JF7")
		JF7->JF7_CODFOR	:= JF6->JF6_CODFOR
		JF7->JF7_ITEMPA	:= StrZero(Val(cItemParc), TamSX3("JF7_ITEMPA")[1])
	endif
	
	if nOpc <> 5 .and. !GDDeleted(i)
		for j := 1 to len( aHeader )
			if aHeader[j,10] <> "V"
				JF7->( FieldPut( FieldPos(aHeader[j,2]), aCols[i,j] ) )
			endif
		next j
	else
		JF7->( dbDelete() )
	endif
	/* Fecha a area de trabalho e ativa outra area qualquer */	
	(cArqJF7)->(dbCloseArea())
	dbSelectArea("JF7")
	JF7->( msUnlock() )
next i

aCols := aClone( aColsCur )
aHeader := aClone( aHeaderCur )

for i := 1 to len( aColsCur )

	if !Empty(GDFieldGet("JIX_CODCUR",i)) //Soh inclui se o curso foi informado
		
		// Verifica se foi definida forma padrao. Se sim, destiva a antiga na base
		if GDFieldGet("JIX_FORPAD",i) == "1" .and. !GDDeleted(i)
			JIX->( dbSetOrder(1) )	// CODCUR+PERLET+HABILI+FORPAD
			if JIX->( dbSeek( xFilial("JIX")+GDFieldGet("JIX_CODCUR",i)+GDFieldGet("JIX_PERLET",i)+GDFieldGet("JIX_HABILI",i)+"1" ) .and. JIX_CODFOR <> JF6->JF6_CODFOR )
				RecLock( "JIX", .F. )
				JIX->JIX_FORPAD	:= "2"
				JIX->( msUnlock() )
			endif
		endif
	
		JIX->( dbSetOrder(2) )	// CODFOR+CODCUR+PERLET+HABILI
		if JIX->( dbSeek( xFilial("JIX")+JF6->JF6_CODFOR+GDFieldGet("JIX_CODCUR",i)+GDFieldGet("JIX_PERLET",i)+GDFieldGet("JIX_HABILI",i) ) )
			RecLock("JIX", .F.)
		else
			RecLock("JIX", .T.)
			JIX->JIX_FILIAL	:= xFilial("JIX")
			JIX->JIX_CODFOR	:= JF6->JF6_CODFOR
		endif
		
		if nOpc <> 5 .and. !GDDeleted(i)
			for j := 1 to len( aHeader )
				if aHeader[j,10] <> "V"
					JIX->( FieldPut( FieldPos(aHeader[j,2]), aCols[i,j] ) )
				endif
			next j
		else
			JIX->( dbDelete() )
		endif
		JIX->( msUnlock() )
	
	endif
	
next i

if nOpc == 5
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui campos memos virtuaisณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Type("aMemosJF6") == "A"
		For nMem := 1 To Len(aMemosJF6)
			MSMM(&(aMemosJF6[nMem][1]),,,,2)
		Next
	EndIf
	JF6->( dbDelete() )
	JF6->( msUnlock() )
endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC585ValorบAutor  ณRafael Rodrigues    บ Data ณ  11/19/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRecalcula valor e percentual das parcelas apos digitacao    บฑฑ
ฑฑบ          ณmanual de um dos dois campos                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC585Valor( lTotal )
Local lRet		:= .T.
Local i		:= 0

Default lTotal := "JF6_VALTOT"$ReadVar()

if lTotal
	for i := 1 to len( aCols )
		GDFieldPut( "JF7_VALPAR", (GDFieldGet("JF7_PERPAR",i)/100)*M->JF6_VALTOT, i )
	next i
else
	if "JF7_VALPAR"$ReadVar()
		GDFieldPut( "JF7_PERPAR", (M->JF7_VALPAR/M->JF6_VALTOT)*(100-M->JF6_PERDES+M->JF6_PERACR), oGetDados:oBrowse:nAt )
	else
		GDFieldPut( "JF7_VALPAR", (M->JF7_PERPAR/100)*M->JF6_VALTOT, oGetDados:oBrowse:nAt )
	endif
endif

oGetDados:oBrowse:Refresh()

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC585Perc บAutor  ณRafael Rodrigues    บ Data ณ  11/19/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInicializador padrao do campo JF7_PERPAR                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC585Perc()
Local nPerc	:= if( len(aCols) == 1, 100-M->JF6_PERDES+M->JF6_PERACR, 0 )
Return nPerc

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC585LOk  บAutor  ณRafael Rodrigues    บ Data ณ  11/19/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao de linha da getdados                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC585LOk()
Local lRet		:= .T.
Local nQuant	:= 1
Local nOpcA		:= 0
Local i
Local oDlgRepl,oGrp,oSay3,oSay4,oQuant,oSay6,oBtnOk,oBtnCancel

if !GDDeleted()
	if Empty( GDFieldGet("JF7_PERPAR") )
		Aviso("Problema", "O percentual da parcela deve ser preenchido.", {"Ok"} )
		lRet := .F.
	endif
	
	if lRet .and. Empty( GDFieldGet("JF7_VALPAR") ) .and. !Empty( M->JF6_VALTOT )
		Aviso("Problema", "O valor da parcela deve ser preenchido.", {"Ok"} )
		lRet := .F.
	endif

	if lRet .and. Len( aCols ) == 1
		oDlgRepl := MSDIALOG():Create()
		oDlgRepl:cName := "oDlgRepl"
		oDlgRepl:cCaption := "Replicar parcelas"
		oDlgRepl:nLeft := 0
		oDlgRepl:nTop := 0
		oDlgRepl:nWidth := 326
		oDlgRepl:nHeight := 161
		oDlgRepl:lShowHint := .F.
		oDlgRepl:lCentered := .F.
		
		oGrp := TGROUP():Create(oDlgRepl)
		oGrp:cName := "oGrp"
		oGrp:nLeft := 4
		oGrp:nTop := 4
		oGrp:nWidth := 312
		oGrp:nHeight := 93
		oGrp:lShowHint := .F.
		oGrp:lReadOnly := .F.
		oGrp:Align := 0
		oGrp:lVisibleControl := .T.
		
		oSay3 := TSAY():Create(oDlgRepl)
		oSay3:cName := "oSay3"
		oSay3:cCaption := "Para replicar automaticamente esta configura็ใo, informe"
		oSay3:nLeft := 10
		oSay3:nTop := 10
		oSay3:nWidth := 300
		oSay3:nHeight := 17
		oSay3:lShowHint := .F.
		oSay3:lReadOnly := .F.
		oSay3:Align := 0
		oSay3:lVisibleControl := .T.
		oSay3:lWordWrap := .F.
		oSay3:lTransparent := .F.
		
		oSay4 := TSAY():Create(oDlgRepl)
		oSay4:cName := "oSay4"
		oSay4:cCaption := "a quantidade de parcelas que deseja utilizar"
		oSay4:nLeft := 10
		oSay4:nTop := 27
		oSay4:nWidth := 300
		oSay4:nHeight := 17
		oSay4:lShowHint := .F.
		oSay4:lReadOnly := .F.
		oSay4:Align := 0
		oSay4:lVisibleControl := .T.
		oSay4:lWordWrap := .F.
		oSay4:lTransparent := .F.
		
		oQuant := TGET():Create(oDlgRepl)
		oQuant:cName := "oQuant"
		oQuant:cCaption := "1"
		oQuant:nLeft := 76
		oQuant:nTop := 62
		oQuant:nWidth := 64
		oQuant:nHeight := 21
		oQuant:lShowHint := .F.
		oQuant:lReadOnly := .F.
		oQuant:Align := 0
		oQuant:cVariable := "nQuant"
		oQuant:bSetGet := {|u| If(PCount()>0,nQuant:=u,nQuant) }
		oQuant:lVisibleControl := .T.
		oQuant:lPassword := .F.
		oQuant:Picture := "@E 999"
		oQuant:lHasButton := .F.
		
		oSay6 := TSAY():Create(oDlgRepl)
		oSay6:cName := "oSay6"
		oSay6:cCaption := "Quantidade:"
		oSay6:nLeft := 10
		oSay6:nTop := 64
		oSay6:nWidth := 65
		oSay6:nHeight := 17
		oSay6:lShowHint := .F.
		oSay6:lReadOnly := .F.
		oSay6:Align := 0
		oSay6:lVisibleControl := .T.
		oSay6:lWordWrap := .F.
		oSay6:lTransparent := .F.
		
		oBtnOk := SBUTTON():Create(oDlgRepl)
		oBtnOk:cName := "oBtnOk"
		oBtnOk:nLeft := 200
		oBtnOk:nTop := 100
		oBtnOk:nWidth := 52
		oBtnOk:nHeight := 22
		oBtnOk:lShowHint := .F.
		oBtnOk:lReadOnly := .F.
		oBtnOk:Align := 0
		oBtnOk:lVisibleControl := .T.
		oBtnOk:nType := 1
		oBtnOk:bAction := {|| nOpcA := 1, oDlgRepl:End() }
		
		oBtnCancel := SBUTTON():Create(oDlgRepl)
		oBtnCancel:cName := "oBtnCancel"
		oBtnCancel:nLeft := 260
		oBtnCancel:nTop := 100
		oBtnCancel:nWidth := 52
		oBtnCancel:nHeight := 22
		oBtnCancel:lShowHint := .F.
		oBtnCancel:lReadOnly := .F.
		oBtnCancel:Align := 0
		oBtnCancel:lVisibleControl := .T.
		oBtnCancel:nType := 2
		oBtnCancel:bAction := {|| oDlgRepl:End() }
		
		oDlgRepl:Activate()
	
		if nOpcA == 1 .and. nQuant > 1
			for i := 2 to nQuant
				aAdd( aCols, aClone(aCols[1]) )
				GDFieldPut( "JF7_PARCEL", StrZero( i, TamSX3("JF7_PARCEL")[1] ), len(aCols) )
			next i
			oGetDados:oBrowse:Refresh()
		endif
	endif
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC585TOk  บAutor  ณRafael Rodrigues    บ Data ณ  11/19/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao da tela                                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC585TOk()
Local lRet		:= .T.
Local nPerTot	:= 0
Local nValTot	:= 0
Local nQtdLin	:= 0
Local i

for i := 1 to len( aCols )
	if !GDDeleted(i)
		if GDFieldGet("JF7_TIPINT",i) $ "1|2|4" // 1=Uteis;2=Corridos;3=Ultimo dia do mes;4=Nenhum
			if GDFieldGet("JF7_DIACOB",i) == 0 .and. GDFieldGet("JF7_INTERV",i) == 0
				Aviso(STR0014, STR0015 + GDFieldGet("JF7_PARCEL",i)+".", {"Ok"} ) //"Problema"###"Informe o dia de cobran็a ou o intervalo para a parcela "###"."
				Return .F.
			endif
		endif
		
		nQtdLin++
		nPerTot+= GDFieldGet("JF7_PERPAR",i)
		nValTot+= GDFieldGet("JF7_VALPAR",i)
	endif
next i

if nQtdLin == 0
	Aviso("Problema", "No mํnimo uma parcela deve ser definida no parcelamento padrใo.", {"Ok"} )
	lRet := .F.
elseif nQtdLin > M->JF6_PARMAX
	Aviso("Problema", "O parcelamento padrใo possui mais parcelas que o parcelamento mแximo permitido!",{"Ok"} )
	lRet := .F.
//elseif nValTot <> M->JF6_VALTOT
//	Aviso("Problema", "O valor total do parcelamento padrใo nใo corresponde ao valor total da forma de pagamento. Corrija os valores informados.", {"Ok"} )
//	lRet := .F.
//elseif nPerTot > 100
//	Aviso("Problema", "A soma de percentuais do parcelamento padrใo nใo totaliza 100%. Corrija os valores informados.", {"Ok"} )
//	lRet := .F.
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC585Dia  บAutor  ณRafael Rodrigues    บ Data ณ  11/19/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao dos campos de vencimento e intervalo              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC585Dia()
Local lRet := .T.
Local aCmb := {}

if "JF7_DIACOB" $ ReadVar()
	if &(ReadVar()) <> 0 .and. GDFieldGet("JF7_TIPINT") == "3"
		GDFieldPut("JF7_TIPINT", "4")
		GDFieldPut("JF7_INTERV", 0)
	elseif &(ReadVar()) <> 0
		GDFieldPut("JF7_INTERV", 0)
	endif
elseif "JF7_TIPINT" $ ReadVar()
	if &(ReadVar()) == "3" //Tipos de intervalo 3 (Ultimo dia do mes) ficam com o Intervalo e Dia de Cobranca zerados
		GDFieldPut("JF7_DIACOB", 0)
		GDFieldPut("JF7_INTERV", 0)
	elseif &(ReadVar()) == "4" //Tipos de intervalo 4 (Nenhum) fica com o intervalo zerado
		GDFieldPut("JF7_INTERV", 0)
	endif
elseif "JF7_INTERV" $ ReadVar()
	if &(ReadVar()) <> 0
		GDFieldPut("JF7_DIACOB", 0)
	endif
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX  บAutor  ณRafael Rodrigues    บ Data ณ  11/19/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria os dados de dicionario pertinentes a servicos.         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX()

SXB->( dbSetOrder(1) )
if SXB->( !dbSeek( "JI7" ) )
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "JI7"
	SXB->XB_TIPO	:= "1"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "DB"
	SXB->XB_DESCRI	:= "Servicos Educacionais"
	SXB->XB_DESCSPA	:= "Servicos Educacionais"
	SXB->XB_DESCENG	:= "Servicos Educacionais"
	SXB->XB_CONTEM	:= "JI7"
	SXB->XB_WCONTEM	:= "JI7"
	SXB->( msUnlock() )

	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "JI7"
	SXB->XB_TIPO	:= "2"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "02"
	SXB->XB_DESCRI	:= "Descricao"
	SXB->XB_DESCSPA	:= "Descricao"
	SXB->XB_DESCENG	:= "Descricao"
	SXB->XB_CONTEM	:= ""
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "JI7"
	SXB->XB_TIPO	:= "2"
	SXB->XB_SEQ		:= "02"
	SXB->XB_COLUNA	:= "01"
	SXB->XB_DESCRI	:= "Codigo"
	SXB->XB_DESCSPA	:= "Codigo"
	SXB->XB_DESCENG	:= "Codigo"
	SXB->XB_CONTEM	:= ""
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )

	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "JI7"
	SXB->XB_TIPO	:= "3"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "01"
	SXB->XB_DESCRI	:= "Cadastra novo"
	SXB->XB_DESCSPA	:= "Cadastra novo"
	SXB->XB_DESCENG	:= "Cadastra novo"
	SXB->XB_CONTEM	:= "01"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "JI7"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "01"
	SXB->XB_DESCRI	:= "Descricao"
	SXB->XB_DESCSPA	:= "Descricao"
	SXB->XB_DESCENG	:= "Descricao"
	SXB->XB_CONTEM	:= "JI7_DESSER"
	SXB->XB_WCONTEM	:= "JI7_DESSER"
	SXB->( msUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "JI7"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "02"
	SXB->XB_DESCRI	:= "Codigo"
	SXB->XB_DESCSPA	:= "Codigo"
	SXB->XB_DESCENG	:= "Codigo"
	SXB->XB_CONTEM	:= "JI7_CODSER"
	SXB->XB_WCONTEM	:= "JI7_CODSER"
	SXB->( msUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "JI7"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "02"
	SXB->XB_COLUNA	:= "02"
	SXB->XB_DESCRI	:= "Descricao"
	SXB->XB_DESCSPA	:= "Descricao"
	SXB->XB_DESCENG	:= "Descricao"
	SXB->XB_CONTEM	:= "JI7_DESSER"
	SXB->XB_WCONTEM	:= "JI7_DESSER"
	SXB->( msUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "JI7"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "02"
	SXB->XB_COLUNA	:= "01"
	SXB->XB_DESCRI	:= "Codigo"
	SXB->XB_DESCSPA	:= "Codigo"
	SXB->XB_DESCENG	:= "Codigo"
	SXB->XB_CONTEM	:= "JI7_CODSER"
	SXB->XB_WCONTEM	:= "JI7_CODSER"
	SXB->( msUnlock() )

	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "JI7"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= ""
	SXB->XB_DESCRI	:= "Codigo"
	SXB->XB_DESCSPA	:= "Codigo"
	SXB->XB_DESCENG	:= "Codigo"
	SXB->XB_CONTEM	:= "JI7->JI7_CODSER"
	SXB->XB_WCONTEM	:= "JI7->JI7_CODSER"
	SXB->( msUnlock() )

	SX7->( dbSetOrder(1) )
	if SX7->( !dbSeek( "JF6_CODSER001" ) )
		RecLock("SX7",.T.)
		SX7->X7_CAMPO	:= "JF6_CODSER"
		SX7->X7_SEQUENC	:= "001"
		SX7->X7_REGRA	:= "JI7_DESSER"
		SX7->X7_CDOMIN	:= "JF6_DESSER"
		SX7->X7_TIPO	:= "P"
		SX7->X7_SEEK	:= "S"
		SX7->X7_ALIAS	:= "JI7"
		SX7->X7_ORDEM	:= 1
		SX7->X7_CHAVE	:= "xFilial('JI7')+M->JF6_CODSER"
		SX7->X7_CONDIC	:= ""
		SX7->X7_PROPRI	:= "S"
		SX7->( msUnlock() )
		
		SX3->( dbSetOrder(2) )
		if SX3->( dbSeek( "JF6_CODSER" ) ) .and. SX3->X3_TRIGGER <> "S"
			RecLock("SX3",.F.)
			SX3->X3_TRIGGER := "S"
			SX3->( msUnlock() )
		endif
	endif
endif

SX3->( dbSetOrder(2) )
if SX3->( dbSeek( "JIX_PERLET" ) ) .and. SX3->X3_F3 <> "JAR001"
	RecLock("SX3",.F.)
	SX3->X3_F3 := "JAR001"
	SX3->( msUnlock() )
endif

if SX3->( dbSeek( "JIX_HABILI" ) ) .and. SX3->X3_F3 <> "JAR002"
	RecLock("SX3",.F.)
	SX3->X3_F3 := "JAR002"
	SX3->( msUnlock() )
endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ AC585Cur ณ Autor ณ Rafael Rodrigues      ณ Data ณ 26/12/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ            
ฑฑณDescrio ณ Relacionamento de cursos x forma de pagamento        	  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Gestao Educacional                                         ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function AC585Cur(cAlias, nReg, nOpc)
Local oDlgCur                      				// Janela de dados
Local aExibe    	:= {"JF6_CODFOR","JF6_DESFOR"}	// Campos a serem exibidos na Enchoice()
Local nOpca     	:= 0  							// Recebe o valor de saida da DIALOG - Quando "1" operacao foi confirmada
Local nInd			:= 0

Local aColsAnt		:= aClone(aCols)
Local aHeaderAnt	:= aClone(aHeader)
Local aGetsAnt  	:= aClone(aGets)				// Salva aGets referente a tela de Cursos
Local aTelaAnt		:= aClone(aTela)				// Salva aTelas referente a tela de Cursos
Local nAnt			:= n

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Definicao de variaveis Privates   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private oGetCur
Private aTela[0][0]
Private aGets[0]

oGetDados:oBrowse:lDisablePaint := .T.

aHeader := aClone(aHeaderCur)
aCols   := aClone(aColsCur)
n := 1

ACAMemory("JIX")

DEFINE MSDIALOG oDlgCur TITLE "Formas de pagamento x Cursos" From 9,0 to 28,80 OF oMainWnd
	EnChoice(cAlias,nReg,2,,,,aExibe,{15,1,38,315},,3,,,,,,.T.)
	oGetCur := MsGetDados():New(40,1,143,315,nOpc,"AC585CLOk","AC585CTOk",,.T.)
ACTIVATE MSDIALOG oDlgCur ON INIT EnchoiceBar(oDlgCur,{|| If(oGetCur:TudoOk(),(nOpca:=1,oDlgCur:End()),nOpca := 0)},{||nOpca := 0,oDlgCur:End()}) 

if nOpca == 1 //Atualiza o Array dos cursos
	aHeaderCur := aClone(aHeader)
	aColsCur   := aClone(aCols)
endif

aCols      := aClone(aColsAnt)
aHeader    := aClone(aHeaderAnt)
aGets      := aClone(aGetsAnt)
aTela      := aClone(aTelaAnt)
n          := nAnt

oGetDados:oBrowse:lDisablePaint := .F.
oGetDados:oBrowse:Refresh()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA585   บAutor  ณMicrosiga           บ Data ณ  12/26/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC585CLOk()
Local lRet := .T.
Local i

for i := 1 to len( aCols )
	//Verifica se os campos obrigatorios foram preenchidos
	lRet := GdNoEmpty( { "JIX_CODCUR", "JIX_PERLET", "JIX_VALOR" }, n )
	
	if !lRet
		exit
	endif
	
	if i <> n .and. GDFieldGet("JIX_CODCUR",n)+GDFieldGet("JIX_PERLET",n)+GDFieldGet("JIX_HABILI",n) == GDFieldGet("JIX_CODCUR",i)+GDFieldGet("JIX_PERLET",i)+GDFieldGet("JIX_HABILI",i)
		Aviso( "Dado jแ existe", "O curso + perํodo letivo + habilita็ใo informados jแ possuem amarra็ใo com esta forma de pagamento.", {"Ok"} )
		lRet := .F.
	endif
next i
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA585   บAutor  ณMicrosiga           บ Data ณ  12/26/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC585CTOk()
Local lRet := .T.
Local nInd := 0

for nInd:=1 to len(aCols)
	//Verifica se os campos obrigatorios foram preenchidos
	lRet := GdNoEmpty( { "JIX_CODCUR", "JIX_PERLET", "JIX_VALOR" }, nInd )
	
	if !lRet
		exit
	endif
	
next nInd

Return lRet
                         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MenuDEF  บ Autor ณKaren Honda         บ Data ณ05/05/2009   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Implementa menu funcional                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Menus                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MenuDef()

Local   aRotina 	:= 	{ 	{ STR0002, "AxPesqui", 0, 1},; //"Pesquisar"
						  	{ STR0003, "AC585Man", 0, 2},; 	//"Visualizar"
					  	  	{ STR0004, "AC585Man", 0, 3},; 	//"Incluir"
					  	  	{ STR0005, "AC585Man", 0, 4},; 	//"Alterar"
					  	  	{ STR0006, "AC585Man", 0, 5},; 	//"Excluir"
					  	  	{ STR0007, "AC585Man", 0, 6} }  //"Duplicar"


Return aRotina