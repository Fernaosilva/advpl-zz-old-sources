#INCLUDE "ACAM050.CH"
#INCLUDE "MSMGADD.CH"
#INCLUDE "PROTHEUS.CH"
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAM050   ºAutora ³Solange Zanardi     º Data ³  06/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cadastro de Segmentos                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAM050()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o menu do Cadastro de Segmentos                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina := MenuDef()
                                                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabe‡alho da tela de atualiza‡oes                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro	:= STR0006 //"Cadastro de Segmentos"
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

ACmBrowse( 6,1,22,75,"JHC" )

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Acm050Man ºAutora ³Solange Zanardi     º Data ³  06/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para manutencao do Cadastro de Segmentos             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Cadastro de Segmentos                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Acm050Man( cAlias, nReg, nOpc )
Local aObjects1 	:= {}								// Variavel para montagem da tela
Local aInfo1		:= {}								// Variavel para montagem da tela
Local aSizeAut 		:= MsAdvSize()						// Variavel para montagem da tela
Local aPosObj1		:= {}								// Variavel para montagem da tela
Local aObjects2 	:= {}								// Variavel para montagem da tela (Folders)
Local aInfo2		:= {}								// Variavel para montagem da tela (Folders)
Local aPosObj2		:= {}								// Variavel para montagem da tela (Folders)
Local aFolders1		:= {}								// Titulo da folder principal
Local aFolders2		:= {}								// Titulos das folders filhas
Local aAliasSeg		:= {}								// Array com os dados das tabelas a serem utilizadas pelas folders
Local aCamposJHC	:= {}								// Dados da tabela principal do cadastro JHC
Local nX 			:= 0								// Contador de laço
Local aColsAux 		:= {}								// aCols auxiliar
Local aHeaderAux 	:= {}								// aHeader auxiliar
Local aCamposAlt	:= {}								// Array auxiliar com os campos que sofrerao alteracao na Getdados
Local cRegraVisi	:= GetNewPar("MV_ACVISIB","222222") // Parametro com a regra da visibilidade
Local aButtons		:= {}								// Botoes da enchoicebar                                            
Local nSaveSx8		:= GetSx8Len()						// Controle do semaforo
Local cInitCpo		:= ""								// Campo que precisa de um inicializador na aCols 
Local nY	 		:= 0								// Variavel para controle de laço
Local cCampFil		:= ""								// Variavel com o nome do campo referente a filial
Local cCampSeg		:= ""								// Variavel com o nome do campo referente ao segmento
Local cX3Valid		:= ""								// Armazena o conteúdo do campo para validação do campo
Local cConteudo		:= ""								// Variavel utilizada para controlar os nomes de usuarios e grupos de usuarios

Private oFolder1 										// Foldes com os dados dos segmentos
Private oFolder2										// Folders com os dados das publicações
Private oEncPub											// Enchoice com os dados do cadastro de segmentos
Private oDlgCad							 				// Janela principal do cadastro de segmentos
Private aObjFolder	:= {}								// Array com todos os objetos dos folders
Private lConfirmou 	:= .F.								// Indica se a tela do cadastro foi confirmada
Private oBar	  								   		// Objeto que define a barra de menu padrão do protheus
Private oButtCar										// Objeto que define o botão de carregar dados

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a visibilidade estiver desligada permitir o cadastro mesmo assim pois o cliente pode demorar a configurar          |
//³para todos os usuários e somente depois de cadastrado deverá acionar o recurso                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SubStr(cRegraVisi,1,1) == "2" .And. At("1",SubStr(cRegraVisi,2,5)) > 0
	MsgInfo(STR0037,STR0028) //"O cadastro poderá ser efetuado porém a visibilidade ainda se encontra desativada, após a configuração verifique o parâmetro MV_ACVISIB através do SIGACFG." - Atenção
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se não existirem parâmetros ativos para o cadastro da visibilidade³
//³retornar ao menu.                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SubStr(cRegraVisi,2,5) == "22222"
	MsgInfo(STR0016,STR0028) //"Rotina não configurada para utilização. Verifique o parâmetro MV_ACVISIB através do SIGACFG." - Atenção
	Return(NIL)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Bloquear o registro para edição por mais de um usuário nos processos de alteração e exclusão ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 4 .Or. nOpc == 5
	If !SoftLock(cAlias)
		Return
	EndIf
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as posicoes da tela // Primeira divisao - Posicao dos folders   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD( aObjects1, {100,060,.T.,.T.} )
AADD( aObjects1, {100,100,.T.,.T.} )

aInfo1    := { aSizeAut[1], aSizeAut[2], aSizeAut[3], aSizeAut[4], 1, 1 }
aPosObj1  := MsObjSize( aInfo1, aObjects1, .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as posicoes da tela // Segunda divisao - Posicao das enchoices superiores ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD( aObjects2, {100,100,.T.,.T.} )

aInfo2    := { aPosObj1[1][1], aPosObj1[1][2], aPosObj1[1][3], aPosObj1[1][4], 1, 1 }
aPosObj2  := MsObjSize( aInfo2, aObjects2, .T. )
                                                                
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona no array aAliasSeg as tabelas que serao tratadas               ³
//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
//³ Estrutura da array aAliasSeg                                            ³
//³ [1] - Alias                                                             ³
//³ [2] - Nomes das Folders                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aAliasSeg, { "JHD", STR0007 , "JHD_ITEM" 	 } ) // Visões
aAdd( aAliasSeg, { "JHN", STR0008 , "JHN_CODGRU" } ) // Grup.Usuários
aAdd( aAliasSeg, { "JHE", STR0009 , "JHE_CODUSU" } ) // Usuários
aAdd( aAliasSeg, { "JHF", STR0010 , "JHF_CODDEP" } ) // Departamentos
aAdd( aAliasSeg, { "JHG", STR0011 , "JHG_CODGRU" } ) // Grup.Documentos
aAdd( aAliasSeg, { "JHH", STR0012 , "JHH_CODEXT" } ) // Externos
aAdd( aAliasSeg, { "JHI", STR0013 , "JHI_MATFUN" } ) // Funcionários
aAdd( aAliasSeg, { "JHJ", STR0014 , "JHJ_CODDIS" } ) // Disciplinas

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Titulo da Folder Principal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFolders1 	:= { STR0027 }  	//Segmento

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializacao das variaveis da Enchoice principal JHC - Segmentos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory( cAlias, (nOpc==3) )

DbSelectArea("SX3")
DbSetOrder( 1 ) //X3_ARQUIVO+X3_ORDEM
DbSeek( cAlias )
While !Eof() .And. SX3->X3_ARQUIVO == cAlias
	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
		aAdd( aCamposJHC, SX3->X3_CAMPO )
	Endif
	DbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializacao das variaveis dos folders de relacionamento com o Segmento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To Len( aAliasSeg )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variavel para controlar os nomes das Folders                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aFolders2, aAliasSeg[nX][2] )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis auxiliares para controles dos campos                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aColsAux 	:= {}
	aHeaderAux 	:= {}
	aCamposAlt	:= {}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o aHeader                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SX3")
	DbSetOrder( 1 )	//X3_ARQUIVO+X3_ORDEM
	DbSeek( aAliasSeg[nX][1] )
	While !Eof() .And. SX3->X3_ARQUIVO == aAliasSeg[nX][1]
		If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Trazer somente os campos configurados na regra de visibilidade³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If 	( SubStr(cRegraVisi,2,1) == "2" .And. AllTrim(Upper(SX3->X3_CAMPO))$"JHD_CURSO#JHD_DESCUR"  )   .Or. ;
			   	( SubStr(cRegraVisi,3,1) == "2" .And. AllTrim(Upper(SX3->X3_CAMPO))$"JHD_UNIDAD#JHD_DESUNI" )   .Or. ;
			   	( SubStr(cRegraVisi,4,1) == "2" .And. AllTrim(Upper(SX3->X3_CAMPO))$"JHD_TURNO#JHD_DESTUR"  )   .Or. ;
			   	( SubStr(cRegraVisi,5,1) == "2" .And. AllTrim(Upper(SX3->X3_CAMPO))$"JHD_GRUPO#JHD_DESGRU"  )   .Or. ;
			   	( SubStr(cRegraVisi,6,1) == "2" .And. AllTrim(Upper(SX3->X3_CAMPO))$"JHD_AREA#JHD_DESARE"   )   

				DbSkip()			   	
				Loop
				
			Else
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Checa as validacoes                                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Alltrim(SX3->X3_CAMPO) $ "JHN_CODGRU#JHE_CODUSU#JHF_CODDEP#JHG_CODGRU#JHH_CODEXT#JHI_MATFUN#JHJ_CODDIS"
					cX3Valid := 'Acm050VRep('+'"'+Alltrim(SX3->X3_CAMPO)+'"'+')' + If(!Empty(SX3->X3_VALID)," .And. "+SX3->X3_VALID,"")
				Else
					cX3Valid := SX3->X3_VALID
				Endif
			
				aAdd( aHeaderAux,{	TRIM(X3Titulo()),;
									SX3->X3_CAMPO,;
									SX3->X3_PICTURE,;
									SX3->X3_TAMANHO,;
									SX3->X3_DECIMAL,;
									cX3Valid,;
									SX3->X3_USADO,;
									SX3->X3_TIPO,;
									SX3->X3_F3,;
									SX3->X3_CONTEXT,;
									SX3->X3_CBOX,;
									SX3->X3_RELACAO,;
									".T."})
		
				If SX3->X3_CONTEXT <> "V" .And. AllTrim(Upper(SX3->X3_CAMPO)) <> "JHD_ITEM"
					aAdd( aCamposAlt, SX3->X3_CAMPO )
				EndIf
				
			EndIf	
			
		Endif			
		
		DbSkip()
	Enddo			

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o aCols se for inclusao                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpc == 3
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Para inclusao cria um acols vazio                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aColsAux := Array( 1, Len(aHeaderAux)+1 )
		aColsAux[1][Len(aHeaderAux)+1] := .F.
		For nY := 1 To Len( aHeaderAux )
			If aHeaderAux[nY][10] <> "V"
				If AllTrim(Upper(aHeaderAux[nY][2])) == "JHD_ITEM"
					aColsAux[1][nY] := "001"
				Else
					aColsAux[1][nY] := CriaVar(aHeaderAux[nY][2])
				EndIf					
			EndIf	
		Next nY
			
	Else	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega a aCols de cada arquivo das folders                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
		cCampFil 	:= aAliasSeg[nX][1] + "->" + aAliasSeg[nX][1] + "_FILIAL"
		cCampSeg 	:= aAliasSeg[nX][1] + "->" + aAliasSeg[nX][1] + "_CODSEG"
		cConteudo 	:= ""
		
		aColsAux := {}

		DbSelectArea( aAliasSeg[nX][1] )
		DbSetOrder( 1 )	
		DbSeek( xFilial(aAliasSeg[nX][1])+M->JHC_CODSEG )

		While !Eof() .And. &(cCampFil+"+"+cCampSeg) == xFilial(aAliasSeg[nX][1])+M->JHC_CODSEG

			aAdd( aColsAux, aClone(Array( Len(aHeaderAux)+1 )) )
			aColsAux[Len(aColsAux)][Len(aHeaderAux)+1] := .F.

			For nY := 1 to Len( aHeaderAux )
				If aHeaderAux[nY][10] <> "V"
					aColsAux[Len(aColsAux)][nY] := &(aAliasSeg[nX][1]+"->"+aHeaderAux[nY][2])
					cConteudo := If( AllTrim(aHeaderAux[nY][2]) $ "JHE_CODUSU#JHN_CODGRU" , aColsAux[Len(aColsAux)][nY] , "" )
				Else
					aColsAux[Len(aColsAux)][nY] := CriaVar(aHeaderAux[nY][2])
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifico as descrições de usuários e grupos de usuários pois os tratamentos são diferenciados³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If AllTrim(aHeaderAux[nY][2]) $ "JHE_NOMUSU#JHN_NOMGRU"
						PswOrder(1)
						If PswSeek( cConteudo , (AllTrim(aHeaderAux[nY][2])=="JHE_NOMUSU"))
						    aColsAux[Len(aColsAux)][nY] := PswRet()[1][2]
						EndIf
					EndIf	
				Endif
			Next nY
			
			DbSkip()
			
		End
			
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Estrutura da aObjFolder                                                 ³
	//³ [1] - Identificacao do objeto  1-Enchoice 2-Getdados                    ³
	//³ [2] - Objeto (enchoice ou getdados)                                     ³
	//³ [3] - aCols                                                             ³
	//³ [4] - aHeader                                                           ³
	//³ [5] - Campos que serao alterados na enchoice ou acols                   ³
	//³ [6] - Alias                                                             ³
	//³ [7] - Campo Principal das Folders                                       ³
	//³ [8] - Nome da Folder                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aObjFolder, { 2					,;
						"Object"			,;
						aClone(aColsAux)	,;
						aClone(aHeaderAux)	,;
						aClone(aCamposAlt)	,;
						aAliasSeg[nX][1]	,;
						aAliasSeg[nX][3]	,;
						aAliasSeg[nX][2] }	)
						
Next nX	                                                                        	   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os botoes adicionais da EnchoiceBar                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aButtons, {'WEB', {|| Acm050Car() } , STR0015 , STR0021 } ) //"Carregar" ## "Carrega todos os dados do cadastro na pasta correspondente"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a interface                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgCad TITLE STR0006 + " - " + StrTran(aRotina[nOpc][1],"&","") FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] OF oMainWnd PIXEL //"Cadastro de Segmentos"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder com as informações do Segmento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder1 	:= TFolder():New(aPosObj1[1][1],aPosObj1[1][2], aFolders1, {}, oDlgCad ,,,, .T., .F., aPosObj1[1][4]-aPosObj1[1][2],aPosObj1[1][3]-aPosObj1[1][1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Enchoice com os dados da JHC - Segmentos                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oEncPub 	:= MsMGet():New(cAlias,nReg,nOpc,/*aCRA*/,/*cLetras*/,/*cTexto*/,/*aACho*/,aPosObj2[1],/*aCpos*/,3,/*nColMens*/,/*cMensagem*/,/*cTudoOk*/,oFolder1,/*lF3*/,.T.)
                                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folders com os dados dos Segmentos para a visibilidade                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder2 := TFolder():New(aPosObj1[2][1],aPosObj1[2][2],aFolders2,Array(Len(aFolders2)),oDlgCad,,,,.T.,.F.,aPosObj1[2][4]-aPosObj1[2][2],aPosObj1[2][3],)
oFolder2:bChange := { || Acm050DisB(nOpc) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Objetos dos folders                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len( aObjFolder )

	//Inclui o contador automático para os itens da visibilidade
	If aObjFolder[nX][6] == "JHD"
		cInitCpo := "+JHD_ITEM"
	Else
		cInitCpo := " "
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a NewGetDados                                                                                                                                                                                            |
	//|	( nSuperior, nEsquerda, nInferior, nDireita, nOpc, [ cLinhaOk ], [ cTudoOk ], [ cIniCpos ],  [ aAlter ], [ lVazio ], [ nMax ], [ cCampoOk ], [ cSuperApagar ], [ cApagaOk ], [ oWnd ] , [aHeader] , [aCols] )  | 
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aObjFolder[nX][2] := MsNewGetDados():New(0, 0, (aPosObj2[1,4]-aPosObj2[1,2])+80, aPosObj2[1,3]-1, If(nOpc<>2.And.nOpc<>5,GD_INSERT+GD_UPDATE+GD_DELETE,0),"Acm050LOk("+"'"+aObjFolder[nX][6]+"'"+")",/*cTudoOk*/,cInitCpo,aObjFolder[nX][5],/*lVazio*/,99,/*cCampoOk*/,/*Superdel*/,/*cApagaOk*/,oFolder2:aDialogs[nX],aObjFolder[nX][4],aObjFolder[nX][3])

Next nX

ACTIVATE MSDIALOG oDlgCad 	VALID (If(lConfirmou,Acm050VObr(),.T.)) ;
							ON INIT (DbSelectArea("JHC"),Acm050Enc(@oDlgCad,nOpc,{||(lConfirmou:=.T.,oDlgCad:End())},{||(lConfirmou:=.F.,oDlgCad:End())},aButtons)) 
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se confirmou ou nao o cadastro de segmentos                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc <> 2
	
	If lConfirmou
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama a funcao de gravacao                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Acm050Grv( nOpc, aCamposJHC, nSaveSx8 )
			While (GetSx8Len() > nSaveSx8)
				ConfirmSx8()
			End
		Else
			While (GetSx8Len() > nSaveSx8)
				RollBackSx8()
			End
		Endif
	Else
		While (GetSx8Len() > nSaveSx8)
			RollBackSx8()
		End
	Endif

Endif

Return (Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Acm050Enc ºAutora ³Solange Zanardi     º Data ³  10/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a EnchoiceBar para o Cadastro de Segmentos            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Cadastro de Segmentos                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Acm050Enc( oDlgCad , nOpc, bOk, bCancel, aButtons )

Default aButtons 	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a barra de botoes                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlgCad

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos botoes default do sistema                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE BUTTON RESOURCE "S4WB008N" OF oBar GROUP  ACTION Calculadora() 	PROMPT 	STR0017 TOOLTIP STR0018 //"Calc" ## "Calculadora"
DEFINE BUTTON RESOURCE "S4WB010N" OF oBar GROUP  ACTION OurSpool() 		TOOLTIP STR0019 				//"Spool"
DEFINE BUTTON RESOURCE "S4WB016N" OF oBar GROUP  ACTION HelProg() 		TOOLTIP STR0020 				//"Ajuda"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao do botão vindo da aButtons                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aButtons) > 0
	DEFINE BUTTON oButtCar RESOURCE aButtons[1][1] OF oBar ACTION Eval(aButtons[1][2]) PROMPT aButtons[1][3] TOOLTIP aButtons[1][4]
	oButtCar:Disable()
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o botao OK                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE BUTTON oButton01 RESOURCE "OK" OF oBar GROUP ACTION (Eval(bOk)) PROMPT STR0025 TOOLTIP STR0023	//"Ok - <Ctrl-O>"
SetKEY(15,oButton01:bAction)
oDlgCad:bSet15 := oButton01:bAction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o botao Cancela                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE BUTTON oButton02 RESOURCE "CANCEL" OF oBar ACTION (Eval(bCancel)) PROMPT STR0026 TOOLTIP STR0024	//"Cancelar - <Ctrl-X>"
SetKEY(24,oButton02:bAction)
oDlgCad:bSet24 := oButton02:bAction

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Acm050Grv ºAutora ³Solange Zanardi     º Data ³  10/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para gravacao dos arquivos da publicacao             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Cadastro de Segmentos                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Acm050Grv( nOpc, aCamposJHC, nSaveSX8 )
Local lRet 			:= .T. 						// Retorno da funcao
Local nX 			:= 0						// Variavel auxiliar para controle de laco
Local nY 			:= 0						// Variavel auxiliar para controle de laco
Local nZ 			:= 0						// Variavel auxiliar para controle de laco
Local aColsAux 		:= {}						// aCols auxiliar
Local aHeaderAux	:= {}						// aHeader auxiliar
Local lAppend		:= .F.						// Controle do append
Local cMay 			:= ""						// Variavel para controle de gravacao da chave primaria do JM0
Local nTent			:= 0						// Variavel para controle de gravacao da chave primaria do JM0
Local cCampFil		:= ""						// Variavel com o nome do campo referente a filial
Local cCampSeg		:= ""						// Variavel com o nome do campo referente ao segmento
Local nColDel		:= 0						// Coluna correspondente a marcação de deleção
Local lGrava		:= .T.						// Verifica se a linha está em branco para não gravar

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclusao ou Alteracao                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 3 .Or. nOpc == 4

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava a enchoice principal (JHC)                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("JHC")
    DbSetOrder( 1 )	//JHC_FILIAL+JHC_CODSEG

	Begin Transaction 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se e inclusao ou alteracao                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc == 3
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Checa se pode usar o numero que esta na variavel JHC_CODSEG              				 ³
			//| Caso o SXE e o SXF estejam corrompidos garantimos que nao seja pego um número repetido   |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nTent 	:= 0
			cMay 	:= Alltrim(xFilial("JHC"))+M->JHC_CODSEG
			FreeUsedCode()
			JHC->(DbSetOrder(1))	//JHC_FILIAL+JHC_CODSEG
			While JHC->(DbSeek(xFilial("JHC")+M->JHC_CODSEG)) .Or. !MayIUseCode(cMay) //Se dois usuarios iniciam ao mesmo tempo a MayIUseCode impede que ambos utilizem o mesmo numero
				If ++nTent > 40
					Final(STR0022) //"Impossível gerar o número do segmento corretamente. Arquivo SXE/SXF corrompido. Entre em contato com o administrador do sistema."
				Endif
				While (GetSX8Len() > nSaveSx8)
					ConfirmSx8()
				End
				M->JHC_CODSEG := CriaVar("JHC_CODSEG")
				FreeUsedCode()
				cMay := Alltrim(xFilial("JHC"))+M->JHC_CODSEG
			End	
			RecLock("JHC",.T.)
		Else
		    lAppend := !DbSeek( xFilial("JHC")+M->JHC_CODSEG )
		    RecLock("JHC",lAppend)
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Efetua a gravacao                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FieldPut( FieldPos("JHC_FILIAL"), xFilial("JHC") )
		For nX := 1 To Len(aCamposJHC)
			FieldPut( FieldPos(aCamposJHC[nX]), &("M->"+aCamposJHC[nX]) )
		Next nX
		MsUnlock()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava os dados de todas as folders atraves do objeto                    |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To Len( aObjFolder )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Faz a gravacao do conteudo da GetDados                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aHeaderAux 	:= aClone(aObjFolder[nX][2]:aHeader)
			aColsAux 	:= aClone(aObjFolder[nX][2]:aCols)
			nColDel		:= Len(aHeaderAux)+1
		    lGrava 		:= .T.	

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verificar se a única linha existente não está em branco³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Len(aColsAux) == 1
				If aColsAux[1][nColDel] .And. nOpc == 3
					lGrava := .F.
				Else
					If Empty(GDFieldGet(aObjFolder[nX][7],1,.F.,aHeaderAux,aColsAux))
						lGrava := .F.
					Else
					    lGrava := .T.	
					EndIf						
				
				EndIf			
			EndIf
			
			If lGrava
				For nY := 1 To Len( aColsAux )
					
					DbSelectArea( aObjFolder[nX][6] )
					DbSetOrder(1)
					
					lAppend := !DbSeek(xFilial(aObjFolder[nX][6])+M->JHC_CODSEG+GDFieldGet(aObjFolder[nX][7],nY,.F.,aHeaderAux,aColsAux))
					
					If !aColsAux[nY][nColDel]
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Caso a linha ãao esteja deletada efetuo a alteração  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RecLock( aObjFolder[nX][6] , lAppend )
						FieldPut( FieldPos( aObjFolder[nX][6]+"_FILIAL" ) , xFilial(aObjFolder[nX][6]) )
						FieldPut( FieldPos( aObjFolder[nX][6]+"_CODSEG" ) , M->JHC_CODSEG )
						
						For nZ := 1 to Len(aHeaderAux)
							If aHeaderAux[nZ][10] <> "V"
								FieldPut( FieldPos(aHeaderAux[nZ][2]) , aColsAux[nY][nZ] )
							Endif
						Next nZ
						MsUnlock()
						
					Else
						
						If !lAppend
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Caso a linha estaja deletada e o registro tenha sido encontrado na base de dados vou apagá-lo ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RecLock( aObjFolder[nX][6] , lAppend )
							DbDelete()
							MsUnlock()
						EndIf
						
					EndIf
					
				Next nY
			EndIf
			
		Next nX

	End Transaction

	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exclusao                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nOpc == 5


	Begin Transaction 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclusao das tabelas filhas                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To Len(aObjFolder)
	
			cCampFil := aObjFolder[nX][6] + "->" + aObjFolder[nX][6] + "_FILIAL"
			cCampSeg := aObjFolder[nX][6] + "->" + aObjFolder[nX][6] + "_CODSEG"
	
			DbSelectArea( aObjFolder[nX][6] )
			DbSetOrder(1)
			DbSeek( xFilial(aObjFolder[nX][6]) + M->JHC_CODSEG )
	
			While !Eof() .And. &(cCampFil+"+"+cCampSeg) == xFilial(aObjFolder[nX][6]) + M->JHC_CODSEG
				RecLock( aObjFolder[nX][6], .F. )
				DbDelete()
				MsUnlock()
				DbSkip()
			EndDo
			
		Next nX
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclusao da tabela pai                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("JHC")
		RecLock("JHC",.F.)
		DbDelete()
		MsUnlock()        
	
	End Transaction 	

Endif

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Acm050LOk ºAutora ³Solange Zanardi     º Data ³  10/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se todos os dados das visões foram informados e naoº±±
±±º          ³permite incluir uma nova linha sem preencher os campos      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Cadastro de Segmentos                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Acm050LOk(cTabela)
Local lRet			:= .T.								// Retorno da funcao
Local nX			:= 0								// Controle de laço
Local nY 			:= 0								// Controle de laço
Local nPos			:= 0								// Posição da Folder no objeto
Local aHeaderAux	:= {}								// aHeader auxiliar para o tratamento de campos não preenchidos
Local aColsAux		:= {}								// aCols auxiliar para o tratamento de campos não preenchidos
Local nLinha		:= 0								// Linha onde o usuário está posicionado

nPos := Ascan( aObjFolder, {|x| x[6] == SubStr(cTabela,1,3) } ) 

If cTabela == "JHD" .And. nPos > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se os dados obrigatórios definidos pelo SIGACFG foram preenchidos ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := aObjFolder[nPos][2]:ChkObrigat(aObjFolder[nPos][2]:nAt)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifico se os dados da visibilidade foram preenchidos pois na newgetdados nao temos coman- ³
	//³dos para validação automática                                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificando se os das visões foram prenchidos          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aHeaderAux	:= aClone(aObjFolder[nPos][2]:aHeader)
		aColsAux	:= aClone(aObjFolder[nPos][2]:aCols)
		nLinha		:= aObjFolder[nPos][2]:nAt
		
		If lRet
			For nX := 1 To Len( aHeaderAux )
				If AllTrim(Upper(aHeaderAux[nX][2])) $ "JHD_CURSO#JHD_UNIDAD#JHD_TURNO#JHD_GRUPO#JHD_AREA"
					If Empty(aColsAux[nLinha][nX]) .And. !aColsAux[nLinha][Len(aHeaderAux)+1]
						lRet := .F.
					EndIf
				EndIf
				If !lRet
					Exit
				EndIf
			Next nX
		EndIf	

		If !lRet
			MsgAlert(STR0029,STR0028) // "Todos os dados da pasta Visões precisam ser prenchidos!" ## "Atenção"
		EndIf
		
	EndIf

EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Acm050GrUsºAutora ³Solange Zanardi     º Data ³  10/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida e traz a descricao de usuario e grupos de usuarios   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Chamado pelo Valid do SX3                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Acm050GrUs(cTipo)
Local lRet		:= .T.				// Retorno da Função
Local cChv 		:= &(ReadVar())		// Conteudo do Campo
Local cDesc		:= ""				// Descrição do Campo
Local nPos		:= 0			    // Nome do Grupo de Usuários
Local nObj		:= 0				// Posição do objeto a folder da GetDados
Local nLinha	:= 0				// Linha da GetDados que está sendo validada

If cTipo == "U"
	cDesc	:= Space(TamSX3("JHE_NOMUSU")[1])
	nObj	:= 3
	nPos	:= Ascan( aObjFolder[nObj][2]:aHeader , { |x| x[2] == "JHE_NOMUSU" })      // Nome do Usuário
	nLinha	:= aObjFolder[nObj][2]:nAt
ElseIf cTipo == "G"
	cDesc	:= Space(TamSX3("JHN_NOMGRU")[1])
	nObj	:= 2
	nPos	:= Ascan( aObjFolder[nObj][2]:aHeader , { |x| x[2] == "JHN_NOMGRU" })      // Nome do Grupo de Usuários
	nLinha	:= aObjFolder[nObj][2]:nAt
EndIf

If nLinha > 0
	If !Empty(cChv)
		PswOrder(1)
		lRet 	:= PswSeek(cChv,(cTipo=="U"))
	    cDesc 	:= If(lRet,PswRet()[1][2],cDesc)
	EndIf

	If !lRet
		Help("",1,"REGNOIS")	
	Else
		If nLinha > 0 .And. nPos > 0
			aObjFolder[nObj][2]:aCols[nLinha][nPos] := cDesc
		EndIf		
	Endif
EndIf	

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Acm050VDirºAutora ³Solange Zanardi     º Data ³  10/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida os direitos de manutenção ou movimentação de alunos  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Chamado pelo Valid do SX3                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Acm050VDir(cCampo)
Local nPos		:= 0			    // Posicao no AHeader
Local nObj		:= 0				// Posição do objeto a folder da GetDados
Local nLinha	:= 0				// Linha da GetDados que está sendo validada
Local cConteudo	:= &(ReadVar())		// Conteudo do campo digitado
Local cCampoAlt := ""				// Campo a ser alterado

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o usuário ou o grupo possuir acesso para manutenção o item somente mov. de alunos deve ficar como não e vice-versa ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cCampo == "JHE_ACEMAN" .Or. cCampo == "JHE_ACEMOV"
	nObj		:= 3
	nLinha		:= aObjFolder[nObj][2]:nAt
	cCampoAlt	:= If(cCampo=="JHE_ACEMAN","JHE_ACEMOV","JHE_ACEMAN") 
ElseIf cCampo == "JHN_ACEMAN" .Or. cCampo == "JHN_ACEMOV"
	nObj		:= 2
	nLinha		:= aObjFolder[nObj][2]:nAt
	cCampoAlt	:= If(cCampo=="JHN_ACEMAN","JHN_ACEMOV","JHN_ACEMAN")
EndIf

If !Empty(cCampoAlt)
	nPos := GdFieldPos(cCampoAlt,aObjFolder[nObj][2]:aHeader)
	aObjFolder[nObj][2]:aCols[nLinha][nPos] := If(cConteudo=="1","2","1")
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Acm050VObrºAutora ³Solange Zanardi     º Data ³  17/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao dos campos obrigatorios                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Cadastro de Segmentos                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Acm050VObr()
Local lRet			:= .T.			// Retorno da funcao
Local nX			:= 0			// Controle de laço
Local nY 			:= 0			// Controle de laço
Local nZ 			:= 0			// Controle de laço
Local nPos			:= 0			// Posição da Folder no objeto
Local aHeaderAux	:= {}			// AHeader auxiliar para o tratamento de campos não preenchidos
Local aColsAux		:= {}			// ACols auxiliar para o tratamento de campos não preenchidos
Local nColDel		:= 0			// Posicao da coluna que indica se o item esta apagado ou nao
Local nPosCur 		:= 0            // Posicao da coluna que indica o curso
Local nPosUni		:= 0			// Posicao da coluna que indica a unidade
Local nPosTur		:= 0			// Posicao da coluna que indica o turno
Local nPosGru		:= 0			// Posicao da coluna que indica o grupo
Local nPosAre		:= 0			// Posicao da coluna que indica a area 
Local cContAtu		:= ""			// Armazena os dados do aCols para verificação de duplicaidade
Local cContAnt		:= ""			// Armazena os dados do aCols para verificação de duplicaidade
Local cCont1		:= ""
Local cCont2		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se todos os dados obrigatórios foram preenchidos no Segmento   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := Obrigatorio(oEncPub:aGets,oEncPub:aTela)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se os dados obrigatórios definidos pelo SIGACFG foram preenchidos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	For nX := 1 To Len( aObjFolder )
		For nY := 1 To Len (aObjFolder[nX][2]:aCols)
			lRet:= aObjFolder[nX][2]:ChkObrigat( nY )
			If !lRet 
				Exit
			EndIf	
		Next nY
		If !lRet 
			Exit
		EndIf	
	Next nX
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifico se os dados da visibilidade foram preenchidos pois na newgetdados nao temos coman- ³
//³dos para validação automática                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verificando se os das visões foram prenchidos          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeaderAux	:= aClone(aObjFolder[1][2]:aHeader)
	aColsAux	:= aClone(aObjFolder[1][2]:aCols)
	nColDel		:= Len(aHeaderAux)+1
	lRet 		:= If( (Len(aColsAux)==1 .And. aColsAux[1][nColDel]) .Or. Len(aColsAux) == 0 , .F. , .T.  )
	
	If lRet
		For nX := 1 To Len( aHeaderAux )
			If AllTrim(Upper(aHeaderAux[nX][2])) $ "JHD_CURSO#JHD_UNIDAD#JHD_TURNO#JHD_GRUPO#JHD_AREA"
				For nY := 1 To Len( aColsAux )
					If Empty(aColsAux[nY][nX]) .And. !aColsAux[nY][nColDel]
						lRet := .F.
						Exit
					EndIf
				Next nY
			EndIf
			If !lRet
				Exit
			EndIf
		Next nY
	EndIf
	
	If !lRet

		MsgStop(STR0029,STR0028) // "Todos os dados da pasta Visões precisam ser prenchidos!" ## "Atenção"
		oFolder2:nOption := 1
		oFolder2:Refresh()

	Else
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificar se nao existe duplicidade nos dados de Visões digitados               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		nPosCur := GdFieldPos("JHD_CURSO",aHeaderAux)
		nPosUni	:= GdFieldPos("JHD_UNIDAD",aHeaderAux)
		nPosTur	:= GdFieldPos("JHD_TURNO",aHeaderAux)
		nPosGru	:= GdFieldPos("JHD_GRUPO",aHeaderAux)
		nPosAre	:= GdFieldPos("JHD_AREA",aHeaderAux)
		
		If nPosCur > 0
			cContAtu := If(Empty(cContAtu),"aColsAux[nY][nPosCur]",cContAtu+"+"+"aColsAux[nY][nPosCur]")
		EndIf
		If nPosUni > 0
			cContAtu := If(Empty(cContAtu),"aColsAux[nY][nPosUni]",cContAtu+"+"+"aColsAux[nY][nPosUni]")
		EndIf
		If nPosTur > 0
			cContAtu := If(Empty(cContAtu),"aColsAux[nY][nPosTur]",cContAtu+"+"+"aColsAux[nY][nPosTur]")
		EndIf
		If nPosGru > 0
			cContAtu := If(Empty(cContAtu),"aColsAux[nY][nPosGru]",cContAtu+"+"+"aColsAux[nY][nPosGru]")
		EndIf
		If nPosAre > 0
			cContAtu := If(Empty(cContAtu),"aColsAux[nY][nPosAre]",cContAtu+"+"+"aColsAux[nY][nPosAre]")
		EndIf
		
		cContAnt := StrTran(cContAtu,"[nY]","[nZ]")
		
		For nY := 1 To Len( aColsAux )
			If !aColsAux[nY][nColDel]        
				For nZ := 1 To Len( aColsAux )			
					If !aColsAux[nZ][nColDel]
						If  Eval(&("{||" + cContAtu + "}")) == Eval(&("{||" + cContAnt + "}")) .And. nY <> nZ
							lRet := .F.
							Exit
						EndIf
					EndIf	
				Next nZ
				If !lRet
					Exit
				EndIf
			EndIf
		Next nY
		
		If !lRet
			MsgStop(STR0036,STR0028) // "Existem informações duplicadas no pasta Visões!" ## "Atenção"
			oFolder2:nOption := 1
			oFolder2:Refresh()
		EndIf
		
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O Segmento precisa ter um usuário ou um grupo de usuários, estes campos não são obrigatórios³
//³portanto precisaremos verificar se estão preenchidos corretamente                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verificando se os códigos de usuários foram preenchidos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeaderAux	:= aClone(aObjFolder[3][2]:aHeader)
	aColsAux	:= aClone(aObjFolder[3][2]:aCols)
	nPos		:= Ascan( aHeaderAux , { |x| x[2] == "JHE_CODUSU" })
	nColDel		:= Len(aHeaderAux)+1
	lRet 		:= If( (Len(aColsAux)==1 .And. aColsAux[1][nColDel]) .Or. Len(aColsAux) == 0 , .F. , .T.  )
	If lRet
		For nY := 1 To Len( aColsAux )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se a linha não estiver deletada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !aColsAux[nY][Len(aHeaderAux)+1] .And. Empty(aColsAux[nY][nPos])
				lRet := .F.
				Exit
			EndIf
		Next nY
	EndIf
	
	If !lRet
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se os usuarios nao foram preenchidos verifico os grupos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lRet := .T.
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificando se grupos de usuários fora preenchidos     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aHeaderAux	:= aClone(aObjFolder[2][2]:aHeader)
		aColsAux	:= aClone(aObjFolder[2][2]:aCols)
		nPos		:= Ascan( aHeaderAux , { |x| x[2] == "JHN_CODGRU" })
		nColDel		:= Len(aHeaderAux)+1
		lRet 		:= If( (Len(aColsAux)==1 .And. aColsAux[1][nColDel]) .Or. Len(aColsAux) == 0 , .F. , .T.  )
		If lRet
			For nY := 1 To Len( aColsAux )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se a linha não estiver deletada³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Empty(aColsAux[nY][nPos]) .And. !aColsAux[nY][Len(aHeaderAux)+1]
					lRet := .F.
					Exit
				EndIf
			Next nY
		EndIf
	EndIf
	
	If !lRet
		MsgAlert(STR0031,STR0028) // "Infome usuários ou grupos de usuários para completar a operação!" ## "Atenção"
	EndIf
	
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Acm050VRepºAutora ³Solange Zanardi     º Data ³  17/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao dos campos obrigatorios                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Cadastro de Segmentos                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Acm050VRep(cCampo)
Local lRet			:= .T.						// Retorna se o campo é válido ou não
Local nPos			:= 0						// Posicão do campo para localizacao no aCols
Local aColsAux		:= {}						// ACols Auxiliar
Local aHeaderAux	:= {}						// AHeader Auxiliar
Local cConteudo		:= &(ReadVar())		     	// Conteúdo do campo a ser validado
Local nLinha		:= 0						// Linha da folder onde está sendo efetuada a validação
Local nPosItem		:= 0						// Onde o comando ascan achou a informação procurada

nPos := Ascan( aObjFolder, {|x| x[6] == SubStr(cCampo,1,3) } ) 

If nPos > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Vou carregar o aHeader e o aCols da tabela correspondente ao campo para validação     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeaderAux 	:= aClone(aObjFolder[nPos][2]:aHeader)
	aColsAux 	:= aClone(aObjFolder[nPos][2]:aCols)
	nLinha		:= aObjFolder[nPos][2]:nAt
	nPos		:= aScan( aHeaderAux, {|x| Alltrim(x[2]) == cCampo } ) 
	If nPos > 0 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a informação não está sendo digitada em duplicidade         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosItem :=  Ascan( aColsAux, { |x| x[nPos] == cConteudo .And. !x[Len(aHeaderAux)+1] } )
		If nPosItem > 0 .And. nPosItem <> nLinha
			MsgAlert(STR0030,STR0028) //"Item já informado anteriormente!" - "Atenção"
			lRet  := .F.
		EndIf
	EndIf	
EndIf
	
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Acm050Car ºAutora ³Solange Zanardi     º Data ³  10/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega todos os dados cadastrados para empresa e filial    º±±
±±º          ³nas folders                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Cadastro de Segmentos                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Acm050Car()

Local aArea   		:= GetArea()	// Area de trabalho Atual
Local aHeaderAux 	:= {}			// AHeader Auxiliar para receber os dados da folder
Local aColsAux		:= {}			// ACols Auxiliar para receber os dados da folder
Local nPosObj		:= 0			// Posicao dos dados da Folder em questão	
Local nPosCod  		:= 0			// Posicao do campo referente ao codigo a ser localizado
Local nPosDes		:= 0			// Posicao do campo referente a descricao a ser localizada
Local nX      		:= 0			// Contador de linhas
Local cTabela	 	:= ""			// Tabela onde existirá a relação do código
Local cCampCod 		:= ""			// Campo a ser localizado
Local cCampDes 		:= ""			// Descricao a ser localizada
Local cFoldFocus	:= ""			// Alias onde está o foco da Folder

Do Case
	Case oFolder2:nOption == 4
		cFoldFocus := "JHF"
	Case oFolder2:nOption == 5
		cFoldFocus := "JHG"
	Case oFolder2:nOption == 6
		cFoldFocus := "JHH"
	Case oFolder2:nOption == 7
		cFoldFocus := "JHI"
	Case oFolder2:nOption == 8
		cFoldFocus := "JHJ"
	OtherWise
		cFoldFocus := ""		
EndCase		

nPosObj := Ascan( aObjFolder, {|x| x[6] == cFoldFocus } )

If nPosObj > 0

	aHeaderAux	:= aClone(aObjFolder[nPosObj][2]:aHeader)
	aColsAux	:= aClone(aObjFolder[nPosObj][2]:aCols)

	If cFoldFocus == "JHF"		// Departamentos
		nPosCod  := aScan(aHeaderAux,{|x| AllTrim(x[2])=="JHF_CODDEP"})
		nPosDes	 := aScan(aHeaderAux,{|x| AllTrim(x[2])=="JHF_DESDEP"})
		cTabela	 := "JBJ"
		cCampCod := "JBJ->JBJ_COD"
		cCampDes := "JBJ->JBJ_DESC"	
	ElseIf cFoldFocus == "JHG"	// Grupo de Documentos
		nPosCod  := aScan(aHeaderAux,{|x| AllTrim(x[2])=="JHG_CODGRU"})
		nPosDes	 := aScan(aHeaderAux,{|x| AllTrim(x[2])=="JHG_DESGRU"})
		cTabela	 := "JAK"
		cCampCod := "JAK->JAK_CODIGO"
		cCampDes := "JAK->JAK_DESC"
	ElseIf cFoldFocus == "JHH"	// Externos
		nPosCod  := aScan(aHeaderAux,{|x| AllTrim(x[2])=="JHH_CODEXT"})
		nPosDes	 := aScan(aHeaderAux,{|x| AllTrim(x[2])=="JHH_DESEXT"})
		cTabela	 := "JCR"
		cCampCod := "JCR->JCR_RG"
		cCampDes := "JCR->JCR_NOME"
	ElseIf cFoldFocus == "JHI"	// Funcionários
		nPosCod  := aScan(aHeaderAux,{|x| AllTrim(x[2])=="JHI_MATFUN"})
		nPosDes	 := aScan(aHeaderAux,{|x| AllTrim(x[2])=="JHI_NOMFUN"})
		cTabela	 := "SRA"
		cCampCod := "SRA->RA_MAT"
		cCampDes := "SRA->RA_NOME"
	ElseIf cFoldFocus == "JHJ"	// Disciplinas
		nPosCod  := aScan(aHeaderAux,{|x| AllTrim(x[2])=="JHJ_CODDIS"})
		nPosDes	 := aScan(aHeaderAux,{|x| AllTrim(x[2])=="JHJ_DESDIS"})
		cTabela	 := "JAE"
		cCampCod := "JAE->JAE_CODIGO"
		cCampDes := "JAE->JAE_DESC"
	Else
		MsgAlert(STR0032+" "+AllTrim(aObjFolder[nPosObj][8])+".",STR0028) //"Funcionalidade indisponível para a página"###"Atenção"
	EndIf
	
	If nPosCod > 0 .And. nPosDes > 0
		
		If Aviso(STR0028,STR0033+" "+AllTrim(aObjFolder[nPosObj][8])+"?",{STR0034,STR0035})==1 //"Atenção"###"Deseja realmente sobrescrever os dados da página"###"Sim"###"Nao"
			
			DbSelectArea(cTabela)
			DbSetOrder(1)
			If DbSeek(xFilial(cTabela))
			
				CursorWait()

				aColsAux := {}
	
				While !Eof() .And. xFilial(cTabela) == xFilial(cFoldFocus)
				
					Aadd(aColsAux,Array(Len(aHeaderAux)+1))
					nX := Len(aColsAux)
					aColsAux[nX][nPosCod]	 		:= &(cCampCod)
					aColsAux[nX][nPosDes] 			:= &(cCampDes)
					aColsAux[nX][Len(aHeaderAux)+1] := .F.
					
					DbSelectArea(cTabela)
					DbSkip()
					
				EndDo
				
				CursorArrow()
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Carregando o novo aCols³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aObjFolder[nPosObj][2]:aCols := aClone(aColsAux)
				
			Else
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Não foram encontrados dados para a implementação³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Help("",1,"REGNOIS")					
			
			EndIf	
			
		EndIf
		
	EndIf

EndIf
	
RestArea(aArea)

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Acm050DisBºAutora ³Solange Zanardi     º Data ³  17/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a habilitacao ou desabilitacao do botao Carregar de  º±±
±±º          ³acordo com a folder selecionada pelo usuário                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Cadastro de Segmentos                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Acm050DisB(nOpc)

If nOpc == 3 .Or. nOpc == 4
	If oFolder2:nOption < 4
		oButtCar:Disable()
	Else
		oButtCar:Enable()		
	EndIf
Endif

Return(NIL)                                                                                          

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

Local   aRotina := {{ STR0001,	"AxPesqui ", 0 , 1} ,;	//"Pesquisar" 
					{ STR0002,	"Acm050Man", 0 , 2} ,;	//"Visualizar"
					{ STR0003,	"Acm050Man", 0 , 3} ,;	//"Incluir" 
					{ STR0004,	"Acm050Man", 0 , 4} ,;	//"Alterar"
					{ STR0005, 	"Acm050Man", 0 , 5} } 	//"Excluir"

Return aRotina