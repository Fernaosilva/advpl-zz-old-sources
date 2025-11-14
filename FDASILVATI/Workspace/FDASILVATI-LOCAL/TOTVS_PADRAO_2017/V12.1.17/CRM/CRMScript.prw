#INCLUDE "CRMSCRIPT.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"

#DEFINE ITEM		1
#DEFINE DESC		2
#DEFINE ACTION		3
#DEFINE SCRIPT_TYPE	4
#DEFINE STATUS		5

#DEFINE WAITING		1
#DEFINE FINISHED	2
#DEFINE ERROR		3

//-------------------------------------------------------------------
/*/{Protheus.doc} CRMScript
Classe responsável pela avaliação de scripts de territórios 

@example	
	oScript:SetProcess( "MATA030" )

	If ( oScript:EvalScript( 1 ) )
		...
	EndIf 

@author  Valdiney V GOMES 
@version P12
@since   15/05/2015  
/*/
//-------------------------------------------------------------------
Class CRMScript
	Data cProcess
	Data aScript
			
	Method New() CONSTRUCTOR	
	Method SetProcess( cProcess )
	Method LoadScript() 
	Method GetScript()
	Method EvalScript( nType, xInjection )
	Method Destroy()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} new
Método construtor da classe. 

@return Self, objeto, Instância da classe CRMScript. 

@author  Valdiney V GOMES 
@version P12
@since   15/05/2015  
/*/
//-------------------------------------------------------------------
Method New() Class CRMScript
	Self:cProcess	:= ""
	Self:aScript	:= {}
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} setProcess
Define a rotina para a qual o território será avaliado. 

@param cProcess, caracter, Rotina para o qual o território será avaliado. 
@return cProcess, caracter, Rotina para o qual o território será avaliado. 

@author  Valdiney V GOMES 
@version P12
@since   15/05/2015  
/*/
//-------------------------------------------------------------------
Method SetProcess( cProcess ) Class CRMScript
	Default cProcess := ""

	Self:cProcess := cProcess
Return Self:cProcess

//-------------------------------------------------------------------
/*/{Protheus.doc} GetProcess
Retorna a rotina relacionada com o território. 

@return cProcess Rotina relacionada ao território. 

@author  Valdiney V GOMES 
@version P12
@since   20/06/2015  
/*/
//-------------------------------------------------------------------
Method GetProcess() Class CRMTerritory
Return Self:cProcess

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadScript
Retorna o script cadastrado para uma rotina.

@return aScript, array, Itens do script no formato {{CODIGO, DESCRICAO, ACAO, TIPO, STATUS}, ...}.  

@author  Valdiney V GOMES 
@version P12
@since   15/05/2015  
/*/
//-------------------------------------------------------------------
Method LoadScript() Class CRMScript	
	Self:aScript := {}
	
	//-------------------------------------------------------------------
	// Localiza o script da rotina.  
	//-------------------------------------------------------------------
	A05->( DBSetOrder( 2 ) )
	
	If ( A05->( DBSeek( xFilial("A05") + Self:cProcess ) ) )
		//-------------------------------------------------------------------
		// Verifica se o script está bloqueado.  
		//-------------------------------------------------------------------
		If ! ( A05->A05_MSBLQL == "1" )
			//-------------------------------------------------------------------
			// Localiza os itens do script.  
			//-------------------------------------------------------------------
			A06->( DBSetOrder( 1 ) )
			
			If ( A06->( DBSeek( xFilial("A06") + A05->A05_CODSCR ) ) )
				While ( A06->( ! Eof() ) .And. A06->A06_CODSCR == A05->A05_CODSCR )	
					//-------------------------------------------------------------------
					// Verifica se o item do script está bloqueado.  
					//-------------------------------------------------------------------	
					If ! ( A06->A06_MSBLQL == "1" ) 
						//-------------------------------------------------------------------
						// Verifica se foi informada uma ação para o item.  
						//-------------------------------------------------------------------	
						If ! ( Empty( A06->A06_ACAOUSR ) )
							//-------------------------------------------------------------------
							// Insere um novo item no script.  
							//-------------------------------------------------------------------
							If ( aScan( Self:aScript, {|x| x[ITEM] == A06->A06_ORDEM } ) == 0 )		
								aAdd( Self:aScript, { A06->A06_ORDEM, A06->A06_DESC, AllTrim( A06->A06_ACAOUSR ), A06->A06_TPPROC, WAITING } )
							EndIf 
						EndIf 
					EndIf 
		
					A06->( DBSkip() )
				EndDo
			EndIf
		EndIf 
	EndIf
Return Self:aScript

//-------------------------------------------------------------------
/*/{Protheus.doc} GetScript
Retorna os scripts cadastrado para uma rotina com status de avaliação.

@return aScript, array, Itens do script no formato {{CODIGO, DESCRICAO, ACAO, TIPO, STATUS}, ...}.  

@author  Valdiney V GOMES 
@version P12
@since   15/05/2015  
/*/
//-------------------------------------------------------------------
Method GetScript() Class CRMScript	
Return Self:aScript

//-------------------------------------------------------------------
/*/{Protheus.doc} EvalScript
Executa o script definido para um rotina.
 
@param nType, numérico, Indica o tipo de script a ser executado. 
@param xInjection, indefinido, Conteúdo que será injetado no script. 
@return lOk, lógico, Indica se o script foi executado com sucesso. 

@author  Valdiney V GOMES 
@version P12
@since   15/05/2015  
/*/
//-------------------------------------------------------------------
Method EvalScript( nType, xInjection ) Class CRMScript	
	Local oDialog		:= Nil 
	Local oBrowse		:= Nil 
	Local oColumn		:= Nil 
	Local oPnlDialog	:= Nil
	Local bEnd	  		:= Nil
	Local aScript		:= {}
	Local aItem 		:= {}
	Local nScript		:= 0
	Local lOk			:= .T.
	Local lInterface	:= ! ( IsBlind() )  

	Default nType		:= 1

	//-------------------------------------------------------------------
	// Recupera o script.  
	//-------------------------------------------------------------------
	aScript := Self:LoadScript()

	//-------------------------------------------------------------------
	// Recupera os itens do script. 
	//------------------------------------------------------------------- 
	For nScript := 1 To Len( aScript )
		If ( aScript[nScript][SCRIPT_TYPE] == cBIStr( nType ) )
			aAdd( aItem, aScript[nScript] ) 
		EndIf 
	Next nScript

	If ! ( Empty( aItem ) )
		//-------------------------------------------------------------------
		// Executa os itens do script. 
		//-------------------------------------------------------------------  	 
		Processa( {|| lOk := CRMScript( aItem, xInjection ) }, STR0001, STR0002 ) //"Aguarde..."###"Executando script de validação..."
	 
		If ( lInterface .And. nType == 1 ) 
			bEnd  := {|| oDialog:DeActivate() } 	
		
			//-------------------------------------------------------------------
			// Monta o janela de resultado.  
			//-------------------------------------------------------------------	
			oDialog := FWDialogModal():New()
			oDialog:SetBackground( .T. )
			oDialog:SetTitle( STR0003 ) //"Resultado da avaliação dos scripts..."
			oDialog:SetEscClose( .F. )
			oDialog:SetSize( 150, 300 ) 
			oDialog:EnableFormBar( .T. ) 
			oDialog:SetCloseButton( .F. )
			oDialog:CreateDialog() 			
			oDialog:CreateFormBar()
			oDialog:AddButton( STR0004, bEnd, STR0004, , .T., .F., .T., ) 		//"Fechar"
					  	  
			//-------------------------------------------------------------------
			// Recupera o container para o browse.  
			//-------------------------------------------------------------------		
			oPanel := oDialog:GetPanelMain()
				
			//-------------------------------------------------------------------
			// Monta o browse.  
			//-------------------------------------------------------------------					  	    	  
			DEFINE FWBROWSE oBrowse DATA ARRAY ARRAY aItem NO REPORT NO LOCATE NO CONFIG OF oPanel
				//-------------------------------------------------------------------
				// Monta a legenda no browse.  
				//-------------------------------------------------------------------	
				ADD LEGEND DATA {|| aItem[oBrowse:nAt][STATUS] == 1 } COLOR "GRAY" 	TITLE STR0005 OF oBrowse //"Não executado"
				ADD LEGEND DATA {|| aItem[oBrowse:nAt][STATUS] == 2 } COLOR "GREEN" TITLE STR0006 OF oBrowse //"Executado"
				ADD LEGEND DATA {|| aItem[oBrowse:nAt][STATUS] == 3 } COLOR "RED"  	TITLE STR0007 OF oBrowse //"Falhou"		
		
				//-------------------------------------------------------------------
				// Monta as colunas do browse.  
				//-------------------------------------------------------------------
				ADD COLUMN oColumn DATA {|| aItem[oBrowse:nAt][DESC] } TITLE STR0008 OF oBrowse //"Descrição"
			ACTIVATE FWBROWSE oBrowse   
			
			oDialog:Activate()
	    EndIf 
     EndIf 
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} Destroy
Libera a memória alocada para o objeto. 

@author  Valdiney V GOMES 
@version P12
@since   15/05/2015  
/*/
//-------------------------------------------------------------------
Method Destroy() Class CRMScript	
	Self:cProcess		:= ""
	Self:aScript		:= aSize( Self:aScript, 0 )
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} Script
@protect
Executa o script definido para um rotina.

@param aScript, array, Itens do script no formato {{CODIGO, DESCRICAO, ACAO, TIPO, STATUS}, ...}.
@param oInjection, indefinido, Conteúdo a ser injetado no script.  
@return lOk, lógico, Indica se o script foi executado com sucesso. 

@author  Valdiney V GOMES 
@version P12
@since   15/05/2015  
/*/
//-------------------------------------------------------------------
Function CRMScript( aScript, xInjection )
	Local bError 		:= ErrorBlock( { || lOk := .F. } )
	Local bAction		:= Nil
	Local nScript		:= 0
	Local nStatus		:= 1
	Local lOk			:= .T.
	
	Default aScript		:= {}
	
	//-------------------------------------------------------------------
	// Determina o tamanho da régua de processamento.   
	//-------------------------------------------------------------------
	ProcRegua( Len( aScript ) )
	
	//-------------------------------------------------------------------
	// Percorre todos os itens do script.   
	//-------------------------------------------------------------------
	For nScript := 1 To Len( aScript ) 
		//-------------------------------------------------------------------
		// Incrementa a régua de processamento.   
		//-------------------------------------------------------------------
		IncProc( aScript[nScript][DESC] )
		
		//-------------------------------------------------------------------
		// Executa a ação do item.   
		//-------------------------------------------------------------------		
		BEGIN SEQUENCE	
			bAction := &( "{|x| " + aScript[nScript][ACTION] + "(x)}" )
			lOK 	:= Eval( bAction, xInjection )	
			lOk		:= If ( ValType( lOk ) == "L", lOK, .F. )
			nStatus := If( lOk, FINISHED, ERROR )
		END SEQUENCE
		
		//-------------------------------------------------------------------
		// Atualiza o item com resultado da ação.  
		//-------------------------------------------------------------------	
		aScript[nScript][STATUS] := nStatus	
		
		//-------------------------------------------------------------------
		// Finaliza a execução um item for finalizado sem sucesso.  
		//-------------------------------------------------------------------	
		If ! ( lOk )
			Exit 
		EndIf 					
	Next nScript 
	
	ErrorBlock( bError )	
Return lOk