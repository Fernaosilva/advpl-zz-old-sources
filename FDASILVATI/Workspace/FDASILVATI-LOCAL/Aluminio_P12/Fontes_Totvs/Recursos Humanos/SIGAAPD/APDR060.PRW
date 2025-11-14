#Include "PROTHEUS.CH"
#Include "apdr060.ch" 
/*/
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё APDR060 Ё Autor ЁJoeudo Santana Ferreira Ё Data Ё22/05/2007Ё╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё RelatСrio de Resultado de AvaliaГЦo		                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SIGAAPD                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/   

Function APDR060()
Local oReport
Private cPerg := "APD60R"
               
#IFDEF TOP   
AjustaSX1()  
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁInterface de impressao                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oReport:= ReportDef()
oReport:PrintDialog()
                                                                            
#ENDIF

Return  
                                      
                                                                 
/*     
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  Ё ReportDefЁAutor  ЁJoeudo Santana FerreiraЁData  Ё22/05/2007Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё RelatСrio de Resultado de AvaliaГЦo		                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ 															  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё oExpO1: Objeto do relatorio                                Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/                                                                         
Static Function ReportDef()
Local oReport        
Local oAvaliaSection
Local oCompetSection    
Local oIteCompSection 
Local oQuestSection 
Local oAlterSection 
Local cTitle := OemToAnsi(STR0001) //"RelatСrio de Resultado de AvaliaГЦo"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas para parametros                                   Ё
//цдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
//Ё mv_par01  -		Avaliacao  ?                                           Ё
//Ё mv_par02  -		Competencia ?                                          Ё
//Ё mv_par03  -		Item Competencia ?                                     Ё
//Ё mv_par04  -		Questoes  ?                                            Ё
//Ё mv_par05  -		Inicio da Avaliacao ?                                  Ё
//Ё mv_par06  -		Final da Avaliacao ?                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Pergunte(cPerg,.F.)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCriacao do componente de impressao                                      Ё
//Ё                                                                        Ё
//ЁTReport():New                                                           Ё
//ЁExpC1 : Nome do relatorio                                               Ё
//ЁExpC2 : Titulo                                                          Ё
//ЁExpC3 : Pergunte                                                        Ё
//ЁExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  Ё
//ЁExpC5 : Descricao                                                       Ё
//Ё                                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oReport := TReport():New("APDR060",cTitle,"APD60R",{|oReport| ReportPrint(oReport)},STR0001)  //"RelatСrio de Resultado de AvaliaГЦo"
oReport:SetLandscape() 


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCriacao da secao utilizada pelo relatorio                               Ё
//Ё                                                                        Ё
//ЁTRSection():New                                                         Ё
//ЁExpO1 : Objeto TReport que a secao pertence                             Ё
//ЁExpC2 : Descricao da seГao                                              Ё
//ЁExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   Ё
//Ё        sera considerada como principal para a seГЦo.                   Ё
//ЁExpA4 : Array com as Ordens do relatСrio                                Ё
//ЁExpL5 : Carrega campos do SX3 como celulas                              Ё
//Ё        Default : False                                                 Ё
//ЁExpL6 : Carrega ordens do Sindex                                        Ё
//Ё        Default : False                                                 Ё
//Ё                                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCriacao da celulas da secao do relatorio                                Ё
//Ё                                                                        Ё
//ЁTRCell():New                                                            Ё
//ЁExpO1 : Objeto TSection que a secao pertence                            Ё
//ЁExpC2 : Nome da celula do relatСrio. O SX3 serА consultado              Ё
//ЁExpC3 : Nome da tabela de referencia da celula                          Ё
//ЁExpC4 : Titulo da celula                                                Ё
//Ё        Default : X3Titulo()                                            Ё
//ЁExpC5 : Picture                                                         Ё
//Ё        Default : X3_PICTURE                                            Ё
//ЁExpC6 : Tamanho                                                         Ё
//Ё        Default : X3_TAMANHO                                            Ё
//ЁExpL7 : Informe se o tamanho esta em pixel                              Ё
//Ё        Default : False                                                 Ё
//ЁExpB8 : Bloco de cСdigo para impressao.                                 Ё
//Ё        Default : ExpC2                                                 Ё
//Ё                                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                   
/*
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё AVALIACAO							  						Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/  
oAvaliaSection:= TRSection():New(oReport,STR0002,{"RDB"},/*aOrdem*/)  //'Avaliacao'
TRCell():New(oAvaliaSection,"RDB_CODAVA","RDB"		,/*"Titulo"*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) 
TRCell():New(oAvaliaSection,"QTDAVALIA",/*"Alias"*/	,STR0003		,/*Picture*/,10			,/*lPixel*/,/*{|| code-block de impressao }*/)   //Quant. Avaliados
TRCell():New(oAvaliaSection,"QTDRESPON",/*"Alias"*/	,STR0004		,/*Picture*/,10			,/*lPixel*/,/*{|| code-block de impressao }*/)   //Quant. Respondidos
   
/*
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё COMPETENCIA						  						Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/  
oCompetSection:= TRSection():New(oAvaliaSection,STR0005,{"RDB","RDM"},/*aOrdem*/)  //'Estrurura de competencias'
                                                                                                                                                                        
TRCell():New(oCompetSection,"RDB_CODCOM","RDB"	,/*"Titulo"*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) 
TRCell():New(oCompetSection,"RDM_DESC"	,"RDM"	,/*"Titulo"*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) 
    
/*
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё ITENS DE COMPETENCIA				  						Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/  
oIteCompSection:= TRSection():New(oCompetSection,STR0006,{"RDB","RD2"},/*aOrdem*/)  //'Itens de Estrutura'
oIteCompSection:SetLeftMargin(2)	//Identacao da Secao                     
TRCell():New(oIteCompSection,"RDB_ITECOM","RDB"	,/*"Titulo"*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) 
TRCell():New(oIteCompSection,"RD2_DESC","RD2"	,/*"Titulo"*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) 

/*
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё QUESTOES							  						Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/  
oQuestSection:= TRSection():New(oIteCompSection,STR0007,{"RDB","SQO"},/*aOrdem*/)  //'Questoes'
oQuestSection:SetLeftMargin(6)	//Identacao da Secao  
TRCell():New(oQuestSection,"RDB_CODQUE"	,	"RDB",/*"Titulo"*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) 
TRCell():New(oQuestSection,"QO_QUEST"	,	"SQO",/*"Titulo"*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) 

TRCell():New(oQuestSection,"QP_DESCRIC"	,	"SQP"	,STR0008		,/*Picture*/,30			,/*lPixel*/,/*{|| code-block de impressao }*/) //"Alternativa"
TRCell():New(oQuestSection,"QUANT"		,/*"Alias"*/,STR0009		,/*Picture*/,12			,/*lPixel*/,/*{|| code-block de impressao }*/) //Quantidade 
TRCell():New(oQuestSection,"PERCENT"	,/*"Alias"*/,STR0010 		,/*Picture*/,16			,/*lPixel*/,/*{|| code-block de impressao }*/) //Porcentagem

/* 
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё TOTALIZADORES DE ALTERNATIVAS								Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/  
oAlterSection:= TRSection():New(oIteCompSection,STR0011,{""},/*aOrdem*/)  //'Totais de Alterativas'
oAlterSection:SetLeftMargin(6)	//Identacao da Secao  
TRCell():New(oAlterSection,"ALTERNAT"		,/*"Alias"*/,STR0008	,/*Picture*/,5			,/*lPixel*/,/*{|| code-block de impressao }*/) //"Alternativa" 
TRCell():New(oAlterSection,"TOTALALT" 		,/*"Alias"*/,STR0012 	,/*Picture*/,12			,/*lPixel*/,/*{|| code-block de impressao }*/) //"Total da Alternativa do Item" 
      
Return(oReport)


/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммямммммммммммкммммммяммммммммммммммммммммммммкммммммямммммммммммм╩╠╠
╠╠╨Programa  ЁReportPrint╨Autor ЁJoeudo Santana Ferreira ╨ Data Ё 22/05/07   ╨╠╠
╠╠лммммммммммьмммммммммммйммммммоммммммммммммммммммммммммйммммммомммммммммммм╧╠╠
╠╠╨Desc.     ЁQuery de impressao do relatorio                                ╨╠╠
╠╠лммммммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё SIGAAPD                                                       ╨╠╠
╠╠хммммммммммоммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/      
 
Static Function ReportPrint(oReport) 
Local oAvaliaSection	:= oReport:Section(1) 
Local oCompetSection	:= oReport:Section(1):Section(1)      
Local oIteCompSection	:= oReport:Section(1):Section(1):Section(1)    
Local oQuestSection		:= oReport:Section(1):Section(1):Section(1):Section(1)    
Local oAlterSection		:= oReport:Section(1):Section(1):Section(1):Section(2)  
Local cCodCom			:= ""
Local cCodItem			:= ""
Local cCodQue			:= "" 
Local cAlter			:= ""
Local cAlterDesc		:= ""  
Local cWhere			:= ""      
Local nCont				:= 0
Local nQuant			:= 0   
Local nAltern			:= 0         
Local nQuantAval		:= 0
Local nQuantResp		:= 0	    
Local nPos				:= 0
Local aTotAlter			:= {}
//Inicializa array de alternativas com alternativa 1 e 0 respostas
Aadd(aTotAlter,{1,0})


cWhere:= " RDB_FILIAL = '"+ xFilial("RDB")+"' AND RDB.D_E_L_E_T_ = ''"    
// Filtrar por avaliacao caso o usuario tenha escolhido atraves do mv_par01                      
If (!Empty(mv_par01), cWhere+= " AND RDB_CODAVA ='"+mv_par01+"'",)         
// Filtrar por agenda caso o usuario tenha escolhido atraves dos parametros de data mv_par05 e  mv_par06
If (!Empty(mv_par05) .and. !Empty(mv_par06), cWhere+= " AND RDB_DTIAVA ='"+dtos(mv_par05)+"' AND RDB_DTFAVA = '" + dtos(mv_par06) +"'",) 
cWhere:= "%"+cWhere+"%"        
                         
//Transforma parametros do tipo Range em expressao ADVPL para ser utilizada no filtro
MakeSqlExpr("APD60R")
	                    
oAvaliaSection:BeginQuery()
BeginSql Alias 'QRYRDB'  
	SELECT RDB_CODAVA, RDB_CODCOM, RDM_DESC, RDB_ITECOM, RD2_DESC, RDB_CODQUE, QO_QUESTAO, RDB_CODALT, QP_DESCRIC, RBL_DESCRI
	FROM %Table:RDB% RDB				// Itens Respostas de AvaliaГУes
	LEFT JOIN %Table:RDM% RDM ON		// Competencias
		RDM_CODIGO = RDB_CODCOM    
		AND RDM_FILIAL = %xfilial:RDM%  
		AND RDM.%NotDel%
	LEFT JOIN %table:RD2% RD2 ON		// Itens de Competencias
		RD2_CODIGO = RDB_CODCOM
		AND RD2_ITEM = RDB_ITECOM
		AND RD2_FILIAL = %xfilial:RD2%  
		AND RD2.%NotDel%
	LEFT JOIN %table:SQO% SQO ON     	// Questoes
		QO_QUESTAO = RDB_CODQUE
		AND QO_FILIAL = %xfilial:SQO%  
		AND SQO.%NotDel%
	LEFT JOIN %table:SQP% SQP ON		// Alternativas
		QP_QUESTAO = RDB_CODQUE
		AND QP_ALTERNA = RDB_CODALT
		AND QP_FILIAL = %xfilial:SQP%
		AND SQP.%NotDel% 
	LEFT JOIN %table:RBL% RBL ON		// Alternativas
		QO_ESCALA = RBL_ESCALA
		AND RBL_ITEM = RDB_CODALT
		AND RBL_FILIAL = %xfilial:RBL%
		AND RBL.%NotDel% 
	WHERE
		%Exp:cWhere%
	Order By RDB_CODAVA, RDB_CODCOM, RDB_ITECOM, RDB_CODQUE, RDB_CODALT
EndSql

oAvaliaSection:EndQuery({mv_par02,mv_par03,mv_par04})   

If ('QRYRDB')->(!Eof())
	// Posiciona na tabela RDC(Itens Envio/Retorno Avaliacoes) para obter o numero de participantes que deveriam responder as questoes da avaliacao
	RDC->(DbSetOrder(7))		     
	RDC->(DbSeek(xFilial("RDC")+('QRYRDB')->RDB_CODAVA+Alltrim(dtos(mv_par05))))
	While RDC->(!EOF()) .and. RDC->RDC_CODAVA == ('QRYRDB')->RDB_CODAVA         
		// Caso um dos parametros de data estiverem vazios nЦo considera a agenda, incrementa para todos os registros
		If (Empty(mv_par05) .or. Empty(mv_par06)) .or. RDC->RDC_DTIAVA == mv_par05
			nQuantAval++   
		EndIf	
		RDC->(dbSkip())	
	EndDo    
	RDC->(DbCloseArea())
	
	//Obtem numero de participantes que responderam a avaliacao         
	cCodCom :=	('QRYRDB')->RDB_CODCOM   
	cCodItem:=	('QRYRDB')->RDB_ITECOM  
	cCodQue :=	('QRYRDB')->RDB_CODQUE
	While  ('QRYRDB')->(!Eof()) .And. cCodCom ==  ('QRYRDB')->RDB_CODCOM .And. cCodItem==  ('QRYRDB')->RDB_ITECOM .And. cCodQue==  ('QRYRDB')->RDB_CODQUE 
		nQuantResp++ 
		('QRYRDB')->(dbSkip())  
	EndDo
	cCodCom :=	""   
	cCodItem:=	""                         
	cCodQue :=	""
					         
	// Imprime o relatorio de avaliacoes, quebrando por avalicao, competencia, item de competencia e questoes
	 
	('QRYRDB')->(DbGoTop())
	While   !oReport:Cancel() .And. ('QRYRDB')->(!Eof())	
	   
		// Imprime  Avaliacao
		oAvaliaSection:init()
		oAvaliaSection:Cell("RDB_CODAVA"):SetValue(('QRYRDB')->RDB_CODAVA) 
	 	oAvaliaSection:Cell("QTDAVALIA"):SetValue(nQuantAval)
		oAvaliaSection:Cell("QTDRESPON"):SetValue(nQuantResp)
		oAvaliaSection:PrintLine()  
		// Imprime  Competencia	
		If cCodCom != ('QRYRDB')->RDB_CODCOM
			oCompetSection:init()                            
			oCompetSection:Cell("RDB_CODCOM"):SetValue(('QRYRDB')->RDB_CODCOM)	
			oCompetSection:Cell("RDM_DESC"):SetValue(('QRYRDB')->RDM_DESC)	
			oCompetSection:PrintLine()    
			cCodCom := ('QRYRDB')->RDB_CODCOM			
		EndIf 	
		
		Do While  !oReport:Cancel() .And. ('QRYRDB')->(!Eof()) .And. cCodCom ==  ('QRYRDB')->RDB_CODCOM   
	   		// Imprime Item de Competencia		 
			If cCodItem != ('QRYRDB')->RDB_ITECOM
				oIteCompSection:init()	                      			
				oIteCompSection:Cell("RDB_ITECOM"):SetValue(('QRYRDB')->RDB_ITECOM)	
				oIteCompSection:Cell("RD2_DESC"):SetValue(('QRYRDB')->RD2_DESC)	
				oIteCompSection:PrintLine()    
				cCodItem := ('QRYRDB')->RDB_ITECOM			
			EndIf 	                 
			
			Do While  !oReport:Cancel() .And. ('QRYRDB')->(!Eof()) .And. cCodItem ==  ('QRYRDB')->RDB_ITECOM	  	                              
	     	  
	     	  	// Imprime  Questao   	
	       		If cCodQue != ('QRYRDB')->RDB_CODQUE
		        	oQuestSection:init()  
					oQuestSection:Cell("RDB_CODQUE"):SetValue(('QRYRDB')->RDB_CODQUE)	
				 	SQO->(DbSetOrder(1))
				 	SQO->(DbSeek(xFilial("SQO")+('QRYRDB')->QO_QUESTAO))
				 	oQuestSection:Cell("QO_QUEST"):SetValue(SQO->QO_QUEST)  
				 	
				 	oQuestSection:Cell("QP_DESCRIC"):SetValue("")       
				 	oQuestSection:Cell("QUANT"):SetValue("")  
				 	oQuestSection:Cell("PERCENT"):SetValue("")
				 	
					oQuestSection:PrintLine()      
					cCodQue := ('QRYRDB')->RDB_CODQUE			
				EndIf   
				
				cAlter:= ('QRYRDB')->RDB_CODALT 
				cAlterDesc:= If(!Empty( ('QRYRDB')->QP_DESCRIC ), ('QRYRDB')->QP_DESCRIC , ('QRYRDB')->RBL_DESCRI )
				
				nQuant:=0
				nAltern:=0
				Do While  !oReport:Cancel() .And. ('QRYRDB')->(!Eof()) .And. cCodQue==  ('QRYRDB')->RDB_CODQUE 	  	                              
					  
					//Soma os registros ate mudar a alternativa	                                     	                                        
					If ('QRYRDB')->RDB_CODALT == cAlter        
						nQuant++
			  			('QRYRDB')->(dbSkip()) 
					Else   //Mudou a alternativa, imprime
					// Imprime  Alternativa	 
						oQuestSection:Cell("RDB_CODQUE"):SetValue("")
						oQuestSection:Cell("QO_QUEST"):SetValue("")	
						
				 		oQuestSection:Cell("QP_DESCRIC"):SetValue(cAlterDesc)       
				 		oQuestSection:Cell("QUANT"):SetValue(nQuant)  
				 		oQuestSection:Cell("PERCENT"):SetValue(transform((nQuant/nQuantResp)*100,'@R 999.99')+"%")
				 		oQuestSection:PrintLine() 
				 	     
				 		//Obtem proxima alternativa
				 		cAlter 		:= 	('QRYRDB')->RDB_CODALT 	
				 		cAlterDesc	:= 	If(!Empty( ('QRYRDB')->QP_DESCRIC ), ('QRYRDB')->QP_DESCRIC , ('QRYRDB')->RBL_DESCRI )
				 	
			 		 	// Incrementa numero da alternativa	 
				 		nAltern++ 
				 		// Se a alternativa nao e encontrada ela e adicionada ao array, caso contrario ela e incrementada
						If (nPos:= aScan(aTotAlter,{| x |,x[1]==nAltern})) == 0                                      
			  				Aadd(aTotAlter,{nAltern,nQuant})
			  			Else
			  				aTotAlter[nPos][2]+= nQuant	 
						EndIf 	     
						nQuant:=0
				   EndIf  
		    	EndDo     
		    	oReport:IncMeter()     
		    	
		    	// Incrementa numero da alternativa	 
		    	nAltern++ 
		    	// Se a alternativa nao e encontrada ela e adicionada ao array, caso contrario ela e incrementada
				If (nPos:= aScan(aTotAlter,{| x |,x[1]==nAltern})) == 0                                      
			  		Aadd(aTotAlter,{nAltern,nQuant})
			  	Else
			  		aTotAlter[nPos][2]+= nQuant	 
				EndIf 	 
				// Imprime ultima alternativa	         
		    	oQuestSection:Cell("RDB_CODQUE"):SetValue("")
				oQuestSection:Cell("QO_QUEST"):SetValue("")	
				oQuestSection:Cell("QP_DESCRIC"):SetValue(cAlterDesc)       
				oQuestSection:Cell("QUANT"):SetValue(nQuant) 
				oQuestSection:Cell("PERCENT"):SetValue(transform((nQuant/nQuantResp)*100,'@R 999.99')+"%")
				oQuestSection:PrintLine() 
	
	 	  		oQuestSection:finish() 
	 	 	 	oAlterSection:finish() 
	    	EndDo     
	    	
	    	Asort(aTotAlter,,,{ |x,y| x[1]  < y[1] } )  
	    	oAlterSection:init()  
	    	// Imprime Totais de Alternativas 	
	  	   	For nCont:=	1 to len(aTotAlter)      
	  	    	
	  	    	oAlterSection:Cell("ALTERNAT"):SetValue(aTotAlter[nCont][1])	
				oAlterSection:Cell("TOTALALT"):SetValue(aTotAlter[nCont][2])       
				oAlterSection:PrintLine() 
				
			Next nCont 
			aTotAlter:={}    
			//Inicializa array de alternativas com alternativa 1 e 0 respostas
			Aadd(aTotAlter,{1,0})		
			oAlterSection:finish() 
	 		oIteCompSection:finish()   	
	    EndDo   
	    oCompetSection:finish() 
	    oAvaliaSection:finish() 
	EndDo
EndIf	                 
('QRYRDB')->(DbCloseArea())
                          	
Return( NIL )   


/*эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁAjustaSX1	Ё Autor ЁJoeudo Santana FerreiraЁ Data Ё 25.05.07 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao ЁCriacao do Pergunte APD60R no Dicionario SX1   	          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   ЁNenhum                                                      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁNenhum                                                      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       ЁAPDR060	                                                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/ 
Static Function AjustaSX1()             

Local aRegs		:= {} 
Local cPerg		:= "APD60R"  
Local aHelp		:= {}
Local cHelp		:= ""             
Local aHelpE	:= {}
Local aHelpI	:= {}   

/*
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё AVALIACAO   												Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/   
			
aHelp := {	"Informe cСdigo da avaliacao" ,;
			"que deseja considerar para" ,;
			"impressao do relatСrio." }
aHelpE:= {	"Informe codigo de evaluacion",;
			 "que desea considerar para impresion" ,;
			 "del informe." }
aHelpI:= {	"Enter the evaluation code ",;
				"to be considered to print report." }
cHelp := ".APD060R1."     
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
 
/*
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo  	Ordem 	Pergunta Portugues  Pergunta Espanhol       Pergunta Ingles         Variavel 	Tipo  	Tamanho Decimal Presel  GSC   	Valid       Var01      	Def01           DefSPA1        	DefEng1      	Cnt01           Var02  	Def02    		DefSpa2         DefEng2	   	Cnt02  		Var03 	Def03      			DefSpa3    			DefEng3  		Cnt03  	Var04  	Def04     	DefSpa4    	DefEng4  	Cnt04  	Var05  	Def05       DefSpa5		DefEng5   	Cnt05  	XF3  	GrgSxg  cPyme	aHelpPor	aHelpEng	aHelpSpa    cHelp            Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Aadd(aRegs,{cPerg	,"01"	,"Avaliacao ? "		,"©Evaluacion ?"   		,"Evaluation ? "	 		,"mv_ch1"  	,"C"	,6		,0		,0		,"G"	,""			,"mv_par01"	,""			   		,""					,""					,""		,""		,""					,""					,""				,""			,""		,""					,""					,""				,""		,""		,""			,""			,""			,""		,""     ,""			,""			,""			,""		,"RD6","","S"	,aHelp			,aHelpI			,aHelpE			,cHelp})


/*
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё COMPETENCIA						  						Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/  

aHelp := {	"Informe ou selecione os cСdigos de ",;
			"competЙncias que deseja na impressЦo ",;
			"do relatСrio." }
aHelpE:= {	"Informe o seleccione codigos de ",;
			"competencias que desea considerar ",;
			"para impresion del informe" }
aHelpI:= {	"Enter or select the competence code ",;
			"you wish to print the report." }
cHelp := ".APD060R2."  
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo  	Ordem 	Pergunta Portugues  Pergunta Espanhol       Pergunta Ingles         Variavel 	Tipo  	Tamanho Decimal Presel  GSC   	Valid       Var01      	Def01           DefSPA1        	DefEng1      	Cnt01           Var02  	Def02    		DefSpa2         DefEng2	   	Cnt02  		Var03 	Def03      			DefSpa3    			DefEng3  		Cnt03  	Var04  	Def04     	DefSpa4    	DefEng4  	Cnt04  	Var05  	Def05       DefSpa5		DefEng5   	Cnt05  	XF3  	GrgSxg  cPyme	aHelpPor	aHelpEng	aHelpSpa    cHelp            Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Aadd(aRegs,{cPerg	,"02"	,"Competencia ? "		,"©Competencia ? "		,"Competence ?"				,"mv_ch2"  	,"C"	,99			,0		,0		,"R"	,""			,"mv_par02"	,""					,""					,""					,"RDB_CODCOM"		,""		,""			   		,""					,""				,""			,""		,""					,""					,""				,""		,""		,""			,""			,""			,""		,""     ,""			,""			,""			,""		,"RDM","","S"	,aHelp			,aHelpI			,aHelpE			,cHelp})              



/*
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё ITENS DE COMPETENCIA										Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/  

			
aHelp := {	"Informe ou selecione os itens de ",;
			"competЙncias que deseja na impressЦo ",;
			"do relatСrio." }
aHelpE:= {	"Informe o seleccione los items de ",;
			"competencias que desea considerar ",;
			"para impresion del informe" }
aHelpI:= {	"Enter or select the competence items ",;
			"you wish to print the report." }
				
cHelp := ".APD060R3."                             	
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo  	Ordem 	Pergunta Portugues  Pergunta Espanhol       Pergunta Ingles         Variavel 	Tipo  	Tamanho Decimal Presel  GSC   	Valid       Var01      	Def01           DefSPA1        	DefEng1      	Cnt01           Var02  	Def02    		DefSpa2         DefEng2	   	Cnt02  		Var03 	Def03      			DefSpa3    			DefEng3  		Cnt03  	Var04  	Def04     	DefSpa4    	DefEng4  	Cnt04  	Var05  	Def05       DefSpa5		DefEng5   	Cnt05  	XF3  	GrgSxg  cPyme	aHelpPor	aHelpEng	aHelpSpa    cHelp            Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/

Aadd(aRegs,{cPerg	,"03"	,"Item Competencia ? ","©Item Competencia ? "	,"Competence Item ?"		,"mv_ch3"  	,"C"	,99			,0		,0		,"R"	,""			,"mv_par03"	,""					,""					,""					,"RDB_ITECOM"		,""		,""					,""					,""				,""			,""		,""					,""					,""				,""		,""		,""			,""			,""			,""		,""     ,""			,""			,""			,""		,"RD2","","S"	,aHelp			,aHelpI			,aHelpE			,cHelp})              


/*  
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё QUESTOES													Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/    

aHelp := {	"Informe ou selecione questУes" ,;
			"que deseja considerar para ",;
			"impressao do relatСrio." }
aHelpE:= {	"Informe o seleccione preguntas ",;
			 "que desea considerar para ",;
			 "impresion del informe." }
aHelpI:= {	"Enter or select the questions",;
			"to print the report." }
cHelp := ".APD060R4."     
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo  	Ordem 	Pergunta Portugues  Pergunta Espanhol       Pergunta Ingles         Variavel 	Tipo  	Tamanho Decimal Presel  GSC   	Valid       Var01      	Def01           DefSPA1        	DefEng1      	Cnt01           Var02  	Def02    		DefSpa2         DefEng2	   	Cnt02  		Var03 	Def03      			DefSpa3    			DefEng3  		Cnt03  	Var04  	Def04     	DefSpa4    	DefEng4  	Cnt04  	Var05  	Def05       DefSpa5		DefEng5   	Cnt05  	XF3  	GrgSxg  cPyme	aHelpPor	aHelpEng	aHelpSpa    cHelp            Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Aadd(aRegs,{cPerg	,"04"	,"QuestУes  ?"  		,"Preguntas  ?"     		,"Questions  ?"			,"mv_ch4"  	,"C"	,99			,0		,0		,"R"	,""			,"mv_par04"	,"" 	 	    ,""				,""				,"QO_QUESTAO"			,""		,""				,""				,""				,""			,""		,""					,""					,""				,""		,""		,""			,""			,""			,""		,""     ,""			,""			,""			,""		,"SQO"	,""   ,"S"	,aHelp  ,aHelpI   ,aHelpE  ,cHelp})


/*
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё AGENDA - INICIAL											Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/   

aHelp := {	"Informe data inicial da" ,;
			"avaliaГЦo ou deixe em branco",;
			"para vir todas as agendas." }
aHelpE:= {	"Informe la fecha inicial de la",;
			 "evaluacion o deje en blanco",;
			 "para que vengan todas las agendas." }
aHelpI:= {	"Enter the evaluation initial data",;
			"or leave it in blank allowing the",;
			"system to display all schedules. "}
cHelp := ".APD060R5."     
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 

/*
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo  	Ordem 	Pergunta Portugues  Pergunta Espanhol       Pergunta Ingles         Variavel 	Tipo  	Tamanho Decimal Presel  GSC   	Valid       Var01      	Def01           DefSPA1        	DefEng1      	Cnt01           Var02  	Def02    		DefSpa2         DefEng2	   	Cnt02  		Var03 	Def03      			DefSpa3    			DefEng3  		Cnt03  	Var04  	Def04     	DefSpa4    	DefEng4  	Cnt04  	Var05  	Def05       DefSpa5		DefEng5   	Cnt05  	XF3  	GrgSxg  cPyme	aHelpPor	aHelpEng	aHelpSpa    cHelp            Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Aadd(aRegs,{cPerg	,"05"	,"InМcio da AvaliaГЦo ?"			,"Inicio de la Evaluacion?"			,"Evaluation Beginning ?"				,"mv_ch5"  	,"D"	,8			,0		,0		,"G"	,""			,"mv_par05"	,"" 	 	    ,""				,""				,""			,""		,""				,""				,""				,""			,""		,""					,""					,""				,""		,""		,""			,""			,""			,""		,""     ,""			,""			,""			,""		,""	,""   ,"S"	,aHelp  ,aHelpI   ,aHelpE  ,cHelp})


/*
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё AGENDA - FINAL											Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/   

aHelp := {	"Informe data final da" ,;
			"avaliaГЦo ou deixe em branco",;
			"para vir todas as agendas." }
aHelpE:= {	"Informe la fecha final de la",;
			 "evaluacion o deje en blanco",;
			 "para que vengan todas las agendas.." }
aHelpI:= {	"Enter the evaluation final data",;
			"or leave it in blank allowing the",;
			"system to display all schedules. "}
cHelp := ".APD060R6."     
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo  	Ordem 	Pergunta Portugues  Pergunta Espanhol       Pergunta Ingles         Variavel 	Tipo  	Tamanho Decimal Presel  GSC   	Valid       Var01      	Def01           DefSPA1        	DefEng1      	Cnt01           Var02  	Def02    		DefSpa2         DefEng2	   	Cnt02  		Var03 	Def03      			DefSpa3    			DefEng3  		Cnt03  	Var04  	Def04     	DefSpa4    	DefEng4  	Cnt04  	Var05  	Def05       DefSpa5		DefEng5   	Cnt05  	XF3  	GrgSxg  cPyme	aHelpPor	aHelpEng	aHelpSpa    cHelp            Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Aadd(aRegs,{cPerg	,"06"	,"Final da AvaliaГЦo ?"    	,"Final de la Evaluacion?"    	,"Evaluation End ?"			,"mv_ch6"  	,"D"	,8			,0		,0		,"G"	,""			,"mv_par06"	,""					,""					,""					,""			,""		,""				,""				,""				,""			,""		,""					,""					,""				,""		,""		,""			,""			,""			,""		,""     ,""			,""			,""			,""		,""	,""   ,"S"	,aHelp  ,aHelpI   ,aHelpE  ,cHelp})


ValidPerg(aRegs,cPerg)

Return Nil
                
   
