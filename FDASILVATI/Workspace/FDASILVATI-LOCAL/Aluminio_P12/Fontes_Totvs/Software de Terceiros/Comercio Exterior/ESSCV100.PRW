/*
Programa   : ESSCV100
Objetivo   : Chamar a rotina de Processo de Serviços com a opção Aquisição de Serviços
Retorno    : Nil
Autor      : 
Data/Hora  : 
Revisao    : 
*/
#Include 'Protheus.ch'
#Include "Average.ch"

Function ESSCV100()
Local cTipo  := "V"
Local cOpcao := "CONTROLE_SERVICOS_VENDA" 

If AvFlags(cOpcao)
   ESSCI100(cTipo)
Else
   EasyHelp("Este ambiente não esta preparado para executar esta rotina. Favor aplicar o update U_USSIGAESS ou entrar em contato com o administrador do sistema.","Aviso")
EndIf   

Return .T.