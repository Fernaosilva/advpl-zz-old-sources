#include "protheus.ch"
#include "gavc001.ch"

#define _LIDLG		aSize[ 7 ]
#define _CIDLG		0
#define _LFDLG		aSize[ 6 ]
#define _CFDLG		aSize[ 5 ]

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё GAVC001  Ё Autor Ё Alexandre B. Silva    Ё Data Ё 06/12/04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Programa de consulta de clientes por contato               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe e Ё GAVC001()                                                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function GAVC001

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define o tamanho dos DIALOG's padrУes para todas as opГУes   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private aSize := MsAdvSize( .T. , SetMDIChild() ) // Define e utilizaГЦo de janela padrЦo Microsiga

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define Variaveis                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private cTitulo

PRIVATE aRotina := 	MenuDef()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define o cabecalho da tela de atualizacoes                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE cCadastro := STR0001  //"Consulta de Entidades x Contatos"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se o programa esta sendo executado p/modulo SIGAGAV Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
if ! AmIIn(65)
	Return .F.
endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Endereca a funcao de BROWSE                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
mBrowse(,,,,"SU5")

Return NIL       

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁGAV001Vis Ё Autor Ё Alexandre Bueno       Ё Data Ё 06/12/04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁVisualizacao da consulta de entidades x contatos            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe e ЁGVC001Vis()                                                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function GVC001Vis(cAlias,nReg,nOpc)

Local nOpca 	:= 0
Local aTemp
Local aCposAux	:= {}
Local aCposAlt    
Local aCposEnc            
Local nPosCod 	:= 0
Local nPosNome	:= 0
Local cPerg		:= "GVC001"

Private aCols 	:= {}
Private aHeader := {}
Private oDlgSU5
Private oEncSU5
Private oGetEnt

//здддддддддддддддддддддддддддддддддддддд©
//Ё Pergunta o tipo de consulta desejado Ё
//юдддддддддддддддддддддддддддддддддддддды

if !Pergunte(cPerg,.T.)
	Return NIL
endif


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Carrega o conteЗdo dos campos em variАveis para Enchoice SU5 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
RegToMemory( "SU5",.F.)
aCposAlt := {}
aCposEnc := { "U5_CODCONT","U5_CONTAT" }

//здддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define qual arquivo sera carregado na GetDados Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддды

Do Case

	Case mv_par01 == 1 // Contatos x Clientes


		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Seleciona campos que serЦo desprezados no GetDados           Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		
		aCposAux := {}                 
		aHeader	:= {}	
		aCols 	:= {}
	                                                    
	// Seta a Аrea do SX3, Мndice e executa o seek no cAlias
		SX3->(dbSetOrder(1))
		SX3->(dbSeek("SA1"))
	
	//Loop para montagem do aHeader
		While SX3->( ! Eof() ) .And. SX3->X3_ARQUIVO == "SA1"
	
			if X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL .and. ;
					(alltrim(upper(SX3->X3_CAMPO)) == "A1_COD" .or. ;
					 alltrim(upper(SX3->X3_CAMPO)) == "A1_NOME")
	  
			
				aadd( aHeader, { alltrim( 	X3Titulo() ), 	;
						 		SX3->X3_CAMPO,  			;
								SX3->X3_PICTURE,	 		;
								SX3->X3_TAMANHO,			;
								SX3->X3_DECIMAL,			;
								SX3->X3_VALID,  			;
								SX3->X3_USADO,  			;
								SX3->X3_TIPO,   			;
								SX3->X3_ARQUIVO,			;
								SX3->X3_CONTEXT } )
	
			endif
		
			SX3->(dbSkip())
		
		EndDo
		
		nPosCod := aScan(aHeader,{|x| AllTrim(x[2]) == "A1_COD" })
		nPosNome:= aScan(aHeader,{|x| AllTrim(x[2]) == "A1_NOME" })		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Montando aCols - SA1                                         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
		SA1->(DbSetOrder(1))	
		AC8->(DbSetOrder(1))
		AC8->(DbSeek(xFilial("AC8")+SU5->U5_CODCONT+"SA1"+xFilial("SA1")))
		While !AC8->(Eof()) .and. AC8->AC8_FILIAL == xFilial("AC8") .and. ;
					AC8->AC8_CODCON == SU5->U5_CODCONT .and. ;
					AC8->AC8_ENTIDA == "SA1" .and. ;
					AC8->AC8_FILENT == xFilial("SA1")
					
			aCposAux := Array(Len(aHeader))
			
			SA1->(DbSeek(xFilial("SA1")+AC8->AC8_CODENT))
			aCposAux[nPosCod] := SA1->A1_COD
			aCposAux[nPosNome]:= SA1->A1_NOME
			aAdd(aCposAux,.F.)
			
			aAdd(aCols,aClone(aCposAux))
			
			AC8->(DbSkip())
					
		Enddo
		
		cTitulo	:= STR0008 // "Consulta de Contatos x Clientes"

	Case mv_par01 == 2 // Contatos x JunГЦo de Contratos

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Seleciona campos que serЦo desprezados no GetDados           Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		
		aCposAux := {}
	
		SX3->(DbSetOrder(1))
		SX3->(DbSeek("FTH"))
		While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == "FTH"
			if !(AllTrim(SX3->X3_CAMPO) $ "FTH_CODIGO/FTH_DESCRI")
				aAdd(aCposAux,SX3->X3_CAMPO)
			endif
			SX3->(DbSkip())
		Enddo			
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta o aHeader para GetDados - FSC - Contratos              Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aTemp 	 := GAVMAHEAD( "FTH" , aCposAux )
		aHeader  := aTemp[ 1 ]
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Montando aCols - FSC                                         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aTemp := GAVMACOLS( "FTH", aHeader, 2, 4, xFilial("FTH") + SU5->U5_CODCONT, 	;
							{ || FTH->FTH_FILIAL == xFilial("FTH") .and.                   ;
								 FTH->FTH_CONTAT == SU5->U5_CODCONT } )
							 
		aCols 	:= aTemp[ 1 ]      
		
		cTitulo 	:= STR0012 // "Consulta de Contatos x JunГЦo de Contratos"

	Case mv_par01 == 3 // Contatos x Contratos                                          

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Seleciona campos que serЦo desprezados no GetDados           Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		
		aCposAux := {}
	
		SX3->(DbSetOrder(1))
		SX3->(DbSeek("FSC"))
		While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == "FSC"
			if !(AllTrim(SX3->X3_CAMPO) $ "FSC_CODIGO/FSC_DESCRI")
				aAdd(aCposAux,SX3->X3_CAMPO)
			endif
			SX3->(DbSkip())
		Enddo			
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta o aHeader para GetDados - FSC - Contratos              Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aTemp 	 := GAVMAHEAD( "FSC" , aCposAux )
		aHeader  := aTemp[ 1 ]
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Montando aCols - FSC                                         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aTemp := GAVMACOLS( "FSC", aHeader, 2, 3, xFilial("FSC") + SU5->U5_CODCONT, 	;
							{ || FSC->FSC_FILIAL == xFilial("FSC") .and.                   ;
								 FSC->FSC_CONTAT == SU5->U5_CODCONT } )
							 
		aCols 	:= aTemp[ 1 ]      
		
		cTitulo 	:= STR0010 // "Consulta de Contatos x Contratos"
	
	Case mv_par01 == 4 // Contatos x Juncao de Assuntos

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Seleciona campos que serЦo desprezados no GetDados           Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		
		aCposAux := {}
	
		SX3->(DbSetOrder(1))
		SX3->(DbSeek("FT7"))
		While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == "FT7"
			if !(AllTrim(SX3->X3_CAMPO) $ "FT7_CODIGO/FT7_DESCRI")
				aAdd(aCposAux,SX3->X3_CAMPO)
			endif
			SX3->(DbSkip())
		Enddo			
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta o aHeader para GetDados - FSC - Contratos              Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aTemp 	 := GAVMAHEAD( "FT7" , aCposAux )
		aHeader  := aTemp[ 1 ]
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Montando aCols - FSC                                         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aTemp := GAVMACOLS( "FT7", aHeader, 2, 4, xFilial("FT7") + SU5->U5_CODCONT, 	;
							{ || FT7->FT7_FILIAL == xFilial("FT7") .and.                   ;
								 FT7->FT7_CONTAT == SU5->U5_CODCONT } )
							 
		aCols 	:= aTemp[ 1 ]      
		
		cTitulo 	:= STR0013 // "Consulta de Contatos x JunГЦo de Assuntos"

	Case mv_par01 == 5 // Contatos x Assuntos

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Seleciona campos que serЦo desprezados no GetDados           Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		
		aCposAux := {}
	
		SX3->(DbSetOrder(1))
		SX3->(DbSeek("FSB"))
		While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == "FSB"
			if !(AllTrim(SX3->X3_CAMPO) $ "FSB_CODIGO/FSB_DESCRI/FSB_CONTRA")
				aAdd(aCposAux,SX3->X3_CAMPO)
			endif
			SX3->(DbSkip())
		Enddo			
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta o aHeader para GetDados - FSB - Assuntos               Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aTemp 	 := GAVMAHEAD( "FSB" ,aCposAux)
		aHeader  := aTemp[ 1 ]
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Montando aCols - FSB                                         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aTemp := GAVMACOLS( "FSB", aHeader, 2, 6, xFilial("FSB") + SU5->U5_CODCONT, 	;
							{ || FSB->FSB_FILIAL == xFilial("FSB") .and.                   ;
								 FSB->FSB_CONTAT == SU5->U5_CODCONT } )
							 
		aCols 	:= aTemp[ 1 ]      
		
		cTitulo 	:= STR0009 // "Consulta de Contatos x Assuntos"
		

EndCase

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se hА registros correspondentes no aCols            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

If Len(aCols) == 0
	
	MsgStop(STR0011) //"NЦo existem registros correspondentes a esse contato."
	
Else

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Abertura dos Objetos                                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	DEFINE MSDIALOG oDlgSU5 TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL
	
	oEncSU5 := Msmget():New( "SU5" , nReg, nOpc, NIL, NIL, NIL, aCposEnc, NIL, aCposAlt,,,, oDlgSU5,,,.T. )
	oGetEnt := MsGetDados():New( 1, 1, 1, 316, nOpc,"AllWaysTrue()","AllWaysTrue()",,.T.,,,, 9999)
	
	AlignObject( oDlgSU5, { oEncSU5:oBox, oGetEnt:oBrowse }, 1, 2, {150,30} )

	ACTIVATE MSDIALOG oDlgSU5 ON INIT EnchoiceBar( oDlgSU5, { || oDlgSU5:End() },	;
						   									{ || oDlgSU5:End() } )

EndIf

Return NIL 

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё MenuDef    | Autor Ё Alexandre B. Silva  Ё Data Ё14/12/2006Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Menu funcional                                             Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё MenuDef                                                    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё GAVM009                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Static Function MenuDef

Local aRotina := { 		{ STR0002, "AxPesqui",    0,	1    },;	// "Pesquisar"
						{ STR0003, "GVC001Vis",    0,	2    }}		// "Visualizar"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ponto de entrada - Adiciona rotinas ao aRotina       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aRotina := BmkInsOpc( "GVC001MNU", aRotina )
	aRotina := BmkInsOpc( "GVC00101", aRotina )

Return aRotina