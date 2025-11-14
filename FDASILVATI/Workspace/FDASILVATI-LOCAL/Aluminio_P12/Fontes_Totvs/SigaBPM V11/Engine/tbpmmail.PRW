#include "protheus.ch"
#include "bpmdefs.ch"


/***
*	CLASSE TBPMActivity
*		Responsavel pela execucao das atividades dos processos
***/	
Class TBPMMail From TBPMShape

	method new( oParent, cShapeID ) CONSTRUCTOR
	method newMail( oParent, cShapeID )
	method execute()
	method send()
	
endclass

/***
*	METODO new(): Método construtor
*	Parametros:
*		(OBJECT)oParent: Instance da classe TBPMActivities (obrigatorio)
*		(cActivityID: ID (codigo) da atividade (obrigatorio)
*	Retorno: Instance da propria classe
***/	
method new( oParent, cShapeID ) Class TBPMMail

	::newMail( oParent, cShapeID )

return

/***
*	METODO newMail(): Sub Método Construtor
*	Parametros: 
*		(OBJECT)oParent: Objeto da classe pai TBPMAtivities
*		(STRING)cActivityID: Codigo da atividade (obrigatorio)
*	Retorno: NIL
***/	
method newMail( oParent, cShapeID ) Class TBPMMail

	::newShape( oParent, cShapeID )	

return

/***
*	METODO execute(): Método de execucao da atividade
*	Parametros: 
*		(STRING)cSequence: Parametro opcional.
*						   Executa uma atividade gerada para uma determinada sequencia especifica.
*						   O valor padrao é determinada pela ultima sequencia válida no IPA.
*	Retorno: LOGICO
*		retorna .T. se a execucao ocorreu com sucesso. .F. se ocorrer alguma falha na execucao.
***/	
method execute() Class TBPMMail

	// executa a funcao de usuario definido na propriedade "AOENTRAR" do shape
	::execFunc( ::getProperty( "AOENTRAR" ) )

	// executa o formulario definido na propriedade "FORMULARIO" do shape	
	if !( valtype( ::send() ) == "L" )
		return NIL
	endIf
				
	// finaliza a pendencia no IPA.
	::getActivity():addTrackLog( ,, MsDate(), Left( Time(),5 ), ::getProperty( "RESPONSAVEL" ) )
			
return .t.

/***
*	METODO send(): Envio de mensagens
*	Parametros: Nenhum
*	Retorno: NIL
***/	
method send() Class TBPMMail
	local nC
	local cTo
	local cToVis
	local cMailBox
	local cMsDocPath
	local cSubject
	local cBody
	local cQuery
	local cAliasACB
	local oMail
	local oMailBox
	local aAttachs := {}
	
	// recebe o conteudo do parametro do Workflow para identificar qual conta de e-mail ele esta usando...
	cMailBox := AllTrim( WFGetMV( "MV_WFMLBOX", "" ) )
	oMail := TWFMail():New()
	oMailBox := oMail:GetMailBox( cMailBox )

	// verifica se a conta existe na tabela WF7
	if ( oMailBox:lExists )
		cTo := AllTrim( ::getProperty( "DESTINAT" ) )

		if !( empty( cToVis := BPMGetUsrVisao( ::getProperty( "VISAO" ) ) ) )
		
			if empty( cTo )
				cTo := cToVis
			else
				cTo += ";" + cToVis
			endIf
			
		end
		// se nao houver destinatarios, retorna NIL (nao faz nada e nem executa a tarefa seguinte).
		if empty( cTo )
			return NIL
		endIf
		// preparo a conteudo da mensagem com as propriedades especificadas no shape	
		cSubject := AllTrim( ::getProperty( "TITULOMSG" ) )
		cBody := ::getProperty( "MENSAGEM" )
		// localizo os arquivos anexos...	
		cQuery := "select ACB_OBJETO,ACB_CODOBJ,AC9_CODOBJ from "
		cQuery += RetSQLName( "ACB" ) + " ACB," + RetSQLName("AC9") + " AC9"
		cQuery += " where ACB_CODOBJ=AC9_CODOBJ"
		cQuery += " and ACB.D_E_L_E_T_=''"
		cQuery += " and AC9.D_E_L_E_T_=''"
		cQuery += " and AC9_CODENT='"
		cQuery += xFilial("IP5")
		cQuery += ::getActivity():getProcModel():getID()
		cQuery += ::getActivity():getProcModel():getVersion()
		cQuery += ::getActivity():getID() + "'"

		cQuery := ChangeQuery( cQuery )
		cAliasACB := GetNextAlias()
		dbUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cAliasACB, .F., .T. )

		dbSelectArea( cAliasACB )
		
		while !( eof() )
			AAdd( aAttachs, ACB_OBJETO )
			dbSkip()
		endDo
		
		dbCloseArea()

		if len( aAttachs ) > 0
			cMsDocPath := MsDocPath()
			cMsDocPath := Alltrim( StrTran( cMsDocPath, "\", "/" ) )
			
			if !( Right( cMsDocPath,1 ) == "/" )
				cMsDocPath += "/"
			endIf
		
			for nC := 1 to len( aAttachs )
				aAttachs[ nC ] := allTrim( cMsDocPath + ExtractFile( aAttachs[ nC ] ) )
			next
			
		endIf
		
		dbSelectArea("SX6")
		// crio a mensagem no diretorio ...\workflow\emp<codigo da empresa>\mail\<nome da conta>\outbox
		oMailBox:NewMessage( cTo,,, cSubject, cBody, aAttachs )
		// envio as mensagens existes na pasta ...\mail\<nome da conta>\outbox 
		WFSendMail( { cEmpAnt, cFilAnt } )
	else
		// se a conta de e-mail nao existir, nao faz nada e nem executa a tarefa seguinte. fica pendente.
		return NIL
	end

return .t.

