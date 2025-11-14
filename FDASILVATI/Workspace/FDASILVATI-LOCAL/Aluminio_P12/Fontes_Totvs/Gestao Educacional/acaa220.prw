#Include "ACAA220.ch"
#Include "PROTHEUS.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA220   ºAutor  ³Gustavo Henrique    º Data ³  04/12/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Configurador de Requerimentos								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA220()

Local aCores 	:=	{;
					{ "JBF_VERATU == '1'", "BR_VERDE"		},;		// Versao atual do Requerimento
					{ "JBF_VERATU == '2'", "BR_VERMELHO"	} }		// Versao antiga do Requerimento

Private aRotina := MenuDef() //Implementa menu funcional

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

					
//Ajuste dos Dicionarios
AjustaSx()					

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³É necessária a abertura dos arquivos pois no momento da instação do ³
//³Protheus o sistema não estava criando os dados na tabela JBF e JBG  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CursorWait()
dbSelectArea( "JBF" )                            
dbSelectArea( "JBG" )                            
dbSelectArea( "JC3" )                            
CursorArrow()

ACmBrowse( 6, 1,22,75,"JBF",,,,,,aCores )        

Return                                    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACA220Inc ºAutor  ³Gustavo Henrique    º Data ³  04/12/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inclusão de Configuracoes de Requerimentos                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ACA220Inc( ExpC1, ExpN1, ExpN2 )                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: Alias do cabecalho da Conf. do Requerimento          º±±
±±º          ³ExpN1: Recno do cabecalho da Conf. do Requerimento          º±±
±±º          ³ExpN2: Opcao do arotina                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA220                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA220Inc( cAlias, nReg, nOpc )

Local oMainWnd
Local oDlg
Local oMsMGet

Local aSize		:= MsAdvSize(, .F., 430 )              
Local aPosObj1	:= {}
Local aPosObj2  := {}
Local aPosObj3  := {}
Local aInfo		:= {}
Local aObjects	:= {}
Local aButtons	:= {}

Local cCampo
Local cDoc
Local cCadastro := STR0008	// Configurador de Requerimentos
Local cCodigo   := ""		// Codigo do requerimento, dependendo se selecionar Inclusao ou Nova versao/Duplicar
Local cVersao   := ""		// Versao do requerimento, dependendo se selecionar Inclusao ou Nova versao/Duplicar

Local nCont                                                
Local nUsado	:= 0
Local nOpcA		:= 0

Local lInclui
Local nSaveSX8  := GetSX8Len()
Local oGetDados
Local nA        := 0
Local cCodNV := JBF->JBF_COD
Local cVerNV := JBF->JBF_VERSAO

Private lRefresh:= .T.
//Private oGetDados

Private aHeader		:= {}
Private aCols		:= {}
Private aHeadClon := {}, aColsClon := {}
Private aHeadClon2 := {}, aColsClon2 := {}
Private aHeaderJC3	:= {}
Private aColsJC3	:= {}
Private aHeaderJD5	:= {}
Private aColsJD5	:= {}
Private nLinJBG		:= 1

Private aTela[0][0]
Private aGets[0]

Private nN_aux     := 0
Private nN_aux2    := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a configuracao jah tem algum requerimento 		 ³
//³ associado, se existir nao permite excluir nem alterar        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 4 .or. nOpc == 5
	If nOpc == 4 .and. JBF->JBF_VERATU # "1"
		Help(" ",1,"ACAA220_05")
		Return( .F. )
	Else
		JBH->( dbSetOrder( 4 ) )
		If JBH->( dbSeek( xFilial( "JBH" ) + JBF->( JBF_COD + JBF_VERSAO ) ) )
			If nOpc == 4
				// Esta configuracao nao pode ser alterada!
				// Verifique se existe algum requerimento para esta configuracao.
				Help(" ",1,"ACAA220_03")
			ElseIf nOpc == 5
				// Esta configuracao nao pode ser excluida!
				// Verifique se existe algum requerimento para esta configuracao.
				Help(" ",1,"ACAA220_02")
			EndIf
			Return( .F. )
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Divide a tela horizontalmente area da Enchoice e da GetDados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aObjects, { 200, 200, .T., .T. })			// Enchoice
aAdd( aObjects, { 130, 130, .T., .T. })			// Botoes e Getdados
                                              
aInfo 	 := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 1, 1 }
aPosObj1 := MsObjSize( aInfo, aObjects, .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Divide a tela verticalmente para os botoes da barra lateral  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aObjects := {}
aAdd( aObjects, { 015, 100, .F., .T., .F. } )	// Botoes
aAdd( aObjects, { 100, 100, .T., .T., .F. } )	// Getdados

aInfo 	 := { aPosObj1[2,2], aPosObj1[2,1], aPosObj1[2,4], aPosObj1[2,3], 1, 1 }
aPosObj2 := MsObjSize( aInfo, aObjects, .F.,.T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Divide os botoes verticalmente com a MsGetDados              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aObjects:= {}
aAdd( aObjects, { 25,  25, .F., .F., .T. } )	// Botao para mover acima
aAdd( aObjects, { 25,  25, .F., .F., .T. } )	// Botao para mover abaixo

aInfo    := { aPosObj2[1,2], aPosObj2[1,1], aPosObj2[1,4], aPosObj2[1,3], 0, 0 }
aPosObj3 := MsObjSize( aInfo, aObjects, .F. , .F. )

lInclui := (nOpc == 3)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis da a MsMGet para cadastro do Configurador de Requerimentos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("JBF")
While ( !Eof() .And. SX3->X3_ARQUIVO == "JBF" )
	If x3uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL
		cCampo := SX3->X3_CAMPO
		If	( SX3->X3_CONTEXT == "V"  .Or. lInclui )
			M->&(cCampo) := CriaVar(SX3->X3_CAMPO)
		Else    
			If AllTrim( cCampo ) == "JBF_COD"
				If nOpc == 6		//	Duplicar
					M->&(cCampo) := GetSX8Num( "JBF", "JBF_COD" )
				Else				//	Nova Versao e outras opcoes
					M->&(cCampo) := JBF->(FieldGet(FieldPos(SX3->X3_CAMPO)))
				EndIf
            ElseIf AllTrim( cCampo ) == "JBF_VERSAO"
				If nOpc == 6		//	Duplicar
					M->&(cCampo) := "01"
				ElseIf nOpc == 7	//	Nova Versao
					M->&(cCampo) := SomaIt( JBF->JBF_VERSAO )
				Else	
					M->&(cCampo) := JBF->(FieldGet(FieldPos(SX3->X3_CAMPO)))
				EndIf
			Else
				M->&(cCampo) := JBF->(FieldGet(FieldPos(SX3->X3_CAMPO)))
			EndIf
		EndIf
	EndIf
	DbSelectArea("SX3")
	DbSkip()
EndDo
   
// Seta codigo e versao do requerimento para posicionar departamentos e script
cCodigo := If( nOpc # 3, JBF->JBF_COD   , M->JBF_COD    )
cVersao := If( nOpc # 3, JBF->JBF_VERSAO, M->JBF_VERSAO )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta o aCols e aHeader para os itens do Configurador de Requerimentos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("JBG")

While !Eof() .and. SX3->X3_ARQUIVO == "JBG"
	If X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL
        nUsado++
        Aadd(aHeader,{Trim(X3Titulo()),;
                      SX3->X3_CAMPO,;
                      SX3->X3_PICTURE,;
                      SX3->X3_TAMANHO,;
                      SX3->X3_DECIMAL,;
                      SX3->X3_VALID,;
                      "",;
                      SX3->X3_TIPO,;
                      "",;
                      "" })
	EndIf
	DbSkip()
End

JBJ->(dbSetOrder(1))                 
dbSelectArea( "JBG" )                            
dbSetOrder( 1 ) 
If dbSeek( xFilial( "JBG" ) + cCodigo + cVersao )
	Do While ! EoF() .and. JBG_FILIAL == xFilial( "JBG" ) .and. JBG_COD == cCodigo .and. JBG_VERSAO == cVersao
		Aadd(aCols,Array(nUsado+1))
		For nCont := 1 To nUsado
			If AllTrim(aHeader[nCont][2]) == "JBG_PROCES"
				aCols[Len(aCols)][nCont] := MSMM( JBG->JBG_MEMO1 )
			Else	
				aCols[Len(aCols)][nCont] := FieldGet(FieldPos(aHeader[nCont][2]))			
			EndIf
		Next nCont
		aCols[Len(aCols)][nUsado+1] := .F.
		dbSkip()
	EndDo		
Else
	Aadd(aCols,Array(nUsado+1))
	For nCont := 1 To nUsado
		If AllTrim(aHeader[nCont][2]) == "JBG_ORDEM"
			aCols[1][nCont] := '01'
		Else
		    aCols[1][nCont] := CriaVar(aHeader[nCont][2])
		EndIf
	Next nCont
	aCols[1][nUsado+1] := .F.
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta o aCols e aHeader para o Script do Requerimento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nUsado := 0

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("JC3")

While !Eof() .and. SX3->X3_ARQUIVO == "JC3"
	If X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL
        nUsado++
        Aadd(aHeaderJC3,{Trim(X3Titulo()),;
	                      SX3->X3_CAMPO,;
    	                  SX3->X3_PICTURE,;
        	              SX3->X3_TAMANHO,;
            	          SX3->X3_DECIMAL,;
                	      SX3->X3_VALID,;
	                      "",;
    	                  SX3->X3_TIPO,;
        	              "",;
            	          "" })
	EndIf
	dbSkip()	
EndDo

dbSelectArea( "JC3" ) 
dbSetOrder( 1 ) 
If dbSeek( xFilial( "JC3" ) + cCodigo + cVersao )
	Do While ! EoF() .and. JC3_FILIAL == xFilial( "JC3" ) .and. JC3_COD == cCodigo .and. JC3_VERSAO == cVersao
		Aadd(aColsJC3,Array(nUsado+1))
		For nCont := 1 To nUsado
			aColsJC3[Len(aColsJC3)][nCont] := FieldGet(FieldPos(aHeaderJC3[nCont][2]))
		Next nCont
		aColsJC3[Len(aColsJC3)][nUsado+1] := .F.
		dbSkip()
	EndDo		
Else
	Aadd(aColsJC3,Array(nUsado+1))
	For nCont := 1 To nUsado
		If AllTrim(aHeaderJC3[nCont][2]) == "JC3_SEQ"
			aColsJC3[1][nCont] := '01'
		Else
		    aColsJC3[1][nCont] := CriaVar(aHeaderJC3[nCont][2])
		EndIf
	Next nCont
	aColsJC3[1][nUsado+1] := .F.
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta o aCols e aHeader para Documentos X Requerimento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nUsado := 0

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("JD5")

While !Eof() .and. SX3->X3_ARQUIVO == "JD5"
	If X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL
        nUsado++
        Aadd(aHeaderJD5,{Trim(X3Titulo()),;
	                      SX3->X3_CAMPO,;
    	                  SX3->X3_PICTURE,;
        	              SX3->X3_TAMANHO,;
            	          SX3->X3_DECIMAL,;
                	      SX3->X3_VALID,;
	                      "",;
    	                  SX3->X3_TIPO,;
        	              "",;
            	          "" })
	EndIf
	dbSkip()	
EndDo

dbSelectArea( "JD5" ) 
dbSetOrder( 1 ) 
If dbSeek( xFilial( "JD5" ) + cCodigo + cVersao )
	Do While ! EoF() .and. JD5_FILIAL == xFilial( "JD5" ) .and. JD5_COD == cCodigo .and. JD5_VERSAO == cVersao
		Aadd(aColsJD5,Array(nUsado+1))
		For nCont := 1 To nUsado
			If AllTrim(aHeaderJD5[nCont][2]) == "JD5_DDOC"                                  
				aColsJD5[Len(aColsJD5)][nCont] := Tabela("F0",cDoc,.F.)
			Else
				aColsJD5[Len(aColsJD5)][nCont] := FieldGet(FieldPos(aHeaderJD5[nCont][2]))
				If AllTrim(aHeaderJD5[nCont][2]) == "JD5_DOC"
					cDoc := aColsJD5[Len(aColsJD5)][nCont]
				EndIf	
			EndIf	
		Next nCont
		aColsJD5[Len(aColsJD5)][nUsado+1] := .F.
		dbSkip()
	EndDo		
Else
	Aadd(aColsJD5,Array(nUsado+1))
	For nCont := 1 To nUsado
	    aColsJD5[1][nCont] := CriaVar(aHeaderJD5[nCont][2])
	Next nCont
	aColsJD5[1][nUsado+1] := .F.
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao dos botoes da EnchoiceBar ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aButtons, { 'sduprop',  {|| Aca220Scp( nOpc ) }, STR0011 , STR0011 } )	// Script
aAdd( aButtons, { 'PROJETPMS', {|| Aca220Doc( nOpc ) }, STR0016 , STR0024 } )	// Documentos - "Docum."

If TCCanOpen(RetSqlName("JDZ"))
	aAdd( aButtons, { 'NOTE'	  , {|| Aca220Cond( cAlias, nReg, nOpc ) }, STR0029 , STR0028 } )	// Condição de Pagamento - "Cond Pgto"
	
	if JDZ->(DBSEEK( xFilial("JDZ") + M->JBF_COD + M->JBF_VERSAO)) .Or. JDZ->(dbSeek( xFilial("JDZ") + cCodNV + cVerNV))
		SX3->( DbGoTop()     )
		SX3->( DbSetOrder(1) )
		SX3->( MsSeek('JDZ') )
		While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == 'JDZ'
			If	X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .and. SX3->X3_CAMPO <> "JDZ_COD" .and. SX3->X3_CAMPO <> "JDZ_VERSAO"
				Aadd(	aHeadClon2, { AllTrim( X3Titulo() ), AllTrim( SX3->X3_CAMPO ), SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID, SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT } )
			EndIf
			SX3->( DbSkip() )
		EndDo
	Endif
	If nOpc <> 3 //Incluir
		dbSelectArea('JDZ')
		dbSetOrder( 1 )
		if DBSEEK( xFilial("JDZ") + M->JBF_COD + M->JBF_VERSAO) .Or. JDZ->(dbSeek( xFilial("JDZ") + cCodNV + cVerNV))
			While !Eof() .And. JDZ_FILIAL  ==  xFilial("JDZ") .AND. (JDZ_COD == M->JBF_COD .OR. JDZ_COD == cCodNV)
				Aadd( aColsClon2, Array( Len( aHeadClon2 ) + 1 ) )
				For nA := 1 To Len( aHeadClon2 )
					If	aHeadClon2[nA,10] != "V"
						aColsClon2[Len( aColsClon2 ), nA] := FieldGet( FieldPos( aHeadClon2[nA,2] ) )
					Else
						aColsClon2[Len( aColsClon2 ), nA] := CriaVar( aHeadClon2[nA,2] )
					EndIf
					If AllTrim(aHeadClon2[nA][2]) == "JDZ_ITEM"
						aHeadClon2[1][nA] := "01"
					EndIf
				Next nA
	
				aColsClon2[Len( aColsClon2 ),Len( aHeadClon2 ) + 1] :=.F.
				
				dbSkip()
			EndDo
		endif
	
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gatilho para alimentar o campo virtual de descricao do grupo.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If nOpc <> 3 .And. !Empty(JBF->( FieldPos("JBF_DESGRP") ))
	M->JBF_DESGRP := Posicione("JH6",1,xFilial("JH6")+M->JBF_GRUPO,"JH6_DESCRI")
EndIf

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

@ aPosObj3[1,1]*2, aPosObj3[1,2] BTNBMP oBtn1 RESOURCE "VCUP"   SIZE aPosObj3[1,3], aPosObj3[1,4] ;
	OF oDlg PIXEL MESSAGE STR0014 ACTION A210Ordena( .T., nOpc ) DESIGN
@ aPosObj3[2,1]*2-25, aPosObj3[2,2] BTNBMP oBtn2 RESOURCE "VCDOWN" SIZE aPosObj3[2,3], aPosObj3[2,4] ;
	OF oDlg PIXEL MESSAGE STR0015 ACTION A210Ordena( .F., nOpc ) DESIGN

oMsMGet	  := MsMGet():New( cAlias, nReg, nOpc, , , , , aPosObj1[1], , 3, , , , , , .T. )

if nOpc == 2 .or. nOpc == 5
	oGetDados := MsGetDados():New( aPosObj2[2,1], aPosObj2[2,2], aPosObj2[2,3], aPosObj2[2,4], nOpc,"ACA220LOk","ACA220TOk",;
	"+JBG_ORDEM", .T.,,,,,,,,"A220NoDel()" )
else
	oGetDados := MsGetDados():New( aPosObj2[2,1], aPosObj2[2,2], aPosObj2[2,3], aPosObj2[2,4], nOpc,"ACA220LOk","ACA220TOk",;
	"+JBG_ORDEM", .T.,,,,,,,,"A220DelItem()" )
endif

ACTIVATE MSDIALOG oDlg ON INIT ;
	EnchoiceBar( oDlg, { || Iif(Obrigatorio(aGets,aTela) .And. oGetDados:TudoOk(),(nOpcA:=1,oDlg:End()),nOpcA:=0) },;
	{ || oDlg:End() }, , aButtons )

If nOpcA == 1 
	Begin Transaction
		ACA220Grava(nOpc,nSaveSX8)
	End Transaction
	
	If ExistBlock("AC220ATU")
		ExecBlock("AC220ATU",.F.,.F.,{JBF->JBF_COD,JBF->JBF_VERSAO})
	EndIf

Else
	RollBackSX8()	
EndIf                           

dbSelectArea( cAlias )

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA220Grava³ Autor ³ Gustavo Henrique      ³ Data ³ 06/12/01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua gravacao ou exclui dados referentes as tabelas 		³±±
±±³          ³JBF(Configuracao do Requerimento) e JBG(Itens da Configuracao ³±±
±±³          ³do Requerimento)     											³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA220Grava(nOpc)					    				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc = 3-Inclusao,4-Alteracao,5-Exclusao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA220	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³         ATUALIZACOES INCLUINDO AS CONDICOES DE PAGAMENTO.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador   ³ Data   ³   Motivo da Atualizacao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Carlos Queiroz³21/03/05³ Inclusao da rotina Cond.Pagto acionada por um   ³±±
±±³              ³        ³ novo botao na enchoice bar.				  	       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function ACA220Grava( nOpc, nSaveSX8 )

Local lRet       := .T.	// Conteudo de retorno 
Local lAtuDados  := .F.	// Define se efetua ou nao gravacao dos dados referentes ao aCols

Local nInd       := 0	// Indexador de laco For/Next
Local nPosCpo	 := 0	// Posicao do campo no aCols
Local nExc		 := 0	// Contador de itens excluidos
Local nCpo       := 0	// Indexador de laco For/Next para gravacao de campos
Local nLenCols	 := 0 	// Quantidade de itens do fluxo do requerimento
Local nCampos	 := 0	// Total de campos da tabela JBG
Local nPosDoc	 := aScan( aHeaderJD5, { |x| RTrim(x[2]) == "JD5_DOC" } )

Local aColsJBG   := {}
Local aHeaderJBG := {}

Local nCto := 0   //contador na gravação do acols do JDZ
Local nC

Local cCodNV := JBF->JBF_COD
Local cVerNV := JBF->JBF_VERSAO


If nOpc == 2	// Caso esteja visualizando retorna.
	Return .T.
EndIf
               
If nOpc # 5	// Exclusao
            
	// Nova versao, atualiza o status da versao atual.
	If nOpc == 7 
		RecLock( "JBF", .F. )
		JBF->JBF_VERATU	 := "2"
		MsUnlock()
	EndIf
    
	If nOpc == 4
		RecLock( "JBF", .F. )
	Else
		RecLock( "JBF", .T. )
	EndIf	
              
	JBF->JBF_FILIAL	 := xFilial( "JBF" )
	JBF->JBF_COD	 := M->JBF_COD
	JBF->JBF_VERSAO	 := M->JBF_VERSAO
	JBF->JBF_VERATU	 := "1"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava os campos genericos( Alteracao ou Inclusao) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nCampos := JBF->( FCount() )
	
	For nInd := 1 To nCampos
		If !AllTrim(Field(nInd)) $ "JBF_FILIAL|JBF_COD|JBF_VERSAO|JBF_VERATU" .and. Type( "M->"+(Field(nInd)) ) <> "U"
			FieldPut(nInd,&("M->"+(Field(nInd))))  
		EndIf	
	Next nInd

	While (GetSX8Len() > nSaveSX8)
		ConfirmSX8()
	End

	MsUnlock()

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclusao de registros e atualizacao de campos chaves ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nInd     := 0
nLenCols := Len(aCols)
dbSelectArea("JBG")		// Itens da Configuracao de Requerimentos
dbSetOrder(1)   		// Ordem: JBG_FILIAL + JBG_COD + JBG_VERSAO

For nInd := 1 To nLenCols
	
	// Se achou os itens, grava reordenando
	If dbSeek( xFilial("JBG") + M->JBF_COD + M->JBF_VERSAO + StrZero( nInd, 2 ) )
	
		RecLock("JBG",.F.)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nOpc == 5) .or. GDDeleted(nInd)
			dbDelete()
			MSMM(JBG_MEMO1,,,,2) 
			nExc++  
		Else
			lAtuDados := .T.
		EndIf        
		
	Else
	
		If !GDDeleted(nInd)
			RecLock("JBG",.T.)
			JBG->JBG_FILIAL  := xFilial("JBG")
			JBG->JBG_COD     := M->JBF_COD 
			JBG->JBG_VERSAO  := M->JBF_VERSAO
			lAtuDados := .T.
		Else
			nExc++			
		EndIf
                  
	EndIf
       
	If lAtuDados

		nCampos := JBG->( FCount() )

		For nCpo := 1 To nCampos
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava somente se o campo da estrutura existe no aCols³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If AllTrim(Field(nCpo))=="JBG_ORDEM"
				FieldPut(nCpo,StrZero(nInd-nExc,2))
			Else
				nPosCpo := GDFieldPos(Field(nCpo))
			Endif
	
			If nPosCpo > 0
				FieldPut(nCpo,aCols[nInd][nPosCpo])
			EndIf                                    
				
		Next nCpo
	        
		// Grava a descricao do processo
		If nOpc == 3		// Inclusao
			MSMM(,TamSx3("JBG_PROCES")[1],,aCols[nInd,GDFieldPos("JBG_PROCES")],1,,,"JBG","JBG_MEMO1")		
		Else
			MSMM(JBG->JBG_MEMO1,TamSx3("JBG_PROCES")[1],,aCols[nInd,GDFieldPos("JBG_PROCES")],1,,,"JBG","JBG_MEMO1")
		EndIf			
	                                          
		lAtuDados := .F.		

	EndIf
	
	MsUnlock()
	
Next nInd
	               
// Volta a ordem principal da tabela JBG
dbSetOrder( 1 )

// Guarda aCols da tabela JBG
aColsJBG	:= aClone( aCols )
aHeaderJBG	:= aClone( aHeader )
aCols		:= aClone( aColsJC3 )
aHeader		:= aClone( aHeaderJC3 )
nExc		:= 0

dbSelectArea("JC3")		// Script do Requerimento
dbSetOrder(1)   		// Ordem: Codigo do Tipo + Versao + Sequencia

For nInd := 1 To Len(aCols)

	If dbSeek( xFilial("JC3") + M->JBF_COD + M->JBF_VERSAO + StrZero( nInd, 2 ) )

		RecLock("JC3",.F.)
		    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nOpc == 5) .or. GDDeleted(nInd)
			dbDelete()
       	    nExc ++
       	Else
       		lAtuDados := .T.    
		EndIf

	Else

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclui se a linha do aCols nao estiver deletada e estiver com a pergunta ³
		//³preenchida.                                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !GDDeleted(nInd) 
			If ! Empty( aCols[nInd][GDFieldPos("JC3_PERG")] )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inclusao de registros e atualizacao de campos chaves ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("JC3",.T.)
				JC3->JC3_FILIAL := xFilial("JC3")
				JC3->JC3_COD    := M->JBF_COD 
				JC3->JC3_VERSAO := M->JBF_VERSAO
				JC3->JC3_SEQ    := StrZero(nInd-nExc,2)
				lAtuDados := .T.
			EndIf	
		Else		
			nExc++				
	    EndIf

	EndIf
	
	If lAtuDados

		nCampos := JC3->( FCount() )                                 

		For nCpo := 1 To nCampos
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava somente se o campo da estrutura existe no aCols³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If AllTrim(Field(nCpo))=="JC3_SEQ"
  	   			FieldPut(nCpo,StrZero(nInd-nExc,2))
   		    Else
				nPosCpo := GDFieldPos(Field(nCpo))
            Endif

			If nPosCpo > 0
				FieldPut(nCpo,aCols[nInd][nPosCpo])
			EndIf
		
		Next nCpo
		
		lAtuDados := .F.
		
	EndIf

	MsUnLock()

Next nInd

// Guarda aCols da tabela JBG
aColsJBG	:= aClone( aCols )
aHeaderJBG	:= aClone( aHeader )
aCols		:= aClone( aColsJD5 )
aHeader		:= aClone( aHeaderJD5 )
nExc		:= 0

// Verifica se eh alteracao e deixou em branco o codigo do grupo de documentos
If Altera .and. Empty( M->JBF_GRPDOC )
	For nInd := 1 to Len( aCols )
		aCols[nInd][Len(aHeader)+1] := .T.
	Next nInd
EndIf

dbSelectArea("JD5")		// Documentos X Requerimento
dbSetOrder(1)   		// Ordem: Codigo do Tipo + Versao + Documento

For nInd := 1 To Len(aCols)

	If dbSeek( xFilial("JD5") + M->JBF_COD + M->JBF_VERSAO + aCols[nInd][nPosDoc] )

		RecLock("JD5",.F.)
		    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nOpc == 5) .or. GDDeleted(nInd)
			dbDelete()
       	Else
       		lAtuDados := .T.    
		EndIf

	Else

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclui se a linha do aCols nao estiver deletada e estiver com documento  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !GDDeleted(nInd) 
			If ! Empty( aCols[nInd][GDFieldPos("JD5_DOC")] )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inclusao de registros e atualizacao de campos chaves ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("JD5",.T.)
				JD5->JD5_FILIAL := xFilial("JD5")
				JD5->JD5_COD    := M->JBF_COD 
				JD5->JD5_VERSAO := M->JBF_VERSAO
				JD5->JD5_DOC    := aCols[nInd][nPosDoc]
				lAtuDados := .T.
			EndIf	
	    EndIf

	EndIf
	
	If lAtuDados

		nCampos := JD5->( FCount() )

		For nCpo := 1 To nCampos
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava somente se o campo da estrutura existe no aCols³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosCpo := GDFieldPos(Field(nCpo))

			If nPosCpo > 0
				FieldPut(nCpo,aCols[nInd][nPosCpo])
			EndIf
		
		Next nCpo
		
		lAtuDados := .F.
		
	EndIf

	MsUnLock()

Next nInd

if nOpc == 5
	JBF->( RecLock( "JBF", .F. ) )
	JBF->( dbDelete() )
	JBF->( MsUnlock() )
endif

aCols	:= aClone( aColsJBG )
aHeader := aClone( aHeaderJBG )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao da tabela JDZ, acionada no botao Condicao de Pagamento.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aColsJBG	:= aClone( aCols )
aHeaderJBG	:= aClone( aHeader )
aHeader := {}
aCols   := {}
aCols		:= aClone( aColsClon2 )
aHeader		:= aClone( aHeadClon2 )
nExc		:= 0

If TCCanOpen(RetSqlName("JDZ"))
	dbSelectArea("JDZ")		// Script do Requerimento
	dbSetOrder(1)   		// Ordem: Codigo do Tipo + Versao + Sequencia
	If M->JBF_VALOR > 0 .OR. !Empty(M->JBF_REGVAL)
	
		If dbSeek( xFilial("JDZ") + M->JBF_COD + M->JBF_VERSAO ) .Or. dbSeek( xFilial("JDZ") + cCodNV + cVerNV)
			If nOpc == 4  .Or. nOpc == 5
				While !Eof() .and. dbSeek(xFilial("JDZ") + M->JBF_COD + M->JBF_VERSAO ) .Or. dbSeek( xFilial("JDZ") + cCodNV + cVerNV)
					RecLock("JDZ",.F.)
					DbDelete()
					MsUnLock()
				EndDo
			EndIf
		EndIf
	
		For nInd := 1 To Len(aCols)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inclui se a linha do aCols nao estiver deletada e estiver com a pergunta ³
			//³preenchida.                                                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nCto := 1
	
			If !GDDeleted(nInd)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inclusao de registros e atualizacao de campos chaves ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("JDZ",.T.)
	
				JDZ->JDZ_FILIAL := xFilial("JDZ")
				JDZ->JDZ_COD    := M->JBF_COD
				JDZ->JDZ_VERSAO := M->JBF_VERSAO
				JDZ->JDZ_CONDIC := M->aCols[nInd][nCto+1]
				JDZ->JDZ_ITEM   := M->aCols[nInd][nCto]
			Else
				nExc++
			EndIf
		
			If nOpc == 5
				If	dbSeek(xFilial("JDZ") + M->JBF_COD + M->JBF_VERSAO )
					RecLock("JDZ",.F.)
					DbDelete()
					MsUnLock()
				EndIf
			EndIf
		Next nInd
	
		MsUnLock()
	
		For nC := 1 To Len(aCols)
			If !GDDeleted(nC)
				aadd(aColsClon2,Aclone(acols[nC]))
			EndIf
		Next nC
	Else //Apaga os registros da JDZ, pois requerimento nao possui valor
		If dbSeek( xFilial("JDZ") + M->JBF_COD + M->JBF_VERSAO ) .Or. dbSeek( xFilial("JDZ") + cCodNV + cVerNV)
			While !Eof() .and. dbSeek(xFilial("JDZ") + M->JBF_COD + M->JBF_VERSAO ) .Or. dbSeek( xFilial("JDZ") + cCodNV + cVerNV)
				RecLock("JDZ",.F.)
				DbDelete()
				MsUnLock()
			EndDo
		EndIf
	Endif
EndIf

aHeadClon2	:= aClone( aHeader )
aCols		   := aClone( aColsJD5 )
aHeader		:= aClone( aHeaderJD5 )
nExc		:= 0


Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA220Leg ³ Autor ³ Gustavo Henrique      ³ Data ³ 07/12/01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Legenda                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA220Leg()

BrwLegenda( STR0008, STR0007,{  { 'ENABLE',  STR0009 },;  	// Configurador de Requerimentos/Legenda/Versao Atual
				   	   	   	  	{ 'DISABLE', STR0010 } } )	// Versao Anterior
Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA220Scp³ Autor ³ Gustavo Henrique      ³ Data ³ 10/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Abre dialogo para edicao do Script						 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA220Scp()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Opcao do arotina                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA220		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Function ACA220Scp( nOpc )
                       
Local oDlgScp  
Local oGetScp
Local aSize		 := MsAdvSize(, .F., 430 )
Local aPosObj	 := {}
Local aInfo		 := {}
Local aObjects	 := {}

Local aColsJBG	 := {}
Local aHeaderJBG := {}

// Guarda aCols, aHeader e linhas da tabela JBG
nLinJBG 	:= n
aColsJBG	:= aClone( aCols )
aHeaderJBG	:= aClone( aHeader )
aCols		:= aClone( aColsJC3 )
aHeader		:= aClone( aHeaderJC3 )

aAdd( aObjects, { 010, 010, .T., .T. } )
aAdd( aObjects, { 130, 130, .T., .T. } )

aInfo 	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects, .T. )

// Script do Requerimento
DEFINE MSDIALOG oDlgScp TITLE STR0012 From aSize[7], 0 to aSize[6], aSize[5] of oMainWnd PIXEL

oGetScp := MsGetDados():New( aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4], 3,,, "+JC3_SEQ", .T. )

ACTIVATE MSDIALOG oDlgScp ;
	VALID If( Len( aCols ) > 1 .or. (Len(aCols) == 1 .and. ! Empty(aCols[1,GDFieldPos("JC3_PERG")])), oGetScp:TudoOk(), .T. ) ;
	ON INIT A220ChoicBar( oDlgScp )

// Recupera aCols, aHeader e linha da tabela JBG
aColsJC3	:= aClone(aCols)
aHeaderJC3	:= aClone(aHeader)
aCols		:= aClone(aColsJBG)
aHeader		:= aClone(aHeaderJBG)
n			:= nLinJBG
      
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A220DelItem ³ Autor ³ Gustavo Henrique     ³ Data ³ 10/01/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Renumera a ordem dos itens ao deletar.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³A220DelItem()  							    				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ACAA220	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A220DelItem()

Local nInd
Local nItem := 0

For nInd := 1 to Len( aCols )
	If ! aCols[nInd][Len(aCols[nInd])]
		nItem ++                
		aCols[nInd][1] := StrZero(nItem,2)	
	EndIf              
Next nInd
                             
//oGetDados:oBrowse:Refresh()

Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A220NoDel   ³ Autor ³ Carlos Queiroz       ³ Data ³ 24/03/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna falso caso seje a opcao de visualizar ou excluir.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 A220NoDel()  							    				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ACAA220	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A220NoDel()

Return( .F. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A210Ordena  ³ Autor ³ Gustavo Henrique     ³ Data ³ 11/01/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ordena o item na GetDados de acordo com o botao (Acima/Abaixo)³±±
±±³          ³acionado.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³A210Ordena(lAcima,nOpc)					    				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³EXPL1 - Indica se o item deve subir ou descer na GetDados.    ³±±
±±³          ³EXPN1 - Opcao do aRotina. Se for Manutencao nao pode alterar  ³±±
±±³          ³        a ordem.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ACAA210	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A210Ordena( lAcima, nOpc )

Local nIt			// Posicao do item posicionado na GetDados
Local nIt2  		// Posicao do item anterior ou posterior ao item atual na GetDados
Local nOrdIt		// Nova ordem do item atual
Local nOrdIt2		// Nova ordem do item anterior ou posterior
Local nInd			// Contador
Local aTemp 		// Vetor para guardar os dados da linha atual 
Local lOk			// Indica se a rotina deve ser executada

nIt   := n
aTemp := Array( 1, Len( aCols[nIt] ) )
                    
// .T. - Se selecionou acima e nao esta no 1o. item OU 
// selecionou abaixo e nao esta no ultimo item E for diferente das opcoes Visualizacao/Exclusao
lOk	:= If( lAcima, nIt > 1, n < Len(aCols) ) .and. (nOpc # 2 .and. nOpc # 5)

If lOk

	// Seta variaveis de acordo com a direcao selecionada
	If lAcima
		nIt2 	:= n - 1
		nOrdIt  := Val( aCols[nIt,1]  ) - 1
		nOrdIt2 := Val( aCols[nIt2,1] ) + 1
	Else		
		nIt2 	:= n + 1
		nOrdIt  := Val( aCols[nIt,1]  ) + 1
		nOrdIt2 := Val( aCols[nIt2,1] ) - 1
	EndIf

	// Troca o valor da coluna ordem do item atual e do item anterior ou posterior
	aCols[nIt,1]  := StrZero( nOrdIt, 2 )
	aCols[nIt2,1] := StrZero( nOrdIt2, 2 )

	// Guarda os dados do item posicionado
	For nInd := 1 To Len(aCols[nIt])
		aTemp[1,nInd] := aCols[nIt,nInd]
	Next nInd
				                                             
	// Copia o item anterior ou posterior para o item atual
	For nInd := 1 To Len(aCols[nIt2])		
		aCols[nIt,nInd] := aCols[nIt2,nInd]
	Next nInd

	// Copia o item atual para o item anterior ou posterior
	For nInd := 1 To Len(aCols[nIt])
		aCols[nIt2,nInd] := aTemp[1,nInd]
	Next nInd

	// Avanca ou retrocede um item na GetDados de acordo com a direcao escolhida                         
	If lAcima
		oGetDados:oBrowse:nAt--
	Else
		oGetDados:oBrowse:nAt++
	EndIf
			
	oGetDados:Refresh()

EndIf

Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A220ChoicBar³ Autor ³ Gustavo Henrique     ³ Data ³ 21/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Definicao da Enchoice Bar do dialogo de Script e Documentos   ³±± 
±±³			 ³do Requerimento												³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³A220ChoicBar()  					    						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto do dialogo da janela.                         	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ACAA220	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A220ChoicBar( oDlg )

Local oBar    
Local oBtnOk

DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg

DEFINE BUTTON RESOURCE "S4WB005N" OF oBar 		ACTION NaoDisp()		PROMPT STR0017 TOOLTIP STR0017		// Recortar
DEFINE BUTTON RESOURCE "S4WB006N" OF oBar 		ACTION NaoDisp() 		PROMPT STR0018 TOOLTIP STR0018		// Copiar
DEFINE BUTTON RESOURCE "S4WB007N" OF oBar		ACTION NaoDisp() 		PROMPT STR0019 TOOLTIP STR0019		// Colar
DEFINE BUTTON RESOURCE "S4WB008N" OF oBar GROUP	ACTION Calculadora()	PROMPT STR0025 TOOLTIP STR0020		// Calculadora - "Calc."
DEFINE BUTTON RESOURCE "S4WB009N" OF oBar 		ACTION Agenda() 		PROMPT STR0021 TOOLTIP STR0021		// Agenda
DEFINE BUTTON RESOURCE "S4WB010N" OF oBar 		ACTION OurSpool() 		PROMPT STR0026 TOOLTIP STR0022		// Gerenciador de Impressão - "Ger.Imp."
DEFINE BUTTON RESOURCE "S4WB016N" OF oBar GROUP ACTION HelProg()		PROMPT STR0027 TOOLTIP STR0023		// Help de Programa - "Help"

// Confirma Fluxo do Requerimento
DEFINE BUTTON oBtnOk RESOURCE "OK" OF oBar GROUP ACTION oDlg:End()

Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACA220LOk³ Autor ³ Gustavo Henrique     ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida linha da GetDados          						 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA220LOk()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA220		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA220LOk(nLin)

Local lRet := .T.	// Conteudo do Retorno

nLin := Iif( ValType(nLin) == "N", nLin, n )

If ! GDDeleted(nLin)
	lRet := A220ValTempo()
	If ! lRet
		Help(" ",1,"ACAA220_01") // Tempo definido para os departamentos excede o tempo total do Requerimento
	EndIf
EndIf

Return( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACA220TOk³ Autor ³ Gustavo Henrique     ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida todas as linhas da GetDados						 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA220TOk()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA220		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA220TOk()

Local lRet := .T.	// Conteudo de retorno
Local nInd := 0		// Indexador de laco For/Next

For nInd := 1 To Len(aCols)
	If ! ACA220LOk(nInd)
		lRet := .F.
		Exit
	EndIf
Next

If lRet
	lRet := A220ValTempo( .F. )
	If ! lRet                    
		// Tempo definido para os departamentos deve ser igual ao tempo total do Requerimento	
		Help(" ",1,"ACAA220_04") 
	EndIf
EndIf

If lRet .AND. TCCanOpen(RetSqlName("JDZ")) .And. Empty(aColsClon2) .AND. (M->JBF_VALOR > 0 .OR. !Empty(M->JBF_REGVAL) )
	MsgAlert( STR0030, STR0031 )  // "A operacao nao foi realizada. Acione o botao Cond.Pagto para validar a Nova Versao ou Replicacao." ## "Aviso !"
	lRet := .F.
EndIf

Return( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A220ValTempo³ Autor ³ Gustavo Henrique     ³ Data ³ 22/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verificar se o tempo total dos departamentos excedeu o tempo  ³±±
±±³          ³informado nos departamentos.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³A220ValTempo()  					    						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³EXPL1 - .T. Indica que estah validando o departamento			³±±
±±³          ³        .F. Indica que estah validando o dialogo           	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ACAA220	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A220ValTempo( lDepto )

Local nHorReq	:= 0		// Horas do tempo do requerimento
Local nMinReq	:= 0		// Minutos do tempo do requerimento convertido para horas
Local nTotReq	:= 0		// Total de horas e minutos convertidos do requerimento 
Local nTotDep	:= 0		// Total de horas e minutos convertidos dos departamentos
Local nHorTot	:= 0		// Total de horas do requerimento
Local nMinTot	:= 0		// Total de minutos do requerimento
Local nInd		:= 0		// Contador de itens do aCols
Local lRet		:= .T.		// Retorno
     
Default lDepto	:= .T.		// Validacao do departamento como padrao

// Total de horas do requerimento
nHorReq := Val( SubStr( M->JBF_TEMPO, 1, 3 ) )

// Total de minutos do requerimento convertido para horas
nMinReq := Val( SubStr( M->JBF_TEMPO, 5, 2 ) ) / 60
                            
// Soma total de horas com os minutos convertidos do requerimento
nTotReq := nHorReq + nMinReq
       
For nInd := 1 to Len( aCols )

	If !GDDeleted(nInd) 

		// Tempo definido para o departamento
		cTempo := aCols[ nInd, GDFieldPos( "JBG_TEMPO" ) ]
	                                         
		// Somatoria dos tempos em hora e minutos convertidos
		nHorTot += Val( SubStr( cTempo, 1, 3 ) )
		nMinTot += Val( SubStr( cTempo, 5, 2 ) ) / 60

	EndIf
	
Next nInd
            
// Soma total de horas com os minutos convertidos dos departamentos
nTotDep := nHorTot + nMinTot

// Se estiver validando o departamento    
If lDepto
	// Retorna verdadeiro se o total de horas/minutos dos departamentos nao 
	// excedeu o total de horas/minutos do requerimento
	lRet := nTotDep <= nTotReq
Else
	// Ao validar o dialogo soh retorna .T. se os tempos forem iguais
	lRet := nTotDep = nTotReq
EndIf	

Return( lRet )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACA220Doc³ Autor ³ Gustavo Henrique     ³ Data ³ 18/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Abre dialogo para edicao dos documentos necessarios para  ³±±
±±³          ³ solicitar o requerimento.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA220Doc( nOpc )					    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1: Opcao do arotina                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA220		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Static Function ACA220Doc( nOpc )
                       
Local oDlgDoc  
Local oGetDoc
Local aColsJBG	 
Local aHeaderJBG 
Local aSize		 := {}
Local aPosObj	 := {}
Local aInfo		 := {}
Local aObjects	 := {}

If Empty( M->JBF_GRPDOC )
                             
	// A lista de documentos nao pode ser acessada
	// Verifique se o grupo de documentos foi informado.
	Help(" ",1,"ACAA220_06")

Else
                    
	aSize		:= MsAdvSize(, .F., 430 )

	// Guarda aCols, aHeader e linhas da tabela JBG
	aColsJBG	:= {}
	aHeaderJBG 	:= {}
	
	nLinJBG 	:= n
	aColsJBG	:= aClone( aCols )
	aHeaderJBG	:= aClone( aHeader )
	aCols		:= aClone( aColsJD5 )
	aHeader		:= aClone( aHeaderJD5 )
	       
	aAdd( aObjects, { 010, 010, .T., .T. } )
	aAdd( aObjects, { 130, 130, .T., .T. } )
	
	aInfo 	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects, .T. )
	
	// Documentos
	DEFINE MSDIALOG oDlgDoc TITLE STR0016 From aSize[7], 0 to aSize[6], aSize[5] of oMainWnd PIXEL
	
	oGetDoc := MsGetDados():New( aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4], 3,,,, .T., { "JD5_OBRIGA", "JD5_TPBLOQ" },,,Len(aCols) )
	
	ACTIVATE MSDIALOG oDlgDoc ON INIT A220ChoicBar( oDlgDoc )
	
	// Recupera aCols, aHeader e linha da tabela JBG
	aColsJD5	:= aClone(aCols)
	aHeaderJD5	:= aClone(aHeader)
	aCols		:= aClone(aColsJBG)
	aHeader		:= aClone(aHeaderJBG)
	n			:= nLinJBG

EndIf
	      
Return( .T. )
              
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ A220ValGDoc ³Autor³ Gustavo Henrique    ³ Data ³ 18/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Preenche aCols referente aos documentos do grupo de       ³±±
±±³          ³ documentos informado no cabecalho da configuracao.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A220ValGDoc()    					    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA220  	    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Function A220ValGDoc()

Local nLenCols   := 0
Local nLenHeader := 0 
Local nPosDoc	 := aScan( aHeaderJD5, { |x| RTrim(x[2]) == "JD5_DOC"    } )
Local nPosDDoc	 := aScan( aHeaderJD5, { |x| RTrim(x[2]) == "JD5_DDOC"   } )
Local nPosObrig  := aScan( aHeaderJD5, { |x| RTrim(x[2]) == "JD5_OBRIGA" } )
Local nPosTpBloq := aScan( aHeaderJD5, { |x| RTrim(x[2]) == "JD5_TPBLOQ" } )

aColsJD5 	:= {}
nLenHeader	:= Len(aHeaderJD5)
        
JAK->( dbSetOrder( 1 ) )
JAK->( dbSeek( xFilial( "JAK" ) + M->JBF_GRPDOC ) )

Do While JAK->( ! EoF() .and. JAK_CODIGO == M->JBF_GRPDOC )

	Aadd( aColsJD5, Array( nLenHeader+1 ) )
	
	nLenCols := Len(aColsJD5)

	aColsJD5[nLenCols][nPosDoc]			:= JAK->JAK_CODDOC
	aColsJD5[nLenCols][nPosDDoc]		:= Tabela("F0",JAK->JAK_CODDOC,.F.)
	aColsJD5[nLenCols][nPosObrig]		:= CriaVar(aHeaderJD5[nPosObrig][2])
	aColsJD5[nLenCols][nPosTpBloq]		:= CriaVar(aHeaderJD5[nPosTpBloq][2])
	aColsJD5[nLenCols][nLenHeader+1]	:= .F.
	
	JAK->( dbSkip() )

EndDo

Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA220SXB ³ Autor ³ Cesar Eduardo Valadao ³ Data ³18/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao da Consulta Analitica do SXB                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Chamada pelo SXB Tipo 8                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA220SXB
ACA220Inc("JBF", JBF->(Recno()), 2)
Return(NIL)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACA220CONDº Autor ³	Carlos Queiroz   º Data ³  23/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina acionada pelo botao "Condicao de Pagto" cujo objeti-º±±
±±º          ³ vo eh informar as condicoes disponiveis para o Requerimentoº±±
±±º          ³ entre elas: inclusao pre-definida, alteracao, visualizacao º±±
±±º          ³ e exclusao. Soh eh acessada caso o requerimento possua va- º±±
±±º          ³ lor.                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA200                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA220COND(cAlias, nReg, nOpcx)

Local oDlg
Local lWhen   := nOpcx = 3 .Or. nOpcx = 4 .Or. nOpcx = 6 .Or. nOpcx = 7
LOCAL aSize   :={}
LOCAL aInfo   :={}
LOCAL aObjects:={}
LOCAL aPosObj :={}
Local nField  := 0
Local aAcho := {}
Local nX    := 0
Local oEnc
Local nOpc

Local cCadastro := STR0038 //"Condição de pagamento para Requerimento"
Local oCodReq
Local nCodReq
Local oDesReq
Local nDesReq
Local nA := 0
Local ncpo1 := 0
Local ncpo2 := 0
Local cCond
Local nC := 0
Local oGet

Private cMascara := ""
Private aTela[0][0], aGets[0]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso o botao seje acionado sem o preenchimento do campo Valor.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If M->JBF_VALOR <= 0 .AND. Empty(M->JBF_REGVAL)
	MsgAlert( STR0032, STR0031 ) // "E necessario digitar o valor ou a regra do requerimento para possibilitar a escolha da condicao de pagamento." ## "Aviso !"
	return (.f.)
EndIf

dbSelectArea("JDZ")		// Itens da Configuracao de Requerimentos
dbSetOrder(1)   		// Ordem: JDZ_FILIAL + JDZ_COD + JDZ_VERSAO

If nOpcx <> 3 .and. empty(aHeadClon2) .and. empty(aColsClon2)

	nN_aux    := n
	aHeadClon := aClone(aHeader)
	aColsClon := aClone(aCols)
	aHeader    := {}
	aCols      := {}

	RegToMemory( "JDZ", .T., .F. )
		
	SX3->( DbSetOrder(1) )
	SX3->( MsSeek('JDZ') )
	While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == 'JDZ'
		If	X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .and. SX3->X3_CAMPO <> "JDZ_COD" .and. SX3->X3_CAMPO <> "JDZ_VERSAO"
			Aadd(	aHeader, { AllTrim( X3Titulo() ), AllTrim( SX3->X3_CAMPO ), SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID, SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT } )
		EndIf
		SX3->( DbSkip() )
	EndDo

	Aadd( aCols, Array( Len( aHeader ) + 1 ) )

	For nA := 1 To Len(aHeader)
		aCols[1][nA] := CriaVar(aHeader[nA][2])
		
		If AllTrim(aHeader[nA][2]) == "JDZ_ITEM" .AND. Empty(aCols[1][nA])
			aCols[1][nA] := "01"
		EndIf
	Next nA

	aCols[1][Len(aHeader) + 1] := .F.

ELSE
	aHeadClon := aClone(aHeader)
	aColsClon := aClone(aCols)
	nN_aux    := n
	
	If !empty(aHeadClon2) .and. !empty(aColsClon2)
		//oGet:oBrowse:lDisablePaint := .T.
		aHeader := {}
		aCols   := {}
		aHeader := aClone(aHeadClon2)
		aCols   := aClone(aColsClon2)
		n 		  := nN_aux2
	else
		aHeader := {}
		aCols   := {}
		aColsReg := GDFill( nOpcx, "JDZ",      1, xFilial("JDZ") + M->JBF_COD,           ,         , {"JDZ_COD","JDZ_VERSAO"},{"JDZ_ITEM", "JDZ_CONDIC", "JDZ_DESCR"},          )//{"PB2_CONTRA","PB2_SEL","PB2_ACUQTD","PB2_CONS0","PB2_CONS1","PB2_CONS2","PB2_CONS3","PB2_CONS4","PB2_CNSMED","PB2_SALDO","PB2_SALDFG"})
		If Empty(aCols[1][1])
			aCols[1][1] := '01'
		EndIf
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametros do GDFill                                                                                   ³
	//³nOpcx      - Opcao PADRAO do Mbrowse                                                                   ³
	//³cAlias     - Alias                                                                                     ³
	//³nOrder     - Ordem                                                                                     ³
	//³cSeekKey   - Chave de Seek para montar aCols                                                           ³
	//³bSeekWhile - Condição While                                                                            ³
	//³bSeekFor   - Condicao For                                                                              ³
	//³aNoFields  - Campos a serem excluidos                                                                  ³
	//³aYesFields - Campos a serem incluidos                                                                  ³
	//³lOnlyYes   - Flag indicando se considera somente os campos declarados no aYesFields + campos do usuário³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
endif
Aadd(aObjects,{100,057,.T.,.T.,.F.}) // Indica dimensoes x e y e indica que redimensiona x e y e assume que retorno sera em linha final coluna final (.F.)
Aadd(aObjects,{100,200,.T.,.T.,.F.}) // Indica dimensoes x e y e indica que redimensiona x e y

aSize:=MsAdvSize()
aInfo:={aSize[1],aSize[2],aSize[3],aSize[4],3,3}
aPosObj:=MsObjSize(aInfo,aObjects,.T.)

nCodReq := M->JBF_COD
nDesReq := M->JBF_DESC

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 TO aSize[6],aSize[5] OF oMainWnd PIXEL
@ 015,003 TO 215,503 LABEL STR0035 OF oDlg PIXEL //"Requerimento"
@ 063,003 TO 215,503 LABEL STR0029 OF oDlg PIXEL //"Condições de Pagamento"
@ 027, 015 Say   STR0036 Size 50, 09 Of oDlg Pixel //"Codigo"
@ 026, 045 MsGet oCodReq  Var nCodReq When .F. Picture PesqPict( "JBF", "JBF_COD" ) Size 20, 09 Of oDlg Pixel
@ 042, 015 Say   STR0037  Size 80, 09 Of oDlg Pixel //"Descricao"
@ 041, 045 MsGet oDesReq  Var nDesReq When .F. Picture PesqPict( "JBF", "JBF_DESC" )	Size 152, 09 Of oDlg Pixel


oGet:= MSGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,"Ac220LinOk()","Ac220TudOk()","+JDZ_ITEM",lWhen,,,,,"Allwaystrue()")

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||If(Obrigatorio(aGets, aTela) .And. oGet:TudoOk(),(nOpc:=1,oDlg:End()),nOpc:=0)},{||nOpc:=0,oDlg:End()})

IF nOpcx <> 2 .and. nOpcx <> 5
	
	if nOpc == 1
		dbSelectArea("JDZ")
		nN_aux2 	  := n
		aHeadClon2    := aClone(aHeader)  // Clona o aHeader
		aColsClon2    := aClone(aCols)
	Endif
	//Limpa e popula o primeiro acols
	aHeader    := {}
	aCols      := {}
	aHeader    := aClone(aHeadClon)
	aCols      := aClone(aColsClon)
	n          := nN_aux
	aHeadClon := {}
	aColsClon := {}
	
else    // Caso seje visualizacao ou exclusao
	nN_aux2 	  := n
	aHeader    := {}
	aCols      := {}
	aHeader    := aClone(aHeadClon)
	aCols      := aClone(aColsClon)
	if nOpcx == 2 .or. nOpcx == 5
		n := 1
	else
		n := nN_aux
	endif
endif
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ac220LinOk ³ Autor ³ Carlos Queiroz       ³ Data ³28.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Nao permite repetir a condicao na getdados.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac220LinOk()
Local lRet := .T.
Local nA   := 0

If !Empty(aHeader[1][9])
	If !GDDeleted(n)
		For nA := 1 To Len(aCols)
			If n <> nA .And. !GDDeleted(nA) .And. GDFieldGet("JDZ_CONDIC", n) == GDFieldGet("JDZ_CONDIC", nA)
				MsgAlert( STR0033 + Alltrim(Str(nA)) + STR0034, STR0031 ) // "Condição de pagamento no item " ## " já existe neste Requerimento." ## "Aviso !"
				lRet := .F.
				Exit
			EndIf
		Next nA
	EndIf
Endif

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac220TudOk³ Autor ³ Carlos Queiroz       ³ Data ³28.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao do parametro TudoOK na GetDados.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac220TudOk()
Return(Ac220LinOk())      



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSx  ºAutor  ³Cesar A. Bianchi    º Data ³  03/25/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajuste do dicionario de dados                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - Gestao Educacional - Conf. Requerimentos           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AjustaSx()
Local aArea := getArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta X3_TITULO da JBF_WSCPV - Regra de Script WEB ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SX3')
SX3->(dbSetOrder(2))
if SX3->(dbSeek('JBF_WSCPV')) .and. ALLTRIM(SX3->X3_TITULO) != 'R Script Web'
	RecLock('SX3',.F.)
	SX3->X3_TITULO := 'R Script Web'
	SX3->(msUnlock())
endif 
      
RestArea(aArea)
Return
                                                                                     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MenuDEF  º Autor ³Karen Honda         º Data ³05/05/2009   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Implementa menu funcional                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Menus                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa               ³
//³ ----------- Elementos contidos por dimensao ------------              ³
//³ 1. Nome a aparecer no cabecalho                                       ³
//³ 2. Nome da Rotina associada                                           ³
//³ 3. Usado pela rotina                                                  ³
//³ 4. Tipo de Transa‡„o a ser efetuada                                   ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados                      ³
//³    2 - Simplesmente Mostra os Campos                                  ³
//³    3 - Inclui registros no Bancos de Dados                            ³
//³    4 - Altera o registro corrente                                     ³
//³    5 - Remove o registro corrente do Banco de Dados                   ³
//³    4 - Duplica(Inclui) o registro atual 	                             ³
//³    4 - Nova versao, atualiza o status da versao atual                 ³
//³    2 - Legenda do MBrowse				                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local   aRotina := {;
					{ STR0001, "AXPESQUI" , 0, 1 },;		// Pesquisar
					{ STR0002, "ACA220Inc", 0, 2 },;		// Visualizar
					{ STR0003, "ACA220Inc", 0, 3, 81 },;	// Incluir
					{ STR0004, "ACA220Inc", 0, 4, 82 },;	// Alterar
					{ STR0005, "ACA220Inc", 0, 5, 3 },;	// Excluir
					{ STR0006, "ACA220Inc", 0, 4 },;		// Duplicar
					{ STR0013, "ACA220Inc", 0, 4 },;		// Nova Versao
					{ STR0007, "ACA220Leg", 0, 2 }}			// Legenda  

Return aRotina