#INCLUDE "PROTHEUS.CH"
#INCLUDE "TCBROWSE.CH"
#INCLUDE "ICEC010.CH"
#DEFINE _PICTURE		16

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁICEC010    ЁAutor  Ё Lucas                Ё Data Ё 14/09/04 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Consulta Folha do Projeto (OBJETIVO DE CONTROLE).          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SIGAICE                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Static Function MenuDef()

Local aRotina := { {OemToAnsi(STR0001) ,"AXPESQUI"		,0 ,1},;    //Pesquisar
                   {OemToAnsi(STR0003) ,"ICEC010CON"	,0 ,2} }	//Consultar

Return aRotina

Function ICEC010(aRotAuto,nOpc)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de Variaveis                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

Private cCadastro := OemtoAnsi(STR0001)    // Cadastro de Processos
Private cDelFunc  := ".T."                 // Validacao para a exclusao. Pode-se utilizar ExecBlock
Private cString   := "IC4"                 // Alias de Trabalho

Private aMemos    := {{"IC4_CODOBJ","IC4_OBJETI"}} // Array resp. pela gravacao dos campos memo

Private aRotina := MenuDef()

nOpc := iif(nOpc == Nil, 3, nOpc)

DbSelectArea("ICP")
DbSelectArea("ICI")

AjustaSX1()

SetKey( VK_F12, {|| Pergunte("ICC010",.T.)})

Pergunte("ICC010",.F.)

DbSelectArea(cString)
DbSetOrder(1)

mBrowse(6,1,22,75,cString)

Set Key VK_F12 To

Return   

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁICEC010CON ЁAutor  Ё Lucas                Ё Data Ё 14/09/04 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Programa de Visualiza┤фo                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё ICEC010CON(ExpC1,ExpN1,ExpN2)                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpC1 = Alias do arquivo                                   Ё╠╠
╠╠Ё          Ё ExpN1 = Numero do registro                                 Ё╠╠
╠╠Ё          Ё ExpN2 = OpГЦo selecionada                                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SIGAICE                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function ICEC010CON(cAlias,nReg,nOpc)

Local nOpcao := 1
Local aButtons:= {} 
Local lIntQDO := SuperGetMV("MV_ICEXQDO") == "1"
Local lVisual := .T.
Local aPerg 
Local lC010Auto := .F.
Local aTitulos := {}
Local oUnidade
Local oLocaliz
Local oSubProces	
Local oDocto 
Local oCtrlObj
Local oDataRev 
Local oUserResp 
Local oPanel
Local oConclus
Local oClassify
Local cUnidade := SM0->M0_NOMECOM
Local cLocaliz := NomePais()
Local cSubProces := ""
Local cCtrlObj := ""
Local cDocto := IC4->IC4_DOCTO
Local dDataRev := ""
Local cUserResp := ""
Local cPanel := ""
Local cConclus := ""
Local cClassify := ""

QDH->(DbSetOrder(1))
If QDH->(DbSeek(xFilial("QDH")+IC4->IC4_DOCTO+IC4->IC4_RV))
   dDataRev  := QDH->QDH_DTVIG
   cUserResp := QDH->QDH_MAT
   QAA->(DbSetOrder(1))
   QAA->(DbSeek(xFilial("QAA")+QDH->QDH_MAT))
   cUserResp := Alltrim(cUserResp) + " - " + QAA->QAA_NOME
EndIf

IC6->(DbSetOrder(3))
If IC6->(DbSeek(xFilial("IC6")+IC4->IC4_CODQT))
   cSubProces := IC6->IC6_DESC
EndIf

cCtrlObj := MSMM(IC4->IC4_CODOBJ)

If mv_par01 == 1
   AADD(aTitulos,STR0004)		//"Avaliacao - Folha do Projeto"	
   AADD(aTitulos,STR0005)		//"Fluxo/Documento"
   AADD(aTitulos,STR0006)		//"Fluxo"
   AADD(aTitulos,STR0007)       //"COSO Componentes"
   AADD(aTitulos,STR0008)       //"Afirmacao dos Riscos "
   AADD(aTitulos,STR0009)       //"Riscos "
   AADD(aTitulos,STR0010)       //"COSO Componentes"
   AADD(aTitulos,STR0011)       //"Objetivo de Controle/Processo"
   AADD(aTitulos,STR0012)		//"Undidade"
   AADD(aTitulos,STR0013)       //"Localizacao"
   AADD(aTitulos,STR0014)       //"Sub-Processo"
   AADD(aTitulos,STR0015)       //"Item de Controle"
   AADD(aTitulos,STR0016)       //"Documento"
   AADD(aTitulos,STR0017)       //"Data Revisao"
   AADD(aTitulos,STR0018)       //"Responsavel"  
   AADD(aTitulos,STR0019)       //"Pesquisa"   
   AADD(aTitulos,STR0020)       //"Perguntas"   
   AADD(aTitulos,STR0027)       //"Avaliacao do Projeto"   
   AADD(aTitulos,STR0028)       //"Conclusao"   
   AADD(aTitulos,STR0029)       //"Classificacao"   
Else
   AADD(aTitulos,"Assessment of Design Sheet")	
   AADD(aTitulos,"Design/Flow Document")	
   AADD(aTitulos,"Flow")
   AADD(aTitulos,"COSO Components")
   AADD(aTitulos,"Risk Assertions")
   AADD(aTitulos,"Risks")
   AADD(aTitulos,"COSO Componentes")
   AADD(aTitulos,"Control Objetive")
   AADD(aTitulos,"Control Unit")
   AADD(aTitulos,"Location")
   AADD(aTitulos,"Sub-Process")
   AADD(aTitulos,"Control/Grid")
   AADD(aTitulos,"Design/Document")
   AADD(aTitulos,"Date of Assess.")
   AADD(aTitulos,"Assessment by")
   AADD(aTitulos,"Search")   
   AADD(aTitulos,"Questions")      
   AADD(aTitulos,"Assessment of The Design")      
   AADD(aTitulos,"Conclusion")      
   AADD(aTitulos,"Design Classification")      
EndIf   

aGets := {}
aTela := {}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis de definiГЦo da tela                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private aSize	  := MsAdvSize()
Private aObjects  := {}
Private aPosObj   := {}
	
//здддддддддддддддддддддддддддддддд©
//Ё Validacao da rotina automatica Ё
//юдддддддддддддддддддддддддддддддды
If Type("lC010Auto") == "U" .Or. !lC010Auto
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Faz o calculo automatico de dimensoes de objetos     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
	AAdd( aObjects, { 050, 050, .T., .T. } ) //160,160
	AAdd( aObjects, { 100, 100, .T., .T. } )
	aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ] , 0 , 0 }
	aPosObj := MsObjSize( aInfo, aObjects , .T. )
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Definindo Tela                                       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
	DEFINE MSDIALOG oDlg TITLE aTitulos[1] From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Assessment of design sheet       							 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		@ 15,005 SAY aTitulos[9] OF oDlg PIXEL SIZE 45,09 
		@ 13,055 MSGET oUnidade	VAR cUnidade PICT "@!" OF oDlg PIXEL SIZE 252,09 	WHEN .F.	
		
		@ 28,005 SAY aTitulos[10] OF oDlg PIXEL SIZE 45,09 
		@ 26,055 MSGET oLocaliz	VAR cLocaliz PICT "@!" OF oDlg PIXEL SIZE 252,09	WHEN .F.

		@ 41,005 SAY aTitulos[11] OF oDlg PIXEL SIZE 45,09 
		@ 39,055 MSGET oSubProces VAR cSubProces PICT "@!" OF oDlg PIXEL SIZE 252,09	WHEN .F.	

		@ 55,005 SAY aTitulos[12] OF oDlg PIXEL SIZE 45,09 
		@ 53,055 GET oCtrlObj VAR cCtrlObj MEMO SIZE 252,50 PIXEL OF oDlg VALID oCtrlObj:Refresh() WHEN .F.
			
		@ 108,005 SAY aTitulos[13] OF oDlg PIXEL SIZE 45,09 
		@ 106,055 MSGET oDocto VAR cDocto PICT "@!" OF oDlg PIXEL SIZE 252,09	WHEN .F.
	
		@ 121,005 SAY aTitulos[14] OF oDlg PIXEL SIZE 45,09 
		@ 119,055 MSGET oDataRev VAR dDataRev PICT "@D" OF oDlg PIXEL SIZE 50,09		WHEN .F.
		
		@ 134,005 SAY aTitulos[15] OF oDlg PIXEL SIZE 45,09 
		@ 132,055 MSGET oUserResp VAR cUserResp PICT "@D" OF oDlg PIXEL SIZE 252,09		WHEN .F.

		@ 150,002 	TO 200,310 LABEL aTitulos[18] OF oDlg PIXEL  //"Riscos..."
		
		@ 158,005 SAY aTitulos[19] OF oDlg PIXEL SIZE 45,09     //Conclusao
		@ 165,005 MSGET oConclus VAR cConclus PICT "@!" OF oDlg PIXEL SIZE 252,09 WHEN .F.
		
		@ 178,005 SAY aTitulos[20] OF oDlg PIXEL SIZE 45,09     //Classificao do Projeto
		@ 185,005 MSGET oClassify VAR cClassify PICT "@!" OF oDlg PIXEL SIZE 252,09 WHEN .F.

	ACTIVATE MSDIALOG oDlg ON INIT ICEC010Bar(oDlg,{||nOpca := 1,If(ICEC010Ok(),oDlg:End(),oDlg:End())},{||oDlg:End()},aTitulos)

EndIf

DbSelectarea(cAlias)
Return(.T.)

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁICEC010PQ  ЁAutor  Ё Lucas                Ё Data Ё 20/10/03 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Programa de Visualiza┤ao                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё ICEC010PQ(ExpC1,ExpN1,ExpN2)                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpC1 = Alias do arquivo                                   Ё╠╠
╠╠Ё          Ё ExpN1 = Numero do registro                                 Ё╠╠
╠╠Ё          Ё ExpN2 = OpГЦo selecionada                                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SIGAICE                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function ICEC010PQ()
Local aArea := GetArea()
Local cAlias := "IC4"
Local nOpc := 2

DbSelectArea("IC6")
DbSetOrder(3)
DbSeek(xFilial("IC6")+IC4->IC4_CODQT)

DbSelectArea("IC5")
DbSetOrder(1)
DbSeek(xFilial("IC5")+IC6->IC6_CODPQ)

AxVisual("IC5",IC5->(Recno()),nOpc,NIL,NIL,NIL,NIL,NIL,NIL,NIL)

RestArea(aArea)
DbSelectarea(cAlias)
Return(.T.)
                
/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё ICEC010QDO Ё Autor Ё Lucas               Ё Data Ё 14/09/04 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Valida o processo de associacao do grupo a um questionario Ё╠╠
╠╠Ё          Ё pertencente a uma pesquisa ativa.                          Ё╠╠ 
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё ICEC010QDO()                                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё ICEC010 - SX3                                              Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function ICEC010QDO()

Local lIntQDO := SuperGetMV("MV_ICEXQDO") == "1"
Local oDlgFlow
Local oComboFlow
Local oTitleFlow
Local oNameFlow
Local oFolder
Local cTitleFlow := CriaVar("IC4_TITULO")
Local cNameFlow := CriaVar("IC4_NOMDOC")
Local aComboFlow := {"Aplicativo WordPad MFC",;			//"Aplicativo WordPad MFC"
					 "Bloco de Notas",;	        		//"Bloco de Notas"
					 "Microsoft Office Power Point",;	//"Microsoft Office Power Point"
					 "Microsoft Office Word",;			//"Microsoft Office Word"
					 "Microsoft Visio",;				//"Microsoft Visio"
					 "Outros"}                          //"Outros"...
					 
Local cComboFlow := aComboFlow[1]
Local aPathFile  := QDOPATH()
Local cPathDocs  := aPathFile[1]		// Diretorio que contem os arquivos documentos
Local cPathMods  := aPathFile[2]		// Diretorio que contem os arquivos modelos
Local cPathTrms  := aPathFile[3]		// Diertorio que contem os arquivos temporarios		
Local aFluxo := {}

Private aUsrMat := QA_USUARIO()
Private cMatFil := aUsrMat[2]
Private cMatCod := aUsrMat[3]
Private cMatDep := aUsrMat[4]
Private lSolicitacao:= .F.
Private cCadastro   := OemToAnsi( "Cadastro de Documentos" )

If ! lIntQDO	// Sem integracao com controle de documentos

	If ! Inclui
    	cComboFlow := IC4->IC4_CODTP
      	cTitleFlow := IC4->IC4_TITULO
      	cNameFlow  := IC4->IC4_NOMDOC
    EndIf   
      
	DEFINE MSDIALOG oDlgFlow FROM 100,000 TO 340,633 STYLE nOr(DS_MODALFRAME,WS_POPUP,WS_CAPTION) TITLE cCadastro+" - "+"Fluxos" PIXEL

		@ 015,000 FOLDER oFolder PROMPTS OemToAnsi("Fluxos") SIZE 317,100 OF oDlgFlow PIXEL // "Fluxos" 

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Botoes definidos apenas para o folder nao perder o Foco na troca de Folders     Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		DEFINE SBUTTON FROM 5000,5000 TYPE 6 ACTION .T. ENABLE OF oFolder:aDialogs[1] // botao oculto Folder 1

		//oFolder:bChange := {|| IF(QDO050ChFo(oFolder:nOption,lDuplDoc),"",oFolder:nOption:=1) } 
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos, Tipo do Documento, Titulo e Nome do Arquivo... Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        @ 005,002 SAY "Tipo do Documento"	OF oFolder:aDialogs[1] PIXEL SIZE 80,09 COLOR CLR_HBLUE
		@ 005,060 COMBOBOX oComboFlow	VAR cComboFlow ITEMS aComboFlow;
							SIZE 90, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE ICECboxOk() WHEN .T.
        
		@ 017,002 SAY "Titulo do Documento" OF oFolder:aDialogs[1] PIXEL SIZE 80,09 COLOR CLR_HBLUE
		@ 017,060 MSGET oTitleFlow		VAR cTitleFlow OF oFolder:aDialogs[1] PIXEL SIZE 105,09		VALID NaoVazio(cTitleFlow)
        
       	@ 029,002 SAY "Nome do Arquivo" OF oFolder:aDialogs[1] PIXEL SIZE 80,09 COLOR CLR_HBLUE
		@ 029,060 MSGET oNameFlow		VAR cNameFlow PICT "@!" OF oFolder:aDialogs[1] PIXEL SIZE 105,09	VALID NaoVazio(cNameFlow)

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Abre Documentos (Fluxo)...                             Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		@ 100,020 BTNBMP oFlowButtom	 RESOURCE "PARAMETROS" SIZE 172,24 OF oFolder:aDialogs[1] PIXEL ;
						 ACTION ICExCallFlw(cPathTrms,cPathDocs,cNameFlow,cComboFlow)

		oFlowButtom:cCaption:= PADR(OemToAnsi("Fluxo"),20)	// "Fluxo"
		oFlowButtom:cToolTip:= OemToAnsi("Digite/Visualize o conteudo do Documento...")

		@ 118,010 SAY OemToAnsi("Clicando sobre o botao, abrira o documento") OF oFolder:aDialogs[1] PIXEL // "Selecione a op┤└o clicando sobre os botoes"

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Ativando a Tela                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ACTIVATE MSDIALOG oDlgFlow ON INIT EnchoiceBar(oDlgFlow,{||nOpcA := 1,;
		If(ICEEnchoOk(),oDlgFlow:End(),nOpcA:=0)},{||oDlgFlow:End()})
    
    AADD(aFluxo,cComboFlow)
    AADD(aFluxo,cTitleFlow)
    AADD(aFluxo,cNameFlow)
EndIf
Return(aFluxo)

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁICEC010COS    Ё Autor Ё Lucas	  			Ё Data Ё 21/09/04 Ё╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Consulta perguntas e respostas. (Coso Components)          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё ExpA1 := ICEA120Cos()                                      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё ICEA120                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function ICEC010Cos()		//aPergs,cProcesso,nOpcx)

Local aArea := GetArea()
Local nX := 0
Local nI := 0
Local nC := 0
Local nLin := 0
Local cPrompt := ""
Local cCompl := ""
Local nOpcA  := 0
Local aPergs := {}
Local cProcesso := IC4->IC4_PROCESS
Local nOpcx := 2

Local aCombo  := {}
Local aRadio  := {}
Local aMemo   := {}
Local aLimite := {} 
Local aLimCom := {} 
Local aCompl  := {}
Local aVarCompl := {}
Local aRiskAnswer := {}

Local aComboLin := {}
Local aCheckBox := {}
Local aRadioCol := {}
Local aResposta := {"01","01"}    //Codigo da Alternativa, Codigo da Coluna

Local oCombo
Local oRadio
Local oMemo 
Local oLimite
Local oLimCom

Local oComboLin
Local oCheckBox
Local oRadioCol

Local cCombo := ""
Local nRadio := 1
Local nLimite := 150
Local nLimCom := 80

Local cMemo := Space(nLimite)

Local cComboLin := ""
Local cCheckBox := ""
Local nRadioCol := 1

Local oMemoOC
Local cMemoOC := Space(nLimite)
Local cMemoPerg := ""

Local aRow := { 05, 23, 41, 59 }

Local aOpcLin := {}
Local aAltLin := {}
Local aAltCol := {}
Local nQTRadio := 1
Local cCadastro := STR0026

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas na Folder								 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local aTitulos := {}
Local aPaginas := {}
Local nControl := 0
Local cCodQT   := ""
Local cCodPQ   := ""
Local cCodObj   := ""

PRIVATE lChange := .F.
PRIVATE nQtdClick := 0 
PRIVATE oObjGet

cCodQT :=  IC4->IC4_CODQT
cProcesso := IC4->IC4_PROCES

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa Array de Perguntas e Respostas...	    		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aPergs := {}
   
aHeadPergs := {"IC9_CODQST","IC9_TIPQST","IC9_TIPEXI","IC9_REPETE",;
	           "IC9_CODCOM","IC9_OBSERV","IC9_LIMCOM","IC9_LIMSEL",;
	           "IC9_LIMRES","IC9_PONTO","ICD_CODALT","ICD_CODCOL",;
	           "ICD_COMALT","ICD_CODISS","ICD_DISSER","RESPOK"}

nPergs := 0
aPergs := {}
aCheck := {}


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posicionar no arquivo de Questionario.                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("IC6")
DbSetOrder(3)	//QUESTIONARIO
DbSeek(xFilial("IC6")+cCodQT )
cCodPQ := IC6->IC6_CODPQ

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posicionar no arquivo de Processo.                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("IC4")
DbSetOrder(1)	//QUESTIONARIO + PROCESSO
DbSeek(xFilial("IC4")+cCodQT+cProcesso )

//cMemoOC := MSMM(IC4->IC4_CODOBJ)     

ICS->(DbSetOrder(1))
ICS->(DbSeek(xFilial("ICS")+cCodPQ+cCodQT+cProcesso))
cCodObj:= ICS->ICS_OBJCON
cMemoOC := MSMM(ICS->ICS_CODDES)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Percorrer arquivo de perguntas, inicializando array aPergs.  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("IC9")
DbSetOrder(1)		//QUESTIONARIO + QUESTAO
If DbSeek(xFilial("IC9")+IC6->IC6_CODQT )	//+cProcesso)

	While !Eof() .AND. IC9_FILIAL == xFilial("IC9") .AND.;
		IC9_CODQT == IC6->IC6_CODQT 		//.AND. IC9_PROCES == cProcesso
	
		nPergs++

		AADD(aRadio,{"","",{},{}})	
		AADD(aCombo,{"","",{},{}})
	    AADD(aCheckBox,{{},"",{}})
 	    AADD(aComboLin,{"","",{},{}})
	    AADD(aRadioCol,{"","",{},{}})
		AADD(aMemo,{"",""})              
	    AADD(aLimite,{"",0})
	    AADD(aLimCom,{"",0})		    

		ICD->(DbSetOrder(1))
		ICD->(DbSeek(xFilial("ICD")+ICC->ICC_RESPPQ+IC9->IC9_PROCES+IC9->IC9_CODQST))

		cMemoPerg := MSMM(IC9->IC9_CODCOM)
				
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Definindo array com perguntas e respostas por processo.      Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If ! ICD->(Eof())
			cDisser := MSMM(ICD->ICD_CODISS)
			AADD(aPergs,{IC9_CODQST,IC9_TIPQST,IC9_TIPEXI,IC9_REPETE,cMemoPerg,;
		             IC9_CODCOM,IC9_OBSERV,IC9_LIMCOM,IC9_LIMSEL,IC9_LIMRES,;
	    	         IC9_PONTO,ICD->ICD_CODALT,ICD->ICD_CODCOL,ICD->ICD_COMALT,;
	    	         ICD->ICD_CODISS,cDisser,IC9_SHWCOM,.F.})
		Else
			AADD(aPergs,{IC9_CODQST,IC9_TIPQST,IC9_TIPEXI,IC9_REPETE,cMemoPerg,;
		             IC9_CODCOM,IC9_OBSERV,IC9_LIMCOM,IC9_LIMSEL,IC9_LIMRES,;
	    	         IC9_PONTO,{},{},"","      ","",IC9_SHWCOM,.F.})
	    EndIf	         

		aLinhas  := ICEA120GAlt(IC9->IC9_CODQT,IC9->IC9_CODQST,3)
		aComple  := ICEA120GAlt(IC9->IC9_CODQT,IC9->IC9_CODQST,1)
		aColunas := ICEA120GCol(IC9->IC9_CODQT,IC9->IC9_CODQST,1)
		aHabil   := ICEA120GAlt(IC9->IC9_CODQT,IC9->IC9_CODQST,2)

		lChange := .F. 
		aResp   := ICEA120GResp(IC9->IC9_CODQT,Iif(Empty(IC9->IC9_PROCES),IC4->IC4_PROCES,IC9->IC9_PROCES),IC9->IC9_CODQST,cCodObj)//"000002") 
		if !(aResp[3] == "cCompl") .and. !(aResp[4] == "cMemo")
			nRadio  := aResp[1]
			If len(alinhas) > 0 .and. aResp[2] != 0	 
				cCombo  := Iif(aResp[2]<=len(aLinhas),aLinhas[aResp[2]]," ")
			Else
				cCombo  := " "
			EndIf
			cCompl  := aResp[3]
			cMemo   := aResp[4]			
		EndIf
		          
		aVarCompl := {}
		For nC := 1 To Len(aComple)
			AADD(aVarCompl,cCompl)
		Next nC	
		AADD(aCompl,{AClone(aComple),AClone(aVarCompl)})
		
		If IC9->IC9_TIPQST == "1"
			If IC9->IC9_TIPEXI == "1" .AND. Len(aLinhas) > 0
			    aRadio[nPergs] := {oRadio,nRadio,AClone(aLinhas),AClone(aColunas),AClone(aResposta)}
			ElseIf IC9->IC9_TIPEXI == "2" .AND. Len(aLinhas) > 0    
			    aRadio[nPergs] := {oRadio,nRadio,AClone(aLinhas),AClone(aColunas),AClone(aResposta)}		    
			ElseIf IC9->IC9_TIPEXI == "3" .AND. Len(aLinhas) > 0
			    aCombo[nPergs] := {oCombo,cCombo,AClone(aLinhas),{},AClone(aResposta)}
			EndIf
		EndIf
		
		If IC9->IC9_TIPQST == "2"			    
			If IC9->IC9_TIPEXI == "1" .AND. Len(aLinhas) > 0
				aCheck := {{},{},{},{}}
				For nC := 1 To Len(aLinhas)
					AADD(aCheck[1],oCheckBox)					//Objeto
					AADD(aCheck[2],If(aHabil[nC]=="1",.T.,.F.))	//Variavel
					AADD(aCheck[3],"  ")						//Alternativa
					AADD(aCheck[4],"  ")						//Colunas
				Next nC							
			    aCheckBox[nPergs] := {AClone(aCheck[1]),AClone(aCheck[2]),AClone(aLinhas),{},AClone(aCheck[3]),AClone(aCheck[4])}
			ElseIf IC9->IC9_TIPEXI == "2" .AND. Len(aLinhas) > 0
				aMRadio := {{},{},{},{}}
				For nC := 1 To Len(aLinhas)
					AADD(aMRadio[1],oRadioCol)			//Objeto
					AADD(aMRadio[2],aHabil[nC])			//Variavel
					AADD(aMRadio[3],StrZero(nC,2))		//Alternativa
					AADD(aMRadio[4],"01")				//Colunas
				Next nC						
			    aRadioCol[nPergs] := {AClone(aMRadio[1]),AClone(aMRadio[2]),AClone(aLinhas),AClone(aColunas),AClone(aMRadio[3]),AClone(aMRadio[4])}
			ElseIf IC9->IC9_TIPEXI == "3" .AND. Len(aLinhas) > 0 .AND. Len(aColunas) > 0    
				aMCombo := {{},{},{},{}}
				For nC := 1 To Len(aLinhas)
					AADD(aMCombo[1],oComboLin)					//Objeto
					AADD(aMCombo[2],If(aHabil[nC]=="1",aLinhas[nC],""))	//Variavel
					AADD(aMCombo[3],StrZero(nC,2))				//Alternativa
					AADD(aMCombo[4],"01")						//Colunas
				Next nC							
		 	    aComboLin[nPergs] := {AClone(aMCombo[1]),AClone(aMCombo[2]),AClone(aLinhas),AClone(aColunas),AClone(aMCombo[3]),AClone(aMCombo[4])}
			EndIf
		EndIf
		
		If IC9->IC9_TIPQST == "3" .OR. !Empty(IC9->IC9_OBSERV)
			aMemo[nPergs]   := {oMemo,cMemo}             
			aLimite[nPergs] := {oLimite,IC9->IC9_LIMRES}
			aLimCom[nPergs] := {oLimite,IC9->IC9_LIMCOM}
		EndIf
		
 		DbSelectArea("IC9")
 		DbSkip()
	End	
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Caso nЦo existe perguntas encerra Dialogo...				 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aPergs) == 0
	Help(" ",1,"ICEA120_03")	//Nao ha questoes para o processo ou questinario.
	Return
EndIf	             	

AADD(aTitulos,STR0021)		//Perguntas/Respostas
AADD(aPaginas,"PERGUNTA")	//Pagina

nFolder := 1                          
nI      := 1
nOption := 1 
nUsado  := 0

DEFINE FONT oFont NAME "Arial" SIZE 10,12 BOLD

DEFINE MSDIALOG oDlgProx TITLE cCadastro FROM 80,80 TO 480,714 PIXEL

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Exibe Dados do Processo                                       Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 16,002 SAY STR0022 OF oDlgProx PIXEL SIZE 45,09 	//Processo
	@ 16,039 MSGET IC4->IC4_PROCES PICT "@!" F3 "IC4" OF oDlgProx PIXEL SIZE 38,09 	WHEN .F.	
	 		
	@ 28,002 SAY STR0023 OF oDlgProx PIXEL SIZE 45,18   //Objetivo
	@ 28,039 GET oMemoOC VAR cMemoOC MEMO SIZE 252,40 PIXEL OF oDlgProx VALID oMemoOC:Refresh() WHEN .F.

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Define botoes para navegacao das perguntas.					 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 186, 238 BUTTON STR0024   SIZE 35,10 FONT oDlgProx:oFont ;  		//"<<Anterior"
						ACTION (nI := ICEA120Ant(nI,aPergs,aCombo,aComboLin,aRadio,aRadioCol,aCheckBox,aMemo,aLimite,oCombo,oComboLin,oRadio,oRadioCol,oCheckBox,oMemo,aCompl));
						OF oDlgProx PIXEL   WHEN (nI != 1)				
						
	@ 186, 278 BUTTON STR0025	SIZE 35,10 FONT oDlgProx:oFont ;
						ACTION (nI := ICEA120Prx(nI,aPergs,aCombo,aComboLin,aRadio,aRadioCol,aCheckBox,aMemo,aLimite,oCombo,oComboLin,oRadio,oRadioCol,oCheckBox,oMemo,aCompl));
						OF oDlgProx PIXEL   WHEN (nI != Len(aPergs))	//"Proxima>>"
	                                        
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Montagem do Folder											 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	oFolder := TFolder():New(72,03,aTitulos,aPaginas,oDlgProx,,,,.T., .T.,310,110,)
  	For nX := 1 to Len(oFolder:aDialogs)
      	DEFINE SBUTTON FROM 5000,5000 TYPE 5 ACTION Allwaystrue() ENABLE OF oFolder:aDialogs[nX]
  	Next nX
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Realiza o Scrool na tela das nao-conformidades				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	oScrollBox         := TScrollBox():New(oFolder:aDialogs[1],.1,.1, 114,309.9,.T.,.T.,.T.)
	oFolder:bSetOption := {|nDlg|nFolder:=nDlg,oDlgProx:CommitControls(),FolderChange(nFolder),oFolder:SetFocus()}                                   

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Exibe descricao da pergunta. [Folder 1].                          Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 05,05 SAY aPergs[nI][1]+". "+aPergs[nI][5] OF oFolder:aDialogs[1];
				PIXEL SIZE 300,18 FONT oFont

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica o Tipo da Pergunta.                                      Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If aPergs[nI][2] == "1" 		//IC9_TIPQST == "1" Unica Escolha 

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica forma de exibiГao da pergunta.                           Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё RadioBox para definir forma de exibicao da pergunta.              Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If aPergs[nI][3] == "1"		//Exibicao Sequencial

				RadioBox(aPergs,nI,aRadio,oRadio,oFolder,aCompl)
		
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Get do Complemento da Resposta.                                   Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
				If aPergs[nI][17] == "1"
					GetCompl(aPergs,nI,aRadio,oRadio,oFolder,aCompl,"1")	
				EndIf
			
		Else 	//Exibicao em Linha
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё ComboBox para definir forma de exibicao da pergunta.              Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			@ 17,005 	COMBOBOX oCombo VAR aCombo[nI][2] ITEMS aCombo[nI][3] SIZE 71, 50 ;
						OF oFolder:aDialogs[1] PIXEL ON CHANGE ComboOk(aCombo,nFolder) WHEN .T.									
		EndIf
				
		If !Empty(aPergs[nI][7])	//Verifica se existe Observacao para a resposta.
			If IC5->IC5_GESTAO == "2" .AND. aPergs[nI][1] == "000001"
                //* Implementar em uma Melhoria Futura
				//@ 186, 06  BUTTON " Riscos >>..." SIZE 50,11	FONT oDlgProx:oFont ACTION (aRiskAnswer := ICEA120LstRisk(aPergs,nI,oFolder));
				//					OF oDlgProx PIXEL   WHEN ( nI == 1)   */
				//					
       	    Else
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Imprime titulo do complemento. 									  Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				@ 42,005	SAY aPergs[nI][7] OF oFolder:aDialogs[1] PIXEL SIZE 80,09 FONT oFont
				@ 50,005	GET oMemo VAR aMemo[nI][2] MEMO SIZE 250,30 PIXEL OF oFolder:aDialogs[1];
						    VALID oMemo:Refresh()

				oMemo:brClicked := {||AllwaysTrue()}	
				oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
		    	@ 85,05 SAY STR0016	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
				@ 81,45 MSGET aLimite[nI][1] VAR aLimite[nI][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
			EndIf	
	   	EndIf

	ElseIf aPergs[nI][2] == "2" //IC9_TIPQST == "2" Multipla Escolha

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica forma de exibiГao da pergunta.                           Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If aPergs[nI][3] == "1"	
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё CheckBox (Exibicao Sequencial).                                   Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			MultiCheckBox(aPergs,nI,aCheckBox,oCheckBox,oFolder)

			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Get do Complemento da Resposta.                                   Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
			GetCompl(aPergs,nI,aCheckBox,oCheckBox,oFolder,aCompl,"2")
		
		ElseIf aPergs[nI][3] == "2" 							
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё RadioBox (Exibicao em Colunas).                                   Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			MultiRadioBox(aPergs,nI,aRadioCol,oRadioCol,oFolder)
		Else 							
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё ComboBox (Exibicao em Linhas).                                    Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			MultiComboBox(aPergs,nI,aComboLin,oComboLin,oFolder)		
		EndIf
		/*/		
		If !Empty(aPergs[nI][7])	//Verifica se existe observacao para a resposta.
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Imprime titulo do complemento. 									  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			@ 42,005	SAY aPergs[nI][7] OF oFolder:aDialogs[1] PIXEL SIZE 30,10 FONT oFont
			@ 50,005	GET oMemo VAR aMemo[nI][2] MEMO SIZE 250,30 PIXEL OF oFolder:aDialogs[1];
					    VALID oMemo:Refresh()

			oMemo:brClicked := {||AllwaysTrue()}	
			oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
		    @ 85,05 SAY STR0016	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
			@ 81,45 MSGET aLimite[nI][1] VAR aLimite[nFolder][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
	   	EndIf
		/*/   					 
	ElseIf aPergs[nI][2] == "3" //IC9_TIPQST == "3" Dissertativa
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Abre caixa para digitacao da pergunta dissertativa.  			  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		@ 17,005	GET oMemo VAR aMemo[nI][2] MEMO SIZE 250,30 PIXEL OF oFolder:aDialogs[1];
				    VALID oMemo:Refresh()

		oMemo:brClicked := {||AllwaysTrue()}	
		oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
		@ 52,05 SAY STR0016	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
		@ 48,45 MSGET aLimite[nI][1] VAR aLimite[nI][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
	EndIf
		
//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ativando a Tela                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
ACTIVATE MSDIALOG oDlgProx ON INIT EnchoiceBar(oDlgProx,{||nOpcA := 1,;
		If(ICEA120ROK(aPergs,aCombo,aComboLin,aRadio,aRadioCol,aCheckBox,aMemo,;
		aLimite,aCompl,nI),oDlgProx:End(),nOpcA:=0)},{||oDlgProx:End()})
	
RestArea(aArea)
Return(aPergs)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁICEC010BarЁ Autor Ё Lucas                 Ё Data Ё 28.11.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё EnchoiceBar especifica para a consulta ICEC010             Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё Nenhum                                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ oDlg: 	Objeto Dialog                                     Ё╠╠
╠╠Ё          Ё bOk:  	Code Block para o Evento Ok                       Ё╠╠
╠╠Ё          Ё bCancel: Code Block para o Evento Cancel                   Ё╠╠
╠╠Ё          Ё nOpc:	nOpc transmitido pela mbrowse                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё SIGAICE/ICEC010                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function ICEC010Bar(oDlg,bOk,bCancel,aTitulos)
Local lIntQDO       := (SuperGetMV("MV_ICEXQDO","2")=="1")
Local aButtons		:= {}
Local aUsButtons	:= {}
Local lvisual       := .T.

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Botao para Visualizacao do Documento anexo ao Ensaio		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lIntQDO
	Aadd(aButtons,{"VERNOTA",{||If(!lVisual,Help(" ",1,"QPNVIEWDOC"),QDOVIEW(,IC4->IC4_DOCTO,QA_UltRvDc(IC4->IC4_DOCTO,dDataBase,.f.,.f.)))},aTitulos[2],aTitulos[3]}) //"Fluxo/Desenho" ### "Fluxo"
Else
	Aadd(aButtons,{"VERNOTA",{||If(!lVisual,Help(" ",1,"QPNVIEWDOC"),aFluxo:=ICEC010QDO())},aTitulos[2],aTitulos[3]}) //"Fluxo/Desenho" ### "F
EndIf 
Aadd(aButtons,{"PESQUISA",{||If(!lVisual,Help(" ",1,"ICEVIEWPQ"),ICEC010PQ())},aTitulos[16],aTitulos[16]}) //"Pesquisa" ### "Pesquisa"
Aadd(aButtons,{"EDITABLE",{||If(!lVisual,Help(" ",1,"ICEVIEWOC"),ICEC010COS())},aTitulos[4],aTitulos[17]})//"COSO Componentes" ### "Perguntas"
Aadd(aButtons,{"SALARIOS",{||If(!lVisual,Help(" ",1,"ICEVIEWRA"),ICEC010RA())},aTitulos[5],aTitulos[6]}) //"Afirmacao dos Riscos" ### "Riscos"
             
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Avalia botoes do usuario                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ExistBlock( "IC010BUT" ) 
	If ValType( aUsButtons := ExecBlock( "IC010BUT", .F., .F. ) ) == "A"
		AEval( aUsButtons, { |x| AAdd( aButtons, x ) } )
	EndIf 	               
EndIf 	
Return( EnchoiceBar(oDlg,bOk,bCancel,,aButtons) )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁICEC010AntЁ Autor ЁLucas					Ё Data Ё 21/09/04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Validar e finalizar Dialogo das Respostas.                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё ICEC010ANT()                                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                            Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё ICEC010/SIGAICE                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function ICEC010Ant(nFolder,aPergs,aCombo,aComboLin,aRadio,aRadioCol,;
	aCheckBox,aMemo,aLimite,oCombo,oComboLin,oRadio,oRadioCol,oCheckBox,oMemo,aCompl)
	
Local nC := 1
Local nLin := 10

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualizar Array aPergs com as repostas						 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If aPergs[nFolder][2] == "1"
	If aPergs[nFolder][3] == "1"		//RadioBox
		aPergs[nFolder][12] := { aRadio[nFolder][2],2 }
		aPergs[nFolder][Len(aPergs[nFolder])]:= .T. //Atualizar Flag com questao respondida
	Else
		nPosCBox := Ascan(aCombo[nFolder][3],aCombo[nFolder][2])
		aPergs[nFolder][12] := { StrZero(nPosCBox,2) }
		aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
	EndIf
ElseIf aPergs[nFolder][2] == "2"
	If aPergs[nFolder][3] == "1"		//MCheckBox
		aPergs[nFolder][12] := {}
		For nC := 1 To Len(aCheckBox[nFolder][5])
			If !Empty(aCheckBox[nFolder][5][nC])
				AADD(aPergs[nFolder][12],aCheckBox[nFolder][5][nC])
				aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
			EndIf	
		Next nC
	ElseIf 	aPergs[nFolder][3] == "2"	//MRadioBox
		aPergs[nFolder][12] := {}
		For nC := 1 To Len(aRadioCol[nFolder][5])
			AADD(aPergs[nFolder][12],aRadioCol[nFolder][5][nC])
			aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
		Next nC
		aPergs[nFolder][13] := {}
		For nC := 1 To Len(aRadioCol[nFolder][6])
			AADD(aPergs[nFolder][13],aRadioCol[nFolder][6][nC])
			aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
		Next nC
	Else       							//MComboBox
		aPergs[nFolder][12] := {}
		For nC := 1 To Len(aComboLin[nFolder][5])
			AADD(aPergs[nFolder][12],aComboLin[nFolder][5][nC])
			aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
		Next nC
		aPergs[nFolder][13] := {}
		For nC := 1 To Len(aComboLin[nFolder][6])
			AADD(aPergs[nFolder][13],aComboLin[nFolder][6][nC])
		Next nC
	EndIf
ElseIf aPergs[nFolder][2] == "3"
	aPergs[nFolder][16] := aMemo[nFolder][2]   			
	aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
EndIf
If !Empty(aCompl[nFolder][2])
	aPergs[nFolder][14] := aCompl[nFolder][2]
EndIf
If !Empty(aMemo[nFolder][2])
	aPergs[nFolder][16] := aMemo[nFolder][2]
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Subtrai o valor das perguntas...							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nFolder--

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Realiza o Scrool na tela das nao-conformidades				 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oScrollBox := TScrollBox():New(oFolder:aDialogs[1],.1,.1, 114,309.9,.T.,.T.,.T.)
oFolder:bSetOption := {|nDlg|nFolder:=nDlg,oDlgProx:CommitControls(),FolderChange(nFolder),oFolder:SetFocus()}                                   

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe descricao da pergunta. [Folder 1].                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 05,05 SAY aPergs[nFolder][1]+". "+aPergs[nFolder][5] OF oFolder:aDialogs[1];
					PIXEL SIZE 300,18 FONT oFont

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica o Tipo da Pergunta.                                      Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If aPergs[nFolder][2] == "1" 		//IC9_TIPQST == "1" Unica Escolha 

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica forma de exibiГao da pergunta.                           Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If aPergs[nFolder][3] == "1"		//Exibicao Sequencial
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё RadioBox para definir forma de exibicao da pergunta.              Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nQtdClick := 0
		RadioBox(aPergs,nFolder,aRadio,oRadio,oFolder,aCompl)

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Get do Complemento da Resposta.                                   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
		If aPergs[nFolder][17] == "1"
			GetCompl(aPergs,nFolder,aRadio,oRadio,oFolder,aCompl,"1")	
		EndIf
					
	Else 	//Exibicao em Linha
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё ComboBox para definir forma de exibicao da pergunta.              Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		@ 17,005 	COMBOBOX oCombo VAR aCombo[nFolder][2] ITEMS aCombo[nFolder][3] SIZE 71, 50 ;
					OF oFolder:aDialogs[1] PIXEL ON CHANGE ComboOk(aCombo,nFolder) WHEN .T.									
	EndIf
				
	If !Empty(aPergs[nFolder][7])	//Verifica se existe observacao para resposta.

		If !Empty(aPergs[nFolder][7])	//Verifica se existe Observacao para a resposta.
			If IC5->IC5_GESTAO == "2" .AND. aPergs[nFolder][1] == "000001"
				/*	@ 186, 06  BUTTON " Riscos >>..." SIZE 50,11	FONT oDlgProx:oFont ACTION (aRiskAnswer := ICEA120LstRisk(aPergs,nFolder,oFolder));
									OF oDlgProx PIXEL   WHEN ( nFolder == 1)   */
       	    Else
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Imprime titulo do complemento. 									  Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				@ 42,005	SAY aPergs[nFolder][7] OF oFolder:aDialogs[1] PIXEL SIZE 80,09 FONT oFont
				@ 50,005	GET oMemo VAR aMemo[nFolder][2] MEMO SIZE 250,30 PIXEL OF oFolder:aDialogs[1];
						    VALID oMemo:Refresh()

				oMemo:brClicked := {||AllwaysTrue()}	
				oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
		    	@ 85,05 SAY STR0019	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
				@ 81,45 MSGET aLimite[nFolder][1] VAR aLimite[nFolder][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
			EndIf	
	   	EndIf
   	EndIf

ElseIf aPergs[nFolder][2] == "2" //IC9_TIPQST == "2" Multipla Escolha
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica forma de exibiГao da pergunta.                           Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If aPergs[nFolder][3] == "1"	
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё CheckBox (Exibicao Sequencial).                                   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		MultiCheckBox(aPergs,nFolder,aCheckBox,oCheckBox,oFolder)		

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Get do Complemento da Resposta.                                   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
		GetCompl(aPergs,nFolder,aCheckBox,oCheckBox,oFolder,aCompl,"2")

	ElseIf aPergs[nFolder][3] == "2" 							
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё RadioBox (Exibicao em Colunas).                                   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		MultiRadioBox(aPergs,nFolder,aRadioCol,oRadioCol,oFolder)
	Else 							
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё ComboBox (Exibicao em Linhas).                                    Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		MultiComboBox(aPergs,nFolder,aComboLin,oComboLin,oFolder)		
	EndIf
	/*/		
	If !Empty(aPergs[nFolder][7])	//Verifica se existe observacao resposta.
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Imprime titulo do complemento. 									  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		@ 42,005	SAY aPergs[nFolder][7] OF oFolder:aDialogs[1] PIXEL SIZE 30,10 FONT oFont
		@ 50,005	GET oMemo VAR aMemo[nFolder][2] MEMO SIZE 250,30 PIXEL OF oFolder:aDialogs[1];
				    VALID oMemo:Refresh()

		oMemo:brClicked := {||AllwaysTrue()}	
		oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
	    @ 85,05 SAY STR0019	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
		@ 81,45 MSGET aLimite[nFolder][1] VAR aLimite[nFolder][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
   	EndIf
	/*/   					 
ElseIf aPergs[nFolder][2] == "3" //IC9_TIPQST == "3" Dissertativa
		
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Abre caixa para digitacao da pergunta dissertativa.  			  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 17,005	GET oMemo VAR aMemo[nFolder][2] MEMO SIZE 250,30 PIXEL OF oFolder:aDialogs[1];
			    VALID oMemo:Refresh()

	oMemo:brClicked := {||AllwaysTrue()}	
	oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
	@ 52,05 SAY STR0019	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
	@ 48,45 MSGET aLimite[nFolder][1] VAR aLimite[nFolder][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
EndIf
Return( nFolder )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁICEC010PRXЁ Autor ЁLucas					Ё Data Ё 21/09/04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Validar e finalizar Dialogo das Respostas.                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё ICEC010Prx()                                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                            Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё ICEC010/SIGAICE                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function ICEC010Prx(nFolder,aPergs,aCombo,aComboLin,aRadio,aRadioCol,;
	aCheckBox,aMemo,aLimite,oCombo,oComboLin,oRadio,oRadioCol,oCheckBox,oMemo,aCompl)
	 
Local nC := 1
Local nLin := 10
Local nPosCBox := 0

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualizar Array aPergs com as repostas						 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If aPergs[nFolder][2] == "1"
	If aPergs[nFolder][3] == "1"		//RadioBox
		//aPergs[nFolder][12] := { StrZero(aRadio[nFolder][2],2) }
		aPergs[nFolder][12] := { aRadio[nFolder][2] }
		aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
	Else
		nPosCBox := Ascan(aCombo[nFolder][3],aCombo[nFolder][2])
		aPergs[nFolder][12] := { StrZero(nPosCBox,2) }
		aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
	EndIf
ElseIf aPergs[nFolder][2] == "2"
	If aPergs[nFolder][3] == "1"		//MCheckBox
		aPergs[nFolder][12] := {}
		For nC := 1 To Len(aCheckBox[nFolder][5])
			If !Empty(aCheckBox[nFolder][5][nC])
				AADD(aPergs[nFolder][12],aCheckBox[nFolder][5][nC])
				aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
			EndIf	
		Next nC
	ElseIf 	aPergs[nFolder][3] == "2"	//MRadioBox
		aPergs[nFolder][12] := {}
		For nC := 1 To Len(aRadioCol[nFolder][5])
			AADD(aPergs[nFolder][12],aRadioCol[nFolder][5][nC])
			aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
		Next nC
		aPergs[nFolder][13] := {}
		For nC := 1 To Len(aRadioCol[nFolder][6])
			AADD(aPergs[nFolder][13],aRadioCol[nFolder][6][nC])
			aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
		Next nC
	Else       							//MComboBox
		aPergs[nFolder][12] := {}
		For nC := 1 To Len(aComboLin[nFolder][5])
			AADD(aPergs[nFolder][12],aComboLin[nFolder][5][nC])
			aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
		Next nC
		aPergs[nFolder][13] := {}
		For nC := 1 To Len(aComboLin[nFolder][6])
			AADD(aPergs[nFolder][13],aComboLin[nFolder][6][nC])
		Next nC
	EndIf
ElseIf aPergs[nFolder][2] == "3"
	aPergs[nFolder][16] := aMemo[nFolder][2]   			
	aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
EndIf
If !Empty(aCompl[nFolder][2])
	aPergs[nFolder][14] := aCompl[nFolder][2]
EndIf
If !Empty(aMemo[nFolder][2])
	aPergs[nFolder][16] := aMemo[nFolder][2]
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Incrementa o valor das perguntas...							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nFolder++

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Realiza o Scrool na tela das nao-conformidades				 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oScrollBox := TScrollBox():New(oFolder:aDialogs[1],.1,.1, 114,309.9,.T.,.T.,.T.)
oFolder:bSetOption := {|nDlg|nFolder:=nDlg,oDlgProx:CommitControls(),FolderChange(nFolder),oFolder:SetFocus()}                                   

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe descricao da pergunta. [Folder 1].                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 05,05 SAY aPergs[nFolder][1]+". "+aPergs[nFolder][5] OF oFolder:aDialogs[1];
			PIXEL SIZE 300,18 FONT oFont

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica o Tipo da Pergunta.                                      Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If aPergs[nFolder][2] == "1" 		//IC9_TIPQST == "1" Unica Escolha 
				
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica forma de exibiГao da pergunta.                           Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If aPergs[nFolder][3] == "1"		//Exibicao Sequencial
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё RadioBox para definir forma de exibicao da pergunta.              Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		RadioBox(aPergs,nFolder,aRadio,oRadio,oFolder,aCompl)

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Get do Complemento da Resposta.                                   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
		If aPergs[nFolder][17] == "1"
			GetCompl(aPergs,nFolder,aRadio,oRadio,oFolder,aCompl,"1")	
		EndIf
							
	Else 	//Exibicao em Linha
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё ComboBox para definir forma de exibicao da pergunta.              Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		@ 17,005 	COMBOBOX oCombo VAR aCombo[nFolder][2] ITEMS aCombo[nFolder][3] SIZE 71, 50 ;
					OF oFolder:aDialogs[1] PIXEL ON CHANGE ComboOk(aCombo,nFolder) WHEN .T.									
	EndIf
				
	If !Empty(aPergs[nFolder][7])	//Verifica se existe observacao  justicando resposta.
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Imprime titulo do complemento. 									  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		@ 42,005	SAY aPergs[nFolder][7] OF oFolder:aDialogs[1] PIXEL SIZE 80,09 FONT oFont 
		@ 50,005	GET oMemo VAR aMemo[nFolder][2] MEMO SIZE 250,30 PIXEL OF oFolder:aDialogs[1];
				    VALID oMemo:Refresh()

		oMemo:brClicked := {||AllwaysTrue()}	
		oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
	    @ 85,05 SAY STR0019	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
		@ 81,45 MSGET aLimite[nFolder][1] VAR aLimite[nFolder][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
   	EndIf

ElseIf aPergs[nFolder][2] == "2" //IC9_TIPQST == "2" Multipla Escolha
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica forma de exibiГao da pergunta.                           Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If aPergs[nFolder][3] == "1"	
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё CheckBox (Exibicao Sequencial).                                   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		MultiCheckBox(aPergs,nFolder,aCheckBox,oCheckBox,oFolder)		

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Get do Complemento da Resposta.                                   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
		GetCompl(aPergs,nFolder,aCheckBox,oCheckBox,oFolder,aCompl,"2")

	ElseIf aPergs[nFolder][3] == "2" 							
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё RadioBox (Exibicao em Colunas).                                   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		MultiRadioBox(aPergs,nFolder,aRadioCol,oRadioCol,oFolder)
	Else 							
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё ComboBox (Exibicao em Linhas).                                    Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		MultiComboBox(aPergs,nFolder,aComboLin,oComboLin,oFolder)		
	EndIf
	/*/		
	If !Empty(aPergs[nFolder][7])	//Verifica se existe observacao  justicando resposta.
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Imprime titulo do complemento. 									  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		@ 42,005	SAY aPergs[nFolder][7] OF oFolder:aDialogs[1] PIXEL SIZE 30,10 FONT oFont
		@ 50,005	GET oMemo VAR aMemo[nFolder][2] MEMO SIZE 250,30 PIXEL OF oFolder:aDialogs[1];
				    VALID oMemo:Refresh()

		oMemo:brClicked := {||AllwaysTrue()}	
		oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
	    @ 85,05 SAY STR0019	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
		@ 81,45 MSGET aLimite[nFolder][1] VAR aLimite[nFolder][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
   	EndIf
	/*/   					 
ElseIf aPergs[nFolder][2] == "3" //IC9_TIPQST == "3" Dissertativa	
		
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Abre caixa para digitacao da pergunta dissertativa.  			  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 17,005	GET oMemo VAR aMemo[nFolder][2] MEMO SIZE 250,30 PIXEL OF oFolder:aDialogs[1];
			    VALID oMemo:Refresh()

	oMemo:brClicked := {||AllwaysTrue()}	
	oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
	@ 52,05 SAY STR0019	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
	@ 48,45 MSGET aLimite[nFolder][1] VAR aLimite[nFolder][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
EndIf
Return( nFolder )

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁICEC010RA  ЁAutor  Ё Lucas                Ё Data Ё 14/09/04 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Programa para consulta de Afirmacao do Riscos-COSO         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё ICEC010RA()                                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ 													          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё ICEC010/SIGAICE                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function ICEC010RA()
Local aArea := GetArea()
Local lAvalRisk := .F.
Local bCampo   := {|nCPO|Field(nCPO)} 
Local oDlgRA
Local nCnt := 0
Local nUsado := 0
Local lOk := .T.

IC6->(DbSetOrder(3))
IC6->(DbSeek(xFilial("IC6")+IC4->IC4_CODQT))

ICH->(DbSetOrder(2))
If ICH->(DbSeek(xFilial("ICH")+IC6->IC6_CODPQ+IC6->IC6_CODQT+IC4->IC4_PROCES))
   lAvalRisk := .T.
EndIf

PRIVATE aHeader := {}
PRIVATE aCols :=  {} 

DbSelectArea("SX3")
DbSetOrder(2)
DbSeek("ICI_ITEM")
AADD(aHeader,{TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"ICEASW001()", X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT})
SX3->(DbSeek("ICP_RISCO"))
AADD(aHeader,{TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"ICEASW002()", X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT})
SX3->(DbSeek("ICP_DESCRI"))
AADD(aHeader,{TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"ICEASW003()", X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT})

If !lAvalRisk
	DbSelectArea("ICP")
	DbSetOrder(1)
	If DbSeek(xFilial("ICP")+IC6->IC6_CODPQ+IC6->IC6_CODQT+IC4->IC4_PROCES+"000001"+QAA->QAA_MAT)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica quantas membros ha no Comite.               Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aCols := {}
		nSavRegICP := Recno()
		nCnt := 0
		While !Eof() .And. ICP_FILIAL == xFilial("ICP") .AND. ICP_CODPQ == IC6->IC6_CODPQ .AND.;
			ICP_CODQT == IC6->IC6_CODQT .AND. ICP_PROCES == IC4->IC4_PROCES .AND.;
			ICP_CODQST == "000001" .AND. ICP_MAT == QAA->QAA_MAT
			nCnt++
		    AADD(aCols,{StrZerO(nCnt,2),ICP_RISCO,ICP_DESCRI,.F.})
			DbSelectArea("ICP")
			DbSkip()
		End
   		If nCnt == 0
			Help(" ",1,"NOREC")                                
			Return (.T.)
		Endif
    EndIf
Else
	ICH->(DbSetOrder(2))
	ICH->(DbSeek(xFilial("ICH")+IC6->IC6_CODPQ+IC6->IC6_CODQT+IC4->IC4_PROCES))

	DbSelectArea("ICI")
	DbSetOrder(2)
	If DbSeek(xFilial("ICI")+ICH->ICH_CODPQ+ICH->ICH_CODQT+ICH->ICH_PROCES+ICH->ICH_EVENTO)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica quantas membros ha no Comite.               Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aCols := {}
		nCnt := 0
		While !Eof() .And. ICI_FILIAL == xFilial("ICI") .AND. ICI_CODPQ == ICH->ICH_CODPQ .AND.;
			ICI_CODQT == ICH->ICH_CODQT .AND. ICI_PROCES == ICH->ICH_PROCES
			nCnt++
		    AADD(aCols,{"","","",.F.})
			nCnt++
		    AADD(aCols,{ICI_ITEM,ICI_RISCO,ICI_DESC,.F.})
			DbSelectArea("ICI")
			DbSkip()
		End   
		If nCnt == 0
			Help(" ",1,"NOREC")                                
			Return (.T.)
		Endif
    EndIf
EndIf

DEFINE MSDIALOG oDlgRA TITLE OemToAnsi(STR0008) FROM 80,80 TO 300,714 PIXEL

	DEFINE SBUTTON FROM 080, 250 TYPE 1 ACTION ( nOpcA := 1, oDlgRA:End()) ENABLE OF oDlgRA PIXEL

	oGetd := 	MSGetDados():New(15,05,75,305,2,"ASWLinOk","ASWTudOk","+ICI_ITEM",,,,,,,,,,oDlgRA) 
	oGetd:ForceRefresh() 

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ativando a Tela                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
ACTIVATE MSDIALOG oDlgRA ON INIT EnchoiceBar(oDlgRA,{||If(lOk,oDlgRA:End(),oDlgRA:End())},{||oDlgRA:End()})
		
RestArea(aArea)
Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁAjustaSX1 Ё Autor Ё Lucas                 Ё Data Ё 22/11/04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Ajustar arquivo de perguntas para o programa ICER080.      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё Static Function AjustaSX1()                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё ICER070                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function AjustaSX1()

PutSx1( "ICC010", "01","Apresenta o Idioma ?","Presenta en Idioma ?","Show Language ?","mv_ch1",;
		"N",1,0,1,"C","","","","","mv_par07","Local","Local","Local","","Ingles","Ingles","English",;
		"","","","","","","","","",;
   				 	{ 	"Informe a opcao de idioma que deseja o relatorio" },;		 	
					{ 	"Informe la opcion del idioma que desea impimir el infome" },;
					{ 	"Imput the language choice if could wish printer report" })		    
Return

Function ICEC010Ok()
Return(.T.)
