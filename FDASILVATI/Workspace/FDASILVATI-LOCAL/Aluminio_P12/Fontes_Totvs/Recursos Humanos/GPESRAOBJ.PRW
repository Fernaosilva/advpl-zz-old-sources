#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} GPESRAOBJ

@author		Igor Franzoi
@since		04/08/2010
@version	1.0
@return		NIL
@obs		Controle dos campos do SRA - Cadastro de Funcionários
/*/
//-------------------------------------------------------------------
class GPESRAOBJ 

	data cEmpSRA		//Codigo da Empresa
	data cFilSRA		//Codigo da Filial
	data cMatSRA		//Matricula do Funcionario
	data cNomSRA		//Nome do Funcionario
	data dAdmSRA		//Data de Admissão
	data dDemSRA		//Data de Demissao
	data cPISSRA		//Codigo de PIS
	data cCraSRA		//Cracha
	data cCodHas		//Codigo HASH
	
	Method New()
	Method setVarMem()
	Method setVarFie()

endclass

//-------------------------------------------------------------------
/*/{Protheus.doc} New()

@author		Igor Franzoi
@since		04/08/2010
@version	1.0
@return		NIL
@obs		Construtor do objeto
/*/
//-------------------------------------------------------------------
Method New() class GPESRAOBJ

	::cEmpSRA	:= cEmpAnt													//Codigo da Empresa
	::cFilSRA	:= Space( GetSx3Cache( "RA_FILIAL"	, "X3_TAMANHO" ) )		//Codigo da Filial
	::cMatSRA	:= Space( GetSx3Cache( "RA_MAT" 	, "X3_TAMANHO" ) )		//Matricula do Funcionario
	::cNomSRA	:= Space( GetSx3Cache( "RA_NOME" 	, "X3_TAMANHO" ) )		//Nome do Funcionario
	::dAdmSRA	:= Space( GetSx3Cache( "RA_ADMISSA"	, "X3_TAMANHO" ) )		//Data de Admissão
	::dDemSRA	:= Space( GetSx3Cache( "RA_DEMISSA"	, "X3_TAMANHO" ) )		//Data de Demissao
	::cPISSRA	:= Space( GetSx3Cache( "RA_PIS"		, "X3_TAMANHO" ) )		//Codigo de PIS
	::cCraSRA	:= Space( GetSx3Cache( "RA_CRACHA"	, "X3_TAMANHO" ) )		//Codigo do Cracha
	::cCodHas	:= Space( GetSx3Cache( "RFH_HASH"	, "X3_TAMANHO" ) )		//Codigo HASH

Return (Nil)

//-------------------------------------------------------------------
/*/{Protheus.doc} New()

@author		Igor Franzoi
@since		04/08/2010
@version	1.0
@return		NIL
@obs		Seta os valores das variaveis, com valores de memoria do SRA
/*/
//-------------------------------------------------------------------
Method setVarMem() class GPESRAOBJ

	::cEmpSRA	:= SM0->M0_CGC		//Codigo da Empresa
	//::cFilSRA	:= xFilial("SRA")	//Codigo da Filial
	::cMatSRA	:= M->RA_MAT		//Matricula do Funcionario
	::cNomSRA	:= M->RA_NOME		//Nome do Funcionario
	::dAdmSRA	:= M->RA_ADMISSA	//Data de Admissão
	::dDemSRA	:= M->RA_DEMISSA	//Data de Demissao
	::cPISSRA	:= M->RA_PIS		//Codigo de PIS
	::cCraSRA	:= M->RA_CRACHA		//Codigo do Cracha
	//::cCodHas	:= RFH_HASH			//Codigo HASH		

Return (NIL)

//-------------------------------------------------------------------
/*/{Protheus.doc} New()

@author		Igor Franzoi
@since		04/08/2010
@version	1.0
@return		NIL
@obs		Seta os valores das variaveis, com valores da tabela SRA
/*/
//-------------------------------------------------------------------
Method setVarFie() class GPESRAOBJ

	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Garante que o alias SRA esta selecionado					  ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	If ( Select( "SRA" ) > 0 )

		/*/
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Garante que nao esta no fim do arquivo para carregar as var. ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
		If ( SRA->(!Eof()) )
	
			::cEmpSRA	:= SM0->M0_CGC			//Codigo da Empresa
			//::cFilSRA	:= xFilial("SRA")	//Codigo da Filial
			::cMatSRA	:= SRA->RA_MAT		//Matricula do Funcionario
			::cNomSRA	:= SRA->RA_NOME		//Nome do Funcionario
			::dAdmSRA	:= SRA->RA_ADMISSA	//Data de Admissão
			::dDemSRA	:= SRA->RA_DEMISSA	//Data de Demissao
			::cPISSRA	:= SRA->RA_PIS		//Codigo de PIS
			::cCraSRA	:= SRA->RA_CRACHA	//Codigo do Cracha
			//::cCodHas	:= RFH_HASH			//Codigo HASH
			
		EndIf
	
	EndIf

Return (NIL)