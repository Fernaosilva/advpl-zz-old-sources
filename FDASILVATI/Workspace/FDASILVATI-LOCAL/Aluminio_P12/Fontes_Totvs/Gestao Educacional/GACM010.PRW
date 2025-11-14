#INCLUDE "GACM010.ch"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GACM010   ³ Autor ³ Itamar Oliveira	    ³ Data ³22/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Configuracao da visualizacao dos Exemplares                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAGAC                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GACM010()
// Variaveis Locais da Funcao
Local cTpPubl := Space(03)
Local oTpPubl

// Defina aqui os Botoes da sua EnchoiceBar
// Exemplo: Aadd(aButtons,{"USER", {|| Alert("Inclua a Acao")}, "Contatos"})
Local aButtons	:= {}

Local oBtnGravar

// Variaveis Private da Funcao
Private _oDlg				// Dialog Principal

// Privates das NewGetDados
Private oGetDados1

DEFINE MSDIALOG _oDlg TITLE STR0001 FROM C(185),C(215) TO C(444),C(520) PIXEL  //"Configurar Demonstração de Exemplares"
	// Cria Componentes Padroes do Sistema
	@ C(014),C(029) MsGet oTpPubl Var cTpPubl F3 "JM2002" Valid GACM010_01(cTpPubl) Size C(033),C(007) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(015),C(005) Say STR0002 Size C(026),C(008) COLOR CLR_BLUE PIXEL OF _oDlg //"Tipo Publ."

	// Chamadas das GetDados do Sistema
	fGetDados1()
ACTIVATE MSDIALOG _oDlg CENTERED  ON INIT EnchoiceBar(_oDlg, {|| GACM010_03(@cTpPubl), oTpPubl:Refresh(), oTpPubl:SetFocus() },{||_oDlg:End()},,aButtons)

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³fGetDados1()³ Autor ³ Ricardo Mansano           ³ Data ³22/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Montagem da GetDados                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ O Objeto oGetDados1 foi criado como Private no inicio do Fonte   ³±±
±±³           ³ desta forma voce podera trata-lo em qualquer parte do            ³±±
±±³           ³ seu programa:                                                    ³±±
±±³           ³                                                                  ³±±
±±³           ³ Para acessar o aCols desta MsNewGetDados: oGetDados1:aCols[nX,nY]³±±
±±³           ³ Para acessar o aHeader: oGetDados1:aHeader[nX,nY]                ³±±
±±³           ³ Para acessar o "n"    : oGetDados1:nAT                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fGetDados1()
// Variaveis deste Form                                                                                                         
Local nX			:= 0                                                                                                              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis da MsNewGetDados()      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Vetor responsavel pela montagem da aHeader
Local aCpoGDa       	:= {"JMU_ORDEM","JMU_CAMPO","JMU_TITULO","JMU_USADO","JMU_USAPSQ"}

// Vetor com os campos que poderao ser alterados                                                                                
Local aAlter       	:= {"JMU_ORDEM","JMU_CAMPO","JMU_TITULO","JMU_USADO","JMU_USAPSQ"}
Local nSuperior    	:= C(027)           // Distancia entre a MsNewGetDados e o extremidade superior do objeto que a contem
Local nEsquerda    	:= C(003)           // Distancia entre a MsNewGetDados e o extremidade esquerda do objeto que a contem
Local nInferior    	:= C(120)           // Distancia entre a MsNewGetDados e o extremidade inferior do objeto que a contem
Local nDireita     	:= C(150)           // 120 Distancia entre a MsNewGetDados e o extremidade direita  do objeto que a contem

// Posicao do elemento do vetor aRotina que a MsNewGetDados usara como referencia  
Local nOpc         	:= GD_UPDATE                                                                            
Local cLinhaOk     	:= "GACM010_04()"    // Funcao executada para validar o contexto da linha atual do aCols                  
Local cTudoOk      	:= "AllwaysTrue"    // Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)      
Local cIniCpos     	:= ""               // Nome dos campos do tipo caracter que utilizarao incremento automatico.            
                                         // Este parametro deve ser no formato "+<nome do primeiro campo>+<nome do            
                                         // segundo campo>+..."                                                               
Local nFreeze      	:= 000              // Campos estaticos na GetDados.                                                               
Local nMax         	:= 999              // Numero maximo de linhas permitidas. Valor padrao 99                           
Local cCampoOk     	:= "AllwaysTrue"    // Funcao executada na validacao do campo                                           
Local cSuperApagar 	:= ""               // Funcao executada quando pressionada as teclas <Ctrl>+<Delete>                    
Local cApagaOk     	:= "AllwaysTrue"    // Funcao executada para validar a exclusao de uma linha do aCols                   
// Objeto no qual a MsNewGetDados sera criada                                      
Local oWnd          	:= _oDlg                                                                                                  
Local aHead        	:= {}               // Array a ser tratado internamente na MsNewGetDados como aHeader                    
Local aCol         	:= {}               // Array a ser tratado internamente na MsNewGetDados como aCols                      
                                                                                                                                
// Carrega aHead                                                                                                                
DbSelectArea("SX3")                                                                                                             
SX3->(DbSetOrder(2)) // Campo                                                                                                   
For nX := 1 to Len(aCpoGDa)                                                                                                     
	If SX3->(DbSeek(aCpoGDa[nX]))                                                                                                 
		Aadd(aHead,{ AllTrim(X3Titulo()),;                                                                                         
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
			SX3->X3_RELACAO})                                                                                                       
	Endif                                                                                                                         
Next nX                                                                                                                         

// Carregue aqui a Montagem da sua aCol                                                                                         
aAux := {}                                                                                                                      

//Primeiro carrega as definicoes padroes
DbSetOrder(1)
SX3->(DbSeek("JM1"))
nLinha := 1
Do While !Eof() .And. SX3->X3_ARQUIVO == "JM1"
	If X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL 
		aAdd( aAux, Array( Len( aHead ) + 1 ) )
		nX := 1
 		aAux[nLinha][nX] := StrZero(nLinha, 2) //Ordem em sequencia, deixando de fora os campos não utilizados e Filial
 		aAux[nLinha][++nX] := SX3->X3_CAMPO
 		aAux[nLinha][++nX] := SX3->X3_TITULO
 		aAux[nLinha][++nX] := "1"
 		aAux[nLinha][++nX] := "1"
 		aAux[nLinha][++nX] := .F.
		nLinha++
	EndIf
	SX3->(DbSKIP())
EndDo

aCol := aClone(aAux)

oGetDados1:= MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOpc,cLinhaOk,cTudoOk,cIniCpos,;                               
                             aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oWnd,aHead,aCol)                                   
Return Nil                                                                                                                      

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³   C()   ³ Autores ³ Norbert/Ernani/Mansano ³ Data ³10/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolucao horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function C(nTam)                                                         
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor     
	If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)  
		nTam *= 0.8                                                                
	ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600                
		nTam *= 1                                                                  
	Else	// Resolucao 1024x768 e acima                                           
		nTam *= 1.28                                                               
	EndIf                                                                         
                                                                                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                               
	//³Tratamento para tema "Flat"³                                               
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                               
	If "MP8" $ oApp:cVersion                                                      
		If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()                      
			nTam *= 0.90                                                            
		EndIf                                                                      
	EndIf                                                                         
Return Int(nTam)                                                                
      

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³GACM010_01³ Autor   ³ Itamar			       ³ Data ³22/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³Verifica se o Tp. Publ. escolhido jah foi salvo na tabela de  ³±±
±±³           ³configuracao. Se existe, chama rotina para atualiza aCols     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GACM010_01(cTpPublic)
Local lRet := .T., _aArea := GetArea(), nLinha := 0
	
	If ExistCpo("JM2",cTpPublic)
		DbSelectArea("JMU")
		DbSetOrder(1)
		If !(DbSeek(xFilial("JMU")+cTpPublic))
			DbSelectArea("SX3")                                                                                                             
			SX3->(DbSetOrder(1)) // Arquivo
			SX3->(DbSeek("JM1")) // Tabela de Exemplares
			Do While !Eof() .And. SX3->X3_ARQUIVO == "JM1"
				If X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
					nLinha++
					RecLock("JMU", .T.)
						FieldPut( FieldPos("JMU_FILIAL"), xFilial("JMU") )
    					FieldPut( FieldPos("JMU_TPPUBL"), cTpPublic )
						FieldPut( FieldPos("JMU_ORDEM"), StrZero(nLinha, 2))
						FieldPut( FieldPos("JMU_CAMPO"), SX3->X3_CAMPO )
						FieldPut( FieldPos("JMU_TITULO"), SX3->X3_TITULO )
						FieldPut( FieldPos("JMU_USADO"), "1" ) //1 = Usado (Visivel)
						FieldPut( FieldPos("JMU_USAPSQ"), "1" ) //1 = Usado na pesquisa WEB
					MsUnlock()
				EndIf
				SX3->(DbSkip())
			EndDo
		EndIf
		aCol := GACM010_02(cTpPublic)
		oGetDados1:aCols := aClone(aCol)
		oGetDados1:Refresh()
	Else
		//MsgInfo("Este Tipo de Publicação não está cadastrado. Por favor, selecione um tipo válido.")
		lRet := .F.
	EndIf
		
RestArea(_aArea)
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³GACM010_02³ Autor   ³ Itamar			       ³ Data ³22/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza dados da Acols conform po Publ. escolhida           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GACM010_02(cTpPublic)
Local _aArea:=GetArea(), nLinha := 0, nX := 0, aCol := {}

	nLinha := 1
	DbSelectArea("JMU")
	DbSetOrder(1)
	DbSeek(xFilial("JMU")+cTpPublic)
		
	Do While !Eof() .And. JMU->JMU_TPPUBL == cTpPublic
		aAdd( aCol, Array( Len( oGetDados1:aHeader ) + 1 ) )
		nX := 1
 		aCol[nLinha][nX]   := JMU->JMU_ORDEM
 		aCol[nLinha][++nX] := JMU->JMU_CAMPO
 		aCol[nLinha][++nX] := JMU->JMU_TITULO
 		aCol[nLinha][++nX] := JMU->JMU_USADO
 		aCol[nLinha][++nX] := JMU->JMU_USAPSQ
		aCol[nLinha][++nX] := .F.
		nLinha++
		JMU->(DbSKIP())
	EndDo

RestArea(_aArea)
Return aCol

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³GACM010_03³ Autor   ³ Itamar			       ³ Data ³22/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³Grava dados da Configuração									 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GACM010_03(cTpPubl)
Local nX := 0, _aArea := GetArea(), lRet := .F.

	If MsgYesNo(STR0003) //"Confirma gravação da configuração atual?"
		
		For nX := 1 To Len(oGetDados1:aCols)
			DbSelectArea("JMU")
			DbSetOrder(2) //Tp. Public. + Campo
			If (DbSeek(xFilial("JMU") + cTpPubl + oGetDados1:aCols[nX][2]))
				RecLock("JMU", .F.)
			Else
				RecLock("JMU", .T.)
			EndIf                  
			
			FieldPut( FieldPos("JMU_FILIAL"), xFilial("JMU") 			)
			FieldPut( FieldPos("JMU_TPPUBL"), cTpPubl	  				)
			FieldPut( FieldPos("JMU_ORDEM") , oGetDados1:aCols[nX][1] 	)
			FieldPut( FieldPos("JMU_CAMPO") , oGetDados1:aCols[nX][2] 	) 	
			FieldPut( FieldPos("JMU_TITULO"), oGetDados1:aCols[nX][3] 	)
			FieldPut( FieldPos("JMU_USADO") , oGetDados1:aCols[nX][4] 	) 
			FieldPut( FieldPos("JMU_USAPSQ"), oGetDados1:aCols[nX][5] 	) 
	
			MsUnlock()
		Next 
		MsgInfo(STR0004)     //"Dados gravados com sucesso!"
		lRet := .T.
		// Chamadas da GetDados do Sistema para atualizar a tela.
		fGetDados1()                                 
		cTpPubl := Space(03)
	EndIf

RestArea(_aArea)	
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³GACM010_04³ Autor   ³ Itamar			       ³ Data ³22/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³Reordena campo que devem estar juntos. Ex.: Codigo + Descricao³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GACM010_04()
Local nPosOrdem := aScan(oGetDados1:aHeader,{|x| AllTrim(Upper(x[2]))=="JMU_ORDEM" })
Local nPosCampo := aScan(oGetDados1:aHeader,{|x| AllTrim(Upper(x[2]))=="JMU_CAMPO" })
Local cNovaOrdem:= '00', nY := 0, cCampo := oGetDados1:aCols[n][nPosCampo]
Local nOrdLoc := 0, nOrdDes := 0

	oGetDados1:aCols[n][nPosOrdem] := IIf( Val( oGetDados1:aCols[n][nPosOrdem] ) > 0 , StrZero( Val( oGetDados1:aCols[n][nPosOrdem] ), 2 ), oGetDados1:aCols[n][nPosOrdem] )

	aSort( oGetDados1:aCols,,, { |x, y| x[1] < y[1] } ) 

	aEval( oGetDados1:aCols, {  |x,y|  cNovaOrdem:= soma1(cNovaOrdem), x[1] := cNovaOrdem } )	
	oGetDados1:Refresh()
	
	For nY := 1 To Len(aCols)
		If oGetDados1:aCols[nY][nPosCampo] == "JM1_LOCACE"
			nOrdLoc := Val(oGetDados1:aCols[nY][nPosOrdem])
		ElseIf oGetDados1:aCols[nY][nPosCampo] == "JM1_DESLOC"
			nOrdDes := Val(oGetDados1:aCols[nY][nPosOrdem])
		EndIf
	Next
	
	//Validacao para o campo Local. O codigo do local sempre tem que estar antes da descricao para que 
	//nao haja problemas na execucao do gatilho no cadastro de acervos.
	If nOrdLoc > nOrdDes
		If cCampo == "JM1_LOCACE"
			For nY := 1 To Len(aCols)
				If oGetDados1:aCols[nY][nPosCampo] == "JM1_DESLOC"
					oGetDados1:aCols[nY][nPosOrdem] := StrZero(nOrdLoc, 2)

					cNovaOrdem:= '00'
					aSort( oGetDados1:aCols,,, { |x, y| x[1] < y[1] } ) 

					aEval( oGetDados1:aCols, {  |x,y|  cNovaOrdem:= soma1(cNovaOrdem), x[1] := cNovaOrdem } )	
					oGetDados1:Refresh()
					Exit
				EndIf
			Next
		ElseIf cCampo == "JM1_DESLOC"
			For nY := 1 To Len(aCols)
				If oGetDados1:aCols[nY][nPosCampo] == "JM1_LOCACE"
					oGetDados1:aCols[nY][nPosOrdem] := StrZero(nOrdDes, 2)
	
					cNovaOrdem:= '00'
					aSort( oGetDados1:aCols,,, { |x, y| x[1] < y[1] } ) 
	
					aEval( oGetDados1:aCols, {  |x,y|  cNovaOrdem:= soma1(cNovaOrdem), x[1] := cNovaOrdem } )	
					oGetDados1:Refresh()
					Exit
				EndIf
			Next
		EndIf
	EndIf
	
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³GACM010_05³ Autor   ³ Itamar			       ³ Data ³22/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³Verifica condicoes para configuracacao dos exemplares		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GACM010_05()
Local lRet := .T.
Local nPosCampo := aScan(oGetDados1:aHeader,{|x| AllTrim(Upper(x[2]))=="JMU_CAMPO" })
	
    //O campo JM1_EXEMPL contem o codigo do exemplar e nao podera ser desabilitado.
	If oGetDados1:aCols[n][nPosCampo] == "JM1_EXEMPL" .And. M->JMU_USADO == "2"
		MsgInfo(STR0005) //"Este campo é obrigatório no cadastro de acervos, portanto não poderá ser desabilitado."
		lRet := .F.
	EndIf

Return lRet
