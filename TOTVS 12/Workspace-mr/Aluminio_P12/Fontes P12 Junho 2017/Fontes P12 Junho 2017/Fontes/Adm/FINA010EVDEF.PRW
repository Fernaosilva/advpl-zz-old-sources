#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TOTVS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'FINA010.CH'

//---------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FINA010EVDEF
Eventos padrão do cadastro de Naturezas, as regras definidas aqui se aplicam a todos os paises.
Se uma regra for especifica para um ou mais paises ela deve ser feita no evento do pais correspondente. 

Todas as validações de modelo, linha, pré e pos, também todas as interações com a gravação
são definidas nessa classe.

Importante: Use somente a função Help para exibir mensagens ao usuario, pois apenas o help
é tratado pelo MVC. 

Documentação sobre eventos do MVC: http://tdn.totvs.com/pages/viewpage.action?pageId=269552294

@type Class
 
@author Pedro Pereira Lima
@since 26/05/2017
@version P12.1.17
 
/*/
//---------------------------------------------------------------------------------------------------------------------
CLASS FINA010EVDEF From FWModelEvent
	DATA nOpc			As Numeric
	DATA lFWCodFil		As Logical
	DATA lHistFiscal	As Logical

	METHOD New() CONSTRUCTOR

	METHOD ModelPosVld()	
	METHOD DeletePosVld()	
	METHOD CheckDel()		

ENDCLASS

//---------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} New
Método construtor da classe FINA010EVDEF

@type Method

@author Pedro Pereira Lima
@since 26/05/2017
@version 12.1.17
 
/*/
//---------------------------------------------------------------------------------------------------------------------
METHOD New() CLASS FINA010EVDEF

	::nOpc			:= 0		
	::lFWCodFil		:= .T.
	::lHistFiscal	:= HistFiscal()

Return Self

//---------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelPosVld
Método de validação do modelo antes da gravação dos dados

@type Method

@author Pedro Pereira Lima
@since 26/05/2017
@version 12.1.17
 
/*/
//---------------------------------------------------------------------------------------------------------------------
METHOD ModelPosVld( oModel, cID ) CLASS FINA010EVDEF
Local lValid	As Logical

	lValid := .T.

	::nOpc := oModel:GetOperation()
	
	If ::nOpc == MODEL_OPERATION_DELETE
		lValid := ::DeletePosVld()
	EndIf
	
Return lValid

//---------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DeletePosVld()
Método de validação da exclusão do modelo 

@type Method

@author Pedro Pereira Lima
@since 19/05/2017
@version 12.1.17

/*/
//---------------------------------------------------------------------------------------------------------------------
METHOD DeletePosVld() CLASS FINA010EVDEF
Local lValid	As Logical
Local aDeleta	As Array
Local nX		As Numeric
Local nRecSED	As Numeric
Local lConfDel	As Logical
Local bCampoSED As Codeblock
Local lAutomato As Logical

	lValid		:= .T.
	aDeleta		:= {}
	nX			:= 0
	nRecSED		:= 0
	lConfDel	:= .T.
	bCampoSED	:= { |x| SED->(Field(x)) } //Somente para operação de DELETE
	lAutomato	:= IsBlind() //Desvia as mensagens para o Robo
	
	//----------------------------------------------------------------------
	// Antes de deletar, verificar se existe movimentação
	//----------------------------------------------------------------------
	aDeleta := ::CheckDel()
		
	If aDeleta[1]
	
		dbSelectArea( 'SED' )
		nRecSED := Recno()
	
		If aDeleta[1]
			//----------------------------------------------------------------------
			// Antes de deletar, verificar se é pai
			//----------------------------------------------------------------------
			lNatPai := If( FwFldGet('ED_TIPO') == '1', .T., .F.) //Se natureza é Tipo 1.Sintética, então é pai
			
			If(lAutomato)
				lConfDel := .T.	
			ElseIf(lNatPai)
				lConfDel := MsgYesNo( STR0063, STR0062 ) // "Essa Natureza é Sintética e pode ter naturezas filhas. Em caso de exclusão, todas as naturezas filhas serão excluídas também. Confirma Exclusão?"
			Else
				lConfDel := MsgYesNo( STR0066, STR0062 ) // "Confirma Exclusão?"
			EndIf
			
			If lConfDel	    		
				RecLock('SED',.F.,.T.)
				
				//Reordeno o array das Naturezas para excluir primeiro os filhos
				aDeleta[2] := aSort( aDeleta[2], , , { | x,y | x > y} )
				For nX := 1 to Len( aDeleta[2] )
					DbSeek( xFilial() + aDeleta[2,nX] )
					RecLock('SED',.F.)
				
					If !FKDelete()
						Help( " ", 1, "A010NAODEL" )
						lValid := .F.
					EndIf
				
					MsUnLock()
				Next nX  	
			Else
				lValid := .F.
				Help(,,STR0068,,STR0069,1,0)
			Endif
		Else
			lValid := .F.
		Endif     
		
		//----------------------------------------------------------------------
		// Preenche o array com os campos, para gravação do Histórico.
		//----------------------------------------------------------------------
		If ::lHistFiscal 
			aCmps :=  RetCmps( "SED", bCampoSED )	
			GrvHistFis( "SED", "SS7", aCmps )
			aCmps := {} 
		EndIf											
	
	Else
		lValid := .F.
	EndIf

Return lValid

//---------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CheckDel()
Método que verifica se a natureza pode ser excluída, se não há movimento em nenhuma filial 

@type Method

@author Pedro Pereira Lima
@since 19/05/2017
@version 12.1.17

/*/
//---------------------------------------------------------------------------------------------------------------------
METHOD CheckDel() CLASS FINA010EVDEF
Local lDeleta		As Logical
Local aArea			As Array
Local aAreaSM0		As Array
Local cSavFil		As Character
Local bWhile		As Codeblock
Local cNatExc		As Character
Local aNaturezas	As Array
Local aCodPai		As Array
Local nX			As Numeric
Local lGestao		As Logical
Local cEmpFwSED		As Character
Local cUniFwSED		As Character
Local cFilFwSED		As Character
Local cCodEmp		As Character
Local cCodUNI		As Character
Local cFilSED		As Character
Local cFilFwSE1		As Character
Local cFilFwSE2		As Character
Local cFilFwSE5		As Character

	lDeleta		:= .T.
	aArea		:= GetArea()
	aAreaSM0	:= SM0->(GetArea()) // Salva a area do SM0
	cSavFil		:= cFilAnt
	bWhile		:= { || !Empty( cFilFwSED ) .Or. ( SM0->(!Eof()) .And. SM0->M0_CODIGO == cEmpAnt ) }
	cNatExc		:= SED->ED_CODIGO
	aNaturezas	:= {} 
	aCodPai		:= {}
	nX			:= 0
	lGestao		:= IIf( ::lFWCodFil, FWSizeFilial() > 2, .F. ) // Indica se usa Gestao Corporativa
	cEmpFwSED	:= IIf( lGestao , FwModeAccess("SED",1)	, "" )
	cUniFwSED	:= IIf( lGestao , FwModeAccess("SED",2)	, "" )
	cFilFwSED	:= IIf( lGestao , FwModeAccess("SED",3)	, "" )
	cCodEmp		:= IIf( lGestao , FwCodEmp("SED")		, "" )
	cCodUNI		:= IIf( lGestao , FwUnitBusiness("SED")	, "" )
	cFilSED		:= ""
	cFilFwSE1	:= IIf( lGestao , FwFilial("SE1")		, xFilial("SE1") )
	cFilFwSE2	:= IIf( lGestao , FwFilial("SE2")		, xFilial("SE2") )
	cFilFwSE5	:= IIf( lGestao , FwFilial("SE5")		, xFilial("SE5") )
	
	//----------------------------------------------------------------------
	// Se o cadastro de naturezas for compartilhado, pesquisa em  
	// TODAS as filiais, senao, pesquisa apenas na filial atual.  
	//----------------------------------------------------------------------
	If lGestao
		If cEmpFwSED == "C"
			cFilSED := ""
		ElseIf cUniFwSED == "C"
			cFilSED := Left( cFilAnt, Len(cCodEmp) )
		ElseIf cFilFwSED == "C"
			cFilSED := Left( cFilAnt, Len(cCodEmp + cCodUNI) )
		Endif
		dbSelectArea( "SM0" )
		dbSetOrder(1)
		dbSeek( cEmpAnt + cFilSED, .T. )
	Else
		If Empty( xFilial( "SED" ) )
			dbSelectArea( "SM0" )
			dbSetOrder( 1 )
			dbSeek( cEmpAnt, .T. )
		Endif
	Endif	
	
	//-------------------------------------------------------------------------------------
	// Monta array com todas as naturezas filhas relacionadas a solicitação de exclusão
	//-------------------------------------------------------------------------------------
	dbSelectArea( 'SED' )
	dbSetOrder( 2 )
	AAdd( aNaturezas, cNatExc ) 
	If DbSeek( xFilial() + cNatExc )
	
		While !SED->( EOF() ) .And. ( SED->ED_FILIAL == xFilial() .And. SED->ED_PAI == cNatExc )
			//-------------------------------------------------------------------------------------
			// Poderia fazer uma validação e adicionar no array apenas as naturezas Analiticas,
			// porem tem clientes que não usam esse formato de Analitica e Sintetica
			// ED_TIPO -> 1=Nat.Sintética;2=Nat.Analítica
			//-------------------------------------------------------------------------------------
			AAdd(aNaturezas,	SED->ED_CODIGO) 
			AAdd(aCodPai, 		SED->ED_CODIGO)
			DbSkip()
		EndDo                   
	
		For nX := 1 to Len( aCodPai )
			If DbSeek( xFilial() + aCodPai[nX] )
				While !SED->( Eof() ) .And. ( SED->ED_FILIAL == xFilial() .And. SED->ED_PAI == aCodPai[nX] )
					AAdd( aNaturezas, SED->ED_CODIGO ) 
					DbSkip()
				EndDo                      
			EndIf
		Next nX
	
	EndIf
	
	While Eval( bWhile ) // Processa a verificacao para todas as filias da empresa atual se o SED for compartilhado
	
	    If Empty( cFilFwSED ) // Empty(xFilial("SED"))
			cFilAnt := IIf( ::lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
		Endif
			
		//------------------------------------------------------
		// Antes de deletar, verificar se existe movimentacao  
		//------------------------------------------------------
		For nX := Len( aNaturezas ) To 1 Step -1
			
			dbSelectArea( "SE1" )
			dbSetOrder( 3 )
			If MsSeek( xFilial( "SE1" ) + aNaturezas[nX] )
				Help( " ", 1, "A010NAODEL" )
				lDeleta := .F.
				Exit
			Else
				dbSelectArea( "SE2" )
				dbSetOrder( 2 )
				If MsSeek( xFilial("SE2") + aNaturezas[nX] )
					Help( " ", 1, "A010NAODEL" )
					lDeleta := .F.
					Exit
				Else
					dbSelectArea( "SE5" )
					dbSetOrder( 4 )
					If MsSeek( xFilial("SE5") + aNaturezas[nX] )
						Help( " ", 1, "A010NAODEL" )
						lDeleta := .F.
						Exit
					Else
						dbSelectArea( "SEV" )
						dbSetOrder( 3 )
						If MsSeek( xFilial("SEV") + aNaturezas[nX] )
							Help( " ", 1, "A010NAODEL" )
							lDeleta := .F.
							Exit
						Endif
					Endif
				Endif
			Endif
		Next nX
	
		//----------------------------------------------------------------------------------------------------------------
		// Se os movimentos foram compartilhados ou se o cadastro de naturezas for exclusivo, abandona o processamento
		// pois neste caso a pesquisa so deve ser efetuada na filial atual
		//----------------------------------------------------------------------------------------------------------------
		If Empty( cFilFwSE1 ) .Or. Empty( cFilFwSE2 ) .Or. Empty( cFilFwSE5 ) .Or. !Empty( cFilFwSED )
			Exit
		Endif
		
		dbSelectArea( "SM0" )
		dbSkip()
		cFilSED := IIf( ::lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
		
		If lGestao
			// Se o cadastro de naturezas for TOTALMENTE exclusivo, abandona o processamento.
			If cFilFwSED == "E"
				Exit
			// Se o cadastro de naturezas for exclusivo por UNIDADE, abandona o processamento caso mude a UNIDADE.
			ElseIf cUniFwSED == "E"
				If cCodUNI != Left( cFilSED, Len(cCodUNI) )
					Exit
				EndIf
			// Se o cadastro de naturezas for exclusivo por EMPRESA, abandona o processamento caso mude a EMPRESA.
			ElseIf cEmpFwSED == "E"
				If cCodEmp != Left( cFilSED, Len(cCodEmp) )
					Exit
				EndIf
			Endif
	
			//Força a saída do loop
			If SM0->( Eof() )
				Exit
			EndIf
		Else
			If !Empty( xFilial("SED") )
				Exit
			EndIf
		EndIf
	Enddo
	
	cFilAnt := cSavFil
	SM0->( RestArea( aAreaSM0 ) )
	RestArea(aArea)
Return {lDeleta, aNaturezas}