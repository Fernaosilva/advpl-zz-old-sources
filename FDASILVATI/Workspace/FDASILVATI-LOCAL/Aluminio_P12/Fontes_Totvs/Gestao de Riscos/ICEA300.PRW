#include "PROTHEUS.CH"
#include "FONT.CH"
#include "COLORS.CH"
#include "ICEA300.CH"
#include "MSGRAPHI.CH"

#define IMPACTO		1
#define PROBABILIDADE	2

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁICEA300    ЁAutor  Ё Lucas				Ё Data Ё 21/09/04 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Programa para Avaliacao de Riscos...                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SIGAICE                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Static Function MenuDef()

Local aRotina := {{STR0001, "AxPesqui"        , 0, 1 },; 	//"Pesquisar"
				  {STR0002, "ICEA300VIS"      , 0, 2 },; 	//"Visualizar"
				  {STR0003, "ICEA300FLW"      , 0, 4 },; 	//"Follow up"
				  {STR0004, "ICEA300CAN" 	    , 0, 5 }} 	//"Cancelar"

Return aRotina

Function ICEA300(aRotAuto,nOpc)

Local aCores := {}
Local cFiltro := ""
Local nTam := 0
Local cUsrLogin := ""
Local aComboFlw := {}
Local cComboFlw := ""

Private cCadastro  := OemToAnsi(STR0006)                      

AtuF3QAA()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Efetuar Selects para que os arquivos sejam criados.  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("ICH")
DbSelectArea("ICI")
DbSelectArea("ICJ")
DbSelectArea("ICK")
DbSelectArea("ICL")
DbSelectArea("ICM")
DbSelectArea("ICN")

If GetNewPar("MV_ICEXQNC","2")=="1"

	aComboFlw := { "      ", STR0007, STR0008, STR0009 }
	cComboFlw := aComboFlw[1]
  
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Definindo Tela                                       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
	DEFINE MSDIALOG oDlgFlw FROM 2,2 TO 60,73 TITLE cCadastro of oMainWnd PIXEL

		@ 2,2 COMBOBOX oComboFlw VAR cComboFlw ITEMS aComboFlw	 SIZE 61, 50 ;
					OF oDlgFlw PIXEL ON CHANGE ICEA300CBox(aComboFlw,cComboFlw,oDlgFlw) WHEN .T.									
		
	ACTIVATE MSDIALOG oDlgFlw

Else	
	Private aRotina := MenuDef()
   
	mBrowse( 6, 1,22,75,"ICM",,,,,,aCores)
EndIf	
Return(NIL)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддддбдддддддбдддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё ICEA300CBox    Ё Autor Ё Lucas           Ё Data Ё 25/01/05 Ё╠╠
╠╠цддддддддддеддддддддддддддддадддддддадддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё ComboBox para definir as opcoes de Monitoramento           Ё╠╠
╠╠Ё          Ё modulo SIGAQNC ou seja, MV_ICEXQNC == "2".                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё ExpL1 := ICEA300CBox(ExpA1,ExpC1,ExpO1)                    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ NULL                                                   	  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё ICEA300/SIGAICE                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function ICEA300Cbox(aComboFlw,cComboFlw,oDlgFlw)
Local nChoice := 0

nChoice := Ascan(aComboFlw,cComboFlw)

If nChoice == 2
   QNCA060()
ElseIf nChoice == 3
   QNCA090()
ElseIf nChoice == 4
   QNCA100()   
EndIf
oDlgFlw:End()  
Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддддбдддддддбдддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё ICEA300Vis	  Ё Autor Ё Lucas           Ё Data Ё 25/01/05 Ё╠╠
╠╠цддддддддддеддддддддддддддддадддддддадддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Visualizar Plano de Acao qdo nao houver integracao entre o Ё╠╠
╠╠Ё          Ё modulo SIGAQNC ou seja, MV_ICEXQNC == "2".                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё ExpL1 := ICEA200Flw()        	                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ NULL                                                   	  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё ICEA300/SIGAICE                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function ICEA300Vis(cAlias,nReg,nOpc)
Local aArea := GetArea()
Local nX := 0
Local nI := 0
Local nC := 0
Local nCnt := 0
Local nLin := 0
Local nOpcA  := 0

Local oCodAcao
Local oMemoAcao
Local oDataPrev
Local oResponsavel
Local oNomeResp

Local cCodAcao := ICM->ICM_CODIGO
Local aCbx := {}
Local cCBxStatus := ""
Local aCbxStatus := {}
Local dDataPrev := ICM->ICM_DTPREV
Local cResponsavel := ICM->ICM_MAT
Local cNomeResp := ""

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializar campo Memo...                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cMemoAcao := MSMM(ICM->ICM_CODACAO)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas na Folder								 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cCadastro := STR0010	//"Plano de Acao"
Local oDlgAcao

QAA->(DbSetOrder(1))
QAA->(DbSeek(xFilial("QAA")+ICM->ICM_MAT))

cNomeResp := QAA->QAA_NOME

Private oGetd
Private aMemos    := {{"ICM_CODACA","ICM_DESCRI"}} // Array resp. pela gravacao dos campos memo

aCbx := ICEXCbox("ICM_STATUS")
If Len(aCBx) > 0 
	If !Empty(ICM->ICM_STATUS)
		cCbxStatus := aCbx[Val(ICM->ICM_STATUS)][2]
		AADD(aCbxStatus,cCbxStatus)
	Else
		cCbxStatus := aCbx[1][2]
		AADD(aCbxStatus,cCbxStatus)
	EndIf	
EndIf
   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a entrada de dados do arquivo                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private nUsado      := 0
Private lTab        := .F.
Private aTela[0][0]
Private aGets[0]
		
bCampo  := {|nCPO|Field(nCPO)}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva a integridade dos campos de Bancos de Dados    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("ICM")
DbSetOrder(1)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a entrada de dados do arquivo                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private lContinua
Private aHeader[0]
   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva a integridade dos campos de Bancos de Dados    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("SX2")
DbSeek("QAA")
   
DbSelectArea("SX3")
DbSeek("ICN")
While !Eof() .And. X3_ARQUIVO == "ICN"
	IF X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
		nUsado++
		Aadd(aHeader,{TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,X3_TAMANHO,X3_DECIMAL,;
		X3_VALID, X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT})
  	EndIf
	dbSkip()
End

DbSelectArea("ICN")
DbSetOrder(1)
DbSeek(xFilial("ICN")+ICM->ICM_CODIGO)
nSavRegICN := Recno()
   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica quantos itens ha no Arquivo de Revisoes.     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While !Eof() .and. ICN_FILIAL == xFilial("ICN") .and. ICN_CODIGO == ICM->ICM_CODIGO
	nCnt++			
	DbSkip()
End
   
//If nCnt == 0
//	Help(" ",1,"NOREC")
//	Return (.T.)
//Endif
   
Private aCols[nCnt][nUsado+1]
   
DbSelectArea("SX3")
DbSeek("ICN")
nSavRegSX3 := Recno()
   
DbSelectArea("ICN")
DbSetOrder(1)
DbGoto(nSavRegICN)

nCnt := 0
   
While !Eof() .And. ICN_FILIAL == xFilial("ICN") .and. ICN_CODIGO == ICM->ICM_CODIGO
	nRegAnt := Recno()
	nCnt++
	nUsado := 0
	DbSelectArea("SX3")
	DbGoTo(nSavRegSX3)
	While !Eof() .And. (X3_ARQUIVO == "ICN")
		If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
			nUsado++
			If X3_CONTEXT # "V"           
				cCampAux := "ICN" + "->" + X3_CAMPO
				aCols[nCnt][nUsado] := &cCampAux
			ElseIf x3_context == "V"
				aCols[nCnt][nUsado] := CriaVar(AllTrim(X3_CAMPO))
			Endif
		Endif
		dbSkip()                
	End
	DbSelectArea("ICN")
	DbSkip()
End

/*/	
aSize := MsAdvSize(,.F.,400)
aObjects := {} 

AAdd( aObjects, { 100, 100 , .T., .T. } )
AAdd( aObjects, { 100, 100 , .T., .T. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 2, 2 }
aPosObj := MsObjSize( aInfo, aObjects )
/*/                                                         

DEFINE MSDIALOG oDlgAcao FROM  133,0 TO 516,632 TITLE cCadastro PIXEL
    
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Realiza o Scrool na tela de criterios...   					 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	//oScrollBox := TScrollBox():New(oDlgAcao,06,06, 270,300,.T.,.T.,.T.)
	//oScrollBox:Align:= Control_Align_Top


	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Solicita CСdigo e Revisao do Plano...                      	  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 15,005 SAY STR0010 OF oDlgAcao	 	PIXEL SIZE 45,09	
	@ 14,050 MSGET oCodAcao	 VAR cCodAcao	PICT PesqPict("ICM","ICM_CODIGO") ;
    	           WHEN .F. OF oDlgAcao		PIXEL SIZE 60,09 

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Solicita descricao do plano de acao...                        Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 26,005 SAY STR0011 OF oDlgAcao   PIXEL SIZE 120,09	
	@ 34,005 GET oMemoAcao	  VAR cMemoAcao MEMO SIZE 252,40 PIXEL ;
					WHEN .F. OF oDlgAcao VALID oMemoAcao:Refresh()

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Solicita data prevista de implementacao do plano de acao...   Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 76,005 SAY STR0012 OF oDlgAcao	 PIXEL SIZE 105,09 
	@ 76,070 MSGET oDataPrev VAR dDataPrev	PICT "@D" WHEN .F. OF oDlgAcao SIZE 060,09 PIXEL 

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Solicita data prevista de implementacao do plano de acao...   Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 76,168 SAY STR0014 OF oDlgAcao		PIXEL SIZE 50,09 
	@ 76,198 COMBOBOX oCbxStatus VAR cCbxStatus ITEMS aCbxStatus	 SIZE 60, 50 ;
						OF oDlgAcao			PIXEL WHEN .F.									

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Solicita codigo do responsavel pelo plano de acao...          Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 89,005 SAY STR0013 OF oDlgAcao		PIXEL SIZE 45,09 
	@ 89,040 MSGET cResponsavel	PICT "@!" F3 "QAA" WHEN .F. OF oDlgAcao SIZE 060,09 PIXEL 

	@ 89,108 MSGET oNomeResp VAR cNomeResp	PICT "@!" OF oDlgAcao SIZE 151,09 PIXEL WHEN .F.

	lTab  := .T.
	oGetd := MSGetDados():New(110, 002,180,305,nOpc,"ICEA300LinOk","ICEA300TudOk","")

ACTIVATE MSDIALOG oDlgAcao ON INIT EnchoiceBar(oDlgAcao,{||nOpca:=1,if(oGetd:TudoOk(),If(!Obrigatorio(aGets,aTela),nOpca := 0,oDlgAcao:End()),nOpca := 0)},{||oDlgAcao:End()}) CENTERED

RestArea(aArea)
Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддддбдддддддбдддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё ICEA300Flw	  Ё Autor Ё Lucas           Ё Data Ё 25/01/05 Ё╠╠
╠╠цддддддддддеддддддддддддддддадддддддадддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Registrar Plano de Acao qdo nao houver integracao entre o  Ё╠╠
╠╠Ё          Ё modulo SIGAQNC ou seja, MV_ICEXQNC == "2".                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё ExpL1 := ICEA200Flw()        	                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ NULL                                                   	  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё ICEA300/SIGAICE                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function ICEA300Flw(cAlias,nReg,nOpc)
Local aArea := GetArea()
Local nX := 0
Local nI := 0
Local nC := 0
Local nLin := 0
Local nOpcA  := 0
Local nItem := 0

Local oCodAcao
Local oMemoAcao
Local oDataPrev
Local oResponsavel
Local oNomeResp 

Local cCodAcao := ICM->ICM_CODIGO
Local dDataPrev := ICM->ICM_DTPREV
Local cCBxStatus := ""
Local aCbxStatus := {}
Local cResponsavel := ICM->ICM_MAT
Local cNomeResp := ""

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializar campo Memo...                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cMemoAcao := MSMM(ICM->ICM_CODACAO)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas na Folder								 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cCadastro := STR0010	//"Plano de Acao"
Local oDlgAcao
Local nCnt := 0
Local nSavRegICN := 0

QAA->(DbSetOrder(1))
QAA->(DbSeek(xFilial("QAA")+ICM->ICM_MAT))

cNomeResp := QAA->QAA_NOME

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Plano de Acao ja cancelado ou encerrado.             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ICM->ICM_STATUS == "5"
	Help("",1,"CANCEL")
	Return
ElseIf ICM->ICM_STATUS == "6"
	Help("",1,"FINISH")
	Return
EndIf
		
Private oGetd
Private aMemos    := {{"ICM_CODACA","ICM_DESCRI"}} // Array resp. pela gravacao dos campos memo
   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a entrada de dados do arquivo                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private nUsado      := 0
Private lTab        := .F.
Private aTela[0][0]
Private aGets[0]

aCbx := ICEXCbox("ICM_STATUS")

If Len(aCBx) > 0 
	If !Empty(ICM->ICM_STATUS)
		cCbxStatus := aCbx[Val(ICM->ICM_STATUS)][2]
		AADD(aCbxStatus,cCbxStatus)
	Else
		cCbxStatus := aCbx[1][2]
		AADD(aCbxStatus,cCbxStatus)
	EndIf	
EndIf
		
bCampo  := {|nCPO|Field(nCPO)}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva a integridade dos campos de Bancos de Dados    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("ICM")
DbSetOrder(1)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a entrada de dados do arquivo                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private lContinua
Private aHeader[0]
   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva a integridade dos campos de Bancos de Dados    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("SX2")
DbSeek("IC2")
   
DbSelectArea("SX3")
DbSeek("ICN")
While !Eof() .And. X3_ARQUIVO == "ICN"
	IF X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
		nUsado++
		Aadd(aHeader,{TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,X3_TAMANHO,X3_DECIMAL,;
		X3_VALID, X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT})
	EndIf
	dbSkip()
End

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica quantos itens ha no Arquivo de Revisoes.     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("ICN")                   
DbSetOrder(1)
DbSeek(xFilial("ICN")+ICM->ICM_CODIGO)
While !Eof() .and. ICN_FILIAL == xFilial("ICN") .and. ICN_CODIGO == ICM->ICM_CODIGO
	nCnt++			
	DbSkip()
End
nSavRegICN := Recno()

Private aCols[If(nCnt>0,nCnt,1)][nUsado+1]
   
If nCnt > 0
   
	DbSelectArea("SX3")
	DbSeek("ICN")
	nSavRegSX3 := Recno()
   
	DbSelectArea("ICN")
	DbSetOrder(1)
    DbSeek(xFilial("ICN")+ICM->ICM_CODIGO)
    
	nCnt := 0
   
	While !Eof() .And. ICN_FILIAL == xFilial("ICN") .and. ICN_CODIGO == ICM->ICM_CODIGO
		nRegAnt := Recno()
		nCnt++
		nUsado := 0
		DbSelectArea("SX3")
		DbGoTo(nSavRegSX3)
		While !Eof() .And. (X3_ARQUIVO == "ICN")
			If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
				nUsado++
				If X3_CONTEXT # "V"           
					cCampAux := "ICN" + "->" + X3_CAMPO
					aCols[nCnt][nUsado] := &cCampAux
				ElseIf x3_context == "V"
					aCols[nCnt][nUsado] := CriaVar(AllTrim(X3_CAMPO))
				Endif
			Endif
			dbSkip()                
		End
		DbSelectArea("ICN")
		DbSkip()
	End		
Else

	bCampo   := {|nCPO|Field(nCPO)}
 
	DbSelectArea("SX3")
	DbSeek("ICN")
	nUsado := 0
	nItem := 0
	While !Eof() .And. (X3_ARQUIVO == "ICN")
		IF X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
			nUsado++
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁMonta o array de 1 elemento vazio,no caso de Inclusao Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
			IF X3_TIPO == "C"
				If Subs(X3_CAMPO,1,7) == "ICN_REV"
					aCols[1][nUsado] := Soma1(StrZero(nItem,2))
				Else	
					aCols[1][nUsado] := SPACE(X3_TAMANHO)
				EndIf		
			ELSEIF X3_TIPO == "N"
				aCols[1][nUsado] := 0
			ELSEIF X3_TIPO == "D"
				If X3_PROPRI != "U"
					aCols[1][nUsado] := dDataBase
				Else
					aCols[1][nUsado] := CTOD(Space(08))
				EndIf
			Elseif X3_TIPO == "M"
				aCols[1][nUsado] := ""
			Else
				aCols[1][nUsado] := .F.
			Endif
			If X3_CONTEXT == "V"
				aCols[1][nUsado] := CriaVar(AllTrim(X3_CAMPO))
			Endif
			nItem++
		Endif
		DbSkip()
	End
	aCols[1][nUsado+1] := .F.
EndIf	

/*/
aSize := MsAdvSize(,.F.,400)
aObjects := {} 

AAdd( aObjects, { 100, 100 , .T., .T. } )
AAdd( aObjects, { 100, 100 , .T., .T. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 2, 2 }
aPosObj := MsObjSize( aInfo, aObjects )
/*/

DEFINE MSDIALOG oDlgAcao FROM  133,0 TO 516,632 TITLE cCadastro PIXEL

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Solicita CСdigo e Revisao do Plano...                      	  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 15,005 SAY STR0010 OF oDlgAcao	 PIXEL SIZE 45,09	
	@ 14,050 MSGET oCodAcao	 VAR cCodAcao		 PICT PesqPict("ICM","ICM_CODIGO") ;
    	           WHEN .F. OF oDlgAcao PIXEL SIZE 60,09 

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Solicita descricao do plano de acao...                        Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 26,005 SAY STR0011 OF oDlgAcao	PIXEL SIZE 120,09	
	@ 34,005 GET oMemoAcao	  VAR cMemoAcao MEMO SIZE 252,40 PIXEL ;
					WHEN .F. OF oDlgAcao VALID oMemoAcao:Refresh()

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Solicita data prevista de implementacao do plano de acao...   Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 76,005 SAY STR0012 OF oDlgAcao		PIXEL SIZE 105,09 
	@ 76,070 MSGET oDataPrev VAR dDataPrev	PICT "@D" WHEN .F. OF oDlgAcao SIZE 060,09 PIXEL 

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Solicita data prevista de implementacao do plano de acao...   Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 76,168 SAY STR0014 OF oDlgAcao		PIXEL SIZE 50,09 
	@ 76,198 COMBOBOX oCbxStatus VAR cCbxStatus ITEMS aCbxStatus	 SIZE 60, 50 ;
						OF oDlgAcao PIXEL WHEN .F.									

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Solicita codigo do responsavel pelo plano de acao...          Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 89,005 SAY STR0013 OF oDlgAcao		PIXEL SIZE 45,09 
	@ 89,040 MSGET cResponsavel	PICT "@!" F3 "QAA" WHEN .F. OF oDlgAcao SIZE 060,09 PIXEL 

	@ 89,108 MSGET oNomeResp VAR cNomeResp	PICT "@!" OF oDlgAcao SIZE 151,09 PIXEL WHEN .F.

	lTab  := .T.

	oGetd := MSGetDados():New(110, 002,180,305,nOpc,"ICEA300LinOk","ICEA300TudOk","")

ACTIVATE MSDIALOG oDlgAcao ON INIT EnchoiceBar(oDlgAcao,{||nOpca:=1,if(oGetd:TudoOk(),If(!Obrigatorio(aGets,aTela),nOpca := 0,oDlgAcao:End()),nOpca := 0)},{||oDlgAcao:End()})

If 	nOpcA == 1
	Begin Transaction
		ICEA300GRV()
	End Transaction	
EndIf
RestArea(aArea)
Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддддбдддддддбдддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё ICEA300Can	  Ё Autor Ё Lucas           Ё Data Ё 25/01/05 Ё╠╠
╠╠цддддддддддеддддддддддддддддадддддддадддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Cancelar Plano de Acao qdo nao houver integracao entre o   Ё╠╠
╠╠Ё          Ё modulo SIGAQNC ou seja, MV_ICEXQNC == "2".                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё ExpL1 := ICEA300Flw()        	                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ NULL                                                   	  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё ICEA300/SIGAICE                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function ICEA300Can(cAlias,nReg,nOpc)
Local aArea := GetArea()
Local nX := 0
Local nI := 0
Local nC := 0
Local nCnt := 0
Local nLin := 0
Local nOpcA  := 0

Local oCodAcao
Local oMemoAcao
Local oDataPrev
Local oResponsavel
Local oNomeResp 

Local cCodAcao := ICM->ICM_CODIGO
Local aCbx := {}
Local cCBxStatus := ""
Local aCbxStatus := {}
Local dDataPrev := ICM->ICM_DTPREV
Local cResponsavel := ICM->ICM_MAT
LOcal cNomeResp := ""

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializar campo Memo...                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cMemoAcao := MSMM(ICM->ICM_CODACAO)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas na Folder								 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cCadastro := STR0010	//"Plano de Acao"
Local oDlgAcao

QAA->(DbSetOrder(1))
QAA->(DbSeek(xFilial("QAA")+ICM->ICM_MAT))

cNomeResp := QAA->QAA_NOME

Private oGetd
Private aMemos    := {{"ICM_CODACA","ICM_DESCRI"}} // Array resp. pela gravacao dos campos memo

aCbx := ICEXCbox("ICM_STATUS")
If Len(aCBx) > 0 
	If !Empty(ICM->ICM_STATUS)
		cCbxStatus := aCbx[Val(ICM->ICM_STATUS)][2]
		AADD(aCbxStatus,cCbxStatus)
	Else
		cCbxStatus := aCbx[1][2]
		AADD(aCbxStatus,cCbxStatus)
	EndIf	
EndIf
   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a entrada de dados do arquivo                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private nUsado      := 0
Private lTab        := .F.
Private aTela[0][0]
Private aGets[0]
		
bCampo  := {|nCPO|Field(nCPO)}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva a integridade dos campos de Bancos de Dados    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("ICM")
DbSetOrder(1)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a entrada de dados do arquivo                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private lContinua
Private aHeader[0]
   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva a integridade dos campos de Bancos de Dados    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("SX2")
DbSeek("IC2")
   
DbSelectArea("SX3")
DbSeek("ICN")
While !Eof() .And. X3_ARQUIVO == "ICN"
	IF X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
		nUsado++
		Aadd(aHeader,{TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,X3_TAMANHO,X3_DECIMAL,;
		X3_VALID, X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT})
	EndIf
	dbSkip()
End

DbSelectArea("ICN")
DbSetOrder(1)
DbSeek(xFilial("ICN")+ICM->ICM_CODIGO)
nSavRegICN := Recno()
   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica quantos itens ha no Arquivo de Revisoes.     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While !Eof() .and. ICN_FILIAL == xFilial("ICN") .and. ICN_CODIGO == ICM->ICM_CODIGO
	nCnt++			
	DbSkip()
End
   
//If nCnt == 0
//	Help(" ",1,"NOREC")
//	Return (.T.)
//Endif
   
Private aCols[nCnt][nUsado+1]
   
DbSelectArea("SX3")
DbSeek("ICN")
nSavRegSX3 := Recno()
   
DbSelectArea("ICN")
DbSetOrder(1)
DbGoto(nSavRegICN)

nCnt := 0
   
While !Eof() .And. ICN_FILIAL == xFilial("ICN") .and. ICN_CODIGO == ICM->ICM_CODIGO
	nRegAnt := Recno()
	nCnt++
	nUsado := 0
	DbSelectArea("SX3")
	DbGoTo(nSavRegSX3)
	While !Eof() .And. (X3_ARQUIVO == "ICN")
		If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
			nUsado++
			If X3_CONTEXT # "V"           
				cCampAux := "ICN" + "->" + X3_CAMPO
				aCols[nCnt][nUsado] := &cCampAux
			ElseIf x3_context == "V"
				aCols[nCnt][nUsado] := CriaVar(AllTrim(X3_CAMPO))
			Endif
		Endif
		dbSkip()                
	End
	DbSelectArea("ICN")
	DbSkip()
End
	
aSize := MsAdvSize(,.F.,400)
aObjects := {} 

AAdd( aObjects, { 100, 100 , .T., .T. } )
AAdd( aObjects, { 100, 100 , .T., .T. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 2, 2 }
aPosObj := MsObjSize( aInfo, aObjects )

DEFINE MSDIALOG oDlgAcao FROM  05,05 TO 22,95 TITLE cCadastro 

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Solicita CСdigo e Revisao do Plano...                      	  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 15,005 SAY STR0010 OF oDlgAcao	 PIXEL SIZE 45,09	
	@ 14,050 MSGET oCodAcao	 VAR cCodAcao		 PICT PesqPict("ICM","ICM_CODIGO") ;
    	           WHEN .F. OF oDlgAcao PIXEL SIZE 60,09 

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Solicita descricao do plano de acao...                        Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 26,005 SAY STR0011 OF oDlgAcao	PIXEL SIZE 120,09	
	@ 34,005 GET oMemoAcao	  VAR cMemoAcao MEMO SIZE 252,40 PIXEL ;
					WHEN .F. OF oDlgAcao VALID oMemoAcao:Refresh()

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Solicita data prevista de implementacao do plano de acao...   Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 76,005 SAY STR0012 OF oDlgAcao		PIXEL SIZE 105,09 
	@ 76,070 MSGET oDataPrev VAR dDataPrev	PICT "@D" WHEN .F. OF oDlgAcao SIZE 060,09 PIXEL 

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Solicita data prevista de implementacao do plano de acao...   Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 76,168 SAY STR0014 OF oDlgAcao		PIXEL SIZE 50,09 
	@ 76,198 COMBOBOX oCbxStatus VAR cCbxStatus ITEMS aCbxStatus	 SIZE 60, 50 ;
						OF oDlgAcao PIXEL WHEN .F.									

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Solicita codigo do responsavel pelo plano de acao...          Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 89,005 SAY STR0013 OF oDlgAcao		PIXEL SIZE 45,09 
	@ 89,040 MSGET cResponsavel	PICT "@!" F3 "QAA" WHEN .F. OF oDlgAcao SIZE 060,09 PIXEL 

	@ 89,108 MSGET oNomeResp VAR cNomeResp	PICT "@!" OF oDlgAcao SIZE 151,09 PIXEL WHEN .F.

	lTab  := .T.
	oGetd := MSGetDados():New(aPosObj[2,1], aPosObj[2, 2],aPosObj[2, 3],aPosObj[2, 4],nOpc,"ICEA300LinOk","ICEA300TudOk","")

ACTIVATE MSDIALOG oDlgAcao ON INIT EnchoiceBar(oDlgAcao,{||nOpca:=1,if(oGetd:TudoOk(),If(!Obrigatorio(aGets,aTela),nOpca := 0,oDlgAcao:End()),nOpca := 0)},{||oDlgAcao:End()})

If 	nOpcA == 1
	//здддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Cancelar Plano de Acao.                            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддды
	RecLock("ICM",.F.)
	Replace ICM_STATUS	With "5"
	Replace ICM_DTENCE	With dDataBase
	MsUnLock()
EndIf
RestArea(aArea)
Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё ICEA300GRV| Autor Ё Lucas                Ё Data Ё 15/09/04 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Funcao para gravacao das Revisoes do Monitoramento.        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё ICEA300GRV(ExpC1,ExpC2,ExpL1)                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpC1 = Alias do arquivo  do Comite-IC1.                   Ё╠╠
╠╠Ё          Ё ExpN1 = Alias do arquivo de Membros do Comite-IC2.         Ё╠╠
╠╠Ё          Ё ExpL1 = Variavel de controle.                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё ICEA300/SIGAICE                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function ICEA300GRV(cAlias,cAlias2,lLiber)
Local nI        := 0
Local nX        := 0
Local nMaxArray := 0
Local nCntItem  := 1
Local nCntDel   := 0
Local cChave    := ""
Local aAnterior := {}
Local nY        := 0
Local bCampo
   
bCampo := {|nCPO| Field(nCPO)}
lLiber := IIF(lLiber == NIL,.F.,.T.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se o elemento do array esta com marca de exclusao.  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nMaxArray := Len(aCols)
   
For nX :=1 To nMaxArray
	If aCols[nX][Len(aCols[nX])]
		nCntDel++
	EndIf
Next nX
   
If nCntDel >= nMaxArray 
	Return .F.
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Grava arquivo ICN (Revisoes)                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("ICN")
DbSeek(xFilial("ICN")+ICM->ICM_CODIGO)
IF Found()
	While !Eof() .And. ICN_FILIAL == xFilial("ICN") .and. ICN_CODIGO == ICM->ICM_CODIGO
		AADD(aAnterior,RecNo())
 		DbSkip()
	End
EndIf

DbSelectArea("ICN")
nItem := 1
For nX = 1 To nMaxArray

	If Len(aAnterior) >= nX
		If !Inclui
			DbGoto( aAnterior[nX] )
		EndIf	
		RecLock("ICN",.F.)
	Else 
		RecLock("ICN",.T.)
	EndIf
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica o aCols tem marca para exclusao.                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If aCols[nX][Len(aCols[nX])] 
		RecLock("ICN",.F.,.T.)
		DbDelete()
		MsUnLock()
		nCntDel++
	Else 
		Replace ICN_FILIAL With xFilial("ICN")
		Replace ICN_CODIGO With ICM->ICM_CODIGO
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Atualiza Itens das Revisoes.                             Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		For nY = 1 to Len(aHeader)
			cVar := Trim(aHeader[nY][2])
			If aHeader[nY][10] # "V" 
				&cVar := aCols[nX][nY]
				nItem++
			Endif
		Next nY
		DbSelectArea("ICN")
		nCntItem++
	EndIf
Next nX

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se a revisao totaliza 100%, caso afirmativo encerrar Plano de Acao. Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ICN->ICN_STATUS == "1" .OR. ICN->ICN_STATUS == "4"
	RecLock("ICM",.F.)
	Replace ICM_STATUS	With If(ICN->ICN_STATUS == "1","2","6")
	Replace ICM_DTENCE	With If(ICM_STATUS $ "5|6",dDataBase,CTOD(""))
	MsUnLock()
EndIf	
	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё verifica se deletou algum na alteracao                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nCntDel > 0		
	dbSelectArea("SX2")
	dbSeek("ICC")
	RecLock("SX2",.F.)
	X2_DELET := X2_DELET+nCntDel
EndIf
Return

/*/
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁICEA300LinOkЁ Autor Ё Lucas               Ё Data Ё 15/09/04 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Critica se a linha digitada esta' Ok                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpC1 = Objeto a ser verificado.                           Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё ICEA300/SIGAICE                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function ICEA300LinOk()
Local lRet := .T.
Return( lRet )


/*/
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁICEA300TudOkЁ Autor Ё Lucas               Ё Data Ё 15/09/04 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Critica se todo o GetDados esta OK.                        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpC1 = Objeto a ser verificado.                           Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё ICEA010/SIGAICE                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function ICEA300TudOk()
Local lRet := .T.
Return( lRet )

/*/
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁICEA300Rev  Ё Autor Ё Lucas               Ё Data Ё 15/09/04 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Inializa CСdigo da Revisao.                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpC1 = Objeto a ser verificado.                           Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё ICEA010/SIGAICE                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function ICEA300Rev()
Local lRet := .T.
Local cRev := ""
Local nPosRev := Ascan(aHeader,{|X| AllTrim(x[2])=="ICN_REV"})

If Len(aCols) == 1
	cRev := "01"
Else                   
	cRev := aCols[n-1][nPosRev]
	cRev := Soma1(cRev)	
EndIf
Return( cRev )


/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё AtuF3QAA  ЁAutor  Ё Lucas                Ё Data Ё 15/10/04 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Atualiza Consulta padrao dos campos ICM_MAT e ICN_MAT.     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё ExpA1 := AtuCbox(Expc1)                                    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SIGAICE                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/	
Function AtuF3QAA()
Local aArea := GetArea()
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("ICM_MAT")
   RecLock("SX3",.F.)
   Replace X3_F3		With "QAA"
   MsUnLock()
EndIf
DBGoTop()
If DbSeek("ICN_MAT")
   RecLock("SX3",.F.)
   Replace X3_F3		With "QAA"
   MsUnLock()
EndIf
RestArea(aArea)
Return
