#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACAC060  º Autor ³ Alessandro Eric    º Data ³  09/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Visualizar as informações de Log de liberação.             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GE                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAC060

Private cCadastro := "Consulta do Log de Liberação"
Private aRotina := { {"Pesquisar" ,"AxPesqui",0,1} ,;
                     {"Visualizar","ACAC061",0,2} }
Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock
Private cString := "JE1"

dbSelectArea("JE1")
dbSetOrder(1)

dbSelectArea(cString)
mBrowse( 6,1,22,75,cString)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACAC061  º Autor ³ Alessandro Eric    º Data ³  09/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Modelo 2 para vizualização dos registros do aluno.         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GE                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAC061(nReg, nOpc)
Local aArea := GetArea()
Local oDlg 		         						   							// Janela de dados
Local cCpoVar := ""		 													// Campos para criacao de variaveis de memoria
Local aExibe  := {"JA2_NUMRA","JA2_NOME"}									// Campos exibidos na Enchoice()
Local aAltera := {}															// Campo editavel da Enchoice()
Local cCampos := "JE1_TIPO|JE1_CURVIG|JE1_DCURSO|JE1_PERLET|JE1_HABILI|JE1_DHABIL|JE1_TURMA|JE1_USER|JE1_NOMEU|JE1_DTLIB|JE1_HORLIB|JE1_DISCIP|JE1_DDISCI|JE1_MOTIVO"					// Campos a serem exibidos na GetDados
Local cAlias := "JE1"
Local nUsado := 0
Local nCnt   := 0
Private aSize	  := MsAdvSize(,.F.,430)
Private aTela[0][0]
Private aGets[0]
Private oGetd
Private aHeader := {}
Private aCols := {}
Private aPosObj   := {} 
Private aObjects  := {} 
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario

	nOpc := 2
	AAdd( aObjects, { 315,  70, .T., .T. } )
	AAdd( aObjects, { 100, 100, .T., .T. } )

	aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 } 
	aPosObj := MsObjSize( aInfo, aObjects ) 

	dbSelectArea("SX3")
	MsSeek(cAlias)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera o aHeader para os campos da GetDados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !Eof() .And. (x3_arquivo == cAlias)
		
		If X3USO(x3_usado) .And. cNivel >= x3_nivel .and. Trim(x3_Campo)$cCampos .and. !(Trim(x3_Campo) == "JE1_NOME")
		
			nUsado++
			
			Aadd(aHeader,{ alltrim( X3Titulo() ), x3_campo, x3_picture,;
				x3_tamanho, x3_decimal, x3_valid,;
				x3_usado, x3_tipo, x3_arquivo, x3_context } )
		EndIf
		dbSkip()
	Enddo

	cQuery := "SELECT JE1.JE1_TIPO, JE1.JE1_NUMRA, JE1.JE1_CURVIG, JE1.JE1_PERLET, JE1.JE1_HABILI, JE1.JE1_TURMA, JE1.JE1_USER, JE1.JE1_DTLIB, JE1.JE1_HORLIB, JE1.JE1_CODMOT, JE1.JE1_DISCIP "
	cQuery += " FROM " + RetSqlName("JE1") + " JE1 WHERE JE1.JE1_FILIAL = '" + xFilial("JE1") + "' AND D_E_L_E_T_ = ' ' AND JE1.JE1_NUMRA = '" + JE1->JE1_NUMRA + "'
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "Query", .F., .F. )
	TCSetField("Query", "JE1_DTLIB", "D")                              

	dbGoTop()
	
	While !Eof()

		Aadd( aCols, Array( Len( aHeader ) + 1 ) )
		For nCnt := 1 To Len( aHeader )
			aCols[len(aCols),nCnt] := CriaVar( aHeader[nCnt,2] )
		Next nCnt
		aCols[len(aCols),Len(aHeader)+1] := .F.
		GdFieldPut("JE1_TIPO"  ,Query->JE1_TIPO  ,len(aCols))
		GdFieldPut("JE1_CURVIG",Query->JE1_CURVIG,len(aCols))
		GdFieldPut("JE1_PERLET",Query->JE1_PERLET,len(aCols))
		GdFieldPut("JE1_HABILI",Query->JE1_HABILI,len(aCols))
		GdFieldPut("JE1_TURMA" ,Query->JE1_TURMA ,len(aCols))
		GdFieldPut("JE1_USER"  ,Query->JE1_USER  ,len(aCols))
		GdFieldPut("JE1_DTLIB" ,Query->JE1_DTLIB ,len(aCols))
		GdFieldPut("JE1_HORLIB",Query->JE1_HORLIB,len(aCols))
		GdFieldPut("JE1_DISCIP",Query->JE1_DISCIP,len(aCols))
		GdFieldPut("JE1_NOMEU" ,UsrRetName(Query->JE1_USER),len(aCols))
		GdFieldPut("JE1_MOTIVO",MSMM(Query->JE1_CODMOT),len(aCols))
		dbSkip()
	Enddo
	dbCloseArea()
	dbSelectArea("JA2")
	dbSetOrder(1)
	dbSeek(xFilial("JA2")+JE1->JE1_NUMRA)

	dbSelectArea("JE1")

	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	
	EnChoice( "JA2","0",nOpc,,,,aExibe, aPosObj[1], aAltera, nOpc)
	
	oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,.T.,.T.,,.T.)

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| oDlg:End()},{||oDlg:End()})

	RestArea(aArea)
Return