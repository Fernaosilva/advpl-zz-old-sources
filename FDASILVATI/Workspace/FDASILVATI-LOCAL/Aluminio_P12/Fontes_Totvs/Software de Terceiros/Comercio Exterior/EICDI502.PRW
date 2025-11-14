/*
Programa   : EICDI502
Objetivo   : Utilizar as funcionalides dos Menus Funcionais em funções que não estão 
             definidas em um programa com o mesmo nome da função. 
Autor      : Rodrigo Mendes Diaz 
Data/Hora  : 25/04/07 11:46:07 
Obs.       : Criado com gerador automático de fontes 
*/ 


/* 
Funcao     : MenuDef() 
Parametros : Nenhum 
Retorno    : aRotina 
Objetivos  : Chamada da função MenuDef no programa onde a função está declarada. 
Autor      : Rodrigo Mendes Diaz 
Data/Hora  : 25/04/07 11:46:07 
*/ 
Static Function MenuDef()  

Local aRotina := {}

Private cAvStaticCall := "EICDI502"
AjustaSXB() //LRS - 21/01/2015

Return StaticCall(EICDI500, MenuDef)

/*
Funcao     : AjustaSXB()
Parametros : Nenhum
Retorno    : Nenhum
Objetivos  : Corrigir Consulta padrão
Autor      : Lucas Raminelli - LRS
Data/Hora  : 21/01/2015
*/
*----------------------------*
Static Function AjustaSXB()
*----------------------------*
SXB->( DBSetOrder(1) )
If SXB->(dbSeek("SJL   "+"6"+"01"))
	RecLock("SXB",.F.)
	SXB->XB_CONTEM := 'IF(FUNNAME()$"EICGI400",SJL->JL_NCM = WORK->WKTEC,SJL->JL_NCM = M->EIJ_TEC) .And. EVAL(bAtributo)'
	SXB->(MsUnlock())
EndIf 