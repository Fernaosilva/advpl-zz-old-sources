#INCLUDE "PROTHEUS.CH"
#INCLUDE "POSCSS.CH"
#INCLUDE "STFVLDCFG.CH"

//--------------------------------------------------------
/*/{Protheus.doc} STFVldCfg
Faz validações importantes para o correto funcionamento do PDV.
Podendo ser versõess de fonte, Lib, Binário, Dicionário etc.
@type function
@author  	rafael.pessoa
@since   	18/11/2016
@version 	P12
@param 		
@return	Nil
/*/
//--------------------------------------------------------
Function STFVldCfg()

LjGrvLog( "Valida_Config" , "ID_INICIO" )

//validacao compartilhamento tabelas
STFVldComp()


LjGrvLog( "Valida_Config" , "ID_FIM" )

Return Nil


//--------------------------------------------------------
/*/{Protheus.doc} STFVldComp
Valida compartilhamento da tabelas
@type function
@author  	rafael.pessoa
@since   	18/11/2016
@version 	P12
@param 		
@return	Nil
/*/
//--------------------------------------------------------
Static Function STFVldComp()

Local cMsg := ""	//Mensagem
Local cSL1 := ""	//Controle compartilhamento
Local cSL2 := ""	//Controle compartilhamento
Local cSL4 := ""	//Controle compartilhamento

//validacao compartilhamento 1=Empresa
cSL1 := FWModeAccess("SL1",1)
cSL2 := FWModeAccess("SL2",1)
cSL4 := FWModeAccess("SL4",1)

If (cSL1 <> cSL2) .OR. (cSL1 <> cSL4) .OR. (cSL2 <> cSL4)
	cMsg +=  STR0001 + STR0002 + ": SL1(" + cSL1 + ") SL2(" +  cSL2 + ") SL4(" +  cSL4 + ")." + CHR(10) //"Nível " "Empresa" 
EndIf

//validacao compartilhamento 2=Unidade de Negócio
cSL1 := FWModeAccess("SL1",2)
cSL2 := FWModeAccess("SL2",2)
cSL4 := FWModeAccess("SL4",2)


If (cSL1 <> cSL2) .OR. (cSL1 <> cSL4) .OR. (cSL2 <> cSL4)
	cMsg += STR0001 + STR0003 + ": SL1(" + cSL1 + ") SL2(" +  cSL2 + ") SL4(" +  cSL4 + ")." + CHR(10) //"Nível " "Unidade de Negócio"
EndIf

//validacao compartilhamento 3=Filial
cSL1 := FWModeAccess("SL1",3)
cSL2 := FWModeAccess("SL2",3)
cSL4 := FWModeAccess("SL4",3)

If (cSL1 <> cSL2) .OR. (cSL1 <> cSL4) .OR. (cSL2 <> cSL4)
	cMsg += STR0001 + STR0004 + ": SL1(" + cSL1 + ") SL2(" +  cSL2 + ") SL4(" +  cSL4 + ")." + CHR(10) //"Nível " "Filial"
EndIf

If !Empty(cMsg)
	STFMessage(ProcName(),"POPUP",STR0005 + CHR(10)+ cMsg) //"Atenção, O compartilhamento das tabelas devem ser iguais."
	STFShowMessage(ProcName())
	LjGrvLog( "Valida_Config" , STR0005 + CHR(10)+ cMsg)
EndIf

Return Nil
