#INCLUDE "PROTHEUS.CH"
#INCLUDE "TAFAPIERP.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFAPIERP

Disponibiliza serviço para executar integração de informações com o TAF. 

@Param		cEscopo	-	1 = Fiscal
							2 = eSocial
							3 = ECF

@Author	Felipe C. Seolin
@Since		15/02/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Function TAFAPIERP( cEscopo, lAutomato )

Local oProcess	:=	Nil

Default cEscopo	:=	"1"
Default lAutomato	:= .F.
	
If !lAutomato
	oProcess := TAFProgress():New( { || ProcUnif( @oProcess ) }, STR0001 ) //"Processando Integração"
	oProcess:Activate()
Else
	ProcUnif( @oProcess, lAutomato )
EndIf

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} ProcUnif

Rotina que unifica o processo de integração com o TAF.

@Param		oProcess - Objeto de régua de processamento

@Author	Felipe C. Seolin
@Since		15/02/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function ProcUnif( oProcess, lAutomato )

Local lOk	:=	.T.

Default lAutomato := .F.

If !lAutomato

	oProcess:Set1Progress( 5 )
	
	oProcess:Inc1Progress( STR0004 ) //"Preparando transferência de dados..."
		
	TAFAInteg( , 0,, @lOk, .T., @oProcess )

Else

	TAFAInteg( aPar, 0, , @lOk, .F., @oProcess )
	
EndIf

If lOk

	If !lAutomato

		oProcess:Inc1Progress( STR0005 ) //"Transferência de dados ao TAF finalizada..."
	
		oProcess:Set2Progress( 7 )
	
		oProcess:Inc2Progress( STR0006 ) //"Preparando integração de dados..."
		TAFAInteg( , 2,, @lOk, .T., @oProcess )
	
		If lOk
			oProcess:Inc2Progress( STR0007 ) //"Integração de dados aos cadastros do TAF finalizada..."
	
			If Aviso( STR0008, STR0009, { STR0010, STR0011 }, 2 ) == 1 //##"Monitor de Integração" ##"Integração finalizada, deseja visualizar o monitor de integração?" ##"Sim" ##"Não"
				TAFTicket( .T. )
			EndIf
	
		Else
			oProcess:Inc2Progress( STR0012 ) //"Falha na integração de dados..."
			Aviso( STR0013, STR0012, { STR0014 } ) //##"Atenção!" ##"Falha na integração de dados..." ##"Sair"
		EndIf

	Else

		TAFAInteg( aPar, 2, , @lOk, .F., @oProcess )
	
	EndIf
Else
	
	If !lAutomato
		oProcess:Inc1Progress( STR0015 ) //"Falha na transferência de dados..."
		Aviso( STR0013, STR0015, { STR0014 } ) //##"Atenção!" ##"Falha na transferência de dados..." ##"Sair"
	EndIf

EndIf

Return()
