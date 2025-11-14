#include "rwmake.ch"
#include "protheus.ch"
#INCLUDE "TBICODE.CH"
#INCLUDE "TBICONN.CH"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDDIRF   ³ Autor ³ Mauricio Takakura     	 ³ Data ³ 09/10/11     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina Geracao do Novo Plano de Saude                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RHUPDGPE - Para execucao a partir do Remote                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaGPE                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                         	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ FNCS          ³  Motivo da Alteracao                	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Ricardo³25/11/11³0000030433/2011³Replica do Fonte. Inclusao do MODO DE COM-³±±
±±³Cinalli	   ³		³				³PARTILHAMENTO no aSX2Cpos evitando error  ³±±
±±³			   ³		³				³log no rhupdmod por falta de elementos no ³±±
±±³            ³		³               ³array.									   ³±±
±±³			   ³15/12/11³Chamado:TEEOCH ³Ajuste na variavel cMask referente ao	   ³±±
±±³			   ³		³				³diretorio para gravacao do log na rotina  ³±±
±±³			   ³		³				³de migracao do novo plano de saude.	   ³±±
±±³            ³22/12/11³               ³Tratamento do ALIAS no dbseek da Tab. RCC.³±±
±±³            ³23/12/11³               ³Correcao da gravacao da verba nos Dep/Agr.³±±
±±³            ³		³               ³Retirado o tratamento da data de admissao ³±±
±±³            ³		³               ³para os dependentes do funcionario.	   ³±±
±±³Mauricio T. ³08/02/12³0000003145/2012³Inclusao do Alias nos MsUnlock para garan-³±± 
±±³            ³		³TEML21         ³tir a gravaca no alias correto.           ³±±
±±³Allyson M.  ³18/04/12³0000009728/2012³Inclusao do Alias nos MsUnlock para garan-³±± 
±±³            ³		³TEVFU0         ³tir a gravaca no alias correto.           ³±±
±±³Luis Ricardo³25/06/12³0000015040/2012³Incluido tratamento para Empresa / Filial ³±±
±±³Cinalli	   ³	    ³Chamado:TFDSIH ³com falha no dicionario de dados.		   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/   
Function UpdDirf()

Local cFilUsado
Local cUsado
Local cReservado                             

CMPUpdField("SX3", 2, 'RA_ASMEDIC', "X3_RESERV", '˜€')	//RESERVADO
CMPUpdField("SX3", 2, 'RA_TIPAMED', "X3_RESERV", '˜€')	//RESERVADO
CMPUpdField("SX3", 2, 'RA_DPASSME', "X3_RESERV", '˜€')	//RESERVADO
CMPUpdField("SX3", 2, 'RA_TPASODO', "X3_RESERV", '˜€')	//RESERVADO
CMPUpdField("SX3", 2, 'RA_ASODONT', "X3_RESERV", '˜€')	//RESERVADO
CMPUpdField("SX3", 2, 'RB_TPDEPAM', "X3_RESERV", '˜€')	//RESERVADO
CMPUpdField("SX3", 2, 'RB_TIPAMED', "X3_RESERV", '˜€')	//RESERVADO
CMPUpdField("SX3", 2, 'RB_CODAMED', "X3_RESERV", '˜€')	//RESERVADO
CMPUpdField("SX3", 2, 'RB_VBDESAM', "X3_RESERV", '˜€')	//RESERVADO
CMPUpdField("SX3", 2, 'RB_DTINIAM', "X3_RESERV", '˜€')	//RESERVADO
CMPUpdField("SX3", 2, 'RB_DTFIMAM', "X3_RESERV", '˜€')	//RESERVADO
CMPUpdField("SX3", 2, 'RB_TPDPODO', "X3_RESERV", '˜€')	//RESERVADO
CMPUpdField("SX3", 2, 'RB_TPASODO', "X3_RESERV", '˜€')	//RESERVADO
CMPUpdField("SX3", 2, 'RB_ASODONT', "X3_RESERV", '˜€')	//RESERVADO
CMPUpdField("SX3", 2, 'RB_VBDESAO', "X3_RESERV", '˜€')	//RESERVADO
CMPUpdField("SX3", 2, 'RB_DTINIAO', "X3_RESERV", '˜€')	//RESERVADO
CMPUpdField("SX3", 2, 'RB_DTFIMAO', "X3_RESERV", '˜€')	//RESERVADO        

CMPUpdField("SX3", 2, 'RA_ASMEDIC', "X3_USADO", '€€€€€€€€€€€€€€€')	//NAO USADO
CMPUpdField("SX3", 2, 'RA_TIPAMED', "X3_USADO", '€€€€€€€€€€€€€€€')	//NAO USADO
CMPUpdField("SX3", 2, 'RA_DPASSME', "X3_USADO", '€€€€€€€€€€€€€€€')	//NAO USADO
CMPUpdField("SX3", 2, 'RA_TPASODO', "X3_USADO", '€€€€€€€€€€€€€€€')	//NAO USADO
CMPUpdField("SX3", 2, 'RA_ASODONT', "X3_USADO", '€€€€€€€€€€€€€€€')	//NAO USADO
CMPUpdField("SX3", 2, 'RB_TPDEPAM', "X3_USADO", '€€€€€€€€€€€€€€€')	//NAO USADO
CMPUpdField("SX3", 2, 'RB_TIPAMED', "X3_USADO", '€€€€€€€€€€€€€€€')	//NAO USADO
CMPUpdField("SX3", 2, 'RB_CODAMED', "X3_USADO", '€€€€€€€€€€€€€€€')	//NAO USADO
CMPUpdField("SX3", 2, 'RB_VBDESAM', "X3_USADO", '€€€€€€€€€€€€€€€')	//NAO USADO
CMPUpdField("SX3", 2, 'RB_DTINIAM', "X3_USADO", '€€€€€€€€€€€€€€€')	//NAO USADO
CMPUpdField("SX3", 2, 'RB_DTFIMAM', "X3_USADO", '€€€€€€€€€€€€€€€')	//NAO USADO
CMPUpdField("SX3", 2, 'RB_TPDPODO', "X3_USADO", '€€€€€€€€€€€€€€€')	//NAO USADO
CMPUpdField("SX3", 2, 'RB_TPASODO', "X3_USADO", '€€€€€€€€€€€€€€€')	//NAO USADO
CMPUpdField("SX3", 2, 'RB_ASODONT', "X3_USADO", '€€€€€€€€€€€€€€€')	//NAO USADO
CMPUpdField("SX3", 2, 'RB_VBDESAO', "X3_USADO", '€€€€€€€€€€€€€€€')	//NAO USADO
CMPUpdField("SX3", 2, 'RB_DTINIAO', "X3_USADO", '€€€€€€€€€€€€€€€')	//NAO USADO
CMPUpdField("SX3", 2, 'RB_DTFIMAO', "X3_USADO", '€€€€€€€€€€€€€€€')	//NAO USADO

CMPUpdField("SX3", 2, 'RA_ASMEDIC', "X3_BROWSE", 'N')	//NAO APARECE NO BROWSE
CMPUpdField("SX3", 2, 'RA_TIPAMED', "X3_BROWSE", 'N')	//NAO APARECE NO BROWSE
CMPUpdField("SX3", 2, 'RA_DPASSME', "X3_BROWSE", 'N')	//NAO APARECE NO BROWSE
CMPUpdField("SX3", 2, 'RA_TPASODO', "X3_BROWSE", 'N')	//NAO APARECE NO BROWSE
CMPUpdField("SX3", 2, 'RA_ASODONT', "X3_BROWSE", 'N')	//NAO APARECE NO BROWSE
CMPUpdField("SX3", 2, 'RB_TPDEPAM', "X3_BROWSE", 'N')	//NAO APARECE NO BROWSE
CMPUpdField("SX3", 2, 'RB_TIPAMED', "X3_BROWSE", 'N')	//NAO APARECE NO BROWSE
CMPUpdField("SX3", 2, 'RB_CODAMED', "X3_BROWSE", 'N')	//NAO APARECE NO BROWSE
CMPUpdField("SX3", 2, 'RB_VBDESAM', "X3_BROWSE", 'N')	//NAO APARECE NO BROWSE
CMPUpdField("SX3", 2, 'RB_DTINIAM', "X3_BROWSE", 'N')	//NAO APARECE NO BROWSE
CMPUpdField("SX3", 2, 'RB_DTFIMAM', "X3_BROWSE", 'N')	//NAO APARECE NO BROWSE
CMPUpdField("SX3", 2, 'RB_TPDPODO', "X3_BROWSE", 'N')	//NAO APARECE NO BROWSE
CMPUpdField("SX3", 2, 'RB_TPASODO', "X3_BROWSE", 'N')	//NAO APARECE NO BROWSE
CMPUpdField("SX3", 2, 'RB_ASODONT', "X3_BROWSE", 'N')	//NAO APARECE NO BROWSE
CMPUpdField("SX3", 2, 'RB_VBDESAO', "X3_BROWSE", 'N')	//NAO APARECE NO BROWSE
CMPUpdField("SX3", 2, 'RB_DTINIAO', "X3_BROWSE", 'N')	//NAO APARECE NO BROWSE
CMPUpdField("SX3", 2, 'RB_DTFIMAO', "X3_BROWSE", 'N')	//NAO APARECE NO BROWSE

//	 aSX2Cpos  CHAVE, PATH	 , ARQUIVO, NOME							, NOMESPA						, NOMEENG						,ROTINA	,MODO	,DELET	,TTS	,UNICO																												,PYME	,MODOUN	,MODOEMP
aAdd(aSX2Cpos,{"RHK","\DATA\","RHK990","Planos Ativos Titular"			,"Planos Ativos Titular"		,"Planos Ativos Titular"		,""		,"E"	,0		,""		,"RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR+RHK_TPPLAN+RHK_PLANO"													, "S"	,"E"	,"E"	})
aAdd(aSX2Cpos,{"RHL","\DATA\","RHL990","Planos Ativos Dependentes"		,"Planos Ativos Dependentes"	,"Planos Ativos Dependentes"	,""		,"E"	,0		,""		,"RHL_FILIAL+RHL_MAT+RHL_CODIGO+RHL_TPFORN+RHL_CODFOR+RHL_TPPLAN+RHL_PLANO"											, "S"	,"E"	,"E"	})
aAdd(aSX2Cpos,{"RHM","\DATA\","RHM990","Planos Ativos Agregados"		,"Planos Ativos Agregados"		,"Planos Ativos Agregados"		,""		,"E"	,0		,""		,"RHM_FILIAL+RHM_MAT+RHM_CODIGO+RHM_TPFORN+RHM_CODFOR+RHM_TPPLAN+RHM_PLANO"											, "S"	,"E"	,"E"	})
aAdd(aSX2Cpos,{"RHN","\DATA\","RHN990","Historico Modificacoes Planos"	,"Historico Modificacoes Planos","Historico Modificacoes Planos",""		,"E"	,0		,""		,""																													, "S"	,"E"	,"E"	})
aAdd(aSX2Cpos,{"RHO","\DATA\","RHO990","CO-PARTICIPACAO E REEMBOLSO"	,"CO-PARTICIPACAO E REEMBOLSO" 	,"CO-PARTICIPACAO E REEMBOLSO"	,""		,"E"	,0		,""		,"RHO_FILIAL+RHO_MAT+DTOS(RHO_DTOCOR)+RHO_TPFORN+RHO_CODFOR+RHO_ORIGEM+RHO_CODIGO+RHO_PD+RHO_COMPPG"				, "S"	,"E"	,"E"	})
aAdd(aSX2Cpos,{"RHP","\DATA\","RHP990","HIST. CO-PARTIC. E REEMBOLSO"	,"HIST. CO-PARTIC. E REEMBOLSO"	,"HIST. CO-PARTIC. E REEMBOLSO"	,""		,"E"	,0		,""		,"RHP_FILIAL+RHP_MAT+DTOS(RHP_DTOCOR)+RHP_TPFORN+RHP_CODFOR+RHP_ORIGEM+RHP_CODIGO+RHP_PD+RHP_COMPPG"				, "S"	,"E"	,"E"	})
aAdd(aSX2Cpos,{"RHR","\DATA\","RHR990",'CALCULO DO PLANO DE SAUDE'    	,'CALCULO DO PLANO DE SAUDE'    ,'CALCULO DO PLANO DE SAUDE'    ,""		,'E'	,0		,''		,'RHR_FILIAL+RHR_MAT+RHR_ORIGEM+RHR_CODIGO+RHR_TPLAN+RHR_TPFORN+RHR_CODFOR+RHR_TPPLAN+RHR_PLANO+RHR_PD+RHR_COMPPG'	, "S"	,"E"	,"E"	})
aAdd(aSX2Cpos,{"RHS","\DATA\","RHS990",'HIST. CALC. PLANO DE SAUDE'   	,'HIST. CALC. PLANO DE SAUDE'   ,'HIST. CALC. PLANO DE SAUDE'   ,""		,'E'	,0		,''		,'RHS_FILIAL+RHS_MAT+RHS_ORIGEM+RHS_CODIGO+RHS_TPLAN+RHS_TPFORN+RHS_CODFOR+RHS_TPPLAN+RHS_PLANO+RHS_PD+RHS_COMPPG'	, "S"	,"E"	,"E"	})

cFilUsado 	:= Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)
cUsado 		:= Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)
cReservado 	:= Chr(254) + Chr(192)                    

aAdd(aSX3Cpos, {'RHK', '01', 'RHK_FILIAL' , 'C', FWGETTAMFILIAL, 0, 'Filial', 'Sucursal', 'Branch', 'Filial do Sistema', 'Sucursal', 'Branch of the System', '@!', '', cFilUsado, '', '', 1, cReservado, '', 	'', 'S', 'N', 'A', 'R', '', '',	 '', '', '', '', '', '', '033', '', '', '', '' } )
aAdd(aSX3Cpos, {'RHK', '02', 'RHK_MAT'    , 'C', 6				, 0, 'Matricula', 'Matricula', 	'Matricula', 'Matricula do Funcionario', 'Matricula do Funcionario', 'Matricula do Funcionario', '999999', '', 	cUsado, 'SRA->RA_MAT', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '','','','','','','' } )
aAdd(aSX3Cpos, {'RHK', '03', 'RHK_TPFORN' , 'C', 1				, 0, 'Tipo', 'Tipo', 'Tipo', 'Tipo', 'Tipo', 'Tipo', '@!', '', cUsado, '1', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '1=Ass. Medica;2=Ass. Odontologica', '', '', '', '', '', '', '', '', '', '' } )
aAdd(aSX3Cpos, {'RHK', '04', 'RHK_CODFOR' , 'C', 3				, 0, 'Cod. Fornece', 'Cod. Fornec', 'Cod. Fornec', 'Codigo Fornecedor', 'Codigo Fornecedor', 'Codigo Fornecedor', '999', 'NAOVAZIO() .AND. FORNVLD()', cUsado,'', 'S008', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '', '', '' } )
aAdd(aSX3Cpos, {'RHK', '05', 'RHK_TPPLAN' , 'C', 1				, 0, 'Tipo Plano', 'Tipo Plano', 'Tipo Plano','Tipo do Plano', 'Tipo do Plano', 'Tipo do Plano', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '1=Faixa Salarial;2=Faixa Etaria;3=Valor Fixo;4=% S/ Salario', '', '', '', '', '', '', '', '', '', '' } )
aAdd(aSX3Cpos, {'RHK', '06', 'RHK_PLANO'  , 'C', 2				, 0, 'Cod. Plano', 'Cod. Plano', 'Cod. Plano','Codigo do Plano', 'Codigo do Plano', 'Codigo do Plano', '@!', 'NAOVAZIO() .AND. FVLDPLANO()', cUsado, '', 'S008', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '', '', '' }) 
aAdd(aSX3Cpos, {'RHK', '07', 'RHK_PD'     , 'C', 3				, 0, 'Verb Titular', 'Verb Titular', 'Verb Titular', 'Verba Titular', 'Verba Titular', 'Verba Titular', '999', 'ExistCpo("SRV")', cUsado, '', 'SRV', 0, cReservado, '', 	'', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHK', '08', 'RHK_PDDAGR' , 'C', 3				, 0, 'Verb Dep/Agr', 'Verb Dep/Agr', 'Verb Dep/Agr', 'Verba Depend/Agregados', 'Verba Depend/Agregados', 'Verba Depend/Agregados', '999', 'ExistCpo("SRV")', cUsado, '', 'SRV', 0, cReservado, '', 	'', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHK', '09', 'RHK_PERINI' , 'C', 6				, 0, 'Per. Inicio', 'Per. Inicio', 'Per. Inicio', 'Periodo de Inicio', 'Periodo de Inicio', 'Periodo de Inicio', '@R 99/9999', 'NAOVAZIO() .AND. fVldMesAno( M->RHK_PERINI, 1)', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHK', '10', 'RHK_PERFIM' , 'C', 6				, 0, 'Per. Final', 'Per. Final', 'Per. Final', 'Periodo Final', 'Periodo Final', 'Periodo Final', '@R 99/9999', 'VAZIO() .OR. fVldMesAno( M->RHK_PERFIM, 1)', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '', '', '' } )

aHelpP:= {	"Informe a Filial do Funcionário.  	" }
aHelpE:= {	"Informe la Sucursal del Empleado.	" }
aHelpI:= {	"Enter the Employee Branch. 		" }
PutSX1Help("P"+"RHK_FILIAL",aHelpP,aHelpI,aHelpE)
                                                 
aHelpP:= {	"Informe a Matricula do Funcionário.	" }
aHelpE:= {	"Informe la Matricula del Empleado.		" }
aHelpI:= {	"Enter the Employee Registration. 		" }
PutSX1Help("P"+"RHK_MAT",aHelpP,aHelpI,aHelpE)   

aHelpP:= {	"Informe o Tipo do Plano de Saúde do     ",;
			"funcionário: 1-Médico ou 2-Odontológico." }
aHelpE:= {	"Informe el Tipo del Plan de Salud del   ",;
			"empleado: 1-Medico o 2-Odontologico.    " }
aHelpI:= {	"Enter the Type of employee health plan: ",;
			"1-Medical plan o 2-Dental Plan.         " }
PutSX1Help("P"+"RHK_TPFORN",aHelpP,aHelpI,aHelpE)   

aHelpP:= {	"Informe o Código do Fornecedor do Plano ",;
			"de Saúde.                               " }
aHelpE:= {	"Informe el Codigo del Provedor del Plan ",;
			"de Salud.                               " }
aHelpI:= {	"Enter the provider code of the health   ",;
			"plan.                                   " }
PutSX1Help("P"+"RHK_CODFOR",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Tipo de Cálculo do Plano de   ",;
			"Saúde. 								 " }
aHelpE:= {	"Informe el Tipo del Calculo del Plan de ",;
			"Salud.                                  " }
aHelpI:= {	"Enter the type of calculation health    ",;
			"care plan.                              " }
PutSX1Help("P"+"RHK_TPPLAN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Código do Tipo do Plano de    ",;
			"Saúde a calcular para o funcionário.  	 " }
aHelpE:= {	"Informe el Codigo del Tipo del Plan de  ",;
			"Salud a calcular para el empleado.      " }
aHelpI:= {	"Enter the Code on the type of health    ",;
			"insurance for the employee to calculate." }
PutSX1Help("P"+"RHK_PLANO",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o código da Verba para o cálculo",;
			"dos planos do Titular.                  " }
aHelpE:= {	"Informe el Codigo del Concepto para el  ",;
			"calculo de los planos del Titular.      " }
aHelpI:= {	"Enter the Allowance Code for the Calcu- ",;
			"lation of Titular						 " }
PutSX1Help("P"+"RHK_PD",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o código da Verba para o cálculo",;
			"dos planos dos agregados e dependentes. " }
aHelpE:= {	"Informe el Codigo del Concepto para el  ",;
			"calculo de los planos de los agregados y",;
			"dependientes.                           " }
aHelpI:= {	"Enter the Allowance Code for the Calcu- ",;
			"lation of agregates and relative plans. " }
PutSX1Help("P"+"RHK_PDDAGR",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o periodo inicial da vigencia do",;
			"plano de saude.   						 " }
aHelpE:= {	"Informe el periodo inicial de la vigen- ",;
			"cia del plan de salud.                  " }
aHelpI:= {	"Enter the Initial period of validaty of ",;
			"the health plan.                        " }
PutSX1Help("P"+"RHK_PERINI",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o periodo final da vigencia do  ",;
			"plano de saude.   						 " }
aHelpE:= {	"Informe el periodo final de la vigencia ",;
			"del plan de salud.                  	 " }
aHelpI:= {	"Enter the final period of validaty of 	 ",;
			"the health plan.                        " }
PutSX1Help("P"+"RHK_PERFIM",aHelpP,aHelpI,aHelpE)

aAdd(aSX3Cpos, {'RHL', '01', 'RHL_FILIAL' , 'C', FWGETTAMFILIAL, 0, 'Filial', 'Sucursal', 'Branch', 'Filial do Sistema', 'Sucursal', 'Branch of the System', '@!', '', cFilUsado, '', '', 1, cReservado, '', '', 'S', 'N', '', '', '', '', '', '', '', '', '', '', '033', '', ''	, '' })
aAdd(aSX3Cpos, {'RHL', '02', 'RHL_MAT'    , 'C', 6				, 0, 'Mat. Titular',	'Mat. Titular', 'Mat. Titular', 'Matricula Titular', 'Matricula Titular', 'Matricula Titular', '999999', '', cFilUsado, 'SRA->RA_MAT', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHL', '03', 'RHL_TPFORN' , 'C', 1				, 0, 'Tipo Fornec.', 'Tipo Fornec.', 'Tipo Fornec.', 'Tipo do Fornecedor', 'Tipo del Fornecedor', 'Tipo do Fornecedor', '@!', '', cFilUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '1=Ass. Medica;2=Ass. Odontologica', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHL', '04', 'RHL_CODFOR' , 'C', 3				, 0, 'Cod. Fornec.', 'Cod. Fornec.', 'Cod. Fornec.', 'Codigo do Fornecedor', 'Codigo do Fornecedor', 'Codigo do Fornecedor', '@!', '', cFilUsado, '', 'S008', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHL', '05', 'RHL_CODIGO' , 'C', 2				, 0, 'Sequencia', 'Sequencia', 'Sequencia', 'Sequencia', 'Sequencia', 'Sequencia', '', 'Naovazio() .and. fVldSRB()', cUsado, '', 'SRB', 0, cReservado, '', 	'', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHL', '06', 'RHL_NOME'   , 'C', 30				, 0, 'Nome', 'Nome', 'Nome', 'Nome', 'Nome', 'Nome', '@!', '', cUsado, 'fInitSRB( RHL->RHL_CODIGO )', '', 0, cReservado, '', '', 'S', 'N', 'V', 'V', '', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHL', '07', 'RHL_TPPLAN' , 'C', 1				, 0, 'Tipo Plano', 'Tipo Plano', 'Tipo Plano', 'Tipo do Plano', 'Tipo do Plano', 'Tipo do Plano', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '1=Faixa Salarial;2=Faixa Etaria;3=Valor Fixo;4=% S/ Salario', '1=Faixa Salarial;2=Faixa Etaria;3=Valor Fixo;4=% S/ Salario', '1=Faixa Salarial;2=Faixa Etaria;3=Valor Fixo;4=% S/ Salario', '', '', '', '', '', '', 	'', ''})
aAdd(aSX3Cpos, {'RHL', '08', 'RHL_PLANO'  , 'C', 2				, 0, 'Cod. Plano', 'Cod. Plano', 'Cod. Plano', 'Codigo do Plano', 'Codigo do Plano', 'Codigo do Plano', '@!', 'NAOVAZIO() .AND. FVLDPLANO()', cUsado, '', 'S008', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHL', '09', 'RHL_PERINI' , 'C', 6				, 0, 'Per. Inicial', 'Per. Inicial', 'Per. Inicial', 'Periodo Inicial', 'Periodo Inicial', 'Periodo Inicial', '@R 99/9999', 'NAOVAZIO() .AND. fVldMesAno( M->RHL_PERINI, 1)', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHL', '10', 'RHL_PERFIM' , 'C', 6				, 0, 'Per. Final', 'Per. Final', 'Per. Final', 'Periodo Final', 'Periodo Final', 'Periodo Final', '@R 99/9999', 'VAZIO() .OR. fVldMesAno( M->RHL_PERFIM, 1)', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '', '', '' })

aHelpP:= {	"Informe a Filial do Dependente.  	" }
aHelpE:= {	"Informe la Sucursal del Dependiente."}
aHelpI:= {	"Enter the Relative Branch. 		" }
PutSX1Help("P"+"RHL_FILIAL",aHelpP,aHelpI,aHelpE)
                                                 
aHelpP:= {	"Informe a Matricula do Funcionário que ",;
			"o dependente esta vinculado.        	" }
aHelpE:= {	"Informe la Matricula del Empleado que  ",;
			"el dependiente esta vinculado.      	" }
aHelpI:= {	"Enter the Employee Registration is lin-",;
			"ked to the relative.                	" }
PutSX1Help("P"+"RHL_MAT",aHelpP,aHelpI,aHelpE)   

aHelpP:= {	"Informe o Tipo do Plano de Saúde:       ",;
			"1-Medico ou 2-Odontologico.			 " }
aHelpE:= {	"Informe el Tipo del Plan de Salud:      ",;
			"1-Medico o 2-Odontologico.    			 " }
aHelpI:= {	"Enter the Type of health plan: 		 ",;
			"1-Medical plan o 2-Dental Plan.         " }
PutSX1Help("P"+"RHL_TPFORN",aHelpP,aHelpI,aHelpE)   

aHelpP:= {	"Informe o Código do Fornecedor do Plano ",;
			"de Saúde.                               " }
aHelpE:= {	"Informe el Codigo del Provedor del Plan ",;
			"de Salud.                               " }
aHelpI:= {	"Enter the provider code of the health   ",;
			"plan.                                   " }
PutSX1Help("P"+"RHL_CODFOR",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Selecione a sequencia do dependente para",;
			"o plano de saude.						 " }
aHelpE:= {	"Seleccione la secuencia del dependiente ",;
			"para el Plan de Salud.                  " }
aHelpI:= {	"Select the sequence of relative for the ",;
			"health plan.                            " }
PutSX1Help("P"+"RHL_CODIGO",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Demonstra o nome do Dependente cadas-   ",;
			"trado na tabela de Dependentes (SRB).   " }
aHelpE:= {	"Trae el nombre del Dependiente capturado",;
			"en la tabla de Dependientes.            " }
aHelpI:= {	"Demonstrates the name registered in the ",;
			"relatives table (SRB).                  " }
PutSX1Help("P"+"RHL_NOME",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Tipo de Cálculo do Plano de   ",;
			"Saude. 								 " }
aHelpE:= {	"Informe el Tipo del Calculo del Plan de ",;
			"Salud.                                  " }
aHelpI:= {	"Enter the type of calculation health    ",;
			"care plan.                              " }
PutSX1Help("P"+"RHL_TPPLAN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Código do Tipo do Plano de    ",;
			"Saúde a calcular. 					  	 " }
aHelpE:= {	"Informe el Codigo del Tipo del Plan de  ",;
			"Salud a calcular.				         " }
aHelpI:= {	"Enter the Code on the type of health    ",;
			"insurance to calculate.				 " }
PutSX1Help("P"+"RHL_PLANO",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o periodo inicial da vigencia do",;
			"plano de saude.   						 " }
aHelpE:= {	"Informe el periodo inicial de la vigen- ",;
			"cia del plan de salud.                  " }
aHelpI:= {	"Enter the Initial period of validaty of ",;
			"the health plan.                        " }
PutSX1Help("P"+"RHL_PERINI",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o periodo final da vigencia do  ",;
			"plano de saude. Este campo em branco	 ",;
			"informará que o plano não possui prazo  ",;
			"de vencimento.   						 " }
aHelpE:= {	"Informe el periodo final de la vigencia ",;
			"del plan de salud. Ese campo en blanco	 ",;
			"informará que el plan no posee plazo  	 ",;
			"de vencimiento.   						 " }
aHelpI:= {	"Enter the final period of validaty of 	 ",;
			"the health plan. This field in blank    ",;
			"inform that plan don't have a date to 	 ",;
			"finish									 " }
PutSX1Help("P"+"RHL_PERFIM",aHelpP,aHelpI,aHelpE)

aAdd(aSX3Cpos, {'RHM', '01', 'RHM_FILIAL' , 'C', FWGETTAMFILIAL, 0, 'Filial', 'Sucursal', 'Branch', 'Filial do Sistema', 'Sucursal', 'Branch of the System', '@!', '', cFilUsado, '', '', 1, cReservado, '', '', 'S', 'N', '', '', '', '', '', '', '', '', '', '', '033', '', '',  '', ''  })
aAdd(aSX3Cpos, {'RHM', '02', 'RHM_MAT'    , 'C', 6				, 0, 'Mat. Titular', 'Mat. Titular', 'Mat. Titular',  'Matricula Titular', 'Matricula Titular', 'Matricula Titular', '999999', '', cFilUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHM', '03', 'RHM_TPFORN' , 'C', 1				, 0, 'Tipo Fornec.', 'Tipo Fornec.', 'Tipo Fornec.', 'Tipo do Fornecedor', 'Tipo del Fornecedor', 'Tipo do Fornecedor', '@!', '', cFilUsado, '"1"', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '1=Ass. Medica;2=Ass. Odontologica', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHM', '04', 'RHM_CODFOR' , 'C', 3				, 0, 'Cod. Fornec.', 'Cod. Fornec.', 'Cod. Fornec.', 'Codigo do Fornecedor', 'Codigo do Fornecedor', 'Codigo do Fornecedor', '@!', '', cFilUsado, '', 'S008', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '',  '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHM', '05', 'RHM_CODIGO' , 'C', 2				, 0, 'Sequencia', 'Sequencia', 'Sequencia', 'Sequencia', 'Sequencia', 'Sequencia', '', '', cUsado, '', '' , 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHM', '06', 'RHM_NOME'   , 'C', 30				, 0, 'Nome', 'Nome', 'Nome', 'Nome', 'Nome', 'Nome', '@!', '', cUsado , '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHM', '07', 'RHM_DTNASC' , 'D', 8				, 0, 'Dt Nasci', 'Dt Nasci', 'Dt Nasci', 'Data Nascimento', 'Data Nascimento', 'Data Nascimento', '', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHM', '08', 'RHM_CPF'    , 'C', 11				, 0, 'CPF Agregado', 'CPF Agregado', 'CPF Agregado', 'CPF Agregado', 'CPF Agregado', 'CPF Agregado', '@R 999.999.999-99', 'If(Empty(M->RHM_CPF),.T.,ChkCPF(M->RHM_CPF))', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHM', '09', 'RHM_TPPLAN' , 'C', 1				, 0, 'Tipo Plano', 'Tipo Plano', 'Tipo Plano', 'Tipo do Plano', 'Tipo do Plano', 'Tipo do Plano', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '1=Faixa Salarial;2=Faixa Etaria;3=Valor Fixo;4=% S/ Salario', '1=Faixa Salarial;2=Faixa Etaria;3=Valor Fixo;4=% S/ Salario', '1=Faixa Salarial;2=Faixa Etaria;3=Valor Fixo;4=% S/ Salario', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHM', '10', 'RHM_PLANO'  , 'C', 2				, 0, 'Cod. Plano', 'Cod. Plano', 'Cod. Plano', 'Codigo do Plano', 'Codigo do Plano', 'Codigo do Plano', '@!', 'NAOVAZIO() .AND. FVLDPLANO()', cUsado, '', 'S008', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHM', '11', 'RHM_PERINI' , 'C', 6				, 0, 'Per. Inicial', 'Per. Inicial', 'Per. Inicial', 'Periodo Inicial', 'Periodo Inicial', 'Periodo Inicial', '@R 99/9999', 'NAOVAZIO() .AND. fVldMesAno( M->RHM_PERINI, 1)', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHM', '12', 'RHM_PERFIM' , 'C', 6				, 0, 'Per. Final', 'Per. Final', 'Per. Final', 'Periodo Final', 'Periodo Final', 'Periodo Final', '@R 99/9999', 'VAZIO() .OR. fVldMesAno( M->RHM_PERFIM, 1)', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '', '', '' })

aHelpP:= {	"Informe a Filial do Agregado.  	" }
aHelpE:= {	"Informe la Sucursal del Agregado.  " }
aHelpI:= {	"Enter the aggregate Branch. 		" }
PutSX1Help("P"+"RHM_FILIAL",aHelpP,aHelpI,aHelpE)
                                                 
aHelpP:= {	"Informe a Matricula do Funcionário que ",;
			"o agregado esta vinculado.        		" }
aHelpE:= {	"Informe la Matricula del Empleado que  ",;
			"el agregado esta vinculado.      		" }
aHelpI:= {	"Enter the Employee Registration is lin-",;
			"ked to the aggregate.                	" }
PutSX1Help("P"+"RHM_MAT",aHelpP,aHelpI,aHelpE)   

aHelpP:= {	"Informe o Tipo do Plano de Saúde:       ",;
			"1-Medico ou 2-Odontologico.			 " }
aHelpE:= {	"Informe el Tipo del Plan de Salud:      ",;
			"1-Medico o 2-Odontologico.    			 " }
aHelpI:= {	"Enter the Type of health plan: 		 ",;
			"1-Medical plan o 2-Dental Plan.         " }
PutSX1Help("P"+"RHM_TPFORN",aHelpP,aHelpI,aHelpE)   

aHelpP:= {	"Informe o Código do Fornecedor do Plano ",;
			"de Saúde.                               " }
aHelpE:= {	"Informe el Codigo del Provedor del Plan ",;
			"de Salud.                               " }
aHelpI:= {	"Enter the provider code of the health   ",;
			"plan.                                   " }
PutSX1Help("P"+"RHM_CODFOR",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Sequencia/Codigo do agregado para o 	 ",;
			"plano de saude.						 " }
aHelpE:= {	"Secuencia/Codigo del agregado para el   ",;
			"Plan de Salud.                  " }
aHelpI:= {	"Sequence/Code of aggregates for the     ",;
			"health plan.                            " }
PutSX1Help("P"+"RHM_CODIGO",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o nome do agregado. 			 " }
aHelpE:= {	"Informe el nombre del agregado.		 " }
aHelpI:= {	"Enter the name of the aggregates. 	     " }
PutSX1Help("P"+"RHM_NOME",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o número do CPF do Agregado.    ",;
			"Para a vinculação ao plano de saúde 	 ",;
			"acima de 18 anos é obrigatório o 		 ",;
			"preenchimento desta informação. 		 " }
aHelpE:= {	"Informe el numero del documento del 	 ",;
			"agregado. Para la vinculación al plan de",;
			"salud para personas que tengan mas de 18",;
			" años es obligatorio llenar ese campo.  " }
aHelpI:= {	"Enter with Documentation Number.  	     ",;
			"For the connection to the health plan	 ",;
			"over 18 years old is obligated fill this",;
			"information. 							 " }
PutSX1Help("P"+"RHM_CPF",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe a Data de Nascimento do Agregado." }
aHelpE:= {	"Informe la Fecha de Nascimiento del Agre-",;
			"gado.         			                  " }
aHelpI:= {	"Enter the Aggregate's date of birth. 	  " }
PutSX1Help("P"+"RHM_DTNASC",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Tipo do Plano de Saúde que    ",;
			"será utilizado pelo agregado. 			 " }
aHelpE:= {	"Informe el Tipo del Calculo del Plan que",;
			" sera utilizado por el agregado. 	     " }
aHelpI:= {	"Enter the type of health plan that are  ",;
			"used for aggregate.   	 				 " }
PutSX1Help("P"+"RHM_TPPLAN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Código do Plano de Saúde do   ",;
			"agregado.         					  	 " }
aHelpE:= {	"Informe el Codigo del Plan de salud del ",;
			"agregado.        				         " }
aHelpI:= {	"Enter the Code of the type of health    ",;
			"plan of aggregate.				 		 " }
PutSX1Help("P"+"RHM_PLANO",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o periodo inicial da vigencia do",;
			"plano de saude.   						 " }
aHelpE:= {	"Informe el periodo inicial de la vigen- ",;
			"cia del plan de salud.                  " }
aHelpI:= {	"Enter the Initial period of validaty of ",;
			"the health plan.                        " }
PutSX1Help("P"+"RHM_PERINI",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o periodo final da vigencia do  ",;
			"plano de saude. Este campo em branco	 ",;
			"informará que o plano não possui prazo  ",;
			"de vencimento.   						 " }
aHelpE:= {	"Informe el periodo final de la vigencia ",;
			"del plan de salud. Ese campo en blanco	 ",;
			"informará que el plan no posee plazo  	 ",;
			"de vencimiento.   						 " }
aHelpI:= {	"Enter the final period of validaty of 	 ",;
			"the health plan. This field in blank    ",;
			"inform that plan don't have a date to 	 ",;
			"finish									 " }
PutSX1Help("P"+"RHM_PERFIM",aHelpP,aHelpI,aHelpE)

aAdd(aSX3Cpos, {'RHN', '01', 'RHN_FILIAL' , 'C', FWGETTAMFILIAL, 0, 'Filial', 'Sucursal', 'Branch', 'Filial do Sistema', 'Sucursal', 'Branch of the System', '@!', '', cFilUsado, 'SRA->RA_FILIAL', '', 1, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '033', '', '', '', '' })
aAdd(aSX3Cpos, {'RHN', '02', 'RHN_MAT'    , 'C', 6				, 0, 'Matricula', 'Matricula', 'Matricula', 'Matricula do Funcionario', 'Matricula do Funcionario', 'Matricula do Funcionario', '@!', '', cUsado, 'SRA->RA_MAT', 'SRA', 0, cReservado, '', '', 'S', 'S', 'A', 'R', '€', 'ExistCpo( "SRA" )', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHN', '03', 'RHN_DATA'   , 'D', 8				, 0, 'Data Movimen', 'Data Movimen', 'Data Movimen', 'Data do Movimento', 'Data do Movimento', 'Data do Movimento', '', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'S', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHN', '04', 'RHN_OPERAC' , 'C', 1				, 0, 'Operacao', 'Operacao', 'Operacao', 'Operacao', 'Operacao', 'Operacao', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'S', 'A', 'R', '€', '', '1=Alteracao;2=Exclusao', '1=Alteracao;2=Exclusao', '1=Alteracao;2=Exclusao', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHN', '05', 'RHN_ORIGEM' , 'C', 1				, 0, 'Orig. Inform', 'Orig. Inform', 'Orig. Inform', 'Origem da Informacao', 'Origem da Informacao', 'Origem da Informacao', '@!', "Pertence('123') .and. GPA002_ORIG()", cUsado, '', '', 0, cReservado, '', '', 'S', 'S', 'A', 'R', '€', '', '1=Titular;2=Dependente;3=Agregado', '1=Titular;2=Dependente;3=Agregado', '1=Titular;2=Dependente;3=Agregado', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHN', '06', 'RHN_TPALT'  , 'C', 2				, 0, 'Tipos Alter.', 'Tipos Alter.', 'Tipos Alter.', 'Tipo de Alteracao', 'Tipo de Alteracao', 'Tipo de Alteracao', '99', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'S', 'A', 'R', '', '', '01=Fornecedor;02=Tipo do Plano;03=Plano;04=Vigencia;05=Outros', '01=Fornecedor;02=Tipo do Plano;03=Plano;04=Vigencia;05=Outros', '01=Fornecedor;02=Tipo do Plano;03=Plano;04=Vigencia;05=Outros', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHN', '07', 'RHN_CODIGO' , 'C', 2				, 0, 'Cod. Dep/Agr', 'Cod. Dep/Agr', 'Cod. Dep/Agr', 'Cod. Dependente/Agregado', 'Cod. Dependente/Agregado', 'Cod. Dependente/Agregado', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'S', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHN', '08', 'RHN_NOME'   , 'C', 30				, 0, 'Nome', 'Nome', 'Nome', 'Nome', 'Nome', 'Nome', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'S', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHN', '09', 'RHN_TPFORN' , 'C', 1				, 0, 'Tipo Fornec.', 'Tipo Fornec.', 'Tipo Fornec.', 'Tipo do Fornecedor', 'Tipo do Fornecedor', 'Tipo do Fornecedor', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'S', 'A', 'R', '€', '', '1=Ass.Medica;2=Ass. Odontologica', '', '', '', '', '', '', '', '', '', ''})
aAdd(aSX3Cpos, {'RHN', '10', 'RHN_CODFOR' , 'C', 3				, 0, 'Cod. Fornec.', 'Cod. Fornec.', 'Cod. Fornec.', 'Codigo Fornecedor', 'Codigo Fornecedor', 'Codigo Fornecedor', '@!', 'NAOVAZIO() .AND. FORNVLD()', cUsado, '', 'S008', 0, cReservado, '', '', 'S', 'S', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHN', '11', 'RHN_TPPLAN' , 'C', 1				, 0, 'Tipo Plano', 'Tipo Plano', 'Tipo Plano', 'Tipo Plano', 'Tipo Plano', 'Tipo Plano', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'S', 'A', 'R', '€', '', '1=Faixa Salarial;2=Faixa Etaria;3=Valor Fixo;4=% Sobre Salario', '1=Faixa Salarial;2=Faixa Etaria;3=Valor Fixo;4=% Sobre Salario', '1=Faixa Salarial;2=Faixa Etaria;3=Valor Fixo;4=% Sobre Salario', '', '', '', '', '', '', '', ''})
aAdd(aSX3Cpos, {'RHN', '12', 'RHN_PLANO'  , 'C', 2				, 0, 'Cod. Plano', 'Cod. Plano', 'Cod. Plano', 'Cod. Plano', 'Cod. Plano', 'Cod. Plano', '@!', 'NAOVAZIO() .AND. FVLDPLANO()', cUsado, '', 'S008', 0, cReservado, '', '', 'S', 'S', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '', '', ''})
aAdd(aSX3Cpos, {'RHN', '13', 'RHN_PD'     , 'C', 3				, 0, 'Verb Titular', 'Verb Titular', 'Verb Titular', 'Verba Titular', 'Verba Titular', 'Verba Titular', '@!', 'ExistCpo("SRV")', cUsado, '', 'SRV', 0, cReservado, '', '', 'S', 'S', 'A', 'R', '', 'Vazio() .Or. ExistCpo("SRV")', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHN', '14', 'RHN_PDDAGR' , 'C', 3				, 0, 'Verb Dep/Agr', 'Verb Dep/Agr', 'Verb Dep/Agr', 'Verba Depende/agregado', 'Verba Depende/agregado', 'Verba Depende/agregado', '@!', 'ExistCpo("SRV")', cUsado, '', 'SRV', 0, cReservado, '', '', 'S', 'S', 'A', 'R', '', 'Vazio() .Or. ExistCpo("SRV")', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHN', '15', 'RHN_PERINI' , 'C', 6				, 0, 'Per. Inicial', 'Per. Inicial', 'Per. Inicial', 'Periodo Inicial', 'Periodo Inicial', 'Periodo Inicial', '@R 99/9999', 'NAOVAZIO() .AND. fVldMesAno( M->RHN_PERINI, 1)', cUsado, '', '', 0, cReservado, '', '', 'S', 'S', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHN', '16', 'RHN_PERFIM' , 'C', 6				, 0, 'Per. Final', 'Per. Final', 'Per. Final', 'Periodo Final', 'Periodo Final', 'Periodo Final', '@R 99/9999', 'VAZIO() .OR. fVldMesAno( M->RHN_PERFIM, 1)', cUsado, '', '', 0, cReservado, '', '', 'S', 'S', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '', '', '' })

aHelpP:= {	"Informe a Filial do Funcionario.	" }
aHelpE:= {	"Informe la Sucursal del Empleado.  " }
aHelpI:= {	"Enter the Employee Branch. 		" }
PutSX1Help("P"+"RHN_FILIAL",aHelpP,aHelpI,aHelpE)
                                                 
aHelpP:= {	"Informe a Matricula do Funcionário.	" }
aHelpE:= {	"Informe la Matricula del Empleado. 	" }
aHelpI:= {	"Enter the Employee Registration.	 	" }
PutSX1Help("P"+"RHN_MAT",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe a data da Alteracao dos Planos ",;
		    "de Saude Ativos. Os registros gerados  ",;
		    "pela rotina de manutencao de planos 	",;
		    "ativos serao gravados com a data       ",;
		    "referente ao DataBase do Sistema.		" }
aHelpE:= {	"Informe la fecha de modificacion de los",;
		    "planos de saludes activos. Los registros",;
		    "generados por la rutina de mantenimiento",;
		    "de planes activos seran grabados con la ",;
		    "fecha referente al Database del Sistema." }
aHelpI:= {	"Enter with the change date of the health",;
		    "plan assets. The records generated by   ",;
		    "routine maintenance active plans will be",;
		    " engraved with the date for the Database",;
		    "system.                               	 " }
PutSX1Help("P"+"RHN_DATA",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o tipo de operacao realizado no",;
			"plano de saude: 1-Alteracao ou 		",;
			"2-Exclusao.							" }
aHelpE:= {	"Informe el tipo de operacion ejecutado ",;
			"en el plan de salud: 1-Modificacion o  ",;
			"2-Borrar.  							" }
aHelpI:= {	"Enter the Type of operation realized in",;
			"a health plan: 1-Change or 2-Delete.   " }
PutSX1Help("P"+"RHN_OPERAC",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Campo de controle de origem da  		",;
			"informacao: 1-Titular, 2-Dependentes e ",;
			"3-Agregados. 							" }
aHelpE:= {	"Campo de control de origen de la       ",;
			"informacion: 1-Titular, 2-Dependientes ",;
			"y 3-Agregados.							" }
aHelpI:= {	"Field of source control information:   ",;
			"1-Holder, 2-Relatives and 3-Aggregate. " }
PutSX1Help("P"+"RHN_ORIGEM",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Campo de controle do tipo de alteracao ",;
			"efetuada. Esta informacao sera impres- ",;
			"cindivel para a geracao da DIRF. 		" }
aHelpE:= {	"Campo de control del tipo modificacion ",;
			"realizado. Esa informacion sera indis- ",;
			"pensable para la generacion de la DIRF." }
aHelpI:= {	"Field of type control of change made.  ",;
			"This information will be essential for ",;
			"the generation of DIRF.                " }
PutSX1Help("P"+"RHN_TPALT",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe a Sequencia/Codigo do dependente/",;
			"agregado do plano de saude. 			  " }
aHelpE:= {	"Informe la Secuencia/Codigo del depen-	  ",;
			"diente/agregado del Plan de Salud.       " }
aHelpI:= {	"Enter the sequence of the relatives/	  ",;
			"aggregate health plan. 				  " }
PutSX1Help("P"+"RHN_CODIGO",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Campo para controle das alteracoes 	 ",;
			"do nome do agregado. 			 		 " }
aHelpE:= {	"Campo para control de las modificaciones",;
			"del nombre del agregado. 			 	 " }
aHelpI:= {	"Field control of the name of the aggre- ",;
			"gate.                    			 	 " }
PutSX1Help("P"+"RHN_NOME",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Selecione o Tipo do Plano de Saúde:     ",;
			"1-Assistência Médica ou 2-Assistência   ",;
			"Odontológica.							 " }
aHelpE:= {	"Seleccione el tipo del Plan de Salud:   ",;
			"1-Asistencia Medica o 2-Asistencia Odon-",;
			"tologica. 								 " }
aHelpI:= {	"Enter the Type of health plan: 		 ",;
			"1-Medical Assistent o 2-Dental Assistent." }
PutSX1Help("P"+"RHN_TPFORN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Código do Fornecedor do Plano ",;
			"de Saúde.                               " }
aHelpE:= {	"Informe el Codigo del Provedor del Plan ",;
			"de Salud.                               " }
aHelpI:= {	"Enter the provider code of the health   ",;
			"plan.                                   " }
PutSX1Help("P"+"RHN_CODFOR",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Tipo do Plano de Saúde que    ",;
			"que foi alterado. 				 		 " }
aHelpE:= {	"Informe el Tipo del Plan de Salud que   ",;
			"fue modificado.               			 " }
aHelpI:= {	"Enter the type of health plan that      ",;
			"has changed.                  			 " }
PutSX1Help("P"+"RHN_TPPLAN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Código do Tipo do Plano de    ",;
			"Saúde alterado 					  	 " }
aHelpE:= {	"Informe el Codigo del Tipo del Plan de  ",;
			"Salud que fue modificado.			     " }
aHelpI:= {	"Enter the Code on the type of health    ",;
			"Plan that has changed.  				 " }
PutSX1Help("P"+"RHN_PLANO",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o código da Verba para o cálculo",;
			"dos planos do Titular.                  " }
aHelpE:= {	"Informe el Codigo del Concepto para el  ",;
			"calculo de los planos del Titular.      " }
aHelpI:= {	"Enter the Allowance Code for the Calcu- ",;
			"lation of Titular						 " }
PutSX1Help("P"+"RHN_PD",aHelpP,aHelpI,aHelpE)
                    
aHelpP:= {	"Código da Verba alterado para o cálculo",;
			"dos planos dos agregados e dependentes. " }
aHelpE:= {	"Codigo del Concepto modificado para el  ",;
			"calculo de los planos de los agregados y",;
			"dependientes.                           " }
aHelpI:= {	"Change Allowance Code for the Calculation",;
			"of agregates and relative plans. " }
PutSX1Help("P"+"RHN_PDDAGR",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o periodo inicial da vigencia do",;
			"plano de saude.   						 " }
aHelpE:= {	"Informe el periodo inicial de la vigen- ",;
			"cia del plan de salud.                  " }
aHelpI:= {	"Enter the Initial period of validaty of ",;
			"the health plan.                        " }
PutSX1Help("P"+"RHN_PERINI",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o periodo final da vigencia do  ",;
			"plano de saude.   						 " }
aHelpE:= {	"Informe el periodo final de la vigencia ",;
			"del plan de salud.                  	 " }
aHelpI:= {	"Enter the final period of validaty of 	 ",;
			"the health plan.                        " }
PutSX1Help("P"+"RHN_PERFIM",aHelpP,aHelpI,aHelpE)

aAdd(aSX3Cpos, {'RHO', '01', 'RHO_FILIAL' , 'C', FWGETTAMFILIAL, 0, 'Filial', 'Sucursal', 'Branch', 'Filial do Sistema', 'Sucursal', 'Branch of the System', '@!', '', cFilUsado, 'SRA->RA_FILIAL', '', 1, cReservado, '', '', 'S', 'N', '', '', '', '', '', 	'', '', '', '', '', '033', '', '', '', '' })
aAdd(aSX3Cpos, {'RHO', '02', 'RHO_MAT'    , 'C', 6				, 0, 'Matricula', 'Matricula', 'Matricula', 'Matricula do funcionario', 'Matricula do funcionario', 'Matricula do funcionario', '@!', '', cFilUsado, '', 'SRA', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHO', '03', 'RHO_DTOCOR' , 'D', 8				, 0, 'Data Ocorren', 'Data Ocorren', 'Data Ocorren', 'Data da Ocorrencia', 'Data da Ocorrencia', 'Data da Ocorrencia', '', '', cUsado, 'dDataBase', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHO', '04', 'RHO_ORIGEM' , 'C', 1				, 0, 'Origem', 'Origem', 'Origem', 'Origem do lancamento', 'Origem do lancamento', 'Origem do lancamento', '@!', 'Pertence("123") .And. GPA003_ORIG()', cUsado, '"1"', '', 0, cReservado, '', '', 'S', 'N','A', 'R', '€', '', '1=Titular;2=Dependente;3=Agregado', '1=Titular;2=Dependente;3=Agregado', '1=Titular;2=Dependente;3=Agregado', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHO', '05', 'RHO_TPFORN' , 'C', 1				, 0, 'Tipo', 'Tipo', 'Tipo', 'Tipo', 'Tipo', 'Tipo', '@!', 'Pertence("12")', cUsado, '"1"', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '1=Ass. Medica;2=Ass. Odontologica', '1=Ass. Medica;2=Ass. Odontologica', '1=Ass. Medica;2=Ass. Odontologica', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHO', '06', 'RHO_CODFOR' , 'C', 3				, 0, 'Cod. Fornec.', 'Cod. Fornec.', 'Cod. Fornec.', 'Codigo do Fornecedor', 'Codigo do Fornecedor', 'Codigo do Fornecedor', '999', 'NAOVAZIO() .AND. FORNVLD()', cUsado, '', 'S008', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHO', '07', 'RHO_CODIGO' , 'C', 2				, 0, 'Sequencia', 'Sequencia', 'Sequencia', 'Sequencia Depen/Agregado', 'Sequencia Depen/Agregado', 'Sequencia Depen/Agregado', '99', 'GPA003_COD()', cUsado, '', 'RHODAG', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHO', '08', 'RHO_NOME'   , 'C', 30				, 0, 'Nome', 'Nome', 'Nome', 'Nome', 'Nome', 'Nome', '@!', '', cUsado, 'InitNome_A003()', '', 0, cReservado, '', '', 'S', 'N', 'V', 'V', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHO', '09', 'RHO_TPLAN'  , 'C', 1				, 0, 'Tipo Lancam.', 'Tipo Lancam.', 'Tipo Lancam.', 'Tipo de Lancamento', 'Tipo de Lancamento', 'Tipo de Lancamento', '@!', 'Pertence("12")', cUsado, '"1"', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '1=Co-participacao;2=Reembolso', '1=Co-participacao;2=Reembolso', '1=Co-participacao;2=Reembolso', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHO', '10', 'RHO_PD'     , 'C', 3				, 0, 'Verba Calcul', 'Verba Calcul', 'Verba Calcul', 'Verba de Calculo', 'Verba de Calculo', 'Verba de Calculo', '@!', 'NAOVAZIO() .AND. GPA003_PD()', cUsado, '', 'SRV', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHO', '11', 'RHO_DESCPD' , 'C', 20				, 0, 'Descricao', 'Descricao', 'Descricao', 'Descricao da Verba', 'Descricao da Verba', 'Descricao da Verba', '@!', '', cUsado, 'InitPD_A003()', '', 0, cReservado, '', '', 'S', 'N', 'V', 'V', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHO', '12', 'RHO_VLRFUN' , 'N', 12				, 2, 'Vlr Funcion.', 'Vlr Funcion.', 'Vlr Funcion.', 'Valor do Funcionario', 'Valor do Funcionario', 'Valor do Funcionario', '@R 999,999,999.99', 'POSITIVO()', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHO', '13', 'RHO_VLREMP' , 'N', 12				, 2, 'Vlr Empresa', 'Vlr Empresa', 'Vlr Empresa', 'Valor Empresa', 'Valor Empresa', 'Valor Empresa', '@R 999,999,999.99', 'POSITIVO()', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHO', '15', 'RHO_COMPPG' , 'C', 6				, 0, 'Compet Pagto', 'Compet Pagto', 'Compet Pagto', 'Compet. Pagto (AAAA/MM)', 'Compet. Pagto (AAAA/MM)', 'Compet. Pagto (AAAA/MM)', '@R 9999/99', 'NAOVAZIO() .AND. fVldMesAno( M->RHO_COMPPG, 2) .AND. A003_COMP()', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHO', '16', 'RHO_OBSERV' , 'C', 120			, 0,'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' })

aHelpP:= {	"Informe a Filial do Funcionario.	" }
aHelpE:= {	"Informe la Sucursal del Empleado.  " }
aHelpI:= {	"Enter the Employee Branch. 		" }
PutSX1Help("P"+"RHO_FILIAL",aHelpP,aHelpI,aHelpE)
                                                 
aHelpP:= {	"Informe a Matricula do Funcionário.	" }
aHelpE:= {	"Informe la Matricula del Empleado. 	" }
aHelpI:= {	"Enter the Employee Registration.	 	" }
PutSX1Help("P"+"RHO_MAT",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe a data da utilizacao do Plano  ",;
		    "de Saude. 							    " }
aHelpE:= {	"Informe la fecha en fue utilizado el   ",;
		    "plan de salud. 						" }
aHelpI:= {	"Enter with the used date of the health ",;
		    "plan.									" }
PutSX1Help("P"+"RHO_DTOCOR",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Campo de controle de origem da  		",;
			"informacao: 1-Titular, 2-Dependentes e ",;
			"3-Agregados. 							" }
aHelpE:= {	"Campo de control de origen de la       ",;
			"informacion: 1-Titular, 2-Dependientes ",;
			"y 3-Agregados.							" }
aHelpI:= {	"Field of source control information:   ",;
			"1-Holder, 2-Relatives and 3-Aggregate. " }
PutSX1Help("P"+"RHO_ORIGEM",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Tipo do Plano de Saúde:       ",;
			"1-Medico ou 2-Odontologico.			 " }
aHelpE:= {	"Informe el Tipo del Plan de Salud:      ",;
			"1-Medico o 2-Odontologico.    			 " }
aHelpI:= {	"Enter the Type of health plan: 		 ",;
			"1-Medical plan o 2-Dental Plan.         " }
PutSX1Help("P"+"RHO_TPFORN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Código do Fornecedor do Plano ",;
			"de Saúde.                               " }
aHelpE:= {	"Informe el Codigo del Provedor del Plan ",;
			"de Salud.                               " }
aHelpI:= {	"Enter the provider code of the health   ",;
			"plan.                                   " }
PutSX1Help("P"+"RHO_CODFOR",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe a Sequencia/Codigo do dependente/",;
			"agregado do plano de saude. 			  " }
aHelpE:= {	"Informe la Secuencia/Codigo del depen-	  ",;
			"diente/agregado del Plan de Salud.       " }
aHelpI:= {	"Enter the sequence of the relatives/	  ",;
			"aggregate health plan. 				  " }
PutSX1Help("P"+"RHO_CODIGO",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Demonstra o Nome do Dependente/Agregado." }
aHelpE:= {	"Trae el nombre del Dependiente/Agregado." }
aHelpI:= {	"View the name of the Relative/Aggregate." }
PutSX1Help("P"+"RHO_NOME",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Tipo de Lancamento: 1-Co-Parti-",;
			"cipação ou 2-Reembolso.     			  " }
aHelpE:= {	"Informe el Tipo de Asiento: 1-Co-Partici-",;
			"pacion o 2-reembolso.                    " }
aHelpI:= {	"Enter the Type release: 1-Co-participation",;
			"2-repayment. 			    			  " }
PutSX1Help("P"+"RHO_TPLAN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Codigo da Verba a realizar o   ",;
			"pagamento/desconto no calculo da folha.  " }
aHelpE:= {	"Informe el Codigo del Concepto que desea ",;
			"realizar el pago/descuento en el calculo ",;
			"de la nomina. 			    			  " }
aHelpI:= {	"Enter the Code of Allowance to make the  ",;
			"payment/discount in the calculation of   ",;
			"payroll.      			    			  " }
PutSX1Help("P"+"RHO_PD",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Demonstra a descrição da verba.          " }
aHelpE:= {	"Trae la descripcion del concepto.        " }
aHelpI:= {	"View the Alloe of Allowance descripcion. " }
PutSX1Help("P"+"RHO_DESCPD",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Valor referente ao pagamento   ",;
			"correspondente à parte do funcionário.   " }
aHelpE:= {	"Informe el Valor referente al pago 	  ",;
			"correspondiente a la parte del empleado. " }
aHelpI:= {	"Enter the value for the payment correspon-",;
			"ding to part of the employee.            " }
PutSX1Help("P"+"RHO_VLRFUN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Valor referente ao pagamento   ",;
			"parte empresa.                           " }
aHelpE:= {	"Informe el Valor referente al pago de la ",;
			"parte de la empresa.					  " }
aHelpI:= {	"Enter the value for the company part pay-",;
			"ment.                                    " }
PutSX1Help("P"+"RHO_VLREMP",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe a competência (AAAA/MM) em que   ",;
			"deverá ser efetuado o pagamento/desconto ",;
			"da co-participação ou reembolso. 		  " }
aHelpE:= {	"Informe el mes/año en que desea realizar ",;
			"el pago/descuento de la co-participacion ",;
			"o reembolso. 							  " }
aHelpI:= {	"Enter the competence in which the payment",;
			"shall be made or discount of co-partici- ",;
			"pation or repayment. 					  " }
PutSX1Help("P"+"RHO_COMPPG",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Campo disponível para inclusão de obser- ",;
			"vações sobre o lançamento.               " }
aHelpE:= {	"Campo disponible para dar de alta obser- ",;
			"vaciones sobre el asiento.               " }
aHelpI:= {	"Fields observations avaliable for inclu- ",;
			"sion on the release.                     " }
PutSX1Help("P"+"RHO_OBSERV",aHelpP,aHelpI,aHelpE)

aAdd(aSX3Cpos, {'RHP', '01', 'RHP_FILIAL' , 'C', FWGETTAMFILIAL	, 0, 'Filial', 'Sucursal', 'Branch', 'Filial do Sistema', 'Sucursal', 'Branch of the System', '@!', '', cFilUsado, 'SRA->RA_FILIAL', '', 1, cReservado, '', '', 'S', 'N', '', '', '', '', '', 	'', '', '', '', '', '033', '', '', '', '' })
aAdd(aSX3Cpos, {'RHP', '02', 'RHP_MAT'    , 'C', 6				, 0, 'Matricula', 'Matricula', 'Matricula', 'Matricula do funcionario', 'Matricula do funcionario', 'Matricula do funcionario', '@!', '', cFilUsado, '', 'SRA', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHP', '03', 'RHP_DTOCOR' , 'D', 8				, 0, 'Data Ocorren', 'Data Ocorren', 'Data Ocorren', 'Data da Ocorrencia', 'Data da Ocorrencia', 'Data da Ocorrencia', '', '', cUsado, 'dDataBase', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHP', '04', 'RHP_ORIGEM' , 'C', 1				, 0, 'Origem', 'Origem', 'Origem', 'Origem do lancamento', 'Origem do lancamento', 'Origem do lancamento', '@!', 'Pertence("123") .And. GPA003_ORIG()', cUsado, '"1"', '', 0, cReservado, '', '', 'S', 'N','A', 'R', '€', '', '1=Titular;2=Dependente;3=Agregado', '1=Titular;2=Dependente;3=Agregado', '1=Titular;2=Dependente;3=Agregado', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHP', '05', 'RHP_TPFORN' , 'C', 1				, 0, 'Tipo', 'Tipo', 'Tipo', 'Tipo', 'Tipo', 'Tipo', '@!', 'Pertence("12")', cUsado, '"1"', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '1=Ass. Medica;2=Ass. Odontologica', '1=Ass. Medica;2=Ass. Odontologica', '1=Ass. Medica;2=Ass. Odontologica', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHP', '06', 'RHP_CODFOR' , 'C', 3				, 0, 'Cod. Fornec.', 'Cod. Fornec.', 'Cod. Fornec.', 'Codigo do Fornecedor', 'Codigo do Fornecedor', 'Codigo do Fornecedor', '999', '', cUsado, '', 'S008', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHP', '07', 'RHP_CODIGO' , 'C', 2				, 0, 'Sequencia', 'Sequencia', 'Sequencia', 'Sequencia Depen/Agregado', 'Sequencia Depen/Agregado', 'Sequencia Depen/Agregado', '99', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHP', '08', 'RHP_NOME'   , 'C', 30				, 0, 'Nome', 'Nome', 'Nome', 'Nome', 'Nome', 'Nome', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'V', 'V', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHP', '09', 'RHP_TPLAN'  , 'C', 1				, 0, 'Tipo Lancam.', 'Tipo Lancam.', 'Tipo Lancam.', 'Tipo de Lancamento', 'Tipo de Lancamento', 'Tipo de Lancamento', '@!', 'Pertence("12")', cUsado, '"1"', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '1=Co-participacao;2=Reembolso', '1=Co-participacao;2=Reembolso', '1=Co-participacao;2=Reembolso', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHP', '10', 'RHP_PD'     , 'C', 3				, 0, 'Verba Calcul', 'Verba Calcul', 'Verba Calcul', 'Verba de Calculo', 'Verba de Calculo', 'Verba de Calculo', '@!', '', cUsado, '', 'SRV', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHP', '11', 'RHP_DESCPD' , 'C', 20				, 0, 'Descricao', 'Descricao', 'Descricao', 'Descricao da Verba', 'Descricao da Verba', 'Descricao da Verba', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'V', 'V', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHP', '12', 'RHP_VLRFUN' , 'N', 12				, 2, 'Vlr Funcion.', 'Vlr Funcion.', 'Vlr Funcion.', 'Valor do Funcionario', 'Valor do Funcionario', 'Valor do Funcionario', '@R 999,999,999.99', 'POSITIVO()', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHP', '13', 'RHP_VLREMP' , 'N', 12				, 2, 'Vlr Empresa', 'Vlr Empresa', 'Vlr Empresa', 'Valor Empresa', 'Valor Empresa', 'Valor Empresa', '@R 999,999,999.99', 'POSITIVO()', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHP', '15', 'RHP_COMPPG' , 'C', 6				, 0, 'Compet Pagto', 'Compet Pagto', 'Compet Pagto', 'Compet. Pagto (AAAA/MM)', 'Compet. Pagto (AAAA/MM)', 'Compet. Pagto (AAAA/MM)', '@R 9999/99', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHP', '16', 'RHP_OBSERV' , 'C', 120			, 0,'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' })

aHelpP:= {	"Informe a Filial do Funcionario.	" }
aHelpE:= {	"Informe la Sucursal del Empleado.  " }
aHelpI:= {	"Enter the Employee Branch. 		" }
PutSX1Help("P"+"RHP_FILIAL",aHelpP,aHelpI,aHelpE)
                                                 
aHelpP:= {	"Informe a Matricula do Funcionário.	" }
aHelpE:= {	"Informe la Matricula del Empleado. 	" }
aHelpI:= {	"Enter the Employee Registration.	 	" }
PutSX1Help("P"+"RHP_MAT",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe a data da utilizacao do Plano  ",;
		    "de Saude. 							    " }
aHelpE:= {	"Informe la fecha en fue utilizado el   ",;
		    "plan de salud. 						" }
aHelpI:= {	"Enter with the used date of the health ",;
		    "plan.									" }
PutSX1Help("P"+"RHP_DTOCOR",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Campo de controle de origem da  		",;
			"informacao: 1-Titular, 2-Dependentes e ",;
			"3-Agregados. 							" }
aHelpE:= {	"Campo de control de origen de la       ",;
			"informacion: 1-Titular, 2-Dependientes ",;
			"y 3-Agregados.							" }
aHelpI:= {	"Field of source control information:   ",;
			"1-Holder, 2-Relatives and 3-Aggregate. " }
PutSX1Help("P"+"RHP_ORIGEM",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Tipo do Plano de Saúde:       ",;
			"1-Medico ou 2-Odontologico.			 " }
aHelpE:= {	"Informe el Tipo del Plan de Salud:      ",;
			"1-Medico o 2-Odontologico.    			 " }
aHelpI:= {	"Enter the Type of health plan: 		 ",;
			"1-Medical plan o 2-Dental Plan.         " }
PutSX1Help("P"+"RHP_TPFORN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Código do Fornecedor do Plano ",;
			"de Saúde.                               " }
aHelpE:= {	"Informe el Codigo del Provedor del Plan ",;
			"de Salud.                               " }
aHelpI:= {	"Enter the provider code of the health   ",;
			"plan.                                   " }
PutSX1Help("P"+"RHP_CODFOR",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe a Sequencia/Codigo do dependente/",;
			"agregado do plano de saude. 			  " }
aHelpE:= {	"Informe la Secuencia/Codigo del depen-	  ",;
			"diente/agregado del Plan de Salud.       " }
aHelpI:= {	"Enter the sequence of the relatives/	  ",;
			"aggregate health plan. 				  " }
PutSX1Help("P"+"RHP_CODIGO",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Demonstra o Nome do Dependente/Agregado." }
aHelpE:= {	"Trae el nombre del Dependiente/Agregado." }
aHelpI:= {	"View the name of the Relative/Aggregate." }
PutSX1Help("P"+"RHP_NOME",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Tipo de Lancamento: 1-Co-Parti-",;
			"cipação ou 2-Reembolso.     			  " }
aHelpE:= {	"Informe el Tipo de Asiento: 1-Co-Partici-",;
			"pacion o 2-reembolso.                    " }
aHelpI:= {	"Enter the Type release: 1-Co-participation",;
			"2-repayment. 			    			  " }
PutSX1Help("P"+"RHP_TPLAN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Codigo da Verba a realizar o   ",;
			"pagamento/desconto no calculo da folha.  " }
aHelpE:= {	"Informe el Codigo del Concepto que desea ",;
			"realizar el pago/descuento en el calculo ",;
			"de la nomina. 			    			  " }
aHelpI:= {	"Enter the Code of Allowance to make the  ",;
			"payment/discount in the calculation of   ",;
			"payroll.      			    			  " }
PutSX1Help("P"+"RHP_PD",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Demonstra a descrição da verba.          " }
aHelpE:= {	"Trae la descripcion del concepto.        " }
aHelpI:= {	"View the Alloe of Allowance descripcion. " }
PutSX1Help("P"+"RHP_DESCPD",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Valor referente ao pagamento   ",;
			"correspondente à parte do funcionário.   " }
aHelpE:= {	"Informe el Valor referente al pago 	  ",;
			"correspondiente a la parte del empleado. " }
aHelpI:= {	"Enter the value for the payment correspon-",;
			"ding to part of the employee.            " }
PutSX1Help("P"+"RHP_VLRFUN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Valor referente ao pagamento   ",;
			"parte empresa.                           " }
aHelpE:= {	"Informe el Valor referente al pago de la ",;
			"parte de la empresa.					  " }
aHelpI:= {	"Enter the value for the company part pay-",;
			"ment.                                    " }
PutSX1Help("P"+"RHP_VLREMP",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe a competência (AAAA/MM) em que   ",;
			"deverá ser efetuado o pagamento/desconto ",;
			"da co-participação ou reembolso. 		  " }
aHelpE:= {	"Informe el mes/año en que desea realizar ",;
			"el pago/descuento de la co-participacion ",;
			"o reembolso. 							  " }
aHelpI:= {	"Enter the competence in which the payment",;
			"shall be made or discount of co-partici- ",;
			"pation or repayment. 					  " }
PutSX1Help("P"+"RHP_COMPPG",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Campo disponível para inclusão de obser- ",;
			"vações sobre o lançamento.               " }
aHelpE:= {	"Campo disponible para dar de alta obser- ",;
			"vaciones sobre el asiento.               " }
aHelpI:= {	"Fields observations avaliable for inclu- ",;
			"sion on the release.                     " }
PutSX1Help("P"+"RHP_OBSERV",aHelpP,aHelpI,aHelpE)

aAdd(aSX3Cpos, {'RHR', '01', 'RHR_FILIAL' , 'C', FWGETTAMFILIAL, 0, 'Filial', 'Sucursal', 'Branch', 'Filial do Sistema', 'Sucursal', 'Branch of the System', '@!', '', cFilUsado, 'SRA->RA_FILIAL', '', 1, cReservado, '', '', 'S', 'N', '', '', '', '', '', 	'', '', '', '', '', '033', '', '', '', '' })
aAdd(aSX3Cpos, {'RHR', '02', 'RHR_MAT'    , 'C', 6				, 0, 'Matricula', 'Matricula', 'Matricula', 'Matricula do funcionario', 'Matricula do funcionario', 'Matricula do funcionario', '@!', '', cFilUsado, '', 'SRA', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHR', '03', 'RHR_DATA'   , 'D', 8				, 0, 'Data Calculo', 'Data Calculo', 'Data Calculo', 'Data do Calculo', 'Data do Calculo', 'Data do Calculo', '', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHR', '04', 'RHR_ORIGEM' , 'C', 1				, 0, 'Origem Calcu', 'Origem Calcu', 'Origem Calcu', 'Origem do Calculo', 'Origem do Calculo', 'Origem do calculo', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '1=Titular;2=Dependente;3=Agregado', '1=Titular;2=Dependente;3=Agregado', '1=Titular;2=Dependente;3=Agregado', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHR', '05', 'RHR_CODIGO' , 'C', 2				, 0, 'Seq. Dep/Agr', 'Seq. Dep/Agr', 'Seq. Dep/Agr', 'Seq/Codigo Depend/Agregad', 'Seq/Codigo Depend/Agregad', 'Seq/Codigo Depend/Agregad', '@!', '', cUsado, '', 'RHODAG', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' } )
aAdd(aSX3Cpos, {'RHR', '06', 'RHR_TPLAN'  , 'C', 1				, 0, 'Tipo Lancam.', 'Tipo Lancam.', 'Tipo Lancam.', 'Tipo do Lancamento', 'Tipo do Lancamento', 'Tipo do Lancamento', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '1=Plano;2=Co-participacao;3=Reembolso', '1=Plano;2=Co-participacao;3=Reembolso', '1=Plano;2=Co-participacao;3=Reembolso', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHR', '07', 'RHR_TPFORN' , 'C', 1				, 0, 'Tipo', 'Tipo', 'Tipo', 'Tipo Fornecedor', 'Tipo Fornecedor', 'Tipo Fornecedor', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '1=Ass. Medica;2=Ass. Odontologica', '1=Ass. Medica;2=Ass. Odontologica', '1=Ass. Medica;2=Ass. Odontologica', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHR', '08', 'RHR_CODFOR' , 'C', 3				, 0, 'Cod. Fornec.', 'Cod. Fornec.', 'Cod. Fornec.', 'Codigo Fornecedor', 'Codigo Fornecedor', 'Codigo Fornecedor', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHR', '09', 'RHR_TPPLAN' , 'C', 1				, 0, 'Tipo Plano', 'Tipo Plano', 'Tipo Plano', 'Tipo do Plano', 'Tipo do Plano', 'Tipo do Plano', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '1=Faixa Salarial; 2=Faixa Etaria; 3=Valor Fixo; 4=% sobre Salario', '1=Faixa Salarial; 2=Faixa Etaria; 3=Valor Fixo; 4=% sobre Salario', '1=Faixa Salarial; 2=Faixa Etaria; 3=Valor Fixo; 4=% sobre Salario', '', '', '', '', '', ''	})
aAdd(aSX3Cpos, {'RHR', '10', 'RHR_PLANO'  , 'C', 2				, 0, 'Cod. Plano', 'Cod. Plano', 'Cod. Plano', 'Codigo do Plano', 'Codigo do Plano', 'Codigo do Plano', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHR', '11', 'RHR_PD'     , 'C', 3				, 0, 'Verba', 'Verba', 'Verba', 'Verba', 'Verba', 'Verba', '@!', '', cUsado, '', 'SRV', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHR', '12', 'RHR_VLRFUN' , 'N', 12				, 2, 'Vlr Funcion.', 'Vlr Funcion.', 'Vlr Funcion.', 'Valor Funcionario', 'Valor Funcionario', 'Valor Funcionario', '@R 999,999,999.99', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHR', '13', 'RHR_VLREMP' , 'N', 12		   		, 2, 'Vlr Empresa', 'Vlr Empresa', 'Vlr Empresa', 'Valor Empresa', 'Valor Empresa', 'Valor Empresa', '@R 999,999,999.99', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHR', '14', 'RHR_COMPPG' , 'C', 6				, 0, 'Competencia', 'Competencia', 'Competencia', 'Competencia de Pagamento', 'Competencia de Pagamento', 'Competencia de Pagamento', '', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })

aHelpP:= {	"Informe a Filial do Funcionario.	" }
aHelpE:= {	"Informe la Sucursal del Empleado.  " }
aHelpI:= {	"Enter the Employee Branch. 		" }
PutSX1Help("P"+"RHR_FILIAL",aHelpP,aHelpI,aHelpE)
                                                 
aHelpP:= {	"Informe a Matricula do Funcionário.	" }
aHelpE:= {	"Informe la Matricula del Empleado. 	" }
aHelpI:= {	"Enter the Employee Registration.	 	" }
PutSX1Help("P"+"RHR_MAT",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe a data do cálculo. 		    " }
aHelpE:= {	"Informe a data do cálculo.				" }
aHelpI:= {	"Informe a data do cálculo.				" }
PutSX1Help("P"+"RHR_DATA",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Campo de controle de origem da  		",;
			"informacao: 1-Titular, 2-Dependentes e ",;
			"3-Agregados. 							" }
aHelpE:= {	"Campo de control de origen de la       ",;
			"informacion: 1-Titular, 2-Dependientes ",;
			"y 3-Agregados.							" }
aHelpI:= {	"Field of source control information:   ",;
			"1-Holder, 2-Relatives and 3-Aggregate. " }
PutSX1Help("P"+"RHR_ORIGEM",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe a Sequencia/Codigo do dependente/",;
			"agregado do plano de saude. 			  " }
aHelpE:= {	"Informe la Secuencia/Codigo del depen-	  ",;
			"diente/agregado del Plan de Salud.       " }
aHelpI:= {	"Enter the sequence of the relatives/	  ",;
			"aggregate health plan. 				  " }
PutSX1Help("P"+"RHR_CODIGO",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Tipo de Lancamento: 1-Plano,   ",;
			"2-Co-Participacao ou 3-Reembolso		  " }
aHelpE:= {	"Informe el Tipo de Asiento: 1-Plan, 2-Co-",;
			"Participacion o 3-Reembolso              " }
aHelpI:= {	"Informe el Tipo de Asiento: 1-Plan, 2-Co-",;
			"Participacion o 3-Reembolso              " }
PutSX1Help("P"+"RHR_TPLAN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Tipo do Plano de Saúde:       ",;
			"1-Medico ou 2-Odontologico.			 " }
aHelpE:= {	"Informe el Tipo del Plan de Salud:      ",;
			"1-Medico o 2-Odontologico.    			 " }
aHelpI:= {	"Enter the Type of health plan: 		 ",;
			"1-Medical plan o 2-Dental Plan.         " }
PutSX1Help("P"+"RHR_TPFORN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Código do Fornecedor do Plano ",;
			"de Saúde.                               " }
aHelpE:= {	"Informe el Codigo del Provedor del Plan ",;
			"de Salud.                               " }
aHelpI:= {	"Enter the provider code of the health   ",;
			"plan.                                   " }
PutSX1Help("P"+"RHR_CODFOR",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Tipo de Cálculo do Plano de   ",;
			"Saúde. 								 " }
aHelpE:= {	"Informe el Tipo del Calculo del Plan de ",;
			"Salud.                                  " }
aHelpI:= {	"Enter the type of calculation health    ",;
			"care plan.                              " }
PutSX1Help("P"+"RHR_TPPLAN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Código do Tipo do Plano de    ",;
			"Saúde. 		 					  	 " }
aHelpE:= {	"Informe el Codigo del Tipo del Plan de  ",;
			"Salud. 							     " }
aHelpI:= {	"Enter the Code on the type of health    ",;
			"Plan.					 				 " }
PutSX1Help("P"+"RHR_PLANO",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Código da Verba em que será  ",;
			"vinculado à folha de pagamento.        " }
aHelpE:= {	"Informe o Código da Verba em que será  ",;
			"vinculado à folha de pagamento.        " }
aHelpI:= {	"Informe o Código da Verba em que será  ",;
			"vinculado à folha de pagamento.        " }
PutSX1Help("P"+"RHR_PD",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o valor a ser pago/descontado do",;
			" funcionário.   						 " }
aHelpE:= {	"Informe o valor a ser pago/descontado do",;
			" funcionário.   						 " }
aHelpI:= {	"Informe o valor a ser pago/descontado do",;
			" funcionário.   						 " }
PutSX1Help("P"+"RHR_VLRFUN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o valor a ser pago pela empresa." }
aHelpE:= {	"Informe o valor a ser pago pela empresa." }
aHelpI:= {	"Informe o valor a ser pago pela empresa." }
PutSX1Help("P"+"RHR_VLREMP",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe a Competência da Folha de Paga-",;
			"mento em que será realizado intregado  ",;
			"para pagamento/desconto do Plano Saúde." }
aHelpE:= {	"Informe a Competência da Folha de Paga-",;
			"mento em que será realizado intregado  ",;
			"para pagamento/desconto do Plano Saúde." }
aHelpI:= {	"Informe a Competência da Folha de Paga-",;
			"mento em que será realizado intregado  ",;
			"para pagamento/desconto do Plano Saúde." }
PutSX1Help("P"+"RHR_COMPPG",aHelpP,aHelpI,aHelpE)

aAdd(aSX3Cpos, {'RHS', '01', 'RHS_FILIAL' , 'C', FWGETTAMFILIAL, 0, 'Filial', 'Sucursal', 'Branch', 'Filial do Sistema', 'Sucursal', 'Branch of the System', '@!', '', cFilUsado, 'SRA->RA_FILIAL', '', 1, cReservado, '', '', 'S', 'N', '', '', '', '', '', 	'', '', '', '', '', '033', '', '', '', '' })
aAdd(aSX3Cpos, {'RHS', '02', 'RHS_MAT'    , 'C', 6				, 0, 'Matricula', 'Matricula', 'Matricula', 'Matricula do funcionario', 'Matricula do funcionario', 'Matricula do funcionario', '@!', '', cFilUsado, '', 'SRA', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHS', '03', 'RHS_DATA'   , 'D', 8				, 0, 'Data Calculo', 'Data Calculo', 'Data Calculo', 'Data do Calculo', 'Data do Calculo', 'Data do Calculo', '', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHS', '04', 'RHS_ORIGEM' , 'C', 1				, 0, 'Origem Calcu', 'Origem Calcu', 'Origem Calcu', 'Origem do Calculo', 'Origem do Calculo', 'Origem do calculo', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '1=Titular;2=Dependente;3=Agregado', '1=Titular;2=Dependente;3=Agregado', '1=Titular;2=Dependente;3=Agregado', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHS', '05', 'RHS_CODIGO' , 'C', 2				, 0, 'Seq. Dep/Agr', 'Seq. Dep/Agr', 'Seq. Dep/Agr', 'Seq/Codigo Depend/Agregad', 'Seq/Codigo Depend/Agregad', 'Seq/Codigo Depend/Agregad', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' } )
aAdd(aSX3Cpos, {'RHS', '06', 'RHS_TPLAN'  , 'C', 1				, 0, 'Tipo Lancam.', 'Tipo Lancam.', 'Tipo Lancam.', 'Tipo do Lancamento', 'Tipo do Lancamento', 'Tipo do Lancamento', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '1=Plano;2=Co-participacao;3=Reembolso', '1=Plano;2=Co-participacao;3=Reembolso', '1=Plano;2=Co-participacao;3=Reembolso', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHS', '07', 'RHS_TPFORN' , 'C', 1				, 0, 'Tipo', 'Tipo', 'Tipo', 'Tipo Fornecedor', 'Tipo Fornecedor', 'Tipo Fornecedor', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '1=Ass. Medica;2=Ass. Odontologica', '1=Ass. Medica;2=Ass. Odontologica', '1=Ass. Medica;2=Ass. Odontologica', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHS', '08', 'RHS_CODFOR' , 'C', 3				, 0, 'Cod. Fornec.', 'Cod. Fornec.', 'Cod. Fornec.', 'Codigo Fornecedor', 'Codigo Fornecedor', 'Codigo Fornecedor', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHS', '09', 'RHS_TPPLAN' , 'C', 1				, 0, 'Tipo Plano', 'Tipo Plano', 'Tipo Plano', 'Tipo do Plano', 'Tipo do Plano', 'Tipo do Plano', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '1=Faixa Salarial; 2=Faixa Etaria; 3=Valor Fixo; 4=% sobre Salario', '1=Faixa Salarial; 2=Faixa Etaria; 3=Valor Fixo; 4=% sobre Salario', '1=Faixa Salarial; 2=Faixa Etaria; 3=Valor Fixo; 4=% sobre Salario', '', '', '', '', '', ''	})
aAdd(aSX3Cpos, {'RHS', '10', 'RHS_PLANO'  , 'C', 2				, 0, 'Cod. Plano', 'Cod. Plano', 'Cod. Plano', 'Codigo do Plano', 'Codigo do Plano', 'Codigo do Plano', '@!', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHS', '11', 'RHS_PD'     , 'C', 3				, 0, 'Verba', 'Verba', 'Verba', 'Verba', 'Verba', 'Verba', '@!', '', cUsado, '', 'SRV', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHS', '12', 'RHS_VLRFUN' , 'N', 12				, 2, 'Vlr Funcion.', 'Vlr Funcion.', 'Vlr Funcion.', 'Valor Funcionario', 'Valor Funcionario', 'Valor Funcionario', '@R 999,999,999.99', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHS', '13', 'RHS_VLREMP' , 'N', 12				, 2, 'Vlr Empresa', 'Vlr Empresa', 'Vlr Empresa', 'Valor Empresa', 'Valor Empresa', 'Valor Empresa', '@R 999,999,999.99', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', '' })
aAdd(aSX3Cpos, {'RHS', '14', 'RHS_COMPPG' , 'C', 6				, 0, 'Competencia', 'Competencia', 'Competencia', 'Competencia de Pagamento', 'Competencia de Pagamento', 'Competencia de Pagamento', '', '', cUsado, '', '', 0, cReservado, '', '', 'S', 'N', 'A', 'R', '€', '', '', '', '', '', '', '', '', '', '' })

aHelpP:= {	"Informe a Filial do Funcionario.	" }
aHelpE:= {	"Informe la Sucursal del Empleado.  " }
aHelpI:= {	"Enter the Employee Branch. 		" }
PutSX1Help("P"+"RHS_FILIAL",aHelpP,aHelpI,aHelpE)
                                                 
aHelpP:= {	"Informe a Matricula do Funcionário.	" }
aHelpE:= {	"Informe la Matricula del Empleado. 	" }
aHelpI:= {	"Enter the Employee Registration.	 	" }
PutSX1Help("P"+"RHS_MAT",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe a data do cálculo. 		    " }
aHelpE:= {	"Informe a data do cálculo.				" }
aHelpI:= {	"Informe a data do cálculo.				" }
PutSX1Help("P"+"RHS_DATA",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Campo de controle de origem da  		",;
			"informacao: 1-Titular, 2-Dependentes e ",;
			"3-Agregados. 							" }
aHelpE:= {	"Campo de control de origen de la       ",;
			"informacion: 1-Titular, 2-Dependientes ",;
			"y 3-Agregados.							" }
aHelpI:= {	"Field of source control information:   ",;
			"1-Holder, 2-Relatives and 3-Aggregate. " }
PutSX1Help("P"+"RHS_ORIGEM",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe a Sequencia/Codigo do dependente/",;
			"agregado do plano de saude. 			  " }
aHelpE:= {	"Informe la Secuencia/Codigo del depen-	  ",;
			"diente/agregado del Plan de Salud.       " }
aHelpI:= {	"Enter the sequence of the relatives/	  ",;
			"aggregate health plan. 				  " }
PutSX1Help("P"+"RHS_CODIGO",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Tipo de Lancamento: 1-Plano,   ",;
			"2-Co-Participacao ou 3-Reembolso		  " }
aHelpE:= {	"Informe el Tipo de Asiento: 1-Plan, 2-Co-",;
			"Participacion o 3-Reembolso              " }
aHelpI:= {	"Informe el Tipo de Asiento: 1-Plan, 2-Co-",;
			"Participacion o 3-Reembolso              " }
PutSX1Help("P"+"RHS_TPLAN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Tipo do Plano de Saúde:       ",;
			"1-Medico ou 2-Odontologico.			 " }
aHelpE:= {	"Informe el Tipo del Plan de Salud:      ",;
			"1-Medico o 2-Odontologico.    			 " }
aHelpI:= {	"Enter the Type of health plan: 		 ",;
			"1-Medical plan o 2-Dental Plan.         " }
PutSX1Help("P"+"RHS_TPFORN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Código do Fornecedor do Plano ",;
			"de Saúde.                               " }
aHelpE:= {	"Informe el Codigo del Provedor del Plan ",;
			"de Salud.                               " }
aHelpI:= {	"Enter the provider code of the health   ",;
			"plan.                                   " }
PutSX1Help("P"+"RHS_CODFOR",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Tipo de Cálculo do Plano de   ",;
			"Saúde. 								 " }
aHelpE:= {	"Informe el Tipo del Calculo del Plan de ",;
			"Salud.                                  " }
aHelpI:= {	"Enter the type of calculation health    ",;
			"care plan.                              " }
PutSX1Help("P"+"RHS_TPPLAN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Código do Tipo do Plano de    ",;
			"Saúde. 		 					  	 " }
aHelpE:= {	"Informe el Codigo del Tipo del Plan de  ",;
			"Salud. 							     " }
aHelpI:= {	"Enter the Code on the type of health    ",;
			"Plan.					 				 " }
PutSX1Help("P"+"RHS_PLANO",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o Código da Verba em que será  ",;
			"vinculado à folha de pagamento.        " }
aHelpE:= {	"Informe o Código da Verba em que será  ",;
			"vinculado à folha de pagamento.        " }
aHelpI:= {	"Informe o Código da Verba em que será  ",;
			"vinculado à folha de pagamento.        " }
PutSX1Help("P"+"RHS_PD",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o valor a ser pago/descontado do",;
			" funcionário.   						 " }
aHelpE:= {	"Informe o valor a ser pago/descontado do",;
			" funcionário.   						 " }
aHelpI:= {	"Informe o valor a ser pago/descontado do",;
			" funcionário.   						 " }
PutSX1Help("P"+"RHS_VLRFUN",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe o valor a ser pago pela empresa." }
aHelpE:= {	"Informe o valor a ser pago pela empresa." }
aHelpI:= {	"Informe o valor a ser pago pela empresa." }
PutSX1Help("P"+"RHS_VLREMP",aHelpP,aHelpI,aHelpE)

aHelpP:= {	"Informe a Competência da Folha de Paga-",;
			"mento em que será realizado intregado  ",;
			"para pagamento/desconto do Plano Saúde." }
aHelpE:= {	"Informe a Competência da Folha de Paga-",;
			"mento em que será realizado intregado  ",;
			"para pagamento/desconto do Plano Saúde." }
aHelpI:= {	"Informe a Competência da Folha de Paga-",;
			"mento em que será realizado intregado  ",;
			"para pagamento/desconto do Plano Saúde." }
PutSX1Help("P"+"RHS_COMPPG",aHelpP,aHelpI,aHelpE)

aAdd(aSiXCpos,{"RHK", '1', 'RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR', 'Matricula+Tp Forn+Cod. Forn.', 'Matricula+Tp Forn+Cod. Forn.', 'Matricula+Tp Forn+Cod. Forn.', 'S', '', '', 'S' })
aAdd(aSiXCpos,{'RHL', '1', 'RHL_FILIAL+RHL_MAT+RHL_TPFORN+RHL_CODFOR+RHL_CODIGO', 'Matricula+Tp Forn+Cod. Forn.+Sequencia', 'Matricula+Tp Forn+Cod. Forn.+Sequencia', 'Matricula+Tp Forn+Cod. Forn.+Sequencia', 'S', '', '', 'S' })
aAdd(aSiXCpos,{'RHM', '1', 'RHM_FILIAL+RHM_MAT+RHM_TPFORN+RHM_CODFOR+RHM_CODIGO', 'Mat. Titular+Tipo Fornec.+Cod. Fornec.+Sequencia', 'Mat. Titular+Tipo Fornec.+Cod. Fornec.+Sequencia', 'Mat. Titular+Tipo Fornec.+Cod. Fornec.+Sequencia', 'S', '', '', 'S' } )
aAdd(aSiXCpos,{'RHM', '2', 'RHM_FILIAL+RHM_NOME+RHM_MAT', 'Nome+Mat. Titular', 	'Nome+Mat. Titular', 'Nome+Mat. Titular', 'S', '', '', 'S' })
aAdd(aSiXCpos,{'RHN', '1', 'RHN_FILIAL+RHN_MAT+DTOS(RHN_DATA)', 'Matricula+Data Movimen', 'Matricula+Data Movimen', 'Matricula+Data Movimen', 'S', '', '', 'S' }) 
aAdd(aSiXCpos,{'RHO', '1', 'RHO_FILIAL+RHO_MAT+DTOS(RHO_DTOCOR)', 'Matricula+Data Ocorren', 'Matricula+Data Ocorren', 'Matricula+Data Ocorren', 'S', '', '', 'S' })
aAdd(aSiXCpos,{'RHP', '1', 'RHP_FILIAL+RHP_MAT+DTOS(RHP_DTOCOR)', 'Matricula+Data Ocorren', 'Matricula+Data Ocorren', 'Matricula+Data Ocorren', 'S', '', '', 'S' })
aAdd(aSiXCpos,{'RHR', '1', 'RHR_FILIAL+RHR_MAT+RHR_COMPPG+RHR_ORIGEM+RHR_CODIGO+RHR_TPLAN+RHR_TPFORN+RHR_CODFOR+RHR_TPPLAN+RHR_PLANO+RHR_PD', 'Matricula+Competencia+Origem+Seq. Dep/Agr+Tipo Lancam.+Tipo+Cod. Forne', 'Matricula+Competencia+Origem+Seq. Dep/Agr+Tipo Lancam.+Tipo+Cod. Forne', 'Matricula+Competencia+Origem+Seq. Dep/Agr+Tipo Lancam.+Tipo+Cod. Forne', 'S', '', '', 'S'  })
aAdd(aSiXCpos,{'RHS', '1', 'RHS_FILIAL+RHS_MAT+RHS_COMPPG+RHS_ORIGEM+RHS_CODIGO+RHS_TPLAN+RHS_TPFORN+RHS_CODFOR+RHS_TPPLAN+RHS_PLANO+RHS_PD', 'Matricula+Competencia+Origem+Seq. Dep/Agr+Tipo Lancam.+Tipo+Cod. Forne', 'Matricula+Competencia+Origem+Seq. Dep/Agr+Tipo Lancam.+Tipo+Cod. Forne', 'Matricula+Competencia+Origem+Seq. Dep/Agr+Tipo Lancam.+Tipo+Cod. Forne', 'S', '', '', 'S'  })

Aadd(aSXBCpos,{"SRB", "1", "01", "DB", "Dependentes ","Dependentes ","Dependentes ","SRB"})
Aadd(aSXBCpos,{"SRB", "2", "01", "01", "Matricula", "Matricula","Matricula"," "})
Aadd(aSXBCpos,{"SRB", "4", "01", "01", "Seq. Depen.", "Seq. Depen.", "Seq. Depen.", "RB_COD"})
Aadd(aSXBCpos,{"SRB", "4", "01", "02", "Nome", "Nome", "Nome","RB_NOME"})
Aadd(aSXBCpos,{"SRB", "4", "01", "03", "Data Nasc.", "Data Nasc.", "Data Nasc.","RB_DTNASC"})
Aadd(aSXBCpos,{"SRB", "5", "01", "  ", "	  ", "  ", "  ","SRB->RB_COD" })
Aadd(aSXBCpos,{"SRB", "6", "01", "  ", "     ", "  ", "  ","SRB->RB_FILIAL+SRB->RB_MAT == SRA->RA_FILIAL+SRA->RA_MAT" })

Aadd(aSXBCpos,{"RHM", "1", "01", "DB", "Agregados","Agregados","Agregados","RHM"})
Aadd(aSXBCpos,{"RHM", "2", "01", "01", "Mat. Titular+tipo Fo", "Mat. Titular+Tipo Fo","Mat. Titular+Tipo Fo"," "})
Aadd(aSXBCpos,{"RHM", "2", "02", "02", "Nome+mat. Titular", "Nome+mat. Titular","Nome+mat. Titular"," "})
Aadd(aSXBCpos,{"RHM", "4", "01", "01", "Seq. Agregado", "Seq. Agregado", "Seq. Agregado", "RHM_CODIGO"})
Aadd(aSXBCpos,{"RHM", "4", "01", "02", "Nome", "Nome", "Nome","RHM_NOME"})
Aadd(aSXBCpos,{"RHM", "4", "02", "01", "Nome", "Nome", "Nome","RHM_NOME"})
Aadd(aSXBCpos,{"RHM", "4", "02", "02", "Seq. Agregado", "Seq. Agregado", "Seq. Agregado", "RHM_CODIGO"})
Aadd(aSXBCpos,{"RHM", "5", "01", "", "", "", "","RHM->RHM_CODIGO" })
Aadd(aSXBCpos,{"RHM", "6", "01", "", "", "", "","RHM->RHM_FILIAL+RHM->RHM_MAT+RHM->RHM_TPFORN+RHM->RHM_CODFOR == SRA->RA_FILIAL+SRA->RA_MAT+cTpForn+cCodFor" })

Aadd(aSXBCpos,{"RHODAG", "1", "01", "RE", "Dependentes/Agregados","Dependentes/Agregados","Dependentes/Agregados","SRB"})
Aadd(aSXBCpos,{"RHODAG", "2", "01", "01", "", "", "", "GPE_DEPAGR()"})
Aadd(aSXBCpos,{"RHODAG", "5", "01", "  ", "", "", "", "VAR_IXB"})

// Pergunta para consulta do calculo - Competencia
aHelpP:= {	"Informe a Competencia que deseja con-",;
			"sultar do Calculo do Plano de Saude. " }
aHelpI:= {	"Informe a Competencia que deseja con-",;
			"sultar do Calculo do Plano de Saude. " }
aHelpE:= {	"Informe a Competencia que deseja con-",;
			"sultar do Calculo do Plano de Saude. " }
PutSX1Help("P"+".GPA0011.",aHelpP,aHelpI,aHelpE)

aSX1Cpos	:= {}
aAdd(aSX1Cpos,{"GPA001   ","01","Compet. Calculo (MMAAAA)"	,"¿Compet. Calculo (MM/AAAA)?","Compet. Calculo (MM/AAAA)","MV_CH1","C",6,0,0,"G","NaoVazio()","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","","","S", {}, {}, {}, ".GPA0011."})

ValidPerg(aSX1Cpos,"GPA001") 

// Grupo de Perguntas para o Calculo dos Planos Ativos
aSX1Cpos := {}
aAdd( aSX1Cpos, {'GPCALPL','01','Data de Referencia ?'	,'¿Fecha de Referencia ?'	,'Reference Date ?'			,'MV_CH1','D',8				,0,0,'G','Naovazio'		,'mv_par01','','','','','','','','','','','','','','','','','','','','','','','','',''	,''		,'S',{},{},{},'.RHDTREF.'} )
aAdd( aSX1Cpos, {'GPCALPL','02','Filial De ?'			,'¿De sucursal ?'			,'From Branch ?'			,'MV_CH2','C',FWGETTAMFILIAL,0,0,'G',''				,'mv_par02','','','','','','','','','','','','','','','','','','','','','','','','','XM0','033'	,'S',{},{},{},'.RHFILDE.'} )
aAdd( aSX1Cpos, {'GPCALPL','03','Filial Ate ?'			,'¿A Sucursal ?'			,'To Branch ?'				,'MV_CH3','C',FWGETTAMFILIAL,0,0,'G',''				,'mv_par03','','','','','','','','','','','','','','','','','','','','','','','','','XM0','033'	,'S',{},{},{},'.RHFILAT.'} )
aAdd( aSX1Cpos, {'GPCALPL','04','Centro de Custo de ?'	,'¿De Centro de Costo ?'	,'From Cost Center ?'		,'MV_CH4','C',9				,0,0,'G',''				,'mv_par04','','','','','','','','','','','','','','','','','','','','','','','','','CTT','004'	,'S',{},{},{},'.RHCCDE.'} )
aAdd( aSX1Cpos, {'GPCALPL','05','Centro de Custo Ate ?','¿A Centro de Costo ?'		,'To Cost Center ?'			,'MV_CH5','C',9				,0,0,'G',''				,'mv_par05','','','','','','','','','','','','','','','','','','','','','','','','','CTT','004'	,'S',{},{},{},'.RHCCAT.'} )
aAdd( aSX1Cpos, {'GPCALPL','06','Matricula De ?'		,'¿De Matricula ?'			,'From Registration ?'		,'MV_CH6','C',6				,0,0,'G',''				,'mv_par06','','','','','','','','','','','','','','','','','','','','','','','','','SRA',''		,'S',{},{},{},'.RHMATD.'} )
aAdd( aSX1Cpos, {'GPCALPL','07','Matricula Ate ?'		,'¿A Matricula ?'			,'To Registration ?'		,'MV_CH7','C',6				,0,0,'G',''				,'mv_par07','','','','','','','','','','','','','','','','','','','','','','','','','SRA',''		,'S',{},{},{},'.RHMATA.'} )
aAdd( aSX1Cpos, {'GPCALPL','08','Categorias ?'			,'¿Categorias por Calc. ?'	,'Categories to Calculate ?','MV_CH8','C',15			,0,0,'G','fCategoria()','mv_par08','','','','','','','','','','','','','','','','','','','','','','','','',''	,''		,'S',{},{},{},'.RHCATEG.'} )
aAdd( aSX1Cpos, {'GPCALPL','09','Situações ?'			,'¿Situaciones ?'			,'Status ?'					,'MV_CH9','C',5				,0,1,'G','fSituacao'	,'mv_par09','','','','','','','','','','','','','','','','','','','','','','','','',''	,''		,'S',{},{},{},'.RHSITUA.'} )

ValidPerg(aSX1Cpos,"GPCALPL") 

// Grupo de Perguntas para o Calculo dos Planos Ativos
aSX1Cpos := {}
aAdd( aSX1Cpos, {'GPM009','01','Data de Referencia ?'	,'¿Fecha de Referencia ?'	,'Reference Date ?'			,'MV_CH1','D',8				,0,0,'G','Naovazio'		,'mv_par01','','','','','','','','','','','','','','','','','','','','','','','','','','','S',{},{},{},'.RHDTREF.'} )
aAdd( aSX1Cpos, {'GPM009','02','Filial De ?'			,'¿De sucursal ?'			,'From Branch ?'   	  		,'MV_CH2','C',FWGETTAMFILIAL,0,0,'G',''				,'mv_par02','','','','','','','','','','','','','','','','','','','','','','','','','XM0','033','S',{},{},{},'.RHFILDE.'} )
aAdd( aSX1Cpos, {'GPM009','03','Filial Ate ?'			,'¿A Sucursal ?'			,'To Branch ?'		 		,'MV_CH3','C',FWGETTAMFILIAL,0,0,'G',''				,'mv_par03','','','','','','','','','','','','','','','','','','','','','','','','','XM0','033','S',{},{},{},'.RHFILAT.'} )
aAdd( aSX1Cpos, {'GPM009','04','Centro de Custo de ?'	,'¿De Centro de Costo ?'	,'From Cost Center ?'		,'MV_CH4','C',9				,0,0,'G',''				,'mv_par04','','','','','','','','','','','','','','','','','','','','','','','','','CTT','004','S',{},{},{},'.RHCCDE.'} )
aAdd( aSX1Cpos, {'GPM009','05','Centro de Custo Ate ?'	,'¿A Centro de Costo ?'		,'To Cost Center ?'	  		,'MV_CH5','C',9				,0,0,'G',''				,'mv_par05','','','','','','','','','','','','','','','','','','','','','','','','','CTT','004','S',{},{},{},'.RHCCAT.'} )
aAdd( aSX1Cpos, {'GPM009','06','Matricula De ?'			,'¿De Matricula ?'			,'From Registration ?' 		,'MV_CH6','C',6				,0,0,'G',''				,'mv_par06','','','','','','','','','','','','','','','','','','','','','','','','','SRA','','S',{},{},{},'.RHMATD.'} )
aAdd( aSX1Cpos, {'GPM009','07','Matricula Ate ?'		,'¿A Matricula ?'			,'To Registration ?'		,'MV_CH7','C',6				,0,0,'G',''				,'mv_par07','','','','','','','','','','','','','','','','','','','','','','','','','SRA','','S',{},{},{},'.RHMATA.'} )
aAdd( aSX1Cpos, {'GPM009','08','Categorias ?'			,'¿Categorias por Calc. ?'	,'Categories to Calculate ?','MV_CH8','C',15			,0,0,'G','fCategoria()'	,'mv_par08','','','','','','','','','','','','','','','','','','','','','','','','','','','S',{},{},{},'.RHCATEG.'} )
aAdd( aSX1Cpos, {'GPM009','09','Situações ?'			,'¿Situaciones ?'			,'Status ?'					,'MV_CH9','C',5				,0,0,'G','fSituacao'	,'mv_par09','','','','','','','','','','','','','','','','','','','','','','','','','','','S',{},{},{},'.RHSITUA.'} )
aAdd( aSX1Cpos, {'GPM009','10','Semana ?'				,'¿Semana ?'				,'Semana ?'					,'MV_CHA','C',2				,0,0,'G',''				,'mv_par10','','','','','','','','','','','','','','','','','','','','','','','','','','','S',{},{},{},'.RHSEMANA.'} )

// Pergunta para consulta do calculo - Competencia
aHelpP:= {	"Devera definir se o sistema irá sobrepor ",;
			" o registro da Folha de Pagamento caso   ",;
			"encontre com a mesma chave.      		  "}
aHelpI:= {	"Devera definir se o sistema irá sobrepor ",;
			" o registro da Folha de Pagamento caso   ",;
			"encontre com a mesma chave.         	  "}
aHelpE:= {	"Devera definir se o sistema irá sobrepor ",;
			" o registro da Folha de Pagamento caso   ",;
			"encontre com a mesma chave.         	  "}
aAdd( aSX1Cpos, {'GPM009','11','Sobrepor Lancamento ?','¿Sobrepor Lancamento ?','Sobrepor Lancamento  ?','MV_CHB','N',1,0,1,'C','','mv_par11','Sim','Si','Yes','','','Nao','No','No','','','','','','','','','','','','','','','','','','','S',aHelpP,aHelpI,aHelpE,''} )

ValidPerg(aSX1Cpos,"GPM009") 

// Grupo de Perguntas para o Calculo dos Planos Ativos
aSX1Cpos := {}

//aAdd( aSX1Cpos, {'GPER008','01','Data de Referencia ?'	,'¿Fecha de Referencia ?'	,'Reference Date ?'		,'MV_CH1','D',08			,0,0,'G','Naovazio'		,'mv_par01','','','','','','','','','','','','','','','','','','','','','','','','',''	,''		,'S',{},{},{},'.RHDTREF.'} )
aAdd( aSX1Cpos, {'GPER008','01','Data de Referencia ?'	,'¿Fecha de Referencia ?'	,'Reference Date ?'			,'MV_CH1','D',08			,0,0,'G','Naovazio'		,'mv_par01','','','','','','','','','','','','','','','','','','','','','','','','',''	,''		,'S',{},{},{},'.RHDTREF.'} )
aAdd( aSX1Cpos, {'GPER008','02','Filial De ?'			,'¿De sucursal ?'			,'From Branch ?'			,'MV_CH2','C',FWGETTAMFILIAL,0,0,'G',''				,'mv_par02','','','','','','','','','','','','','','','','','','','','','','','','','XM0','033'	,'S',{},{},{},'.RHFILDE.'} )
aAdd( aSX1Cpos, {'GPER008','03','Filial Ate ?'			,'¿A Sucursal ?'			,'To Branch ?'				,'MV_CH3','C',FWGETTAMFILIAL,0,0,'G','NaoVazio'		,'mv_par03','','','','','','','','','','','','','','','','','','','','','','','','','XM0','033'	,'S',{},{},{},'.RHFILAT.'} )
aAdd( aSX1Cpos, {'GPER008','04','Matricula De ?'		,'¿De Matricula ?'			,'From Registration ?'		,'MV_CH4','C',06			,0,0,'G',''				,'mv_par04','','','','','','','','','','','','','','','','','','','','','','','','','SRA',''		,'S',{},{},{},'.RHMATD.'} )
aAdd( aSX1Cpos, {'GPER008','05','Matricula Ate ?'		,'¿A Matricula ?'			,'To Registration ?'		,'MV_CH5','C',06			,0,0,'G','NaoVazio'		,'mv_par05','','','','','','','','','','','','','','','','','','','','','','','','','SRA',''		,'S',{},{},{},'.RHMATA.'} )
aAdd( aSX1Cpos, {'GPER008','06','Nome De ?'				,'¿De Nombre ?'				,'From Name ?'				,'MV_CH6','C',30			,0,0,'G',''				,'mv_par06','','','','','','','','','','','','','','','','','','','','','','','','',''	,''		,'S',{},{},{},'.RHNOMED.'} )
aAdd( aSX1Cpos, {'GPER008','07','Nome Ate?'				,'¿A Nombre ?'				,'To Name ?'				,'MV_CH7','C',30			,0,0,'G','NaoVazio'		,'mv_par07','','','','','','','','','','','','','','','','','','','','','','','','',''	,''		,'S',{},{},{},'.RHNOMEA.'} )
aAdd( aSX1Cpos, {'GPER008','08','Centro de Custo de ?'	,'¿De Centro de Costo ?'	,'From Cost Center ?'		,'MV_CH8','C',09			,0,0,'G',''				,'mv_par08','','','','','','','','','','','','','','','','','','','','','','','','','CTT','004'	,'S',{},{},{},'.RHCCDE.'} )
aAdd( aSX1Cpos, {'GPER008','09','Centro de Custo Ate ?'	,'¿A Centro de Costo ?'		,'To Cost Center ?'			,'MV_CH9','C',09			,0,0,'G','NaoVazio'		,'mv_par09','','','','','','','','','','','','','','','','','','','','','','','','','CTT','004'	,'S',{},{},{},'.RHCCAT.'} )
aAdd( aSX1Cpos, {'GPER008','10','Categorias ? '			,'¿Categorias por Calc. ?'	,'Categories to Calculate ?','MV_CHA','C',15			,0,0,'G','fCategoria()','mv_par10','','','','','','','','','','','','','','','','','','','','','','','','',''	,''		,'S',{},{},{},'.RHCATEG.'} )
aAdd( aSX1Cpos, {'GPER008','11','Situações ?'			,'¿Situaciones ?'			,'Status ?'					,'MV_CHB','C',05			,0,0,'G','fSituacao'	,'mv_par11','','','','','','','','','','','','','','','','','','','','','','','','',''	,''		,'S',{},{},{},'.RHSITUA.'} )
aAdd( aSX1Cpos, {'GPER008','12','Tipo ?'				,'¿Tipo ?'					,'Type ?'					,'MV_CHC','N',01			,0,1,'C','NaoVazio()'	,'mv_par12','Analitico','Analtico','Analitic','','','Sintetico','Sintetico','Sintetic','','','','','','','','','','','','','','','','','','','S',{},{},{},'.RHTPREL.'} )

ValidPerg(aSX1Cpos,"GPER008") 

aSX1Cpos := {}

Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPUpdFIELD³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                  ³±±
±±|          ³ cField      - campo a ser atualizado                        ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                      ³±±
±±|          ³ uTestValue  - valor de teste                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CMPUpdField(cAlias, nOrder, cIndexKey, cField, uNewValue, uTestValue)

Local aArea       := (cAlias)->(GetArea())
Local lRet        := .F.
Local nFieldPos   := 0
Local aStruct     := {}
Local nPosField   := 0
Local uValueField := 0                

	dbSelectArea(cAlias)
	(cAlias)->(dbSetOrder(nOrder))

	// verifica se o registro existe no alias
	If !(cAlias)->(dbSeek(cIndexKey))
		RestArea(aArea)
		Return lRet	
	EndIf
	
	// verificar se o campo existe no alias
	nFieldPos := (cAlias)->(FieldPos(cField))
	
	If nFieldPos == 0
		RestArea(aArea)
		Return lRet
	EndIf

	// teste por valor
	If uTestValue == Nil
		// se o teste nao existe altera o valor
		RecLock(cAlias, .F.)
		(cAlias)->(FieldPut(nFieldPos, uNewValue))
		(cAlias)->( MsUnlock() )
		
		IF Alltrim(cField) == "X3_TAMANHO"  // Se Alterar o Tamanho do campo atualiza a estrutura da Tabela
			X31UpdTable(SX3->X3_ARQUIVO)
			If __GetX31Error()
				Alert(__GetX31Trace())
			Endif		
		Endif 
		
		RestArea(aArea)							
		lRet := .T.
	Else
 
		uValueField := (cAlias)->(FieldGet(nFieldPos))
			
		aStruct := (cAlias)->(dbStruct())
		nPosFIELD := aScan( aStruct ,{|aField|Alltrim(Upper(aField[1])) == Alltrim(Upper(cField)) } )
		If nPosFIELD >0 
			
			// se for caracter deve retirar os brancos e maiusculas antes de comparar.
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(Upper(uValueField))
				uTestValue  := AllTrim(Upper(uTestValue))
			EndIf
		EndIf
			
		// se o teste existe, testa e altera o valor  		
		If uTestValue == uValueField
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			(cAlias)->( MsUnlock() )

			RestArea(aArea)							
			lRet := .T.
		EndIf
	EndIf

RestArea(aArea)
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DIRF_ImpPlano³ Autor ³ Generico            ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                  ³±±
±±|          ³ cField      - campo a ser atualizado                        ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                      ³±±
±±|          ³ uTestValue  - valor de teste                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function DIRF_ImpPlano()

	Local cTexto	:= ""
	Local cFile		:= ""
	
	Local nI		:= 0
	Local nY		:= 0
	
	Local cMask    	:= "Arquivos Texto (*.TXT) |*.txt|"	//Criado igual ao correspondente STR0024 do RHUPDMOD.CH

	Local oDlg2
	Local oMemo
	Local oFont

	Private aTitle 	:= {}
	Private aLog	:= {}

	Processa({|lEnd| Proc_ImpDIRF()},OemToAnsi("Migrando Planos Titular/Dependentes e Agregados..."))
	    
	For nI := 1 To Len(aTitle)
		If Len(aLog[nI]) > 0
			cTexto += aTitle[nI] + CHR(13)+CHR(10)
			cTexto += Replicate( "=", Len( aTitle[nI] ) ) + CHR(13)+CHR(10)
		EndIf
		For nY := 1 To Len(aLog[nI])
			If nY > 10000
				cTexto += CHR(13)+CHR(10) + CHR(13)+CHR(10)
				cTexto += Replicate("=", 60) + CHR(13)+CHR(10)
				cTexto += OemToAnsi("Numero Maximo de Linhas do Log atingido! " + Str(nY,6) + " Linhas." ) + CHR(13)+CHR(10)
				cTexto += Replicate("=", 60) + CHR(13)+CHR(10)				
			   Exit
			EndIf
			cTexto += aLog[nI, nY] + CHR(13)+CHR(10)
		Next nY
		     
		// Estourou o numero de linhas do LOG //
		If nY < Len(aLog[nI])
			Exit
		EndIf
		
		If !Empty(cTexto)
			cTexto += CHR(13)+CHR(10)
		EndIf
	Next
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Apresenta a tela final informando o que foi atualizado                                        ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If !Empty( AllTrim(cTexto) )
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		DEFINE MSDIALOG oDlg2 TITLE OemToAnsi("Atualização concluída") From 3,0 to 390,560 PIXEL	//"Atualização concluída."
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg2 PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont

			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg2:End() ENABLE OF oDlg2 PIXEL
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.T.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg2 PIXEL

		ACTIVATE MSDIALOG oDlg2 CENTER
	EndIf	
	
Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Proc_ImpDIRF ³ Autor ³ Generico            ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                  ³±±
±±|          ³ cField      - campo a ser atualizado                        ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                      ³±±
±±|          ³ uTestValue  - valor de teste                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function Proc_ImpDIRF()
    
	Local aArea		:= GetArea()
	Local aPlanos	:= {}
	Local aSX1Cpos	:= {}
	Local aCodFol	:= {}
	Local aMsgErr	:= {}
	Local aUPDEmp	:= {}
	
	Local cTab 		:= ""
	Local cCodFor 	:= ""
	Local cCodPlan 	:= ""
	Local cFilPlan	:= Space( FwGetTamFilial )
	Local cPD		:= ""
	Local cCodEmp	:= ""
	Local cModAcSRV := ""
	Local cSvFilial	:= "" 

	Local nI 		:= 0
	Local nA		:= 0
	Local nOpc 		:= 0
	Local nPos1		:= 0
	Local nPos2		:= 0
	Local nCountFun := 0
	
	Local cFolMes 	:= "" 
	
	Local lPD		:= .F.
	Local lRet 		:= .F.
	Local lExist 	:= .F.
	Local lHist		:= .F.
	Local lDepend	:= .F.

	Local oCombo	:= Nil

	Private cPDOdo	:= Space(3)
	Private cPDMed	:= Space(3)

	Aadd(aTitle, OemToAnsi("Nao existe(m) ambiente(s) preparado para a(s) empresa(s)- SX?:") )
	Aadd( aLog,{} )

	//--Carrega array com as Empresas do SIGAMAT
	dbSelectArea("SM0")
	dbGoTop()
	While ! Eof()
		cCodEmp := SM0->M0_CODIGO

		//--Verificacao da existencia dos dicionarios para a Empresa
		If  ! RpcChkSxs( SM0->M0_CODIGO , @aMsgErr , .F. )
			Aadd( aLog[1], cCodEmp + " - " + SM0->M0_NOMECOM )
			DbSkip()
			Loop				
		Endif

		//--Verifica a Abertura dos dicionarios exclusivo
		aAdd(aUPDEmp, {SM0->M0_CODIGO, FWGETCODFILIAL, SM0->(Recno()), SM0->M0_NOMECOM})
		SM0->(dbSkip())
	Enddo

	Aadd(aTitle, OemToAnsi("Log da Migração dos Planos de Saude das Empresas - Registros não Migrados"))
	Aadd( aLog,{} )
	
	Aadd(aTitle, OemToAnsi("Empresas Processadas"))
	Aadd( aLog,{} )
    
	ProcRegua(Len(aUPDEmp))
	For nA := 1 To Len(aUPDEmp)
	
        IncProc( "Migrando Informacoes da Empresa: " + aUPDEmp[nA,1] + aUPDEmp[nA,4] )

		If cCodEmp <> aUPDEmp[nA,1]
			cPDMed	:= Space(3)
			cPDOdo	:= Space(3)
		EndIf
        
       	dbSelectArea("SM0")
		dbGoTo(aUPDEmp[nA, 3])
		
		RpcSetType(3) //3=Nao consome licenca de uso

		// Inclusao de Validacao para abertura do Ambiente
		If ! RpcSetEnv( SM0->M0_CODIGO, FWGETCODFILIAL, , , "GPE" ) 
			Aadd( aLog[ 1 ], OemToAnsi( "Falha no dicionário da Empresa: " + SM0->M0_CODIGO + " e Filial: " + FWGETCODFILIAL ) )
			Loop
		EndIf

		cFolMes := GetMv( "MV_FOLMES",,Space(08) ) 
		
		// Tela para solicitar as verbas de Ass. Medica e Odontologica
		Sx2ChkModo( "SRV", NIL, .F., @cModAcSRV )

		If cModAcSRV == " "
			DbSelectArea( "SRV" )
			DbSetOrder( 1 )
			If ! (DbSeek( xFilial( "SRV" ) + cPDMed )) .or. ! (DbSeek( xFilial( "SRV" ) + cPDOdo ))

				SRV->( DbGoTop() )
				fGetPDAMO(SM0->M0_CODIGO + "  " + Substr(SM0->M0_NOME,1,20))

			EndIf
		EndIf

		// Posiciona na tabela RCC forcando o fechamento da area RCC e reabrindo na sequencia
		// Esta medida foi tomada devido a criacao indevida e intermitente da Tab. RCC em 
		// arquivo temporario com extensao DBF na pasta system. Nao foi possivel identificar
		// o porque desta ocorrencia.
		dbSelectArea( "RCC" )
		RCC->( dbCloseArea( ) )

		dbSelectArea( "RCC" )
		RCC->( dbSetOrder(1) )
		RCC->( dbGoTop() )

		// Carregar todos os codigos de Planos e Fornecedores //
		For nI := 1 To 4
		    If nI == 1
	    		cTab 	:= "S008"
	    		nPos1	:= 92
	    		nPos2	:= 3
	    	ElseIf nI == 2
	    		cTab := "S009"
	    		nPos1	:= 83
	    		nPos2	:= 3
	    	ElseIf nI == 3 
	    		cTab := "S013"
	    		nPos1	:= 92
				nPos2	:= 3
	    	ElseIf nI == 4
	    		cTab := "S014"
	    		nPos1	:= 83
	    		nPos2	:= 3
	    	EndIF
	    
			dbSelectArea( "RCC" )
			RCC->( dbSeek( xFilial("RCC") + cTab ) )
			While RCC->( ! Eof() ) .And. RCC->RCC_FILIAL+RCC_CODIGO == xFilial("RCC")+cTab
				cCodFor 	:= Substr(RCC->RCC_CONTEUDO,nPos1,nPos2)
				cCodPlan 	:= Substr(RCC->RCC_CONTEUDO,1,2)
				cFilPlan	:= RCC->RCC_FILIAL
				If aScan( aPlanos, { |x| x[1] == cTab .and. x[2] == cCodFor .and. x[3] == cCodPlan .and. x[4] == cFilPlan } ) == 0
					aAdd( aPlanos, {cTab, cCodFor, cCodPlan, cFilPlan} )
				EndIf
				
				RCC->( dBSkip() )
			EndDo

		Next nI

		DbSelectArea( "SRA" )
		DbSelectOrder( 1 )
		DbGoTop()

		ProcRegua( SRA->( RecCount() ) )

		nCountfun := 0

		SRA->( DbSeek( FWGETCODFILIAL ) )
		
		// Comeca a processar depois de Posicionar no primeiro funcionario da empresa / filial instanciada 
		While ! Eof() .and. SRA->RA_FILIAL == FWGETCODFILIAL

			If !FP_CODFOL( @aCodFol, SRA->RA_FILIAL )
				Aadd(aTitle, OemToAnsi("Nao foi possivel carregar os Identificadores de Calculo!") )
				Aadd( aLog,{} )
				Exit
			EndIf
			
			If cModAcSRV == "E"
				If cSvFilial <> SRA->RA_FILIAL
					DbSelectArea( "SM0" )
					DbSetOrder( 1 )
					DbSeek( aUPDEmp[nA, 1] + SRA->RA_FILIAL, .F. )					
					fGetPDAMO(SM0->M0_CODIGO + "/" + SM0->M0_CODFIL + " - " + Substr(SM0->M0_NOMECOM,1,30))					
					DbSelectArea( "SRA" )
				EndIf
			EndIf
			
			cSvFilial := SRA->RA_FILIAL
		
			// Carregando os Titulares para Assistencia Medica	
			If !Empty(SRA->RA_ASMEDIC) .and. !Empty(SRA->RA_TIPAMED)
			
				If SRA->RA_TIPAMED == "1"
					cTab := "S008"
				Else
					cTab := "S009"
				EndIf
				nLine := aScan( aPlanos, { |x| x[1] == cTab .and. x[3] == SRA->RA_ASMEDIC .and. x[4] == cFilPlan } )
				If nLine > 0 
					cCodFor := aPlanos[nLine, 2] 
				Else
					Aadd( aLog[2], SRA->RA_FILIAL + "-" + SRA->RA_MAT + "  " + SRA->RA_NOME + "   -   " + "Nao foi localizado o Codigo do Fornecedor do Plano As. Medica: " + SRA->RA_ASMEDIC )
					DbSelectArea( "SRA" )
					DbSkip()
					Loop
				EndIf
          
				lExist 	:= .F.
				DbSelectArea( "RHK" )
				DbSetOrder( 1 ) 
				DbSeek( SRA->RA_FILIAL+SRA->RA_MAT+"1"+cCodFor, .F. )
				While !Eof() .and. RHK->RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR == SRA->RA_FILIAL+SRA->RA_MAT+"1"+cCodFor
					If RHK->RHK_TPPLAN == SRA->RA_TIPAMED .And. RHK->RHK_PLANO == SRA->RA_ASMEDIC
						lExist := .T.
						Exit
					EndIf
					DbSelectArea("RHK")
					DbSkip()
				EndDo
				If lExist	
					RHK->( RecLock( "RHK" , .F. ) )
				Else
					RHK->( RecLock( "RHK" , .T. ) )
				EndIf
				cPD		:= aCodFol[049,1]		//-- Assistencia Medica
			    fGravaRHK("1",cCodFor,SRA->RA_TIPAMED, SRA->RA_ASMEDIC, cPD, cPDMed, cFolMes )
			    RHK->( MsUnLock() )
			EndIf

			// Carregando os Titulares para Assistencia Odontologica
			If !Empty(SRA->RA_ASODONT) .and. !Empty(SRA->RA_TPASODO)

				If SRA->RA_TPASODO == "1"
					cTab := "S013"
				Else
					cTab := "S014"
				EndIf
				nLine := aScan( aPlanos, { |x| x[1] == cTab .and. x[3] == SRA->RA_ASODONT .and. x[4] == cFilPlan } )
				If nLine > 0 
					cCodFor := aPlanos[nLine, 2] 
				Else
					Aadd( aLog[1], SRA->RA_FILIAL + "-" + SRA->RA_MAT + "  " + SRA->RA_NOME + "   -   " + "Nao foi localizado o Codigo do Fornecedor do Plano As. Odontol.: " + SRA->RA_ASODONT )
					DbSelectArea( "SRA" )
					DbSkip()
					Loop
				EndIf

				lExist 	:= .F.
				DbSelectArea( "RHK" )
				DbSetOrder( 1 ) 
				DbSeek( SRA->RA_FILIAL+SRA->RA_MAT+"2"+cCodFor, .F. )
				While !Eof() .and. RHK->RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR == SRA->RA_FILIAL+SRA->RA_MAT+"2"+cCodFor
					If RHK->RHK_TPPLAN == SRA->RA_TPASODO .And. RHK->RHK_PLANO == SRA->RA_ASODONT
						lExist := .T.
						Exit
					EndIf
					DbSelectArea("RHK")
					DbSkip()
				EndDo
				If lExist	
					RHK->( RecLock( "RHK" , .F. ) )
				Else
					RHK->( RecLock( "RHK" , .T. ) )
				EndIf
				cPD		:= aCodFol[714,1]		//-- Desconto Assist.Odontologica Titular
			    fGravaRHK("2",cCodFor,SRA->RA_TPASODO, SRA->RA_ASODONT, cPD, cPDOdo, cFolMes )
			    RHK->( MsUnLock() )
			EndIf

			// Tratamento para os Dependentes e Agregados //
			DbSelectArea( "SRB" )
			DbSetOrder( 1 )
			DbSeek( SRA->RA_FILIAL + SRA->RA_MAT, .F. )
			While !Eof() .and. SRB->RB_FILIAL + SRB->RB_MAT == SRA->RA_FILIAL + SRA->RA_MAT 
			    If !Empty(SRB->RB_CODAMED) .And. !Empty( SRB->RB_TIPAMED )
			    	cPerIni := Substr(DtoS( SRB->RB_DTINIAM ),1,6)
			    	cPerFim := Substr(DtoS( SRB->RB_DTFIMAM ),1,6)
			    	
			    	If Empty( cPerIni )
			    		cPerIni := cFolMes 
			    	EndIf

					If SRB->RB_TIPAMED == "1"
						cTab := "S008"
					Else
						cTab := "S009"
					EndIf

					nLine := aScan( aPlanos, { |x| x[1] == cTab .and. x[3] == SRB->RB_CODAMED .and. x[4] == cFilPlan } )
					If nLine > 0 
						cCodFor := aPlanos[nLine, 2] 
					Else
						Aadd( aLog[1], SRA->RA_FILIAL + "-" + SRA->RA_MAT + "  " + SRB->RB_COD + "   -   " + "Nao foi localizado o Codigo do Fornecedor do Plano As. Medica.: " + SRB->RB_CODAMED )
						DbSelectArea( "SRB" )
						DbSkip()
						Loop
					EndIf

					// Verificar se pertence a Dependente ou a Agregado
					lDepend := .F.
					If SRB->RB_GRAUPAR <> "O"
					    lDepend := .T.
					EndIf
											
                    // Verificar se o Plano ja expirou
                    lHist := .F.
			    	If !Empty(cPerFim) .and. cPerFim < cFolMes
			    		lHist := .T.
			    	EndIf
			    	
			    	If lDepend
			    		If lHist 
			    			DbSelectArea( "RHN" )
			    			DbSetOrder(1)
			    			DbSeek( SRA->RA_FILIAL + SRA->RA_MAT + DtoS(dDataBase), .F. )
			    			If !Eof()
			    				RHN->( RecLock( "RHN" , .F. ) )
			    			Else 
			    				RHN->( RecLock( "RHN" , .T. ) )
			    			EndIf
			    	 		fGravaHist("2", "", "1", cCodFor, SRB->RB_TIPAMED, SRB->RB_CODAMED, Substr(cPerIni,5,2)+Substr(cPerIni,1,4), Substr(cPerFim,5,2)+Substr(cPerFim,1,4))
			    	 		RHN->( MsUnLock() )
			    		Else
			    			DbSelectArea( "RHL" )
			    			DbSetOrder( 1 )
			    			DbSeek( SRA->RA_FILIAL + SRA->RA_MAT + "1" + cCodFor + SRB->RB_COD, .F. )
			    			lExist := .F.
			    			While !Eof() .and. RHL->RHL_FILIAL + RHL->RHL_MAT + RHL->RHL_TPFORN + RHL->RHL_CODFOR + RHL->RHL_CODIGO == SRB->RB_FILIAL + SRB->RB_MAT + "1" + cCodFor + SRB->RB_COD

								If RHL->RHL_TPPLAN == SRB->RB_TIPAMED .AND. RHL->RHL_PLANO == SRB->RB_CODAMED
									lExist := .T.
									Exit
								EndIf
								DbSelectArea( "RHL" )
								DbSkip()			    			
			    			EndDo
			    			
			    			// Verificar se o cabecalho existe //
   							DbSelectArea( "RHK" )
							DbSetOrder( 1 ) 
							DbSeek( SRA->RA_FILIAL+SRA->RA_MAT+"1"+cCodFor, .F. )
							lFatherExist := .F.
							While !Eof() .and. RHK->RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR == SRA->RA_FILIAL+SRA->RA_MAT+"1"+cCodFor
								If RHK->RHK_TPPLAN == SRB->RB_TIPAMED .And. RHK->RHK_PLANO == SRB->RB_CODAMED
									lFatherExist := .T.
									Exit
								EndIf
								DbSelectArea("RHK")
								DbSkip()
							EndDo
							If !lFatherExist
								RHK->( RecLock( "RHK" , .T. ) )
								cPD		:= aCodFol[049,1]		//-- Assistencia Medica
			    				fGravaRHK( "1", cCodFor, SRB->RB_TIPAMED, SRB->RB_CODAMED, cPD, cPDMed, cFolMes )
			    				RHK->( MsUnLock() )
							EndIf
			    			If lExist 
			    				RHL->( RecLock( "RHL" , .F. ) )
			    			Else
			    				RHL->( RecLock( "RHL" , .T. ) )
			    			EndIf
			    			fGravRHL("1", cCodFor, SRB->RB_TIPAMED, SRB->RB_CODAMED, Substr(cPerIni,5,2)+Substr(cPerIni,1,4), Substr(cPerFim,5,2)+Substr(cPerFim,1,4))
						    RHL->( MsUnLock() )
			    		EndIf
			    	Else
			    		If lHist 
			    			DbSelectArea( "RHN" )
			    			DbSetOrder(1)
			    			DbSeek( SRA->RA_FILIAL + SRA->RA_MAT + DtoS(dDataBase), .F. )
			    			If !Eof()
			    				RHN->( RecLock( "RHN" , .F. ) )
			    			Else 
			    				RHN->( RecLock( "RHN" , .T. ) )
			    			EndIf
			    	 		fGravaHist("2", SRB->RB_NOME, "1", cCodFor, SRB->RB_TIPAMED, SRB->RB_CODAMED, Substr(cPerIni,5,2)+Substr(cPerIni,1,4), Substr(cPerFim,5,2)+Substr(cPerFim,1,4))
			    	 		RHN->( MsUnLock() )
			    		Else
			    			DbSelectArea( "RHM" )
			    			DbSetOrder( 1 )
			    			DbSeek( SRA->RA_FILIAL + SRA->RA_MAT + "1" + cCodFor + SRB->RB_COD, .F. )
			    			lExist := .F.
			    			While !Eof() .and. RHM->RHM_FILIAL + RHM->RHM_MAT + RHM->RHM_TPFORN + RHM->RHM_CODFOR + RHM->RHM_CODIGO == SRB->RB_FILIAL + SRB->RB_MAT + "1" + cCodFor + SRB->RB_COD

								If RHM->RHM_TPPLAN == SRB->RB_TIPAMED .AND. RHM->RHM_PLANO == SRB->RB_CODAMED
									lExist := .T.
									Exit
								EndIf
								DbSelectArea( "RHM" )
								DbSkip()
			    			EndDo

			    			// Verificar se o cabecalho existe //
   							DbSelectArea( "RHK" )
							DbSetOrder( 1 )
							DbSeek( SRA->RA_FILIAL+SRA->RA_MAT+"1"+cCodFor, .F. )
							lFatherExist := .F.
							While !Eof() .and. RHK->RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR == SRA->RA_FILIAL+SRA->RA_MAT+"1"+cCodFor
								If RHK->RHK_TPPLAN == SRB->RB_TIPAMED .And. RHK->RHK_PLANO == SRB->RB_CODAMED
									lFatherExist := .T.
									Exit
								EndIf
								DbSelectArea("RHK")
								DbSkip()
							EndDo
							If !lFatherExist
								RHK->( RecLock( "RHK" , .T. ) )
								cPD		:= aCodFol[049,1]		//-- Assistencia Medica
			    				fGravaRHK( "1", cCodFor, SRB->RB_TIPAMED, SRB->RB_CODAMED, cPD, cPDMed, cFolMes )
			    				RHK->( MsUnLock() )
							EndIf

			    			If lExist 
			    				RHM->( RecLock( "RHM" , .F. ) )
			    			Else
			    				RHM->( RecLock( "RHM" , .T. ) )
			    			EndIf
			    			fGravRHM("1", cCodFor, SRB->RB_TIPAMED, SRB->RB_CODAMED, Substr(cPerIni,5,2)+Substr(cPerIni,1,4), Substr(cPerFim,5,2)+Substr(cPerFim,1,4))
						    RHM->( MsUnLock() )
			    		EndIf
			    	EndIf
			    EndIf

				// Tratamento para Assistencia Odontologica
			    If !Empty(SRB->RB_ASODONT) .And. !Empty( SRB->RB_TPASODO )
			    	cPerIni := Substr(DtoS( SRB->RB_DTINIAO ),1,6)
			    	cPerFim := Substr(DtoS( SRB->RB_DTFIMAO ),1,6)
			    	
			    	If Empty( cPerIni )
			    		cPerIni := cFolMes 
			    	EndIf

					If SRB->RB_TPASODO == "1"
						cTab := "S013"
					Else
						cTab := "S014"
					EndIf

					nLine := aScan( aPlanos, { |x| x[1] == cTab .and. x[3] == SRB->RB_ASODONT .and. x[4] == cFilPlan } )
					If nLine > 0 
						cCodFor := aPlanos[nLine, 2] 
					Else
						Aadd( aLog[1], SRA->RA_FILIAL + "-" + SRA->RA_MAT + "  " + SRB->RB_COD + "   -   " + "Nao foi localizado o Codigo do Fornecedor do Plano As. Odontol.: " + SRB->RB_ASODONT )
						DbSelectArea( "SRB" )
						DbSkip()
						Loop
					EndIf

					// Verificar se pertence a Dependente ou a Agregado
					lDepend := .F.
					If SRB->RB_GRAUPAR <> "O"
					    lDepend := .T.
					EndIf
											
                    // Verificar se o Plano ja expirou
                    lHist := .F.
			    	If !Empty(cPerFim) .and. cPerFim < cFolMes
			    		lHist := .T.
			    	EndIf

			    	If lDepend
			    		If lHist 
			    			DbSelectArea( "RHN" )
			    			DbSetOrder(1)
			    			DbSeek( SRA->RA_FILIAL + SRA->RA_MAT + DtoS(dDataBase), .F. )
			    			If !Eof()
			    				RHN->( RecLock( "RHN" , .F. ) )
			    			Else 
			    				RHN->( RecLock( "RHN" , .T. ) )
			    			EndIf
			    	 		fGravaHist("2", "", "2", cCodFor, SRB->RB_TPASODO, SRB->RB_ASODONT, Substr(cPerIni,5,2)+Substr(cPerIni,1,4), Substr(cPerFim,5,2)+Substr(cPerFim,1,4))
			    	 		RHN->( MsUnLock() )
			    		Else
			    			DbSelectArea( "RHL" )
			    			DbSetOrder( 1 )
			    			DbSeek( SRA->RA_FILIAL + SRA->RA_MAT + "2" + cCodFor + SRB->RB_COD, .F. )
			    			lExist := .F.
			    			While !Eof() .and. RHL->RHL_FILIAL + RHL->RHL_MAT + RHL->RHL_TPFORN + RHL->RHL_CODFOR + RHL->RHL_CODIGO == SRB->RB_FILIAL + SRB->RB_MAT + "2" + cCodFor + SRB->RB_COD

								If RHL->RHL_TPPLAN == SRB->RB_TPASODO .AND. RHL->RHL_PLANO == SRB->RB_ASODONT
									lExist := .T.
									Exit
								EndIf
								DbSelectArea( "RHL" )
								DbSkip()			    			
			    			EndDo
			    			
			    			// Verificar se o cabecalho existe //
   							DbSelectArea( "RHK" )
							DbSetOrder( 1 )
							DbSeek( SRA->RA_FILIAL+SRA->RA_MAT+"2"+cCodFor, .F. )
							lFatherExist := .F.
							While !Eof() .and. RHK->(RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR) == SRA->RA_FILIAL+SRA->RA_MAT+"2"+cCodFor
								If RHK->RHK_TPPLAN == SRB->RB_TPASODO .And. RHK->RHK_PLANO == SRB->RB_ASODONT
									lFatherExist := .T.
									Exit
								EndIf
								DbSelectArea("RHK")
								DbSkip()
							EndDo
							If !lFatherExist
								RHK->( RecLock( "RHK" , .T. ) )
								cPD		:= aCodFol[714,1]		//-- Desconto Assist.Odontologica Titular
			    				fGravaRHK( "2", cCodFor, SRB->RB_TPASODO, SRB->RB_ASODONT, cPD, cPDOdo, cFolMes )
			    				RHK->( MsUnLock() )
							EndIf
							
			    			If lExist 
			    				RHL->( RecLock( "RHL" , .F. ) )
			    			Else
			    				RHL->( RecLock( "RHL" , .T. ) )
			    			EndIf
			    			fGravRHL( "2", cCodFor, SRB->RB_TPASODO, SRB->RB_ASODONT, Substr(cPerIni,5,2)+Substr(cPerIni,1,4), Substr(cPerFim,5,2)+Substr(cPerFim,1,4))
						    RHL->( MsUnLock() )
			    		EndIf
			    	Else
			    		If lHist 
			    			DbSelectArea( "RHN" )
			    			DbSetOrder(1)
			    			DbSeek( SRA->RA_FILIAL + SRA->RA_MAT + DtoS(dDataBase), .F. )
			    			If !Eof()
			    				RHN->( RecLock( "RHN" , .F. ) )
			    			Else 
			    				RHN->( RecLock( "RHN" , .T. ) )
			    			EndIf
			    	 		fGravaHist("2", SRB->RB_NOME, "2", cCodFor, SRB->RB_TPASODO, SRB->RB_ASODONT, Substr(cPerIni,5,2)+Substr(cPerIni,1,4), Substr(cPerFim,5,2)+Substr(cPerFim,1,4))
			    	 		RHN->( MsUnLock() )
			    		Else
			    			DbSelectArea( "RHM" )
			    			DbSetOrder( 1 )
			    			DbSeek( SRA->RA_FILIAL + SRA->RA_MAT + "2" + cCodFor + SRB->RB_COD, .F. )
			    			lExist := .F.
			    			While !Eof() .and. RHM->RHM_FILIAL + RHM->RHM_MAT + RHM->RHM_TPFORN + RHM->RHM_CODFOR + RHM->RHM_CODIGO == SRB->RB_FILIAL + SRB->RB_MAT + "2" + cCodFor + SRB->RB_COD

								If RHM->RHM_TPPLAN == SRB->RB_TPASODO .AND. RHM->RHM_PLANO == SRB->RB_ASODONT
									lExist := .T.
									Exit
								EndIf
								DbSelectArea( "RHM" )
								DbSkip()
			    			EndDo
			    			
			    			// Verificar se o cabecalho existe //
   							DbSelectArea( "RHK" )
							DbSetOrder( 1 )
							DbSeek( SRA->RA_FILIAL+SRA->RA_MAT+"2"+cCodFor, .F. )
							lFatherExist := .F.
							While !Eof() .and. RHK->(RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR) == SRA->RA_FILIAL+SRA->RA_MAT+"2"+cCodFor
								If RHK->RHK_TPPLAN == SRB->RB_TPASODO .And. RHK->RHK_PLANO == SRB->RB_ASODONT
									lFatherExist := .T.
									Exit
								EndIf
								DbSelectArea("RHK")
								DbSkip()
							EndDo
							If !lFatherExist
								RHK->( RecLock( "RHK" , .T. ) )
								cPD		:= aCodFol[714,1]		//-- Desconto Assist.Odontologica Titular
			    				fGravaRHK( "2", cCodFor, SRB->RB_TPASODO, SRB->RB_ASODONT, cPD, cPDOdo, cFolMes )
			    				RHK->( MsUnLock() )
							EndIf

			    			If lExist 
			    				RHM->( RecLock( "RHM" , .F. ) )
			    			Else
			    				RHM->( RecLock( "RHM" , .T. ) )
			    			EndIf
			    			fGravRHM("2", cCodFor, SRB->RB_TPASODO, SRB->RB_ASODONT, Substr(cPerIni,5,2)+Substr(cPerIni,1,4), Substr(cPerFim,5,2)+Substr(cPerFim,1,4))
						    RHM->( MsUnLock() )
			    		EndIf
			    	EndIf
			    EndIf

				DbSelectArea( "SRB" )
				DbSkip()
			EndDo
	
			nCountfun++
			DbSelectArea( "SRA" )
			DbSkip()	
		EndDo
		
		Aadd( aLog[3], "Empresa: " + SM0->M0_CODIGO + "  " + Substr(SM0->M0_NOME,1,20) + "  Funcionarios: " + Str(nCountfun,6,0))

		cCodEmp := SM0->M0_CODIGO
	
		RpcClearEnv()
		OpenSm0Excl()
	Next nA

	RestARea(aArea)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fGravaRHK    ³ Autor ³ Generico            ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar os registros dos Planos de Saude                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function fGravaRHK(cTpForn, cCodFor, cTpPlan, cCodPlan, cPD, cPDDAgr, cFolMes)
     
	RHK->RHK_FILIAL := SRA->RA_FILIAL
	RHK->RHK_MAT	:= SRA->RA_MAT
	RHK->RHK_TPFORN	:= cTpForn
	RHK->RHK_CODFOR	:= cCodFor
	RHK->RHK_TPPLAN	:= cTpPlan
	RHK->RHK_PLANO	:= cCodPlan
	RHK->RHK_PD		:= cPD
	RHK->RHK_PDDAGR	:= cPDDAgr
	RHK->RHK_PERINI	:= Substr(cFolMes,5,2)+Substr(cFolMes,1,4)
	
Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fGravRHL     ³ Autor ³ Generico            ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar os registros dos Planos de Saude                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function fGravRHL(cTpForn, cCodFor, cTpPlan, cCodPlan, cPerIni, cPerFim)
     
	RHL->RHL_FILIAL := SRA->RA_FILIAL
	RHL->RHL_MAT	:= SRA->RA_MAT
	RHL->RHL_TPFORN	:= cTpForn
	RHL->RHL_CODFOR	:= cCodFor
	RHL->RHL_CODIGO := SRB->RB_COD
	RHL->RHL_TPPLAN	:= cTpPlan
	RHL->RHL_PLANO	:= cCodPlan
	RHL->RHL_PERINI	:= cPerIni
	RHL->RHL_PERFIM := cPerFim
	
Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³fGravRHM     ³ Autor ³ Generico            ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar os registros dos Planos de Saude                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function fGravRHM(cTpForn, cCodFor, cTpPlan, cCodPlan, cPerIni, cPerFim)
     
	RHM->RHM_FILIAL 	:= SRA->RA_FILIAL
	RHM->RHM_MAT		:= SRA->RA_MAT
	RHM->RHM_TPFORN		:= cTpForn
	RHM->RHM_CODFOR		:= cCodFor
	RHM->RHM_CODIGO 	:= SRB->RB_COD
	RHM->RHM_NOME		:= SRB->RB_NOME
	RHM->RHM_CPF		:= SRB->RB_CIC
	RHM->RHM_DTNASC		:= SRB->RB_DTNASC
	RHM->RHM_TPPLAN		:= cTpPlan
	RHM->RHM_PLANO		:= cCodPlan
	RHM->RHM_PERINI		:= cPerIni
	RHM->RHM_PERFIM 	:= cPerFim
	
Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fGravaHist   ³ Autor ³ Generico            ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar os Historicos de Planos de Saude                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function fGravaHist(cOrigem, cNome, cTpForn, cCodFor, cTpPlan, cCodPlan, cPerIni, cPerFim)
	
	RHN->RHN_FILIAL		:= SRA->RA_FILIAL
	RHN->RHN_MAT		:= SRA->RA_MAT
	RHN->RHN_DATA		:= dDataBase
	RHN->RHN_OPERAC		:= "1"
	RHN->RHN_ORIGEM 	:= cOrigem
	RHN->RHN_CODIGO 	:= SRB->RB_COD
	RHN->RHN_NOME		:= cNome
	RHN->RHN_TPFORN 	:= cTpForn
	RHN->RHN_CODFOR 	:= cCodFor
	RHN->RHN_TPPLAN		:= cTpPlan
	RHN->RHN_PLANO		:= cCodPlan
	RHN->RHN_TPALT		:= '04'
	RHN->RHN_PERINI		:= cPerIni
	RHN->RHN_PERFIM		:= cPerFim

Return( .T. )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fVldSRV      ³ Autor ³ Generico            ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da Verba                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function fVldSRV()
Local lRet := .F.

lRet := ExistCpo("SRV")
If lRet 
	If cPDOdo == cPDMed
		MsgInfo( "As Verbas devem ser diferentes entre Medica e Odontologica!" )
		lRet := .F.
	EndIf 
Else
	MsgInfo( "Verba não cadastrada!" )
EndIf

Return( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fGetPDAMO	   ³ Autor ³ Generico            ³ Data ³13/11/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tela para solicitar verba                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function fGetPDAMO(cDescTit)
Local oDlg		:= Nil
Local oBtnOk	:= Nil
Local oFont		:= Nil 
Local aArea		:= GetArea()

Local lPD		:= .F.

//Seta variavel __cUserID como se fosse administrador para nao dar erro
//Como o compatibilizador nao possui login, essa variavel nunca ira vir com conteudo
Private __cUserID := "000000" 

DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
DEFINE MSDIALOG oDlg FROM 00,00 TO 180,440 PIXEL TITLE OemToAnsi("Parâmetros") + " - " + cDescTit //"Módulos"

	@ 60,05 BUTTON oBtnOk Prompt "Confirmar" SIZE 45 ,10   FONT oDlg:oFont ACTION (nOpc := 1, oDlg:End()) OF oDlg PIXEL //"OK"

	@05,005 SAY OemToAnsi("Verb Dep/Agr Ass.Medica: ") SIZE 085,010 OF PIXEL OF oDlg FONT oDlg:oFont
	@05,090 MSGET cPDMed SIZE 060,007 OF oDlg PIXEL FONT oDlg:oFont F3 "SRV" VALID fVldSRV()

	@20,005 SAY OemToAnsi("Verba Dep/Agr Ass.Odontol: ") SIZE 085,010 OF PIXEL OF oDlg FONT oDlg:oFont
	@20,090 MSGET cPDOdo SIZE 060,007 OF oDlg PIXEL FONT oDlg:oFont F3 "SRV" VALID fVldSRV()

	oDlg:lEscClose := .F.

ACTIVATE MSDIALOG oDlg CENTERED

// Carregar somente na 1a. empresa ou se a verba nao existir
DbSelectArea( "SRV" )
DbSetOrder( 1 )
If ( lPD := DbSeek( SM0->M0_CODFIL + cPDMed, .F. ) )
	lPD := DbSeek( SM0->M0_CODFIL + cPDOdo, .F. )
EndIf

RestARea( aArea )

Return( lPD )
