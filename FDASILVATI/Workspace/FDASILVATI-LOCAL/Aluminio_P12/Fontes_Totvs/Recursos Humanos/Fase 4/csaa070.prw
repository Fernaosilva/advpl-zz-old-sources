#include "dbtree.ch"
#include "Protheus.ch"
#include "font.ch"
#include "colors.ch"
#INCLUDE "CSAA070.CH" 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o      ³ CSAA070     ³ Autor ³ Cristina Ogura     ³ Data ³ 15.03.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o   ³ Cadastro das Tabelas Salariais                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe     ³ CSAA070                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data     ³ BOPS ³  Motivo da Alteracao    	                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Kelly S.    ³ 10/04/06 ³------³ Manter historico das tabelas de acordo   ³±±
±±³            ³          ³------³ com configuracao do parametro MV_HISTSAL.³±±
±±³Kelly S.    ³ 10/06/06 ³------³ Tratar campos adicionados pelo usuario.  ³±±
±±³Tania       ³14/11/2006³107227³ Ajustes do Fonte para o Proj. SIGAORG.   ³±±
±±³Luiz Gustavo|03/01/2007³Melhor³ Inclusao da funcao MenuDef() para versao ³±±  
±±³      	   ³----------³------³  9.12.                                   ³±± 
±±³Marcos Kato ³16/06/2008³------³ Ajuste no fonte referente a funcao       ³±± 
±±³      	   ³----------³------³ GDMONTAHEADER para considerar os campos  ³±±   
±±³      	   ³----------³------³ Virtuais. Incluido no setimo parametro o ³±± 
±±³      	   ³----------³------³ valor .T. - Release 1.2					³±±    
±±³Francisco Jr³14/12/2009³029756| Compatibilizar fonte para versao Corpora-|±± 
±±³            ³          ³  2009| tiva.                                    |±±
±±³Rodrigo L.  |04/01/11³000000295732010³Ajuste de rotinas dos módulos p/   ³±± 
±±³            ³--------³---------------³atender a Nova Interface Totvs 11  ³±±
±±³            ³--------³---------------³utilizando a função MsAdvSize(p/   ³±±
±±³            ³--------³---------------³flexibilidade da tela de acordo    ³±± 
±±³            ³--------³---------------³com a resolução). E reescrita das  ³±±
±±³            ³--------³---------------³janelas que ainda possuem Barra    ³±±
±±³            ³--------³---------------³de botões, para utilização da      ³±±
±±³            ³--------³---------------³Enchoicebar. 			  		    ³±± 
±±³Claudinei S.|10/05/12³         TEZBTJ³Ajuste p/ preenchimento dos campos ³±± 
±±³            ³        ³               ³RB6_COEFIC/VALOR na tabela salarial³±±
±±³Fabio G    .|01/08/12³         TFMPS7³Ajuste para Preenchimento Automa-  ³±± 
±±³            ³        ³               ³tico em Gerar Tabela Salarial.     ³±±
±±³Nivia F    .|16/10/13³ PRJ. M_RH001  ³-Tratar as faixas como alfanumerico³±± 
±±³            ³        ³ REQ. 001851   ³para o GSP.                        ³±±
±±³Ademar Jr.  |11/03/14³ PRJ. M_RH001  ³-Inibido alguns campos para melhor ³±± 
±±³            ³        ³ REQ. 002100   ³ apresentacao para o GSP.          ³±±
±±³João Balbino|22/01/15³ 			TRJYNN³-Correção da rotina de montagem do³±± 
±±³            ³        ³ 				  ³ acols.	                           ³±±
±±³João Balbino|29/01/15³ 			TRMLRA³-Correçã do visualização do acols ³±± 
±±³            ³        ³ 				  ³     	                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CSAA070()

Private aIndexRBR	:= {}		
Private bFiltraBrw 	:= {|| Nil}	   			// Variavel para Filtro
Private	aAC 		:= {STR0001,STR0002}	//"Abandona"###"Confirma"

// variavel que define se mantem historico das alteracoes na tabela salarial
Private lHistorico	:= Iif( Getmv("MV_HISTSAL",,"2") = "1", .T., .F.) 

Private cCpoFaixa	:= Getmv("MV_CPOFAI",,"")

Private aRotina := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina
						
Private cCadastro 	:= OemtoAnsi(STR0008)	//"Cadastro das Tabelas Salariais"



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³O parametro MV_GSPUBL = "2" identifica que eh GSP-Caixa. Se existir o³
//³parametro MV_VDFLOGO eh porque eh GSP-MP (novo modelo de GSP).       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Private cGsPubl := SuperGetMv("MV_GSPUBL",,"1")
If cGsPubl == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
   cGsPubl := "3"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("RBR")
dbSetOrder(1)
dbGotop()  

mBrowse(6, 1, 22, 75, "RBR",, , , , , fUsaCor() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o filtro utilizando a funcao FilBrowse                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
EndFilBrw("RBR",aIndexRBR)

dbSelectArea("RBR")
dbSetOrder(1)

dbSelectArea("RB6")
dbSetOrder(1)

dbSelectArea("SX3")
dbSetOrder(1)

dbSelectArea("SQ3")
dbSetOrder(1)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Cs070Rot ³ Autor ³ Cristina Ogura        ³ Data ³ 13.03.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina que trata as funcoes para a Tabela Salarial         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Cs070Rot(cExpC1,nExpN1,nExpN2)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Cs070Rot(cAlias,nReg,nOpc)

// Variaveis Locais do programa
Local nX
Local cCampo		:= ""
Local cAplicada		:= ""

// Variaveis Locais para MSDialogs
Local oDlgMain
Local o1Group
Local oFont
Local nOpca 		:= 0
Local lRet			:= .F.
Local bSet15		:= {||}
Local bSet24		:= {||}
Local aButtons  	:= {}
Local lCsDel		:= If( nOpc = 2 .Or. nOpc = 5 , .F. , .T. )

// Variaveis para Dimensionar Tela
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aGDCoord		:= {}       
	
// Variaveis Privadas do programa
Private nOpcx			:= nOpc
Private aCols			:= {}
Private aHeader			:= {}
Private aAlter			:= {}
Private aRBRCols		:= {}
Private aRBRHeader		:= {}
Private aRBRFields		:= {}
Private aRBRVisual		:= {}
Private aRBRVirtual		:= {}
Private aRBRAltera		:= {}
Private aRBRNotAlt		:= {}
Private aRB6Novos		:= {}
Private aCpoNivel		:= {}
Private aCpoFaixa		:= {}
Private aNaoUtil 		:= {	"RB6_FILIAL" 	, ;
								"RB6_TABELA" 	, ;
    	               			"RB6_DESCTA" 	, ;       
	        	           		"RB6_TIPOVL" 	, ;
    	        	       		"RB6_FAIXA"  	, ;                 
        	        	   		"RB6_DTREF"    	}  

Private cGrupoDe   		:= ""
Private cGrupoAt		:= ""
Private nNrNivel		:= 0
Private nTpVl   		:= 0
Private nNrFaixa		:= 0                 
Private nQual			:= 0
Private nPtos			:= 0
Private nUsaPto			:= 0

Private cTabela			:= ""
Private cDescTab		:= ""
Private cTipo			:= ""
Private nValRef 		:= 0
Private cNivel1			:= ""
Private dDataRef		:= Date()

// Variaveis Privadas para MSDialogs
Private oDlg
Private oEnchoice
Private oGet


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o filtro utilizando a funcao FilBrowse                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
EndFilBrw("RBR",aIndexRBR)
aIndexRBR := {}
dbGoto(nReg)
                                             			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apresenta tela inicial de criacao de tabela                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 3	// Inclusao  

/*                                      	
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aAdvSize[5] 	:= (aAdvSize[5]/100) * 60 
	aAdvSize[6] 	:=  (aAdvSize[6]/100) * 47
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
	aAdd( aObjCoords , { 050 , 050 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
	                                       
	DEFINE MSDIALOG oDlgMain FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL //"Parƒmetro "
	
		@ aObjSize[1,3]*0.25,aObjSize[1,4]*0.01 GROUP o1Group TO aObjSize[1,3]+57, aObjSize[1,4]*0.37 PIXEL OF oDlgMain 
		@ aObjSize[1,3]-10,  aObjSize[1,4]*0.013 SAY OemtoAnsi(STR0009)	SIZE 150,15 OF oDlgMain PIXEL 	//"Defina como sera a Tabela Salarial para sua"
		@ aObjSize[1,3],     aObjSize[1,4]*0.013 SAY OemtoAnsi(STR0010)	SIZE 150,15 OF oDlgMain PIXEL 	//"empresa.                                   "
		@ aObjSize[1,3]+10,  aObjSize[1,4]*0.013 SAY OemtoAnsi(STR0011)	SIZE 150,15 OF oDlgMain PIXEL 	//"Selecione INFORMADA quando todos os dados "	
		@ aObjSize[1,3]+20,  aObjSize[1,4]*0.013 SAY OemtoAnsi(STR0012)	SIZE 150,15 OF oDlgMain PIXEL 	//"serao digitados ou CALCULADA POR PONTOS   "	
		@ aObjSize[1,3]+30,  aObjSize[1,4]*0.013 SAY OemtoAnsi(STR0013)	SIZE 150,15 OF oDlgMain PIXEL 	//"quando desejar que o sistema calcule os   "					
		@ aObjSize[1,3]+40,  aObjSize[1,4]*0.013 SAY OemtoAnsi(STR0014)	SIZE 150,15 OF oDlgMain PIXEL 	//"pontos a serem distribuidos na tabela.  "					
		
		@ aObjSize[1,3]-5, aObjSize[1,4]*0.375 BUTTON STR0015	SIZE 75,11 OF oDlgMain PIXEL ACTION (nQual:=1,If(Cs070Perg(),(lRet:=.T.,oDlgMain:End()),))	//"INFORMADA"
		@ aObjSize[1,3]+15, aObjSize[1,4]*0.375 BUTTON STR0016	SIZE 75,11 OF oDlgMain PIXEL ACTION (nQual:=2,If(Cs070Perg(),(lRet:=.T.,oDlgMain:End()),))	//"CALCULADA POR PONTOS"	
		@ aObjSize[1,3]+35, aObjSize[1,4]*0.375 BUTTON STR0017	SIZE 75,11 OF oDlgMain PIXEL ACTION (nOpca:=1,lRet:=.T.,oDlgMain:End()) 						//"SAIR"
			
	ACTIVATE MSDIALOG oDlgMain CENTERED VALID lRet  
	
	If nOpca == 1		
		Eval(bFiltraBrw)
		dbGoBottom()
		Return Nil
	EndIf	
EndIf      

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Dados para Enchoice - RBR                   				³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

aRBRHeader := RBR->( GdMontaHeader( NIL , @aRBRVirtual , @aRBRVisual , NIL , {"RBR_FILIAL"},,.T. ) )

aRBRNotAlt := { "RBR_TABELA" , "RBR_DTREF" , "RBR_VLREF" }

For nX := 1 To Len( aRBRHeader )
	aAdd( aRBRFields , aRBRHeader[ nX , 02 ] )
	If ( nOpcx == 3 ) .or. ( nOpcx == 4 .and. aScan(aRBRNotAlt, {|x| x == aRBRHeader[ nX , 02 ] }) == 0 )
		aAdd( aRBRAltera , aRBRFields[ nX ] )
	EndIf
	IF nOpcx == 3 // inclusao
		&( "M->"+aRBRHeader[ nX , 02 ] ) := CriaVar( aRBRHeader[ nX , 02 ] )
	Else
		&( "M->"+aRBRHeader[ nX , 02 ] ) := RBR->( &( aRBRHeader[ nX , 02 ] ) )
	EndIf
Next nX

If nOpcx == 3		// Inclusao
	M->RBR_TABELA	:= GetSx8Num("RB6","RB6_TABELA")
	M->RBR_DESCTA	:= CriaVar("RBR_DESCTA")
	M->RBR_APLIC	:= "2"
	cAplicada		:= oEmToAnsi(STR0081)
	Do Case
		Case nTpVl == 1 .AND. nPtos	== 1  
			M->RBR_TIPOVL := 1	//Exatos / Nivel			
						 
		Case nTpVl == 2 .AND. nPtos	== 1
			M->RBR_TIPOVL := 2	//Intervalo / Nivel

		Case nTpVl == 1 .AND. nPtos	== 2
			M->RBR_TIPOVL := 3	//Exatos / Faixa

		Case nTpVl == 2 .AND. nPtos	== 2
			M->RBR_TIPOVL := 4	//Intervalo / Faixa				
	EndCase
Else
	M->RBR_TABELA	:= RBR->RBR_TABELA
	M->RBR_DESCTA	:= RBR->RBR_DESCTA	
	M->RBR_APLIC	:= RBR->RBR_APLIC
	cAplicada		:= If ( M->RBR_APLIC == "1" , oEmToAnsi(STR0080) , oEmToAnsi(STR0081) )
	nValRef			:= RBR->RBR_VLREF
	nUsaPto			:= RBR->RBR_USAPTO
	Do Case
		Case RBR->RBR_TIPOVL == 1	//Exatos / Nivel
			nTpVl	:= 1
			nPtos	:= 1			 
		Case RBR->RBR_TIPOVL == 2	//Intervalo / Nivel
			nTpVl	:= 2
			nPtos	:= 1					
		Case RBR->RBR_TIPOVL == 3	//Exatos / Faixa
			nTpVl	:= 1
			nPtos	:= 2					
		Case RBR->RBR_TIPOVL == 4	//Intervalo / Faixa				
			nTpVl	:= 2
			nPtos	:= 2		
	EndCase
	M->RBR_TIPOVL	:= nTpVl
	nNrFaixa:= Cs070Faixa(RBR->RBR_TABELA,RBR->RBR_DTREF)
EndIf        

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Dados para GetDados - RB6                   				³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

// Monta aHeader
Cs070Header()

// Monta aCols
Cs070aCols()

//Campos que podem ser alterados 
Cs070Alter(@aAlter,.T.)
                         
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as dimensoes do objeto								         ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }					 
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
aGdCoord		:= { (aObjSize[1,1]+35), (aObjSize[1,2]+3)	, (aObjSize[1,3]-5), (aObjSize[1,4]-5) }	

DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
DEFINE MSDIALOG oDlg TITLE OemToAnsi( cCadastro ) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL

	oEnchoice	:= MsmGet():New( 	"RBR"		,;   	// 01 -> tabela a consultar
								 	nReg		,;		// 02 -> Nro do Recno do Registro
								  	nOpc		,;		// 03 -> Tipo de operacao
								  	NIL			,;		// 04 ->
								  	NIL			,;		// 05 ->
								  	NIL			,; 		// 06 ->
								  	aRBRFields	,;		// 07 -> campos editaveis
								  	aObjSize[1]	,;      // 08 -> posicao da Enchoice na tela
								  	aRBRAltera	,;		// 09 -> campos que permitem alteracao
								  	NIL			,;		// 10 ->
								  	NIL			,;		// 11 ->
								  	NIL			,;		// 12 -> funcao para validacao da Enchoice
								  	oDlg		,;		// 13 -> objeto
								  	NIL			,;		// 14 ->
								  	.T.			 ;		// 15 ->
								)						// funcao da biblioteca LIB
	
	// APLICADA / NAO APLICADA
	@ aGdCoord[1]+30 ,  aGdCoord[2] GROUP oGroup TO aGdCoord[1]+45 , aGdCoord[4]-5	LABEL ""	OF oDlg PIXEL
	@ aGdCoord[1]+35 ,  aGdCoord[2] + 200		 SAY cAplicada		SIZE 150,10					OF oDlg PIXEL FONT oFont

	oGet := MsNewGetDados():New(	aGdCoord[1]+80							,;
				 					aGdCoord[2]	 							,;
									aGdCoord[3]-5							,;
									aGdCoord[4]-5							,;
									If(nOpc != 2 .and. nOpc != 5, ;
										GD_INSERT+GD_UPDATE+GD_DELETE,0)	,; // controle do que podera ser realizado na GetDado - nstyle
									"Cs070Ok"								,;
									"Cs070TOk"								,;
									"+RB6_NIVEL"							,;
									aAlter									,;
									0										,;
									99999 									,;
									Nil										,;
									Nil										,;
									lCsDel									,;
									oDlg									,;
								    aHeader									,;
								    aCols				 					)
	oGet:oBrowse:bGotFocus := { || CabecOK() }
								
	bSet15		:= {|| nOpca := 1,If(Cs070TOk(nOpcx),oDlg:End(),Nil)}
	bSet24		:= {|| nOpca := 2,oDlg:End()}
      
	aButtons	:=	{;
						{"AUTOM"  ,{||Cs070Autom(nOpc)} ,OeMToAnsi(STR0026),OemToAnsi(STR0035)},;	//"Preenchimento Automatico"#"Preencher"
						{"RECALC" ,{||Cs070Reaj(nOpc)}  ,OeMToAnsi(STR0066),OemToAnsi(STR0067)} ;	//"Reajustar Tabela"#"Reajuste"
					}

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 , NIL , aButtons ) CENTERED

If 	nOpca == 1 	// Confirma

	If nOpcx = 3 .Or. nOpcx = 4		// inclusao ou alteracao
		Begin Transaction
			If nOpcx == 3				// Inclusao
				If __lSX8
					ConfirmSX8()
				EndIf
			EndIf	
			Cs070Grava()
			EvalTrigger()
		End Transaction

	ElseIf nOpcx = 5 	 			// exclusao
		Begin Transaction
			Cs070Delete()
		End Transaction
	EndIf

Else 

	If nOpcx == 3		//Inclusao
		If ( __lSx8 )
			RollBackSx8()
		EndIf
	EndIf	

EndIf	  

Eval(bFiltraBrw)
dbGoto(nReg)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Cs070Grava  ³ Autor ³ Kelly Soares       ³ Data ³ 28.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava dados na tabela RBR								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Cs070Grava()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Cs070Grava()

Local cChave	:= ""
Local lInclusao	:= ( nOpcx == 3 )
Local lNovaChave
                         
If lHistorico    // Se Mantem Historico Salarial
	cChave := xFilial("RBR")+M->RBR_TABELA+DTOS(M->RBR_DTREF)
Else
	cChave := xFilial("RBR")+M->RBR_TABELA
Endif

DbSelectArea("RBR")
DbSetOrder(1)
lNovaChave := ( nOpcx == 4 .and. !DbSeek(cChave) )
If 	lInclusao .or. lNovaChave
	RecLock("RBR",.T.)
	RBR->RBR_FILIAL := xFilial("RBR")
	RBR->RBR_TABELA := M->RBR_TABELA
	If ( lNovaChave , M->RBR_APLIC := "2" , NIL )
Else
	RecLock("RBR",.F.)
Endif

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Grava dados principais da tabela - RBR                   	³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
RBR->RBR_DESCTA := M->RBR_DESCTA
RBR->RBR_DTREF  := M->RBR_DTREF
RBR->RBR_VLREF	:= M->RBR_VLREF
RBR->RBR_USAPTO := nUsaPto
RBR->RBR_APLIC  := M->RBR_APLIC
RBR->RBR_TIPOVL := M->RBR_TIPOVL
If cGsPubl == "3"  			//Gestao Publica  
	RBR->RBR_SIMBOL := M->RBR_SIMBOL
	RBR->RBR_TABINI := M->RBR_TABINI
EndIf

FKCOMMIT()

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Grava niveis e faixas da tabela - RB6                   	³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
fRB6Grava()

RBR->( MsUnlock() )

Return                  

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Cs070Delete ³ Autor ³ Cristina Ogura      ³ Data ³ 15.03.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que apaga todos os dados da Tabela                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Cs070Delete()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAA070                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Cs070Delete() 

Local lChkDelOk := .T.

dbSelectArea("RBR")
dbSetOrder(1)
If dbSeek(xFilial("RBR")+M->RBR_TABELA+DTOS(M->RBR_DTREF))

	lChkDelOk  := ChkDelRegs("RBR"	,;	//01 -> Alias do Arquivo Principal
							Nil		,;	//02 -> Registro do Arquivo Principal
							Nil		,;	//03 -> Opcao para a AxDeleta
							Nil		,;	//04 -> Filial do Arquivo principal para Delecao
							Nil		,;	//05 -> Chave do Arquivo Principal para Delecao
							Nil		,;	//06 -> Array contendo informacoes dos arquivos a serem pesquisados
							Nil		,;	//07 -> Mensagem para MsgYesNo
							Nil		,;	//08 -> Titulo do Log de Delecao
							Nil 	,;	//09 -> Mensagem para o corpo do Log
							Nil	 	,;	//10 -> Se executa AxDeleta
							Nil		,;	//11 -> Se deve Mostrar o Log
							Nil		,;	//12 -> Array com o Log de Exclusao
							Nil		,;	//13 -> Array com o Titulo do Log
							Nil		,;	//14 -> Bloco para Posicionamento no Arquivo
							Nil		,;	//15 -> Bloco para a Condicao While
							Nil		,;	//16 -> Bloco para Skip/Loop no While
							.T.		,;	//17 -> Verifica os Relacionamentos no SX9
							Nil  	)	//18 -> Alias que nao deverao ser Verificados no SX9
	If !lChkDelOk
		Return Nil
	Endif

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Primeiro deleta os itens(RB6), depois deleta a tabela(RBR)	³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	dbSelectArea("RB6")
	dbSetOrder(3)
	If RB6->( dbSeek(xFilial("RB6")+M->RBR_TABELA+DTOS(M->RBR_DTREF)) )
	
		While RB6->( !Eof() ) .And. RB6->RB6_FILIAL+RB6->RB6_TABELA+DTOS(RB6->RB6_DTREF) == ;
									xFilial("RB6")+M->RBR_TABELA+DTOS(M->RBR_DTREF)
			RecLock("RB6",.F.)
				RB6->( dbDelete() )
			RB6->( MsUnlock() )
			RB6->( dbSkip()   )
		EndDo
	
	EndIf	

	RecLock("RBR",.F.)
		RBR->( dbDelete() )
	RBR->( MsUnlock() )
	
EndIf	

Return .T.


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Cs070Perg   ³ Autor ³ Cristina Ogura      ³ Data ³ 15.03.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que verifica as perguntas direcionado pelos BUTTONS  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Cs070Perg()		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAA070                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Cs070Perg()

Local lRet     := .F.

If nQual == 1			// Botao de Informado
	If Pergunte("CSA071") 
		nTpVl		:= mv_par01
		nNrFaixa	:= mv_par02
		nPtos		:= mv_par03
		nUsaPto	:= mv_par04
		lRet 		:= .T.
	EndIf	
ElseIf nQual == 2		// Botao de Calculado por pontos
	If Pergunte("CSA070")
		lRet 		:= .T.
		cGrupoDe	:= mv_par01
		cGrupoAt	:= mv_par02
		nNrNivel	:= mv_par03
		nTpVl		:= mv_par04
		nNrFaixa	:= mv_par05
		nPtos		:= mv_par06	
		nUsaPto		:= mv_par07
		If nNrNivel == 0
			Aviso(STR0022,STR0023,{STR0017})	//"Aviso"###"O Nivel da Tabela Salarial nao pode ser Zero."###"Sair"
			lRet := .F.
		EndIf
	EndIf		
EndIf

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Cs070Header  ³ Autor ³ Kelly Soares       ³ Data ³ 10.06.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta o aHeader de acordo com campos do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Cs070Header()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAA070                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Cs070Header()

Local nX
Local nY
Local nFaixas	:= 0
Local cValid	:= ""
Local cVDFFXSL:= Getmv("MV_VDFFXSL",,"01")

// Carrega campos do SX3 e separa em AGRUPADOS e NAO AGRUPADOS
// Agrupados:     COEFICIENTE, VALOR, PONTO MIN E MAX (POR FAIXA) E INDICADOS NO PARAMETRO MV_CPOFAI
// Nao Agrupados: DEMAIS CAMPOS

Cs070Campos(@aCpoNivel,@aCpoFaixa)

// Adiciona campos NAO AGRUPADOS no aHeader

For nX := 1 to len(aCpoNivel)
	If !(cGsPubl == "3")
		Aadd(aHeader,{aCpoNivel[nX,2],aCpoNivel[nX,3],aCpoNivel[nX,4],aCpoNivel[nX,5],aCpoNivel[nX,6],;
					  aCpoNivel[nX,7],aCpoNivel[nX,8],aCpoNivel[nX,9],aCpoNivel[nX,10],aCpoNivel[nX,11]} )
	
	ElseIf cGsPubl == "3" .And. !( aCpoNivel[nX,3] $ "RB6_CLASSE*RB6_DESCLA*RB6_ATUAL" )
		Aadd(aHeader,{aCpoNivel[nX,2],aCpoNivel[nX,3],aCpoNivel[nX,4],aCpoNivel[nX,5],aCpoNivel[nX,6],;
					  aCpoNivel[nX,7],aCpoNivel[nX,8],aCpoNivel[nX,9],aCpoNivel[nX,10],aCpoNivel[nX,11]} )
	EndIf
Next nX

// Adiciona campos AGRUPADOS no aHeader

If ( nOpcx != 3 ) .and. ( nTpVl == 2 )  // nTpVl: 1=Exatos, 2=Intervalo
	nFaixas := nNrFaixa / 2
Else
	nFaixas := nNrFaixa
EndIf

For nX := 1 To nFaixas

   
	If cGsPubl == "3"  			//Gestao Publica  
       _Faixa	:= " "+cVDFFXSL 	//Troca numerico por alfanumerico
       cVDFFXSL:= Soma1(cVDFFXSL,2)   
    Else
       _Faixa	:= STR(nX,3) 
    Endif

	For nY := 1 to len(aCpoFaixa)
	
		If "RB6_COEFIC" $ aCpoFaixa[nY][3] .And. !(cGsPubl == "3")
		
			If Empty(aCpoFaixa[nY][7])
				cValid := "fValidCoef()"
			Else			
				cValid := AllTrim(aCpoFaixa[nY,7]) + " .and. fValidCoef()"
			Endif

			Aadd( aHeader , {AllTrim(aCpoFaixa[nY,2])+_Faixa,aCpoFaixa[nY,3],aCpoFaixa[nY,4],aCpoFaixa[nY,5],;
			 				 aCpoFaixa[nY,6],cValid,aCpoFaixa[nY,8],aCpoFaixa[nY,9],aCpoFaixa[nY,10],aCpoFaixa[nY,11]} )
		
		ElseIf "RB6_VALOR" $ aCpoFaixa[nY][3]
		
			If Empty(aCpoFaixa[nY][7])
				cValid := "fValidVlr()"
			Else			
				cValid := AllTrim(aCpoFaixa[nY,7]) + " .and. fValidVlr()"
			Endif

			If nTpVl == 1 // Valores Exatos
				Aadd( aHeader , {oEmToAnsi(STR0065)+_Faixa,aCpoFaixa[nY,3],aCpoFaixa[nY,4],aCpoFaixa[nY,5],;
				 				 aCpoFaixa[nY,6],cValid,aCpoFaixa[nY,8],aCpoFaixa[nY,9],aCpoFaixa[nY,10],aCpoFaixa[nY,11]} )
			Else // Valores Por Intervalo
				Aadd( aHeader , {oEmToAnsi(STR0019)+_Faixa,aCpoFaixa[nY,3],aCpoFaixa[nY,4],aCpoFaixa[nY,5],; // Faixa De
				 				 aCpoFaixa[nY,6],cValid,aCpoFaixa[nY,8],aCpoFaixa[nY,9],aCpoFaixa[nY,10],aCpoFaixa[nY,11]} )
				Aadd( aHeader , {oEmToAnsi(STR0020)+_Faixa,aCpoFaixa[nY,3],aCpoFaixa[nY,4],aCpoFaixa[nY,5],;	// Faixa Ate
				 				 aCpoFaixa[nY,6],aCpoFaixa[nY,7],aCpoFaixa[nY,8],aCpoFaixa[nY,9],aCpoFaixa[nY,10],aCpoFaixa[nY,11]} )
			Endif

		ElseIf cGsPubl == "3" .And. !( aCpoFaixa[nY,3] $ "RB6_CLASSE*RB6_DESCLA*RB6_ATUAL" )
			Aadd( aHeader , {AllTrim(aCpoFaixa[nY,2])+_Faixa,aCpoFaixa[nY,3],aCpoFaixa[nY,4],aCpoFaixa[nY,5],;
			 				 aCpoFaixa[nY,6],aCpoFaixa[nY,7],aCpoFaixa[nY,8],aCpoFaixa[nY,9],aCpoFaixa[nY,10],aCpoFaixa[nY,11]} )
		
		Else
			Aadd( aHeader , {AllTrim(aCpoFaixa[nY,2])+_Faixa,aCpoFaixa[nY,3],aCpoFaixa[nY,4],aCpoFaixa[nY,5],;
			 				 aCpoFaixa[nY,6],aCpoFaixa[nY,7],aCpoFaixa[nY,8],aCpoFaixa[nY,9],aCpoFaixa[nY,10],aCpoFaixa[nY,11]} )
		Endif

	Next nY

Next nx	


Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Cs070Acols   ³ Autor ³ Kelly Soares       ³ Data ³ 10.06.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta o aCols de acordo com os dados da tabela RB6          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Cs070Acols()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAA070                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Cs070Acols()  

Local nI
Local nX       
Local nY      
Local nCont		:= 0
Local nNiveis	:= 0
Local nAcols	:= 0
Local nFaixas	:= 0
Local nMin		:= 1
Local nMax		:= 1
Local nUsado	:= len(aHeader)
Local cNivel	:= "" 
Local aPontos	:= {}
Local lSkip	:= .F.

If ( nOpcx != 3 ) .and. ( nTpVl == 2 ) // Por Intervalo
	nFaixas := nNrFaixa / 2
Else
	nFaixas := nNrFaixa
Endif

dbSelectArea("RB6")
dbSetOrder(3)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Visualizacao, Alteracao e Exclusao							³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

If dbSeek(xFilial("RB6")+M->RBR_TABELA+DTOS(M->RBR_DTREF))

    While !Eof() .And. RB6->RB6_FILIAL + RB6->RB6_TABELA + DTOS(RB6_DTREF) == ;
    					xFilial("RB6") + M->RBR_TABELA   + DTOS(M->RBR_DTREF)
	
		cNivel := RB6->RB6_NIVEL
		
		While !Eof() .and. RB6->RB6_FILIAL + RB6->RB6_TABELA + DTOS(RB6_DTREF)    + RB6->RB6_NIVEL == ;
      					   xFilial("RB6")  +   M->RBR_TABELA + DTOS(M->RBR_DTREF) + cNivel
				
			Aadd(aCols,Array(nUsado+1))	
			nAcols := Len(aCols)
			nCont  := 0
			lSkipe := .F.
		
			// Campos NAO AGRUPADOS
			For nX := 1 to len(aCpoNivel)			

				nCont++				

				If aCpoNivel[nX][11] == "V"
					aCols[nAcols][nCont] := CriaVar(aHeader[nX][2],.T.)
				Else
					aCols[nAcols][nCont] := &("RB6->" + aCpoNivel[nX][3])
				Endif				

			Next nX
						
			// Campos AGRUPADOS
			For nX := 1 to nFaixas		

				For nY := 1 to len(aCpoFaixa)												

					If nTpVl == 1   // Valores Exatos					

						nCont++

						aCols[nAcols][nCont] := &("RB6->" + aCpoFaixa[nY][3])					

					Else   // Por Intervalo 

						If "RB6_VALOR" $ aCpoFaixa[nY][3]

							nCont++		// Faixa De
						
							aCols[nAcols][nCont] := &("RB6->" + aCpoFaixa[nY][3])					
							
							DbSkip()

							nCont++		// Faixa Ate

							aCols[nAcols][nCont] := &("RB6->" + aCpoFaixa[nY][3])															
													
						Else
						
							nCont++
						
							aCols[nAcols][nCont] := &("RB6->" + aCpoFaixa[nY][3])					
													
						Endif
					
					Endif
					
				Next nY
				
				lSkip := .T.
				DbSkip()
			
			Next nX

			aCols[nAcols][nUsado+1] := .F.

			cNivel := RB6->RB6_NIVEL
			
			IF !lSkip
				DbSkip()
			ENDIF
				
		Enddo
		
		DbSkip()
	Enddo

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Inclusao														³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Else
	
	Do Case
		Case nQual == 1	// Informada
			nNiveis := 1
		Case nQual == 2	// Calculada
			aPontos := Cs070Ptos()
			nNiveis := len(aPontos)
	EndCase

	For nI := 1 to nNiveis

			Aadd(aCols,Array(nUsado+1))	
			nAcols := Len(aCols)
			nCont  := 0

			// Campos NAO AGRUPADOS
			For nX := 1 to len(aCpoNivel)			

				nCont++				

			    If ( "RB6_NIVEL" $ aCpoNivel[nX][3] )
			    
					aCols[nAcols][nCont] := StrZero(nI,2)
			    
			    ElseIf ( "RB6_PTOMIN" $ aCpoNivel[nX][3] ) .and. ( nQual == 2 )

					If 	nPtos == 2 .And. nTpVl == 1		// Ptos por faixa e tipo exato	
						aCols[nAcols][nCont] := aPontos[nMin][2]
						nMin ++
	    			Else
						aCols[nAcols][nCont] := aPontos[nI][2]
					EndIf					                

			    ElseIf ( "RB6_PTOMAX" $ aCpoNivel[nX][3] ) .and. ( nQual == 2 )

					If 	nPtos == 2 .And. nTpVl == 1		// Ptos por faixa e tipo exato	
						aCols[nAcols][nCont] := aPontos[nMax][3]
						nMax++
					Else
						aCols[nAcols][nCont] := aPontos[nI][3]
					EndIf	

				Else
					If nCont <= Len(aHeader)
						aCols[nAcols][nCont] := CriaVar(aHeader[nCont][2],.T.)
					EndIf
				Endif

			Next nX

			// Campos AGRUPADOS
			For nX := 1 to nFaixas

				For nY := 1 to len(aCpoFaixa)

					If nTpVl == 1   // Valores Exatos
						nCont++
						If nCont <= Len(aHeader)
							aCols[nAcols][nCont] := CriaVar(aHeader[nCont][2],.T.)			
						EndIf
						
					Else   // Por Intervalo 

						nCont++
						If nCont <= Len(aHeader)
							aCols[nAcols][nCont] := CriaVar(aHeader[nCont][2],.T.)			
						EndIf
						If "RB6_VALOR" $ aCpoFaixa[nY][3]

							nCont++
							If nCont <= Len(aHeader)
								aCols[nAcols][nCont] := CriaVar(aHeader[nCont][2],.T.)			
							EndIf
						Endif
					
					Endif
					
				Next nY

			Next nX
			
			aCols[nAcols][nUsado+1] := .F.			
	
	Next nI

EndIf	

Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Cs070Campos ³ Autor ³ Kelly Soares        ³ Data ³ 07.06.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna array com os campos do RB6 contidos no SX3          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAA070                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Cs070Campos(aCpoNivel,aCpoFaixa)

Local nX
Local nRegs	    := 0
Local nCont		:= 0
Local cOrdem	:= ""
Local cTab      := "RB6"
Local lGrupo	:= .F.

Local aCampos   := {}

Local aGrupo    := { "RB6_COEFIC" , "RB6_VALOR" }

Local aGrupoAux := {}

// Carrega campos que deverao ser agrupados junto com Coeficiente e Valor ( parametro MV_CPOFAI )
If ( !Empty(cCpoFaixa) , aGrupoAux := StrTokArr(cCpoFaixa,",") , NIL )

// Junta campos do parametro com COEFICENTE e VALOR
nRegs := len(aGrupoAux)
If nRegs > 0
	For nX := 1 to nRegs	
		aAdd( aGrupo , aGrupoAux[nX] )	
	Next nX
Endif				  

If nUsaPto != 1 // inibe pontos se optou por nao utilizar
	aAdd( aNaoUtil , "RB6_PTOMIN" )
	aAdd( aNaoUtil , "RB6_PTOMAX" )
	If cGsPubl == "3"
		aAdd( aNaoUtil , "RB6_CLASSE" )
		aAdd( aNaoUtil , "RB6_DESCLA" )
		aAdd( aNaoUtil , "RB6_ATUAL" )
	EndIf
ElseIf nPtos == 2  // Pontos por Faixa
	aAdd( aGrupo , "RB6_PTOMIN" )	
	aAdd( aGrupo , "RB6_PTOMAX" )	
Endif

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek(cTab)
While !Eof() .and. SX3->X3_ARQUIVO == cTab

	lGrupo := Ascan( aGrupo , { |x| x == AllTrim(SX3->X3_campo) } ) > 0

	// Array de campos agrupados deve comecar pelos campos inclusos pelo usuario,
	// e na sequencia os campos COEFICIENTE, VALOR, PONTO MIN E MAX
	
	If ( "RB6_COEFIC" $ SX3->X3_campo )
		cOrdem := "96"
	Elseif ( "RB6_VALOR" $ SX3->X3_campo )
		cOrdem := "97"		
	Elseif ( "RB6_PTOMIN" $ SX3->X3_campo ) .and. ( nPtos == 2 )
		cOrdem := "98"
	Elseif ( "RB6_PTOMAX" $ SX3->X3_campo ) .and. ( nPtos == 2 )
		cOrdem := "99"		
	Elseif lGrupo
		nCont++
		cOrdem := StrZero(nCont,2)
	Endif

	// Com excecao dos NAO UTILIZADOS, adiciona os campos do SX3 nas arrays aCpoFaixa - "agrupados" e aCpoNivel - "nao agrupados"
	
	If Ascan( aNaoUtil , { |x| x == AllTrim(SX3->X3_campo) } ) == 0
	
		aAdd( If ( lGrupo , aCpoFaixa , aCpoNivel ) 		, ;
				 { If ( lGrupo , cOrdem , SX3->X3_ordem )	, ; //[1]
 			       TRIM(X3Titulo())							, ; //[2]
			       SX3->X3_campo							, ; //[3]
			       SX3->X3_picture							, ; //[4]
			       SX3->X3_tamanho							, ; //[5]
			       SX3->X3_decimal							, ; //[6]
			       SX3->X3_valid							, ; //[7]
			       SX3->X3_usado							, ; //[8]
			       SX3->X3_tipo								, ; //[9]
			       SX3->X3_f3								, ; //[10]
			       SX3->X3_context 							} ) //[11]
		
	Endif
	
	DbSkip()

Enddo

// Ordena cada array pelo campo ORDEM
aSort( aCpoNivel ,,, {|x,y| x[1] < y[1] } )
aSort( aCpoFaixa ,,, {|x,y| x[1] < y[1] } )

Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Cs070Soma   ³ Autor ³ Cristina Ogura      ³ Data ³ 15.03.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que soma os acols da Getdados                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Cs070Soma (nExp1,aExp2)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nUsado : Tamanho do aheader                                 ³±±
±±³          ³aFaixa : Array com as faixas da tabela salarial             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAA070                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Cs070Soma(nUsado,cNivel1,aFaixa,aDados,nTipo,cClasse,cDesClas)

Local nAcols 	:= 0
Local nFaixa 	:= 0 
Local nCoefic	:= 0
Local nPos		:= 0
Local nCntFor	:= 0
Local nPosNiv 	:= GdFieldPos("RB6_NIVEL")    
Local nPosClas	:= GdFieldPos("RB6_CLASSE")
Local nPosDClas	:= GdFieldPos("RB6_DESCLA")
Local nPosCoef 	:= GdFieldPos("RB6_COEFIC")

Aadd(aCols,Array(nUsado+1))
nAcols := Len(aCols)

For nCntFor := 1 To Len(aHeader)

	If "VALOR" $ UPPER(aHeader[nCntFor][2]	)
		nFaixa ++
		nPos := Ascan(aFaixa,{|x| x[1] == StrZero(nFaixa,2)})
		If 	nPos > 0	
			aCols[nAcols][nCntFor]:= aFaixa[nPos][2]						
		EndIf
	ElseIf ( Alltrim(aHeader[nCntFor][2]) == "RB6_PTOMIN" ) .and. ( nUsaPto == 1 )
		If 	nTipo == 1
			aCols[nAcols][nCntFor] := aDados[1][2]
		Else
			nPos := Ascan(aDados,{|x| x[4] == StrZero(nFaixa,2)})
			If 	nPos > 0                                                     
				aCols[nAcols][nCntFor]:= aDados[nPos][2]						
			EndIf			
		EndIf	
	ElseIf ( Alltrim(aHeader[nCntFor][2]) == "RB6_PTOMAX" ) .and. ( nUsaPto == 1 )
		If 	nTipo == 1
			aCols[nAcols][nCntFor] := aDados[1][3]
		Else
			nPos := Ascan(aDados,{|x| x[4] == StrZero(nFaixa,2)})
			If 	nPos > 0                                                     
				aCols[nAcols][nCntFor]:= aDados[nPos][3]						
			EndIf			
		EndIf	
	ElseIf ( Alltrim(aHeader[nCntFor][2]) == "RB6_COEFIC" )
		nCoefic ++
		nPos := Ascan(aFaixa,{|x| x[1] == StrZero(nCoefic,2)})
		If 	nPos > 0
			aCols[nAcols][nCntFor]:= aFaixa[nPos][3]
		EndIf
	EndIf
			
Next nCntFor

aCols[nAcols][nPosNiv] 		:= cNivel1 
If !(cGsPubl == "3")
	aCols[nAcols][nPosClas]		:= cClasse
	aCols[nAcols][nPosDClas]	:= cDesClas
EndIf
aCols[nAcols][nUsado+1] 	:= nOpcx == 5

Return .T.


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fRb6Grava   ³ Autor ³ Cristina Ogura      ³ Data ³ 15.03.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava os dados da Tabela Salarial                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³fRB6Grava(nOpc)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CSAA070                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fRB6Grava(lRecalc)   

Local aArea		:= GetArea()

Local nX
Local nY           
Local nZ                               
Local nCont		:= 0
Local nPos		:= 0
Local nPosNiv 	:= GdFieldPos("RB6_NIVEL")
Local nNivel	:= 0
Local cNivel	:= ""
Local cNivNovo	:= ""
Local cNivAnt	:= ""
Local cTitulo	:= ""
Local cCampo	:= ""
Local aCampos	:= {}
Local lFound	:= .F.
Local lVirtual	:= .F.
Local cVDFFXSL	:= ""
Local cFaixa	:= ""

DbSelectArea("RB6")
DbSetOrder(1)

For nX := 1 To Len(oGet:aCols)

	aCampos := {}
	cVDFFXSL:= Getmv("MV_VDFFXSL",,"01")
	
	//--Verifica se nao esta deletado no aCols
	If !oGet:aCols[nX][Len(oGet:aCols[nX])]  
	
		// Guarda o nivel para posteriormente utiliza-lo na chave
		cNivel := oGet:aCols[nX][nPosNiv]

		// Para cada faixa ...
        For nY := 1 to nNrFaixa
		
			If cNivel <> cNivAnt
				nCont := 0
			Endif	

	       	If cGsPubl == "3"					//Gestao Publica  
    	        cFaixa 			:= cVDFFXSL		//Troca numerico por alfanumerico
        	    cVDFFXSL		:= Soma1(cVDFFXSL,2)   
        	Else
          		cFaixa			:= StrZero(nY,2)
          	Endif	


			If nOpcx == 3			
				lFound := .T.			
			Else	                    

				// Nao sendo inclusao, verifica se mantem historico para gerar 
				// novos registros ao enves de alterar os originais
	
				If lHistorico
					dbSelectArea("RB6")
					dbSetOrder(3)
					If dbSeek(xFilial("RB6")		+ ; // Filial
					          RBR->RBR_TABELA		+ ; // Tabela
					          DTOS(RBR->RBR_DTREF)	+ ; // Data Referencia
					          cNivel				+ ;	// Nivel
					          cFaixa)					// Faixa
						lFound := .F.
					Else
						lFound := .T.	
					EndIf
	            Else
					dbSelectArea("RB6")
					dbSetOrder(1)
					If dbSeek(xFilial("RB6")		+;	// Filial
					          RBR->RBR_TABELA		+;	// Tabela
					          cNivel				+;	// Nivel
					          cFaixa)					// Faixa
						lFound := .F.
					Else
						lFound := .T.	
					EndIf
	            Endif
	            
	    	Endif
            
			RecLock("RB6",lFound)

			If ( Mod(nY,2) > 0	, nCont ++ , NIL )
							
			// Grava campos AGRUPADOS
			For nZ := 1 to len(aCpoFaixa)

				cCampo   := aCpoFaixa[nZ][3]
				
				If nTpVl == 1  // Valores Exatos
				
					If "RB6_VALOR" $ cCampo						
						cTitulo := oEmToAnsi(STR0065) + " " + cFaixa
					Else    						
						cTitulo := aCpoFaixa[nZ][2]+ " " + cFaixa
					Endif
					cVirtual := aHeader[GdFieldPos(cCampo)][10]							
					If cVirtual != "V"
						nPos := Ascan( aHeader , { |x| x[1] = cTitulo } )
						If nPos > 0					
							&("RB6->"+cCampo) := oGet:aCols[nX][nPos]
						Endif			
					Endif             													
				
				Else  // Por Intervalo	
							
					If Mod(nY,2) > 0	// Faixa De
					
						If "RB6_VALOR" $ cCampo						
							cTitulo := oEmToAnsi(STR0019) + Str(nCont,3)	
						Else    						
							cTitulo := aCpoFaixa[nZ][2]+Str(nCont,3)
						Endif
						
					Else				// Faixa Ate
						
						If "RB6_VALOR" $ cCampo
							cTitulo := oEmToAnsi(STR0020) + Str(nCont,3)													
						Else    						
							cTitulo := aCpoFaixa[nZ][2]+Str(nCont,3)
						Endif
						
					Endif						
						
					cVirtual := aHeader[GdFieldPos(cCampo)][10]							
					If cVirtual != "V"
						nPos := Ascan( aHeader , { |x| x[1] = cTitulo } )
						If nPos > 0					
							&("RB6->"+cCampo) := oGet:aCols[nX][nPos]
						Endif			
					Endif             													

                Endif

			Next nZ

			// Grava campos NAO AGRUPADOS
			For nZ := 1 to len(aCpoNivel)

				cCampo   := aCpoNivel[nZ][3]
				cVirtual := aHeader[GdFieldPos(cCampo)][10]
				If cVirtual != "V"
					&("RB6->"+cCampo) := oGet:aCols[nX][GdFieldPos(cCampo)]
				Endif
				
			Next nZ
				
			// Grava campos da array aNaoUtil
			RB6->RB6_FILIAL		:= xFilial("RB6")
			RB6->RB6_TABELA 	:= RBR->RBR_TABELA
   	        RB6->RB6_DESCTA 	:= RBR->RBR_DESCTA
 	      	RB6->RB6_TIPOVL 	:= RBR->RBR_TIPOVL
        	RB6->RB6_DTREF    	:= RBR->RBR_DTREF
       		RB6->RB6_FAIXA		:= cFaixa
            
			cNivAnt := oGet:aCols[nX][nPosNiv]
			
		Next nY

		RB6-> ( MsUnlock() )

	ElseIf nOpcx == 4	// Alteracao

		cNivel := oGet:aCols[nX][nPosNiv]
		
		dbSelectArea("RB6")
		dbSetOrder(1)
		
		lChkDelOk  := ChkDelRegs("RB6"	,;	//01 -> Alias do Arquivo Principal
							Nil		,;	//02 -> Registro do Arquivo Principal
							Nil		,;	//03 -> Opcao para a AxDeleta
							Nil		,;	//04 -> Filial do Arquivo principal para Delecao
							Nil		,;	//05 -> Chave do Arquivo Principal para Delecao
							Nil		,;	//06 -> Array contendo informacoes dos arquivos a serem pesquisados
							Nil		,;	//07 -> Mensagem para MsgYesNo
							Nil		,;	//08 -> Titulo do Log de Delecao
							Nil 	,;	//09 -> Mensagem para o corpo do Log
							Nil	 	,;	//10 -> Se executa AxDeleta
							Nil		,;	//11 -> Se deve Mostrar o Log
							Nil		,;	//12 -> Array com o Log de Exclusao
							Nil		,;	//13 -> Array com o Titulo do Log
							Nil		,;	//14 -> Bloco para Posicionamento no Arquivo
							Nil		,;	//15 -> Bloco para a Condicao While
							Nil		,;	//16 -> Bloco para Skip/Loop no While
							.T.		,;	//17 -> Verifica os Relacionamentos no SX9
							Nil  	;	//18 -> Alias que nao deverao ser Verificados no SX9
					    ) 
					    
		If !lChkDelOk
			Return Nil
		Endif
		
		If lHistorico
			dbSetOrder(3)
			cChave	:= xFilial("RB6")+RBR->RBR_TABELA+DTOS(RBR->RBR_DTREF)+cNivel
			cCampos	:= "RB6->RB6_FILIAL+RB6->RB6_TABELA+DTOS(RB6->RB6_DTREF)+RB6->RB6_NIVEL" 
		Else 
			cChave := xFilial("RB6")+RBR->RBR_TABELA+cNivel		
			cCampos	:= "RB6->RB6_FILIAL+RB6->RB6_TABELA+RB6->RB6_NIVEL"
		Endif

		If dbSeek(cChave)	
			While !Eof() .And. cChave == &cCampos
				If RecLock("RB6",.F.)
					dbDelete()
					MsUnlock()								
				EndIf	
				dbSkip()
			EndDo					
		EndIf		
	EndIf

Next nX

// Renumera os niveis
 	
nNivel := 0
cNivel := ""
For nX := 1 To Len(oGet:aCols)
	If !oGet:aCols[nX][Len(oGet:aCols[nX])]
		
		If cNivel != oGet:aCols[nX][nPosNiv]
			cNivel := oGet:aCols[nX][nPosNiv]
			nNivel ++
			cNivNovo:= StrZero(nNivel,2)
		EndIf
		
		If  cNivNovo != cNivel

			dbSelectArea("RB6")
			If lHistorico
				dbSetOrder(3)
				cChave	:= xFilial("RB6")+RBR->RBR_TABELA+DTOS(RBR->RBR_DTREF)+cNivel
			Else 
				dbSetOrder(1)
				cChave := xFilial("RB6")+RBR->RBR_TABELA+cNivel		
			Endif	
		
			While .T.
				If dbSeek(cChave)
					RecLock("RB6",.F.)
				       	Replace RB6->RB6_NIVEL 	WITH  cNivNovo
					MsUnlock()			
				Else
					Exit
	    	    EndIf
			EndDo
		EndIf
	EndIf
Next nX

RestArea(aArea)

Return .T.
        
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Cs070Ok  ³ Autor ³ Kelly Soares          ³ Data ³ 30.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa a linha Ok na getdados                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/          
Function Cs070Ok()

Local nX
Local nPosValor := GdFieldPos("RB6_VALOR")

//--Verifica se foram informados os valores de todas as faixas do nivel
For nX := 0 to nNrFaixa-1
	If Empty(oGet:aCols[n][nPosValor+nX])
		Alert(oEmToAnsi(STR0061)+AllTrim(Str(nX+1))+".")
		Return .F.
	Endif
Next nX

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Cs070Tab ³ Autor ³ Cristina Ogura        ³ Data ³ 13.03.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se a tabela a ser incluida ja existe e nao esta   ³±±
±±³          ³ vazio.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Cs070Tab(cVar)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Cs070Tab(cVar)

Local aSaveArea	:= GetArea()
Local lRet		:= .T.

If 	Empty(cVar)
	Help("",1,"CS070TABVAZ")
	lRet := .F.
EndIf	
            
dbSelectArea("RBR")
dbSetOrder(1)
If 	lRet .And. dbSeek(xFilial("RBR")+cVar)
	Help("",1,"CS070JAEXI")			// Tabela ja existe
	lRet := .F.
EndIf
                       
If lRet .And. !FreeForUse("RBR",cVar)
	lRet := .F.
EndIf

RestArea(aSaveArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Cs070PtoMax ³ Autor ³ Cristina Ogura     ³ Data ³ 13.03.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se os pontos maximo e' maior que os minimos       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Cs070Tab(cVar)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Cs070PtoMax()  

Local nPosMin 	:= GdFieldPos("RB6_PTOMIN")
Local cVar 		:= &(ReadVar())

If aCols[n][nPosMin] > cVar
	Help("",1,"Cs070PONTOS")		// Pontos maximo esta menor que os minimos
	Return .F.
EndIf

Return .T.	


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Cs070Ptos   ³ Autor ³ Cristina Ogura     ³ Data ³ 13.03.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcular o maior e menor pontos do grupo selecionado       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Cs070Tab(cVar)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Cs070Ptos()

Local aSaveArea	:= GetArea()

Local aAux		:= {}       
Local nAux		:= 0
Local nMenor	:= 0
Local nMaior	:= 0
Local nCoefic	:= 0
Local cFilSQ3   := ""        
Local nAuxNivel	:= 0
Local nx		:= 0

dbSelectArea("SQ3")
//cFilSQ3 := If (cFilial = Space(FWGETCODFILIAL), Space(FWGETCODFILIAL), cFilial)
cFilSQ3 := If (cFilial = xFilial("SQ3"), xFilial("SQ3"), cFilial)
dbSetOrder(2)
dbSeek(cFilSQ3+mv_par01,.T.)
While !Eof() .And. cFilSQ3 == SQ3->Q3_FILIAL .And. SQ3->Q3_GRUPO <= mv_par02
		
	Aadd(aAux,SQ3->Q3_PONTOSI)

	dbSkip()
EndDo
      
aSort(aAux,,,{ |x,y| x < y })
               
If 	Len(aAux) <= 0
	nMenor := 0
	nMaior := 0
Else	
	nMenor := aAux[1]
	nMaior := aAux[Len(aAux)]
EndIf	          

If nPtos == 2 .And. nTpVl == 1 	// Pontos por Faixa	e for exatos
	nAuxNivel := INT(nNrNivel * nNrFaixa)
Else
	nAuxNivel := nNrNivel
EndIf

If nMenor != 0 .And. nNrNivel != 0
	nCoefic := Round((nMaior/nMenor) ^ (1/nAuxNivel),2)
Else
	nCoefic := 1	
EndIf	        

aAux :={}
For nx := 1 To nAuxNivel -1
	nPtoMin := nMenor
	nPtoMax := INT(nMenor * nCoefic)
	Aadd(aAux,{nx,nPtoMin,nPtoMax})
	nMenor  := nPtoMax
Next nx                             

Aadd(aAux,{nAuxNivel,nMenor,nMaior})

RestArea(aSaveArea)

Return aAux

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Cs070Alter  ³ Autor ³ Emerson G. Rocha   ³ Data ³ 19/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta array com campos que podem ser alterados.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Cs070Alter()		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Cs070Alter(aAlter,lTravaVlr)

Local aSaveArea	:= GetArea()
Local cCampos	:= ""

cCampos := "RB6_NIVEL"

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("RB6")
While !Eof() .And. (X3_ARQUIVO == "RB6")	
	If  !( ALLTRIM(X3_CAMPO) $ cCampos )
		Aadd(aAlter,X3_CAMPO)
	EndIf
	dbSkip()
EndDo              

RestArea(aSaveArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Cs070Autom  ³ Autor ³ Emerson G. Rocha   ³ Data ³ 29/08/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Preenche automaticamento os valores na Tabela.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Cs070Autom()		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Cs070Autom(nOpc)

Local aSaveArea	:= GetArea()
Local nOpcao	:= 0
Local oDlg
Local oFont

//Variaveis Amplitude
Local oGroupA
Local nValorA	:= 0
Local oRadioA 	
Local nRadioA 	:= 1
Local bBlockA 	:= {|| Nil }  
Local bClickA 	:= {|| Nil } 

//Variaveis Progressao
Local oGroupP
Local nValorP	:= 0
Local oRadioP 	
Local nRadioP 	:= 1
Local bBlockP 	:= {|| Nil } 
Local bClickP 	:= {|| Nil } 
     
// Variaveis de Calculo
Local nPriVal	:= 0
Local nNiv		:= 0
Local nFai		:= 0 
Local nFx		:= 0
Local nValor	:= 0
Local nPriAnt	:= 0
Local oGrouPri
Local oGetVal
Local oGrouTip	
 
Local oRadioTip 	
Local nRadioTip := 1
Local bBlockTip := {|| Nil }

// Variaveis para Dimensionar Tela
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {} 

// Objetos de Valores
Private oGetA
Private oGetP              

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aAdvSize[5] 	:= (aAdvSize[5]/100) * 52 
aAdvSize[6] 	:=  (aAdvSize[6]/100) * 83
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
aAdd( aObjCoords , { 015 , 020 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

// Visualizacao / Exclusao
If nOpc == 2 .Or. nOpc == 5
	Return Nil
EndIf	

DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
DEFINE MSDIALOG oDlg TITLE cCadastro From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL

// Amplitude
	@ aObjSize[1,3], aObjSize[1,4]*0.0105 GROUP oGroupA TO aObjSize[1,3]+60, aObjSize[1,4]*0.25 LABEL OemToAnsi(STR0029) OF oDlg PIXEL	// "Amplitude"
	oGroupA:oFont:= oFont
	bBlockA	:= { |x| If(ValType(x)=='U', nRadioA , nRadioA := x ) }
	bClickA := { || oGetA:Picture := Cs070Pict(nRadioA), oGetA:Refresh() }
	oRadioA	:= TRadMenu():New( aObjSize[1,3]+10, aObjSize[1,4]*0.021, {STR0027, STR0028},bBlockA, oDlg,,bClickA,,,,,,80,10 )	//"Valor"###"Percentual"
	nRadioA	:= oRadioA:nOption
	@ aObjSize[1,3]+40, aObjSize[1,4]*0.021 MSGET oGetA Var nValorA PICTURE Cs070Pict(nRadioA) SIZE 080,10 PIXEL
	 
 // Primeiro Valor 
 	@ aObjSize[1,3]+70, aObjSize[1,4]*0.0105 GROUP oGrouPri TO aObjSize[1,3]+110, aObjSize[1,4]*0.25 LABEL OemToAnsi(STR0031) OF oDlg PIXEL	// "Primeiro Valor"
 	oGrouPri:oFont:= oFont
	@ aObjSize[1,3]+90, aObjSize[1,4]*0.021 MSGET oGetVal Var nPriVal PICTURE PesqPict("RB6","RB6_VALOR") SIZE 080,10 PIXEL
		       
// Progressao
	@ aObjSize[1,3], aObjSize[1,4]*0.255 GROUP oGroupP TO aObjSize[1,3]+60, aObjSize[1,4]*0.49 LABEL OemToAnsi(STR0030) OF oDlg PIXEL	// "Progressao"
	oGroupP:oFont:= oFont
	bBlockP	:= { |x| If(ValType(x)=='U', nRadioP , nRadioP := x ) } 
	bClickP := { || oGetP:Picture := Cs070Pict(nRadioP), oGetP:Refresh() }
	oRadioP	:= TRadMenu():New(aObjSize[1,3]+10, aObjSize[1,4]*0.26, {STR0027, STR0028},bBlockP, oDlg,,bClickP,,,,,,80,10 )	//"Valor"###"Percentual"
	nRadioP	:= oRadioP:nOption
	@ aObjSize[1,3]+40, aObjSize[1,4]*0.26 MSGET oGetP Var nValorP PICTURE Cs070Pict(nRadioP) SIZE 080,10 PIXEL
		
// Ordem Calculo Progressao
   	@ aObjSize[1,3]+70, aObjSize[1,4]*0.255 GROUP oGrouTip TO aObjSize[1,3]+110, aObjSize[1,4]*0.49 LABEL OemToAnsi(STR0032) OF oDlg PIXEL	// "Na Progressao considerar: "
   	oGrouTip:oFont:= oFont
	bBlockTip	:= { |x| If(ValType(x)=='U', nRadioTip , nRadioTip := x ) } 
	oRadioTip	:= TRadMenu():New( aObjSize[1,3]+80, aObjSize[1,4]*0.26, {STR0033, STR0034},bBlockTip, oDlg,,,,,,,,80,10 )	//"Primeiro Valor"###"Ultimo Valor"
	nRadioTip	:= oRadioTip:nOption

// EnchoiceBar
	bSet15	:= {|| nOpcao := 1, oDlg:End()}
	bSet24	:= {|| nOpcao := 0, oDlg:End()}

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 ) CENTERED

If nOpcao == 1 

	M->RBR_VLREF := nPriVal
	nValor		 := nPriVal
	nPriAnt		 := nPriVal

	For nNiv := 1 To Len(oGet:aCols)

		nFx	:= 0	
		For nFai := 1 To Len(aHeader)
		
			// Amplitude
			If "VALOR" $ UPPER(aHeader[nFai][2])
				nFx ++
				If nFx > 1 
					If nRadioA == 1 // Valor
						nValor += (nValorA)                    
					Else  			// Percentual
						nValor += (nValor * nValorA / 100)
					EndIf
				EndIF
				oGet:aCols[nNiv][nFai]   := nValor
				oGet:aCols[nNiv][nFai-1] := nValor / nPriVal
			EndIf
		Next nFai

		// Progressao
		If nRadioTip == 1 	// Primeiro Valor
        	nValor := nPriAnt 
  		EndIf 
		If nRadioP == 1 // Valor
			nValor += (nValorP)                           
		Else  			// Percentual
			nValor += (nValor * nValorP / 100)
		EndIf
		nPriAnt := nValor	// Primeiro Valor do Novo Nivel
		
	Next nNiv
		
EndIf

RestArea(aSaveArea)

Return Nil  
     
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Cs070Pict   ³ Autor ³ Emerson G. Rocha   ³ Data ³ 29/08/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna Picture a ser utilizada no Campo Valor.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Cs070Pict()		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Cs070Pict(nRadio)
Local cPict	:= ""

If nRadio == 2
	cPict := "9999.999"   
Else	
	cPict := PesqPict("RB6","RB6_VALOR")
EndIf

Return cPict


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CabecOK  ³ Autor ³ Kelly Soares          ³ Data ³ 24.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida campos da enchoice antes de iniciar o preenchimento ³±±
±±³          ³ da getdados.                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/          
Static Function CabecOk()

Local cAviso := ""

If Empty(M->RBR_TABELA)
	cAviso	:= oEmToAnsi(STR0052)		// "Campo CODIGO deve ser preenchido."
Endif

If Empty(M->RBR_DESCTA) .and. Empty(cAviso)
	cAviso	:= oEmToAnsi(STR0054)		// "Campo DESCRICAO deve ser preenchido."
Endif

If Empty(M->RBR_DTREF) .and. Empty(cAviso)
	cAviso	:= oEmToAnsi(STR0055)		//"Campo DATA DE REFERENCIA deve ser preenchido."
Endif

If !Empty(cAviso)
	oEnchoice:Setfocus()
	Aviso(oEmToAnsi(STR0024),cAviso,{STR0047})	
Endif

Return (Empty(cAviso))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Cs070TOk ³ Autor ³ Kelly Soares          ³ Data ³ 24.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida campos da tabela RBR                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/          
Static Function Cs070TOk(nOpc)

Local aArea		:= GetArea()
Local nPosNivel	:= GdFieldPos("RB6_NIVEL")               
Local nPosValor := GdFieldPos("RB6_VALOR")

// Verifica se os dados principais da tabela foram informados
If !CabecOk()
	Return .F.
Endif

// Verifica se a tabela ja existe (de mesmo codigo e mesma data)
If nOpc == 3 .and. !Empty(M->RBR_TABELA+DTOC(M->RBR_DTREF))
	DbSelectArea("RBR")
	DbSetOrder(1)
	If DbSeek(xFilial("RBR")+M->RBR_TABELA+DTOS(M->RBR_DTREF))
		Aviso(oEmToAnsi(STR0024),oEmToAnsi(STR0053),{STR0047})	//"Atencao"###"Já existe tabela salarial com o código informado."###"Ok"
		Return .F.
	Endif
Endif

// Verifica se algum nivel foi preenchido
If nPosNivel > 0
	If len(oGet:aCols) == 1 .and. Val(oGet:aCols[1][nPosNivel]) == 0
		Aviso(oEmToAnsi(STR0024),oEmToAnsi(STR0078),{STR0047})	//"Atencao"###"Preencha a tabela antes de salvar."###"Ok"
		Return .F.
	Endif           
EndIf

// Preenche o valor de referencia com o valor da 1a faixa caso esteja zerado
If M->RBR_VLREF = 0 
	M->RBR_VLREF := Iif(nPosValor > 0,oGet:aCols[1][nPosValor],0)
Endif

RestArea(aArea)

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Cs070Faixa  ³ Autor ³ Cristina Ogura     ³ Data ³ 13.03.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica quantas faixas existem na tabela                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Cs070Faixa(cTabela,dData)

Local aSaveArea	:= GetArea()
Local nQuantos	:= 0
Local cNiv		:= ""

dbSelectArea("RB6")
dbSetOrder(3)
If dbSeek(xFilial("RB6")+cTabela+DTOS(dData))
	cNiv := RB6->RB6_NIVEL
	While !Eof() .And. xFilial("RB6")+cTabela+DTOS(dData)+cNiv ==;
					RB6->RB6_FILIAL+RB6->RB6_TABELA+DTOS(RB6->RB6_DTREF)+RB6->RB6_NIVEL
					
		nQuantos ++
								
		dbSkip()				
	EndDo				
EndIf

RestArea(aSaveArea)

Return nQuantos


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Cs070Reaj   ³ Autor ³ Kelly Soares       ³ Data ³ 03/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tela para escolha do tipo de reajuste na tabela salarial.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Cs070Reaj(nOpc)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Cs070Reaj(nOpc)

Local aSaveArea	:= GetArea()

Local oDlg 
Local oGroup1, oGroup2, oGroup3
Local oFont1, oFont2
Local oData
Local nOpca			:= 0

// Variaveis para Dimensionar Tela
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {} 

Private nMarcado	:= 0

Private oDTab
Private cDTabReaj 	:= M->RBR_DESCTA
Private dDataReaj 	:= date()
Private nValReaj	:= M->RBR_VLREF

Private oValRef
Private nValor1		:= 0
Private oRadio1 	
Private nRadio1		:= 1
Private bBlock1		:= {|| Nil } 
Private bClick1		:= {|| Nil }  
Private nValor2		:= 0
Private oRadio2 	
Private nRadio2 	:= 1
Private bBlock2 	:= {|| Nil }  
Private bClick2 	:= {|| Nil } 
Private oGet2

// Visualizacao / Exclusao
If nOpc == 2 .Or. nOpc == 5
	Return Nil
EndIf	            

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aAdvSize[5] 	:=  (aAdvSize[5]/100) * 50 
aAdvSize[6] 	:=  (aAdvSize[6]/100) * 92
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
aAdd( aObjCoords , { 015 , 020 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

DEFINE FONT oFont1 NAME "Arial" SIZE 0,-11
DEFINE FONT oFont2 NAME "Arial" SIZE 0,-11 BOLD
DEFINE MSDIALOG oDlg TITLE oEmToAnsi(STR0070) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL

 	// "Tabela Salarial"
 	@ aObjSize[1,3]*0.75,aObjSize[1,4]*0.0105 GROUP oGroup1	TO aObjSize[1,3]+40,aObjSize[1,4]*0.50 PIXEL OF oDlg
 	@ aObjSize[1,3]+5,aObjSize[1,4]*0.025 SAY OemtoAnsi(STR0018) SIZE 045,010 OF oDlg PIXEL FONT oFont1
	@ aObjSize[1,3]+5,aObjSize[1,4]*0.136 MSGET oDTab Var cDTabReaj	SIZE 130,010 PIXEL
		
	// "Data Referencia"               
	@ aObjSize[1,3]+22,aObjSize[1,4]*0.025 SAY OemtoAnsi(STR0036) SIZE 045,010 OF oDlg PIXEL	FONT oFont1 
	@ aObjSize[1,3]+20,aObjSize[1,4]*0.136 MSGET oData Var dDataReaj	SIZE 050,010 PIXEL
		
	// "Reajustar"
	// 1 = Alteracao Manual
	// 2 = Valor de Referencia
	// 3 = Niveis e Faixas                                                      
	@ aObjSize[1,3]+45,aObjSize[1,4]*0.0105 GROUP oGroup2 TO aObjSize[1,3]+130,aObjSize[1,4]*0.50 LABEL oEmToAnsi(STR0072) OF oDlg PIXEL	
	oGroup2:oFont := oFont2
	bBlock1	:= { |x| If(ValType(x)=='U', nRadio1 , nRadio1 := x ) }
	bClick1	:= { || Habilita(nRadio1) }	
	oRadio1	:= TRadMenu():New( aObjSize[1,3]+55,aObjSize[1,4]*0.032, {STR0091, STR0073, STR0075},bBlock1,oDlg,,bClick1,,,,,,80,15 )	//"Valor de Referencia"###"Faixas"
	nRadio1	:= oRadio1:nOption

	// Valor de Referencia
	@ aObjSize[1,3]+70,aObjSize[1,4]*0.21 MSGET oValRef Var nValReaj		PICTURE Cs070Pict(1) SIZE 060,010 PIXEL WHEN nRadio1 == 2
	
	// Niveis e Faixas                                       
	@ aObjSize[1,3]+98,aObjSize[1,4]*0.032 GROUP oGroup3 TO aObjSize[1,3]+125,aObjSize[1,4]*0.375 LABEL "" OF oDlg PIXEL
	oGroup3:oFont:= oFont2
	bBlock2	:= { |x| If(ValType(x)=='U', nRadio2 , nRadio2 := x ) }
	bClick2	:= { || Habilita(nRadio1) }
	oRadio2	:= TRadMenu():New( aObjSize[1,3]+103,aObjSize[1,4]*0.063, {STR0027, STR0028},bBlock2,oDlg,,bClick2,,,,,,60,10 )	//"Valor"###"Percentual"
	nRadio2	:= oRadio2:nOption
	@ aObjSize[1,3]+106,aObjSize[1,4]*0.21 MSGET oGet2 Var nValor2 PICTURE Cs070Pict(nRadio2) SIZE 060,10 PIXEL WHEN nRadio1 == 3
	        
	Habilita(nRadio1)

 	bSet15	:= {|| If ( fReajOk(), oDlg:End(), NIL ) }
	bSet24	:= {|| oDlg:End()}

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 ) CENTERED

RestArea(aSaveArea)

Return Nil  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ fReajOk     ³ Autor ³ Kelly Soares       ³ Data ³ 03/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica valores informados para o reajuste				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fReajOk()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fReajOk()

Local lRet		:= .T.
Local cAviso	:= ""

If dDataReaj < M->RBR_DTREF
	cAviso := oEmToAnsi(STR0076) //"Data do reajuste deve ser maior que a atual."
Endif

If nRadio1 == 1 // Alteracao Manual
	Cs070Alter(@aAlter,.F.)
	oGet:aAlter := aClone(aAlter)
	oGet:oBrowse:Refresh()
Elseif nRadio1 == 2 // Valor de Referencia
	If nTpVl == 2
		cAviso := oEmToAnsi(STR0083) //"Opção inválida para tabela com valores por intervalo."
	Else
	    If nValReaj <= M->RBR_VLREF
			cAviso := oEmToAnsi(STR0082) //"Novo Valor de Referência não pode ser menor ou igual ao atual."
	    Endif
	Endif	
Else // Niveis e Faixas
	If ( nValor1 + nValor2 ) == 0	 //"Informe valor ou percentual para reajuste."
		cAviso := oEmToAnsi(STR0077)
	Endif
Endif	

If Empty(cAviso)
	fProcReaj(nRadio1,nRadio2,nValReaj,dDataReaj)
Else
	lRet := .F.
	Aviso(STR0022,cAviso,{STR0047})	//"Aviso"###"XXXXXXXXXXXXXXXXXXXXX"###"Sair"
Endif

Return lRet

                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ fProcReaj   ³ Autor ³ Kelly Soares       ³ Data ³ 03/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza os valores da tabela salarial, de acordo com o 	  ³±±
±±³          ³ tipo escolhido.                                         	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fProcReaj(nRadio1,nRadio2,nValReaj,dDataReaj)			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fProcReaj(nRadio1,nRadio2,nValReaj,dDataReaj)

Local nNiv		:= 0
Local nFai		:= 0 
Local nValor 	:= 0
Local nCont		:= 0
Local lFirst	:= .T.
 
M->RBR_DESCTA := cDTabReaj

If nRadio1 == 1	// Alteracao Manual

	M->RBR_DTREF := dDataReaj

ElseIf nRadio1 == 2	// Valor de Referencia
	
	M->RBR_VLREF := nValReaj
	M->RBR_DTREF := dDataReaj
	For nNiv := 1 to Len(oGet:aCols)	
		For nFai := 1 To Len(aHeader)			
			If "COEFICIENTE" $ UPPER(aHeader[nFai][1])
				nCoefic := oGet:aCols[nNiv][nFai]
			Endif	
			If "VALOR" $ UPPER(aHeader[nFai][2])
				oGet:aCols[nNiv][nFai] := nValReaj * nCoefic
			EndIf				
		Next nFai	
	Next nNiv

ElseIf nRadio1 == 3 // Niveis e Faixas

	For nNiv := 1 To Len(oGet:aCols)	
		nCont := 0
		For nFai := 1 To Len(aHeader)
			If "VALOR" $ UPPER(aHeader[nFai][2])
				nCont ++
				If nRadio2 == 1 // Valor
					nValor := (nValor2)                    
				Else  			// Percentual
					nValor := (nValReaj * nValor2 / 100)
				EndIf
				If lFirst
				    nValReaj += nValor 
					lFirst   := .F.
				Endif
				oGet:aCols[nNiv][nFai] += nValor
				// Atualiza o coeficiente
				If nCont == 1
					oGet:aCols[nNiv][nFai-1] := oGet:aCols[nNiv][nFai] / nValReaj
				Endif
			Else
				nCont := 0
			EndIf
		Next nFai	
	Next nNiv

	M->RBR_DTREF := dDataReaj
	M->RBR_VLREF := nValReaj 
	
Endif

Return Nil  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Habilita    ³ Autor ³ Kelly Soares       ³ Data ³ 03/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Habilita/Desabilita objetos de acordo com o tipo de   	  ³±±
±±³          ³ reajuste informado.                                    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Habilita()		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Habilita(nRadio)

oValRef:Setfocus()
oGet2:Setfocus()
If ( nRadio == 3 , oRadio2:Enable() , oRadio2:Disable() )

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ fValidCoef  ³ Autor ³ Kelly Soares       ³ Data ³ 04/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Obtem o valor da faixa de acordo com o coeficiente.   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fValidCoef()		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fValidCoef()

If M->RBR_VLREF = 0
	M->RB6_COEFIC := 0
	Aviso(oEmToAnsi(STR0022),oEmToAnsi(STR0079),{STR0047}) // "Informe o valor de referencia."
Else
	oGet:aCols[n][oGet:oBrowse:nColPos+1] := M->RBR_VLREF * M->RB6_COEFIC
Endif

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ fValidVlr   ³ Autor ³ Kelly Soares       ³ Data ³ 04/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Obtem o coeficiente de acordo com o valor informado.  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fValidVlr()		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fValidVlr()

If M->RBR_VLREF = 0
	M->RBR_VLREF := M->RB6_VALOR
Endif
oGet:aCols[n][oGet:oBrowse:nColPos-1] := M->RB6_VALOR / M->RBR_VLREF
oEnchoice:Refresh()

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ fUsaCor     ³ Autor ³ Kelly Soares       ³ Data ³ 05/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Determina a cor da tabela de acordo com seu campo APLICADA.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fUsaCor()		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fUsaCor()

Local aCores := {}

aCores	:=	{	                                    	 	 ;
				{ "RBR->RBR_APLIC=='1'" , "BR_VERDE"	}	,;
				{ "RBR->RBR_APLIC=='2'" , "BR_AZUL"		}	 ;
			 }

Return( aClone( aCores ) )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Cs070Simula ³ Autor ³ Kelly Soares       ³ Data ³ 06/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Simula o reajuste dos funcionarios vinculados a tabela     ³±±
±±³          ³ corrente.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Cs070Simula()	                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Cs070Simula()

Local aSaveArea	:= GetArea()

Private cFilDe
Private cFilAte
Private cMatDe
Private cMatAte
Private cSituacao
Private cCategoria

If Pergunte("CSA072") 

	cFilDe		:= mv_par01
	cFilAte		:= mv_par02
	cMatDe		:= mv_par03
	cMatAte		:= mv_par04
	cSituacao	:= mv_par05
	cCategoria	:= mv_par06

	If RBR->RBR_TIPOVL != 1	// Nao for Valores Exatos
		Aviso(OemToAnsi(STR0006),OemToAnsi(STR0083),{"Ok"})	//"Atencao"#"O reajuste salarial atraves de Tabela so' pode ser utilizado em tabela com valores Exatos."
		Return Nil
	EndIf
	
	Processa({|lEnd| ProcSimula()})	// Chamada do Processamento

EndIf	

RestArea(aSaveArea)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ProcSimula  ³ Autor ³ Kelly Soares       ³ Data ³ 06/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa a simulacao de reajuste.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ProcSimula()	                                          	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CSAA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcSimula()

Local nX
Local nSalario		:= 0
Local nAux			:= 0
Local cAcessaSRA	:= &("{ || " + ChkRH(FunName(),"SRA","2") + "}")
Local cAplicada		:= If ( RBR->RBR_APLIC == "1" , oEmToAnsi(STR0088) , oEmToAnsi(STR0089) )
Local cChave		:= ""
Local cTabela		:= RBR->RBR_TABELA
Local dDataTab		:= RBR->RBR_DTREF
Local cNivel		:= ""
Local cFaixa		:= ""
Local cInicio		:= ""
Local cFim			:= ""
Local cLog			:= ""
Local aLog			:= {}
Local aTitle		:= {}
Local aComReaj		:= {}
Local aSemReaj		:= {}
Local lFirst
                           
cInicio	:="SRA->RA_FILIAL"
cFim	:= cFilAte

dbSelectArea("SRA")
dbSetOrder(1)
dbSeek(cFilDe,.T.)

ProcRegua(SRA->(RecCount()))

While !Eof() .And. &cInicio <= cFim      

	If !Eval(cAcessaSRA)
		dbSkip()  
		Loop
	EndIf

	If 	(SRA->RA_MAT < cMatDe .or. SRA->RA_MAT > cMatAte)
		dbSkip()
		Loop
	EndIf		                                     

	If 	!(SRA->RA_SITFOLH $ cSituacao)
		dbSkip()
		Loop
	EndIf		                                     

	If 	!(SRA->RA_CATFUNC $ cCategoria)
		dbSkip()
		Loop
	EndIf		                                     

	IncProc(SRA->RA_FILIAL+" - "+SRA->RA_MAT+" - "+SRA->RA_NOME)
	
	cNivel		:= SRA->RA_TABNIVE
	cFaixa		:= SRA->RA_TABFAIX
	
	If 	!(cTabela == SRA->RA_TABELA)
		dbSkip()
		Loop
	EndIf		                                     

	If lHistorico
		cChave := xFilial("RB6") + cTabela + DTOS(dDataTab) + cNivel + cFaixa
		DbSelectArea("RB6")
		DbSetOrder(3)
		If DbSeek( cChave )
			nSalario := RB6->RB6_VALOR		
		Endif
	Else
		cChave := xFilial("RB6") + cTabela + cNivel + cFaixa
		DbSelectArea("RB6")
		DbSetOrder(1)
		If DbSeek( cChave )
			nSalario := RB6->RB6_VALOR		
		Endif
	Endif
	
	DbSelectArea("SRA")
	dbSetOrder(1)

	aAdd( If ( SRA->RA_SALARIO > nSalario , aSemReaj , aComReaj ) ,;
			 { SRA->RA_FILIAL,	;// [01] Filial
			   SRA->RA_MAT,		;// [02] Matricula
			   SRA->RA_NOME,	;// [03] Nome
			   SRA->RA_CATEG,	;// [04] Categoria
			   SRA->RA_SITFOLH,	;// [05] Situacao
			   SRA->RA_SALARIO,	;// [06] Salario Atual
			   nSalario,		;// [07] Novo Salario
			 } )	 

	DbSkip()	

Enddo           

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta LOG com resultado da simulacao.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd( aTitle , oEmToAnsi(STR0087) )
nAux ++
aAdd( aLog , {} )
aAdd( aLog[nAux] , Upper(cAplicada) )

If Empty(Len(aSemReaj) + Len(aComReaj))
	nAux ++
	Aadd(aLog,{})
	Aadd(aLog[nAux],oEmToAnsi(STR0090)) 
Endif

If Len(aSemReaj) > 0
	lFirst := .T.
	Aadd(aTitle,oEmToAnsi(STR0084))  	
	nAux ++
	Aadd(aLog,{})
	For nX := 1 to len(aSemReaj)
		If lFirst
			cLog := oEmToAnsi(STR0086)
			Aadd(aLog[nAux],cLog)  		
			Aadd(aLog[nAux],"")  		
			lFirst := .F.
		Endif
    	cLog := aSemReaj[nX][1] + " - " + aSemReaj[nX][2] + " - " + aSemReaj[nX][3] + Space(45-len(aSemReaj[nX][3])) + ;
			   	aSemReaj[nX][4] + Space(10) + aSemReaj[nX][5] + Space(10) +  ;
			   	Str(aSemReaj[nX][6],12,2) + Space(10) + Str(aSemReaj[nX][7],12,2)
		Aadd(aLog[nAux],cLog)  		
	Next nX
Endif

If Len(aComReaj) > 0
	lFirst := .T.
	Aadd(aTitle,oEmToAnsi(STR0085))  	
	nAux ++
	Aadd(aLog,{})
	For nX := 1 to len(aComReaj)
		If lFirst
			cLog := oEmToAnsi(STR0086)
			Aadd(aLog[nAux],cLog)  		
			Aadd(aLog[nAux],"")  		
			lFirst := .F.
		Endif
    	cLog := aComReaj[nX][1] + " - " + aComReaj[nX][2] + " - " + aComReaj[nX][3] + Space(45-len(aComReaj[nX][3])) + ;
			   	aComReaj[nX][4] + Space(10) + aComReaj[nX][5] + Space(10)  + ;
			   	Str(aComReaj[nX][6],12,2) + Space(10) + Str(aComReaj[nX][7],12,2)
		Aadd(aLog[nAux],cLog)  		
	Next nX
Endif

fMakeLog(aLog,aTitle,"CSAA070")

Return Nil


/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³03/01/2007³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³CSAA070                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   

Static Function MenuDef()

 Local aRotina :=  { ;
						 	{ STR0003, 'PesqBrw'	, 0, 1,,.F. } , ; //"Pesquisar"
							{ STR0004, 'Cs070Rot'	, 0, 2 } , ; //"Visualizar"
							{ STR0005, 'Cs070Rot'	, 0, 3 } , ; //"Incluir"
							{ STR0006, 'Cs070Rot'	, 0, 4 } , ; //"Alterar"
							{ STR0007, 'Cs070Rot'	, 0, 5 } , ; //"Excluir"
							{ STR0068, 'Cs070Simula', 0, 6 }  ;	 //"Simular Reajuste"
						}
Return aRotina
