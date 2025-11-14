#INCLUDE "WMSR290.CH"  
#DEFINE CHRCOMP If(aReturn[4]==1,15,18)

//----------------------------------------------------------
/*/{Protheus.doc} WMSR290
Impressao Servico X Tarefa X Atividade pendentes/executados.

@author  Felipe Nunes Toledo
@version	P11
@since   12/06/06
/*/
//----------------------------------------------------------
Function WMSR290()
Local oReport
	If !SuperGetMV("MV_WMSNEW", .F., .F.)
		Return DLGR290()
	EndIf	
	AjustaSX1()	
	// Interface de impressao                                                   
	oReport:= ReportDef()
	oReport:PrintDialog()
Return NIL
//-----------------------------------------------------------------------
// Definições do relatório
//-----------------------------------------------------------------------
Static Function ReportDef()
Local oReport
Local oSection
Private cAliasD12
	//-----------------------------------------------------------------------
	// Criacao do componente de impressao                                       
	//                                                                          
	// TReport():New                                                            
	// ExpC1 : Nome do relatorio                                                
	// ExpC2 : Titulo                                                           
	// ExpC3 : Pergunte                                                         
	// ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao   
	// ExpC5 : Descricao                                                        
	//                                                                          
	//-----------------------------------------------------------------------
	oReport:= TReport():New("WMSR290",OemToAnsi(STR0001),"DLR290", {|oReport| ReportPrint(oReport)},OemToAnsi(STR0002)+" "+OemToAnsi(STR0003)+" "+(STR0004)) //##"Servicos Pendentes / Executados - Relacao com Servicos X Tarefas X Atividades pendentes e /ou executados. Os itens serao filtrados de acordo com os parametros utilizados pelo usuario."
	oReport:SetLandscape() //Define a orientacao de pagina do relatorio como paisagem.
	
	//-----------------------------------------------------------------------
	//  Verifica as perguntas selecionadas - DLR290                   
	//-----------------------------------------------------------------------
	//  Variaveis utilizadas para parametros                          
	//  mv_par01     // De Servico                                    
	//  mv_par02     // Ate Servico				                        
	//  mv_par03     // De Tarefa									       
	//  mv_par04     // Ate Tarefa                                    
	//  mv_par05     // Ate Recurso                                   
	//  mv_par06     // De Atividade                                  
	//  mv_par07     // Ate Atividade                                 
	//  mv_par08     // De Documento                                  
	//  mv_par09     // Ate Documento                                 
	//  mv_par10     // De Serie                                      
	//  mv_par11     // Imprime Itens                                 
	//-----------------------------------------------------------------------	
	Pergunte(oReport:uParam,.F.)
	//-----------------------------------------------------------------------
	// Criacao da secao utilizada pelo relatorio                                
	//                                                                          
	// TRSection():New                                                          
	// ExpO1 : Objeto TReport que a secao pertence                              
	// ExpC2 : Descricao da seçao                                               
	// ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela    
	//         sera considerada como principal para a seção.                    
	// ExpA4 : Array com as Ordens do relatório                                 
	// ExpL5 : Carrega campos do SX3 como celulas                               
	//         Default : False                                                  
	// ExpL6 : Carrega ordens do Sindex                                         
	//         Default : False                                                  
	//-----------------------------------------------------------------------
	//  Sessao 1 (oSection)                                           
	//-----------------------------------------------------------------------
	oSection := TRSection():New(oReport,STR0011,{"D12"}) // Movimentos por endereco
	oSection:SetHeaderPage()
	
	TRCell():New(oSection,'D12_DOC'	 	,'D12',STR0012,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // Docto
	TRCell():New(oSection,'D12_SERIE'  ,'D12',/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,'D12_PRODUT'	,'D12',/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,'D12_LOCORI' ,'D12',STR0013,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // Arm
	TRCell():New(oSection,'D12_QTDMOV' ,'D12',/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,'cUM'   		,'SB1',STR0014,PesqPict("SB1","B1_UM"),/*Tamanho*/,/*lPixel*/,{|| If(SB5->B5_UMIND=='2',SB1->B1_SEGUM,SB1->B1_UM)}) // UM"
	TRCell():New(oSection,'D12_LOTECT'	,'D12',/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,'D12_NUMLOT'	,'D12',/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,'D12_SERVIC'	,'D12',STR0015,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // Serv
	TRCell():New(oSection,'X5_DESCRI' 	,'SX5',/*Titulo*/,PesqPict("D12","D12_DESSER",23),15,/*lPixel*/,{|| Posicione("SX5",1,xFilial("SX5")+"L4"+(cAliasD12)->D12_SERVIC,"X5_DESCRI") })// Descricao do Servico
	TRCell():New(oSection,'D12_TAREFA' ,'D12',STR0016,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // Tarefa
	TRCell():New(oSection,'X5_DESCRI' 	,'D12',/*Titulo*/,PesqPict("D12","D12_DESTAR",23),15,/*lPixel*/,{|| Posicione("SX5",1,xFilial("SX5")+"L2"+(cAliasD12)->D12_TAREFA,"X5_DESCRI") }) // Descricao da Tarefa
	TRCell():New(oSection,'D12_ATIVID' ,'D12',STR0017,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // Ativ
	TRCell():New(oSection,'X5_DESCRI' 	,'D12',/*Titulo*/,PesqPict("D12","D12_DESATI",23),15,/*lPixel*/,{|| Posicione("SX5",1,xFilial("SX5")+"L3"+(cAliasD12)->D12_ATIVID,"X5_DESCRI") }) // Descricao da Atividade
	TRCell():New(oSection,'D12_RECHUM' ,'D12',STR0018,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // Rec.Hum
	TRCell():New(oSection,'D12_RECFIS' ,'D12',STR0019,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // Rec.Fis
	TRCell():New(oSection,'ESTORI' 		,'D12',STR0020,PesqPict("SBE","BE_ESTFIS",6),/*Tamanho*/,/*lPixel*/,{ || Posicione("SBE",1,xFilial("SBE")+(cAliasD12)->(D12_LOCORI+D12_ENDORI),"BE_ESTFIS") }) // Est.Fis"
	TRCell():New(oSection,'D12_ENDORI' ,'D12',/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,'ESTDES' 		,'D12',STR0021,PesqPict("SBE","BE_ESTFIS",6),/*Tamanho*/,/*lPixel*/,{ || Posicione("SBE",1,xFilial("SBE")+(cAliasD12)->(D12_LOCDES+D12_ENDDES),"BE_ESTFIS") }) // Est.Des"
	TRCell():New(oSection,'D12_ENDDES' ,'D12',/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
Return(oReport)
//----------------------------------------------------------------------
// Impressão do relatório
//----------------------------------------------------------------------
Static Function ReportPrint(oReport)
Local oSection  := oReport:Section(1)
Local cWhere
Local cOrderBy
Local cCondicao:="",cChave :="" // Utilizados na filtragem do arquivo
	// Transforma parametros Range em expressao SQL                             
	MakeSqlExpr(oReport:uParam)
	// Query do relatorio da secao 1                                            
	oSection:BeginQuery()
	
	cAliasD12 := GetNextAlias()
	
	cWhere := "%"
	IF mv_par11 == 1
		cWhere += " D12_HORFIM = '"+Criavar("D12_HORFIM",.F.)+"' AND "
	ElseIF mv_par11 == 2
		cWhere += " D12_HORFIM <> '"+Criavar("D12_HORFIM",.F.)+"' AND "
	Else
		cWhere += ""
	EndIF
	cWhere += "%"
	
	cOrderBy := "%"
	cOrderBy += " D12_DOC,D12_SERIE,D12_PRODUT,D12_LOCORI,D12_LOTECT,D12_NUMLOT,D12_SERVIC,D12_ORDTAR,D12_ORDATI "
	cOrderBy += "%"
	
	BeginSql Alias cAliasD12	
		SELECT D12.*		
		FROM %table:D12% D12		
		WHERE D12_FILIAL   = %xFilial:D12%	AND
			  D12_SERVIC   >= %Exp:mv_par01%	AND
		 	  D12_SERVIC   <= %Exp:mv_par02%	AND
		 	  D12_TAREFA   >= %Exp:mv_par03%	AND
		 	  D12_TAREFA   <= %Exp:mv_par04%	AND
		 	  D12_ATIVID   >= %Exp:mv_par05%	AND
		 	  D12_ATIVID   <= %Exp:mv_par06%	AND
			  D12_DOC      >= %Exp:mv_par07%	AND
			  D12_DOC      <= %Exp:mv_par08%	AND
			  D12_SERIE    >= %Exp:mv_par09%	AND
			  D12_SERIE    <= %Exp:mv_par10%	AND
			  %Exp:cWhere%
			  D12.%NotDel%		
		ORDER BY %Exp:cOrderBy%	
	EndSql	
	oSection:EndQuery()	
	// Posicionamento das tabelas 
	TRPosition():New(oSection,"SB1",1,{|| xFilial("SB1")+(cAliasD12)->D12_PRODUT })
	TRPosition():New(oSection,"SB5",1,{|| xFilial("SB5")+(cAliasD12)->D12_PRODUT })		
	// Inicio da impressao do relatorio 
	oReport:Section(1):Print()
Return NIL
//------------------------------------------------------------------------
// AjustaSX1
//------------------------------------------------------------------------
Static Function AjustaSX1()
Local cPerg      := "DLR290"
Local nTamSX1    := Len(SX1->X1_GRUPO)
Local nTam       := TamSx3("D12_DOC")[1]
Local aHelpPor01 := {'Servico inicial para seleção dos       ', 'movimentos de WMS.        '}
Local aHelpEsp01 := {'Servicio inicial para selección        ', 'de los movimientos de WMS.'}
Local aHelpEng01 := {'Initial service to select the          ', 'WMS movements.            '}
Local aHelpPor02 := {'Servico final para seleção dos         ', 'movimentos de WMS.        '}
Local aHelpEsp02 := {'Servicio final para selección          ', 'de los movimientos de WMS.'}
Local aHelpEng02 := {'Final service to select the            ', 'WMS movements.            '}
Local aHelpPor03 := {'Tarefa inicial para seleção dos        ', 'movimentos de WMS.        '}
Local aHelpEsp03 := {'Tarea inicial para selección           ', 'de los movimientos de WMS.'}
Local aHelpEng03 := {'Initial task to select the             ', 'WMS movements.            '}
Local aHelpPor04 := {'Tarefa final para seleção dos          ', 'movimentos de WMS.        '}
Local aHelpEsp04 := {'Tarea final para selección             ', 'de los movimientos de WMS.'}
Local aHelpEng04 := {'Final task to select the               ', 'WMS movements.            '}
Local aHelpPor05 := {'Atividade inicial para seleção dos     ', 'movimentos de WMS.        '}
Local aHelpEsp05 := {'Actividade inicial para selección      ', 'de los movimientos de WMS.'}
Local aHelpEng05 := {'Initial Activity to select the         ', 'WMS movements.            '}
Local aHelpPor06 := {'Atividade final para seleção dos       ', 'movimentos de WMS.        '}
Local aHelpEsp06 := {'Actividade final para selección        ', 'de los movimientos de WMS.'}
Local aHelpEng06 := {'Final Activity to select the           ', 'WMS movements.            '}
Local aHelpPor07 := {'Documento inicial para seleção dos     ', 'movimentos de WMS.        '}
Local aHelpEsp07 := {'Documento inicial para selección       ', 'de los movimientos de WMS.'}
Local aHelpEng07 := {'Initial document to select the         ', 'WMS movements.            '}
Local aHelpPor08 := {'Documento final para seleção dos       ', 'movimentos de WMS.        '}
Local aHelpEsp08 := {'Documento final para selección         ', 'de los movimientos de WMS.'}
Local aHelpEng08 := {'Final document to select the           ', 'WMS movements.            '}
Local aHelpPor09 := {'Serie Inicial a ser considerada na     ', 'filtragem dos             ', 'Servicos/Tarefas/Atividades '}
Local aHelpEsp09 := {'Serie Inicial que se considerara en la ', 'filtracion de los         ', 'Servicios/Tareas/Actividades'}
Local aHelpEng09 := {'Initial Series to be considered in the ', 'filtering of the          ', 'Services/Tasks/Activities   '}
Local aHelpPor10 := {'Serie Final a ser considerada na       ', 'filtragem dos             ', 'Servicos/Tarefas/Atividades '}
Local aHelpEsp10 := {'Serie Final que se considerara en la   ', 'filtracion de los         ', 'Servicios/Tareas/Actividades'}
Local aHelpEng10 := {'Final Series to be considered in the   ', 'filtering of the          ', 'Services/Tasks/Activities   '}
Local aHelpPor11 := {'Informe se deseja imprimir itens:      ', 'nao apontados, apontados ou ambos.'}
Local aHelpEsp11 := {'Informe si desea imprimir Itemes:      ', 'no apuntados, apuntados o ambos.  '}
Local aHelpEng11 := {'Enter if you want to print the Items:  ', 'not annotated, annotated or both. '}
// Inclui perguntas PORTUGUES ESPANHOL INGLES
PutSx1(cPerg,"01","De Servico"   ,"De Servicio"   ,"From Service" ,"mv_ch1","C",3,0,0,"G","","","","","mv_par01","","","","","","","")
PutSx1(cPerg,"02","Ate Servico"  ,"A  Servicio"   ,"To Service"   ,"mv_ch2","C",3,0,0,"G","","","","","mv_par02","","","","","","","")
PutSx1(cPerg,"03","De Tarefa"    ,"De Tarea"      ,"From Task"    ,"mv_ch3","C",3,0,0,"G","","","","","mv_par03","","","","","","","")
PutSx1(cPerg,"04","Ate Tarefa"   ,"A   Tarea"     ,"To Task"      ,"mv_ch4","C",3,0,0,"G","","","","","mv_par04","","","","","","","")
PutSx1(cPerg,"05","De Atividade" ,"De Actividad"  ,"From Activity","mv_ch5","C",3,0,0,"G","","","","","mv_par05","","","","","","","")
PutSx1(cPerg,"06","Ate Atividade","A  Actividad"  ,"To Activity"  ,"mv_ch6","C",3,0,0,"G","","","","","mv_par06","","","","","","","")
PutSx1(cPerg,"07","De Documento" ,"De Documento"  ,"From Document","mv_ch7","C",6,0,0,"G","","","","","mv_par07","","","","","","","")
PutSx1(cPerg,"08","Ate Documento","A  Documento"  ,"To Document"  ,"mv_ch8","C",6,0,0,"G","","","","","mv_par08","","","","","","","")
PutSx1(cPerg,"09","De Serie"     ,"De Serie"      ,"From Series"  ,"mv_ch9","C",3,0,0,"G","","","","","mv_par09","","","","","","","")
PutSx1(cPerg,"10","Ate Serie"    ,"A  Serie"      ,"To Series"    ,"mv_cha","C",3,0,0,"G","","","","","mv_par10","","","","","","","")
PutSx1(cPerg,"11","Imprime Itens","Imprime Itemes","Print Items"  ,"mv_chb","N",1,0,1,"C","","","","","mv_par11","Nao Apontados","No Apuntados","Not Annotated","","Apontados","Apuntados","Annotated","Ambos","Ambos","Both")
// Incluir Help
PutSX1Help("P."+cPerg+"01.",aHelpPor01,aHelpEng01,aHelpEsp01)
PutSX1Help("P."+cPerg+"02.",aHelpPor02,aHelpEng02,aHelpEsp02)
PutSX1Help("P."+cPerg+"03.",aHelpPor03,aHelpEng03,aHelpEsp03)
PutSX1Help("P."+cPerg+"04.",aHelpPor04,aHelpEng04,aHelpEsp04)
PutSX1Help("P."+cPerg+"05.",aHelpPor05,aHelpEng05,aHelpEsp05)
PutSX1Help("P."+cPerg+"06.",aHelpPor06,aHelpEng06,aHelpEsp06)
PutSX1Help("P."+cPerg+"07.",aHelpPor07,aHelpEng07,aHelpEsp07)
PutSX1Help("P."+cPerg+"08.",aHelpPor08,aHelpEng08,aHelpEsp08)
PutSX1Help("P."+cPerg+"09.",aHelpPor09,aHelpEng09,aHelpEsp09)
PutSX1Help("P."+cPerg+"10.",aHelpPor10,aHelpEng10,aHelpEsp10)
PutSX1Help("P."+cPerg+"11.",aHelpPor11,aHelpEng11,aHelpEsp11)
	// Verifica se a pergunta 07 esta atualizada
	If	SX1->(MsSeek(PADR(cPerg,nTamSX1)+'07', .F.) .And. X1_TAMANHO <> nTam)
		Reclock('SX1', .F.)
		SX1->X1_TAMANHO := nTam
		MsUnlock()
	EndIf
	// Verifica se a pergunta 08 esta atualizada
	If	SX1->(MsSeek(PADR(cPerg,nTamSX1)+'08', .F.) .And. X1_TAMANHO <> nTam)
		Reclock('SX1', .F.)
		SX1->X1_TAMANHO := nTam
		MsUnlock()
	EndIf
Return Nil
