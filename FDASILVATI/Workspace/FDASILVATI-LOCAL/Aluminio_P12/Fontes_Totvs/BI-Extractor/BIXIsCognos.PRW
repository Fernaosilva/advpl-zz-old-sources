#include "protheus.ch"


Function BIXIsCognos()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออออออออัออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBIXISCOGNOSบAutor BI TeamณMicrosiga     บ Data ณ  09/08/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออออออออฯออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao responsavel pela controle dos slots de licenciamento บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Microsiga Protheus 11			                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Local lRet := ( FWLSEnable(3060) .Or. FWLSEnable(3061) .Or.  FWLSEnable(3062) .Or.   FWLSEnable(3063) .Or.   FWLSEnable(3125) .Or.   (cEmpAnt = '99') )
//Local lRet := FWEmpTeste() .Or. ( FWLSEnable(3060) .Or. FWLSEnable(3061) .Or.  FWLSEnable(3062) .Or.   FWLSEnable(3063)) 
/*
Em 08/09/2011, segundo o evangelizador Petrus nao controlaremos neste momento(P11.5) a execucao pela empresa 99(Teste)
Este controle sera na prox. liberacao do TOTVS BA
*/

//FWEmpTeste() controlar empresa teste. 
//FWLSEnable - 3060 para o pacote com 5 licen็as 
//FWLSEnable - 3061 para o pacote com 10 licen็as 
//FWLSEnable - 3062 para o pacote com 25 licen็as 
//FWLSEnable - 3063 para o pacote com 50 licen็as 
//01/04/2014 - Mแrcia Satiko - FWLSEnable - 3125 para o TOTVS Smart Analytics 

Return lRet