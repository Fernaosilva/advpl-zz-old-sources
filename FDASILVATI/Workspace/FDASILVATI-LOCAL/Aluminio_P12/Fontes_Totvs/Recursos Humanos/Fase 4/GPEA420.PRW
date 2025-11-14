#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPEA420.CH"

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³GPEA420   ³ Autor ³ROMAN DIAZ                 ³ Data ³21/06/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³CADASTRO DE PROCESSOS.                     					    ³
ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ 		   ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  	³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Programador ³ Data	  ³ BOPS/FNC ³  Motivo da Alteracao			  		  	³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Mauricio T. ³30/12/04³----------³Revisao do Programa.                 	  	³
³Luiz Gustavo|05/01/07³Melhor    ³Inclusao da funcao MenuDef() para versao  ³ 
³      	     ³--------³----------³9.12.                                     ³     
³Abel Ribeiro|12/06/08³147392    ³Exclusão Opção legenda na Função MENUDEF()³ 
³      	     ³--------³----------³R 1.2 para Portugal                       ³     
³Valdeci Lira|23/06/08³----------³Adicionada verificacao do modo de compar- ³ 
³      	     ³        ³          ³tilhamento das tabelas RCJ e RCH, as      ³     
³      	     ³        ³          ³duas devem trabalhar com o mesmo modo     ³     
³Tatiane V.M.|26/09/08³154934    ³Alteração para que o campo RCJ_TIVCV seja ³ 
³            |        ³          ³apresentado para o Mexico.                ³ 
³Ademar Jr.  |07/10/08³154185    ³-Alterado a funcao AjustSX3 pra tornar o  ³ 
³            |        ³          ³campo RCJ_TPSAL obrigatorio.              ³ 
³Marcelo     ³20/01/10³00774/2010³Ajuste em fListProc para tratar cadastros ³
³            ³        ³          ³de processos com menos de 5 digitos.      ³ 
³Marcelo     ³22/03/10³05586/2010³Ajuste na funcao AjustSX3() para avaliar  ³
³            ³        ³          ³corretamente a picture do cpo. RCJ_TOPEAA.³
³Rodrigo L.  |07/01/11³29735/2010³Ajuste de rotinas dos módulos p/ atender a³
³            ³        ³          ³Nova Interface Totvs 11utilizando a função³ 
³ 		     ³		  ³			 ³MsAdvSize(p/ flexibilidade da tela de     ³
³ 		     ³		  ³			 ³acordo com a resolução). E reescrita das  ³
³ 		     ³		  ³			 ³janelas que ainda possuem Barra de botões,³
³ 		     ³		  ³			 ³para utilização da Enchoicebar. 			³
³Tiago Malta |21/06/11³14523/2011³Ajustes de telas para a versao 11.5.      ³
³Christiane V³19/10/11³26566/2011³Ajustes no relacionamento das tabelas     ³
³Emerson Camp³24/11/11³29798/2011³-Ajustes de tela para a versao p11.5.     ³
³Emerson Camp³16/01/12³00996/2012³-Correção de Error log ao selecionar      ³
³ 		     ³		  ³    TEIOG5³RCJ_DIACAL como 1 e RCJ_DIAPRO estar      ³
³ 		     ³		  ³			 ³diferente de 0 e clicar em confirmar      ³
³ 		     ³		  ³			 ³Validacao para verificar se o RHUPMOD foi ³
³ 		     ³		  ³			 ³executado para correcao                   ³
³Emerson Camp³07/02/12³02995/2012³Tratar o retorno da função fValSX3RCJ para³
³ 		     ³		  ³    TEMCPB³os demais paises   						³
³M. Silveira ³03/04/13³    TGWWP4³Ajuste na funcao fListProc p/ permitir uma³
³            ³        ³          ³quantidade maior de processos para selecao³
³Gsantacruz  ³10/10/13³COL11.8_RH³Se elimino el campo RCJ_DIACAL para Colom-³
³            ³        ³          ³bia.                                      ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ¿
³Programador ³ Data   ³ PRJ/REQ-Chamado ³  Motivo da Alteracao                       ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Ademar Jr.  ³24/10/13³PRJ. M_RH001     ³-GSP-Ajuste de nao conformidade no programa.³
³            ³        ³REQ. 002098      ³     Retorno padrao da fValForm() com .T.   ³
³Claudinei S.³21/01/14³ 00000001714/2014³Ajustado o help do campo RCJ_VIGVAC para o  ³
³            ³        ³           TIFQFS³Mexico, apuracao retornada de dias para ano.³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
Function GPEA420()

Local aIndexRCJ	:= {}		//Variavel Para Filtro

Private bFiltraBrw  := {|| Nil}		//Variavel para Filtro

Private aRotina := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina
	       	       
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Define o cabecalho da tela de atualizacoes                   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private cCadastro := OemToAnsi(STR0006)  //"Cadastro de Processos"

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Valida necessidade de execucao do update para alterar a ordem³
³ e o valid dos campos RCJ_DIACAL e RCJ_DIAPRO.	               ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If ! fValSX3RCJ()
	Aviso( STR0022, STR0023, { STR0024 } ) // "Atenção"## "Execute a opção do compatibilizador referente ao 'Ajuste de campos da tabela RCJ'. Para maiores informações, verifique respectivo Boletim Técnico." ## "OK"
	Return
EndIf
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Verifica se as duas tabelas estao com o mesmo modo de compartilhamento ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If !(Sx2ChkModo( "RCJ" , "RCH" , .T.))
	Return (.F.)
EndIf

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cFiltraRh := ChkRh("GPEA420","RCJ","1")
bFiltraBrw := { || FilBrowse("RCJ",@aIndexRCJ,@cFiltraRH) }
Eval(bFiltraBrw)                                                 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³O parametro MV_GSPUBL = "2" identifica que eh GSP-Caixa. Se existir o ³
	//³parametro MV_VDFLOGO eh porque eh GSP-MP (novo modelo de GSP).        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	Private cGsPubl := SuperGetMv("MV_GSPUBL",,"1")
	If cGsPubl == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
	   cGsPubl := "3"
	EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa codigos de Processo caso arquivo esteja vazio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA" .And. !(cGsPubl $ "23")
	GpIniProc()
ElseIf cPaisLoc == "COS"
	AjustaSX9()
Endif	

AjustSX3()     //Ajuste no Dicionario de Dados

dbSelectArea("RCJ")
dbSetOrder(1)

mBrowse( 6,1,22,75, "RCJ", NIL , NIL , NIL , NIL , NIL , if(!(MV_MODFOL == "2"),Gpe420CriaCor(), NIL),,,,,,,,,,,MV_MODFOL )
	                                       
EndFilBrw( "RCJ" , aIndexRCJ )
	
Return

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³gpea420Mnt³ Autor ³Mauricio T. Takakura   ³ Data ³30/12/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Cadastro de Processos                                       ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³gpea420Mnt( cAlias , nReg , nOpc )						    |
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³cAlias = Alias do arquivo                                   ³
³          ³nReg   = Numero do registro                                 ³
³          ³nOpc   = Numero da opcao selecionada                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³    	                                                    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Function Gpea420Mnt( cAlias , nReg , nOpc )

Local aSvKeys			:= GetKeys()	// grava as teclas de atalhos
Local aArea				:= GetArea()	// grava a area da janela
Local aAdvSize			:= {}
Local aInfoAdvSize		:= {}
Local aObjSize			:= {}  			// tamanho do objeto
Local aObjCoords		:= {}			// coordenadas do objeto
Local aRCJNotFields		:= {} 			// campos que nao irao aparecer na enchoice
Local aRCJCols			:= {}			// colunas da enchoice
Local aRCJHeader		:= {}			// cabecalho da enchoice
Local aRCJVirtEn		:= {}  			// array com os campos virtuais que irao aparecer na enchoice
Local aRCJVisuEn		:= {}			// array com os campos apenas visuais
Local aRCJRecnos		:= {} 			// array que contem os recnos dos registros
Local aRCJFields		:= {}  			// campos
Local aRCJNaoAlt		:= {}			// campo apenas de consulta - nao editavel
Local aRCJAltera		:= {}			// campos editaveis

Local bSet15		:= { || NIL }		// botao OK
Local bSet24		:= { || NIL }		// botao Cancel

Local cFilRCJ			:= ""			// armazena a filial corrente 

Local nLoop				:= 0			// variavel utilizado para for / next
Local nLoops			:= 0.00			// variavel auxiliar - auxiliar para o loop, passando um valor variavel 
Local nOpcAlt    		:= 0.00 		// variavel que controla se todos os dados estao OK para serem gravados 
Local nRCJUsado			:= 0.00	        // retorna pelo gdmontacols() o numero de campos em uso

Local oDlg				:= NIL			// objeto da Dialog
Local oEnchoice			:= NIL			// objeto da Enchoice

Begin Sequence
  
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Quando For Inclusao Posiciona o RCJ No Final do Arquivo	   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If nOpc = 3

	    // posiciona o registro no final do arquivo //
		PutFileInEof( "RCJ" , @nReg )  		 // funcao em PONXFUN.PRX

	EndIf

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Elaboracao dos parametros da Enchoice                  	   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdd( aRCJNotFields, "RCJ_FILIAL" )
	aAdd( aRCJNotFields, "RCJ_ORIGEM" )                                                         
	If cPaisLoc == "PTG"
		aAdd( aRCJNotFields, "RCJ_TIVCV" )
	EndIf

    aRCJCols := RCJ->(GdMontaCols(	@aRCJHeader		,;
    								@nRCJUsado		,;
    								@aRCJVirtEn		,;
    								@aRCJVisuEn		,;
    								NIL				,;
    								aRCJNotFields	,;
    								@aRCJRecnos		,;
    								NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL,;
    								.F.				 ;
    							)) // funcao em PONXFUN.PRX

	cFilRCJ	 := xFilial( "RCJ" )

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Cria as Variaveis de Memoria e Carrega os Dados Conforme o ar³
	³ quivo	para edicao na enchoice								   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	For nLoop := 1 To nRCJUsado // No. de campos 
		aAdd( aRCJFields , aRCJHeader[ nLoop , 02 ] )
		Private &( "M->"+aRCJHeader[ nLoop , 02 ] ) := aRCJCols[ 01 , nLoop ]
	Next nLoop

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Define os Campos Editaveis na Enchoice.                       ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If (( nOpc == 3 ) .or. ( nOpc == 4 )) // opcao 3-incluir e 4-alterar 
		
        // campos de consulta //
 		nLoops := Len( aRCJVisuEn ) // campos visuais 
		For nLoop := 1 To nLoops
			aAdd( aRCJNaoAlt , aRCJVisuEn[ nLoop ] )
		Next nLoop
		
		If nOpc == 4
			aAdd( aRCJNaoAlt, "RCJ_CODIGO" )
			If ( RCJ->RCJ_ORIGEM == "1" ) .AND. MV_MODFOL == "1"
				aAdd( aRCJNaoAlt, "RCJ_DESCRI" )
			EndIf
		EndIf

		// campos editaveis //
		nLoops := Len( aRCJFields )
		For nLoop := 1 To nLoops
			If ( aScan( aRCJNaoAlt , { |cNaoA| cNaoA == aRCJFields[ nLoop ] } ) == 0.00 )
				aAdd( aRCJAltera , aRCJFields[ nLoop ] )
			EndIf
		Next nLoop
	EndIf

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 }
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } ) 
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Define o Bloco para a Tecla <CTRL-O> (Botao OK)			   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
    bSet15		:= { || If (fValForm(),;// Verifica se RCJ_DIACAL for igual a 1 se o campo RCJ_DIAPRO está vazio. Para colombia e peru
    						IF(; 
								( ( nOpc == 3 ) .or. ( nOpc == 4 )) .and. ;   				// inclusao e alteracao
								Obrigatorio( oEnchoice:aGets , oEnchoice:aTela ) 	.and.;	//Verifica os Campos Obrigatoris na Enchoice
								EnchoTudOk( oEnchoice )				 				     ;	//Valida Todos os Campos da Enchoice
							    ,;
								(;															// situacao verdadeira
									nOpcAlt := 1.00 ,;										// OK para gravacao 
									oDlg:End();
							 	),;
							 	IF(; 														// situacao falsa 
							 		( ( nOpc == 3 ) .or. ( nOpc == 4 ) ) ,;					//Inclusao ou alteracao
							 			(;
							 				nOpcAlt := 0.00 ,; 								// nao serao permitido a gravacao 
							 				.F.;											// permanecera na janela
							 			 ),;	
									(;
										nOpcAlt := IF( nOpc == 2 , 0 , 1.00 ) ,;			//Visualizacao ou Exclusao
										oDlg:End();
							 		);
							 	  );
						   );
						,Help(" ",1,"GPEA420DIACAL"); //Se Dias do Calendário for selecionado como "Sim", o número de dias por período deverá ser igual a "0"   
						);
					 }
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Define o Bloco para a Teclas <CTRL-X> (Botao Cancelar)       |
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	bSet24		:= { || ( nOpcAlt := 0.00 , oDlg:End() ) }
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta o Dialogo Principal para a Manutencao             	   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	DEFINE MSDIALOG oDlg TITLE OemToAnsi( STR0006 ) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL // 'Cadastro de Processos'

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta o Objeto Enchoice para o RCJ                      	   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	oEnchoice	:= MsmGet():New(	"RCJ"		,;
									nReg		,;
									nOpc		,;
									NIL			,;
									NIL			,;
									NIL			,;
									aRCJFields	,;
									aObjSize[1] ,;
									aRCJAltera	,;
									NIL			,;
									NIL			,;
									NIL         ,;  // opcao para inserir funcao que valida a linha que esta sendo incluida
									oDlg		,;
									NIL			,;
									.T.			,;
									,,,,,,,,,Alltrim(MV_MODFOL))
									
	oEnchoice:oBox:Align := CONTROL_ALIGN_ALLCLIENT
    
    ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 ) CENTERED	

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Quando Confirmada a Opcao e Nao for Visualizacao Grava ou     ³
 	³Exclui as Informacoes do RCJ      							   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If( nOpcAlt == 1 )
 		If ( nOpc == 3 ) .OR. ( nOpc == 4 )

 			/*	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				³ Gravando/Incluido  									       ³
				ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			MsAguarde(;
						{ ||;
					             gpea420Grava(	nOpc		,;	//Opcao de Acordo com aRotina
											 	nReg		,;	//Numero do Registro do Arquivo Pai ( RCJ )
												aRCJHeader	,;	//Campos do Arquivo Pai ( RCJ )
												aRCJVirtEn	;	//Campos Virtuais do Arquivo Pai ( RCJ )
										   );
						};
					 )
		EndIf
	EndIf
End Sequence

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Restaura os Dados de Entrada 											 ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
RestKeys( aSvKeys )
RestArea( aArea )

Return( Nil )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³gpea420Grava ³Autor³Mauricio T. Takakura  ³ Data ³30/12/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³ Gravacao das informacoes do arquivo RCJ                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³Gpea420                                                     ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function gpea420Grava(	nOpc		,;	//Opcao de Acordo com aRotina
							 	nReg		,;	//Numero do Registro do Arquivo Pai ( RCJ )
							 	aRCJHeader	,;	//Campos do Arquivo Pai ( RCJ )
							 	aRCJVirtEn	;	//Campos Virtuais do Arquivo Pai ( RCJ )
							  )
Local lLock			:= .F.						// variavel para controle de travar registros
Local nChoice		:= 0						// variavel utilizada para loop
Local nChoices		:= 0.00						// numero de columas 

nChoices			:= Len(	aRCJHeader )

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Se for Inclusao/Alteracao ( nOpc == 3 .or. nOpc == 4 )	   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If ( nOpc == 3 .or. nOpc == 4 )
	Begin Transaction
		If !Empty( nReg )
			RCJ->( MsGoto( nReg ) )
			lLock := RecLock( "RCJ" , .F. , .F. )   // bloquear o registro  .F. - alterar; .F. nao forcar gravacao 
		Else
			lLock := RecLock( "RCJ" , .T. , .F. )	// .T. incluir um novo registro; .F. nao forcar gravacao
		EndIf

		If !( lLock )
			Break
		EndIf
        RCJ->RCJ_FILIAL := xFilial('RCJ')

        If nOpc == 3 .and. MV_MODFOL == "1"
        	RCJ->RCJ_ORIGEM := "2"
        EndIf

		// gravacao dos campos de forma dinamica //
		For nChoice := 1 To nChoices
			If ( aScan( aRCJVirtEn , { |cCpo| ( cCpo == aRCJHeader[ nChoice , 02 ] ) } ) == 0.00 )
				RCJ->( &( aRCJHeader[ nChoice , 02 ] ) ) :=&( "M->"+aRCJHeader[ nChoice , 02 ] )
            EndIf
		Next nChoice

		RCJ->( MsUnLock() )  // liberar o registro bloqueado

	End Transaction
EndIf

Return ( Nil )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³Gpea420Dele  ³Autor³Roman Diaz            ³ Data ³23/06/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o | Excluir, o usuario nao podera excluir registros do sistema ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³Gpea420()	                                                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function Gpea420Dele( cAlias, nReg, nOpc)

Local aArea		:= GetArea()
Local aAreaRCJ	:= RCJ->(GetArea())
Local aAC    	:= { STR0007 , STR0008 }  //'Abandona'###'Confirma'

Local cFil  	:= ""
Local cCodigo  	:= ""
Local cCve     	:= ""
Local cNivant

Local lRet   	:= .T.
Local lAchou 	:= .F.

Local nOpcA

// Variaveis para Dimensionar Tela
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta a entrada de dados do arquivo                          ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private aTELA[0][0], aGETS[0]

Begin Sequence

	nOpcA := 0
	dbSelectArea(cAlias)
	dbSetOrder(1)

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 2 , 2 }
	aAdd( aObjCoords , { 000 , 000 , .T. , .T.  } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
	                                       
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL
	
		nOpcA := EnChoice( cAlias, nReg, nOpc, aAC, 'AC', OemToAnsi(STR0009),,aObjSize[1],,,,,,,,,,,,,,,,,MV_MODFOL )  //'Quanto … exclus„o?'
        nOpcA := 1
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca := 2,oDlg:End()},{|| nOpca := 1,oDlg:End()}) CENTERED

	If nOpcA == 2

		IF (RCJ->RCJ_ORIGEM) == "1"
			Aviso(cCadastro, OemToAnsi(STR0012), {'OK'})	//"Nao e possivel Excluir um Processo de Sistema"
			Break
		EndIF

		If lAchou == .F.                                                 
       		cFil := xFilial('RCJ')
			cCodigo := RCJ->RCJ_CODIGO

			// Verifica a integridade com outras tabelas //
			lAchou := !Gpea420ChkDel( cAlias , nReg , nOpc , cCodigo)
			
			// Verifica se o processo esta associado com: SRA,SRC,RCF,SFG
			If lAchou
				Break
			Else
				Begin Transaction
					dbSelectArea( cAlias )   	
					RecLock(cAlias, .F., .T.)
					dbDelete()
					MsUnlock()
					WRITESX2(cAlias,1)        
					DbSkip ()
				End Transaction				
			EndIf
		Else
			Aviso(OemToAnsi(STR0009), OemToAnsi(STR0010), {'OK'})//"Registro em Uso por outro Usuario"##"Este processo esta em uso e nao pode ser excluido"
		EndIf
	EndIf
End Sequence

RestArea(aAreaRCJ)
RestArea(aArea)
	             
Return Nil                      

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³Gpea420ChkDel³Autor³Roman Diaz            ³ Data ³23/06/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Verifica se os Registros podem ser Deletados                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³Gpea420()	                                                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function Gpea420ChkDel(	cAlias		,;	//Alias do Arquivo Principal
								nReg		,;	//Recno do Arquivo Principal
								nOpc		,;	//Opcao do Arquivo Principal
								cCodigo		 ;	//Chave para Exclusao (Sem a Filial)
							   )

Local cKeyDel		:= ""
Local lChkDelOk 	:= .T.

DEFAULT cAlias		:= Alias()
DEFAULT nReg		:= ( cAlias )->( Recno() )
DEFAULT nOpc		:= 5
DEFAULT cCodigo		:= ""

( cAlias )->( MsGoto( nReg ) )
cKeyDel	:= cCodigo

lChkDelOk  := ChkDelRegs(	cAlias				,;	//Alias do Arquivo Principal
							nReg				,;	//Registro do Arquivo Principal
							nOpc				,;	//Opcao para a AxDeleta
							xFilial( cAlias )	,;	//Filial do Arquivo principal para Delecao
							cKeyDel				,;	//Chave do Arquivo Principal para Delecao
							NIL				    ,;	//Array contendo informacoes dos arquivos a serem pesquisados
							NIL					,;	//Mensagem para MsgYesNo
							NIL					,;	//Titulo do Log de Delecao
							NIL					,;	//Mensagem para o corpo do Log
							.F.				 	,;	//Se executa AxDeleta
							.T.     			,;	//Se deve Mostrar o Log
							NIL					,;	//Array com o Log de Exclusao
							NIL				 	 ;	//Array com o Titulo do Log
						)

Return( lChkDelOk  )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³GpProLeg		³Autor³Natie     		  ³ Data ³21/09/2000³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Cria uma janela contendo a legenda da mBrowse               ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Firmais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GpProLeg	                                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³NIL															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Firmais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function GpProLeg()

BrwLegenda(	OemToAnsi(cCadastro)						,;	// "Titulo do Cadastro"
			OemToAnsi( STR0013 )						,;	// "Legenda"
			{;
				{"BR_AZUL"		,OemToAnsi(STR0014)	}	,;	// "Processo Exclusivo do Sistema"
				{"BR_VERDE"		,OemToAnsi(STR0015)	}	 ;	// "Processo de Cliente"
			};
		 )

Return( .T. )
     
/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³Gpe420CriaCor	³Autor³ROMAN DIAZ		  ³ Data ³30/12/2004³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Legenda                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Firmais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³Gpe420CriaCor                                               ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³NIL															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Firmais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function Gpe420CriaCor()

Local aCores := {}

aCores	:=	{;
				{ "RCJ->RCJ_ORIGEM=='2'" , 'BR_VERDE'		},;
				{ "RCJ->RCJ_ORIGEM=='1'" , 'BR_AZUL'		} ;
			 }

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Ponto de Entrada para alterar cores do Browse do Cadastro    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If ExistBlock("GP420BWCORES")
	IF ValType( uRet := ExecBlock("GP420BWCORES",.F.,.F.,aCores) ) == "A"
		aCores := aClone(uRet)
		uRet	 := NIL 
	Endif
EndIf
	
Return(aCores)


/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³fListProc ³ Autor ³Mauricio Takakura 	  ³ Data ³ 06/10/05 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Selecionar Cod. de Processos da Tabela RCJ           	  	³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ fListProc()												³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso	   ³ Generico 													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Function fListProc( l1Elem , cPreSelect, nMaxElem )

Local aNewSelect		:= {}
Local aPreSelect		:= {}
Local aProcesssos       := {}
Local cFilRCJ			:= xFilial("RCJ")
Local cTitulo			:= ""
Local cReadVar			:= ""
Local MvParDef			:= ""
Local MvRetor			:= ""
Local MvParam			:= ""
Local lRet				:= .T.
Local nFor				:= 0
Local nAuxFor			:= 1
Local MvPar     		:= NIL

DEFAULT cPreSelect		:= ""
DEFAULT l1Elem			:= .F.
DEFAULT nMaxElem		:= 10

Begin Sequence

	cAlias 	:= Alias()
	MvPar	:= &(Alltrim(ReadVar()))
	mvRet	:= Alltrim(ReadVar())

	If AllTrim( MvPar ) == "*"
		Break
	EndIf

	CursorWait()
		For nFor := 1 To Len( cPreSelect ) Step 5
			aAdd( aPreSelect , SubStr( cPreSelect , nFor , 5 ) )
		Next nFor

		If !( l1Elem )
			For nFor := 1 TO Len(alltrim(MvPar))
				Mvparam += PADR( (Subs(MvPar,nAuxFor,5)), 5 )
				MvParam += Replicate("*",5)
				nAuxFor := (nFor * 5) + 1
			Next
		Endif
		mvPar 	:= MvParam
		
		afProcessos	:= BldafProcesso( cFilRCJ )
		
	CursorArrow()
	
	IF !( lRet := !Empty( afProcessos ) )
		Help(" ",1,"GPENFILIAL")	//Cadastro de verbas nao existe para a filial
		Break
	EndIF	
    
	CursorWait()
		For nFor := 1 To Len( afProcessos )
			IF ( aScan( aPreSelect , SubStr( afProcessos[ nFor ] , 1 , 5 ) ) == 0.00 )
				MvParDef+=Left(afProcessos[ nFor ],5)
				aAdd( aNewSelect , afProcessos[ nFor ] )
			EndIF
		Next nFor
	CursorArrow()
	
	IF f_Opcoes(@MvPar,cTitulo,aNewSelect,MvParDef,12,49,l1Elem,5,nMaxElem)
		CursorWait()
			For nFor := 1 To Len( mVpar ) Step 5
				IF ( SubStr( mVpar , nFor , 5 ) # "*****" )
					mvRetor += SubStr( mVpar , nFor , 5 )
				Endif
			Next nFor
			&MvRet := Alltrim(Mvretor)
			If &MvRet == ""
				&MvRet := Space(30)
			EndIf
		CursorArrow()	
	EndIF

End Sequence

dbSelectArea(cAlias)

Return( lRet )                 

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³BldProcesso   ³ Autor ³Mauricio Takakura      ³ Data ³06/10/2005³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Carregar os Processos do RCJ conforme Filial                 	³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³cFilRCJ - Filial do RCJ											³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³aProcessos - Array com Stringo-Codigo + Descricao da Ausencia   ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function BldafProcesso( cFilRCJ )

Local aArea		:= GetArea()
Local aQuery	:= {}
Local aProcessos:= {}
Local bSkip		:= { || aAdd( aProcessos , ( RCJ_CODIGO + " - " + RCJ_DESCRI ) ) , .F. }

#IFDEF TOP
	aQuery		:= Array( 03 )
	aQuery[01]	:= "RCJ_FILIAL='"+cFilRCJ+"'"
	aQuery[02]	:= " AND "
	aQuery[03]	:= "D_E_L_E_T_=' ' "
#ENDIF

RCJ->( GdMontaCols(	NIL				,;	
					NIL				,;
					NIL				,;
					NIL				,;
					NIL				,;
					{				 ;
						"RCJ_FILIAL",;
						"RCJ_CODIGO",;
						"RCJ_DESCRI" ;
					}				,;
					NIL				,;
					"RCJ"			,;
					cFilRCJ			,;
					NIL				,;
					bSkip			,;
					.F.				,;
					.F.				,;
					.F.				,;
					NIL				,;
					.F.				,;
					.F.				,;
					aQuery			,;
					.F.				,;
					.T.				,;
					.F.				,;
					.T.				,;
					.F.				,;
					.F.				,;
					.F.				 ;
				   );
	  )

RestArea( aArea )

Return( aClone( aProcessos ) )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPIniProc ºAutor  ³Microsiga           º Data ³  04/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GpIniProc()

dbSelectArea("RCJ")
dbSetOrder(1)
dbGoTop()

If RCJ->(Eof())
	If Reclock("RCJ",.T.)
		RCJ->RCJ_FILIAL 	:= xFilial( "RCJ" )
		RCJ->RCJ_CODIGO	:= "00001"
		RCJ->RCJ_DESCRI 	:= "PROCESSO FUNCIONARIOS"
      RCJ->RCJ_ORIGEM   := "1"
	 	RCJ->(MsUnlock())
	Endif 	
	If Reclock("RCJ",.T.)
		RCJ->RCJ_FILIAL 	:= xFilial( "RCJ" )
		RCJ->RCJ_CODIGO	:= "00002"
		RCJ->RCJ_DESCRI 	:= "PROCESSO AUTONOMOS"
      RCJ->RCJ_ORIGEM   := "1"
	 	RCJ->(MsUnlock())
	Endif 	
Endif

Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fKeyAsimOpc	³Autor³  Igor Franzoi     ³ Data ³11/01/2010³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Retorna as opcoes para o campo RCJ_CLASIM					³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA420                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   
Function fKeyAsimOpc()

Local cOpc := ""

cOpc += ( "A=" + OemToAnsi(STR0016)+ ";" ) //Membros Soc.coop.prod. - Miembros Soc.coop.prod.
cOpc += ( "B=" + OemToAnsi(STR0017)+ ";" )  //Int.Soc.e Assoc.Civ. - Int.Soc.y Asoc.Civ.
cOpc += ( "C=" + OemToAnsi(STR0018)+ ";" )  //Membros Cons.Dir.Vig.Con.Com. - Miembros Cons.Dir.Vig.Con.Com.
cOpc += ( "D=" + OemToAnsi(STR0019)+ ";" )  //Ativ.Emp. - Activ.Emp.
cOpc += ( "E=" + OemToAnsi(STR0020)+ ";" )  //Hon.Assim.Sal. - Hon.Asim.Suel.
cOpc += ( "F=" + OemToAnsi(STR0021) )       //Outros - Otros

Return cOpc

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³05/01/2007³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA420                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   

Static Function MenuDef()
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta un aRotina propio                                             ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Local aRotina :=	{}

		aAdd( aRotina , {STR0001, "PesqBrw"	    , 0, 1, ,.F.} )	// "Pesquisar"
		aAdd( aRotina , {STR0002, "Gpea420Mnt"  , 0, 2} 	  )	// "Visualizar"
		aAdd( aRotina , {STR0003, "Gpea420Mnt"  , 0, 3} 	  )	// "Incluir"
		aAdd( aRotina , {STR0004, "Gpea420Mnt"  , 0, 4} 	  )	// "Alterar"
		aAdd( aRotina , {STR0005, "Gpea420dele" , 0, 5} 	  )	// "Excluir"
 		
 		if (MV_MODFOL == "1") .and. cPaisLoc <> "PTG" 
			aAdd( aRotina , {STR0013, "GpProLeg"    , 0, 5, 7,.F.})  // "Legenda"
		endif
             
Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustSx3  ºAutor  ³Microsiga           º Data ³  08/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static function AjustSX3()

Local aArea 	:= GetArea()
Local aHelpP 	:= {}
Local aHelpE 	:= {}
Local aHelpI 	:= {}

dbSelectArea("SX3")
dbSetOrder(2)
If cPaisLoc == "PTG"
	If SX3->( dbSeek("RCJ_TIVCV")) 
		If SX3->X3_USADO#"€€€€€€€€€€€€€€" .Or. Len(SX3->X3_USADO)#LEN("€€€€€€€€€€€€€€")
			RECLOCK( "SX3", .F.)
			SX3->X3_USADO := "€€€€€€€€€€€€€€"      
			SX3->X3_BROWSE:= "N"
			SX3->( MsUnlock() )
		EndIf
	EndIf
Endif 
//#Ajusta para Obrigatorio o campo abaixo
If SX3->(dbSeek("RCJ_TPSAL")) 
	If SX3->X3_USADO # "€€€€€€€€€€€€€€ " .Or. SX3->X3_OBRIGAT # "€"
		RECLOCK( "SX3", .F.)
		SX3->X3_USADO   := "€€€€€€€€€€€€€€ "      
		SX3->X3_OBRIGAT := "€"      
		SX3->( MsUnlock() )
	EndIf
EndIf

If SX3->(dbSeek("RCJ_IETU")) 
	If SX3->X3_PICTURE != "@R 999.9999"
		RECLOCK( "SX3", .F.)
		SX3->X3_PICTURE   := "@R 999.9999"
		SX3->( MsUnlock() )
	EndIf
EndIf

If SX3->(dbSeek("RCJ_TOPEAA")) 
	If !( SX3->X3_PICTURE   == "@R 9999999.9999" )
		RECLOCK( "SX3", .F.)
		SX3->X3_PICTURE   := "@R 9999999.9999"
		SX3->( MsUnlock() )
	EndIf
EndIf

If SX3->(dbSeek("RCJ_VDTOPE")) 
	If SX3->X3_VALID != "Pertence('1234')"
		RECLOCK( "SX3", .F.)
		SX3->X3_VALID   := "Pertence('1234')"
		SX3->X3_CBOX	:= "1=Teto Lei; 2=Teto Custo; 3=Sem Teto; 4=Isento"
		SX3->X3_CBOXSPA	:= "1=Tope Ley; 2=Tope Importe; 3=No Topado; 4=Exento"		
		SX3->X3_CBOXENG	:= "1=Ceil. by Law; 2=Cost Ceil.; 3=No Ceiling; 4=Exempt"				
		SX3->( MsUnlock() )
	EndIf
EndIf

dbSetOrder(1)
RestArea(aArea)

If cPaisLoc == "MEX"
	
	//ajuste no help do campo RCJ_VIGVAC.
	aAdd( aHelpP, "Estes são anos que são vigentes das     " )
	aAdd( aHelpP, "férias antes que expirem, a partir da   " )
	aAdd( aHelpP, "data de início do período aquisitivo.   " )
	aAdd( aHelpP, "Isso significa que se você digitar 1 de " )
	aAdd( aHelpP, "março de 2013, o seu primeiro           " )
	aAdd( aHelpP, "aniversário seria a 1 de março de 2014  " )	
	aAdd( aHelpP, "e tem 1 ano para expirar. Sua vigência  " )
	aAdd( aHelpP, "seria 1 de março de 2015.               " )	

	aAdd( aHelpE, "Estos son años que son vigentes de las  " )
	aAdd( aHelpE, "vacaciones antes que expiren, a partir  " )
	aAdd( aHelpE, "de la fecha de inicial del periodo      " )
	aAdd( aHelpE, "adquisitivo. Esto significa que si      " )
    aAdd( aHelpE, "digitara 1º de marzo de 2013, su primer " )
	aAdd( aHelpE, "aniversario seria el 1 de marzo de 2014 " )
	aAdd( aHelpE, "y tiene 1 año para expirar. Su vigencia " )
	aAdd( aHelpE, "seria 1º de marzo de 2015.              " )

	aAdd( aHelpI, "These years are applicable to vacation  " )
	aAdd( aHelpI, "before they expire, as from the         " )
	aAdd( aHelpI, "beginning date of purchasing period.    " )
	aAdd( aHelpI, "This means that if you enter March 1,   " )
	aAdd( aHelpI, "2013, your first anniversary would be   " )
	aAdd( aHelpI, "March 1, 2014 and you have 1 year to    " )
	aAdd( aHelpI, "expire. Effectiveness would be March    " )
	aAdd( aHelpI, "1, 2015.                                " )

	PutSX1Help( "P" + "RCJ_VIGVAC", aHelpP, aHelpI, aHelpE, .T. )
	
Endif

Return (Nil)

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ AjustaSX9 		³Autor³ Christiane Vieira ³ Data ³19/10/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Validacao dos Relacionamentos com a tabela RCJ              ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA420                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function AjustaSx9()
Local aArea 	:= GetArea()

dbSelectArea("SX9")
dbSetOrder(2)

	If !SX9->( dbSeek("RCHRCJ")) 
		RECLOCK( "SX9", .T.)
		SX9->X9_DOM 	:= "RCJ"      
		SX9->X9_IDENT 	:= "013"
		SX9->X9_CDOM	:= "RCH"
		SX9->X9_EXPDOM  := "RCJ_CODIGO"
		SX9->X9_EXPCDOM := "RCH_PROCES"
		SX9->X9_PROPRI	:= "S"
		SX9->X9_LIGDOM	:= "1"
		SX9->X9_USEFIL	:= "1"
		SX9->X9_ENABLE	:= "S"
		SX9->X9_VINFIL	:= "2"
		SX9->X9_CHVFOR	:= "2"
		SX9->( MsUnlock() )
	EndIf

	If !SX9->( dbSeek("RGARCJ")) 
		RECLOCK( "SX9", .T.)
		SX9->X9_DOM 	:= "RCJ"      
		SX9->X9_IDENT 	:= "014"
		SX9->X9_CDOM	:= "RGA"
		SX9->X9_EXPDOM  := "RCJ_CODIGO"
		SX9->X9_EXPCDOM := "RGA_PROCES"
		SX9->X9_PROPRI	:= "S"
		SX9->X9_LIGDOM	:= "1"
		SX9->X9_USEFIL	:= "1"
		SX9->X9_ENABLE	:= "S"
		SX9->X9_VINFIL	:= "2"
		SX9->X9_CHVFOR	:= "2"
		SX9->( MsUnlock() )
	EndIf
RestArea(aArea)

Return (Nil)  
 
/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fValForm 		³Autor³ Emerson Campos    ³ Data ³03/01/2012³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³ Validacao dos campos RCJ_DIACAL e RCJ_DIAPRO               ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ < Vide Parametros Formais >							    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ GPEA420                                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³ lRet														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ < Vide Parametros Formais >								³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fValForm()
Local lRet := .T.

	If  cPaisLoc == "PER"
		If M->RCJ_DIACAL == "1" .AND. M->RCJ_DIAPRO <> 0 
			M->RCJ_DIAPRO := 0
			lRet := .F.			
		EndIf
	EndIf
Return  lRet  

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fValSX3RCJ  	³Autor³ Emerson Campos    ³ Data ³24/01/2012³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³ Valida necessidade de execucao do update para alterar a    ³
³          ³ ordem e o valid dos campos RCJ_DIACAL e RCJ_DIAPRO.        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ < Vide Parametros Formais >							    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ GPEA420                                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³ lRet														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ < Vide Parametros Formais >								³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fValSX3RCJ()
Local aGetArea	:= GetArea()
Local aAreaSX3	:= SX3->( getarea() )
Local cNewValid := "IIF(M->RCJ_DIACAL == '2', Entre(1, 31, M->RCJ_DIAPRO), .T.)"
Local lRet		:= .F.

If  cPaisLoc == "PER"
	dbSelectArea( "SX3" )
	SX3->( dbSetOrder( 02 ) )
	SX3->( DbSeek( "RCJ_DIACAL" ) )
	If AllTrim( SX3->X3_ORDEM ) == "05"	
		SX3->( dbGoTop() )
		SX3->( DbSeek( "RCJ_DIAPRO" ) )
		If AllTrim( SX3->X3_ORDEM ) == "07" .AND. AllTrim( SX3->X3_VALID ) == cNewValid
			lRet := .T.
		EndIf		
	EndIf 
Else
	//Para os demais paises, nao há necessidade
	lRet := .T.
EndIf

// Restaura Areas
RestArea( aAreaSX3 )
RestArea( aGetArea )
Return  lRet
