#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"

class VO_Sadt from VO_Guia
	
	data oContExec      as Object 	HIDDEN //classe de VO_Contratado
	data oContSol       as Object  HIDDEN //classe VO_Contratado
	data oProfSol       as Object  HIDDEN //classe VO_Profissional
	data oProfExec      as Object  HIDDEN //classe VO_Profissional
	data cIndCli        as String  HIDDEN 
	data dDatSol        as Date    HIDDEN 

	data aProcedimentos as Array   HIDDEN //Classe VO_Procedimento
	
	method New() Constructor
	
	method setContSol()
	method getContSol()
	
	method setContExec()
	method getContExec()
	
	method setProfSol()
	method getProfSol()
	
	method setProfExec()
	method getProfExec()
	
	method setIndCli()
	method getIndCli()
				
	method setProcedimentos()
	method getProcedimentos()

	method setDatSol()
	method getDatSol()

endClass

method new() class VO_Sadt

	::oContExec      := VO_Contratado():New()
	::oContSol       := VO_Contratado():New()
	::oProfSol       := VO_Profissional():New()
	::oProfExec       := VO_Profissional():New()
	::cIndCli        := ""
	::dDatSol 			:= DATE()

	::aProcedimentos := {} //Classe VO_Procedimento
	
	//atributos da superclasse VO_GUIA
	_Super:New() 

return self

//-------------------------------------------------------------------
/*/{Protheus.doc} setContExec
Seta o valor contExec
@author Karine Riquena Limp
@since 24/05/2016
@version P12
/*/
//-------------------------------------------------------------------
method setContExec(oContExec) class VO_Sadt
    ::oContExec := oContExec
return 

//-------------------------------------------------------------------
/*/{Protheus.doc} getContExec
Retorna o valor contExec
@author Karine Riquena Limp
@since 24/05/2016
@version P12
/*/
//-------------------------------------------------------------------
method getContExec() class VO_Sadt
return(::oContExec)

//-------------------------------------------------------------------
/*/{Protheus.doc} setContSol
Seta o valor contSol
@author Karine Riquena Limp
@since 24/05/2016
@version P12
/*/
//-------------------------------------------------------------------
method setContSol(oContSol) class VO_Sadt
    ::oContSol := oContSol
return 

//-------------------------------------------------------------------
/*/{Protheus.doc} getContSol
Retorna o valor contSol
@author Karine Riquena Limp
@since 24/05/2016
@version P12
/*/
//-------------------------------------------------------------------
method getContSol() class VO_Sadt
return(::oContSol)

//-------------------------------------------------------------------
/*/{Protheus.doc} setProfSol
Seta o valor oProfSol
@author Karine Riquena Limp
@since 24/05/2016
@version P12
/*/
//-------------------------------------------------------------------
method setProfSol(oProfSol) class VO_Sadt
    ::oProfSol := oProfSol
return 

//-------------------------------------------------------------------
/*/{Protheus.doc} getProfSol
Retorna o valor oProfSol
@author Karine Riquena Limp
@since 24/05/2016
@version P12
/*/
//-------------------------------------------------------------------
method getProfSol() class VO_Sadt
return(::oProfSol)

//-------------------------------------------------------------------
/*/{Protheus.doc} setProfExec
Seta o valor oProfExec
@author Karine Riquena Limp
@since 24/05/2016
@version P12
/*/
//-------------------------------------------------------------------
method setProfExec(oProfExec) class VO_Sadt
    ::oProfExec := oProfExec
return 

//-------------------------------------------------------------------
/*/{Protheus.doc} getProfExec
Retorna o valor oProfExec
@author Karine Riquena Limp
@since 24/05/2016
@version P12
/*/
//-------------------------------------------------------------------
method getProfExec() class VO_Sadt
return(::oProfExec)

//-------------------------------------------------------------------
/*/{Protheus.doc} setIndCli
Seta o valor cIndCli
@author Karine Riquena Limp
@since 24/05/2016
@version P12
/*/
//-------------------------------------------------------------------
method setIndCli(cIndCli) class VO_Sadt
    ::cIndCli := cIndCli
return 

//-------------------------------------------------------------------
/*/{Protheus.doc} getIndCli
Retorna o valor cIndCli
@author Karine Riquena Limp
@since 24/05/2016
@version P12
/*/
//-------------------------------------------------------------------
method getIndCli() class VO_Sadt
return(::cIndCli)

//-------------------------------------------------------------------
/*/{Protheus.doc} setProcedimentos
Seta o valor procedimentos
@author Karine Riquena Limp
@since 24/05/2016
@version P12
/*/
//-------------------------------------------------------------------
method setProcedimentos(aProcedimentos) class VO_Sadt
    ::aProcedimentos := aProcedimentos
return 

//-------------------------------------------------------------------
/*/{Protheus.doc} getProcedimentos
Retorna o valor procedimentos
@author Karine Riquena Limp
@since 24/05/2016
@version P12
/*/
//-------------------------------------------------------------------
method getProcedimentos() class VO_Sadt
return(::aProcedimentos)

//-------------------------------------------------------------------
/*/{Protheus.doc} setDatSol
Seta o valor DatSol
@author Karine Riquena Limp
@since 24/05/2016
@version P12
/*/
//-------------------------------------------------------------------
method setDatSol(dDatSol) class VO_Sadt
    ::dDatSol := dDatSol
return 

//-------------------------------------------------------------------
/*/{Protheus.doc} getDatSol
Retorna o valor DatSol
@author Karine Riquena Limp
@since 24/05/2016
@version P12
/*/
//-------------------------------------------------------------------
method getDatSol() class VO_Sadt
return(::dDatSol)

//-------------------------------------------------------------------
/*/{Protheus.doc} VO_Sadt
Somente para compilar a classe
@author Karine Riquena Limp
@since 20/05/2016
@version P12
/*/
//-------------------------------------------------------------------
Function VO_Sadt
Return