#include "PROTHEUS.CH"
#include "GPEA400.CH"
#include "COLORS.CH"

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma    ³GPEA400   ºAutor  ³|Equipe RH - Natie  º Data ³  01/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.       ³Rotina de Cadastro do Calendario                            º±±
±±º            ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso         ³Generico                                                    º±±
±±ºÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±º           ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             º±±
±±ºÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºAnalista    ³ Data   ³ BOPS ³Motivo da Alteracao                         º±±
±±ºÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºNatie       ³02/08/04³Melhor³Se RCG_TIPDIA for "3/4" assume "Nao" p/VT/VRº±±
±±ºNatie       ³02/09/04³QN2726³Compara Turno e Semana para montar o Calend.º±±
±±ºEmerson     ³20/12/04³077185³Gravar filial de acordo com compartilhamentoº±±
±±ºNatie       ³24/03/06³094649³Se RCG_TIPDIA - austa hrs Trab e hrs DSR    º±±
±±ºLuiz G.     ³07/12/06³Melhor³ Inclusao da funcao MenuDef() para          º±±  
±±º    	       ³--------³------³ versao 9.12                                º±±
±±ºPedro Eloy  ³02/04/07³122733³ Ajuste no tratamento da GdMontaCols para WTº±±  
±±ºAdemar Jr.  ³10/12/07³126331³Inclusao da opcao de Manutencao do Controle º±±
±±º            ³        ³      ³de Restricao de Acessos (Bloqueio Lanctos.) º±±
±±ºJonatas     ³14/02/08³126331³Ajuste no teste p/ inclusao de dados na tab.º±±
±±º            ³        ³      ³RG3.                                        º±±
±±ºRaphael Z.  ³28/05/08³145205³Ajuste na funcao fCalCDias para nao calcularº±±
±±º            ³        ³      ³Vale Transporte para Argentina              º±±
±±ºMarcelo     ³02/07/08³147181³Ajuste na funcao fCalCDias para nao calcularº±±
±±º            ³        ³      ³Vale Transp. e Vale Ref. p/ Rep.Dominicana. º±±
±±ºMarcelo     ³19/09/08³153073³Ajuste na funcao fCalCDias para nao calcularº±±
±±º            ³        ³      ³Vale Transp. e Vale Ref. para o Chile.      º±±
±±ºTatiane M.  ³21/07/09³018218³ Ajustes no fontes para não deixar fixo o   º±±  
±±º            ³        ³  2009³ tamanho do campo filial.                   º±±  
±±ºMauricioMR  ³13/10/10³023508³ Ajustes para disponibilizar conceito de vl º±±  
±±º            ³        ³  2010³ transporte e vl refeicao se os campos cor- º±±
±±º            ³        ³      ³ respondentes estiverem disponiveis.	    º±±
±±ºÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºAdemar Jr.  ³12/01/13³Prj.: M12RH02   ³-BRA-Tratamento dos novos campos: º±±
±±º            ³        ³Req.: REQ127_001³     RCG_VALIM e RCF_DALIM        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³Cecilia C.  ³16/01/13³REQ   ³ Ajustes para bloqueio de rescisão          º±±
±±³            ³        ³1483  ³ Protheus versão 11.8                       º±±
±±³Fabio G.    ³28/06/13³THIWIQ³ Ajuste  para Atualizacao do Browse apos    º±±
±±³            ³        ³      ³ Inclusao de periodos.                      º±±   
±±³Claudinei S.³30/10/13³THWTI9³ Ajuste no help dos campos RCF_FECHAD e     º±±
±±³            ³        ³      ³ RCF_CONTAB.                                º±±
±±³Renan Borges³18/06/14³TPZVQJ³ Ajuste na validação dos campos dos campos  º±±
±±³            ³        ³      ³ "Qt. Hrs Trab." e "Qt. Hrs DSR.".          º±±
±±³Christiane V³03/10/14³TQDTHG³ Liberar o acesso a rotina de bloqueios por º±± 
±±³            ³        ³      ³ período na versão P11.80.                  º±± 
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPEA400()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAreaRCF		:= RCF->( GetArea() ) 
Local aIndex		:= {}
Local cFiltra		:= ""

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Define Array contendo as Rotinas a executar do programa      ³
³ ----------- Elementos contidos por dimensao ------------     ³
³ 1. Nome a aparecer no cabecalho                              ³
³ 2. Nome da Rotina associada                                  ³
³ 3. Usado pela rotina                                         ³
³ 4. Tipo de Transa‡„o a ser efetuada                          ³
³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
³    2 - Simplesmente Mostra os Campos                         ³
³    3 - Inclui registros no Bancos de Dados                   ³
³    4 - Altera o registro corrente                            ³
³    5 - Remove o registro corrente do Banco de Dados          ³
³    6 - Copiar                                                ³
³    7 - Legenda                                               ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private aRotina := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina

Private bFiltraBrw	:= { || NIL }
Private cCadastro   := OemToAnsi( STR0001 ) 				//"Calendario "
Private lBloqRes := .F. //habilita o bloqueio de rescisao  CECI

If GetRpoRelease() >= "R7" .And. cPaisLoc=="BRA" 
    lBloqRes := .T.
EndIf

If cPaisLoc == "BRA"
	AcertSX3()
Endif

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cFiltra		:= ChkRh( FunName() , "RCF" , "1" )
bFiltraBrw 	:= { || FilBrowse( "RCF" , @aIndex , @cFiltra ) }
Eval( bFiltraBrw )

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Chama a Funcao de Montagem do Browse                                   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
mBrowse( 6 , 1 , 22 , 75 , "RCF" , , , , , , )
	
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Deleta o filtro utilizando a funcao FilBrowse                     	 ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
EndFilBrw( "RCF" , aIndex )
	
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Restaura os Dados de Entrada 											 ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
RestArea( aAreaRCF ) 

Return( NIL )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³GPA400Manu³ Autor ³Natie Sugahara         ³ Data ³01/12/2003³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Manutencao da Rotina de Cadastro de Calendario              ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³GPA400Manu( cAlias , nReg , nOpcX )							³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³cAlias = Alias do arquivo                                   ³
³          ³nReg   = Numero do registro                                 ³
³          ³nOpc   = Numero da opcao selecionada                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPA400()	                                                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function GPA400MANU( cAlias , nReg , nOpc )

Local cKey			:= ''  //--RCF->(RCF_FILIAL+RCF_ANO+RCF_MES+RCF_TNOTRA+RCF_SEMANA) 
Local bKey			:= NIL
Local aFields		:= {}
Local aColsRec		:= {}
Local aAltera		:= {}
Local aNaoAltera	:= {}
Local aNotFields	:= {}
Local aVirtChoice	:= {}
Local aVirtGd		:= {}
Local aVisualChoice := {}
Local aVisualGD		:= {} 
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local bSet15		:= { || NIL }
Local bSet24		:= { || NIL }
Local nOpcAlt		:= 0.00
Local nUsado		:= 0.00
Local nX			:= 0.00
Local nXs			:= 0.00
Local nPosDiaMes	:= 0.00
Local nPosDesDia	:= ""
Local dData			:= ctod("//")

Private	oDlg		:= NIL
Private oEnchoice	:= NIL
Private oGetDados	:= NIL

Private aEnchoice	:= {}
Private aColsEnChoice := {}
Private aHeader		:= {}
Private aCols		:= {}
Private aSvCols		:= {}
Private aSvEnchoice	:= {}

Begin Sequence

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta os Dados para a GetDados							   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	IF ( nOpc == 3  ) //Inclusao
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Quando For Inclusao Posiciona o RCF No Final do Arquivo	   ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		GPA400Inc( @nReg ) 
	EndIF 
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta os Dados para a Enchoice							   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
	aColsEnChoice	:= RCF->(GdMontaCols(@aEnChoice		,;	//01 -> Array com os Campos do Cabecalho da GetDados
										@nXs			,;	//02 -> Numero de Campos em Uso
										@aVirtChoice	,;  //03 -> [@]Array com os Campos Virtuais
										@aVisualChoice	,;	//04 -> [@]Array com os Campos Visuais
										NIL				,;  //05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols
										{ "RCF_FILIAL" },;	//06 -> Opcional, Campos que nao Deverao constar no aHeader
										NIL				,;	//07 -> [@]Array unidimensional contendo os Recnos
										NIL		   	))	//08 -> Alias do Arquivo Pai


	aSvEnchoice		:= aClone( aColsEnChoice )
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Cria as Variaveis de Memoria e Carrega os Dados Conforme o ar³
	³ quivo														   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	For nX := 1 To nXs
		aAdd( aFields , aEnchoice[ nX , 02 ] )
		Private &( "M->"+aEnchoice[ nX , 02 ] ) := aColsEnChoice[ 01 , nX ]
	Next nLoop
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Define os Campos Editaveis na Enchoice Apenas na Inclusao( 3 )³
	³ou Alteracao(4)											   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	IF ( ( nOpc == 3 ) .or. ( nOpc == 4 ) )

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Define cpos como nao editaveis na  alteracao       		   ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If nOpc == 4 
			aadd(aVisualChoice,"RCF_ANO" )		
			aadd(aVisualChoice,"RCF_MES" )		
			aadd(aVisualChoice,"RCF_TNOTRA" )
			aadd(aVisualChoice,"RCF_SEMANA" )			
		Endif	
		nXs := Len( aVisualChoice )
		For nX := 1 To nXs
			aAdd( aNaoAltera , aVisualChoice[ nX ] )
		Next nX
		nXs := Len( aFields ) 
		For nX := 1 To nXs
			IF ( aScan( aNaoAltera , { |cNaoA| cNaoA == aFields[ nX ] } ) == 0.00 )
				aAdd( aAltera , aFields[ nX ] )
			EndIF
		Next nX
	
	EndIF
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta os Dados para a GetDados							   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdd( aNotFields , "RCG_FILIAL"  )
	aAdd( aNotFields , "RCG_TNOTRA"  )
	aAdd( aNotFields , "RCG_SEMANA"  )
	aAdd( aNotFields , "RCG_ANO"  )
	aAdd( aNotFields , "RCG_MES"  )

	bSeekWhile	:= {|| RCG->RCG_FILIAL + RCG->RCG_ANO + RCG->RCG_MES + RCG->RCG_TNOTRA + RCG->RCG_SEMANA }
	cKey		:= (RCF->RCF_FILIAL + RCF->RCF_ANO + RCF->RCF_MES + RCF->RCF_TNOTRA + RCF->RCF_SEMANA ) 

	aCols 	:= RCG->( GdMontaCols( 	@aHeader 	,; 
									@nUsado 	,; 
									@aVirtGd 	,; 
									@aVisualGd  ,; 
									"RCG" 		,; 
									aNotFields  ,;  
									@aColsRec   ,; 
									"RCG"		,;
									cKey 		,;
									bSeekWhile		) )


	aSvCols	:= aClone( aCols )
	
	If nOpc <> 3 				//-- Se nao for inclusao 
		nPosDiaMes	:=	GdFieldPos( "RCG_DIAMES" ,aHeader ) 
		nPosDesDia	:=	GdFieldPos( "RCG_DESDIA" ,aHeader ) 
		For nX := 1 To Len( aCols )
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Carrega a Descricao DO Dia do Mes      					   ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			dData	:= acols[nX,nPosDiaMes]
			aCols[ nX , nPosDesDia] := GPEDiaSem(dData)
		Next nX
			
	Endif
	                 
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize() 
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 } 
	aAdd( aObjCoords , { 015 , 080 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
	
	/* 
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta o Dialogo Principal                                    ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	SetaPilha()
		DEFINE MSDIALOG oDlg TITLE OemToAnsi( cCadastro ) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL 
		
			oEnchoice	:= MsmGet():New( "RCF" , nReg , nOpc , NIL , NIL , NIL , aFields , aObjSize[1] , aAltera , NIL , NIL , NIL , oDlg , NIL , .F. )
			oGetDados	:= MsGetDados():New(aObjSize[2,1],aObjSize[2,2],aObjSize[2,3],aObjSize[2,4],nOpc,"GPA400LinOk"     ,""      ,""       ,.F.     ,NIL   ,2      ,NIL   , Len(aCols) ) 
    		oGetDados:oBrowse:bGotFocus := { || MontaCalend() }
    		bSet15		:= { ||IF( Obrigatorio( oEnchoice:aGets , oEnchoice:aTela ).AND. EnchoTudOk( oEnchoice ) ,( nOpcAlt := 1.00 , oDlg:End() ,oGetDados:oBrowse:Refresh(.T.) ) , ( nOpcAlt := 0.00 , .F. ) ) }
			bSet24		:= {||oDlg:End() } 
			ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24,  )
		SetaPilha()                          
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Quando Confirmada a Opcao e Nao for Visualizacao Grava ou   Ex³
	³clui as Informacoes do RCF e RCG							   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	IF nOpcAlt = 1 .and. nOpc!= 2
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Gravando/Incluido ou Excluindo Informacoes do RCF/RCG        ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		GPA400Grava( nOpc , nReg , aEnchoice , aVirtChoice , aHeader , aCols )
	EndIF

End Sequence
	
Return(nil)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³gpa400TudoOK³Autor³Natie Sugahara         ³ Data ³02/12/2003³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³                                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³gpa400TudoOK( oBrowse )									    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³GPA400()	                                                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function GPA400LinOk( oBrowse ) 
Local lLinOk	:= .T. 
Return( lLinOk )


Function gpa400TudoOK( oBrowse )
Return( GPA400LinOk( oBrowse ) )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³GPA400Grava  ³Autor³Natie Sugahara        ³ Data ³18/06/2002³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³                                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³GPA400()	                                                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function GPA400Grava(	nOpc		,;	//Opcao de Acordo com aRotina
							 	nReg		,;	//Numero do Registro do Arquivo Pai ( RCF )
							 	aEnchoice	,;	//Campos do Arquivo Pai ( RCF ) Mesma Estrutura do aHeader
							 	aVirtChoice ,;	//Campos Virtuais do Arquivo Pai ( RCF )
							 	aHeader		,;	//Campos do Arquivo Filho ( RCG )
							 	aCols		 ;	//Itens do Arquivo Filho ( RCG )
							  )
							  
Local cCampo		:= ""
Local cKey			:= ""
Local nChoice		:= 0.00
Local nChoices		:= 0.00
Local nHeaders		:= 0.00
Local nCols			:= 0.00
Local nX			:= 0
Local nY			:= 0 
Local xConteudo 	:= ""
Local nDeleted		:= 0.00

DEFAULT nOpc		:= 0.00
DEFAULT nReg		:= 0.00
DEFAULT aEnchoice	:= {}
DEFAULT aVirtChoice	:= {}
DEFAULT aHeader		:= {}
DEFAULT aCols		:= {}

nChoices			:= Len(		aEnchoice	)
nHeaders			:= Len(		aHeader		)
nCols				:= Len(		aCols		)
nDeleted			:= Len(aHeader) + 1 

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Se for Exclusao ( nOpc == 5 )								   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
IF ( nOpc == 5 )
	Begin Transaction
		
		IF !Empty( nReg )
			RCF->( dbGoto( nReg ) )
			cKey	:= 	RCF->(RCF_FILIAL + RCF_ANO + RCF_MES  + RCF_TNOTRA+ RCF_SEMANA)
			RecLock( "RCF" , .F. , .F. )
			fDeletaItens(cKey)
			RCF->( dbDelete() )
			RCF->( MsUnLock() )
		Endif
		
	End Transaction
	
	//?- Processa Alteracoes na Tabela RG3
	If SX2->(dbSeek("RG3",.F.))
		MsAguarde( {|| fGravaRg3( nOpc ) }, "Atualizacao", "Atualizando Tabela de Acessos..." )
	EndIf
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Se for Inclusao/Alteracao ( nOpc == 3 .or. nOpc == 4 )	   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
ElseIF ( nOpc == 3 .or. nOpc == 4 )

	For nChoice := 1 To nChoices
		aColsEnChoice[ 01 , nChoice ] := &( "M->"+aEnchoice[ nChoice , 02 ] )
	Next nChoice
    
	//-- Com para os arrays na alteracao caso não houve modificacao nao grava
	If nOpc == 4 .and. ( fCompArray( aCols , aSvCols ) )  .and. fCompArray( aColsEnChoice , aSvEnchoice)
		Return
	Endif 

	Begin Transaction
	
		IF !Empty( nReg )				//-- ALTERACAO 
			RCF->( dbGoto( nReg ) )
			RecLock( "RCF" , .F. , .F. )
		Else							//-- INCLUSAO 
			RecLock( "RCF" , .T. , .F. )
			RCF->RCF_FILIAL := xFilial( "RCF" )
		EndIF

		For nChoice := 1 To nChoices
			IF ( aScan( aVirtChoice , { |cCpo| ( cCpo == aEnchoice[ nChoice , 02 ] ) } ) == 0.00 )
				RCF->( &( aEnchoice[ nChoice , 02 ] ) ) := &( "M->"+aEnchoice[ nChoice , 02 ] )
			EndIF
		Next nChoice

		cKey	:= RCF->(RCF_FILIAL+ RCF_ANO + RCF_MES + RCF_TNOTRA + RCF_SEMANA)
		RCF->( MsUnLock() )

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Deleta Itens Anterior para Gravar nova aCols                  ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		fDeletaItens(cKey)
	
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Grava dados do aCols                                         ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		dbSelectArea("RCG")
		For nX := 1 To nCols 
			If !aCols[ nX , nDeleted ] 
				RecLock( "RCG" , .T. , .T. )
				RCG->RCG_FILIAL	:= RCF->RCF_FILIAL
				RCG->RCG_TNOTRA	:= RCF->RCF_TNOTRA
				RCG->RCG_SEMANA	:= RCF->RCF_SEMANA
				RCG->RCG_ANO	:= RCF->RCF_ANO
				RCG->RCG_MES	:= RCF->RCF_MES
				xConteudo	:= ""
				For nY := 1 To nHeaders 
					cCampo    	:= Trim(aHeader[ny][2])
					xConteudo	:= aCols[nX,ny]
					&cCampo 	:= xConteudo
				Next nY 
				RCG->( MsUnlock() )
			EndIF
			
		Next nX
		
	End Transaction
	
	//?- Processa Alteracoes na Tabela RG3
	If SX2->(dbSeek("RG3",.F.))
		MsAguarde( {|| fGravaRg3( nOpc ) }, "Atualizacao", "Atualizando Tabela de Acessos..." )
	EndIf
	
EndIF

Return( NIL )


/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fDeletaItens³Autor³Natie Sugahara         ³ Data ³01/12/2003³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Efetua Delecao dos itens                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³GPA400INC( nReg )											³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³nReg -> Registro Corrente									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPA400()	                                                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function  fDeletaItens(cKey)

dbSelectArea("RCG")
dbSeek( cKey )
While !RCG->(eof()) .AND. RCG->(RCG_FILIAL+RCG_ANO+RCG_MES+ RCG_TNOTRA+ RCG_SEMANA ) ==  cKey 
	RecLock( "RCG" , .F. , .F. )
	RCG->( dbDelete() )
	RCG->( MsUnLock() )
	RCG->( dbSkip()) 
Enddo	

Return 


/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³GPA400INC ³ Autor ³Natie Sugahara         ³ Data ³18/06/2002³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Reinicializa nReg e Posiciona Ponteiro no Final do Arquivo  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³GPA400INC( nReg )											³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³nReg -> Registro Corrente									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPA400()	                                                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function GPA400Inc( nReg )

RCF->( dbGoBottom() )
RCF->( dbSkip() )
nReg := 0.00

Return( NIL )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fNewAcols ³ Autor ³ Natie Sugahara      	³ Data ³ 01/12/03 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna Dia da Semana                              		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function  fNewAcols(dDataIni, dDataFim, cCompet , nHrsDia )

Local cAliasRCG	:= "RCG"
Local nPrim_Dia	:= day(dDataIni)
Local nUlt_Dia  := day(dDataFim) 
Local nDias 	:= Max( (nUlt_dia - nPrim_dia )+1 ,0 ) 
Local nTam		:= Len(aHeader)+1 
Local dData		:= CtoD("//") 
Local aAReaRCF	:= RCF->(GetArea()) 
Local aNotFields:= { "RCG_FILIAL" ,"RCG_TNOTRA" ,"RCG_SEMANA" , "RCG_ANO" , "RCG_MES" }
Local nCnt		:= 0

Local nPosDiaMes	:=  GdFieldPos( "RCG_DIAMES" ,aHeader )
Local nPosDesdia	:=  GdFieldPos( "RCG_DESDIA" ,aHeader )
Local nPosTipdia	:=  GdFieldPos( "RCG_TIPDIA" ,aHeader )
Local nPosVTrans	:=  GdFieldPos( "RCG_VTRANS" ,aHeader )
Local nPosDifTra	:=  GdFieldPos( "RCG_DIFTRA" ,aHeader )
Local nPosvRefei	:=  GdFieldPos( "RCG_VREFEI" ,aHeader )
Local nPosvAlime	:=  GdFieldPos( "RCG_VALIM"  ,aHeader )					//-- Dias de Vale Alimentacao
Local nPosHrsTra	:=  GdFieldPos( "RCG_HRSTRA" ,aHeader )
Local nPosHrsDsr	:=  GdFieldPos( "RCG_HRSDSR" ,aHeader )

/* 
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta aCols com  os dados de acordo com   competencia        ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	M->RCG_TNOTRA	:= M->RCF_TNOTRA
	M->RCG_ANO		:= M->RCF_ANO
	M->RCG_MES		:= M->RCF_MES
	M->RCG_SEMANA	:= M->RCF_SEMANA 

aColsAux := Array(nDias, nTam )

For nCnt := 1 To nDias
	nUsado	:= 0
	If nCnt = 1
		dData		:= CtoD(Strzero(nPrim_dia,2) +"/"+ substr(cCompet,5,2) + "/" + substr(cCompet,1,4)  ,"DDMMYY")
	Else
		dData		:= dData + 1
	Endif
	dbSelectArea("SX3")
	dbSetOrder(1)
	SX3->(dbSeeK("RCG"))
	While !Eof() .and. X3_ARQUIVO == cAliasRCG 
		If x3uso(X3_USADO) .and. cNivel >= X3_NIVEL  .and. ! aScan(aNotFields,AllTrim(X3_CAMPO)) > 0
			nUsado++
			If X3_CAMPO = "RCG_DIAMES"
				aColsAux[nCnt,nPosDiaMes] := dData							//-- Dia do Mes 
			ElseIF X3_CAMPO = "RCG_DESDIA"
				cRet	:=	GPEDiaSem(dData)     				 						//-- Descricao do dia da Semana
				aColsAux[nCnt,nPosDesDia] := cRet
			ElseIf X3_CAMPO = "RCG_TIPDIA"
				cRet	:= RetTipoDia(dData )   										//-- Trabalhado/Não Trabnalhado/Dsr/Feriado	
				aColsAux[nCnt,nPosTipDia] := cRet							
			Elseif X3_CAMPO = "RCG_VTRANS"												//-- Utiliza Vale Transporte  (1=sim; 2=Nao)
					If( Alltrim( Upper( Cdow( dData  ))) == "SATURDAY" .or.;
					    Alltrim( Upper( Cdow( dData  ))) == "SUNDAY"   )
						IF (nPosVTrans > 0 ) 
							aColsAux[nCnt,nPosVTrans] := "2"  
						Endif	
					Else                     
						IF (nPosVTrans > 0 ) 
							aColsAux[nCnt,nPosVTrans] := "1" 
						Endif	
					Endif	
			Elseif X3_CAMPO = "RCG_DIFTRA"												//-- Dif. de Vale Transporte  (1=sim; 2=Nao) 
				aColsAux[nCnt,nPosDifTra] := "2" 
			Elseif X3_CAMPO = "RCG_VREFEI"			                					//-- Utiliza Vale Refeicao    (1=sim; 2=Nao)
				If( Alltrim( Upper( Cdow( dData   ))) == "SATURDAY" .or. ;
				    Alltrim( Upper( Cdow( dData   ))) == "SUNDAY"     )
			    	IF (nPosvRefei > 0 )   
						aColsAux[nCnt,nPosvRefei] := "2" 
					Endif	
				Else     
					IF (nPosvRefei > 0 ) 
						aColsAux[nCnt,nPosvRefei] := "1"  
					Endif	
				Endif
			Elseif X3_CAMPO = "RCG_VALIM"			                					//-- Utiliza Vale Refeicao    (1=sim; 2=Nao)
				If( Alltrim( Upper( Cdow( dData   ))) == "SATURDAY" .or. ;
				    Alltrim( Upper( Cdow( dData   ))) == "SUNDAY"     )
			    	IF (nPosvAlime > 0 )   
						aColsAux[nCnt,nPosvAlime] := "2" 
					Endif	
				Else     
					IF (nPosvAlime > 0 ) 
						aColsAux[nCnt,nPosvAlime] := "1"  
					Endif	
				Endif
			ElseIf 	X3_CAMPO = "RCG_HRSTRA"	
				If( Alltrim( Upper( Cdow( dData  ))) == "SATURDAY" .or. ;
				    Alltrim( Upper( Cdow( dData  ))) == "SUNDAY"   )
					aColsAux[nCnt,nPosHrsTra] := 0 
				Else
					aColsAux[nCnt,nPosHrsTra] := nHrsDia
				Endif	
			ElseIf 	X3_CAMPO = "RCG_HRSDSR"	
				If ( Alltrim( Upper( Cdow( dData  ))) == "SUNDAY"   )
					aColsAux[nCnt,nPosHrsDsr] := nHrsDia
				Else
					aColsAux[nCnt,nPosHrsDsr] := 0 
				Endif						
			Else	
				aColsAux[nCnt,nUsado] := &(cAliasRCG+"->"+X3_CAMPO)
			EndIF
		Endif	
		SX3->(dbSkip()) 
	EndDo
	aColsAux[nCnt,nTam] 	:= .F.  														//-- Se Linha Deletada 
Next 

RestArea(aAreaRCF)
Return(aClone(aColsAux) ) 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³GPEDiaSem ³ Autor ³ Natie Sugahara      	³ Data ³ 01/12/03 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna Dia da Semana                              		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function GPEDiaSem(dData)
LOCAL aDias := {oemToAnsi(STR0013),oemToAnsi(STR0014),oemToAnsi(STR0015),oemToAnsi(STR0016),oemToAnsi(STR0017),oemToAnsi(STR0018),oemToAnsi(STR0019) }
Return(aDias[Dow(dData)])

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³RetTipoDia³ Autor ³ Natie Sugahara      	³ Data ³ 01/12/03 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica Turno de Trabalho                       		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function   RetTipoDia( dDataRef ) 
Local cRet		:= "1"               					//- Tipo do Dia (1=Trabalhado;2=Nao Trabalhado;3=DSR;4=Feriado

If Alltrim(Upper(Cdow(dDataRef))) = "SUNDAY"
	cRet	:= "3"
ElseIf  Alltrim(Upper(Cdow(dDataRef))) = "SATURDAY" 
	cRet	:= "2"
Endif
Return(cRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fCalCDias ³ Autor ³ Natie Sugahara      	³ Data ³ 01/12/03 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula os valores de Dias Trab/DSR/V.T./V.F               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fCalCDias( cCampo , cValor )
Local nPosDiaMes	:=  0
Local nPosTipdia	:=  0
Local nPosVTrans	:=  0
Local nPosDifTra	:=  0
Local nPosvRefei	:=  0
Local nPosvAlime	:=  0
Local nDiasTrab		:=  0
Local nDiasNTrab	:=  0
Local nDiasDSR		:=  0 
Local nDiasVT		:=  0 
Local nDiasDif		:=  0
Local nDiasRef		:=  0 
Local nDiasAli		:=  0 
Local nDiasNUtil	:=  0
Local nPosHrsTra	:=  0
Local nPosHrsDsr	:=  0

If ValType(oEnchoice) = "O" .and. ValType(oGetDados) = "O" 

	nPosDiaMes	:=  GdFieldPos( "RCG_DIAMES" ,aHeader )	
	nPosTipdia	:=  GdFieldPos( "RCG_TIPDIA" ,aHeader )                	//-- Trabalhado / Nao Trabalhado 
	nPosVTrans	:=  GdFieldPos( "RCG_VTRANS" ,aHeader )					//-- Dia de Utilizacao de V.T.
	nPosDifTra	:=  GdFieldPos( "RCG_DIFTRA" ,aHeader )					//-- Dias de Dif. de Vale Transp.
 	nPosvRefei	:=  GdFieldPos( "RCG_VREFEI" ,aHeader )					//-- Dias de Vale Refeicao
 	nPosvAlime	:=  GdFieldPos( "RCG_VALIM"  ,aHeader )					//-- Dias de Vale Alimentacao
	nPosHrsTra	:=  GdFieldPos( "RCG_HRSTRA" ,aHeader )
	nPosHrsDsr	:=  GdFieldPos( "RCG_HRSDSR" ,aHeader )

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Atualiza aCols   com  novos Valores p/ calcular              ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If cCampo == "RCG_TIPDIA"
		aCols[oGetDados:oBrowse:nAt,nPosTipdia]:= cValor 
		If ( nPosVTrans > 0 ) 
			aCols[oGetDados:oBrowse:nAt,nPosVTrans]:= If(cValor $ "1/2",cValor,"2") //-- Atualiza  o Valor do Vale Transporte 	
		EndIf    
		If ( nPosvRefei > 0 ) 
			aCols[oGetDados:oBrowse:nAt,nPosvRefei]:= If(cValor $ "1/2",cValor,"2") //-- Atualiza  o Valor do Vale Refeicao
		EndIf
		If ( nPosvAlime > 0 ) 
			aCols[oGetDados:oBrowse:nAt,nPosvAlime]:= If(cValor $ "1/2",cValor,"2") //-- Atualiza  o Valor do Vale Alimentacao
		EndIf
		aCols[oGetDados:oBrowse:nAt,nPosHrsTra]:= If(cValor $ "2/4",0 ,IF(cValor="1",M->RCF_HRSDIA,0             )   ) //-- Atualiza  Hrs Trabalhadas 
		aCols[oGetDados:oBrowse:nAt,nPosHrsDsr]:= If(cValor $ "2/4",0 ,IF(cValor="1",0            ,M->RCF_HRSDIA )   ) //-- Atualiza  Hrs DSR 
		
	ElseIf cCampo =="RCG_VTRANS"
		If aCols[oGetDados:oBrowse:nAt,nPosTipdia] != "1" 
			Help(" ",1,"NTRABALHA") 							// -- Este dia Esta como "Nao Trabalhado/ Nao é possivel informar V.T ou V.R para dias nao trabalhados" 
			Return (.F.)
		Endif
		IF (nPosVTrans > 0)
			aCols[oGetDados:oBrowse:nAt,nPosVTrans]:= cValor 
		Endif
	ElseIf cCampo =="RCG_DIFTRA"
		If aCols[oGetDados:oBrowse:nAt,nPosTipdia] != "1" 
			Help(" ",1,"NTRABALHA") 							// -- Este dia Esta como "Nao Trabalhado/ Nao é possivel informar V.T ou V.R para dias nao trabalhados" 
			Return (.F.)
		Endif
		aCols[oGetDados:oBrowse:nAt,nPosDifTra]:= cValor
	ElseIf cCampo =="RCG_VREFEI" 
		If aCols[oGetDados:oBrowse:nAt,nPosTipdia] != "1" 
			Help(" ",1,"NTRABALHA")
			Return (.F.)
		Endif
		If (nPosvRefei > 0)   
			aCols[oGetDados:oBrowse:nAt,nPosvRefei]:= cValor
		Endif	
	ElseIf cCampo =="RCG_VALIM"
		If aCols[oGetDados:oBrowse:nAt,nPosTipdia] != "1" 
			Help(" ",1,"NTRABALHA")
			Return (.F.)
		Endif
		If (nPosvAlime > 0)   
			aCols[oGetDados:oBrowse:nAt,nPosvAlime]:= cValor
		Endif
	Endif
	oGetDados:oBrowse:Refresh(.T.)
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Efetua a Somatoria                                           ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	Aeval(aCols,{|x,y| 	nDiasTrab += If( aCols[y,nPosTipDia] == "1"     ,1 ,0 ) ,;
	                 	nDiasNTrab+= If( aCols[y,nPosTipDia] == "2"     ,1 ,0 ) ,;
	                 	nDiasDSR  += If( aCols[y,nPosTipDia] != "1" .and.        ;
	                 					 aCols[y,nPosTipDia] != "2"     ,1 ,0 ) ,;
	        			nDiasDif  += If(( (nPosDifTra > 0) .And. aCols[y,nPosDifTra] == "1" )   ,1 ,0 ) ,;
	                	nDiasRef  += IF(( (nPosvRefei > 0) .And. aCols[y,nPosvRefei] == "1" )    ,1 ,0 ) ,; 
					   	nDiasVt	  += If( ((Alltrim( Upper( Cdow(    aCols[y,nPosDiaMes] ))) != "SATURDAY" .AND. ; 
					 		     		   Alltrim( Upper( Cdow(     aCols[y,nPosDiaMes] ))) != "SUNDAY"  ) .and. ;
					 			           ( (nPosVTrans > 0) .And.  aCols[y,nPosVTrans ] == "1") ),1 ,0 ) ,;
					 	nDiasNUtil+= If( ((Alltrim( Upper( Cdow(    aCols[y,nPosDiaMes] ))) == "SATURDAY" .or. ; 
					 					   Alltrim( Upper( Cdow(     aCols[y,nPosDiaMes] ))) == "SUNDAY"  ) .and. ;
					 				       (( nPosVTrans > 0) .And.  aCols[y,nPosVTrans ] == "1") ),1 ,0 ) ,;                            
	                	nDiasAli  += IF(( (nPosvAlime > 0) .And. aCols[y,nPosvAlime] == "1" )    ,1 ,0 ) ; 
		       })
	/* 
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Atualiza os Campos da Enchoice                               ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	M->RCF_DIATRA		:= nDiasTrab	//-- Dias Trabalhados
	M->RCF_DIADSR       := nDiasDsr		//-- Dias de DSR 
	M->RCF_DNTRAB		:= nDiasNTrab	//-- Dias Nao trabalhados
	M->RCF_DUTILT       := nDiasVT 		//-- Dias Uteis V.T. 
	M->RCF_DNUTIL		:= nDiasNUtil 	//-- Dias Nao Uteis de V.T.
	M->RCF_DDIFVT		:= nDiasDif 	//-- Dias de Dif. Vale Transporte 
	M->RCF_DREFEI		:= nDiasRef		//-- Dias de V.Refeicao 
	M->RCF_DALIM		:= nDiasAli		//-- Dias de V.Alimentacao
	
	oEnchoice:Refresh()
	
Endif
	
Return(.T.) 

                                             
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VldSemana ³ Autor ³ Natie Sugahara      	³ Data ³ 01/12/03 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua Validacao da semana                       		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function  VldSemana(cRCFSemana )

/* 
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Valida a SEmana que podera se bb ( valida p/todas as semanas ou ate "52"          ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If !Empty(cRCFSemana) .and. !Entre("01","52",cRCFSemana )
	Return(.F.) 
Endif
	
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VldDtIni 	³ Autor ³ Natie Sugahara      	³ Data ³ 01/12/03 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica Data inical e compativel com Competencia          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
FUNCTION VldDtIni(dDtIni,dDtFim,cMes,cAno)

Local cAnoMesI	:= MesAno(dDtIni)
Local cAnoMesX	:= cAno+cMes

/* 
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Validacao do Campo Data Inicial                                                    |
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If NaoVazio()
	If !Empty(dDtIni)  .and.  cAnoMesX # cAnoMesI 
		Help(" ",1,"PERIMCOMPA")  		//Periodo digitado esta imcompativel com  a Competencia ( Mes/Ano) informado.
		Return(.F.)
	Endif	
	If !Empty(dDtFim)  .and.  dDtIni > dDtFim 
		Help(" ",1,"DATA2INVAL")
		Return(.F.)
	Endif	
Endif

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VldDtFim	³ Autor ³ Natie Sugahara      	³ Data ³ 01/12/03 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica Data Fim eh maior que a Dt Inicial e			  ³±±
±±|          ³ se a Data Final eh compativel com  a Competencia           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
FUNCTION VldDtFim(dDtIni,dDtFim,cMes,cAno) 

Local cAlias 	:= Alias()
Local cAnoMesF	:= MesAno(dDtFim)        
Local cAnoMesX	:= cAno+cMes

If NaoVazio() .And. !Empty(dDtFim)
	If  cAnoMesX < cAnoMesF 
		Help(" ",1,"PERIMCOMPA")  		//Periodo digitado esta imcompativel com  a Competencia ( Mes/Ano) informado.
		Return(.F.)
	ElseIf dDtFim < dDtIni
		Help(" ",1,"DATA2INVAL")
		Return(.F.) 
	Endif
Endif
dbSelectArea( cAlias )

Return(.T.) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA400   ºAutor  ³Microsiga           º Data ³  01/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MontaCalend()

Local aLstEnchoice	:= aClone( aColsEnChoice )
Local lRet			:= .T.

Begin Sequence

	//--Atualizar a DataIni e DataFim par comparacao	
	GdFieldPut( "RCF_TNOTRA" 	,;
				GdFieldGet( "RCF_TNOTRA" , 1 , .F. , aEnchoice , aColsEnChoice ) ,;
				1				,;
				aEnchoice		,;
				aLstEnchoice	,;
			   )

	GdFieldPut( "RCF_SEMANA" 	,;
				GdFieldGet( "RCF_SEMANA" , 1 , .F. , aEnchoice , aColsEnChoice ) ,;
				1				,;
				aEnchoice		,;
				aLstEnchoice	,;
			   )

	GdFieldPut( "RCF_DTINI" 	,;
				GdFieldGet( "RCF_DTINI" , 1 , .F. , aEnchoice , aColsEnChoice ) ,;
				1				,;
				aEnchoice		,;
				aLstEnchoice	,;
			   )

	GdFieldPut( "RCF_DTFIM" 	,;
				GdFieldGet( "RCF_DTFIM" , 1 , .F. , aEnchoice , aColsEnChoice ) ,;
				1				,;
				aEnchoice		,;
				aLstEnchoice	,;
			   )

	//--SALVA VARIAVEL DE MEMORIA EM ARRAY PARA COMPRAR SE HOUVE ALTERACAO

	GdFieldPut( "RCF_TNOTRA" 	,;
				M->RCF_TNOTRA   ,;
				1				,;
				aEnchoice		,;
				aColsEnChoice	,;
			   )

	GdFieldPut( "RCF_SEMANA" 	,;
				M->RCF_SEMANA	,;
				1				,;
				aEnchoice		,;
				aColsEnChoice	,;
			   )

	GdFieldPut( "RCF_DTINI" 	,;
				M->RCF_DTINI	,;
				1				,;
				aEnchoice		,;
				aColsEnChoice	,;
			   )

	GdFieldPut( "RCF_DTFIM" 	,;
				M->RCF_DTFIM	,;
				1				,;
				aEnchoice		,;
				aColsEnChoice	,;
			   )

	//--Compara DataIni e DataFim e Verifica se Houve alteracao
	
	IF (;
			GdFieldGet( "RCF_TNOTRA" , 1 , .F. , aEnchoice , aColsEnChoice ) == GdFieldGet( "RCF_TNOTRA" , 1 , .F. , aEnchoice , aLstEnchoice ) .and.	;
			GdFieldGet( "RCF_SEMANA" , 1 , .F. , aEnchoice , aColsEnChoice ) == GdFieldGet( "RCF_SEMANA" , 1 , .F. , aEnchoice , aLstEnchoice ) .and. ;
			GdFieldGet( "RCF_DTINI"  , 1 , .F. , aEnchoice , aColsEnChoice ) == GdFieldGet( "RCF_DTINI"  , 1 , .F. , aEnchoice , aLstEnchoice ) .and.	;
			GdFieldGet( "RCF_DTFIM"  , 1 , .F. , aEnchoice , aColsEnChoice ) == GdFieldGet( "RCF_DTFIM"  , 1 , .F. , aEnchoice , aLstEnchoice )	   	;
		)			
		Break
	EndIF

	IF !( lRet := Obrigatorio( oEnchoice:aGets , oEnchoice:aTela ) )
		Break
	EndIF

	IF !( lRet := EnchoTudOk( oEnchoice ) )
		Break
	EndIF

	/* 
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta aCols com os dados de acordo com   competencia  e periodo Desejado          ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
 	MsgRun(OemToAnsi("Montando Calendario ..."),OemToAnsi("Aguarde"),{|| aCols	:= fNewAcols( M->RCF_DTINI, M->RCF_DTFIM , M->RCF_ANO+M->RCF_MES,M->RCF_HRSDIA )}) //" Montando Calendario"###"Aguarde"
	aSvCols	:= aClone( aCols )
	oGetDados:oBrowse:nAt
	oGetDados:oBrowse:Refresh(.T.)
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Calcula os valores de Dias Trab/DSR/V.T./V.F                 ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	fCalCDias()

End Sequence
	
Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VldHrsDia ³ Autor ³ Natie Sugahara      	³ Data ³ 01/12/03 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida Qtde de horas trabalhadas p/dia              		  ³±±
±±³          ³Alimenta os campos da aCols onde sao informadas as qtde de  ³±±
±±|          ³de horas trabalhadas por dia                        		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
FUNCTION VldHrsDia(nHrsDia)

Local cAlias := Alias() 
Local nPosHrsTra	:= 0
Local nPosHrsDsr	:= 0
Local nPosTipdia	:= 0

nPos 		:= Ascan(aEnchoice,{|z| z[2] = "RCF_HRSDIA" } )

If nPos > 0 
	nPosHrsTra	:= GdFieldPos( "RCG_HRSTRA" ,aHeader ) 
	nPosHrsDsr	:= GdFieldPos( "RCG_HRSDSR" ,aHeader ) 
	nPosTipdia	:= GdFieldPos( "RCG_TIPDIA" ,aHeader ) 
	If nHrsDia <> &(aEnchoice[nPos,2])																		//-- Horas por Dia 
		Aeval(aCols,{|x,y|If( aCols[y,nPosTipdia] = "1",aCols[y,nPosHrsTra ]:= nHrsDia , 0)  } ) 			//-- Horas Trabalhadas 
		Aeval(aCols,{|x,y|If( aCols[y,nPosTipdia] = "3",aCols[y,nPosHrsDsr ]:= nHrsDia , 0)  } ) 			//-- Horas de DSR 
	Endif	
Endif
oGetDados:oBrowse:Refresh(.T.)
dbSelectArea( cAlias )

Return (.T.)

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³07/12/2006³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA400                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   
Static Function MenuDef()
Private aRotina := {}
 
	AAdd(aRotina,{ STR0002 , "PesqBrw"	 , 0 , 1,,.F.})  // "Pesquisar"
	AAdd(aRotina,{ STR0003 , "GPA400Manu" , 0 , 2})  // "Visualizar"
	AAdd(aRotina,{ STR0004 , "GPA400Manu" , 0 , 3})  // "Incluir"
	AAdd(aRotina,{ STR0005 , "GPA400Manu" , 0 , 4})  // "Alterar"
	AAdd(aRotina,{ STR0006 , "GPA400Manu" , 0 , 5})  // "Excluir"
    If GetRpoRelease() < "R7" .Or. cPaisLoc<>"BRA"
		AAdd(aRotina,{STR0033 , "GPEA710(4)" , 0 , 4})  // "Acessos"
    ElseIf GetRpoRelease() >= "R7" .AND. cPaisLoc == "BRA"
		AAdd(aRotina,{STR0034 , "GPEA710(4)" , 0 , 4})  // "Bloqueios por Períodos"
    EndIf

Return aRotina

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fGravaRg3 ³ Autor ³ Adilson Silva         ³ Data ³ 04/12/07 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava os registros do periodo selecionado na tabela de     ³±±
±±³          ³ controle de acessos RG3.                                   ³±±
±±|          ³                                                    		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 						   		                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
//?-Compatibilizacao realizada por Ademar Jr.
Static Function fGravaRg3( nOpc )

Local aOld     := GETAREA()
Local nSm0Rec  := SM0->(Recno())
Local cSis     := xFilial( "RG3" )
Local cPeriodo := M->RCF_ANO + M->RCF_MES
Local cSemana  := M->RCF_SEMANA
Local lFound

RG3->(dbSetOrder( 2 ))

dbSelectArea( "SM0" )
dbSeek( cEmpAnt, .T. )

Do While !Eof() .And. SM0->M0_CODIGO == cEmpAnt
	If SM0->M0_CODIGO # cEmpAnt
		dbSkip()
		Loop
	EndIf
	
	dbSelectArea( "RG3" )
	
	Begin Transaction
		If !lBloqRes 
			lFound := dbSeek( cSis + SM0->M0_CODIGO + cPeriodo + cSemana + FWGETCODFILIAL )
			If !lFound .And. ( nOpc == 3 .Or. nOpc == 4 )
				RecLock("RG3",.T.)
				RG3->RG3_FILIAL := cSis
				RG3->RG3_EMP    := SM0->M0_CODIGO
				RG3->RG3_FIL    := FWGETCODFILIAL
				RG3->RG3_PERIOD := cPeriodo
				RG3->RG3_SEMANA := cSemana
				MsUnlock("RG3")
			ElseIf lFound .And. nOpc == 5
				RecLock("RG3",.F.)
				dbDelete()
				MsUnlock("RG3")
			EndIf
		Else                                                                
			lFound := dbSeek( cSis + SM0->M0_CODIGO + cPeriodo + cSemana + FWGETCODFILIAL + "1" )  
			If (!lFound .And. ( nOpc == 3 .Or. nOpc == 4 ))
				RecLock("RG3",.T.)
				RG3->RG3_FILIAL := cSis
				RG3->RG3_EMP    := SM0->M0_CODIGO
				RG3->RG3_FIL    := FWGETCODFILIAL
				RG3->RG3_PERIOD := cPeriodo
				RG3->RG3_SEMANA := cSemana
				RG3->RG3_TIPO   := "1"
				MsUnlock("RG3")
			ElseIf lFound .And. nOpc == 5
				RecLock("RG3",.F.)
				dbDelete()
				MsUnlock("RG3")
			EndIf
		
			lFound := dbSeek( cSis + SM0->M0_CODIGO + cPeriodo + cSemana + FWGETCODFILIAL + " " )
			If !lFound .And. ( nOpc == 3 .Or. nOpc == 4 )
				RecLock("RG3",.T.)
				RG3->RG3_FILIAL := cSis
				RG3->RG3_EMP    := SM0->M0_CODIGO
				RG3->RG3_FIL    := FWGETCODFILIAL
				RG3->RG3_PERIOD := cPeriodo
				RG3->RG3_SEMANA := cSemana
				RG3->RG3_TIPO   := " "
				MsUnlock("RG3")
			ElseIf lFound .And. nOpc == 5
				RecLock("RG3",.F.)
				dbDelete()
				MsUnlock("RG3")
			EndIf
		
	    EndIf		
	End Transaction
	
	dbSelectArea( "SM0" )
	dbSkip()
	
EndDo

SM0->(dbGoTo( nSm0Rec ))

RESTAREA( aOld )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AcertSX3  ³ Autor ³ Claudinei Soares     ³ Data ³ 30/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alteracao de campos no SX3                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA400                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AcertSX3()
Local aSaveArea := SX3->(GetArea())
Local aHelpPor := {}

dbSelectArea("SX3")
dbSetOrder(2)
	
If dbSeek("RCF_CONTAB") .AND. SX3->X3_VISUAL != 'A'
	RecLock("SX3",.F.)
	SX3->X3_VISUAL	:= 'A'
	MsUnlock("SX3")
EndIf

If dbSeek("RCG_HRSTRA") .AND. SX3->X3_VALID != "Entre(0,24)"
	RecLock("SX3",.F.)
	SX3->X3_VALID	:= "Entre(0,24)"
	MsUnlock("SX3")
EndIf

If dbSeek("RCG_HRSDSR") .AND. SX3->X3_VALID != "Entre(0,24)"
	RecLock("SX3",.F.)
	SX3->X3_VALID	:= "Entre(0,24)"
	MsUnlock("SX3")
EndIf


RestArea(aSaveArea)	

AADD(aHelpPor,"Informe sobre a contabilização do       " )
AADD(aHelpPor,"período 'S' para sim, o período está    " )
AADD(aHelpPor,"contabilizado, ou 'N' para não, o       " )
AADD(aHelpPor,"período não está contabilizado.         " )
		
PutSX1Help("P"+"RCF_CONTAB",aHelpPor,,,.T.)   


aHelpPor := {}

AADD(aHelpPor,"Informe sobre o fechamento do período   " )
AADD(aHelpPor,"'S' para sim, o período está fechado,   " )
AADD(aHelpPor,"ou 'N' para não, o período está aberto. " )
		
PutSX1Help("P"+"RCF_FECHAD",aHelpPor,,,.T.)   

Return
