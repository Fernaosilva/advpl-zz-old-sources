#INCLUDE "Acaa490A.ch" 
#INCLUDE "Protheus.ch"
#INCLUDE "APWEBEX.CH"
#INCLUDE "ACADEF.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA490A  บAutor  ณFernando Amorim     บ Data ณ  25/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Aloca็ใo de Subturma                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ Acaa490A()                                                 บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบUso       ณGE                               				 			  บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบProgramador ณ Data   ณ BOPS ณ  Motivo da Alteracao                     บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบ			   ณ		ณ	   ณ										  บฑฑ
ฑฑศออออออออออออฯออออออออฯออออออฯออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  
Function Acaa490a() 

Local aCores 	:= {{ "JBK_ATIVO == '1'", "BR_VERDE"	},; 	// Grade ativa 
					{ "JBK_ATIVO == '2'", "BR_VERMELHO" }} 		// Grade inativa

Private aRotina := MenuDef()

mBrowse(6,1,22,75,"JBK",,,,,,aCores)
					
Return()
  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA490aManutบAutor  ณFernando Amorim     บ Data ณ  26/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta a tela de aloca็ใo de alunos na subturma		      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณSintaxe   ณ A490aManut(ExpC1,ExpC2,ExpC3)     						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 : Alias				                              บฑฑ
ฑฑบ          ณ ExpN1 : Recno		                          			  บฑฑ
ฑฑบ          ณ ExpN2 : Opcao		                          			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNil									                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA490A                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A490aManut(cAlias, nReg, nOpc)

Local oDlg                               		// o Objeto Tela
Local oSay                                		// Descri็ใo do Combo
Local cCodCur		:= ""                      	// Curso Vigente
Local cPerlet		:= ""                      	// Periodo Letivo
Local cHabili		:= ""                      	// Habilita็ใo
Local cTurma		:= ""                      	// Turma
Local aSize       	:= MsAdvSize( .T. )       	// Tamanho do Campo
Local aCpoBrw   	:= {}                      	// Os campos que serใo apresentados no Mark
Local aObjects    	:= {}                     	// Array com as medidas do objeto
Local aInfo       	:= {}                     	// Array com os tamanhos do campo
Local aPosGetD    	:= {}                     	// Posi็oes dos campos
Local aSubTurmas 	:= {}                 		// Array com as Subturmas existentes
Local asub		 	:= {}                  		// Array com os dados do ComboBox
Local nY		 	:= 0                   		// Variavel auxiliar do For
Local lRet		 	:= .T.                		// Retorno da fun็ใo
Local cArqTRB   	:= ""                      	// Tabela temporaria
Local cInd1TRB  	:= ""                      	// Indice da tabela Temporaria
Local cItem 	    := ""						// recebe o valor da combo
Local lCposSubTurma	:= JBL->( FieldPos( 'JBL_SUBTUR' ) ) > 0 .And.;		//Verifica se o conceito de sub-turma esta sendo utilizado.
                       JBE->( FieldPos( 'JBE_SUBTUR' ) ) > 0 .And.;
                       JC7->( FieldPos( 'JC7_SUBTUR' ) ) > 0                      
Local cMsg			:= ""
Local lSubTurma		:= .F.
Local cTipoGrd		:= "" 
Local oQtdSel
Local oTotAlunos
Local cDescCur		:= ""
Local cDescHab		:= ""
Local cTitCodCur	:= ""
Local cTitPerLet	:= ""
Local cTitHabil		:= ""
Local cTitTurma		:= ""
Local cTitSubTur	:= ""

Private oMarkDis   								// Objeto MarkBrowse
Private oCombo                            		// Objeto combo
Private oBtn									// Objeto Botใo
Private cMarca    	:= GetMark()         		// informa se estแ marcado ou nใo no Mark
Private cSubTur     := ""
Private nTotalunos  := 0
Private nAlunosSel  := 0
Private lAc490Grv	:= .F.						// Indica que a fun็ใo foi ou nใo chamada da grava็ใo  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Caso a base de dados nใo possua os campos necessแrios, serแ mostrado uma  ณ
//ณ mensagem informativa para o usuแrio.								 	  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !lCposSubTurma
	cMsg := "Para utilizar a rotina de 'Aloca็ใo de sub-turma', serแ necessแrio efetuar uma atualiza็ใo na base de dados."+Chr(13)+Chr(10)
	cMsg += "Por favor, entre em contato com o Suporte TOTVS-Educacional para orienta็ใo sobre essa atualiza็ใo."
	MsgStop(cMsg)
	Return	
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica o tipo de grade e se o curso/perํodo possui sub-turma.			  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cTipoGrd := If(JAF->(FieldPos("JAF_TIPGRD")) == 0,"1",Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+JBK->JBK_CODCUR,"JAH_CURSO")+JAH->JAH_VERSAO,"JAF_TIPGRD") ) //Retorna o tipo de Grade

If cTipoGrd == "1"	//Semanal
	dbSelectArea("JBL")
	dbSetOrder(1)
	JBL->(dbSeek(xFilial("JBL")+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA))
	While JBL->(!Eof()) .And. JBL->JBL_FILIAL == xFilial("JBL")  .And.;
							  JBL->JBL_CODCUR == JBK->JBK_CODCUR .And.;
							  JBL->JBL_PERLET == JBK->JBK_PERLET .And.;
							  JBL->JBL_HABILI == JBK->JBK_HABILI .And.;
							  JBL->JBL_TURMA  == JBK->JBK_TURMA	
		If !Empty(JBL->JBL_SUBTUR)
			lSubTurma := .T.
			Exit
		EndIf
	    JBL->(dbSkip())
	EndDo
ElseIf cTipoGrd == "2"	//Diaria
	dbSelectArea("JD2")
	dbSetOrder(1)
	JD2->(dbSeek(xFilial("JD2")+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA))
	While JD2->(!Eof()) .And. JD2->JD2_FILIAL == xFilial("JD2")  .And.;
							  JD2->JD2_CODCUR == JBK->JBK_CODCUR .And.;
							  JD2->JD2_PERLET == JBK->JBK_PERLET .And.;
							  JD2->JD2_HABILI == JBK->JBK_HABILI .And.;
							  JD2->JD2_TURMA  == JBK->JBK_TURMA	
		If !Empty(JD2->JD2_SUBTUR)
			lSubTurma := .T.
			Exit
		EndIf
	    JD2->(dbSkip())
	EndDo
EndIf
//Se nใo encontrar nenhuma sub-turma no curso/perํodo.
If !lSubTurma
	MsgAlert(STR0019)  	//"O Curso/Perํodo selecionado nใo possui sub-turmas."
	Return
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlimenta as variaveis de memoria da enchoice                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RegToMemory("JBK")		       

JBK->(DbGoTo(nReg))   
cCodCur := JBK->JBK_CODCUR 
cPerlet := JBK->JBK_PERLET
cHabili := JBK->JBK_HABILI
cTurma 	:= JBK->JBK_TURMA 

cDescCur := Posicione("JAH",1,xFilial("JAH")+JBK->JBK_CODCUR,"JAH_DESC")
cDescHab := Posicione("JDK",1,xFilial("JDK")+JBK->JBK_HABILI,"JDK_DESC")

cTitCodCur := Posicione("SX3",2,"JBK_CODCUR","X3Titulo()")
cTitPerLet := Posicione("SX3",2,"JBK_PERLET","X3Titulo()")
cTitHabil  := Posicione("SX3",2,"JBK_HABILI","X3Titulo()")
cTitTurma  := Posicione("SX3",2,"JBK_TURMA" ,"X3Titulo()")
cTitSubTur := Posicione("SX3",2,"JBL_SUBTUR","X3Titulo()")

If !Empty(cCodCur)   
	//Listagem de Alunos 
	A490ArqTrb()
    lRet := Ac490Aal(cCodCur,cPerlet,cHabili,cTurma,cMarca,oMarkDis)  
    				  
	If lRet
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณTela/Campos	 ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DEFINE MSDIALOG oDlg TITLE STR0013 FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL  // "Alunos Para Aloca็๕a de Subturmas"

			@ 015, 003 TO 065, 503 OF oDlg PIXEL
	
			@ 023, 010 SAY 	 cTitCodCur	 		SIZE 020, 010 OF oDlg PIXEL
			@ 023, 215 SAY 	 cTitPerLet	 		SIZE 050, 010 OF oDlg PIXEL
			@ 038, 010 SAY 	 cTitHabil	 		SIZE 050, 010 OF oDlg PIXEL
			@ 038, 215 SAY 	 cTitTurma	 		SIZE 050, 010 OF oDlg PIXEL
	
			@ 020, 040 MSGET cCodCur	 		SIZE 035, 010 OF oDlg PIXEL WHEN .F.	//Curso Vigente
			@ 020, 080 MSGET AllTrim(cDescCur) 	SIZE 130, 010 OF oDlg PIXEL WHEN .F.	//Descri็ใo Curso Vigente
			@ 020, 245 MSGET cPerlet		 	SIZE 010, 010 OF oDlg PIXEL WHEN .F.	//Periodo Letivo
			@ 035, 040 MSGET cHabili	 		SIZE 035, 010 OF oDlg PIXEL WHEN .F.	//Habilita็ใo
			@ 035, 080 MSGET AllTrim(cDescHab) 	SIZE 130, 010 OF oDlg PIXEL WHEN .F.	//Descri็ใo Habilita็ใo
			@ 035, 245 MSGET cTurma			 	SIZE 010, 010 OF oDlg PIXEL WHEN .F.	//Turma

			aCpoBrw := {{"TRB_OK"   ,," "    ," " },;
						{"TRB_NUMRA",,STR0003,"@!"},; 	//"RA"
						{"TRB_NOME" ,,STR0011,"@!"}} 	// Aluno			

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMarkBrowse	 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oMarkDis := MsSelect():New("TRB","TRB_OK",,aCpoBrw,,@cMarca,{70,3,250,503})	
			oMarkDis:bAval               := {|| AC490AMRD(cMarca,@oMarkDis,oQtdSel)}
			oMarkDis:oBrowse:lhasMark    := .T.
			oMarkDis:oBrowse:lCanAllmark := .T.
			oMarkDis:oBrowse:bAllMark 	 := {|| AC490ADesmarca(cMarca,@oMarkDis,oQtdSel)}

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณDados do Comboณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			aC490ASTur(cCodCur, cPerlet, cHabili, cTurma, @aSubTurmas) 
			For nY :=1 to Len(aSubTurmas)
				aAdd(aSub,aSubturmas[nY][2]) 
			Next
				
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Monta o combo para escolha da subturma			            ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oSay := TSay():Create(oDlg)
			oSay:cName := "oSay"
			oSay:cCaption := cTitSubTur		//"Sub-Turma" 
			oSay:nLeft := 20
			oSay:nTop := 105
			oSay:nWidth := 160
			oSay:nHeight := 17
			oSay:lShowHint := .F.
			oSay:lReadOnly := .F.
			oSay:Align := 0
			oSay:lVisibleControl := .T.
			oSay:lWordWrap := .F.
			oSay:lTransparent := .F.
		
			oCombo := TComboBox():Create(oDlg)
			oCombo:cName := "oCombo"
			oCombo:cCaption := cTitSubTur	//"Sub-Turma"
			oCombo:nLeft := 80
			oCombo:nTop := 100
			oCombo:nWidth := 150
			oCombo:nHeight := 21
			oCombo:lShowHint := .F.
			oCombo:lReadOnly := .F.
			oCombo:Align := 0   
			oCombo:cVariable := "cItem"
			oCombo:bSetGet := {|u| If(PCount()>0,cItem:=u,cItem) }
			oCombo:lVisibleControl := .T.
			oCombo:aItems := aSub 
			oCombo:nAt := 0

			@ 255,025 SAY STR0021 SIZE 40, 7 OF oDlg PIXEL		//"Selecionados:"
			@ 255,080 SAY oQtdSel VAR nAlunosSel  SIZE 40, 7 OF oDlg PIXEL

			@ 265,025 SAY STR0022 SIZE 40, 7 OF oDlg PIXEL		//"Total de alunos:"
			@ 265,080 SAY oTotAlunos VAR nTotAlunos   SIZE 40, 7 OF oDlg PIXEL
				
		  	oBtn := TButton():New(260,450,STR0014,oDlg,{||AC490AGrv(cCodCur,cPerlet,cHabili,cTurma,cMarca,oMarkDis,nOpc,cItem,oQtdSel,oTotAlunos)},45,13,,,,.T.,,,,,,)	//"Processa"
		
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| nOpca := 1, If(AC490AVlal(cCodCur,cPerlet,cHabili,cTurma,cMarca,oMarkDis), oDlg:End(), nOpca := 0)}, {|| oDlg:End()})
			
	Endif
	TRB->(DbCloseArea())
	FErase(cArqTRB + GetDBExtension())
	FErase(cInd1TRB + OrdBagExt())	
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC490AAl  บAutor  ณFernando Amorim     บ Data ณ  26/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se alunos para aloca็ใo no curso escolhido        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณSintaxe   ณ AC490Aal(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpO1,ExpL1)        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 : Curso Vigente		                              บฑฑ
ฑฑบ          ณ ExpC2 : Periodo Letivo                          			  บฑฑ
ฑฑบ          ณ ExpC3 : habilita็ใo                          			  บฑฑ
ฑฑบ          ณ ExpC4 : Turma		                          			  บฑฑ
ฑฑบ          ณ ExpC5 : Traz o valor do Mark                    			  บฑฑ
ฑฑบ          ณ ExpO1 : Objeto Mark                          			  บฑฑ
ฑฑบ          ณ ExpL1 : informa se a fun็ใo foi chamada da grava็ใo 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณlRet									                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA490A                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac490Aal(cCodCur,cPerlet,cHabili,cTurma,cMarca,oMarkDis,oQtdSel,oTotAlunos)

Local cQuery  := ""     			// Query de sele็ใo de dados
Local cAlias1 := GetNextAlias()    // Alias da Query
Local lRet	  := .T.               // Retorno da fun็ใo
											
cQuery := "SELECT JBE_NUMRA, JA2_NOME FROM " + RetSqlName("JBE")+ " JBE JOIN " + RetSqlName("JA2") + " JA2 ON "
		cQuery += " JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND" 
		cQuery += " JA2.JA2_FILIAL = '" + xFilial("JA2") + "' AND" 		
		cQuery += " JBE.JBE_NUMRA = JA2.JA2_NUMRA AND"				
		cQuery += " JBE.JBE_CODCUR = '" + cCodCur + "' AND"
		cQuery += " JBE.JBE_PERLET = '" + cPerlet + "' AND"   
		cQuery += " JBE.JBE_HABILI = '" + cHabili + "' AND" 
		cQuery += " JBE.JBE_ATIVO = '1' AND" 
		cQuery += " JBE.JBE_SITUAC = '2' AND"
		cQuery += " JBE.JBE_TURMA = '" + cTurma + "' AND "
		cQuery += " JBE.JBE_SUBTUR = '" + Space(TamSx3("JBE_SUBTUR")[1])+ "' AND"
	    cQuery += " JBE.D_E_L_E_T_ = ' ' AND"  
	    cQuery += " JA2.D_E_L_E_T_ = ' '" 
	    cQuery += " ORDER BY JA2.JA2_NOME"
		cQuery := ChangeQuery( cQuery )
		
		DbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias1, .F., .F. )   

(cAlias1)->( DbGoTop() )

If (cAlias1)->(Eof() )
	If lAc490Grv
		nAlunosSel := 0
		nTotalunos := 0
		oBtn:bWhen := {||.F.}
		oBtn:Refresh()
		oMarkDis:oBrowse:bWhen := {||.F.}
		oMarkDis:oBrowse:Refresh()
		oQtdSel:Refresh()
		oTotAlunos:Refresh()
		lRet := .F. 
	ElseIf !lAc490Grv
		MsgAlert( STR0016 )      //" Nใo hแ alunos para serem alocados em subturmas "
		lRet := .F. 
	EndIf
Else
	nAlunosSel := 0
	nTotAlunos := 0
	While (cAlias1)->( !Eof() )	   	   	    
		RecLock( "TRB", .T. )		
		TRB->TRB_OK := ""
		TRB->TRB_NUMRA	:= (cAlias1)->JBE_NUMRA 
		TRB->TRB_NOME   := (cAlias1)->JA2_NOME 			    
		TRB->( MsUnlock() )  
		nTotalunos++
		(cAlias1)->( DbSkip() )
	EndDo 
	(cAlias1)->( DbGoTop() )
	TRB->(DbGoTop()) 
Endif
(cAlias1)->(DbCloseArea() )

Return(lRet) 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC490AGrv บAutor  ณFernando Amorim     บ Data ณ  27/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณgrava a aloca็ใo do aluno na subturma na  JC7               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ Ac490AGrv(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpO1,ExpN1,ExpC6) บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 : Curso Vigente		                              บฑฑ
ฑฑบ          ณ ExpC2 : Periodo Letivo                          			  บฑฑ
ฑฑบ          ณ ExpC3 : habilita็ใo                          			  บฑฑ
ฑฑบ          ณ ExpC4 : Turma		                          			  บฑฑ
ฑฑบ          ณ ExpC5 : Traz o valor do Mark                    			  บฑฑ
ฑฑบ          ณ ExpO1 : Objeto Mark                          			  บฑฑ
ฑฑบ          ณ ExpN1 : Op็ใo		                          			  บฑฑ
ฑฑบ          ณ ExpC6 : Traz o retorno do combo                 			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ 										                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA490A                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac490AGrv(cCodCur,cPerlet,cHabili,cTurma,cMarca,oMarkDis,nOpc,cItem,oQtdSel,oTotAlunos)

Local nReg := TRB->(Recno())
Local lNaoProc := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Faz uma valida็ใo para verificar se algum aluno foi ณ
//ณ selecionado antes de iniciar o processamento.		ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("TRB")
TRB->(DbGoTop())

While TRB->(!Eof())
	If !Empty(TRB->TRB_OK)
		lNaoProc := .F.
		Exit
	EndIf
	TRB->(dbSkip())
EndDo

If lNaoProc
	MsgInfo(STR0020)		//"Favor selecionar um aluno, antes de iniciar o processamento."
	TRB->(dbGoTo(nReg))
	Return
EndIf

JBL->(dbSetOrder(1))
JAH->(DbSetOrder(1))
JAY->(DbSetOrder(3))
JAS->(DbSetOrder(2))
JCO->(DbSetOrder(1))		// RA + Curso + Perido Letivo + Disciplina
JC7->( DbSetOrder(1))

dbSelectArea("TRB")
TRB->(DbGotop())

Begin Transaction 
  
While TRB->( !Eof() )
    If !Empty(TRB->TRB_OK)  			
		If JBE->(DbSeek(xFilial("JBE")+ TRB->TRB_NUMRA + cCodCur + cPerlet + cHabili + cTurma))			
			RecLock("JBE", .F.) 					
			JBE->JBE_SUBTUR := cItem
			JBE->( MsUnLock() )
		Endif		

		If JBL->(dbSeek(xFilial("JBL") + JAR->JAR_CODCUR + JAR->JAR_PERLET + JAR->JAR_HABILI + cTurma ))	
			While JBL->JBL_FILIAL == xFilial("JBL") .And.;
				  JBL->JBL_CODCUR == cCodCur .And.;
				  JBL->JBL_PERLET == cPerlet .And.;
				  JBL->JBL_HABILI == cHabili .And.;
			      JBL->JBL_TURMA  == cTurma .And. !Eof()

				If JBL->JBL_SUBTUR <> cItem .Or. Empty(JBL->JBL_SUBTUR) 
					JBL->(DbSkip())
					Loop
				Endif
                
				JAH->(DbSeek(xFilial("JAH") + JBL->JBL_CODCUR))
				JAY->(DbSeek(xFilial("JAY") + JBL->JBL_CODDIS + JAH->JAH_CURSO + JAH->JAH_VERSAO))
				JAS->(DbSeek(xFilial("JAS") + JBL->JBL_CODCUR + JBL->JBL_PERLET + JBL->JBL_HABILI + JBL->JBL_CODDIS))
								
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Desconsidera disciplinas optativas e disciplinas com escolha de dia.  ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If 	JAS->(Found()) .And. ( JAY->JAY_STATUS == "2" .or. JAS->JAS_ESCDIA == "1" )
					JBL->(DbSkip())			
					Loop
				EndIf
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Posiciona tabela de Aproveitamento de Estudo para saber a disciplina ja consta ณ
				//ณ como dispensada.                                                               ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				lDispensado := JCO->(DbSeek(xFilial("JCO")+TRB->TRB_NUMRA+JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI+JBL->JBL_CODDIS))

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Grava o Arquivo JC7 (Itens da Grade de Aulas do Aluno).     ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If JC7->(DbSeek(xFilial("JC7")+TRB->TRB_NUMRA+JBL->(JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL+JBL_DIASEM+JBL_HORA1)) )
					RecLock("JC7", .F.)
				Else
					RecLock("JC7", .T.)
				Endif				
				JC7->JC7_FILIAL := xFilial()
				JC7->JC7_NUMRA  := TRB->TRB_NUMRA
				JC7->JC7_CODCUR := JBL->JBL_CODCUR
				JC7->JC7_PERLET := JBL->JBL_PERLET
				JC7->JC7_HABILI := JBL->JBL_HABILI
				JC7->JC7_TURMA  := JBL->JBL_TURMA
				JC7->JC7_DISCIP := JBL->JBL_CODDIS
				JC7->JC7_SITDIS := Iif(lDispensado,"003","010")	//003 - Dispensado; 010 - Matricula 
				JC7->JC7_DIASEM := JBL->JBL_DIASEM
				JC7->JC7_CODHOR := JBL->JBL_CODHOR
				JC7->JC7_HORA1  := JBL->JBL_HORA1
				JC7->JC7_HORA2  := JBL->JBL_HORA2
				JC7->JC7_CODPRF := JBL->JBL_MATPRF
				JC7->JC7_CODPR2 := JBL->JBL_MATPR2
				JC7->JC7_CODPR3 := JBL->JBL_MATPR3
				JC7->JC7_CODPR4 := JBL->JBL_MATPR4
				JC7->JC7_CODPR5 := JBL->JBL_MATPR5
				JC7->JC7_CODPR6 := JBL->JBL_MATPR6
				JC7->JC7_CODPR7 := JBL->JBL_MATPR7
				JC7->JC7_CODPR8 := JBL->JBL_MATPR8
				JC7->JC7_CODLOC := JBL->JBL_CODLOC
				JC7->JC7_CODPRE := JBL->JBL_CODPRE
				JC7->JC7_ANDAR  := JBL->JBL_ANDAR
				JC7->JC7_CODSAL := JBL->JBL_CODSAL
				JC7->JC7_SITUAC := Iif(lDispensado, "8", "1")   // 8 - Dispensado; 1 - Cursando
				If lDispensado
					JC7->JC7_MEDFIM := JCO->JCO_MEDFIM
					JC7->JC7_MEDCON := JCO->JCO_MEDCON
					JC7->JC7_CODINS := JCO->JCO_CODINS
					JC7->JC7_ANOINS := JCO->JCO_ANOINS
					JC7->JC7_DESMCO	:= JCO->JCO_DESMCO
				EndIf                  				
				If JC7->(FieldPos("JC7_SEQ")) > 0
				    JC7->JC7_SEQ := JBE->JBE_SEQ
			    Endif
				If !Empty(JBL->JBL_SUBTUR)			
					JC7->JC7_SUBTUR := JBE->JBE_SUBTUR	
				Endif		
				JC7->(MsUnLock())
				JBL->(DbSkip())
			EndDo
		Endif
	Endif 
	TRB->(dbSkip())  	
EndDo
End Transaction

TRB->(DbCloseArea())

lAc490Grv := .T.

A490ArqTrb()
Ac490Aal(cCodCur,cPerlet,cHabili,cTurma	,cMarca,oMarkDis,oQtdSel,oTotAlunos,lAc490Grv)

oMarkDis:oBrowse:Refresh()
oQtdSel:Refresh()
oTotAlunos:Refresh()

TRB->(DbGoTop()) 
     
Return  



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC490AVlalบAutor  ณMicrosiga           บ Data ณ  07/27/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณSintaxe   ณ AC490AVlal(ExpC1,ExpO1)          						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 : traz o valor do Mark	                              บฑฑ
ฑฑบ          ณ ExpO1 : Objeto Mark                          			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ 										                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC490AVlal(cCodCur, cPerlet, cHabili, cTurma, cMarca, oMarkDis)

Local cQuery  := ""     			// Query de sele็ใo de dados
Local cAlias1 := GetNextAlias()    	// Alias da Query
Local lRet	  := .T.                // Retorno da fun็ใo
Local lExist  := .T.				// Verifica se ainda existe alunos a serem alocados
Local lMsg	  := .F.				// retorno do alert 											

cQuery := "SELECT JBE_NUMRA, JA2_NOME FROM " + RetSqlName("JBE")+ " JBE JOIN " + RetSqlName("JA2") + " JA2 ON "
		cQuery += " JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND" 
		cQuery += " JA2.JA2_FILIAL = '" + xFilial("JA2") + "' AND" 		
		cQuery += " JBE.JBE_NUMRA = JA2.JA2_NUMRA AND"				
		cQuery += " JBE.JBE_CODCUR = '" + cCodCur + "' AND"
		cQuery += " JBE.JBE_PERLET = '" + cPerlet + "' AND"   
		cQuery += " JBE.JBE_HABILI = '" + cHabili + "' AND"
		cQuery += " JBE.JBE_ATIVO = '1' AND" 
		cQuery += " JBE.JBE_SITUAC = '2' AND"
		cQuery += " JBE.JBE_TURMA = '" + cTurma + "' AND"
		cQuery += " JBE.JBE_SUBTUR = '" + Space(TamSx3("JBE_SUBTUR")[1])+ "' AND"
	    cQuery += " JBE.D_E_L_E_T_ = ' ' AND"  
	    cQuery += " JA2.D_E_L_E_T_ = ' '" 
	    cQuery += " ORDER BY JA2.JA2_NOME"
		cQuery := ChangeQuery( cQuery )
		
		DbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias1, .F., .F. )   

While (cAlias1)->( !Eof() )	   	   	    
	  
    If lExist
    	lExist  := .F. 
 		If !Empty(TRB->TRB_OK)
 			MsgAlert ( STR0017 )	//"Existem alunos marcados e nใo processados"
 			lRet:= .F.  
 			Return(lRet)
 		Endif
 		lMsg := MsgYEsNo( STR0018 )   //"Existem alunos que ainda nใo foram alocados.  Deseja realmente sair sem aloca-los ?"
 		If lMsg
 			lRet:= .T.
 		Else
 			lRet:= .F.
 		Endif
 	Endif
	
	(cAlias1)->( DbSkip() )
End 
(cAlias1)->(DbCloseArea() )

Return(lRet) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC490AMRD บAutor  ณFernando Amorim     บ Data ณ  27/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida se estแ marcado ou nใo                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณSintaxe   ณ AC490AMRD(ExpC1,ExpO1)           						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 : traz o valor do Mark	                              บฑฑ
ฑฑบ          ณ ExpO1 : Objeto Mark                          			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ 										                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA490A                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC490AMRD (cMarca,oMarkDis,oQtdSel)

Local lLock	:= !Empty(TRB->TRB_OK)

RecLock("TRB", .F.)
TRB->TRB_OK:= Iif(lLock, "", cMarca)
TRB->( MsUnlock() )
Iif(lLock, nAlunosSel--, nAlunosSel++)
oQtdSel:Refresh()

Return()           

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ aCa490STur   ณ Autor ณ Fernando Amorim   ณ Data ณ 25/07/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Verifica em qual sub turma alocar o aluno provisorio.      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ aCa490STur(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpL1)            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 : Numero do RA do aluno                              ณฑฑ
ฑฑณ          ณ ExpC2 : Codigo do Curso Vigente.                           ณฑฑ
ฑฑณ          ณ ExpC3 : Periodo Letivo                                     ณฑฑ
ฑฑณ          ณ ExpC4 : Habilitacao                                        ณฑฑ
ฑฑณ          ณ ExpC5 : Turma                                              ณฑฑ
ฑฑณ          ณ ExpL1 : Indica se acabou as vagas da SubTurma              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ 										                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Acaa490a                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function aC490ASTur(cCodCur, cPerlet, cHabili, cTurma, aSubTurmas)

Local cQuery     := ""     				// Query para selecionar a subturma
Local cAlias     := GetNextAlias()     // O Alias Selecionado

cQuery := "SELECT DISTINCT JBL_SUBTUR FROM " + RetSqlName("JBL")
cQuery += " WHERE JBL_FILIAL = '" + xFilial("JBL") + "' AND"
cQuery += " JBL_CODCUR = '" + cCodCur + "' AND"
cQuery += " JBL_PERLET = '" + cPerlet + "' AND"
cQuery += " JBL_HABILI = '" + cHabili + "' AND"
cQuery += " JBL_TURMA = '" + cTurma + "' AND"
cQuery += " JBL_SUBTUR <> ' ' AND"
cQuery += " D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

While (cAlias)->( !Eof() )
     Aadd( aSubTurmas, { .F., (cAlias)->JBL_SUBTUR } )
	(cAlias)->( DbSkip() )
End        

Return()




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA490ArqTrbบAutor  ณFernando Amorim     บ Data ณ31/Julho/2007บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria o arquivo de trabalho                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA490A                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A490ArqTrb()

Local aCampoTRB		:= {}                       // Array com os campos criados
Local cArqTRB   	:=""                       	// Tabela temporaria
Local cInd1TRB  	:= ""                      	// Indice da tabela Temporaria

aCampoTRB := {	{ "TRB_OK"    , "C",  2, 0							},;
				{ "TRB_NUMRA", "C", TamSX3("JBE_NUMRA")[1], 0		},;
				{ "TRB_NOME"    , "C",60, 0							}}

cArqTRB := CriaTrab(aCampoTRB, .T.)
dbUseArea(.T.,,cArqTRB,"TRB",.F.)                                    
cInd1TRB := CriaTrab(Nil, .F.)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlimenta as variaveis de memoria da enchoice                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
IndRegua("TRB",cInd1TRB,"TRB_NOME",,,STR0009)  //"Indexando Arquivo de Trabalho"
dbClearIndex()                      
dbSetIndex(cInd1TRB + OrdBagExt())

Return

/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณ AC490ADesmarcaณ Autor ณ Marcio Menon		     ณ Data ณ 03/09/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Desmarca todos.												   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ ACAA490A													       ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function AC490ADesmarca(cMarca,oMarkDis,oQtdSel)	

Local nReg := TRB->(Recno())

dbSelectArea("TRB")
TRB->(DbGoTop())

While TRB->(!Eof())
	If TRB->TRB_OK == cMarca
		RecLock("TRB",.F.)
		TRB->TRB_OK := " "
		TRB->(MsUnlock())
	EndIf
	TRB->(dbSkip())
EndDo

nAlunosSel := 0
oQtdSel:Refresh()
TRB->(dbGoTo(nReg))

Return                                                                     
                                      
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

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Array contendo as Rotinas a executar do programa      ณ
//ณ ----------- Elementos contidos por dimensao ------------     ณ
//ณ 1. Pesquisa                                                  ณ
//ณ 2. "Manuten็ใo"                                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local aRotina := {{ STR0001, "AxPesqui"   , 0, 1 },; 			//"Pesquisar"
					{ STR0002, "A490aManut"	, 0, 2 }}  			//"Manuten็ใo"


Return aRotina
