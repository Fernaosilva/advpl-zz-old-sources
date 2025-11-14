#INCLUDE "PROTHEUS.CH" 
                             
#INCLUDE "Acaa540.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA540  ³ Autor ³ Edney Soares de Souza ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastramento de Ocorrencias                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA540()
Private aRotina   := MenuDef() // Implementa menu funcional
Private cCadastro := STR0006  		  										 //"Cadastro de Ocorrências"
Private aSize	   := MsAdvSize(,.F.,430)                                    
Private aObjects  := {}
Private aPosObj   := {}
Private aSizeAut  := MsAdvSize() 											 // devolve o tamanho da tela atualmente no micro do usuario
Private aMemos    := {  { "JBU_MEMO1", "JBU_MOTIVO" },{ "JBU_MEMO2", "JBU_ACAO"} }
Private cArqTRB   :=  ''     			                                     //Path do arquivo de trabalho TRB
Private cIndTRB1  :=  ''                                                     //Path do arquivo de indice1 do arquivo TRB
Private cIndTRB2  :=  ''				                                     //Path do arquivo de indice2 do arquivo TRB
Private aCmpTRB   := {}                                                      //Array com a estrutura do arquivo de trabalho TRB
Private aHeader   := {}                                                      //Array com a estrutura tipo "Header" utilizado na mBrowse
Private oDlg 																 //Objeto grafico a ser exibido	
Private oGetd                                                                //Objeto getDados
Private aCols     := {}                                                      //Itens da getDados
private oDlgSeek 															 //Objeto do Tipo "Form"
Private cJC7_CODCUR := ""
Private cJC7_PERLET := ""
Private cJC7_HABILI := ""
Private cJC7_TURMA := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajuste do dicionario de dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX() 						

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajuste x/y dos objetos graficos de acordo com a resolucao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aObjects, { 315,  70, .T., .t. } )
AAdd( aObjects, { 100, 100, .t., .t. } )
aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a area TRB, com os itens a serem exibidos na mBrowse³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Ac540TRB()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Select('TRB') > 0
	mBrowse( 6, 1,22,75,'TRB',aHeader)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fecha a area TRB e exclui os arquivos criados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
iif(Select('TRB')>0,TRB->(dbCloseArea()),Nil)
Iif(File(cArqTRB + GetDBExtension()),FErase(cArqTRB  + GetDBExtension()) ,Nil)
Iif(File(cIndTRB1 + OrdBagExt())    ,FErase(cIndTRB1 + OrdBagExt()     ) ,Nil)   
Iif(File(cIndTRB2 + OrdBagExt())    ,FErase(cIndTRB2 + OrdBagExt()     ) ,Nil)   

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA540Inc ³ Autor ³ Edney Soares de Souza ³ Data ³ 06/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de inclusao de Ocorrências                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA540Inc(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA540Inc                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA540Inc(cAlias,nReg,nOpc)
Local cCampos := ''            																	// Campos a serem exibidos na GetDados
Local cCpoVar := "JBU_NUMRA|JBU_CODCUR|JBU_PERLET|JBU_HABILI|JBU_TURMA"							// Campos para criacao de variaveis de memoria
Local aExibe  := {"JBU_NUMRA","JBU_NOMEAL","JBU_CODCUR","JBU_PERLET","JBU_HABILI","JBU_TURMA"}  // Campos exibidos na Enchoice()
Local aAltera := {"JBU_NUMRA","JBU_CODCUR","JBU_PERLET","JBU_HABILI","JBU_TURMA"}				// Campos editaveis da Enchoice()
Local nOpca   := 0  																			// Recebe o valor de saida da DIALOG - Quando "1"

Private nUsado := 0
Private nCnt   := 0
Private aTela[0][0]
Private aGets[0]
Private aHeader[0]
Private aDocItens := {}

cAlias  := "JBU"
cCampos := "JBU_OCORR|JBU_TIPO|JBU_DTIPO|JBU_DTOCOR|JBU_HROCOR|JBU_MOTIVO|JBU_ACAO|JBU_BLOQEN|JBU_DTAC1|JBU_DTAC2|JBU_NOTACA|JBU_NOTFIN|JBU_STATUS|JBU_HROCOR"
If JBU->( FieldPos("JBU_CODDIS") ) # 0
	cCampos += "|JBU_CODDIS|JBU_DDISCI"
EndIf
If JBU->( FieldPos("JBU_CODAVA") ) # 0
	cCampos += "|JBU_CODAVA|JBU_DAVALI"
EndIf	
If JBU->( FieldPos("JBU_ATIVID") ) # 0
	cCampos += "|JBU_ATIVID|JBU_DATIVI"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina para geracao de variaveis de memoria  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAMemory(cAlias,cCpoVar)

dbSelectArea("SX3")
MsSeek(cAlias)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (x3_arquivo == cAlias)
	If X3USO(x3_usado) .And. cNivel >= x3_nivel .and. Trim(x3_Campo)$cCampos
		nUsado++
		Aadd(aHeader,{ alltrim( X3Titulo() ), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context } )
	EndIf
	dbSkip()
Enddo

Private aCols[1][nUsado+1]

dbSelectArea("SX3")
MsSeek(cAlias)

nUsado:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o aCols com 1 linha vazia para Inclusao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (x3_arquivo == cAlias)
	If X3USO(x3_usado) .And. cNivel >= x3_nivel .and. Trim(x3_Campo)$cCampos
		nUsado++
		If x3_tipo == "C"
			if Alltrim(Upper(X3_CAMPO)) == "JBU_OCORR"
				aCols[1][nUsado] := StrZero(1,TamSX3("JBU_OCORR")[1])
			elseif Alltrim(Upper(X3_CAMPO)) == "JBU_HROCOR"
				aCols[1][nUsado] := Time()			
			else
				aCols[1][nUsado] := Space(x3_tamanho)
			endif
		ElseIf x3_tipo == "N"
			aCols[1][nUsado] := 0
		ElseIf x3_tipo == "D"
			If x3_propri != "U"
				aCols[1][nUsado] := dDataBase
			Else
				aCols[1][nUsado] := CtoD("  /  /  ")
			EndIf
		Elseif X3_TIPO == "M"
			aCols[1][nUsado] := ""
		Else
			aCols[1][nUsado] := .F.
		Endif
		If x3_context == "V" 		 
			aCols[1][nUsado] := CriaVar(alltrim(x3_campo))
		Endif
	Endif
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCols[1][nUsado+1] := .F.

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
EnChoice( cAlias, nReg, nOpc,,,,aExibe, aPosObj[1], aAltera, , , , , , ,.T. )

nCnt	:= Len(aCols)
oGetd	:= MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"ACA540LOk","ACA540TOk","+JBU_OCORR",.T.)

SetKey(4,{ || a540Doc(cCampos, nOpc, .T.)})
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. oGetd:TudoOk(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()},,{{"PMSDOC",{|| a540Doc(cCampos, nOpc, .T.)},STR0007}})
SetKey(4,NIL)

IF nOpcA == 1 // Operacao de inclusao confirmada
	Begin Transaction
	ACA540Grava(nOpc)
	End Transaction
Endif              

dbSelectArea(cAlias)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza os itens presentes na mBrowse³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AC540TRB()                                

Return nOpca

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA540Vis ³ Autor ³ Edney Soares de Souza ³ Data ³ 07/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de visualizacao de Ocorrências                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA540Vis(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA540                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA540Vis(cAlias,nReg,nOpc)
Local nSavRec := JBU->(RecNo())    			 													// Guarda posicao da linha da MBrowse
Local cKeyJBU := xFilial("JBU")+TRB->NUMRA+TRB->CODCUR+TRB->PERLET+TRB->HABILI+TRB->TURMA				// Chave para busca de registros na tabela
Local nCnt    := 0			 						   											// Contador de registros para geracao do aCols
Local cCampos := ''																				// Campos a serem exibidos na GetDados
Local cCpoVar := "JBU_NUMRA|JBU_CODCUR|JBU_PERLET|JBU_HABILI|JBU_TURMA"							// Campos para criacao de variaveis de memoria
Local aExibe  := {"JBU_NUMRA","JBU_NOMEAL","JBU_CODCUR","JBU_PERLET","JBU_HABILI","JBU_TURMA"}	// Campos exibidos na Enchoice()
Local nOpca   := 0 				 																// Recebe o valor de saida da DIALOG - Quando "1" operacao foi confirmada

Private nUsado := 0
Private aTela[0][0]
Private aGets[0]
Private aHeader[0]
Private aDocItens := {}

dbSelectArea("JBU")
dbSetOrder(1)
JBU->( DbSeek(cKeyJBU) )
cAlias  := "JBU"
cCampos := "JBU_OCORR|JBU_TIPO|JBU_DTIPO|JBU_DTOCOR|JBU_MOTIVO|JBU_ACAO|JBU_BLOQEN|JBU_DTAC1|JBU_DTAC2|JBU_NOTACA|JBU_NOTFIN|JBU_STATUS|JBU_HROCOR"
If JBU->( FieldPos("JBU_CODDIS") ) # 0
	cCampos += "|JBU_CODDIS|JBU_DDISCI"
EndIf
If JBU->( FieldPos("JBU_CODAVA") ) # 0
	cCampos += "|JBU_CODAVA|JBU_DAVALI"
EndIf	
If JBU->( FieldPos("JBU_ATIVID") ) # 0
	cCampos += "|JBU_ATIVID|JBU_DATIVI"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina para geracao de variaveis de memoria  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAMemory(cAlias,cCpoVar)

dbSelectArea("SX3")
MsSeek(cAlias)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (x3_arquivo == cAlias)	
	If X3USO(x3_usado) .And. cNivel >= x3_nivel .and.Trim(x3_Campo)$cCampos
		nUsado++
		Aadd(aHeader,{ alltrim( X3Titulo() ), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context } )		
	EndIf
	dbSkip()	
Enddo



nCnt := 0

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
EnChoice( cAlias, JBU->( Recno() ), nOpc,,,,aExibe, aPosObj[1],, , , , , , ,.T. )

oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"AllwaysTrue","AllwaysTrue","+JBU_OCORR",.T.)
AC540Load(TRB->NUMRA,TRB->CODCUR,TRB->PERLET,TRB->HABILI,TRB->TURMA)

SetKey(4,{ || a540Doc(cCampos, nOpc, .T.)})
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| oDlg:End()},{||oDlg:End()},,{{"PMSDOC",{|| a540Doc(cCampos, nOpc, .T.)},STR0007}})
SetKey(4,NIL)
dbSelectArea(cAlias)
dBGoTo(nReg)

Return nOpca


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA540Alt ³ Autor ³ Edney Soares de Souza ³ Data ³ 07/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de alteracao de Ocorrências                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA540Alt(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA540                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA540Alt(cAlias,nReg,nOpc)
Local nSavRec := JBU->(RecNo()) 		    													// Guarda posicao da linha da MBrowse
Local cKeyJBU := xFilial("JBU")+TRB->NUMRA+TRB->CODCUR+TRB->PERLET+TRB->HABILI+TRB->TURMA				// Chave para busca de registros na tabela
Local cCampos := ''																				// Campos a serem exibidos na GetDados
Local aExibe  := {"JBU_NUMRA","JBU_NOMEAL","JBU_CODCUR","JBU_PERLET","JBU_HABILI","JBU_TURMA"}	// Campos exibidos na Enchoice()
Local aAltera := {"JBU_NUMRA","JBU_CODCUR","JBU_PERLET","JBU_HABILI","JBU_TURMA"}				// Campo editavel da Enchoice()
Local nCnt    := 0 																				// Contador de registros para geracao do aCols
Local nOpca   := 0  																			// Recebe o valor de saida da DIALOG - Quando "1"

Private nUsado := 0
Private aTela[0][0]
Private aGets[0]
Private aHeader[0]
Private aDocItens := {}

dbSelectArea("JBU")
dbSetOrder(1) //JBU_FILIAL, JBU_NUMRA, JBU_CODCUR, JBU_PERLET, JBU_HABILI, JBU_TURMA, JBU_OCORR, R_E_C_N_O_, D_E_L_E_T_
JBU->( DBSeek(cKeyJBU) )
cCampos := "JBU_OCORR|JBU_TIPO|JBU_DTIPO|JBU_DTOCOR|JBU_MOTIVO|JBU_ACAO|JBU_BLOQEN|JBU_DTAC1|JBU_DTAC2|JBU_NOTACA|JBU_NOTFIN|JBU_STATUS|JBU_HROCOR"
cAlias  := "JBU"
If JBU->( FieldPos("JBU_CODDIS") ) # 0
	cCampos += "|JBU_CODDIS|JBU_DDISCI"
EndIf
If JBU->( FieldPos("JBU_CODAVA") ) # 0
	cCampos += "|JBU_CODAVA|JBU_DAVALI"
EndIf
If JBU->( FieldPos("JBU_ATIVID") ) # 0
	cCampos += "|JBU_ATIVID|JBU_DATIVI"
EndIf

ACAMemory(cAlias,cCampos)
dbSelectArea("SX3")
MsSeek(cAlias)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (x3_arquivo == cAlias)
	
	If X3USO(x3_usado) .And. cNivel >= x3_nivel .and.Trim(x3_Campo)$cCampos		
		nUsado++
		Aadd(aHeader,{ alltrim( X3Titulo() ), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context } )
	EndIf
	dbSkip()
Enddo


nCnt := 0
 

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
EnChoice( cAlias, JBU->( Recno() ), nOpc,,,,aExibe, aPosObj[1], aAltera, , , , , , ,.T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                                                                                    
//³Carrega a aCols³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"ACA540LOk","ACA540TOk","+JBU_OCORR",.T.)
AC540Load(TRB->NUMRA,TRB->CODCUR,TRB->PERLET,TRB->HABILI,TRB->TURMA)


SetKey(4,{ || a540Doc(cCampos, nOpc, .T.)})
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. oGetd:TudoOk(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()},,{{"PMSDOC",{|| a540Doc(cCampos, nOpc, .T.)},STR0007}})
SetKey(4,NIL)
If nOpcA == 1 // Operacao de alteracao confirmada
	Begin Transaction
	ACA540Grava(nOpc)
	End Transaction
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza os itens presentes na mBrowse³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AC540TRB()                                
dbSelectArea(cAlias)
TRB->( dBGoTo(nReg) )

Return nOpca


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA540Exc ³ Autor ³ Edney Soares de Souza ³ Data ³ 07/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de exclusao de Ocorrências                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA540Exc(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA540                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA540Exc(cAlias,nReg,nOpc)
Local nSavRec := JBU->(RecNo())   			  													// Guarda posicao da linha da MBrowse
Local cKeyJBU := xFilial("JBU")+TRB->NUMRA+TRB->CODCUR+TRB->PERLET+TRB->HABILI+TRB->TURMA				// Chave para busca de registros na tabela
Local cCampos := ''																				// Campos a serem exibidos na GetDados
Local cCpoVar := "JBU_NUMRA|JBU_CODCUR|JBU_PERLET|JBU_HABILI|JBU_TURMA"							// Campos para criacao de variaveis de memoria
Local aExibe  := {"JBU_NUMRA","JBU_NOMEAL","JBU_CODCUR","JBU_PERLET","JBU_HABILI","JBU_TURMA"}	// Campos exibidos na Enchoice()
Local nCnt    := 0 																				// Contador de registros para geracao do aCols
Local nOpca   := 0  																			// Recebe o valor de saida da DIALOG - Quando "1"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis Privates   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nUsado := 0
Private aTela[0][0]
Private aGets[0]
Private aHeader[0]
Private aDocItens := {}

dbSelectArea("JBU")
dbSetOrder(1) //JBU_FILIAL, JBU_NUMRA, JBU_CODCUR, JBU_PERLET, JBU_HABILI, JBU_TURMA, JBU_OCORR, R_E_C_N_O_, D_E_L_E_T_
JBU->( DBSeek(cKeyJBU) )
cAlias := "JBU"
cCampos := "JBU_OCORR|JBU_TIPO|JBU_DTIPO|JBU_DTOCOR|JBU_MOTIVO|JBU_ACAO|JBU_BLOQEN|JBU_DTAC1|JBU_DTAC2|JBU_NOTACA|JBU_NOTFIN|JBU_STATUS|JBU_HROCOR"
If JBU->( FieldPos("JBU_CODDIS") ) # 0
	cCampos += "|JBU_CODDIS|JBU_DDISCI"
EndIf
If JBU->( FieldPos("JBU_CODAVA") ) # 0
	cCampos += "|JBU_CODAVA|JBU_DAVALI"
EndIf
If JBU->( FieldPos("JBU_ATIVID") ) # 0
	cCampos += "|JBU_ATIVID|JBU_DATIVI"
EndIf

ACAMemory(cAlias,cCampos)
dbSelectArea("SX3")
MsSeek(cAlias)   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (x3_arquivo == cAlias)
	If X3USO(x3_usado) .And. cNivel >= x3_nivel .and.Trim(x3_Campo)$cCampos
		nUsado++
		Aadd(aHeader,{ alltrim( X3Titulo() ), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context } )
	EndIf
	dbSkip()
EndDo



DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
EnChoice( cAlias, JBU->(RecNo()), nOpc,,,,aExibe, aPosObj[1],, , , , , , ,.T. )

oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"AllwaysTrue","AllwaysTrue",,.T.)
AC540Load(TRB->NUMRA,TRB->CODCUR,TRB->PERLET,TRB->HABILI,TRB->TURMA)


SetKey(4,{ || a540Doc(cCampos, nOpc, .T.)})
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| (nOpca:=1,oDlg:End())},{||oDlg:End()},,{{"PMSDOC",{|| a540Doc(cCampos, nOpc, .T.)},STR0007}})
SetKey(4,NIL)
IF nOpcA == 1  // Operacao de exclusao confirmada
	Begin Transaction
	ACA540Grava(nOpc)
	End Transaction
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza os itens presentes na mBrowse³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AC540TRB()                                
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Select('TRB') > 0
	mBrowse( 6, 1,22,75,'TRB',aHeader)
endif
 
dbSelectArea( "TRB" )

Return nOpca

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA540TOk³ Autor ³ Edney Soares de Souza ³ Data ³ 07/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linhas da Getdados   								 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA540TOk()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA540		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA540TOk()
Local lRet       := .T. 													// Conteudo de retorno
Local nInd       := 0														// Indexador de laco For/Next
Local nPosHora	 := aScan( aHeader, { |x| Alltrim(x[2])=="JBU_HROCOR" } )	// Posicao do campo hora

For nInd:=1 To Len(aCols)
		If  !aCols[nInd][Len(aHeader)+1] .and. Empty(aCols[nInd][1])
			Help(" ",1,"REGNOIS")
			Exit	
			lRet := .F.
		Elseif Empty(GdFieldGet("JBU_DTOCOR"))
			MsgAlert(STR0029)
			Exit	   
			lRet := .F.		
		Elseif Empty(GdFieldGet("JBU_TIPO"))
			MsgAlert(STR0030)
			Exit		
			lRet := .F.
		Elseif Empty(GdFieldGet("JBU_MOTIVO"))
			MsgAlert(STR0031)
			Exit			
			lRet := .F.
		Elseif Empty(GdFieldGet("JBU_STATUS"))
			MsgAlert(STR0032)
			Exit	
			lRet := .F.
		Elseif nPosHora > 0
			if Empty(GdFieldGet("JBU_HROCOR"))
				MsgAlert(STR0033)
				Exit	
				lRet := .F.
			EndIf
		Endif
Next 


Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA540LOk³ Autor ³ Edney Soares de Souza ³ Data ³ 07/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linha da Getdados   								 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA540LOk()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA540		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA540LOk()
Local lRet      := .T.  // Conteudo de retorno
Local nPosHora	:= aScan( aHeader, { |x| Alltrim(x[2])=="JBU_HROCOR" } )		//Posicao do campo hora
Local nLinha    := oGetd:oBrowse:nAt

if !aCols[nLinha][Len(aHeader)+1] //Valida somente linhas nao deletadas.
	If  !aCols[n][Len(aHeader)+1] .and. Empty( aCols[n][1]) 
		Help(" ",1,"REGNOIS")
		lRet := .F.
	Elseif Empty(GdFieldGet("JBU_DTOCOR"))
		MsgAlert(STR0029)
		lRet := .F.
	Elseif Empty(GdFieldGet("JBU_TIPO"))
		MsgAlert(STR0030)
		lRet := .F.	
	Elseif Empty(GdFieldGet("JBU_MOTIVO"))
		MsgAlert(STR0031)
		lRet := .F.
	Elseif Empty(GdFieldGet("JBU_STATUS"))
		MsgAlert(STR0032)
		lRet := .F.
	ElseIf nPosHora > 0
		if Empty(GdFieldGet("JBU_HROCOR"))
			MsgAlert(STR0033)
			lRet := .F.	
		EndIf
	Endif
	If lRet 
		//Verifica se aluno esta alocado na disciplina
		JC7->( DBSetOrder(1) ) // JC7_FILIAL, JC7_NUMRA, JC7_CODCUR, JC7_PERLET, JC7_HABILI, JC7_TURMA, JC7_DISCIP, JC7_CODLOC, JC7_CODPRE, JC7_ANDAR, JC7_CODSAL, JC7_DIASEM, JC7_HORA1, JC7_SEQ, R_E_C_N_O_, D_E_L_E_T_
		If ! JC7->( DBSeek( xFilial("JC7") + M->JBU_NUMRA + M->JBU_CODCUR + M->JBU_PERLET + M->JBU_HABILI + M->JBU_TURMA + GdFieldGet("JBU_CODDIS") )) 
			//Verifica se esta alocado em outras grades		
			JC7->( DBSetOrder(8) ) //JC7_FILIAL, JC7_NUMRA, JC7_OUTCUR, JC7_OUTPER, JC7_OUTHAB, JC7_OUTTUR, JC7_DISCIP, R_E_C_N_O_, D_E_L_E_T_
			If ! JC7->( DBSeek( xFilial("JC7") + M->JBU_NUMRA + M->JBU_CODCUR + M->JBU_PERLET + M->JBU_HABILI + M->JBU_TURMA + GdFieldGet("JBU_CODDIS") ) )
				MsgAlert(STR0047)//"Aluno não está alocado nesta disciplina"
				lRet := .F.
			EndIf
		EndIf	
	EndIf
endif	

Return ( lRet )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA540Grava³ Autor ³ Edney Soares de Souza ³ Data ³ 07/12/01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua gravacao dos dados na tabela JBU (Ocorrências)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA540Grava(nOpc)					    				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc = 3-Inclusao,4-Alteracao,5-Exclusao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA540	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA540Grava(nOpc, cCodCur, cPerlet, cHabili, cTurma, aItens)
Local aAreaPe    := {}
Local lRet 		 := .T.		// Conteudo de retorno
Local nInd   	 := 0		// Indexador de laco For/Next
Local nDoc       := 0
Local nExc       := 0
Local nMem       := 0

Local nCodDis    := JBU->( FieldPos("JBU_CODDIS") )
Local nCodAva    := JBU->( FieldPos("JBU_CODAVA") )
Local nAtivid    := JBU->( FieldPos("JBU_ATIVID") )

Local nPosCodDis := 0
Local nPosCodAva := 0
Local nPosAtivid := 0

Local nPosTIPO   := aScan( aHeader, { |x| Alltrim(x[2])=="JBU_TIPO" } )
Local nPosDTOCOR := aScan( aHeader, { |x| Alltrim(x[2])=="JBU_DTOCOR" } )
Local nPosHROCOR := aScan( aHeader, { |x| Alltrim(x[2])=="JBU_HROCOR" } )
Local nPosBLOQEN := aScan( aHeader, { |x| Alltrim(x[2])=="JBU_BLOQEN" } )
Local nPosDTAC1  := aScan( aHeader, { |x| Alltrim(x[2])=="JBU_DTAC1" } )
Local nPosDTAC2  := aScan( aHeader, { |x| Alltrim(x[2])=="JBU_DTAC2" } )
Local nPosNOTACA := aScan( aHeader, { |x| Alltrim(x[2])=="JBU_NOTACA" } )
Local nPosNOTFIN := aScan( aHeader, { |x| Alltrim(x[2])=="JBU_NOTFIN" } )
Local nPosSTATUS := aScan( aHeader, { |x| Alltrim(x[2])=="JBU_STATUS" } )

Default aItens := {}                     
If nCodDis # 0
	nPosCodDis := aScan( aHeader, { |x| Alltrim(x[2])=="JBU_CODDIS" } )
EndIf

If nCodAva # 0
	nPosCodAva := aScan( aHeader, { |x| Alltrim(x[2])=="JBU_CODAVA" } )
EndIf	      

If nAtivid # 0                                                         
	nPosAtivid := aScan( aHeader, { |x| Alltrim(x[2])=="JBU_ATIVID" } )
EndIf 
	
// PE criado apos a confirmação da tela de ocorrencias.
If ExistBlock ("AC540CONF")
	aAreaPe := getArea()
	ExecBlock( "AC540CONF", .F., .F., { nOpca } )
	RestArea(aAreaPE)
EndIf
	

/********************************************************************************************
Verifica se a inclusao foi chamada por outro ponto do programa; se chamado pela ACA540Inc2,
deve ser feito a copia.*/
If Len(aItens) > 0		//Foi executado pela funcao ACA540Inc2, pois recebeu o parametro preenchido
	aCols := aClone (aItens)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Varre aCols considerando somente linhas validas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd:=1 To Len(aCols)
	
	dbSelectArea("JBU")
	dbSetOrder(1)
	
	If MsSeek(xFilial("JBU")+M->JBU_NUMRA+M->JBU_CODCUR+M->JBU_PERLET+M->JBU_HABILI+M->JBU_TURMA+aCols[nInd][1])
		
		RecLock("JBU",.F.)
		
		If (nOpc == 5) .or. ( aCols[nInd][Len(aHeader)+1] .and. (nOpc == 4 .or. nOpc == 3 ) )
			
			dbDelete()
			nExc ++

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Exclui campos memos virtuais³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Type("aMemos") == "A"
				For nMem := 1 To Len(aMemos)
					MSMM(&(aMemos[nMem][1]),,,,2)
				Next
			EndIf
		Else
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Alteracao de registros existentes ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JBU->JBU_TIPO := aCols[nInd][nPosTIPO]
			JBU->JBU_DTOCOR := aCols[nInd][nPosDTOCOR]
			JBU->JBU_BLOQEN := aCols[nInd][nPosBLOQEN]
			JBU->JBU_DTAC1 := aCols[nInd][nPosDTAC1]
			JBU->JBU_DTAC2 := aCols[nInd][nPosDTAC2]
			JBU->JBU_NOTACA := aCols[nInd][nPosNOTACA]
			JBU->JBU_NOTFIN := aCols[nInd][nPosNOTFIN]
			JBU->JBU_STATUS := aCols[nInd][nPosSTATUS]
			If nPosHROCOR > 0		//Possui os campos da tabela
				JBU->JBU_USER  := cUserName
				JBU->JBU_DTCAD := Date()
				JBU->JBU_HROCOR := aCols[nInd][nPosHROCOR]										
			Endif

			If nCodDis # 0
				JBU->JBU_CODDIS := aCols[nInd][nPosCodDis]
			EndIf
	 
			If nCodAva # 0
			    JBU->JBU_CODAVA := aCols[nInd][nPosCodAva]
			EndIf
			
			If nAtivid # 0
				JBU->JBU_ATIVID := aCols[nInd][nPosAtivid]
			EndIf				

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza campos memo se for inclusao ou alteracao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Type("aMemos") == "A"
				For nMem := 1 To Len(aMemos)
					cMemo := aCols[nInd][GDFieldPos(aMemos[nMem][2])]

					If	Inclui
						MSMM(,TamSx3(aMemos[nMem][2])[1],,cMemo,1,,,"JBU",aMemos[nMem][1])
					Else
						MSMM(&(aMemos[nMem,1]),TamSx3(aMemos[nMem][2])[1],,cMemo,1,,,"JBU",aMemos[nMem][1])
					EndIf
				Next
			EndIf
		EndIf
		
		MsUnLock()
		//ABRIR PONTO DE ENTRADA PARA MANDAR EMAIL DE NOTIFICACAO
		If nOpc <> 5 // se nao for exclusao
			If ( JBU->JBU_NOTACA == '1' .OR. JBU->JBU_NOTFIN == '1' ) .AND. JBU->JBU_STATUS == '2'  //se tiver setado o campo NotResp e NotFin para sim e o Status como Pendente 
				lRet := AC540MAIL( JBU->JBU_NUMRA, JBU->JBU_TIPO, JBU->JBU_NOTACA, JBU->JBU_NOTFIN, JBU->JBU_MEMO1, JBU->JBU_MEMO2 )
			Endif
		EndIf
	Else
		
		If !aCols[nInd][Len(aHeader)+1]
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inclusao de registros existentes  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("JBU",.T.)
			JBU->JBU_FILIAL := xFilial("JBU")
			JBU->JBU_NUMRA := Iif(Empty(M->JBU_NUMRA ),cCodCur,M->JBU_NUMRA )
			JBU->JBU_CODCUR := Iif(Empty(M->JBU_CODCUR),cCodCur,M->JBU_CODCUR)
			JBU->JBU_PERLET := Iif(Empty(M->JBU_PERLET),cPerlet,M->JBU_PERLET)
			JBU->JBU_HABILI := Iif(Empty(M->JBU_HABILI),cHabili,M->JBU_HABILI)
			JBU->JBU_TURMA  := Iif(Empty(M->JBU_TURMA),cTurma, M->JBU_TURMA )
			If nPosHROCOR > 0		//Possui os campos da tabela
				JBU->JBU_USER  := cUserName
				JBU->JBU_DTCAD := Date()
				JBU->JBU_HROCOR := aCols[nInd][nPosHROCOR]										
			Endif

			If nCodDis # 0
				JBU->JBU_CODDIS := aCols[nInd][nPosCodDis]
			EndIf
	 
			If nCodAva # 0
			    JBU->JBU_CODAVA := aCols[nInd][nPosCodAva]
			EndIf
			
			If nAtivid # 0
				JBU->JBU_ATIVID := aCols[nInd][nPosAtivid]
			EndIf				
			
			JBU->JBU_OCORR  := aCols[nInd][1]
			JBU->JBU_TIPO   := aCols[nInd][nPosTIPO]
			JBU->JBU_DTOCOR := aCols[nInd][nPosDTOCOR]
			JBU->JBU_BLOQEN := aCols[nInd][nPosBLOQEN]
			JBU->JBU_DTAC1  := aCols[nInd][nPosDTAC1]
			JBU->JBU_DTAC2  := aCols[nInd][nPosDTAC2]
			JBU->JBU_NOTACA := aCols[nInd][nPosNOTACA]
			JBU->JBU_NOTFIN := aCols[nInd][nPosNOTFIN]
			JBU->JBU_STATUS := aCols[nInd][nPosSTATUS]
			MsUnLock()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza campos memo se for inclusao ou alteracao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Type("aMemos") == "A"
				For nMem := 1 To Len(aMemos)
					cMemo := aCols[nInd][GDFieldPos(aMemos[nMem][2])]

					If	Inclui
						MSMM(,TamSx3(aMemos[nMem][2])[1],,cMemo,1,,,"JBU",aMemos[nMem][1])
					Else
						MSMM(&(aMemos[nMem,1]),TamSx3(aMemos[nMem][2])[1],,cMemo,1,,,"JBU",aMemos[nMem][1])
					EndIf
				Next
			EndIf
			
			 If nOpc <> 5 // se nao for exclusao
				If ( JBU->JBU_NOTACA == '1' .OR. JBU->JBU_NOTFIN == '1' ) .AND. JBU->JBU_STATUS == '2'  //se tiver setado o campo NotResp e NotFin para sim e o Status como Pendente 
					lRet := AC540MAIL( JBU->JBU_NUMRA, JBU->JBU_TIPO, JBU->JBU_NOTACA, JBU->JBU_NOTFIN, JBU->JBU_MEMO1, JBU->JBU_MEMO2 )
				Endif
			EndIf

			If __lSX8 .And. nOpc == 3
				ConfirmSX8()
			Else
				RollBackSX8()
			Endif
			
		EndIf
		
	EndIf
	
	if ExistBlock("AC540Grv") .and. nOpc > 2
		ExecBlock("AC540Grv",.F.,.F., nOpc)
	endif
	
	dbSelectArea("JC9")
	dbSetOrder(1)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Varre aCols considerando somente linhas validas  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpc == 5
		a540Doc( Nil, nOpc, .F.)
	Endif
	
	For nDoc:=1 To Len(aDocItens)
		
		If aDocItens[nDoc][2] == nInd
			
			If ! Empty(aDocItens[nDoc][4])
				
				JC9->(dBGoto(aDocItens[nDoc][4]))
				RecLock("JC9",.F.)
				
				If (nOpc == 5) .or. ( aCols[nInd][Len(aHeader)+1] .and. nOpc == 4 ) .or. Empty(aDocItens[nDoc][1])
					
					dbDelete()
					nExc ++

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Exclui campos memos virtuais³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Type("aMemos") == "A"
						For nMem := 1 To Len(aMemos)
							MSMM(&(aMemos[nMem][1]),,,,2)
						Next
					EndIf
				Else
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Alteracao de registros existentes ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JC9->JC9_DOCTO := aDocItens[nDoc][1]
					
				EndIf
				
				MsUnLock()
			Else
				
				If !aCols[nInd][Len(aHeader)+1]
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Inclusao de registros existentes  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					RecLock("JC9",.T.)
					
					JC9->JC9_FILIAL := xFilial("JC9")
					JC9->JC9_NUMRA := Iif(Empty(M->JBU_NUMRA ),cCodCur,M->JBU_NUMRA )
					JC9->JC9_CODCUR := Iif(Empty(M->JBU_CODCUR),cCodCur,M->JBU_CODCUR)
					JC9->JC9_PERLET := Iif(Empty(M->JBU_PERLET),cPerlet,M->JBU_PERLET)
					JC9->JC9_HABILI := Iif(Empty(M->JBU_HABILI),cHabili,M->JBU_HABILI)
					JC9->JC9_TURMA  := Iif(Empty(M->JBU_TURMA),cTurma, M->JBU_TURMA )
					JC9->JC9_OCORR := STRZERO(nInd,2)
					JC9->JC9_ITEM := STRZERO(aDocItens[nDoc][3],2)
					JC9->JC9_DOCTO := aDocItens[nDoc][1]
					MsUnLock()
					
					If __lSX8 .And. nOpc == 3
						ConfirmSX8()
					Else
						RollBackSX8()
					Endif
					
				EndIf
			EndIf
		Endif
	Next nDoc
	
Next nInd

Return(lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A540CodCurºAutor  ³Edney S. de Souza   º Data ³  02/23/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Traz os dados ativos para aquele aluno+curso                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A540CodCur(cAluno,cCodCur)
Local lRet := .F.
If ! Empty(cAluno) .and. ! Empty(cCodCur)
	JC7->(dbSetOrder(1)) // JC7_FILIAL, JC7_NUMRA, JC7_CODCUR, JC7_PERLET, JC7_HABILI, JC7_TURMA, JC7_DISCIP, JC7_CODLOC, JC7_CODPRE, JC7_ANDAR, JC7_CODSAL, JC7_DIASEM, JC7_HORA1, JC7_SEQ, R_E_C_N_O_, D_E_L_E_T_

	If JC7->(dbSeek(xFilial("JC7")+cAluno+cCodCur)) 
		lRet := .T.
	Else
		JC7->(dbSetOrder(8)) // JC7_FILIAL, JC7_NUMRA, JC7_OUTCUR, JC7_OUTPER, JC7_OUTHAB, JC7_OUTTUR, JC7_DISCIP, R_E_C_N_O_, D_E_L_E_T_
		If JC7->(dbSeek(xFilial("JC7")+cAluno+cCodCur)) 
			lRet := .T.		
		EndIf	
	EndIf		
EndIf
If ! Empty(cAluno) .and. Empty(cCodCur)
	JBE->(dbSetOrder(3))
	JBE->(dbSeek(xFilial("JBE")+"1"+cAluno))
	m->JBU_CODCUR := JBE->JBE_CODCUR
	lRet := .T.
EndIf

If lRet
	AC540Load(M->JBU_NUMRA,M->JBU_CODCUR,M->JBU_PERLET,M->JBU_HABILI,M->JBU_TURMA)
EndIf
Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A540Doc   ºAutor  ³Edney S. de Souza   º Data ³  02/23/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Traz os documentos daquela ocorrência                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function a540Doc(cCampos, nOpc, lShowDlg)
Local nDoc    := 1
Local aLocDoc := {}
Local nQtd    := 0

If nOpc == 5 .or. Empty(Readvar()) .or. Substr(Readvar(),4) $ cCampos
	JC9->(dbSetOrder(1))
	JC9->(dbSeek(xFilial("JC9")+M->JBU_NUMRA+M->JBU_CODCUR+M->JBU_PERLET+M->JBU_HABILI+M->JBU_TURMA))
	
	If Empty(aDocItens)
		While ! JC9->(Eof()) .and. xFilial("JC9")+M->JBU_NUMRA+M->JBU_CODCUR+M->JBU_PERLET+M->JBU_HABILI+M->JBU_TURMA == JC9->JC9_FILIAL+JC9->JC9_NUMRA+JC9->JC9_CODCUR+JC9->JC9_PERLET+JC9->JC9_HABILI+JC9->JC9_TURMA
			aadd(aDocItens,{JC9->JC9_DOCTO,Val(JC9->JC9_OCORR),Val(JC9->JC9_ITEM),JC9->(Recno())})
			JC9->(DbSkip())
		EndDo
	EndIF
	
	If lShowDlg
		For nDoc := 1 to Len(aDocItens)
			If aDocItens[nDoc][2] == n
				aadd(aLocDoc,{aDocItens[nDoc][1],nDoc})
			EndIf
		Next nDoc
		If Empty(aLocDoc)
			aLocDoc := {{Space(256),0}}
		EndIf
		
		DEFINE MSDIALOG oDocWindow TITLE STR0007 FROM 10,15 TO 270,280 OF GetWndDefault() PIXEL
		
		@ 2,2 LISTBOX oDoc FIELDS HEADER STR0008 FIELDSIZES 256 SIZE 130,105  PIXEL OF oDocWindow
		
		oDoc:SetArray(aLocDoc)
		
		oDoc:bLDblClick := { || aLocDoc[oDoc:nAt][1] := cGetFile ( "*.*" , STR0008, 1, "C:\", .F., GETF_LOCALHARD) }
		
		
		oDoc:bLine := { || {aLocDoc[oDoc:nAt][1]}}
		
		DEFINE SBUTTON FROM 115,45 TYPE 3 ACTION { || aLocDoc[oDoc:nAt][1] := SPACE(256),oDoc:Refresh() } ENABLE PIXEL OF oDocWindow
		
		DEFINE SBUTTON FROM 115,75 TYPE 4 ACTION { || aadd(aLocDoc,{cGetFile ( "*.*" , STR0008, 1, "C:\", .F., GETF_LOCALHARD),0}),oDoc:Refresh() } ENABLE PIXEL OF oDocWindow
		
		DEFINE SBUTTON FROM 115,105 TYPE 1 ACTION oDocWindow:End()ENABLE PIXEL OF oDocWindow
		
		ACTIVATE MSDIALOG oDocWindow CENTERED
		
		For nDoc := 1 to Len(aLocDoc)
			If ! Empty(aLocDoc[nDoc][1])
				nQtd ++
				if aLocDoc[nDoc][2] == 0
					aadd(aDocItens,{aLocDoc[nDoc][1],n,nQtd,0})
				Else
					aDocItens[aLocDoc[nDoc][2]][1] := aLocDoc[nDoc][1]
					aDocItens[aLocDoc[nDoc][2]][3] := nQtd
				EndIf
			Elseif ! Empty(aLocDoc[nDoc][2])
				aDocItens[aLocDoc[nDoc][2]][1] := ""
				aDocItens[aLocDoc[nDoc][2]][3] := 0
			EndIf
		Next nDoc
	Endif
EndIF
Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA540   ºAutor  ³Juliano Saggiomo    º Data ³  08/20/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para buscar os dados do aluno e do responsavel       º±±
±±º          ³a ser notificado na ocorrencia                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
function AC540MAIL( cNumra, cAdvert, cEnvAc, cEnvFin, cMemo1 , cMemo2 )
Local lRet   := .T.           
Local cQuery := ""

cquery := " SELECT JC1_NOME, JC1_EMAIL, JC1_TIPO, JA2_NOME FROM" + RETSQLNAME("JC1") +" JC1, "+ RETSQLNAME("JA2")+" JA2 "
cQuery += " WHERE JC1_FILIAL = '"+ xFilial("JC1") + "'"
cQuery += " AND JA2_FILIAL = '"+ xFilial("JA2") + "'"
cQuery += " AND JC1_NUMRA = '" + cNumra + "'"
cQuery += " AND JC1_NUMRA = JA2_NUMRA "

// verifica para quem vai o email
if cEnvAc == "1" .AND. cEnvFin = "1" 
   cQuery += " AND JC1_TIPO IN('1','2','3') " //ambos
elseif cEnvAc == "1"
   cQuery += " AND JC1_TIPO IN('1','3') " // academico
else
   cQuery += " AND JC1_TIPO IN('2','3') " // financeiro
endif


cQuery += " AND JC1.D_E_L_E_T_ <> '*'"
cQuery += " AND JA2.D_E_L_E_T_ <> '*'"
cQuery := ChangeQuery(cQuery)
 
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SENDMAIL", .F., .T.)

While ! SENDMAIL->( Eof() )
	
	If ExistBlock( "Ac540MSG" )
		lRetMsg := ExecBlock("Ac540MSG", .F., .F., { alltrim(SENDMAIL->JC1_NOME), alltrim(SENDMAIL->JC1_EMAIL), SENDMAIL->JC1_TIPO , alltrim(SENDMAIL->JA2_NOME), cAdvert, cMemo1, cMemo2 } )
		if ! lRetMsg
			AddErrorLog( STR0009 )//ERRO NO ENVIO DO EMAIL CANDIDATO :
		endif
	endif
	
	
	SENDMAIL->( dbskip() )
End

SENDMAIL->( dbclosearea() )
return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC540DAtiv ºAutor  ³ Gustavo Henrique   º Data ³  23/12/04 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna a descricao da atividade selecionada no campo      º±±
±±º          ³ M->JBU_ATIVID                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA540                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC540DAtiv()
Return Posicione("JDA",1,xFilial("JDA")+JBU->(JBU_CODCUR+JBU_PERLET+JBU_HABILI+JBU_TURMA+JBU_CODDIS+JBU_CODAVA+JBU_ATIVID),"JDA_DESC")


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACA540Aval ºAutor  ³ Denis Dias         º Data ³  13/04/05 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna a descricao da avaliacao selecionada no campo      º±±
±±º          ³ M->JBU_CODAVA                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA540                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA540Aval()
Return Posicione("JBQ",3,xFilial("JBQ")+JBU->(JBU_CODCUR+JBU_PERLET+JBU_HABILI+JBU_CODAVA),"JBQ_DESC")


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC540VldAti ºAutor  ³ Gustavo Henrique   º Data ³ 23/12/04 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida o campo referente a atividade apos a digitacao      º±±
±±º          ³ do mesmo na ACmBrowse                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA540                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC540VldAti()
           
Local lRet := .T.

If ! Empty( M->JBU_ATIVID )
	lRet := ExistCpo( "JDA", M->( JBU_CODCUR + JBU_PERLET + JBU_HABILI + JBU_TURMA + GDFieldGet("JBU_CODDIS") + GDFieldGet("JBU_CODAVA") + JBU_ATIVID ), 1 )
EndIf
	
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACA540DossºAutor  ³Leandro da silva    ºdata  º 06/04/04    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ mostra uma tela apresentando os requerimento solicitado para±±
±±º          ³ o aluno na instituição                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA540Doss( cNumRa, cCodCur, cPerlet, cHabili , cTurma, lVisualiza )
Local aArea			:= GetArea()  		//Salva a area de trabalho do Protheus
Local oDlg2     	:= Nil
Local cTitulo  		:= STR0010
Local n1, n2		:= 0
Local lExec			:= .T.
Local lMatriculado  //Indica se o aluno esta ou nao matriculado  
Local cAtivo		:= "1|9|A"//1=Sim, 9=Debitos Financeiros, A=Integralizado   
Local lAtivo		:= .T. //Indica se o aluno esta ou nao ativo no periodo letivo selecionado  
Local lTemOcorr		//Indica se o aluno tem ou nao Ocorrencias cadatradas

Private oLbx     
Private aVetor   	:= {}   

Default lVisualiza  := .F.

if Empty(cNumRA)
	Aviso(STR0038,STR0039,{"OK"}) //"Aviso"###"Informe o RA para prosseguir !"
	Return
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica (JBE_ATIVO) no periodo letivo selecionado para permitir incluir ocorrencias para o aluno apenas      ³
//³no periodo letivo em que o mesmo estiver "1=Ativo(sim)" ou "9=Debitos Financeiros" ou "A=Integralizado"       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBE->( dbSetOrder(1) )
JBE->( dbSeek( xFilial( "JBE" ) + cNumRa + cCodCur + cPerlet + cHabili + cTurma) )
if !JBE->JBE_ATIVO $ cAtivo //1=Sim, 9=Debitos Financeiros, A=Integralizado 
	lAtivo := .F. //Quando o aluno nao esta ativo no periodo letivo selecionado
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o aluno possui ocorrencias cadastradas no período letivo selecionado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBU->( dbSetOrder(1) )  
if JBU->( dbSeek( xFilial( "JBU" ) + cNumRa + cCodCur + cPerlet + cHabili + cTurma) )
	lTemOcorr := .T.
else
	lTemOcorr := .F. 
endif

if lTemOcorr .and. !lAtivo
	MsgAlert(STR0035+cPerlet+".",cTitulo) //"Só será possível visualizar as ocorrências deste aluno, pois o mesmo não está mais cursando o período letivo "
elseif !lTemOcorr .and. !lAtivo
	Aviso(STR0036, STR0037, {"Ok"})  //"Atenção"###"Não existem ocorrências a serem consultadas para este aluno."
	Return 
endif

AjustaSx() //Primeiro, ajusta a base de dados
aVetor := ACA540Lst(cNumra) 

If Len( aVetor ) == 0 .and. lAtivo //Se o aluno nao tiver nenhuma ocorrencia cadastrada e estiver ativo no periodo letivo selecionado, permite cadastrar Ocorrencias
	if lVisualiza                               
		Aviso(STR0038,STR0040,{"OK"}) //"Aviso"###"O Aluno em questão não possui Ocorrências a serem consultadas ! Como a permissão do seu usuário é somente de Visualização, não será possível prosseguir ! Cadastros somente serão permitidos para usuários pré-cadastrados para tal funcionalidade !"
		Return Nil	
	else
		If MsgYesNo(STR0011 + STR0027, cTitulo )
			AC540LstRf( cNumRa, cCodCur, cPerlet, cHabili , cTurma, .F. )
		Endif
	endif
	Return
Endif

n1      := LoadBitmap( GetResources(), "BR_VERDE" )
n2      := LoadBitmap( GetResources(), "BR_VERMELHO" )
//+-----------------------------------------------+
//| Monta a tela para usuario visualizar consulta |
//+-----------------------------------------------+
DEFINE MSDIALOG oDlg2 TITLE cTitulo FROM 000,000 TO ACCalcTam(386),ACCalcTam(786) PIXEL
@ 010,010 LISTBOX oLbx FIELDS HEADER ;
" ",STR0013,STR0014, STR0018 , STR0015, STR0016, STR0017, STR0019;
SIZE ACCalcTam(380),ACCalcTam(150) OF oDlg2 PIXEL ON DBLCLICK( EdList(oLbx:nAt))

oLbx:SetArray( aVetor )
oLbx:bLine := {|| { Iif(aVetor[oLbx:nAt,10]== '1',n1,n2),;
aVetor[oLbx:nAt,15],;	//Data cadastro sistema
aVetor[oLbx:nAt,13],;	//Hora
aVetor[oLbx:nAt,14],;	//Ocorrencia (Motivo)
aVetor[oLbx:nAt,2],;	//Curso
aVetor[oLbx:nAt,5],;	//Periodo
aVetor[oLbx:nAt,7],;	//Turma
aVetor[oLbx:nAt,11]}}	//Usuario

@ 183,10 SAY STR0020 SIZE 90,007 PIXEL OF oDlg2

DEFINE SBUTTON oFechar  FROM ACCalcTam(163),ACCalcTam(325) TYPE 1 ACTION oDlg2:End() ENABLE OF oDlg2
DEFINE SBUTTON oLegenda FROM ACCalcTam(163),ACCalcTam(295) ACTION Legenda() ENABLE OF oDlg2
if lAtivo .and. !lVisualiza//Se o aluno estiver ativo, o botao "Incluir" eh apresentado na tela permitindo a inclusao de Ocorrencias
	DEFINE SBUTTON FROM ACCalcTam(163),ACCalcTam(260) TYPE 4 ACTION AC540LstRf( cNumRa, cCodCur, cPerlet, cHabili , cTurma, .T. ) ENABLE OF oDlg2
endif
oLegenda:cTitle := STR0021
oFechar:cTitle	:= STR0026

ACTIVATE MSDIALOG oDlg2 CENTER

RestArea ( aArea )
Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC540LstRfºAutor  ³Eduardo de Souza    ºdata  º 26/Jan/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Chama a rotina de inclusao e depois atualiza o list, para  º±±
±±º          ³ casos que algum item foi incluido.                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC540LstRf( cNumRa, cCodCur, cPerlet, cHabili , cTurma, lRefresh )
Local n1, n2	:= 0                                  
/****************************************************************************
Chama a funcao de inclusao de nova ocorrencia*/
ACA540Inc2(cNumRa, cCodCur, cPerlet, cHabili , cTurma )
/****************************************************************************
Atualiza o list box */
aVetor := ACA540Lst(cNumra) 
If len(aVetor) > 0 .And. lRefresh //Ja possui item e fara o refresh
	n1	:= LoadBitmap( GetResources(), "BR_VERDE" )
	n2  := LoadBitmap( GetResources(), "BR_VERMELHO" )
	oLbx:SetArray( aVetor )
	oLbx:bLine := {|| { Iif(aVetor[oLbx:nAt,10]== '1',n1,n2),;
	aVetor[oLbx:nAt,12],;	//Data cadastro sistema
	aVetor[oLbx:nAt,13],;	//Hora
	aVetor[oLbx:nAt,14],;	//Ocorrencia (Motivo)
	aVetor[oLbx:nAt,2],;	//Curso
	aVetor[oLbx:nAt,5],;	//Periodo
	aVetor[oLbx:nAt,7],;	//Turma
	aVetor[oLbx:nAt,11]}}	//Usuario
Endif
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACA540Lst ºAutor  ³Eduardo de Souza    ºdata  º 26/Jan/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ retorna um vetor contendo ocorrencias cadastradas do aluno º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA540Lst(cNumRa)
Local aRet 		:= {}
Local dDataAtu  := dDatabase //Data atual do sistema para atualização das Ocorrencias

dbSelectArea("JBU")
dbSetOrder(1)
dbSeek(xFilial("JBU") + cNumRa )

//+-------------------------------------+
//| Carrega o vetor conforme a condicao |
//+-------------------------------------+
While !Eof() .And. JBU->JBU_FILIAL == xFilial("JBU") .AND. JBU->JBU_NUMRA == cNumRa
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a Data indicada durante o cadastro da Ocorrencia e menor do que a Data Atual do sistema³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if dDataAtu > JBU->JBU_DTAC2
		Reclock("JBU", .F.)
		JBU->JBU_STATUS := "1"
		JBU->( MsUnlock() )
	endif
	
	aAdd( aRet, { JBU_FILIAL ,;
	JBU_CODCUR+" "+posicione("JAH",1,xFILIAL("JAH")+JBU->JBU_CODCUR,"JAH_DESC"),; //2
	JBU_NUMRA ,; 	//3
	JBU_CODCUR ,; 	//4
	JBU_PERLET ,; 	//5
	JBU_HABILI ,; 	//6
	JBU_TURMA  ,; 	//7
	JBU_OCORR ,; 	//8
	JBU_TIPO  ,; 	//9
	JBU_STATUS,; 	//10
	JBU_USER,; 		//11 
	JBU_DTOCOR,; 	//12
	JBU_HROCOR, ; 	//13
	Iif(!Empty(JBU_TIPO), JBU_TIPO+" "+ Tabela("FA",JBU->JBU_TIPO),""),; //14
	JBU_DTCAD,; //15
	JBU_MEMO1 } ) //16
	dbSkip()
End
/**********************************************************************************
Ordena o vetor */
aSort(aRet,,,{|x,y| DTOS(x[12]) + x[13] > DTOS(y[12]) + y[13] })
Return aRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³EdList    ºAutor  ³Leandrosd            º Data ³  06/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Legenda da tela                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function EdList( nPos )
Local cKey := ""
Private cCadastro := STR0025
Private lRefresh := .T.
Private aRotina := {}
Private lWebInc := .F.
//Inclui o aRotina, pois a tela nao esta vinculada a uma mbrowse.
aAdd( aRotina, {"","",0,1} )
aAdd( aRotina, {"","",0,2} )
aAdd( aRotina, {"","",0,3} )
aAdd( aRotina, {"","",0,4} )
aAdd( aRotina, {"","",0,5} )
//Define a chave para apresentar os detalhes do item selecionado.
cKey := aVetor[nPos,1]+aVetor[nPos,3]+aVetor[nPos,4]+aVetor[nPos,5]+aVetor[nPos,6]+;
	aVetor[nPos,7]+aVetor[nPos,8]

dbSelectArea("JBU")
dbSetOrder(1)
dbSeek(cKey)
CursorWait()
aXvisual("JBU",RecNo(),2)
oLbx:Refresh()
CursorArrow()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³legend    ºAutor  ³Leandrosd            º Data ³  06/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Legenda da tela                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Legenda()

Local aleg   := {{"BR_VERDE",STR0012},{"BR_VERMELHO", STR0022 }}

BrwLegenda(STR0023,STR0024,aLeg)

return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA540Inc2³ Autor ³ Eduardo de Souza      ³ Data ³23/Jan/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de inclusao de Ocorrências                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA540Inc2(ExpC1, ExpC2, ExpC3, ExpC4, ExpC5)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Numero RA                                          ³±±
±±³          ³ ExpC2 = Codigo do Curso Vigente                            ³±±
±±³          ³ ExpC3 = Periodo Letivo                                     ³±±
±±³          ³ ExpC4 = Habilitacao                                        ³±±
±±³          ³ ExpC5 = Turma                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA540Inc2                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA540Inc2(cNumRa, cCodCur, cPerletivo, cHabilitacao, cTurmas )

Local aArea	  := GetArea()
Local cCpoVar := "JBU_NUMRA|JBU_CODCUR|JBU_PERLET|JBU_HABILI|JBU_TURMA"	// Campos para criacao de variaveis de memoria
Local aExibe  := {"JBU_CODCUR","JBU_DESCUR","JBU_PERLET","JBU_TURMA","JBU_HABILI","JBU_DHABIL"}  // Campos exibidos na Enchoice()
Local aAltera := {}				// Campo editavel da Enchoice()
Local nOpca   := 0  								// Recebe o valor de saida da DIALOG - Quando "1"
Local nOpc	  := 3
Local cAlias  := "JBU"
Local nReg    := 0
Local cCampos := "JBU_OCORR|JBU_TIPO|JBU_DTIPO|JBU_DTOCOR|JBU_MOTIVO|JBU_ACAO|JBU_BLOQEN|JBU_DTAC1|JBU_DTAC2|JBU_NOTACA|JBU_NOTFIN|JBU_STATUS"	// Campos a serem exibidos na GetDados
Local cArqTRA := CriaTrab(,.F.)
Local cQuery  := ""
Local aRecJBU := {}
// operacao foi confirmada
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis Privates   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nUsado := 0
Private nCnt   := 0
Private aTela[0][0]
Private aGets[0]
Private aDocItens := {}    
Private aPosEnch  := {} 
Private n

Private cCadastro := STR0006 //"Cadastro de Ocorrências"
Private aSize	   := MsAdvSize(,.F.,430)
Private aObjects  := {}
Private aPosObj   := {}
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario
Private oGetd                                                                //Objeto getDados
AAdd( aObjects, { 315,  70, .T., .t. } )
AAdd( aObjects, { 100, 100, .t., .t. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

Private aMemos    := {  { "JBU_MEMO1", "JBU_MOTIVO" },;
{ "JBU_MEMO2", "JBU_ACAO"   } }

Private oDlg

Private	aRotina := { { , , 0, 1 },;	// Pesquisar
{ , , 0, 2 },;	// Visualizar
{ , , 0, 3 },;	// Incluir
{ , , 0, 4 },;	// Alterar
{ , , 0, 5 } }	// Excluir
Private aHeader[0]
Private aCols[0]

AjustaSX() 				//Chama atualizador da base de dados
CursorWait()

if Empty(cNumRA)
	Aviso(STR0038,STR0039,{"OK"}) //"Aviso"###"Informe o RA para prosseguir !"
	Return
endif

INCLUI := .T.         //Deixa em ponto de 7
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna o ponteiro dos arquivos.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Seleciona disciplinas existentes na JC7 para posterior inclusção na tabela JHU
cQuery := "Select JBU_OCORR, JBU_DTCAD,JBU_HROCOR,Max( R_E_C_N_O_ ) REC "
cQuery += "  from "+RetSQLName("JBU")
cQuery += " where JBU_FILIAL = '"+xFilial("JBU")+"' and D_E_L_E_T_ = ' ' "
cQuery += "   and JBU_NUMRA  = '"+cNumRa+"' "
cQuery += "   and JBU_CODCUR = '"+cCodCur+"' "
cQuery += "   and JBU_PERLET = '"+cPerletivo+"' "
cQuery += "   and JBU_HABILI = '"+cHabilitacao+"' "
cQuery += "   and JBU_TURMA  = '"+cTurmas+"' "
cQuery += "   group by JBU_OCORR,JBU_DTCAD,JBU_HROCOR "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTRA, .F., .F. )

while (cArqTRA)->( !eof() )
	if !Empty( (cArqTRA)->JBU_OCORR )
		aAdd( aRecJBU, { (cArqTRA)->REC, (cArqTRA)->JBU_DTCAD, (cArqTRA)->JBU_HROCOR } )
	endif
	(cArqTRA)->( dbSkip() )
end
(cArqTRA)->( dbCloseArea() )
dbSelectArea("JBE")
//Ordena o Array conforme valores passados
aRecJBU := aSort( aRecJBU,,, {|x,y| x[2]+x[3] > y[2]+y[3]} )

if Len(aRecJBU) > 0
	nReg    := aRecJBU[1,1]
endif

JBU->( dbGoTo( nReg ) )
AcaMemory(cAlias,cCpoVar)

DEFINE MSDIALOG oDlg TITLE OemtoAnsi(cCadastro) From 0,0 to ACCalcTam(386),ACCalcTam(786) of oMainWnd PIXEL 
aPosEnch := {,,(oDlg:nClientHeight - 4)/2,}  // ocupa todo o  espaço da janela
EnChoice( cAlias, nReg, nOpc,,,,aExibe, aPosEnch, aAltera, , , , , , ,.T. )

/**********************************************************************************
Armazena na memoria as variaveis a serem utilizadas na gravacao dos dados.*/
ACA540GetD(cNumRa, cCodCur, cPerletivo, cHabilitacao, cTurmas)

M->JBU_NUMRA  := cNumra
M->JBU_NOMEAL := Posicione("JA2",1,xFilial("JA2")+cNumra,"JA2_NOME")
M->JBU_CODCUR := cCodCur
M->JBU_DESCUR := Posicione("JAH",1,xFilial("JAH")+cCodCur,"JAH_DESC")
M->JBU_PERLET := cPerletivo
M->JBU_HABILI := cHabilitacao
M->JBU_DHABIL := Posicione("JDK",1,xFilial("JDK")+cHabilitacao,"JDK_DESC")
M->JBU_TURMA  := cTurmas

CursorArrow()

SetKey(4,{ || a540Doc(cCampos, nOpc, .T.)})
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. oGetd:TudoOk(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()},,{{"PMSDOC",{|| a540Doc(cCampos, nOpc, .T.)},STR0007}})  CENTERED
SetKey(4,Nil)
IF nOpcA == 1 // Operacao de inclusao confirmada
	cNumra := M->JBU_NUMRA
	Begin Transaction
	ACA540Grava(nOpc,cCodCur, cPerletivo, cHabilitacao, cTurmas, oGetd:aCols)
	End Transaction
Endif

RestArea(aArea)

Return nOpca




/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ ACA540Cpos ³ Autor ³ Eduardo de Souza      ³ Data ³26/Jan/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Realiza atualizacao dos campos Get de memoria (M->) todas    ³±±
±±³           ³ as vezes em que os mesmos sao alterados. Isto ocorre caso    ³±±
±±³           ³ a chamada da funcao ACA540Doss nao seja informado todos os   ³±±
±±³           ³ parametros                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA540Cpos(cCodCur, cPerlet, cHabili, cTurma)
M->JBU_CODCUR := cCodCur
M->JBU_PERLET := cPerlet
M->JBU_HABILI := cHabili
M->JBU_TURMA  := cTurma
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³   C()      ³ Autor ³ Norbert Waage Junior  ³ Data ³10/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolução horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function C(nTam)                                                         
Local nHRes	:=	GetScreenRes()[1]	//Resolucao horizontal do monitor            
Do Case                                                                         
	Case nHRes == 640	//Resolucao 640x480                                         
		nTam *= 0.8                                                                
	Case nHRes == 800	//Resolucao 800x600                                         
		nTam *= 1                                                                  
	OtherWise			//Resolucao 1024x768 e acima                                
		nTam *= 1.28                                                               
End Case                                                                        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                                 
//³Tratamento para tema "Flat"³                                                 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                 
If (Alltrim(GetTheme()) == "FLAT").Or. SetMdiChild()                            
   	nTam *= 0.90                                                               
EndIf                                                                           
Return Int(nTam)                                                                



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ACCalcTam   ³ Autor ³ Denis D. Almeida      ³ Data ³25/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolução horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACCalcTam(nTam)

Local nHRes	:=	GetScreenRes()[1]	//Resolucao horizontal do monitor

Do Case
	Case nHRes == 640	//Resolucao 640x480
		nTam *= 0.8
	Case nHRes == 800	//Resolucao 800x600
		nTam *= 1
	OtherWise			//Resolucao 1024x768 e acima
		nTam *= 1.28
End Case
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para tema "Flat"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Alltrim(GetTheme()) == "FLAT").Or. SetMdiChild()
	nTam *= 0.90
EndIf
	
Return Int(nTam)



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ACA540GetD  ³ Autor ³ Eduardo de Souza      ³ Data ³05/Jan/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Montagem da GetDados                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista   ³ Data/Bops/Ver ³Manutencao Efetuada                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ³        ³      ³                                              ³±±
±±³           ³        ³      ³                                              ³±±
±±³           ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA540GetD(cNumRa, cCodCur, cPerlet, cHabili, cTurma)
// Variaveis deste Form                                                                                                         
Local nX			:= 0                                                                                                              
Local nSuperior    	:= C(070)           // Distancia entre a MsNewGetDados e o extremidade superior do objeto que a contem
Local nEsquerda    	:= C(003)           // Distancia entre a MsNewGetDados e o extremidade esquerda do objeto que a contem
Local nInferior    	:= C(190)           // Distancia entre a MsNewGetDados e o extremidade inferior do objeto que a contem
Local nDireita     	:= C(390)           // Distancia entre a MsNewGetDados e o extremidade direita  do objeto que a contem
// Posicao do elemento do vetor aRotina que a MsNewGetDados usara como referencia  
Local cLinhaOk     	:= "ACA540LOk()"
Local cTudoOk      	:= "ACA540TOk()"    // Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)      
Local cIniCpos     	:= "+JBU_OCORR"               // Nome dos campos do tipo caracter que utilizarao incremento automatico.            
// Vetor com os campos que poderao ser alterados                                                                                
Local aAlter       	:= {"JBU_CODDIS","JBU_CODAVA","JBU_ATIVID","JBU_TIPO", "JBU_DTOCOR", "JBU_HROCOR", "JBU_MOTIVO", "JBU_ACAO", ;
	"JBU_BLOQEN", "JBU_DTAC1", "JBU_DTAC2", "JBU_NOTACA", "JBU_NOTFIN", "JBU_STATUS" }	// Campos 
Local nFreeze      	:= 000              // Campos estaticos na GetDados.                                                               
Local nMax         	:= 99              // Numero maximo de linhas permitidas. Valor padrao 99                           
Local cCampoOk     	:= "AllwaysTrue"    // Funcao executada na validacao do campo                                           
Local cSuperApagar 	:= ""               // Funcao executada quando pressionada as teclas <Ctrl>+<Delete>                    
Local cApagaOk     	:= ""    // Funcao executada para validar a exclusao de uma linha do aCols                   
Local oWnd          	:= oDlg                                                                                                  
Local nOperacao			:= GD_INSERT+GD_DELETE+GD_UPDATE
Local cCposInib		:= "JBU_NUMRA|JBU_CODCUR|JBU_DESCUR|JBU_PERLET|JBU_HABILI|JBU_DHABILI|JBU_TURMA|JBU_USER|JBU_DTCAD|"

/***********************************************************************************************
Ajusta pesquisa na SX3 para montagem do aHeader */
dbSelectArea("SX3")
SX3->( dbSetOrder(1) )
SX3->( dbSeek("JBU") )

While SX3->X3_ARQUIVO == "JBU" .And. SX3->( !Eof() )
	If !(Alltrim(X3_CAMPO) $ cCposInib) .AND. X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
		Aadd(aHeader, {	AllTrim(X3Titulo()),;
			SX3->X3_CAMPO	,;                                                                                                       
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID	,;
			SX3->X3_USADO	,;
			SX3->X3_TIPO	,;
			SX3->X3_F3 		,;
			SX3->X3_CONTEXT,; 
			SX3->X3_CBOX	,;
			SX3->X3_RELACAO,;
			SX3->X3_INIBRW,;
			SX3->X3_GRPSXG })  
	EndIf
	SX3->( dbSkip() )
EndDo
/*****************************************************************************************
Como o array sera uma inclusao*/
aCols := Array( 1, Len(aHeader) +  1 )
for nX := 1 to len(aHeader)
	aCols[1][nX] := CriaVar(aHeader[nX,2])
	M->&(aHeader[nX,2]) := CriaVar(aHeader[nX,2])
next i
/****************************************************************************************
Preenche os campos do aCols com informacoes padrao*/
aCols[1][len(aHeader)+1] := .F.
aCols[1][1] := ACA540Reg(cNumRa, cCodCur, cPerlet, cHabili, cTurma)
aCols[1][aScan( aHeader, {|x| Upper(Alltrim(x[2])) == "JBU_DTOCOR" })] := dDataBase
aCols[1][aScan( aHeader, {|x| Upper(Alltrim(x[2])) == "JBU_HROCOR" })] := Time()
aCols[1][aScan( aHeader, {|x| Upper(Alltrim(x[2])) == "JBU_DTAC1" })] := dDataBase
aCols[1][aScan( aHeader, {|x| Upper(Alltrim(x[2])) == "JBU_DTAC2" })] := dDataBase
/****************************************************************************************
Monta a getdados*/
oGetd:=MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOperacao,cLinhaOk,cTudoOk,cIniCpos,;                               
                          aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oWnd,aHeader,aCols)

oGetd:oBrowse:lDisablePaint := .F.
oGetd:ForceRefresh()
                                                                                                        
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ACA540Reg   ³ Autor ³ Eduardo de Souza      ³ Data ³27/Jan/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Verifica qual eh o ultimo item do bd para ser preenchido     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista   ³ Data/Bops/Ver ³Manutencao Efetuada                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ³        ³      ³                                              ³±±
±±³           ³        ³      ³                                              ³±±
±±³           ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA540Reg(cNumRa, cCodCur, cPerlet, cHabili, cTurma)
Local cReg	:= "01"
Local cQuery := ""
/********************************************************************************
Monta a query */
cQuery := "SELECT MAX(JBU_OCORR) NUM FROM " + RetSqlName("JBU")
cQuery += " WHERE JBU_FILIAL = '" + xFilial("JBU")+ "' "
cQuery += "   AND JBU_NUMRA  = '" + cNumra  + "' "
cQuery += "   AND JBU_CODCUR = '" + cCodCur + "' "
cQuery += "   AND JBU_PERLET = '" + cPerlet + "' "
cQuery += "   AND JBU_HABILI = '" + cHabili + "' "
cQuery += "   AND JBU_TURMA  = '" + cTurma  + "' "
cQuery += "   AND D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "cOcorr", .F., .T. )
/*******************************************************************************************
Se encontrou algum registo na base de dados, adiciona 1 ao item */
If cOcorr->( !EOF() )	//Encontrou algum item na base de dados
	cReg := STRZERO( VAL(cOcorr->NUM) + 1, 2) 
Endif
cOcorr->(dbCloseArea()) // fecha area do arquivo de trabalho aberto para a query

Return cReg       

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC540Load ºAutor  ³Cesar A. Bianchi    º Data ³  30/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a atualizacao da getDados com as ocorrecias existen º±±
±±º          ³tes para o aluno selecionado (Advertencia, Suspensao, etc)  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - Gestao Educacional - Ocorrencias por Aluno         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC540Load(cNumRa,cCodCur,cPerlet,cHabili,cTurma)

Local cQuery  := ''      		//Apoio a query 
Local aCmpTRA := {}      		//Array com os campos que irao compor o arquivo de trabalho TRA
Local cArqTRA := ''      		//Path + NomeArquivo + Extensao do arquivo de trabalho TRA
Local cIndTRA := ''      		//Path + NomeArquivo + Extensao do arquivo de indices TRA
Local aArea   := getArea()      //Controla as areas abertas, evitando ocorrencia de desposicionamento ou closeArea indevidos                                                      
Local lAtual  := .F.			//Flag para controle de atualizacoes da getDados
Local nX	  := 0 
                                                                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se alguma das variaveis necessarias para o seek esta em branco.³
//³Em caso positivo, função finaliza e getDados continua como antes        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if alltrim(cNumRa) == '' .or. alltrim(cCodCur) == '' .or. alltrim(cPerlet) == '' .or. alltrim(cTurma) == ''
	RestArea(aArea)
	Return .T.
else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Define os campos do arquivo de trabalho utilizado como apoio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CursorWait()
	Aadd( aCmpTRA, {"ITEM"       ,"C"    ,TamSx3("JBU_OCORR")[1]       ,0    })
	Aadd( aCmpTRA, {"CODDIS"     ,"C"    ,TamSx3("JBU_CODDIS")[1]      ,0    })
	Aadd( aCmpTRA, {"DESDIS"     ,"C"    ,TamSx3("JBU_DDISCI")[1]      ,0    })
	Aadd( aCmpTRA, {"CODAVA"     ,"C"    ,TamSx3("JBU_CODAVA")[1]      ,0    })	
	Aadd( aCmpTRA, {"DESAVA"     ,"C"    ,TamSx3("JBU_DAVALI")[1]      ,0    })
	Aadd( aCmpTRA, {"CODATIV"    ,"C"    ,TamSx3("JBU_ATIVID")[1]      ,0    })
	Aadd( aCmpTRA, {"DESATIV"    ,"C"    ,TamSx3("JBU_DATIVI")[1]      ,0    })
	Aadd( aCmpTRA, {"CODTIPO"    ,"C"    ,TamSx3("JBU_TIPO")[1]        ,0    })	
	Aadd( aCmpTRA, {"DESTIPO"    ,"C"    ,TamSx3("JBU_DTIPO")[1]       ,0    })
	Aadd( aCmpTRA, {"DATAOCOR"   ,"D"    ,TamSx3("JBU_DTOCOR")[1]      ,0    })
	Aadd( aCmpTRA, {"MEMO1"      ,"C"    ,6     					   ,0    })
	Aadd( aCmpTRA, {"MEMO2"      ,"C"    ,6      					   ,0    })
	Aadd( aCmpTRA, {"BLOQUEIO"   ,"C"    ,TamSx3("JBU_BLOQEN")[1]      ,0    })
	Aadd( aCmpTRA, {"DATA1"      ,"D"    ,TamSx3("JBU_DTAC1")[1]       ,0    })
	Aadd( aCmpTRA, {"DATA2"      ,"D"    ,TamSx3("JBU_DTAC2")[1]       ,0    })
	Aadd( aCmpTRA, {"NOTACAD"    ,"C"    ,TamSx3("JBU_NOTACA")[1]      ,0    })
	Aadd( aCmpTRA, {"NOTFINA"    ,"C"    ,TamSx3("JBU_NOTFIN")[1]      ,0    })		
	Aadd( aCmpTRA, {"STATU"      ,"C"    ,TamSx3("JBU_STATUS")[1]      ,0    })
	Aadd( aCmpTRA, {"HROCOR"     ,"C"    ,TamSx3("JBU_HROCOR")[1]      ,0    })

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria o arquivo de trabalho³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArqTRA := CriaTrab(aCmpTRA, .T.)		
	dbUseArea(.T.,,cArqTRA,"TRA",.F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria os indices do arquivo de trabalho³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIndTRA := CriaTrab(Nil, .F.)
	IndRegua("TRA",cIndTRA,"ITEM + CODDIS + CODAVA + CODATIV",,,'Indexando')
	dbClearIndex()
	dbSetIndex(cIndTRA + OrdBagExt())    	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa a query para selecionar somente as ocorrencias do aluno+curso+perlet+habili+turma³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT JBU.JBU_OCORR ITEM, JBU.JBU_CODDIS CODDIS, JBU.JBU_CODAVA CODAVA, JBU.JBU_ATIVID CODATIV, "
	cQuery += " JBU.JBU_TIPO TIPO, JBU.JBU_DTOCOR DATAOCOR, JBU.JBU_BLOQEN BLOQUEIA, JBU.JBU_DTAC1 DATA1, JBU.JBU_DTAC2 DATA2, "
	cQuery += " JBU.JBU_NOTACA NOTACAD, JBU.JBU_NOTFIN NOTFINA, JBU.JBU_STATUS STATU, JBU.JBU_HROCOR HORAOCOR, "
	cQuery += " JBU.JBU_MEMO1 MEMO1, JBU.JBU_MEMO2 MEMO2 " 
	cQuery += " FROM " + retsqlname('JBU') + " JBU "
	cQuery += " WHERE JBU.JBU_FILIAL = '" + xFilial('JBU') + "' " 
	cQuery += " AND JBU.JBU_NUMRA = '" + cNumRa + "' "  
	cQuery += " AND JBU.JBU_CODCUR = '" + cCodCur + "' " 
	cQuery += " AND JBU.JBU_PERLET = '" + cPerlet + "' " 
	cQuery += " AND JBU.JBU_HABILI = '" + cHabili + "' " 
	cQuery += " AND JBU.JBU_TURMA  = '" + cTurma  + "' " 
	cQuery += " AND JBU.D_E_L_E_T_ <> '*' " 
	cQuery := ChangeQuery(cQuery) 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Abre a area com os itens da ocorrencia (query)   ³
	//³Abre a area do arquivo de trabalho TRA (dbf apoio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    iif(Select('QRYJBU')>0,QRYJBU->(dbCloseArea()),Nil)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYJBU", .F., .T. )
	QRYJBU->(dbGoTop())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava as ocorrencias no arquivo de trabalho³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While QRYJBU->(!Eof())
		RecLock('TRA',.T.)		
		TRA->ITEM    :=  QRYJBU->ITEM
		TRA->CODDIS  :=  QRYJBU->CODDIS
		TRA->DESDIS  :=  Posicione('JAE',1,xFilial('JAE')+QRYJBU->CODDIS,'JAE_DESC')
		TRA->CODAVA  :=  QRYJBU->CODAVA
		TRA->DESAVA  :=  Posicione('JBQ',3,xFilial('JBQ')+cCodCur+cPerlet+cHabili+QRYJBU->CODAVA,'JBQ_DESC')
		TRA->CODATIV :=  QRYJBU->CODATIV
		TRA->DESATIV :=  Posicione('JDA',1,xFilial('JDA')+cCodCur+cPerlet+cHabili+cTurma+QRYJBU->CODDIS+QRYJBU->CODAVA+QRYJBU->CODATIV,'JDA_DESC')
		TRA->CODTIPO :=  QRYJBU->TIPO
		TRA->DESTIPO :=  Tabela("FA",QRYJBU->TIPO)
		TRA->DATAOCOR:=  STOD(QRYJBU->DATAOCOR) 
		TRA->MEMO1   :=  MSMM(QRYJBU->MEMO1)
		TRA->MEMO2   :=  MSMM(QRYJBU->MEMO2)
		TRA->BLOQUEIO:=  QRYJBU->BLOQUEIA
		TRA->DATA1   :=  STOD(QRYJBU->DATA1)
		TRA->DATA2   :=  STOD(QRYJBU->DATA2)
		TRA->NOTACAD :=  QRYJBU->NOTACAD
		TRA->NOTFINA :=  QRYJBU->NOTFINA
		TRA->STATU   :=  QRYJBU->STATU
		TRA->HROCOR  :=  QRYJBU->HORAOCOR
		TRA->(msUnlock())
		QRYJBU->(dbSkip())
	EndDo                                                           
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia a atualização da aCols (getDados) com os itens presentes no arquivo de trabalho³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRA->(dbSetOrder(1))
	TRA->(dbGoTop())
	aCols := iif( TRA->(!Eof()),{},aCols)
	While TRA->(!Eof())
		aAdd(aCols, Array(Len(aHeader) + 1))

		for nX := 1 to len(aHeader)
			If Alltrim(aHeader[nx][2]) == "JBU_OCORR"
				aCols[len(aCols)][nX] := TRA->ITEM
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_CODDIS"
				aCols[len(aCols)][nX] := TRA->CODDIS
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_DDISCI"
				aCols[len(aCols)][nX] := TRA->DESDIS
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_CODAVA"					 
				aCols[len(aCols)][nX] := TRA->CODAVA
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_DAVALI"					 
				aCols[len(aCols)][nX] := TRA->DESAVA
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_ATIVID"					 
				aCols[len(aCols)][nX] := TRA->CODATIV
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_DATIVI"					 
				aCols[len(aCols)][nX] := TRA->DESATIV
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_TIPO"					 
				aCols[len(aCols)][nX] := TRA->CODTIPO
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_DTIPO"					 
				aCols[len(aCols)][nX] := TRA->DESTIPO
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_DTOCOR"					 
				aCols[len(aCols)][nX] := TRA->DATAOCOR
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_MOTIVO"					 
				aCols[len(aCols)][nX] := TRA->MEMO1
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_ACAO"					 
				aCols[len(aCols)][nX] := TRA->MEMO2
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_BLOQEN"					 
				aCols[len(aCols)][nX] := TRA->BLOQUEIO
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_DTAC1"					 
				aCols[len(aCols)][nX] := TRA->DATA1
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_DTAC2"					 
				aCols[len(aCols)][nX] := TRA->DATA2
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_NOTACA"					 
				aCols[len(aCols)][nX] := TRA->NOTACAD
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_NOTFIN"					 
				aCols[len(aCols)][nX] := TRA->NOTFINA
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_STATUS"					 
				aCols[len(aCols)][nX] := TRA->STATU
			ElseIf Alltrim(aHeader[nx][2]) == "JBU_HROCOR"					 
				aCols[len(aCols)][nX] := TRA->HROCOR
			EndIf			
		next i
		aCols[len(aCols)][Len(aHeader) + 1]  := .F.			
		TRA->(dbSkip())
		lAtual := .T.
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa o refresh da getDados com a aCols ja carregada com ocorrencias do aluno³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	if lAtual
		oGetd:oBrowse:aArray := aClone(aCols)
		oGetd:ForceRefresh()                            
	endif
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Fecha Area da query³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	iif(Select('QRYJBU')>0,QRYJBU->(dbCloseArea()),Nil)	
	iif(Select('TRA')>0,TRA->(dbCloseArea()),Nil)	


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclui os arquivos de trabalho ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Iif(File(cArqTRA + GetDBExtension()),FErase(cArqTRA + GetDBExtension()) ,Nil)
	Iif(File(cIndTRA + OrdBagExt())     ,FErase(cIndTRA + OrdBagExt()     ) ,Nil)          
endif	
 
 
CursorArrow()   	 
RestArea(aArea)                        
Return(.T.)
                     
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC540TRB  ºAutor  ³Cesar A. Bianchi    º Data ³  07/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a area TRB em arquivo de trabalho para utilizacao na  º±±
±±º          ³mBrowse, para que itens nao aparecam duplicados (DISTINCT)  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³ATENCAO PARA NAO CONFUNDIR TRA POR TRB                      º±±
±±º          ³  TRA: Area Temporaria da funcao Ac540Load. - getDados      º±±
±±º          ³  TRB: Area Temporaria da funcao Ac540TRB.  - mBrowse       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - Gestao Educacional                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AC540TRB()
Local cQuery  := ''
                   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Trava o cursor enquanto carrega o arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CursorWait()
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o array aHeader utilizado na  mBrowse³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader := {}
Aadd( aHeader, {AllTrim(RetTitle("JBU_NUMRA"))    ,"NUMRA"      ,"C"    ,TamSx3("JBU_NUMRA")[1]       ,0     ,"@!"})
Aadd( aHeader, {AllTrim(RetTitle("JBU_NOMEAL"))   ,"NOMEAL"     ,"C"    ,TamSx3("JBU_NOMEAL")[1]      ,0     ,"@!"})
Aadd( aHeader, {AllTrim(RetTitle("JBU_CODCUR"))   ,"CODCUR"     ,"C"    ,TamSx3("JBU_CODCUR")[1]      ,0     ,"@!"})
Aadd( aHeader, {AllTrim(RetTitle("JBU_PERLET"))   ,"PERLET"     ,"C"    ,TamSx3("JBU_PERLET")[1]      ,0     ,"@!"})
Aadd( aHeader, {AllTrim(RetTitle("JBU_HABILI"))   ,"HABILI"     ,"C"    ,TamSx3("JBU_HABILI")[1]      ,0     ,"@!"})
Aadd( aHeader, {AllTrim(RetTitle("JBU_DHABIL"))   ,"DHABIL"     ,"C"    ,TamSx3("JBU_DHABIL")[1]      ,0     ,"@!"})                                                                           
Aadd( aHeader, {AllTrim(RetTitle("JBU_TURMA"))    ,"TURMA"      ,"C"    ,TamSx3("JBU_TURMA")[1]       ,0     ,"@!"})
//Aadd( aHeader, {AllTrim(RetTitle("JBU_OCORR"))    ,"OCORR"      ,"C"    ,TamSx3("JBU_OCORR")[1]       ,0     ,"@!"})
//Aadd( aHeader, {AllTrim(RetTitle("JBU_CODDIS"))   ,"CODDIS"     ,"C"    ,TamSx3("JBU_CODDIS")[1]      ,0     ,"@!"})
//Aadd( aHeader, {AllTrim(RetTitle("JBU_DDISCI"))   ,"DDISCI"     ,"C"    ,TamSx3("JBU_DDISCI")[1]      ,0     ,"@!"})
//Aadd( aHeader, {AllTrim(RetTitle("JBU_CODAVA"))   ,"CODAVA"     ,"C"    ,TamSx3("JBU_CODAVA")[1]      ,0     ,"@!"})
//Aadd( aHeader, {AllTrim(RetTitle("JBU_DAVALI"))   ,"DAVALI"     ,"C"    ,TamSx3("JBU_DAVALI")[1]      ,0     ,"@!"})                                                                           
//Aadd( aHeader, {AllTrim(RetTitle("JBU_ATIVID"))   ,"ATIVID"     ,"C"    ,TamSx3("JBU_ATIVID")[1]      ,0     ,"@!"})
//Aadd( aHeader, {AllTrim(RetTitle("JBU_DATIVI"))   ,"DATIVI"     ,"C"    ,TamSx3("JBU_DATIVI")[1]      ,0     ,"@!"})
 
                                                   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a estrutura do arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCmpTRB := {}
Aadd( aCmpTRB, {"NUMRA"      ,"C"    ,TamSx3("JBU_NUMRA")[1]       ,0    })
Aadd( aCmpTRB, {"NOMEAL"     ,"C"    ,TamSx3("JBU_NOMEAL")[1]      ,0    })
Aadd( aCmpTRB, {"CODCUR"     ,"C"    ,TamSx3("JBU_CODCUR")[1]      ,0    })
Aadd( aCmpTRB, {"PERLET"     ,"C"    ,TamSx3("JBU_PERLET")[1]      ,0    })
Aadd( aCmpTRB, {"HABILI"     ,"C"    ,TamSx3("JBU_HABILI")[1]      ,0    })
Aadd( aCmpTRB, {"DHABIL"     ,"C"    ,TamSx3("JBU_DHABIL")[1]      ,0    })                                                                           
Aadd( aCmpTRB, {"TURMA"      ,"C"    ,TamSx3("JBU_TURMA")[1]       ,0    })
Aadd( aCmpTRB, {"OCORR"      ,"C"    ,TamSx3("JBU_OCORR")[1]       ,0    })
Aadd( aCmpTRB, {"CODDIS"     ,"C"    ,TamSx3("JBU_CODDIS")[1]      ,0    })
Aadd( aCmpTRB, {"DDISCI"     ,"C"    ,TamSx3("JBU_DDISCI")[1]      ,0    })
Aadd( aCmpTRB, {"CODAVA"     ,"C"    ,TamSx3("JBU_CODAVA")[1]      ,0    })
Aadd( aCmpTRB, {"DAVALI"     ,"C"    ,TamSx3("JBU_DAVALI")[1]      ,0    })                                                                           
Aadd( aCmpTRB, {"ATIVID"     ,"C"    ,TamSx3("JBU_ATIVID")[1]      ,0    })
Aadd( aCmpTRB, {"DATIVI"     ,"C"    ,TamSx3("JBU_DATIVI")[1]      ,0    })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
iif(Select('TRB')>0,TRB->(dbCloseArea()),Nil)
Iif(File(cArqTRB + GetDBExtension()),FErase(cArqTRB  + GetDBExtension()) ,Nil)
cArqTRB := CriaTrab(aCmpTRB, .T.)		
dbUseArea(.T.,,cArqTRB,"TRB",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o indice 2 do arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Iif(File(cIndTRB2 + OrdBagExt())    ,FErase(cIndTRB2 + OrdBagExt()     ) ,Nil)   
cIndTRB2 := CriaTrab(Nil, .F.)
IndRegua("TRB",cIndTRB2,"CODCUR + PERLET + HABILI + TURMA",,,'carregando mBrowse')
dbClearIndex()
dbSetIndex(cIndTRB2 + OrdBagExt())


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o indice 1 do arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Iif(File(cIndTRB1 + OrdBagExt())    ,FErase(cIndTRB1 + OrdBagExt()     ) ,Nil)   
cIndTRB1 := CriaTrab(Nil, .F.)
IndRegua("TRB",cIndTRB1,"NUMRA + CODCUR + PERLET + HABILI + TURMA ",,,'carregando mBrowse')
dbClearIndex()
dbSetIndex(cIndTRB1 + OrdBagExt())

                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona os registros a compor o arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT DISTINCT JBU_NUMRA NUMRA, JBU_CODCUR CODCUR, JBU_PERLET PERLET, JBU_HABILI HABILI, JBU_TURMA TURMA " 
//cQuery += " JBU_CODDIS CODDIS, JBU_CODAVA CODAVA, JBU_ATIVID ATIVID, JBU_OCORR OCOR "
cQuery += " FROM " + retsqlname('JBU')
cQuery += " WHERE JBU_FILIAL = '" + xFilial('JBU') + "' " 
cQuery += " AND D_E_L_E_T_ <> '*'  "
If ExistBlock("AC540Fil")
	cQuery += ExecBlock("AC540Fil",.F., .F. )
EndIf
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava o resultado no arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TCQ->(dbGoTop())
While TCQ->(!Eof())
    RecLock('TRB',.T.)
	TRB->NUMRA   := TCQ->NUMRA
	TRB->NOMEAL  := Posicione('JA2',1,xFilial('JA2')+TCQ->NUMRA,"JA2_NOME")
	TRB->CODCUR  := TCQ->CODCUR
	TRB->PERLET  := TCQ->PERLET
	TRB->HABILI  := TCQ->HABILI
	TRB->DHABIL  := Posicione('JDK',1,xFilial('JDK')+TCQ->HABILI,"JDK_DESC")
	TRB->TURMA   := TCQ->TURMA
	//TRB->OCORR   := TCQ->OCOR
	//TRB->CODDIS  := TCQ->CODDIS 
	//TRB->DDISCI  := Posicione('JAE',1,xFilial('JAE')+TCQ->CODDIS,"JAE_DESC")
	//TRB->CODAVA  := TCQ->CODAVA
	//TRB->DAVALI  := Posicione('JBQ',3,xFilial('JBQ')+TCQ->CODCUR+TCQ->PERLET+TCQ->HABILI+TCQ->CODAVA,'JBQ_DESC')
	//TRB->ATIVID  := TCQ->ATIVID
	//TRB->DATIVI  := Posicione('JDA',1,xFilial('JDA')+TCQ->CODCUR+TCQ->PERLET+TCQ->HABILI+TCQ->TURMA+TCQ->CODDIS+TCQ->CODAVA,'JDA_DESC')
    TRB->(msUnlock())
	TCQ->(dbSkip())
EndDo

TRB->(dbSetOrder(1))
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libera o cursor do mouse³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CursorArrow()

Return (.T.)



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC540Gat  ºAutor  ³Cesar A. Bianchi    º Data ³  08/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao Generica para disparo de gatilho quando o preenchimenº±±
±±º          ³to do campo se da de forma manual.                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - Gestao Educacional - Apontamento de Ocorrencias    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Ac540Gat(cCampoNome)
Local aColuns := {}
Local nI      := 0
Local nPos    := 0     
Local nLin    := oGetD:oBrowse:nAt

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o array contendo as colunas da getDados|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 to len(aHeader)
	aADD(aColuns,aHeader[nI,2])
Next nI


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Coleta a posicao do campo a atualizar e realiza a atualizacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cCampoNome == "JBU_CODDIS"
	nPos := aScan(aColuns,"JBU_DDISCI")
	aCols[nLin,nPos] := Posicione('JAE',1,xFilial('JAE')+M->JBU_CODDIS,"JAE_DESC")
	
elseif cCampoNome == "JBU_CODAVA"
	nPos := aScan(aColuns,"JBU_DAVALI")
	aCols[nLin,nPos] := Posicione('JBQ',3,xFilial('JBQ')+M->JBU_CODCUR+M->JBU_PERLET+M->JBU_HABILI+M->JBU_CODAVA,'JBQ_DESC')
	
elseif cCampoNome == "JBU_ATIVID"
    nPos := aScan(aColuns,"JBU_DATIVI")
	aCols[nLin,nPos] := Posicione('JDA',1,xFilial('JDA')+M->JBU_CODCUR+M->JBU_PERLET+M->JBU_HABILI+M->JBU_TURMA+GdFieldGet("JBU_CODDIS")+GdFieldGet("JBU_CODAVA")+M->JBU_ATIVID,'JDA_DESC')
	
endif               

oGetd:Refresh()
Return (.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC540Seek ºAutor  ³Cesar A. Bianchi    º Data ³  08/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a tela do tipo "Pesquisar" para que o usuario localizeº±±
±±º          ³o registro na mBrowse. Posiciona no registro digitado       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - Gestao Educacional - Cadastro Ocorrencias          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Ac540Seek() 
Local aSize	   := {}	    //Array para utilizacao na configuracao de resolucao video
Local aObjects := {}		//Array para utilizacao na configuracao de resolucao video	
Local aInfo    := {}		//Array para utilizacao na configuracao de resolucao video	
Local aPosObj  := {}		//Array para utilizacao na configuracao de resolucao video	
Local aItens   := {}		//Array com os itens a serem exibidos na comboBox "Chave"	
Local cItem	   := ''		//Guarda o item escolhido pelo usuario na ComboBox "Chave"
Local cExpres  := Replicate(' ',120)		//Guarda a expressao a ser buscada no alias TRB

Local oSayKey				//Objeto do Tipo "Say" - "Chave"
Local oSayExp				//Objeto do Tipo "Say" - "Expressao"
Local oComKey				//Objeto do Tipo "ComboBox" - "Chave"
Local oGetExp				//Objeto do Tipo "Get" - "Expressao"
Local oBtnSeek              //Objeto do Tipo "Button" - "Pesquisar"
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta os itens a serem exibidos na comboBox Chave³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aItens,"Num. Ra + Cód. Curso + Per. Let. + Habilit. + Turma")
aAdd(aItens,"Cód. Curso + Periodo Let. + Habilit. + Turma") 
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define orientacao conforme resolução de video³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MsAdvSize(,.F.,430)
AAdd( aObjects, {  50,  70, .T., .F. } )
AAdd( aObjects, { 100, 100, .T., .T. } )
aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 } 
aPosObj := MsObjSize( aInfo, aObjects )  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objeto do tipo "Formulario"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDlgSeek:= MSDIALOG():Create()
oDlgSeek:cName     := "oDlgSeek"
oDlgSeek:cCaption  := STR0001 //Pesquisar
oDlgSeek:nLeft     := 0
oDlgSeek:nTop      := -10
oDlgSeek:nWidth    := aSize[6]+220
oDlgSeek:nHeight   := aSize[4]/3.7
oDlgSeek:lShowHint := .F.
oDlgSeek:lCentered := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objeto SAY (label) "Chave"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayKey:= TSAY():Create(oDlgSeek)
oSayKey:cName := "oSayKey"
oSayKey:cCaption := STR0041
oSayKey:nLeft := 15
oSayKey:nTop := 20
oSayKey:nWidth := 65
oSayKey:nHeight := 17
oSayKey:lShowHint := .F.
oSayKey:lReadOnly := .F.
oSayKey:Align := 0
oSayKey:lVisibleControl := .T.
oSayKey:lWordWrap := .F.
oSayKey:lTransparent := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objeto SAY (label) "Expressao"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayExp:= TSAY():Create(oDlgSeek)
oSayExp:cName := "oSayExp"
oSayExp:cCaption := STR0042
oSayExp:nLeft := 350
oSayExp:nTop := 20
oSayExp:nWidth := 65
oSayExp:nHeight := 17
oSayExp:lShowHint := .F.
oSayExp:lReadOnly := .F.
oSayExp:Align := 0
oSayExp:lVisibleControl := .T.
oSayExp:lWordWrap := .F.
oSayExp:lTransparent := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objeto "ComboBox" - "Chave"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oComKey:= TCOMBOBOX():Create(oDlgSeek)
oComKey:cName := "oComKey"
oComKey:nLeft := 52
oComKey:nTop := 15
oComKey:nWidth := 280
oComKey:nHeight := 23
oComKey:lShowHint := .F.
oComKey:lReadOnly := .F.
oComKey:Align := 0
oComKey:lVisibleControl := .T.  
oComKey:cVariable := "cItem"
oComKey:bSetGet := {|u| If(PCount()>0, cItem:=u, cItem) }
oComKey:bWhen :=   {|| .T. }
oComKey:aItems := aItens   
oComKey:bValid := {|| .T. }  
oComKey:nAt := 1                                                                    
oComKey:Refresh()    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objeto "Get" - "Expresssao"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetExp:= TGET():Create(oDlgSeek)
oGetExp:cName := "oGetExp"                        
oGetExp:nLeft := 410 
oGetExp:nTop := 15
oGetExp:nWidth := 250
oGetExp:nHeight := 21
oGetExp:lShowHint := .F.
oGetExp:lReadOnly := .F.
oGetExp:Align := 0
oGetExp:cVariable := "cExpres"
oGetExp:bSetGet := {|u| If(PCount()>0,cExpres:=u,cExpres) }
oGetExp:lVisibleControl := .T.
oGetExp:lPassword := .F.
oGetExp:lHasButton := .T.
oGetExp:bChange := {|| .T. }
oGetExp:Picture := "@!"
oGetExp:bWhen   := {|| .T.}	  						


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objeto "Button" - "Pesquisar"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBtnSeek:= TButton():Create(oDlgSeek)
oBtnSeek:cName := "oBtnSeek"
oBtnSeek:cCaption := "Pesquisar"
oBtnSeek:nLeft := 670
oBtnSeek:nTop  := 13
oBtnSeek:nHeight := 25
oBtnSeek:nWidth := 70
oBtnSeek:lShowHint := .F.
oBtnSeek:lReadOnly := .F.
oBtnSeek:Align := 0
oBtnSeek:bAction := {|| Ac540Busca(cExpres,cItem) } 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exibe a tela apos termino de montagem dos componetes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDlgSeek:Activate() 

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC540BuscaºAutor  ³Cesar A. Bianchi    º Data ³  08/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Posiciona no arquivo de trabalho conforme chave passada comoº±±
±±º          ³parametro                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - Gestão Educacional - Apontamento de Ocorrencias    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Ac540Busca(cExpres,cInd)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define o indice a ser utilizado conforme escolha do usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('TRB')   
cExpres := Alltrim(cExpres) 
if alltrim(cInd) == "Num. Ra + Cód. Curso + Per. Let. + Habilit. + Turma"
	TRB->(dbSetOrder(1))
	dbSetIndex(cIndTRB1 + OrdBagExt())
else
	TRB->(dbSetOrder(1))  //2 esta gerando error log
	dbSetIndex(cIndTRB2 + OrdBagExt())
endif        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a chave digitada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->(dbGoTop())	
if TRB->(dbSeek(cExpres))
	oDlgSeek:End()	
else
	MsgInfo(STR0043)  //Não foram encontrados registros para a expressão pesquisada.
endif

Return()


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³WILKER VALLADARES   º Data ³ 20/Out/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta Dicionario de Dados                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - Gestao Educacional                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX()  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³inclui novos retornos no SXB J47       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SXB->( dbSetOrder(1) )
if SXB->( ! dbSeek("JBQ   502") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBQ"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "02"
	SXB->XB_CONTEM	:= "JBQ->JBQ_DESC"
	SXB->XB_WCONTEM	:= "JBQ->JBQ_DESC"
	SXB->( msUnlock() )
endif

SX3->( dbSetOrder(2) )  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ocorrências 																     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX3->( dbSeek( "JBU_DAVALI" ) ) .and. SX3->X3_RELACAO <> 'Iif(Inclui, "", Posicione("JBQ",3,xFilial("JBQ")+JBU->(JBU_CODCUR+JBU_PERLET+JBU_HABILI+JBU_CODAVA),"JBQ_DESC"))'
	RecLock( "SX3", .F. )
	SX3->X3_RELACAO := 'Iif(Inclui, "", Posicione("JBQ",3,xFilial("JBQ")+JBU->(JBU_CODCUR+JBU_PERLET+JBU_HABILI+JBU_CODAVA),"JBQ_DESC"))'
	SX3->X3_INIBRW  := 'ACA540Aval()'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek( "JBU_DTIPO" ) ) .and. SX3->X3_RELACAO <> 'Iif(Inclui, "", Tabela("FA",JBU->JBU_TIPO))'
	RecLock( "SX3", .F. )
	SX3->X3_RELACAO := 'Iif(Inclui, "", Tabela("FA",JBU->JBU_TIPO))'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek( "JBU_OCORR" ) ) .and. SX3->X3_VISUAL <> "V" 
	RecLock("SX3", .F.) 
	SX3->X3_VISUAL := "V" 
	SX3->( msUnlock() )
endif   

If SX3->( dbSeek( "JBU_TURMA" ) ) .And. ! ("JBU->JBU_TURMA,1" $ SX3->X3_VALID)
	RecLock("SX3", .F.) 
	SX3->X3_VALID := 'ExistCpo("JBE",M->JBU_NUMRA+M->JBU_CODCUR+M->JBU_PERLET+M->JBU_HABILI+M->JBU_TURMA,1) .And. NaoVazio()'
	SX3->( msUnlock() )
EndIf   

If SX3->( dbSeek( "JBU_DTAC2" ) ) .And. Alltrim(SX3->X3_VALID) <> 'M->JBU_DTAC2 >= GDFIELDGET("JBU_DTAC1")'
	RecLock("SX3", .F.) 
	SX3->X3_VALID := 'M->JBU_DTAC2 >= GDFIELDGET("JBU_DTAC1")'
	SX3->( msUnlock() )
EndIf

If SX3->( dbSeek( "JBU_USER" ) ) .And. Alltrim(SX3->X3_PROPRI) == "U"
	RecLock("SX3", .F.) 
	SX3->X3_PROPRI := ''
	SX3->( msUnlock() )
EndIf  

If SX3->( dbSeek( "JBU_DTCAD" ) ) .And. Alltrim(SX3->X3_PROPRI) == "U"
	RecLock("SX3", .F.) 
	SX3->X3_PROPRI := ''
	SX3->( msUnlock() )
EndIf

If SX3->( dbSeek( "JBU_HROCOR" ) ) .And. ( Alltrim(SX3->X3_PROPRI) == "U" .or. Empty(SX3->X3_RELACAO))
	RecLock("SX3", .F.) 
	SX3->X3_PROPRI := ''
	SX3->X3_RELACAO := "Time()"
	SX3->( msUnlock() )
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Marca o campo JBU_TURMA como obrigatorio caso nao seja.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SX3')
SX3->(dbSetOrder(2))
if SX3->(dbSeek('JBU_TURMA')) .and. alltrim(SX3->X3_RESERV) != "ƒ€"
	RecLock('SX3',.F.)
	SX3->X3_RESERV := "ƒ€"
	SX3->(msUnlock())
endif                

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Coloca a validacao Ge540Load no campo JBU_PERLET caso nao possua³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX3->(dbSeek('JBU_PERLET')) .and. alltrim(SX3->X3_VALID) != 'NaoVazio() .and. AC540Load(M->JBU_NUMRA,M->JBU_CODCUR,M->JBU_PERLET,M->JBU_HABILI,M->JBU_TURMA)'
	RecLock('SX3',.F.)
	SX3->X3_VALID := 'NaoVazio() .and. AC540Load(M->JBU_NUMRA,M->JBU_CODCUR,M->JBU_PERLET,M->JBU_HABILI,M->JBU_TURMA)'
	SX3->(msUnlock())
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Coloca a validacao Ge540Load no campo JBU_TURMA caso nao possua³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX3->(dbSeek('JBU_TURMA')) .and. alltrim(SX3->X3_VALID) !=  'NaoVazio() .and. AC540Load(M->JBU_NUMRA,M->JBU_CODCUR,M->JBU_PERLET,M->JBU_HABILI,M->JBU_TURMA)'
	RecLock('SX3',.F.)
	SX3->X3_VALID := 'NaoVazio() .and. AC540Load(M->JBU_NUMRA,M->JBU_CODCUR,M->JBU_PERLET,M->JBU_HABILI,M->JBU_TURMA)'
	SX3->(msUnlock())
endif  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Coloca a validacao Ac540Gat no campo  JBU_CODDIS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX3->(dbSeek('JBU_CODDIS')) .and. alltrim(SX3->X3_VALID) != 'GEExistCpo("JAE",M->JBU_CODDIS) .and. Ac540Gat("JBU_CODDIS")'
    RecLock('SX3',.F.)
    SX3->X3_VALID := 'GEExistCpo("JAE",M->JBU_CODDIS) .and. Ac540Gat("JBU_CODDIS")'
	SX3->(msUnlock())
endif
      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Coloca a validacao Ac540Gat no campo JBU_CODAVA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX3->(dbSeek('JBU_CODAVA')) .and. alltrim(SX3->X3_VALID) != 'GEExistCpo("JBQ",M->JBU_CODCUR+M->JBU_PERLET+M->JBU_HABILI+M->JBU_CODAVA,3) .and. Ac540Gat("JBU_CODAVA")'
	RecLock('SX3',.F.)
	SX3->X3_VALID := 'GEExistCpo("JBQ",M->JBU_CODCUR+M->JBU_PERLET+M->JBU_HABILI+M->JBU_CODAVA,3) .and. Ac540Gat("JBU_CODAVA")'
	SX3->(msUnLock())
endif                
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Coloca a validacao Ac540Gat no campo JBU_ATIVID³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->(dbSeek('JBU_ATIVID')) .and. alltrim(SX3->X3_VALID) != 'AC540VldAti() .and. Ac540Gat("JBU_ATIVID")'
	RecLock('SX3',.F.)
	SX3->X3_VALID := 'AC540VldAti() .and. Ac540Gat("JBU_ATIVID")'
	SX3->(msUnLock())
endif

//Altera consulta F3 de J22 para J22001 do campo JBU_CODCUR
If SX3->(dbSeek('JBU_CODCUR')) .and. ! (alltrim(SX3->X3_F3) == 'J22001' )
	RecLock('SX3',.F.)
	SX3->X3_F3 := 'J22001'
	SX3->(msUnLock())
endif 
            
// Cria nova consulta especifica para trazer os cursos onde aluno esta matriculado, inclusive em outras grades
SXB->( dbSetOrder(1) )
if SXB->( ! dbSeek("J22001") )
	Reclock("SXB", .T.)
	SXB->XB_ALIAS  := "J22001"
	SXB->XB_TIPO   := "1"
	SXB->XB_SEQ    := "01"
	SXB->XB_COLUNA := "RE"
	SXB->XB_DESCRI := "Alunos X Cursos"
	SXB->XB_DESCSPA:= "Alunos X Cursos"
	SXB->XB_DESCENG:= "Alunos X Cursos"
	SXB->XB_CONTEM := "JC7"
	SXB->( MsUnlock() )	 

	Reclock("SXB", .T.)
	SXB->XB_ALIAS  := "J22001"
	SXB->XB_TIPO   := "2"
	SXB->XB_SEQ    := "01"
	SXB->XB_COLUNA := "01"
	SXB->XB_CONTEM := "AC540SXB()"
	SXB->( MsUnlock() )

	Reclock("SXB", .T.)
	SXB->XB_ALIAS  := "J22001"
	SXB->XB_TIPO   := "5"
	SXB->XB_SEQ    := "01"
	SXB->XB_CONTEM := "cJC7_CODCUR"
	SXB->( MsUnlock() )

	Reclock("SXB", .T.)
	SXB->XB_ALIAS  := "J22001"
	SXB->XB_TIPO   := "5"
	SXB->XB_SEQ    := "02"
	SXB->XB_CONTEM := "cJC7_PERLET"
	SXB->( MsUnlock() )

	Reclock("SXB", .T.)
	SXB->XB_ALIAS  := "J22001"
	SXB->XB_TIPO   := "5"
	SXB->XB_SEQ    := "03"
	SXB->XB_CONTEM := "cJC7_HABILI"
	SXB->( MsUnlock() )

	Reclock("SXB", .T.)
	SXB->XB_ALIAS  := "J22001"
	SXB->XB_TIPO   := "5"
	SXB->XB_SEQ    := "04"
	SXB->XB_CONTEM := "cJC7_TURMA"
	SXB->( MsUnlock() )

EndIf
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


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   aRotina 	:= 	{ 	{ STR0001, "Ac540Seek" 		, 0, 1},; 		 	 //"Pesquisar"
							{ STR0002, "ACA540Vis"		, 0, 2},;  		 	 //"Visualizar"
							{ STR0003, "ACA540Inc"		, 0, 3, 81},; 		 //"Incluir"
							{ STR0004, "ACA540Alt"		, 0, 4, 82},; 		 //"Alterar"
							{ STR0005, "ACA540Exc"		, 0, 5, 3}} 		 //"Excluir"


Return aRotina
                        
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC540SXB  ºAutor  ³Karen Honda         º Data ³  25/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta especifica para o campo JBU_CODCUR para trazer     º±±
±±º          ³os cursos em que aluno esta matriculado + outras grades     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GE                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AC540SXB()
Local oDlgSXB, oCmbPesq, oGetSeek, oBtnSeek, oGridSel, oBtnOk, oBtnCancel
Local aArea 	:= GetArea()
Local aStru 	:= {}
Local aCpos 	:= {}
Local cTRB540   := ""
Local cAlias 	:= GetNextAlias()
Local cQuery 	:= ""
Local nRecno	:= 0
Local lRet 		:= .T.


//Estrutura do Arquivo
AADD(aStru,{ "JC7_CODCUR",	"C", TamSx3("JC7_CODCUR")[1], 0})
AADD(aStru,{ "JC7_PERLET",	"C", TamSx3("JC7_PERLET")[1], 0})
AADD(aStru,{ "JC7_HABILI",	"C", TamSx3("JC7_HABILI")[1], 0})
AADD(aStru,{ "JC7_TURMA",	"C", TamSx3("JC7_TURMA")[1], 0})
AADD(aStru,{ "OUTCUR",	"C", 1, 0})

//Campos
SX3->( dbSetOrder(2))
SX3->( dbSeek("JC7_CODCUR") )
aAdd( aCpos, { "JC7_CODCUR"	,, Trim(SX3->(X3Titulo())), PesqPict("JC7","JC7_CODCUR") } )

SX3->( dbSeek("JC7_PERLET") )
aAdd( aCpos, { "JC7_PERLET"	,, Trim(SX3->(X3Titulo())), PesqPict("JC7","JC7_PERLET") } )

SX3->( dbSeek("JC7_HABILI") )
aAdd( aCpos, { "JC7_HABILI"	,, Trim(SX3->(X3Titulo())), PesqPict("JC7","JC7_HABILI") } )

SX3->( dbSeek("JC7_TURMA") )
aAdd( aCpos, { "JC7_TURMA"	,, Trim(SX3->(X3Titulo())), PesqPict("JC7","JC7_TURMA") } )

aAdd( aCpos, { "OUTCUR"	,, , "@!" } )

cTRB540 := CriaTrab( aStru, .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a area estiver aberta, fecha   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB540") > 0
	TRB540->( dbCloseArea() )
EndIf

dbUseArea( .T., "DBFCDX", cTRB540, "TRB540", .F., .F. )
                  
cQuery := " SELECT DISTINCT "
cQuery += " JC7_CODCUR CODCUR, "
cQuery += " JC7_PERLET PERLET, "
cQuery += " JC7_HABILI HABILI, " 
cQuery += " JC7_TURMA TURMA, "
cQuery += " '2' OUTCUR "
cQuery += " FROM " + RetSqlName("JC7") 
cQuery += " WHERE "
cQuery += " JC7_FILIAL = '" + xFilial("JC7") + "' "
cQuery += " AND JC7_NUMRA = '" + M->JBU_NUMRA + "' "
cQuery += " AND JC7_OUTCUR = '" + Space(TamSx3("JC7_OUTCUR")[1]) + "' "
cQuery += " AND D_E_L_E_T_ = ' ' "
cQuery += " UNION "
cQuery += " SELECT DISTINCT "
cQuery += " JC7_OUTCUR CODCUR, "
cQuery += " JC7_OUTPER PERLET, "
cQuery += " JC7_OUTHAB HABILI,  " 
cQuery += " JC7_OUTTUR TURMA, "
cQuery += " '1' OUTCUR "
cQuery += " FROM " + RetSqlName("JC7") 
cQuery += " WHERE "
cQuery += " JC7_FILIAL = '" + xFilial("JC7") + "' "
cQuery += " AND JC7_NUMRA = '" + M->JBU_NUMRA + "' "
cQuery += " AND JC7_OUTCUR <> '" + Space(TamSx3("JC7_OUTCUR")[1]) + "' "
cQuery += " AND D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )


//Adiciona registros na TRB540
if (cAlias)->( Eof() ) //Se nao encontrar nenhum registro, adiciona uma linha em branco
	RecLock( "TRB540", .T. )
	TRB540->JC7_CODCUR 	:= Space(TamSX3("JC7_CODCUR")[1])
	TRB540->JC7_PERLET 	:= Space(TamSX3("JC7_PERLET")[1])
	TRB540->JC7_HABILI 	:= Space(TamSX3("JC7_HABILI")[1])	
	TRB540->JC7_TURMA 	:= Space(TamSX3("JC7_TURMA")[1])		
	TRB540->OUTCUR   	:= " "
  	TRB540->( MsUnlock() )
else
	While (cAlias)->( !Eof() )
		RecLock( "TRB540", .T. )
		if (cAlias)->CODCUR == M->JBU_CODCUR
			nRecno := TRB540->( RECNO() ) //Pega o Recno para ja posicionar no professor escolhido anteriormente
		endif
		TRB540->JC7_CODCUR 	:= (cAlias)->CODCUR
		TRB540->JC7_PERLET 	:= (cAlias)->PERLET
		TRB540->JC7_HABILI 	:= (cAlias)->HABILI		
		TRB540->JC7_TURMA 	:= (cAlias)->TURMA				
		TRB540->OUTCUR   	:= (cAlias)->OUTCUR				
	  	TRB540->( MsUnlock() )
	  	(cAlias)->( dbSkip() )
	Enddo
endif

(cAlias)->( dbCloseArea() )

TRB540->( dbGoTop() )

oDlgSXB	:= MSDIALOG():Create()
oDlgSXB:cName := "oDlgSXB"
oDlgSXB:cCaption := STR0046 //"Cursos X Alunos"
oDlgSXB:nLeft := 0
oDlgSXB:nTop := 0
oDlgSXB:nWidth := 450
oDlgSXB:nHeight := 380
oDlgSXB:lShowHint := .F.
oDlgSXB:lCentered := .F.

@ 10,02 Say STR0045 Size 120,21 PIXEL OF oDlgSXB //"Selecione o curso:"

oGridSel := MsSelect():New( "TRB540", , , aCpos, , , { 020, 002, 150, 220 } ,,, oDlgSXB )
oGridSel:oBrowse:BLDBLCLICK := {|| lRet := .T.,Ac540SXBP(), oDlgSXB:End() } 

oBtnOk:= TButton():Create(oDlgSXB)
oBtnOk:cName := "oBtnOk"
oBtnOk:cCaption := "Ok"
oBtnOk:nLeft := 05
oBtnOk:nTop  := 315
oBtnOk:nHeight := 20
oBtnOk:nWidth := 90
oBtnOk:lShowHint := .F.
oBtnOk:lReadOnly := .F.
oBtnOk:Align := 0
oBtnOk:bAction := {|| lRet := .T.,Ac540SXBP(),oDlgSXB:End() } 

//Posiciona no TRB caso a matricula do professor ja tenha sido informado antes

if nRecno > 0
	TRB540->( dbGoTo(nRecno) )
else
	TRB540->( dbGoTop() )
endif

oBtnCancel := TButton():Create(oDlgSXB)
oBtnCancel:cName := "oBtnCancel"
oBtnCancel:cCaption := STR0044
oBtnCancel:nLeft := 100
oBtnCancel:nTop  := 315
oBtnCancel:nHeight := 20
oBtnCancel:nWidth := 90
oBtnCancel:lShowHint := .F.
oBtnCancel:lReadOnly := .F.
oBtnCancel:Align := 0
oBtnCancel:bAction := {|| lRet := .F., oDlgSXB:End() } 

oDlgSXB:lCentered := .T.
oDlgSXB:Activate()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apaga o arquivo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB540->( dbCloseArea() )
FErase( cTRB540 + GetDBExtension() )

RestArea( aArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac540SXBP ºAutor  ³kAREN HONDAe        º Data ³  25/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Preenche o conteudo das variaveis de retorno da consulta    º±±
±±º          ³J22001                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GE                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Ac540SXBP()
	cJC7_CODCUR := TRB540->JC7_CODCUR
	cJC7_PERLET := TRB540->JC7_PERLET                                           
	cJC7_HABILI := TRB540->JC7_HABILI
	cJC7_TURMA := TRB540->JC7_TURMA
Return
