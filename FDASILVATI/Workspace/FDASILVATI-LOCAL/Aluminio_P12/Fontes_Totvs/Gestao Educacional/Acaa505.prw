#INCLUDE "ACAA505.ch"
#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA505   º Autor ³ Fabiana Leal       º Data ³  30/08/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Controle de Lote da Bolsa                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAA505

Local aCores := {	{ "JGW_STATUS == '1'", "BR_VERMELHO"	},;  // Aguardando Liberacao
					{ "JGW_STATUS == '2'", "BR_VERDE"   	}}   // Liberado
				
Private cCadastro := STR0001 //"Controle de Lote da Bolsa"

Private aRotina := { {STR0002 ,"AxPesqui",0,1}   ,; //"Pesquisar"
             		 {STR0003 ,"AC505VISUA",0,2} ,; //"Visualizar"
              		 {STR0004 ,"AC505VISUA",0,3} ,; //"Abertura"
             		 {STR0005 ,"AC505VISUA",0,4} ,; //"Liberar"
            		 {STR0006 ,"AC505MANUT",0,5} } //"Legenda"

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

Private cString := "JGW"

dbSelectArea("JGW")
dbSetOrder(1)

dbSelectArea(cString)
mBrowse( 6,1,22,75,cString,,,,,,aCores)

Return       

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC505VISUA³ Autor ³ Fabiana Leal          ³ Data ³ 31/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de visualizacao de Controle de Lote da Bolsa        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC505VISUA(eXPc1,eXPn1,eXPn2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestão Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC505VISUA(cAlias,nReg,nOpc)
Local aEstIni := GetArea()
Local aEstJGW := JGW->(GetArea())

Local oDlg                                  // Janela de dados
Local cCampos := ""

Local nOpca   := 0  						// Recebe o valor de saida da DIALOG - Quando "1" 
											// operacao foi confirmada
Private nUsado := 0
Private aTela[0][0]
Private aGets[0]
Private aHeader[0]
Private oEnch
Private oGetd
Private aSize	  := MsAdvSize(,.F.,430) 
Private aPosObj   := {}
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario
Private aObjects  := {}
Private aCols	  := {}	

If nOpc == 3 .Or. nOpc == 4
	// -- Se a rotina de Controle de Lote da Bolsa estiver sendo executada por outro
	// -- usuario o sistema nao efetua Abertura e Liberacao
	If !SoftLock(cAlias) // bloqueia o registro nas rotinas de alteracao e exclusao
		Return
	Endif
EndIf

cCampos :=  "JC5_NUMRA|JC5_NOMEAL|JC5_ITEM|JC5_TIPBOL|JC5_VERBOL|JC5_DTIPBO|JC5_CURSO|JC5_DCURSO|JC5_PERMAX|JC5_BOLSA|JC5_PERBOL|JC5_VLRBOL|JC5_DTVAL1|JC5_DTVAL2|JC5_PERDE|JC5_MEMO1|JC5_OBSERV|JC5_CLIENT|JC5_LOJA|JC5_MATR|JC5_PERMIN|JC5_VLRMIN|JC5_PERRES|JC5_VLRRES|JC5_CURSO_|JC5_VERSAO|JC5_DESCP|JC5_FORMA|JC5_DESFO|JC5_NRLOTE|JC5_STALOT|JC5_STABOL|JC5_TIPDES|JC5_DTIPDE|JC5_CHAPA|JC5_CHAIND"

AAdd( aObjects, { 315,  70, .T., .t. } )
AAdd( aObjects, { 100, 100, .t., .t. } )
                      
aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 } 
aPosObj := MsObjSize( aInfo, aObjects ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina para geracao de variaveis de memoria  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAMemory("JGW")

If nOpc == 4 .AND. M->JGW_STATUS == "2"
	MsgInfo(STR0007) //"Somente os lotes com o status 1-Aguardando Liberação poderão ser liberados."
Else
	
	dbSelectArea("SX3")
	MsSeek("JC5")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera o aHeader para os campos da GetDados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !Eof() .And. (x3_arquivo == "JC5")
		If (X3USO(x3_usado) .Or. Trim(x3_Campo)$"JC5_NUMRA|JC5_NOMEAL|" ) .And. cNivel >= x3_nivel .and.Trim(x3_Campo)$cCampos
			nUsado++
			Aadd(aHeader,{ alltrim( X3Titulo() ), x3_campo, x3_picture,;
				x3_tamanho, x3_decimal, x3_valid,;
				x3_usado, x3_tipo, x3_arquivo, x3_context } )
		EndIf
		dbSkip()
	Enddo
			
	dbSelectArea("JC5") 
	dbSetOrder(6)   // JC5_FILIAL+JC5_NRLOTE
	
	MsSeek(xFilial('JC5')+M->JGW_NRLOTE)
	
	nCnt := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Varre tabela para apurar com quantas linhas devera ser gerado o aCols ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While xFilial('JC5')+M->JGW_NRLOTE == JC5_FILIAL+JC5_NRLOTE
		nCnt++
		JC5->(dbSkip())
	Enddo
	
	Private aColsAux[nCnt][nUsado+1]
	aCols := aClone(aColsAux) 
	
	MsSeek(xFilial('JC5')+M->JGW_NRLOTE)
	
	nCnt := 0
	n := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Varre tabela para alimentar as colunas do aCols ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While xFilial('JC5')+M->JGW_NRLOTE == JC5_FILIAL+JC5_NRLOTE
		nCnt++
		n++
		dbSelectArea("SX3")
		MsSeek("JC5")
		nUsado:=0
		While !Eof() .And. (x3_arquivo == "JC5")
			If (X3USO(x3_usado) .Or. Trim(x3_Campo)$"JC5_NUMRA|JC5_NOMEAL|" )  .And. cNivel >= x3_nivel .and.Trim(x3_Campo)$cCampos
				nUsado++
				If x3_context == "V"  // Campo virtual
					aCols[nCnt][nUsado] := CriaVar(AllTrim(x3_campo))
				Else
					aCols[nCnt][nUsado] := &("JC5"+"->"+x3_campo)
				EndIf	
			Endif
			SX3->(dbSkip())
		Enddo
	
		JC5->(dbSkip())
		
	Enddo
	
	dbSelectArea(cAlias)
	            
	
	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	EnChoice( cAlias, nReg, nOpc,,,,, aPosObj[1],, , , , , , ,.T. )
			
	oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],2,"AllwaysTrue","AllwaysTrue",,,,,,nCnt)
	oGetd:ForceRefresh()   
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca:=1,oDlg:End()},{||oDlg:End()})
	
	IF nOpc == 3 .And. nOpcA == 1 // Operacao de Abertura confirmada
		Begin Transaction
			AC505MANUT("", 0, nOpc)
			
			If __lSX8
				ConfirmSX8()
			EndIf
			
		End Transaction 
	ElseIF nOpc == 4 .And. nOpcA == 1 // Operacao de Liberar confirmada
		Begin Transaction
			AC505MANUT("", 0, nOpc)
		End Transaction 
	Endif
	
	If nOpc == 3 .And. nOpcA == 0
		RollBackSX8()
	EndIf
EndIf

// Restaura ambiente
RestArea(aEstJGW)

(cAlias)->( msUnlock() )

Return nOpca  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC505MANUTº Autor ³ Fabiana Leal       º Data ³  31/08/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Controle de Lote da Bolsa                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 

Function AC505MANUT (cAlias, nReg, nOpc)

Local lRet := .T.

If nOpc == 3 //Abertura  

	dbSelectArea("JGW")
	JGW->( dbSetOrder( 1 ) )
    If JGW->( MsSeek( xFilial("JGW") + M->JGW_NRLOTE ) )
    	MsgStop(STR0011) // Curso vigente, período letivo e habilitação não estão cadastrados - Disc. / Curs. Vig. / Per. Let.
    	lRet := .F.
    Else
		RecLock("JGW",.T.)
		JGW->JGW_FILIAL := M->JGW_FILIAL
		JGW->JGW_STATUS := "1"
		JGW->JGW_NRLOTE := M->JGW_NRLOTE
		JGW->JGW_USERAB := M->JGW_USERAB
		JGW->JGW_DTABER := M->JGW_DTABER
		JGW->JGW_HORABE := M->JGW_HORABE
		MsUnlock() 
	EndIf  
	
ElseIf nOpc == 4 //Liberar   

	If JGW->(Dbseek(xFilial("JGW")+M->JGW_NRLOTE))
		RecLock("JGW",.F.)
		JGW->JGW_STATUS := "2"
		JGW->JGW_USERFE := RetCodUsr()
		JGW->JGW_DTFECH := dDataBase
		JGW->JGW_HORFEC := Left(Time(),5)
		MsUnlock()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Trata bolsa tipo FIES para parcelas retroativas caso MV_ACLOTE == 1(Sim)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( GetNewPar("MV_ACLOTE", 2) == 1 )

			dbSelectArea("JC5") // Tabela de Aluno X Bolsas
			dbSetOrder(6)   	// Ordem: JC5_FILIAL+JC5_NRLOTE
			
			MsSeek(xFilial('JC5')+M->JGW_NRLOTE)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Loop para pegar todos os alunos relacionados ao lote ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While JC5->JC5_FILIAL+JC5->JC5_NRLOTE == xFilial('JC5')+M->JGW_NRLOTE
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se o tipo da bolsa se refere a FIES ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	            If Posicione("JC4",1,xFilial("JC4")+JC5->JC5_TIPBOL+JC5->JC5_VERBOL ,"JC4_TPCONV") == "3"

					SE1->(dbSetOrder(18))	//Ordem: E1_FILIAL+E1_NUMRA+DTOS(E1_VENCTO)+E1_PREFIXO
					SE1->( MsSeek(xFilial("SE1")+JC5->JC5_NUMRA) )
				
					While !SE1->(EOF()) .and. ( SE1->(E1_FILIAL+E1_NUMRA) == xFilial("SE1")+JC5->JC5_NUMRA )
					
						If SE1->(E1_SALDO) == 0
						
							If ( JC5->JC5_DTVAL1 <= SE1->E1_EMISSAO ) .and. ( SE1->E1_EMISSAO <= JC5->JC5_DTVAL2 )

								JGZ->(dbSetOrder(1))//JGZ_FILIAL+JGZ_NUMRA+JGZ_CODCUR+JGZ_NUM+JGZ_PREFIX+JGZ_PARCEL+JGZ_TIPO

								If JGZ->(MsSeek(xFilial("JGZ")+JC5->JC5_NUMRA+JC5->JC5_CURSO+SE1->(E1_NUM+E1_PREFIXO+E1_PARCELA+E1_TIPO)))
									RecLock("JGZ",.F.)
								Else
								
									RecLock("JGZ",.T.)

									JGZ->JGZ_FILIAL := xFilial("JGZ")
									JGZ->JGZ_NUMRA  := JC5->JC5_NUMRA
									JGZ->JGZ_CODCUR := JC5->JC5_CURSO

								Endif

								JGZ->JGZ_SALDO  := SE1->E1_VALOR * ( JC5->JC5_PERBOL / 100)
								JGZ->JGZ_VUTILI := 0
								JGZ->JGZ_VREST  := JGZ->JGZ_SALDO - JGZ_VUTILI
								JGZ->JGZ_NUM    := SE1->E1_NUM
								JGZ->JGZ_PARCEL := SE1->E1_PARCELA
								JGZ->JGZ_PREFIX := SE1->E1_PREFIXO
								JGZ->JGZ_TIPO   := SE1->E1_TIPO

								MsUnlock()
								
							EndIf
							
						Endif
						
						SE1->(DbSkip())
						
					EndDo
				
				Endif
				
				dbSelectArea("JC5") // Tabela de Aluno X Bolsas
		
				JC5->(DbSkip())
	        
	        EndDo

		EndIf
	Else
		MsgInfo(STR0008)	 //"Problema na localização do lote. Lote não será liberado! Favor verificar."
	EndIf  

ElseIf nOpc == 5 //Legenda    

	BrwLegenda("Legenda","Status",	{	{ "BR_VERMELHO" , STR0009},; //"Aguardando Liberação"
										{ "BR_VERDE"    , STR0010}}) //"Liberado"
										
EndIf 

Return lRet
