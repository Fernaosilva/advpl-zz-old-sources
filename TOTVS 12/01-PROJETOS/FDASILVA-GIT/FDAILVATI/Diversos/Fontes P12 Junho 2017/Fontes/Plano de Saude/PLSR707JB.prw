#Include 'Protheus.ch'

//JOB de Processamento de Tabelas de Valores
Function PLSR707JB(aJob)
 
Private cCodEmp  := aJob[1]
Private cCodFil  := aJob[2]

RpcSetEnv( cCodEmp, cCodFil ,,,'PLS',, )

ConOut("Inicio da execucao da tarefa de JOB PLSR707B - Relatorio de Exames Elegiveis RDA")

PLSR707()

ConOut("Fim da execucao da tarefa de JOB PLSR707JB")

Return