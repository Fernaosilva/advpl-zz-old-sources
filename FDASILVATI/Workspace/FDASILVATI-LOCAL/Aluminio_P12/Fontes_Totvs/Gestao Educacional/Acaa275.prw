#INCLUDE "ACAA275.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA275  ³ Autor ³ Flavia Monzano        ³ Data ³ 08/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Tipos de Rateios                               ³±±
±±³          ³                                                            ³±±
±±³          ³ Permite o cadastro dos Tipos de Rateios para utilizacao    ³±±
±±³          ³ no calculo orcamentario do Curso Vigente.				  ³±±
±±³          ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Acaa275()

Private aRotina 	:= 	{ 	{ STR0002, "AxPesqui" , 0, 1},; 	//"Pesquisar"
						  	{ STR0003, "ACA275Man", 0, 2},; 	//"Visualizar"
					  	  	{ STR0004, "ACA275Man", 0, 3},; 	//"Incluir"
					  	  	{ STR0005, "ACA275Man", 0, 4},; 	//"Alterar"
					  	  	{ STR0006, "ACA275Man", 0, 5},; 	//"Excluir"
					  	  	{ STR0007, "ACA275Man", 0, 6} }  	//"Replicar"    		
					  	  	
Private aPosObj   		:= {}   
Private aInfo     		:= {} 
Private aObjects  		:= {}     
Private aSizeAut  		:= MsAdvSize() 
Private aSize	  		:= MsAdvSize(,.F.,430)         
Private cNomeCadastro 	:= STR0001 //"Tipos de Rateios"

AAdd( aObjects, { 100, 20, .T., .F. } )
AAdd( aObjects, { 100, 100, .T., .T. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 } 

aPosObj := MsObjSize( aInfo, aObjects ) 

mBrowse( 6, 1,22,75,"JHB",,,,,,)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA275Man  ³ Autor ³ Flavia Monzano       ³ Data ³ 08/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de Manutencao do Cadastro de Rateios.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA275Man(cAlias,nReg,nOpc)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                   ³±±
±±³          ³ nReg  = Numero do registro                                 ³±±
±±³          ³ nOpc  = Opcao selecionada                                  ³±±
±±³          |                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA275                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Aca275Man(cAlias,nReg,nOpc)
Local oDlg                        	// Janela de Dados      
Local nInd                          // Utilizado no For-Next
Local nOpca  := 0  					// Recebe o valor de saida da DIALOG - Quando "1" operacao foi confirmada.
Local lDup   := ( nOpc == 6 )      // Identifica se a opcao "Duplicar"
                    
Private aTela[0][0]
Private aGets[0]   
Private aHeader[0]    
Private aCols := {}
Private oGetD 

//*****************************************************************************************************************
//Cria variaveis de memoria e gera o aHeader do arquivo JAH(Cursos)
//*****************************************************************************************************************
RegToMemory(cAlias, nOpc == 3)

//*****************************************************************************************************************
//Gera o aHeader para os campos da GetDados - Itens de Rateios
//*****************************************************************************************************************
SX3->( dbSetOrder(1) )
SX3->( dbSeek("JGU") )
While SX3->( !Eof() .And. X3_ARQUIVO == "JGU" )
	
	If X3USO(SX3->X3_USADO) .And. ( cNivel >= SX3->X3_NIVEL )

		Aadd( aHeader,{ alltrim( X3Titulo() )	,;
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

//*****************************************************************************************************************
//Gera o aCols para os campos da GetDados - Tipos de Rateios
//*****************************************************************************************************************
JGU->(dbSetOrder(1))
If JGU->(dbSeek(xFilial("JGU") + M->JHB_CODRAT))
	
	While JGU->JGU_FILIAL + JGU->JGU_CODRAT == xFilial("JGU")+ M->JHB_CODRAT .and. JGU->( !eof() )
		
		AADD(aCols,Array(Len(aHeader)+1))
			
		For nInd := 1 To Len(aHeader)      
			
			if aHeader[nInd,10] == "V"
				aCols[Len(aCols)][nInd] := CriaVar( Alltrim(aHeader[nInd,2]) )
			else
				aCols[Len(aCols)][nInd] := JGU->( FieldGet(FieldPos(Alltrim(aHeader[nInd,2]))) )
			endif
			
		Next nInd
			
		//*********************************************************************************************************
		//Atribui .F. para a coluna que identifica a linha deletada.
		//*********************************************************************************************************
		aCols[Len(aCols)][Len(aHeader)+1] := .F.
		
		JGU->( dbSkip() )
			
	EndDo	  

Else

	aCols     := Array( 1, Len(aHeader) +  1 )
	
	For nInd := 1 To Len(aHeader)      
		
		If	AllTrim(aHeader[nInd,2]) == "JGU_ITEM"
			aCols[1][nInd] := "01"
		Else	
			aCols[Len(aCols)][nInd] := Iif (aHeader[nInd,8] <> "D",  CriaVar( Alltrim(aHeader[nInd,2]) ), dDataBase )
		Endif
		
	Next nInd	
	
	//*********************************************************************************************************
	//Atribui .F. para a coluna que identifica a linha deletada.
	//*********************************************************************************************************
	aCols[Len(aCols)][Len(aHeader)+1] := .F.
	
Endif

//*****************************************************************************************************************
//Tratamento para Opcao "Duplicar"
//*****************************************************************************************************************
If lDup
	nOpc := 3
	M->JHB_CODRAT := CriaVar( Alltrim("JHB_CODRAT") )
Endif

DEFINE MSDIALOG oDlg TITLE cNomeCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	EnChoice( cAlias, nReg, nOpc,,,,, aPosObj[1],, , , , , , ,.T. )
    oGetD := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"ACA275LOk","ACA275TOk","+JGU_ITEM",.T.,,,,)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. oGetd:TudoOk(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()},,) 

//******************************************************************************************************************
//Quando clicado no Botao CONFIRMAR.
//******************************************************************************************************************
If nOpca == 1

	ACA275Grava(nOpc)

Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA275Grava³ Autor ³ Flavia Monzano       ³ Data ³ 08/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de Gravacao das Tabelas (Rateios / Itens de Rateios)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA275Man(nOpc)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc  = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA275                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA275Grava(nOpc)
Local nInd		// Utilizado no For-Next

//*****************************************************************************************************************
//Quando Inclusao
//*****************************************************************************************************************
If nOpc == 3
	    
	JHB->(dbSetOrder(1))
	JHB->( RecLock( "JHB", .T. ) )	
//*****************************************************************************************************************
//Quando Alteracao
//*****************************************************************************************************************
Elseif nOpc == 4
	                 
	JHB->(dbSetOrder(1))
	JHB->( RecLock( "JHB", .F. ) )	   

//*****************************************************************************************************************
//Quando Exclusao
//*****************************************************************************************************************
Else
	
	ACA275DEL ()                         
	Return .T.
	
Endif

//*****************************************************************************************************************
//Gravacao dos Campos na Tabela JHB - Rateios
//*****************************************************************************************************************
JHB->JHB_FILIAL := xFilial("JHB")	
JHB->JHB_CODRAT := M->JHB_CODRAT
JHB->JHB_DESRAT := M->JHB_DESRAT     		
JHB->( msUnlock() )

//*****************************************************************************************************************
//Gravacao dos Campos na Tabela JGU - Itens do Rateio
//*****************************************************************************************************************

JGU->(dbSetOrder(1))
For nInd := 1 To Len(aCols)
                                    
	If JGU->(dbSeek(xFilial("JGU") + M->JHB_CODRAT + aCols[nInd][1]))
		JGU->( RecLock( "JGU", .F. ) )	        
		
		If GDDeleted(nInd)
			JGU->( dbDelete() )
			JGU->( MsUnLock() )		   
			Return .T.
		Endif     
		                  
	Else
		JGU->( RecLock( "JGU", .T. ) )
	Endif
		
	JGU->JGU_FILIAL := xFilial("JGU")
   	JGU->JGU_CODRAT := M->JHB_CODRAT
	JGU->JGU_ITEM   := GDFieldGet("JGU_ITEM", nInd)   
	JGU->JGU_DESITE := GDFieldGet("JGU_DESITE", nInd)   		  	
	JGU->JGU_FORPRE := GDFieldGet("JGU_FORPRE", nInd)     	    
	JGU->JGU_FORREA := GDFieldGet("JGU_FORREA", nInd)     	    			
	JGU->JGU_FORPRO := GDFieldGet("JGU_FORPRO", nInd)     	    			
	JGU->( msUnlock() )
				
Next nInd	

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA275Del  ³ Autor ³ Flavia Monzano       ³ Data ³ 08/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de validacao e exclusao de Rateios.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA275                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA275Del()
Local lRet := .T.      		// Variavel de Retorno
Local cArea := GetArea()	// Armazena a Area Atual

dbSelectArea("JAH") 		// Curso Vigente
dbSetOrder(5)       		// Ordem: Codigo de Rateio

//******************************************************************************************************************
//Verifica a existencia do registro no cadastro de Cursos Vigentes x Rateios, nao permitindo a exclusao.
//******************************************************************************************************************
If MsSeek(xFilial('JAH')+M->JHB_CODRAT, .F.)
   	//**************************************************************************************************************
	// Help- Este registro nao pode ser excluido pois foi encontrado relacao deste no cadastro de Curso Vigente x Rateios. 
	//**************************************************************************************************************
	Help(' ',1,'ACAA275_01')
	lRet := .F.

Endif                            

//******************************************************************************************************************
//Se puder Excluir, ou seja, lRet = .T.
//******************************************************************************************************************
If lRet == .T.     

	Begin Transaction               
	
	JGU->( dbSetOrder( 1 ) )
   	JGU->( dbSeek( xFilial("JGU")+M->JHB_CODRAT) )
	While JGU->( !eof() .and. JGU_FILIAL+JGU_CODRAT == xFilial("JGU")+M->JHB_CODRAT )
		JGU->( RecLock("JGU",.F.) )
		JGU->( dbDelete() )
		JGU->( MsUnLock() )		
		JGU->( dbSkip() )
	End              

	JHB->( dbSetOrder( 1 ) )
	If JHB->( dbSeek( xFilial("JHB")+M->JHB_CODRAT) )
		JHB->( RecLock("JHB",.F.) )
		JHB->( dbDelete() )
		JHB->( MsUnLock() )		
	End              
		
	End Transaction	
	
Endif

//**************************************************************************************************************
// Restaura a Area
//**************************************************************************************************************
RestArea(cArea)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA275TOk³ Autor ³ Flavia Monzano        ³ Data ³ 13/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Todas as Linhas da Getdados   						 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA275TOk()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA275		    										 ³±±
.±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA275TOk()
Local nCont := 0 		// Contador de Linhas da aCols
Local lRet  := .T.   	// Variavel de Retorno
Local nInd 	:= 0  		// Utilizado no For-Next

//******************************************************************************************************************
//Se puder Excluir, ou seja, lRet = .T.
//******************************************************************************************************************
For nInd := 1 To Len(aCols)
	If !ACA275LOk(nInd)
		lRet := .F.
		Exit                                      	
	Endif
Next nInd

aEval( aCols, {|x| if( !x[len(x)], nCont++, nil ) } )

if nCont == 0
	//**************************************************************************************************************
	// Help- Cadastrar os Itens de Rateios
	//**************************************************************************************************************
  	Help(' ',1,'ACAA275_02')   
	lRet := .F.
endif

Return lRet  

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA275TOk³ Autor ³ Flavia Monzano        ³ Data ³ 13/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linhas da Getdados   								 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA275TOk()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA275		    										 ³±±
.±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA275LOk()
Local lRet 		:= .T.              	// Variavel de Retorno
Local cArea 	:= GetArea()           	// Armazena a Area Atual
Local cQuery 	:= ""     				// Variavel para Query no BD
Local cArqTrb   := CriaTrab(Nil, .F.)  // Variavel que recebera o retorno da Query

//******************************************************************************************************************
//Na Delecao da Linha, verificar a existencia do registro no cadastro de Cursos Vigentes x Rateios, nao permitindo a exclusao.
//******************************************************************************************************************
If GDDeleted(n)
	
	cQuery := "select count( JGV_ITEM ) QTDE"
	cQuery += "  from "+RetSQLName("JGV") + " JGV , " + RetSQLName("JAH") + " JAH , " + RetSQLName("JHB") + " JHB "
	cQuery += "  where JGV.JGV_FILIAL = '" + xFilial("JGV") + "' "
	cQuery += "  and JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
	cQuery += "  and JHB.JHB_FILIAL = '" + xFilial("JHB") + "' "
	cQuery += "  and JAH.JAH_CODRAT = '" + M->JHB_CODRAT + "' "
	cQuery += "  and JGV.JGV_ITEM = '" + GDFieldGet("JGU_ITEM") + "' "
	cQuery += "  and JAH.JAH_CODIGO = JGV.JGV_CODCUR "
	cQuery += "  and JHB.JHB_CODRAT = JAH.JAH_CODRAT "
	cQuery += "  and JGV.D_E_L_E_T_ <> '*' "
	cQuery += "  and JHB.D_E_L_E_T_ <> '*' "
	cQuery += "  and JAH.D_E_L_E_T_ <> '*' "
	cQuery := ChangeQuery( cQuery )
						
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
	TCSetField( cArqTrb, "QTDE", "N", 10, 0 )
					
	lRet := ( (cArqTrb)->QTDE = 0 )
		
	(cArqTrb)->( dbCloseArea() )

Endif

If !lRet
	//**************************************************************************************************************
	// Help- Este registro nao pode ser excluido pois foi encontrado relacao deste no cadastro de Curso Vigente x Rateios. 
	//**************************************************************************************************************
	Help(' ',1,'ACAA275_01')
Endif                    

//**************************************************************************************************************
// Restaura a Area
//**************************************************************************************************************
RestArea(cArea)     

Return lRet