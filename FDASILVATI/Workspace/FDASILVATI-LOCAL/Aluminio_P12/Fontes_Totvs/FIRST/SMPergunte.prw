#Include 'Protheus.ch' 
#Include 'SDIC.CH'

Function SMPergunte(cPerg, aHelps, lLoad)
Local aPerg := {}
Local nAux
Default lLoad := .T.

If cPerg == "M2M040"
	aAdd(aPerg, {cPerg,"01","Visualiza LP       ?","Visualiza LP       ?","Visualiza LP       ?","mv_ch1","N",1,0,1,"C","","mv_par01","Não","No","No","","","Sim","Sim","Yes","","","","","","","","","","","","","","","","",""})
	aAdd(aPerg, {cPerg,"02","LP Default         ?","LP Default         ?","LP Default         ?","mv_ch2","C",3,0,0,"G","Vazio() .Or. (ExistCpo('CVA').And.FValLPAtiv(Mv_Par02,'1'))","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","VA1"})
	aAdd(aPerg, {cPerg,"03","Rec.Custo.Rep. Auto?","Rec.Custo.Rep. Auto?","Rec.Custo.Rep. Auto?","mv_ch3","N",1,0,1,"C","","mv_par03","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
	
	If aHelps != Nil
		Aadd(aHelps, "Visualiza Lançamento Padrão no documento de entrada.")
		Aadd(aHelps, "Lançamento padrão para o Documento de Entrada")
		Aadd(aHelps, "Recalculo automático do custo de reposição ao incluir um Documento de Entrada")
	EndIf
ElseIf cPerg == "M1C230" //Relatório de notas fiscais emitidas
	PergEmissao(cPerg, "01", "1", aPerg, .F.)
	PergCliente(cPerg, "03", "3", aPerg)
	PergProduto(cPerg, "05", "5", aPerg)
	PergGrpProd(cPerg, "07", "7", aPerg)
	PergLote(cPerg, "09", "9", aPerg) 
	aAdd(aPerg, {cPerg,"11","NF de venda        ?","NF de venda          ?","NF de venda        ?","mv_chb","N",1,0,1, "C","" ,"mv_par11","Sim","Sim","Sim","","","Nao","Nao","Nao","","","Ambos","Ambos","Ambos","","","","","","","","","","","",""})
	aAdd(aPerg, {cPerg,"12","Agrupar por        ?","Agrupar por          ?","Agrupar por        ?","mv_chc","N",1,0,1, "C","" ,"mv_par12","Cliente","Cliente","Cliente","","","Grupo Produto","Grupo Produto","Grupo Produto","","","Emissão","Emissão","Emissão","","","Não Agrupar","Não Agrupar","Não Agrupar","","","","","","",""})
	PergFilial(cPerg, "13", "d", aPerg, .T.)
	aAdd(aPerg, {cPerg,"16","Desconta Devolução ?","Desconta Devolução ?","Desconta Devolução ?","mv_chg","N",4,0,0, "C","" ,"mv_par16","Sim","Sim","Sim","","","Nao","Nao","Nao","","","","","","","","","","","","","","","","",""})
	aAdd(aPerg, {cPerg,"17","Exibe Desc/Desp    ?","Exibe Desc/Desp    ?","Exibe Desc/Desp    ?","mv_chh","N",4,0,0, "C","" ,"mv_par17","Nao","Nao","Nao","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
	aAdd(aPerg, {cPerg,"18","Detalha Vendedor 1 ?","Detalha Vendedor 1 ?","Detalha Vendedor 1 ?","mv_chi","N",1,0,1, "C","" ,"mv_par18","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
	aAdd(aPerg, {cPerg,"19","Detalha Vendedor 2 ?","Detalha Vendedor 2 ?","Detalha Vendedor 2 ?","mv_chj","N",1,0,1, "C","" ,"mv_par19","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
	aAdd(aPerg, {cPerg,"20","Detalha Vendedor 3 ?","Detalha Vendedor 3 ?","Detalha Vendedor 3 ?","mv_chk","N",1,0,1, "C","" ,"mv_par20","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
	aAdd(aPerg, {cPerg,"21","Lista os Itens     ?","Lista os Itens     ?","Lista os Itens     ?","mv_chl","N",1,0,1, "C","" ,"mv_par21","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""})
ElseIf cPerg == "M1C220"
	PergEmissao(cPerg, "01", "1", aPerg, .F.)
	PergCliente(cPerg, "03", "3", aPerg)
	PergProduto(cPerg, "05", "5", aPerg)
	PergGrpProd(cPerg, "07", "7", aPerg)
	PergLote(cPerg, "09", "9", aPerg)
	aAdd(aPerg, {cPerg,"11","NF de venda        ?","NF de venda          ?","NF de venda        ?","mv_chb","N",1,0,1, "C","" ,"mv_par11","Sim","Sim","Sim","","","Nao","Nao","Nao","","","Ambos","Ambos","Ambos","","","","","","","","","","","",""})
	PergFilial(cPerg, "12", "c", aPerg, .T.)
ElseIf cPerg == "M4C250"
	aAdd(aPerg, {cPerg,"01", "Pedido de Venda De?"	, "Pedido de Venda De?", "Pedido de Venda De?","mv_ch1","C",TamSx3("C5_NUM")[1]    ,0,0,"G","","mv_par01","","","",Space(TamSx3("C5_NUM")[1]),"","","","","","","","","","","","","","","","","","","","","REL"})
	aAdd(aPerg, {cPerg,"02", "Pedido de Venda Ate?"	, "Pedido de Venda Ate?", "Pedido de Venda Ate?","mv_ch2","C",TamSx3("C5_NUM")[1]    ,0,0,"G","","mv_par02","","","",Replicate("Z",TamSx3("C5_NUM")[1]),"","","","","","","","","","","","","","","","","","","","","REL"})
	aAdd(aPerg, {cPerg,"03", "Data De?"				, "Data De?", "Data De?","mv_ch3","D",TamSx3("C5_EMISSAO")[1],0,0,"G","","mv_par03","","","","01/01/14","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(aPerg, {cPerg,"04", "Data Ate?"			, "Data Ate?", "Data Ate?","mv_ch4","D",TamSx3("C5_EMISSAO")[1],0,0,"G","","mv_par04","","","","31/12/14","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(aPerg, {cPerg,"05", "Do Cliente?"			, "Do Cliente?", "Do Cliente?","mv_ch5","C",TamSx3("C5_PESSOA")[1] ,0,1,"G","","mv_par05","","","",Space(TamSx3("C5_PESSOA")[1]),"","","","","","","","","","","","","","","","","","","","","SAL"})
	aAdd(aPerg, {cPerg,"06", "Ate Cliente?"			, "Ate Cliente?", "Ate Cliente?","mv_ch6","C",TamSx3("C5_PESSOA")[1] ,0,1,"G","","mv_par06","","","",Replicate("Z",TamSx3("C5_PESSOA")[1]),"","","","","","","","","","","","","","","","","","","","","SAL"})
	aAdd(aPerg, {cPerg,"07", "Relação Estoque?"		, "Relação Estoque?", "Relação Estoque?","mv_ch7","C",1                      ,0,1,"C","","mv_par07","Prod com saldo","Prod com saldo","Prod com saldo","","","Prod sem saldo","Prod sem saldo","Prod sem saldo","","","Ambos","Ambos","Ambos","","","","","","","","","","","",""})
	aAdd(aPerg, {cPerg,"08", "Ordem?"				, "Ordem?", "Ordem?","mv_ch8","C",1                      ,0,1,"C","","mv_par08","Nº do Pedido","Nº do Pedido","Nº do Pedido","","","Dt da Emissão","Dt da Emissão","Dt da Emissão","","","","","","","","","","","","","","","","",""})
	aAdd(aPerg, {cPerg,"09", "Aglutina itens?"		, "Aglutina itens?"		, "Aglutina itens?"		,"mv_ch9","C",1                      ,0,1,"C","","mv_par09","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
ElseIf cPerg == "IMPENF"
	aAdd(aPerg, {cPerg,"01","De  Nota Fiscal    ?","De  Nota Fiscal       ?","De  Nota Fiscal      ?","mv_ch1","C",9,0,0,"G"," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
	aAdd(aPerg, {cPerg,"02","Até Nota Fiscal    ?","Ate Nota Fiscal       ?","Ate Nota Fiscal      ?","mv_ch2","C",9,0,0,"G"," ","mv_par02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
	aAdd(aPerg, {cPerg,"03","Série              ?","Serie                 ?","Series               ?","mv_ch3","C",3,0,0,"G"," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
	aAdd(aPerg, {cPerg,"04","Cliente de         ?","Cliente de            ?","Cliente de           ?","mv_ch4","C",6,0,0,"G"," ","mv_par04"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SAE"})
	aAdd(aPerg, {cPerg,"05","Cliente até        ?","Cliente até           ?","Cliente até          ?","mv_ch5","C",6,0,0,"G"," ","mv_par05"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SAE"})
	aAdd(aPerg, {cPerg,"06","Arquivo             ","Arquivo                ","Arquivo               ","mv_ch6","C",50,0,0,"G","","mv_par06"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
	aAdd(aPerg, {cPerg,"07","Considerar         ?","Considerar            ?","Considerar           ?","mv_ch7","N",1,0,1, "C","" ,"mv_par07","Qte. Volumes","Qte. Volumes","Qte. Volumes","","","Itens","Itens","Itens","","","Cód. Barras","Cód. Barras","Cód. Barras","","","","","","","","","","","",""})
	aAdd(aPerg, {cPerg,"08","Imprimir Argox     ?","Imprimir Argox        ?","Imprimir Argox       ?","mv_ch8","N",1,0,1, "C","" ,"mv_par08","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""})
ElseIf cPerg == "M4C030"
	PergProduto(cPerg, "01", "1", aPerg)
	PergDigit(cPerg, "03", "3", aPerg)
	Aadd(aPerg,{cPerg,"05","Lista os Itens     ?","¨Listar los Items  ?","List items         ?","mv_ch5","N",1,0,1,"C"," ","mv_par05","Sim","Si","Yes"," "," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
	PergCliente(cPerg, "06", "6", aPerg)
	PergNF(cPerg, "08", "8", aPerg, FieldDic("F2_DOC",SD_FSIZE,"SF2"), Padl("",FieldDic("F2_DOC",SD_FSIZE,"SF2"),"Z"))
	PergSerie(cPerg, "10", "A", aPerg)
	PergTES(cPerg, "12", "C", aPerg)
	PergCodCat(cPerg, "14", "E", aPerg)
	Aadd(aPerg,{cPerg, "16", "Mostra Devoluçao   ?","¨Mostra Devolucion ?","Show Devolution    ?","mv_chG","N",1,0,1,"C"," ","mv_par16","Sim","Si","Yes"," "," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})		
	Aadd(aPerg,{cPerg, "17", "Mostra Cancelado   ?","¨Mostra Cancelado  ?","Show Cancel        ?","mv_chH","N",1,0,1,"C"," ","mv_par17","Sim","Si","Yes"," "," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
	PergEmissao(cPerg, "18", "I", aPerg, .F.)
	PergFilial(cPerg, "20", "K", aPerg, .T.)
	Aadd(aPerg,{cPerg,"23","Imp. NF?            ","Imp. NF?            ","Imp. NF?            ","mv_chN","N",1,0,1,"C"," ","mv_par23","Todas","Todas","Todas"," "," ","Não Canceladas","Não Canceladas","Não Canceladas"," "," ","Canceladas","Canceladas","Canceladas"," "," "," "," "," "," "," "," "," "," "," ",""})
	Aadd(aPerg,{cPerg,"24","Organizar por       ","Organizar por       ","Organizar por       ","mv_chO","N",1,0,1,"C"," ","mv_par24","Nota Fiscal","Nota Fiscal","Nota Fiscal"," "," ","Dt. Emissão","Dt. Emissão","Dt. Emissão"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
ElseIf cPerg == "M1C040" //Relatório de Títulos A Receber
	Aadd(aPerg,{cPerg,"01","Ordenar por        ?","Ordenar por        ?","Ordenar por        ?","mv_ch1","N",1,0,1,"C","","mv_par01","Numero Titulo","Numero Titulo","Bill Number","","","Pessoa","Persona","Person","","","Categoria","Categoria","Category","","","Vencimento","Vencimiento","Due","","","Emissao","Emision","Issue","",""})
	PergEmissao(cPerg, "02", "2", aPerg, .F.)
	PergVenc(cPerg, "04", "4", aPerg)
	Aadd(aPerg,{cPerg,"06", "Qual moeda         ?", "Qual moeda         ?", "Qual moeda         ?","mv_ch6","N",1,0,1,"C","","mv_par06","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""})
	Aadd(aPerg,{cPerg,"07", "Outras Moedas      ?", "Outras Moedas      ?", "Outras Moedas      ?","mv_ch7","N",1,0,1,"C","","mv_par07","Converter","Convertir","Convert","","","Nao Imprimir","No Imprimir","Do Not Print","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"08", "Converter          ?", "Converter          ?", "Converter          ?","mv_ch8","N",1,0,2,"C","","mv_par08","Pela Data Base","Por Fch. Base","By Base Date","","","Pelo Vencimento","Por Vencimiento","By Due Date","","","","","","","","","","","","","","","","",""})
	PergCodCat(cPerg, "09", "9", aPerg)	
	PergFilOrig(cPerg, "11", "B", aPerg)
	Aadd(aPerg,{cPerg, "13", "Imprimir Obs       ?", "Imprimir Obs       ?", "Imprimir Obs       ?","mv_chd","N",1,0,1,"C","","mv_par13","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"14", "De Tipo            ?", "De Tipo            ?", "De Tipo            ?","mv_che","C",1,0,0,"G","","mv_par14","","",""," ","","","","","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"15", "Ate Tipo           ?", "Ate Tipo           ?", "Ate Tipo           ?","mv_chf","C",1,0,0,"G","","mv_par15","","","","Z","","","","","","","","","","","","","","","","","","","","",""})
	PergFilial(cPerg, "16", "G", aPerg, .T.)
	Aadd(aPerg,{cPerg,"19", "Agrupar por        ?", "Agrupar por        ?", "Agrupar por        ?","mv_chj","N",1,0,0,"C","","mv_par19","Não Agrupar","Não Agrupar","Não Agrupar","","","Vendedor","Vendedor","Vendedor","","","Banco","Banco","Banco","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"20","Filtrar Vendedor 1 ?","Filtrar Vendedor 1 ?","Filtrar Vendedor 1 ?","mv_chk","N",1,0,1, "C","" ,"mv_par20","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"21","Filtrar Vendedor 2 ?","Filtrar Vendedor 2 ?","Filtrar Vendedor 2 ?","mv_chl","N",1,0,1, "C","" ,"mv_par21","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"22","Filtrar Vendedor 3 ?","Filtrar Vendedor 3 ?","Filtrar Vendedor 3 ?","mv_chm","N",1,0,1, "C","" ,"mv_par22","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"23","Banco              ?","¨Banco             ?","Bank               ?","mv_chn","C",03,0,1,"G","","MV_PAR23","","","","   ","","","","","","","","","","","","","","","","","","","","","SA6"})
	Aadd(aPerg,{cPerg,"24","Agencia            ?","¨Agencia           ?","Branch             ?","mv_cho","C",05,0,1,"G","","MV_PAR24","","","","     ","","","","","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"25","Conta              ?","¨Cuenta            ?","Account            ?","mv_chp","C",10,0,1,"G","","MV_PAR25","","","","          ","","","","","","","","","","","","","","","","","","","","",""})
	PergSerie(cPerg, "26", "P", aPerg)
	Aadd(aPerg, {cPerg,"28","Imprimir títulos   ?","Imprimir títulos   ?","Imprimir títulos   ?","mv_cht","N",1,0,1,"C","","mv_par28","Normais","Normais","Normais","","","Comp./Abatimento","Comp./Abatimento","Comp./Abatimento","","","","","","","","","","","","","","","","",""} )	
ElseIf cPerg == "M1C180"
	Aadd(aPerg,{cPerg,"01","Agrupar por        ?","¨Agrupar por       ?","Group by           ?","mv_ch1","N",1,0,1,"C","","mv_par01","Pessoa","Pessoa","Pessoa","","","Vencimento","Vencimiento","Due","","","Banco/Conta","Banco/Conta","Banco/Conta","","","","","","","","","","","",""})	
	PergEmissao(cPerg, "02", "2", aPerg, .F.)
	PergVenc(cPerg, "04", "4", aPerg)	
	Aadd(aPerg,{cPerg, "06","Qual moeda         ?","¨Cual moneda       ?","Which currency     ?","mv_ch6","N",1,0,1,"C","","mv_par06","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""})
	Aadd(aPerg,{cPerg, "07","Outras Moedas      ?","¨Otras monedas     ?","Other currencies   ?","mv_ch7","N",1,0,1,"C","","mv_par07","Converter","Convertir","Convert","","","Nao Imprimir","No Imprimir","Do Not Print","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg, "08","Converter          ?","¨Convertir         ?","Convert            ?","mv_ch8","N",1,0,2,"C","","mv_par08","Pela Data Base","Por Fch. Base","By Base Date","","","Pelo Vencimento","Por Vencimiento","By Due Date","","","","","","","","","","","","","","","","",""})	
	PergCodCat(cPerg, "09", "9", aPerg)	
	PergFilOrig(cPerg, "11", "B", aPerg)	
	Aadd(aPerg,{cPerg, "13","Imprimir Obs       ?","¨Imprimir Obs      ?","Print Obs          ?","mv_chd","N",1,0,1,"C","","mv_par13","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg, "14","Da Pessoa          ?","¨De Vendedor       ?","From Sls.Represent.?","mv_che","C",6,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","SA1"})
	Aadd(aPerg,{cPerg, "15","Ate o Pessoa       ?","¨A Vendedor        ?","To Sales Represent.?","mv_chf","C",6,0,0,"G","","mv_par15","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA1"})
	Aadd(aPerg,{cPerg, "16","De Tipo            ?","¨De Tipo           ?","From Type          ?","mv_chg","C",1,0,0,"G","","mv_par16","","",""," ","","","","","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg, "17","Ate Tipo           ?","¨A Tipo            ?","To Type            ?","mv_chh","C",1,0,0,"G","","mv_par17","","","","Z","","","","","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg, "18","Imprimir dados bco ?","¨Imprimir dados bco?","Print bank data    ?","mv_chi","N",1,0,1,"C","","mv_par18","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""})
	PergFilial(cPerg, "19", "G", aPerg, .T.)		
	Aadd(aPerg,{cPerg,"22","Banco              ?","¨Banco             ?","Bank               ?","mv_chm","C",03,0,1,"G","","MV_PAR22","","","","   ","","","","","","","","","","","","","","","","","","","","","SA6"})
	Aadd(aPerg,{cPerg,"23","Agencia            ?","¨Agencia           ?","Branch             ?","mv_chn","C",05,0,1,"G","","MV_PAR23","","","","     ","","","","","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"24","Conta              ?","¨Cuenta            ?","Account            ?","mv_cho","C",10,0,1,"G","","MV_PAR24","","","","          ","","","","","","","","","","","","","","","","","","","","",""})
	PergSerie(cPerg, "25", "P", aPerg)
	Aadd(aPerg,{cPerg,"27","Exibe Total Geral ?","Exibe Total Geral ?","Exibe Total Geral ?","mv_chr","N",1,0,1,"C","","mv_par27","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"28","Filtrar Vendedor 1 ?","Filtrar Vendedor 1 ?","Filtrar Vendedor 1 ?","mv_chs","N",1,0,1, "C","" ,"mv_par28","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"29","Filtrar Vendedor 2 ?","Filtrar Vendedor 2 ?","Filtrar Vendedor 2 ?","mv_cht","N",1,0,1, "C","" ,"mv_par29","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"30","Filtrar Vendedor 3 ?","Filtrar Vendedor 3 ?","Filtrar Vendedor 3 ?","mv_chu","N",1,0,1, "C","" ,"mv_par30","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
ElseIf cPerg == "M4C260"
	PergEmissao(cPerg, "01", "1", aPerg, .F.)
	Aadd(aPerg,{cPerg,"03","Do Vendedor        ?","Do Vendedor        ?","Do Vendedor        ?","mv_ch3","C",6,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SAV"}) //'Do Vendedor         ?'
	Aadd(aPerg,{cPerg,"04","Ate Vendedor       ?","Ate Vendedor       ?","Ate Vendedor       ?","mv_ch4","C",6,0,0,"G","","mv_par04","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SAV"}) //'Ate Vendedor Ate         ?'
	Aadd(aPerg,{cPerg,"05","Abate Devolucao    ?","Abate Devolucao    ?","Abate Devolucao    ?","mv_ch5","N",1,0,1,"C","","mv_par05","Sim","Sim","Sim","Sim","","Nao","Nao","Nao","","","","","","","","","","","","","","","","",""}) //'Abate Devolucao    ?'
	Aadd(aPerg,{cPerg,"06","Exibe Clientes     ?","Exibe Clientes     ?","Exibe Clientes     ?","mv_ch6","N",1,0,2,"C","","mv_par06","Sim","Sim","Sim","Sim","","Nao","Nao","Nao","","","","","","","","","","","","","","","","",""}) //'Exibe Cliente      ?'
	Aadd(aPerg,{cPerg,"07","Exibe Complementos ?","Exibe Complementos ?","Exibe Complementos ?","mv_ch7","N",1,0,1,"C","","mv_par07","Nao","Nao","Nao","Nao","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""}) //Exibe Complementos ?
ElseIf cPerg == "M4C070"
	Aadd(aPerg, {cPerg, "01", "Data de            ?", "¨De Fecha          ?", "From Date          ?", "mv_ch1", "D", 8, 0, 0, "G", " ", "mv_par01", " ", " ", " ", "'01/01/04'", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " "})
	Aadd(aPerg, {cPerg, "02", "Data ate           ?", "¨A  Fecha          ?", "To Date            ?", "mv_ch2", "D", 8, 0, 0, "G", " ", "mv_par02", " ", " ", " ", "'31/12/05'", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " "})
	Aadd(aPerg, {cPerg, "03", "Vendedor de        ?", "¨De Producto       ?", "From Product       ?", "mv_ch3", "C", 15, 0, 0, "G", " ", "mv_par03", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", "SAV"})
	Aadd(aPerg, {cPerg, "04", "Vendedor ate       ?", "¨A  Producto       ?", "To Product         ?", "mv_ch4", "C", 15, 0, 0, "G", " ", "mv_par04", " ", " ", " ", "ZZZZZZ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", "SAV"})
	Aadd(aPerg, {cPerg, "05", "Produto de         ?", "¨De Producto       ?", "From Product       ?", "mv_ch5", "C", 15, 0, 0, "G", " ", "mv_par05", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", "SB1"})
	Aadd(aPerg, {cPerg, "06", "Produto ate        ?", "¨A  Producto       ?", "To Product         ?", "mv_ch6", "C", 15, 0, 0, "G", " ", "mv_par06", " ", " ", " ", "ZZZZZZ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", "SB1"})
	Aadd(aPerg, {cPerg, "07", "Regiao de          ?", "¨De Producto       ?", "From Product       ?", "mv_ch7", "C", 15, 0, 0, "G", " ", "mv_par07", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", "SA9"})
	Aadd(aPerg, {cPerg, "08", "Regiao ate         ?", "¨A  Producto       ?", "To Product         ?", "mv_ch8", "C", 15, 0, 0, "G", " ", "mv_par08", " ", " ", " ", "ZZZZZZ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", "SA9"})
	Aadd(aPerg, {cPerg, "09", "Qual moeda         ?", "¨Cual moneda       ?", "Which currency     ?", "mv_ch9", "N", 1, 0, 1, "C", " ", "mv_par09", "", "", "", '&GetMv("MV_MOEDA1")', "", "", "", "", '&GetMv("MV_MOEDA2")', "", "", "", "", '&GetMv("MV_MOEDA3")', "", "", "", "", '&GetMv("MV_MOEDA4")', "", "", "", "", '&GetMv("MV_MOEDA5")', ""})
	Aadd(aPerg, {cPerg, "10", "Quebra 1           ?", "					   ", "					  ", "mv_cha", "N", 1, 0, 1, "C", " ", "mv_par10", "Vendedor", "", "", "", "", "Produto", "", "", "", "", "Região", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
	Aadd(aPerg, {cPerg, "11", "Quebra 2           ?", "					   ", "					  ", "mv_chb", "N", 1, 0, 1, "C", " ", "mv_par11", "Produto", "", "", "", "", "Região", "", "", "", "", "Vendedor", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
	Aadd(aPerg, {cPerg, "12", "Quebra 3           ?", "					   ", "					  ", "mv_chc", "N", 1, 0, 1, "C", " ", "mv_par12", "Região", "", "", "", "", "Vendedor", "", "", "", "", "Produto", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
	Aadd(aPerg, {cPerg, "13", "Considera filtro Empresa?", "Considera filtro Empresa?", "Considera filtro Empresa?", "mv_chd", "N", 1, 0, 0, "C", " ", "mv_par13", "Nao", "Nao", "Nao", "", "", "Sim", "Sim", "Sim", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
	Aadd(aPerg, {cPerg, "14", "Empresa/Filial De  ?", "Empresa/Filial De  ?", "Empresa/Filial De  ?", "mv_che", "C", 4, 0, 0, "G", " ", "mv_par14", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "CAD"})
	Aadd(aPerg, {cPerg, "15", "Empresa/Filial Até ?", "Empresa/Filial Até ?", "Empresa/Filial Até ?", "mv_chf", "C", 4, 0, 0, "G", " ", "mv_par15", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "CAD"})
	Aadd(aPerg, {cPerg, "16", "Sempre exibir agrup.", "Sempre exibir agrup.", "Sempre exibir agrup.", "mv_chg", "N", 1, 0, 0, "C", " ", "mv_par16", "Nao", "Nao", "Nao", "", "", "Sim", "Sim", "Sim", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
ElseIf cPerg == "M2A150"
	aAdd(aPerg, {cPerg,"01", "Finaliza cotação inteira?", "Finaliza cotação inteira?", "Finaliza cotação inteira?", "mv_ch1", "N", 1, 0, 1, "C", "", "mv_par01", "Sim", "Sí", "No", "", "", "Não", "No", "No", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
	Aadd(aPerg, {cPerg,"02", "TES Cotação Padrão      ?", "TES Cotação Padrão      ?", "TES Cotação Padrão      ?", "mv_ch2", "C", 3, 0, 0, "G", " ", "mv_par02", "", "", "", "", "", "", "", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", "SF4ENT"})
ElseIf cPerg == "M1C130"
	Aadd(aPerg, {cPerg,"01","De data            ?","¿De Fecha          ?","From date          ?","mv_ch1","D",8,0,0,"G","","MV_PAR01","","","","01/01/16","","","","","","","","","","","","","","","","","","","","",""} ) 
	Aadd(aPerg, {cPerg,"02","Ate data           ?","¿A Fecha           ?","To date            ?","mv_ch2","D",8,0,0,"G","","MV_PAR02","","","","31/12/16","","","","","","","","","","","","","","","","","","","","",""} ) 
	Aadd(aPerg, {cPerg,"03","Saldo              ?","Saldo              ?","Saldo              ?","mv_ch3","N",1,0,1,"C","","MV_PAR03","Entradas","Entradas","Entradas","","","Saídas","Saídas","Saídas","","","Ambos","Ambos","Ambos","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"04","Modelo             ?","Modelo             ?","Modelo             ?","mv_ch4","N",1,0,1,"C","","MV_PAR04","Sintético","Sintético","Sintético","","","Pessoa","`Persona","Person","","","Analítico","Analítico","Analítico","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"05","ICMS               ?","ICMS               ?","ICMS               ?","mv_ch5","N",1,0,1,"C","","MV_PAR05","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"06","ICMS Retido        ?","ICMS Retido        ?","ICMS Retido        ?","mv_ch6","N",1,0,1,"C","","MV_PAR06","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"07","IPI                ?","IPI                ?","IPI                ?","mv_ch7","N",1,0,1,"C","","MV_PAR07","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"08","ISS                ?","ISS                ?","ISS                ?","mv_ch8","N",1,0,1,"C","","MV_PAR08","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"09","PIS                ?","PIS                ?","PIS                ?","mv_ch9","N",1,0,1,"C","","MV_PAR09","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"10","COFINS             ?","COFINS             ?","COFINS             ?","mv_cha","N",1,0,1,"C","","MV_PAR10","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"11","INSS               ?","INSS               ?","INSS               ?","mv_chb","N",1,0,1,"C","","MV_PAR11","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"12","IRRF               ?","IRFF               ?","IRFF               ?","mv_chc","N",1,0,1,"C","","MV_PAR12","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"13","CSLL               ?","CSLL               ?","CSLL               ?","mv_chd","N",1,0,1,"C","","MV_PAR13","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"14","FUNRURAL           ?","FUNRURAL           ?","FUNRURAL           ?","mv_che","N",1,0,1,"C","","MV_PAR14","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"15","Imp. Cancelados    ?","Imp. Cancelados    ?","Imp. Cancelados    ?","mv_chf","N",1,0,0,"C","","MV_PAR15","Não","No","No","","","Sim","Si","Yes","","","","","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"16","Exibe Imp. Retidos ?","Exibe Imp. Retidos ?","Exibe Imp. Retidos ?","mv_chf","N",1,0,0,"C","","MV_PAR16","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""} )
ElseIf cPerg == "M1C050" //Relatório de Títulos A Pagar
	Aadd(aPerg, {cPerg,"01","Ordenar por        ?","¨Ordenar por       ?","Order by           ?","mv_ch1","N",1,0,1,"C","","mv_par01","Numero Titulo","Numero Titulo","Bill Number","","","Pessoa","Persona","Person","","","Categoria","Categoria","Category","","","Vencimento","Vencimiento","Due","","","Emissao","Emision","Issue","",""} )
	PergEmissao(cPerg, "02", "2", aPerg, .F.)
	PergVenc(cPerg, "04", "4", aPerg)	
	Aadd(aPerg, {cPerg,"06","Qual moeda         ?","¨Cual moneda       ?","Which currency     ?","mv_ch6","N",1,0,1,"C","","mv_par06","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""} )
	Aadd(aPerg, {cPerg,"07","Outras Moedas      ?","¨Otras monedas     ?","Other currencies   ?","mv_ch7","N",1,0,1,"C","","mv_par07","Converter","Convertir","Convert","","","Nao Imprimir","No Imprimir","Do Not Print","","","","","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"08","Converter          ?","¨Convertir         ?","Convert            ?","mv_ch8","N",1,0,2,"C","","mv_par08","Pela Data Base","Por Fch. Base","By Base Date","","","Pelo Vencimento","Por Vencimiento","By Due Date","","","","","","","","","","","","","","","","",""} )
	PergCodCat(cPerg, "09", "9", aPerg)
	PergFilOrig(cPerg, "11", "B", aPerg)
	Aadd(aPerg, {cPerg,"13","Imprimir Obs       ?","¨Imprimir Obs      ?","Print Obs          ?","mv_chd","N",1,0,1,"C","","mv_par13","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"14","De Tipo            ?","¨De Tipo           ?","From Type          ?","mv_che","C",1,0,0,"G","","mv_par14","","",""," ","","","","","","","","","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"15","Ate Tipo           ?","¨A Tipo            ?","To Type            ?","mv_chf","C",1,0,0,"G","","mv_par15","","","","Z","","","","","","","","","","","","","","","","","","","","",""} )	
	PergFilial(cPerg, "16", "G", aPerg, .T.)	
	Aadd(aPerg, {cPerg,"19","Imprimir títulos   ?","Imprimir títulos   ?","Imprimir títulos   ?","mv_chj","N",1,0,1,"C","","mv_par19","Normais","Normais","Normais","","","Comp./Abatimento","Comp./Abatimento","Comp./Abatimento","","","","","","","","","","","","","","","","",""} )
ElseIf cPerg == "M1M01B" //Impressão de multiplos boletos
	Aadd(aPerg,{cPerg,"01","Borderô            ?","Borderô            ?","Borderô            ?","mv_cho","N",6,0,1,"G","","mv_par01","","","","          ","","","","","","","","","","","","","","","","","","","","",""})
	PergEmissao(cPerg, "02", "2", aPerg, .F.)
	PergVenc(cPerg, "04", "4", aPerg)
ElseIf cPerg == "SM3IPI" //Relatorio de impressão de selos
	Aadd(aPerg, {cPerg,"01","DI de              ?","DI de              ?","DI de              ?","mv_ch1","C",12,0,0,"G","","mv_par01","","","","            ","","","","","","","","","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"02","DI até             ?","DI até             ?","DI até             ?","mv_ch2","C",12,0,0,"G","","mv_par02","","","","ZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"03","Exibe Mov Internos ?","Exibe Mov Internos ?","Exibe Mov Internos ?","mv_ch3","N",1,0,0,"C","","mv_par03","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""} )
	Aadd(aPerg, {cPerg,"04","Exibe Detalhes     ?","Exibe Detalhes     ?","Exibe Detalhes     ?","mv_ch4","N",1,0,0,"C","","mv_par03","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""} )
ElseIf cPerg == "MTA330" //Fechamento mensal do Estoque
	aAdd(aPerg,{cPerg,"01","Data Limite Final ?","¿A  Fecha Limite?"	,"Final Deadline ?"		,"mv_ch1","D",8,0,0,"G","","mv_par01","","","","01/01/2002","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(aPerg,{cPerg,"02","Atual. Arq. Movto ?","¿Actualiza Arc.Mov.?"	,"Update Movem. File ?"	,"mv_ch2","N",1,0,1,"C","","mv_par02","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""})
	aAdd(aPerg,{cPerg,"03","Apagar Estornos   ?","¿Borra Reversiones?"	,"Clear Reversals ?"	,"mv_ch3","N",1,0,2,"C","","mv_par03","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""})
	aAdd(aPerg,{cPerg,"04","Metodo Apropriacao?","¿Metodo de Aprop.?"	,"Appropr. Method ?"	,"mv_ch4","N",1,0,1,"C","","mv_par04","Sequencial","Secuencial","Sequential","","","Mensal","Mensual","Monthly","","","Diaria","Diaria","Daily","","","","","","","","","","","",""})
	aAdd(aPerg,{cPerg,"05","Mostra Seq.Calculo?","¿Muestra Sec. Calcul"	,"Display Calculation"	,"mv_ch5","N",1,0,2,"C","","mv_par05","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""})
	aAdd(aPerg,{cPerg,"06","Revisar Retroativo?","¿Revisión retroactiva?"	,"Retroactive Review?"	,"mv_ch6","N",1,0,2,"C","","mv_par06","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""})
ElseIf cPerg == "M2M030" //Pedido de Compras
	Aadd(aPerg,{cPerg,"01","Entrg. alternativa?", "Entrg. alternativa?", "Entrg. alternativa?", "mv_ch1", "C", 6, 0, 0, "G", " ", "mv_par01", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", "A3E"})
	Aadd(aPerg,{cPerg,"02","Cobrn. alternativa?", "Cobrn. alternativa?", "Cobrn. alternativa?", "mv_ch2", "C", 6, 0, 0, "G", " ", "mv_par02", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", "A3C"})
ElseIf cPerg == "DOMINI" //Pedido de Compras
	Aadd(aPerg, {cPerg, "01", "Data de            ?", "¨De Fecha          ?", "From Date          ?", "mv_ch1", "D", 8, 0, 0, "G", " ", "mv_par01", " ", " ", " ", "'01/01/16'", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " "})
	Aadd(aPerg, {cPerg, "02", "Data ate           ?", "¨A  Fecha          ?", "To Date            ?", "mv_ch2", "D", 8, 0, 0, "G", " ", "mv_par02", " ", " ", " ", "'31/12/16'", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " "})
	PergFilial(cPerg, "03", "d", aPerg, .T.)
	AADD(aPerg, {cPerg, "06", "Código da Empresa  ?", "Código da Empresa  ?", "Código da Empresa  ?", "mv_ch6", "C", 7, 0, 0, "G", " ", "mv_par06", " ", " ", " ", "0000001", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " "})
	AADD(aPerg, {cPerg, "07", "Tipo de Nota       ?", "Tipo de Nota       ?", "Tipo de Nota       ?", "mv_ch7", "C", 2, 0, 0, "G", " ", "mv_par07", " ", " ", " ", "05", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " "})
	AADD(aPerg, {cPerg, "08", "Sistema            ?", "Sistema            ?", "Sistema            ?", "mv_ch8", "C", 1, 0, 0, "G", " ", "mv_par08", " ", " ", " ", "0", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " "})
	AADD(aPerg, {cPerg, "09", "Usuário            ?", "Usuário            ?", "Usuário            ?", "mv_ch9", "C", 30, 0, 0, "G", " ", "mv_par09", " ", " ", " ", "FIRST", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " "})
	AADD(aPerg, {cPerg, "10", "Cod. Matriz DOMINIO?", "Cod. Matriz DOMINIO?", "Cod. Matriz DOMINIO?", "mv_cha", "C", 7, 0, 0, "G", " ", "mv_par10", " ", " ", " ", "0000001", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " "})
	AADD(aPerg, {cPerg, "11", "Diretório          ?", "Diretório          ?", "Diretório          ?", "mv_chb", "C", 50, 0, 0, "G", " ", "mv_par11", " ", " ", " ", "C:\DOMINIO\", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " "})
ElseIf cPerg == "IMP_NF" //Documento de saída
	nAux := TamSX3("F1_DOC")[1]
	Aadd(aPerg, {cPerg, "01","Documento de       ?","¨De Factura        ?","From Document      ?","mv_ch1","C",nAux,0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg, {cPerg, "02","Ate o Documento    ?","¨A  Factura        ?","To Document        ?","mv_ch2","C",nAux,0,0,"G","","mv_par02","","","",Replicate("Z", nAux),"","","","","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg, {cPerg, "04","Serie              ?","¨Serie             ?","Series             ?","mv_ch3","C",TamSX3("F1_SERIE")[1],0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg, {cPerg, "05","Tipo de NF         ?","Tipo               ?","Invoice Type       ?","mv_ch4","N",1,0,1,"C","","mv_par04","Entrada","Entrada","Inflow","","","Saida","Salida","Outflow","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg, {cPerg, "06","Modelo NF          ?","Modelo NF          ?","Modelo NF          ?","mv_ch5","C",TamSX3("AD_COD")[1],0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SAD"})
	Aadd(aPerg, {cPerg, "07","Visualiza LP       ?","Visualiza LP       ?","Visualiza LP       ?","mv_ch6","N",1,0,1,"C","","mv_par06","Não","No","No","","","Sim","Sim","Yes","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg, {cPerg, "08","LP Default         ?","LP Default         ?","LP Default         ?","mv_ch7","C",3,0,0,"G","Vazio() .Or. (ExistCpo('CVA').And.FValLPAtiv(Mv_Par07,'2'))","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","VA2"})
	Aadd(aPerg, {cPerg, "09","TES Padrao         ?","TES Padrao         ?","TES Padrao         ?","mv_ch8","C",3,0,0,"G","Vazio() .Or. ExistCpo('SF4')","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","F4P"})
	Aadd(aPerg, {cPerg, "10","Categoria Padrão   ?","Categoria Padrão   ?","Categoria Padrão   ?","mv_ch9","C",10,0,0,"G","Vazio() .Or. (ExistCpo('SED').And.ValidCat())","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","EDS"})
	Aadd(aPerg, {cPerg, "11","TES Emissão cupom  ?","TES Emissão cupom  ?","TES Emissão cupom  ?","mv_cha","C",3,0,0,"G","Vazio().Or.(ExistCpo('SF4').And.MaAvalTes('S',MV_PAR11))","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","F4P"})
ElseIf cPerg == "M4M03G"
	Aadd(aPerg, {cPerg, "01","Grade de Produto   ?","Grade de Produto  ?","Grade de Produto ?","mv_ch1","C",11,0,0,"G","ExistCpo('SB4')","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","","SB4"})
ElseIf cPerg == "CHEQUE"
	Aadd(aPerg, {cPerg, "01","Categoria Receita  ?","Categoria Receita  ?","Categoria Receita  ?","mv_ch1","C",10,0,0,"G","ExistCpo('SED').And.ValidCat()","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","EDS"})
	Aadd(aPerg, {cPerg, "02","Categoria Despesa  ?","Categoria Despesa  ?","Categoria Despesa  ?","mv_ch2","C",10,0,0,"G","ExistCpo('SED').And.ValidCat()","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","EDE"})
	Aadd(aPerg, {cPerg, "03","Banco              ?","¨Banco             ?","Bank               ?","mv_ch3","C",03,0,1,"G","","MV_PAR03","","","","   ","","","","","","","","","","","","","","","","","","","","","SA6"})
	Aadd(aPerg, {cPerg, "04","Agencia            ?","¨Agencia           ?","Branch             ?","mv_ch4","C",05,0,1,"G","","MV_PAR04","","","","     ","","","","","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg, {cPerg, "05","Conta              ?","¨Cuenta            ?","Account            ?","mv_ch5","C",10,0,1,"G","","MV_PAR05","","","","          ","","","","","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg, {cPerg, "06","Altera bco na baixa?","Altera bco na baixa?","Altera bco na baixa?","mv_ch6","N",1,0,0,"C","","mv_par06","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
ElseIf cPerg == "M1M010"
	Aadd(aPerg, {cPerg,"01","Visualiza LP       ?","Visualiza LP       ?","Visualiza LP       ?","mv_ch1","N",1,0,1,"C","","mv_par01","Não","No","No","","","Sim","Sim","Yes","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg, {cPerg,"02","LP Default         ?","LP Default         ?","LP Default         ?","mv_ch2","C",3,0,0,"G","Vazio() .Or. (ExistCpo('CVA').And.FValLPAtiv(Mv_Par02,'4'))","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","VA4"})
	Aadd(aPerg, {cPerg,"03","LP Default Bx      ?","LP Default Bx      ?","LP Default Bx      ?","mv_ch3","C",3,0,0,"G","Vazio() .Or. (ExistCpo('CVA').And.FValLPAtiv(Mv_Par03,'5'))","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","VA5"})
	Aadd(aPerg, {cPerg,"04","Baixar Tit. Descont?","Baixar Tit. Descont?","Baixar Tit. Descont?","mv_ch4","N",1,0,0,"C","","mv_par04","Sim","Sim","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg, {cPerg,"05","Baixar no vencto   ?","Baixar no vencto   ?","Baixar no vencto   ?","mv_ch5","N",1,0,0,"C","","mv_par05","Sim","Sim","Sim","","","Nao","Nao","Nao","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg, {cPerg,"06","Altera bco na baixa?","Altera bco na baixa?","Altera bco na baixa?","mv_ch6","N",1,0,0,"C","","mv_par06","Nao","Nao","Nao","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
ElseIf cPerg == "CHQREL" //Relatório de controle de cheques
	Aadd(aPerg, {cPerg, "01", "Data inicial       ?", "Data inicial       ?", "Data inicial       ?", "mv_ch1", "D", 8, 0, 0, "G", " ", "mv_par01", " ", " ", " ", "'01/01/16'", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " "})
	Aadd(aPerg, {cPerg, "02", "Data final         ?", "Data final         ?", "Data final         ?", "mv_ch2", "D", 8, 0, 0, "G", " ", "mv_par02", " ", " ", " ", "'31/12/18'", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " "})
	Aadd(aPerg, {cPerg, "03", "Recebido de        ?", "Recebido de        ?", "Recebido de        ?", "mv_ch3", "C", 6, 0, 0, "G", " ", "mv_par03", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", "SA1"})
	Aadd(aPerg, {cPerg, "04", "Repassado a        ?", "Repassado a        ?", "Repassado a        ?", "mv_ch4", "C", 6, 0, 0, "G", " ", "mv_par04", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", "SA1"})
	Aadd(aPerg, {cPerg, "05", "Registro inicial   ?", "Registro inicial   ?", "Registro inicial   ?", "mv_ch5", "C", 6, 0, 0, "G", " ", "mv_par05", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", "28A"})
	Aadd(aPerg, {cPerg, "06", "Registro final     ?", "Registro final     ?", "Registro final     ?", "mv_ch6", "C", 6, 0, 0, "G", " ", "mv_par06", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", "28A"})
	Aadd(aPerg, {cPerg, "07", "Cheque inicial     ?", "Cheque inicial     ?", "Cheque inicial     ?", "mv_ch7", "C",15, 0, 0, "G", " ", "mv_par07", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", "28B"})
	Aadd(aPerg, {cPerg, "08", "Cheque final       ?", "Registro final     ?", "Registro final     ?", "mv_ch8", "C",15, 0, 0, "G", " ", "mv_par08", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", "28B"})
	Aadd(aPerg, {cPerg, "09", "Imprimir detalhes  ?", "Imprimir detalhes  ?", "Imprimir detalhes  ?", "mv_ch9", "N", 1, 0, 0, "C", " ", "mv_par09", "Sim", "Sim", "Sim", " ", " ", "Não", "Não", "Não", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", " "})
EndIf

CreateSX1(aPerg)

If lLoad
	Pergunte(cPerg,.F.)
EndIf

Return aPerg

Static Function NextCont(cCont, cCh)

cCont := Soma1(cCont, 2)
cCh := Soma1(cCh, 1)

Return

Static Function PergVenc(cPerg, cCont, cch, aPerg)
aAdd(aPerg, {cPerg, cCont, "De Vencimento      ?", "¨De Vencimiento    ?", "From Due           ?","mv_ch"+cCh,"D",8,0,0,"G","","mv_par"+cCont,"","","","01/01/15","","","","","","","","","","","","","","","","","","","","",""})
NextCont(@cCont, @cCh)
aAdd(aPerg, {cPerg, cCont, "Ate Vencimento     ?", "¨A Vencimiento     ?", "To Due             ?","mv_ch"+cCh,"D",8,0,0,"G","","mv_par"+cCont,"","","","31/12/15","","","","","","","","","","","","","","","","","","","","",""})
NextCont(@cCont, @cCh)
Return

Static Function PergFilial(cPerg, cCont, cch, aPerg, lConsidera)

If lConsidera
	aAdd(aPerg, {cPerg, cCont, "Considera filtro Empresa?","Considera filtro Empresa?","Considera filtro Empresa?","mv_ch"+cCh,"N",1,0,0, "C","" ,"mv_par"+cCont,"Nao","Nao","Nao","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
	NextCont(@cCont, @cCh)
EndIf
aAdd(aPerg, {cPerg, cCont, "Empresa/Filial De  ?","Empresa/Filial De  ?","Empresa/Filial De  ?", "mv_ch"+cCh, "C",4,0,0, "G","" , "mv_par"+cCont, "","","","","","","","","","","","","","","","","","","","","","","","","CAD"})
NextCont(@cCont, @cCh)
aAdd(aPerg, {cPerg, cCont, "Empresa/Filial Até ?","Empresa/Filial Até ?","Empresa/Filial Até ?", "mv_ch"+cCh, "C",4,0,0, "G","" , "mv_par"+cCont, "","","","ZZZZ","","","","","","","","","","","","","","","","","","","","","CAD"})
NextCont(@cCont, @cCh)

Return

Static Function PergFilOrig(cPerg, cCont, cch, aPerg)

aAdd(aPerg, {cPerg, cCont, "De Filial Origem   ?","De Filial Origem   ?","De Filial Origem   ?", "mv_ch"+cCh, "C",4,0,0, "G","" , "mv_par"+cCont, "","","","","","","","","","","","","","","","","","","","","","","","","CAD"})
NextCont(@cCont, @cCh)
aAdd(aPerg, {cPerg, cCont, "Ate Filial Origem  ?","Ate Filial Origem  ?","Ate Filial Origem  ?", "mv_ch"+cCh, "C",4,0,0, "G","" , "mv_par"+cCont, "","","","ZZZZ","","","","","","","","","","","","","","","","","","","","","CAD"})
NextCont(@cCont, @cCh)

Return

Static Function PergEmissao(cPerg, cCont, cCh, aPerg, lMonth)
Local aDates := Iif(lMonth, MonthInter(date()), YearInter(Year(Date())))

aAdd(aPerg, {cPerg, cCont,"De Emissao         ?","¨De Emision        ?"  ,"From Issue         ?","mv_ch"+cCh,"D",8,0,0,"G","","mv_par"+cCont,"","","",DtoC(aDates[1]),"","","","","","","","","","","","","","","","","","","","",""})
NextCont(@cCont, @cCh)
aAdd(aPerg, {cPerg, cCont,"Ate Emissao        ?","¨A Emision         ?"  ,"To Issue           ?","mv_ch"+cCh,"D",8,0,0,"G","","mv_par"+cCont,"","","",DtoC(aDates[2]),"","","","","","","","","","","","","","","","","","","","",""})
NextCont(@cCont, @cCh)

Return

Static Function PergCliente(cPerg, cCont, cCh, aPerg)
aAdd(aPerg, {cPerg, cCont,"Do Cliente         ?","¨De Vendedor       ?"  ,"From Sls.Represent.?","mv_ch"+cCh,"C",6,0,0,"G","","mv_par"+cCont,"","","","","","","","","","","","","","","","","","","","","","","","","SAE"})
NextCont(@cCont, @cCh)
aAdd(aPerg, {cPerg, cCont,"Ate o Cliente      ?","¨A Vendedor        ?"  ,"To Sales Represent.?","mv_ch"+cCh,"C",6,0,0,"G","","mv_par"+cCont,"","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SAE"})
NextCont(@cCont, @cCh)
Return

Static Function PergProduto(cPerg, cCont, cCh, aPerg)
aAdd(aPerg, {cPerg, cCont,"De Produto         ?","De Producto        ?"  ,"From Product       ?","mv_ch"+cCh,"C",15,0,0,"G"," ","mv_par"+cCont," "," "," ","               "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
NextCont(@cCont, @cCh)
aAdd(aPerg, {cPerg, cCont,"Ate Produto        ?","A Producto         ?"  ,"To Product         ?","mv_ch"+cCh,"C",15,0,0,"G"," ","mv_par"+cCont," "," "," ","ZZZZZZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
NextCont(@cCont, @cCh)
Return

Static Function PergGrpProd(cPerg, cCont, cCh, aPerg)
aAdd(aPerg, {cPerg, cCont,"De Grupo Produtos  ?","De Grupo Produtos  ?"  ,"From Products Group?","mv_ch"+cCh,"C",04,0,0,"G"," ","mv_par"+cCont," "," "," ",SPACE(04) ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SBM"})
NextCont(@cCont, @cCh)
aAdd(aPerg, {cPerg, cCont,"Ate Grupo Produtos ?","Ate Grupo Produtos ?"  ,"To Products Group  ?","mv_ch"+cCh,"C",04,0,0,"G"," ","mv_par"+cCont," "," "," ","ZZZZ"    ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SBM"})
NextCont(@cCont, @cCh)
Return

Static Function PergLote(cPerg, cCont, cCh, aPerg)
Local cCont2 := cCont

aAdd(aPerg, {cPerg, cCont,"Do Lote            ?","Do Lote ?"             ,"Do Lote            ?","mv_ch"+cCh,"C",20,0,0,"G","","mv_par"+cCont,"","","","","","","","","","","","","","","","","","","","","","","","",""})
NextCont(@cCont, @cCh)
aAdd(aPerg, {cPerg, cCont,"Ate Lote           ?","Ate Lote ?"            ,"Ate Lote           ?","mv_ch"+cCh,"C",20,0,0,"G","Eval( {||ALLTRIM(MV_Par" + cCont + ") >= ALLTRIM(MV_Par" + cCont2 + ")} )","mv_par"+cCont,"","","","ZZZZ","","","","","","","","","","","","","","","","","","","","",""})
NextCont(@cCont, @cCh)
Return

Static Function PergDigit(cPerg, cCont, cCh, aPerg)
Aadd(aPerg, {cPerg, cCont, "Digitacao de       ?","Digitacao de       ?","Digitacao de       ?","mv_ch"+cCh,"D",8,0,0,"G"," ","mv_par"+cCont," "," "," ","'01/01/02'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
NextCont(@cCont, @cCh)
Aadd(aPerg, {cPerg, cCont, "Digitacao ate      ?","Digitacao ate      ?","Digitacao ate      ?","mv_ch"+cCh,"D",8,0,0,"G"," ","mv_par"+cCont," "," "," ","'31/12/05'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
NextCont(@cCont, @cCh)
Return

Static Function PergNF(cPerg, cCont, cCh, aPerg, nTamDoc, cNumDoc)
Aadd(aPerg,{cPerg, cCont,"De  Nota Fiscal    ?","¨De Factura        ?","From Invoice       ?","mv_ch"+cCh,"C",nTamDoc,0,0,"G"," ","mv_par"+cCont," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
NextCont(@cCont, @cCh)
Aadd(aPerg,{cPerg, cCont,"Ate Nota Fiscal    ?","¨A  Factura        ?","To Invoice         ?","mv_ch"+cCh,"C",nTamDoc,0,0,"G"," ","mv_par"+cCont," "," "," ",cNumDoc," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
NextCont(@cCont, @cCh)
Return

Static Function PergSerie(cPerg, cCont, cCh, aPerg)
Aadd(aPerg,{cPerg, cCont,"De  Serie          ?","¨De Serie          ?","From Series        ?","mv_ch"+cCh,"C",3,0,0,"G"," ","mv_par"+cCont," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
NextCont(@cCont, @cCh)
Aadd(aPerg,{cPerg, cCont,"Ate Serie          ?","¨A  Serie          ?","To Series          ?","mv_ch"+cCh,"C",3,0,0,"G"," ","mv_par"+cCont," "," "," ","ZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
NextCont(@cCont, @cCh)
Return

Static Function PergTES(cPerg, cCont, cCh, aPerg)
Aadd(aPerg,{cPerg, cCont,"Do  TES            ?","¨De TES            ?","From TIO           ?","mv_ch"+cCh,"C",3,0,0,"G"," ","mv_par"+cCont," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SF4"})
NextCont(@cCont, @cCh)
Aadd(aPerg,{cPerg, cCont,"Ate TES            ?","¨A  TES            ?","To TIO             ?","mv_ch"+cCh,"C",3,0,0,"G"," ","mv_par"+cCont," "," "," ","999"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SF4"}) 
NextCont(@cCont, @cCh)	
Return

Static Function PergCodCat(cPerg, cCOnt, cCh, aPerg)
Aadd(aPerg,{cPerg, cCont,"De Categoria       ?","¿De Categoria      ?","To Category        ?","mv_ch"+cCh,"C",10,0,0,"G"," ","mv_par"+cCont," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SED"})
NextCont(@cCont, @cCh)
Aadd(aPerg,{cPerg, cCont,"Até Categoria      ?","¿A  Categoria      ?","From Category      ?","mv_ch"+cCh,"C",10,0,0,"G"," ","mv_par"+cCont," "," "," ","ZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SED"})
NextCont(@cCont, @cCh)
Return

/*/{Protheus.doc} SmFiltrFil
Trata filtro de filial verificando se o acesso é centralizado ou não.

@author paulo.barbosa
@since 24/04/2014
@version 1.0
		
@param cFilIni, character, Filial inicial
@param cFilFin, character, Filial final
@param cTabela, character, Tabela utilizada no relatório
@param cCampo, character, Campo filial da tabela
@param lAnd, boolean, define se o filtro deve terminar com um ".And."

@return character, Filtro montado de acordo com as filiais informadas

/*/
Function SmFiltrFil(cFilIni, cFilFin, cTabela, cCampo, lAnd)
Local cFilter
Local cAux
Default lAnd := .T.
Default cCampo := Right(cTabela, 2)+"_FILIAL"

If cFilIni == cFilFin
	If Len(Alltrim(cFilIni)) == 2
		cFilter := 	cTabela + "->" + cCampo + " >= '" + cFilIni + "' .And. " + cTabela + "->" + cCampo + " <= '" + Left(cFilIni, 2) + "99'" + IIF(lAnd, " .And. ", "")
	Else
		cFilter := 	"(" + cTabela + "->" + cCampo + " == '" + cFilIni + "'"
		cFilter += 	" .Or. (" + cTabela + "->" + cCampo + " >= '" + Left(cFilIni, 2) + "  ' .And. " + cTabela + "->" + cCampo + " <= '" + Left(cFilIni, 2) + "  ' .And. SubStr(" + cTabela + "->" + cCampo + ", 3, 2) == '  '))" + IIF(lAnd, " .And. ", "")
	EndIf
Else
	//Pesquisa convencional por filial
	cAux := IIF(Len(Alltrim(cFilFin)) == 2, Alltrim(cFilFin)+"99", cFilFin)
	cFilter := "((" + cTabela + "->" + cCampo + " >= '" + cFilIni        + "' .And. " + cTabela + "->" + cCampo + " <= '" + cAux +"')"
	If Len(Alltrim(cFilIni)) == 2 .And. Len(Alltrim(cFilFin)) == 2
		cFilter += ")" + IIF(lAnd, " .And. ", "")
	ElseIf Left(cFilIni, 2) == Left(cFilFin, 2)
		cFilter += " .Or. " + cTabela + "->" + cCampo + " == '" + Left(cFilIni, 2) + "  ')" + IIF(lAnd, " .And. ", "")
	Else
		//Pesquisa considerado filiais não centralizadas
		//Veja que estamos checando se o terceiro e quarto dígito estão em branco para aceitar a filial
		//Este filtro é válido pois SubStr é tratado em todos os bancos homologados
		cFilter += " .Or. (" + cTabela + "->" + cCampo + " >= '" + Left(cFilIni, 2) + "  ' .And. " + cTabela + "->" + cCampo + " <= '" + Left(cFilFin, 2) +"  ' .And. "
		cFilter += " SubStr(" + cTabela + "->" + cCampo + ", 3, 2) == '  '))" + IIF(lAnd, " .And. ", "")
	EndIf
EndIf
Return cFilter