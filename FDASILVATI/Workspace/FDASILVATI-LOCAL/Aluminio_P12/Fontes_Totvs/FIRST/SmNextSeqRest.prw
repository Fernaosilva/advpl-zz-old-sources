#Include 'Protheus.ch'
#Include 'RestFul.ch'

WSRESTFUL NextSeq DESCRIPTION "Servico Rest de Bordero" PATH "/first/api/v1/NextSeq" MODULE "005"
	WSDATA current as string

	WSMETHOD GET DESCRIPTION "Metodo Criacao de Bordero" PATH "{current}" ;
				PRODUCES APPLICATION_JSON
END WSRESTFUL

//------------------------------------------------

WSMETHOD GET PATHPARAM current WSREST NextSeq

::SetResponse('{ "next": ' + SmTrimJson(Soma1(::current)) + '}')

Return .T.