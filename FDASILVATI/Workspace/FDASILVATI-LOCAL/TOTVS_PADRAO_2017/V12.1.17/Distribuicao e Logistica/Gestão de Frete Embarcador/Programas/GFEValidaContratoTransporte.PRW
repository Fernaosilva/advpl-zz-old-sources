#INCLUDE "PROTHEUS.CH" 

Function GFEValidaContratoTransporte()
Return Nil

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEValidaContratoTransporte
Classe de Funções Relacionadas as tabelas de Rotas do Contrato de Transporte (GXU) e Contrato de Transporte (GXT)
Generica

@author Leandro Conradi Zmovirzynski
@since 09/04/2018
@version 1.0
/*/
//---------------------------------------------------------------------------------------------------

CLASS GFEValidaContratoTransporte FROM LongClassName
	DATA cVlrFixo
	DATA cVlrUnit
	DATA cVlrCarga
	DATA cCdtrp
	DATA cNrtab
	DATA cNrneg
	DATA lStatus
	DATA cMensage

	METHOD New() CONSTRUCTOR
	METHOD Validar()
	METHOD ValidarRotas()
	METHOD Destroy()
	METHOD ClearData()

	METHOD setStatus(lStatus)
	METHOD setMensagem(cMensage)
	METHOD setVlrFixo(cVlrFixo)
	METHOD setVlrUnit(cVlrUnit)
	METHOD setVlrCarga(cVlrCarga)
	METHOD setCdtrp(cCdtrp)
	METHOD setNrtab(cNrtab)
	METHOD setNrneg(cNrneg)

	METHOD getStatus()
	METHOD getMensage()
	METHOD getVlrFixo()
	METHOD getVlrUnit()
	METHOD getVlrCarga()
	METHOD getCdtrp()
	METHOD getNrtab()
	METHOD getNrneg()
	
ENDCLASS

METHOD New() Class GFEValidaContratoTransporte
	Self:ClearData()
Return

METHOD ClearData() Class GFEValidaContratoTransporte
	Self:setStatus(.T.)
	Self:setMensagem("")
	Self:setVlrFixo("")
	Self:setVlrUnit("")
	Self:setVlrCarga("")
	Self:setCdtrp("")
	Self:setNrtab("")
	Self:setNrneg("")
	
Return

METHOD Destroy() CLASS GFEValidaContratoTransporte
	FreeObj(Self)
Return


METHOD Validar() CLASS GFEValidaContratoTransporte
    
	// Validação do Transportador
	If !ExistCpo("GU3",Self:getCdtrp())
		Self:setStatus(.F.)
		Self:setMensagem("É necessário informar um Transportador válido.")
		Return
	Endif
    
	// Validação da Tabela de Frete
	If Alltrim(Self:getNrtab()) != ""
		If !GFEExistC("GVA",1,Self:getCdtrp()+Self:getNrtab(),"GVA_CDEMIT == GXT_CDTRP") 
			Self:setStatus(.F.)
			Self:setMensagem("É necessário informar uma Tabela de Frete válida.")
			Return
		Endif
	EndIf    

	// Validação da Negociação
	If Alltrim(Self:getNrtab()) != "" .And. Alltrim(Self:getNrneg())!= ""
		If !GFEExistC("GV9", 1, Self:getCdtrp()+Self:getNrtab()+Self:getNrneg(), "GV9->GV9_SIT=='2'") 
			Self:setStatus(.F.)
			Self:setMensagem("É necessário informar uma negociação válida.")
			Return
		Endif
	EndIf
	
Return

METHOD ValidarRotas() CLASS GFEValidaContratoTransporte
// Validação do Valor
    Local nCount
	nCount := 0
	nCount := If(!Empty(Self:getVlrCarga()), nCount + 1, nCount)
	nCount := If(!Empty(Self:getVlrFixo()), nCount + 1, nCount)
	nCount := If(!Empty(Self:getVlrUnit()), nCount + 1, nCount)
	
	If nCount == 0
		Self:setStatus(.F.)
    	Self:setMensagem("É necessário informar um Valor.")
    	Return
	EndIf
	
	If nCount > 1
		Self:setStatus(.F.)
    	Self:setMensagem("Só é permitido informar um tipo de Valor: Fixo, Unitário ou Carga.")
    	Return
	EndIf	
	
Return


//-----------------------------------
//Setters
//-----------------------------------
METHOD setStatus(lStatus) CLASS GFEValidaContratoTransporte
   Self:lStatus := lStatus
Return
METHOD setMensagem(cMensage) CLASS GFEValidaContratoTransporte
   Self:cMensage := cMensage
Return
METHOD setVlrFixo(cVlrFixo) CLASS GFEValidaContratoTransporte
   Self:cVlrFixo := cVlrFixo
Return
METHOD setVlrUnit(cVlrUnit) CLASS GFEValidaContratoTransporte
   Self:cVlrUnit := cVlrUnit
Return
METHOD setVlrCarga(cVlrCarga) CLASS GFEValidaContratoTransporte
   Self:cVlrCarga := cVlrCarga
Return
METHOD setCdtrp(cCdtrp) CLASS GFEValidaContratoTransporte
   Self:cCdtrp := cCdtrp
Return
METHOD setNrtab(cNrtab) CLASS GFEValidaContratoTransporte
   Self:cNrtab := cNrtab
Return
METHOD setNrneg(cNrneg) CLASS GFEValidaContratoTransporte
   Self:cNrneg := cNrneg
Return

//-----------------------------------
//Getters
//-----------------------------------
METHOD getStatus() CLASS GFEValidaContratoTransporte
Return Self:lStatus

METHOD getMensage() CLASS GFEValidaContratoTransporte
Return Self:cMensage

METHOD getVlrFixo() CLASS GFEValidaContratoTransporte
Return Self:cVlrFixo

METHOD getVlrUnit() CLASS GFEValidaContratoTransporte
Return Self:cVlrUnit

METHOD getVlrCarga() CLASS GFEValidaContratoTransporte
Return Self:cVlrCarga

METHOD getCdtrp() CLASS GFEValidaContratoTransporte
Return Self:cCdtrp

METHOD getNrtab() CLASS GFEValidaContratoTransporte
Return Self:cNrtab

METHOD getNrneg() CLASS GFEValidaContratoTransporte
Return Self:cNrneg

