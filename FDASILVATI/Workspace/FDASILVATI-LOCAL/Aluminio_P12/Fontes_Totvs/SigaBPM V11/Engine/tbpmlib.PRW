#include "protheus.ch"
#include "bpmdefs.ch"

/***
*	FUNCAO BPMGetUsrVisao(): Obtem a lista de participantes de uma visao
*	Parametros:
*		(STRING)cVisao: Codigo da visao
*	Retorno:
*		(STRING)Lista de participantes separados por ponto e vírgula (;)
***/	      
Function BPMGetUsrVisao( cVisao )
	local cFindKey
	local cResult := ""
	
	default cVisao := ""
	
	if ( select( "RDE" ) == 0 )
		ChkFile( "RDE" )
	endIf
	
	if ( select( "RD0" ) == 0 )
		ChkFile( "RD0" )
	endIf

	RDE->( dbSetOrder( 7 ) )
	cFindKey := xFilial( "RDE" )
	cFindKey += cVisao
	cFindKey += "1"	// Status
	
	if RDE->( dbSeek( cFindKey ) )
		
		while !RDE->( Eof() ) .and. ( RDE->RDE_FILIAL + RDE->RDE_CODVIS == cFindKey )
			
			if RD0->( dbSeek( xFilial( "RD0" ) + RDE->RDE_CODPAR ) )

				if !empty( RD0->RD0_EMAIL )

					if !( empty( cResult ) )
						cResult += ";"
					endIf
					
					cResult += AllTrim(	RD0->RD0_EMAIL )
				endIf
				
			endIf
			
			RDE->( dbSkip() )
		endDo
		
	endIf
	
return cResult


Function BPMMsgError( nErrorCode )

	do case
		case nErrorCode == BPM_ERROR_NONE
			return "Atividade executada com sucesso."
		case nErrorCode == BPM_ERROR_PROCLOCKED
			return "Este processo encontra-se BLOQUEADO."
		case nErrorCode == BPM_ERROR_PROCCANCELED
			return "Este processo encontra-se CANCELADO."
		case nErrorCode == BPM_ERROR_PROCFINISHED
			return "Este processo encontra-se finalizado."
		case nErrorCode == BPM_ERROR_TASKFINISHED
			return "Tarefa CONCLUIDA."
	endcase
	
return "Codigo de erro nao identificado"



Function BPMErrorBlock( e, nErrorCode )

	default nErrorCode := BPM_ERROR_NONE

	If ( e:genCode > 0 )

		do Case
			Case nErrorCode == BPM_ERROR_ONSTART
				conout( "AoEntrar: Ocorreu um erro na execucao da funcao de usuario" )
			Case nErrorCode == BPM_ERROR_ONEXIT
				conout( "AoEntrar: Ocorreu um erro na execucao da funcao de usuario" )
			Otherwise
				conout( "Ocorreu um erro na execucao da funcao de usuario" )
		endCase			
		
		BREAK
	endIf
	
Return
