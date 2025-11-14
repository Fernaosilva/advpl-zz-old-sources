#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} AutoNFSeX
JOB Auto NFSe.

@author  Henrique Brugugnoli
@since   27/11/2012
@version 11.8
/*/
//-------------------------------------------------------------------
main function AutoNFSeX(lAutomato)                                                  

local cTable	:= "NFSECFG"   
local cGlobal 	:= ""
local cGlobalPrf:= "anfse_p_"
Local lisRunning   := .F.
Local lOk := .F.
Local cErro := ""


Default lAutomato := .F.

SET DELETED ON

autoNfseMsg( "Iniciando JOB Auto NFSe --->", .F. )
autoNfseMsg( "Abrindo configuracoes...:", .F. )       

if ( openNfseCfg() )
	autoNfseMsg( "Configuracoes abertas...: NFSECFG ", .F. )
	
	if ( (cTable)->(eof()) )
		autoNfseMsg( "JOB nao possui configuracao, por favor efetuar a configuracao.:", .F. )
		return
	endif
	
else
	autoNfseMsg( "Falha ao carregar as configuracoes o processo sera interrompido.:", .F. )
	return
endif                    

cId := ""

while !killApp()
	
	(cTable)->(dbGoTop())
	
	if ( !empty(cId) )
		(cTable)->(dbSeek(cId))
	endif
	
	while (cTable)->(!eof()) .and. ( cId == (cTable)->ID .or. empty(cId) )
	
		If !lAutomato		
			lisRunning := isRunning( (cTable)->ID ) 
		Else
			lisRunning := .T.
		EndIf
		if ( (cTable)->ATIVO == "1" .and. (lisRunning .or. !empty(cId) ))
			
			cId 		:= (cTable)->ID
			cProcesso	:= (cTable)->PROCESSO
			cEmpresa	:= allTrim((cTable)->EMPRESA)
			cFilEmp		:= alltrim((cTable)->FILIAL)
			cSerie		:= (cTable)->SERIE
			nLote		:= (cTable)->LOTE
			nThreads	:= (cTable)->THREAD
			
			cGlobal := cGlobalPrf + cId + "_" + cProcesso + "_" + cEmpresa + "_" + cFilEmp + "_" + allTrim(cSerie)
			
			If lAutomato		
				putGlbValue( cGlobal, "0" )
			EndIf
			if ( getGlbValue( cGlobal ) <> "1" ) .And. !Empty (cEmpresa) .And. !Empty (cFilEmp) 
			
				autoNfseMsg( "JOB iniciando processo da configuracao: " + allTrim( (cTable)->DESCRICAO ), .F. )
			
				putGlbValue( cGlobal, "1" )
				If !lAutomato
					startJob( "autoNfseJobControl", getEnvServer(), .F., cEmpresa, cFilEmp, cProcesso, nLote, nThreads, cSerie, cGlobal, cErro , lOk, lAutomato  )
				Else
					autoNfseJobControl(cEmpresa, cFilEmp, cProcesso, nLote, nThreads, cSerie, cGlobal, cErro , lOk, lAutomato)
				EndIf
				
			endif
			
		endif
		If lAutomato		
			Exit
		EndIf
		(cTable)->(dbSkip())
		
	end
	
	If !lAutomato			
		autoNfseMsg( "JOB em espera para o proximo processamento", .F. )
	
		sleep(300000) //sleep de 5 minutos
	Else
		Exit
	EndIf

end

return

//-------------------------------------------------------------------
/*/{Protheus.doc} isRunning
Verifica se o processo daquele ID ja esta no ar.

@author  Henrique Brugugnoli
@since   04/12/2012
@version 11.8
/*/
//-------------------------------------------------------------------
static function isRunning( cID )

Local cArqLck	:= GetPathSemaforo()+"autonfse_"+cID+".lck"

Local lContinua	:= .T.

makeDir(GetPathSemaforo())

If File(cArqLck)
   	If FOpen(cArqLck,16) < 0
		lContinua := .F.
	EndIf
Else
	If FCreate(cArqLck) < 0
		lContinua := .F.
	EndIf
EndIf 

return lContinua
