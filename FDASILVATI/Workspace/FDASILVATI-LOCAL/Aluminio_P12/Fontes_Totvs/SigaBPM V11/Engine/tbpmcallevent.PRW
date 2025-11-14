#include "protheus.ch"

class TBPMCallEvent
	data foActivity
	
	method new( oActivity ) CONSTRUCTOR
	method getActivity( cActivity, oProcess )
	method Atividade( cActivity, cProperty, oProcess )
	method Formulario( cActivity, cFieldName, oProcess )
	method ProcessoAtual( cProperty )
	method ProcessoAnt( cProperty )
	method SubProcess( cActivity ) 
endclass
      


/***
*	METODO new(): Metodo construtor da classe
*	Parametros:
*		(OBJECT)oActivity: Objeto da classe TBPMActivity
***/	    

	method new( oActivity ) class TBPMCallEvent
	::foActivity := oActivity
return
   


/***
*	METODO getActivity(): Executa funcao
*	Parametros:
*		(STRING)cActivity: Nome da atividade
*		(OBJECT)oProcess: Instance da classe TBPMProcess
*	Retorno:
*		(OBJECT) Instance da classe TBPMActivity
***/	

method getActivity( cActivity, oProcess ) class TBPMCallEvent
	local aObjects
	
	default oProcess := ::ProcessoAtual()

	if ( cActivity == nil )
		return ::foActivity
	endif
		
	if valtype( cActivity ) == "C"
		aObjects := oProcess:getActivities():getObjects()
		return oProcess:getActivities():indexOf( AScan( aObjects, { |x| lower( PadR( Alltrim( x:getProperty( "TITULO" ) ),100 ) ) == lower( PadR( AllTrim( cActivity ),100 ) ) } ) )
	end
	
return oProcess:getActivities():getActivity( cActivity ) 
  


/***
*	METODO Atividade(): Obtem a propriedade da atividade
*	Parametros:
*		(STRING)cProperty: Nome da propriedade (obrigatorio)
*		(STRING)cActivity: Nome da atividade (obrigatorio)
*		(OBJECT)oProcess: Instance da classe TBPMProcess (opcional)
*	Retorno:
*		(UNDEFINED) Varia de acordo com o tipo da propriedade
***/	

method Atividade( cActivity, cProperty, oProcess ) class TBPMCallEvent
	local oActivity := ::getActivity( cActivity, oProcess )
	
return if( oActivity == nil, nil, if( cProperty == nil, oActivity, oActivity:getProperty( cProperty ) ) )
	
	
	
	
/***
*	METODO Formulario(): Retorna o conteúdo de campos do formulário 
*	Parametros:
*		(STRING) cActivity - Atividade a qual o formulário está relacionado 
*		(STRING) cFieldName - Campo do qual queremos o conteúdo
*		(OBJECT) oProcess - Objeto do processo do qual queremos as informações
*	Retorno:
*		(STRING) Valor do campo do formulário
*		(OBJECT) Objeto do Formulário
***/ 
	
method Formulario( cActivity, cFieldName, oProcess ) class TBPMCallEvent
	Local oActivity := ::getActivity( cActivity, oProcess )
	Local oForm := if( oActivity == nil, nil, oActivity:getForm() )
	
 	Local cProcModelID := oActivity:getProcModel():getID()     	 //Identificador do processo
	Local cProcVersion := oActivity:getProcModel():getVersion()	 //Versão do processo
	Local cActivityID  := oActivity:getID()						 //Identificador da atividade
	Local cProcessID   := oActivity:getProcess():getID()		 //Identificador da execução
	Local cSequence    := oActivity:getSequence()				 //Sequência de execução 
	
    oForm:loadFromIPA( cProcModelID, cProcVersion, cActivityID, cProcessID, cSequence )

return if( oForm == nil, nil, If( cFieldName == nil, oForm, oForm:getFieldValue( cFieldName ) ) )
 


/***
*	METODO ProcessoAtual(): Retorna informações sobre o processo atual
*	Parametros:
*		(STRING)cProperty: Propriedade sobre da qual queremos obter o conteúdo. 
*	Retorno:
*		(xRet)
***/	
method ProcessoAtual( cProperty ) class TBPMCallEvent
	
	Do Case 	
		Case Empty(cProperty) 
			return 	::foActivity:getProcess() 					 //Objeto do Processo 		
		Case alltrim(cProperty) == "id"
		 	return 	::foActivity:getProcModel():getID()    		 //Indentificador do Processo 	
		Case alltrim(cProperty) == "versao"
			return 	::foActivity:getProcModel():getVersion()	 //Versão do Processo                 
   		Case alltrim(cProperty) == "nome"
			return 	::foActivity:getProcModel():getName() 		 //Nome do Processo 
		Case alltrim(cProperty) == "descricao"
			return 	::foActivity:getProcModel():getDescription() //Descricao do Processo 	
       	Otherwise
       		return nil
    EndCase 
    
return
   

/***
*	METODO ProcessoAnt(): Retorna o objeto do processo pai de determinado processo 
*	Parametros:
*	Retorno:
*	(OBJECT)
***/	
method ProcessoAnt() class TBPMCallEvent
	local oBPM
	local cFindKey 
	local oActivity := ::getActivity()
	
	if ( oActivity == nil )
		return nil
	endif
	
	dbSelectArea("IPA")
	dbSetOrder(3)
	cFindKey := xFilial("IPA")
	cFindKey += oActivity:getProcess():getID()
		
	if ( dbSeek( cFindKey ) )
		oBPM := TBPM():new()
		return oBPM:getProcess( IPA->IPA_PROC, IPA->IPA_VRPROC,, IPA_ID )
	endIf
	
return nil

/***
*	METODO SubProcesso(): Obtem o objeto de um subprocesso
*	Parametros:
*		(STRING)cActivity: Nome da atividade que contem a chamada de um subprocesso.
*	Retorno:
*		(OBJECT)Instance da classe TBPMProcess() que representa o subprocesso.
***/	
method SubProcesso( cActivity ) class TBPMCallEvent
	local oBPM
	local cFindKey 
	local oActivity := ::getActivity( cActivity )
	
	if ( oActivity == nil )
		return nil
	endif
	
	if empty( oActivity:getSubProcID() )
		return nil
	endif
	
	dbSelectArea("IPK")
	dbSetOrder(2)
	cFindKey := xFilial("IPK")
	cFindKey += oActivity:getSubProcID()
		
	if ( dbSeek( cFindKey ) )
		oBPM := TBPM():new()
		return oBPM:getProcess( IPK->IPK_PROC, IPK->IPK_VRPROC,, IPK_ID )
	endIf
	
return nil