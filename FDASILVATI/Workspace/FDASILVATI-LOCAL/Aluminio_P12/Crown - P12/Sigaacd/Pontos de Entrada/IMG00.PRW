/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³IMG00     ³AUTOR: ³Sandro Valex           ³DATA: ³ 11/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de Entrada referente as imagens de "rosto" das       ³±±
±±³          ³ etiquetas                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padrao para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Anderson      ³10062008³Adequacao de Cabecalho                        ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
User Function IMG00

If paramixb[1] =='T_ACDI10PR' .or. paramixb[1] =='T_ACDI10CX'
		MSCBBEGIN(1,6) //Inicio da Imagem da Etiqueta
		MSCBBOX(00,00,76,25,100)
		MSCBSAY(05,02,'PRODUTO DE :'+mv_par01,"N","0","025,035",.T.)
		MSCBSAY(05,06,Posicione('SB1',1,xFilial("SB1")+mv_par01,"B1_DESC"),"N","0","025,035",.T.)
		MSCBSAY(05,10,'PRODUTO ATE:'+mv_par02,"N","0","025,035",.T.)
		MSCBSAY(05,14,Posicione('SB1',1,xFilial("SB1")+mv_par02,"B1_DESC"),"N","0","025,035",.T.)
		MSCBEND()             
ELSEIf paramixb[1] =='U_ACDIMGB2' 		
		MSCBBEGIN(1,6) //Inicio da Imagem da Etiqueta
		MSCBBOX(00,00,76,25,100)                                    
		MSCBSAY(05,02,'ETIQUETAS DO ARMAZEM '+mv_par01,"N","0","025,035",.T.)				
		MSCBSAY(05,06,'PRODUTO DE :'+mv_par02,"N","0","025,035",.T.)
		MSCBSAY(05,10,Posicione('SB1',1,xFilial("SB1")+mv_par02,"B1_DESC"),"N","0","025,035",.T.)
		MSCBSAY(05,14,'PRODUTO ATE:'+mv_par03,"N","0","025,035",.T.)
		MSCBSAY(05,18,Posicione('SB1',1,xFilial("SB1")+mv_par03,"B1_DESC"),"N","0","025,035",.T.)
		MSCBEND()             
ElseIf paramixb[1] =='RT_ACDI10PR' 
		MSCBBEGIN(1,6) //Inicio da Imagem da Etiqueta
		MSCBBOX(00,00,76,25,100)
		MSCBSAY(05,02,'RE-IMPRESSAO DE ETIQUETA',"N","0","025,035",.T.)
		MSCBSAY(05,06,'PRODUTO : '+CB0->CB0_CODPRO,"N","0","025,035",.T.)
		MSCBSAY(05,10,Posicione('SB1',1,xFilial("SB1")+CB0->CB0_CODPRO,"B1_DESC"),"N","0","025,035",.T.)
		MSCBSAY(05,14,'DESCRICAO DA BARRA: ',"N","0","025,035",.T.)
		MSCBSAY(05,20,CB0->CB0_CODETI,"N","0","025,035",.T.)
		MSCBEND()
ElseIf paramixb[1] =='T_ACDI10NF' // identificacao de produto
		MSCBBEGIN(1,6) //Inicio da Imagem da Etiqueta
		MSCBBOX(00,00,76,25,100)
		MSCBSAY(05,02,'NOTA :'+SF1->F1_DOC+' '+SF1->F1_SERIE,"N","0","025,035",.T.)
		MSCBSAY(05,06,'FORNECEDOR:'+SF1->F1_FORNECE,"N","0","025,035",.T.)
		MSCBSAY(05,10,Posicione('SA2',1,xFilial("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA,"A2_NREDUZ"),"N","0","025,035",.T.)
		MSCBEND()
ElseIf paramixb[1] =='RT_ACDI10NF' // identificacao de produto
		MSCBBEGIN(1,6) //Inicio da Imagem da Etiqueta
		MSCBBOX(00,00,76,25,100)
		MSCBSAY(05,03,'RE-IMPRESSAO DE ETIQUETA',"N","0","025,035",.T.)
		MSCBSAY(05,07,'NOTA :'+SF1->F1_DOC+' '+SF1->F1_SERIE,"N","0","025,035",.T.)
		MSCBSAY(05,11,'FORNECEDOR:'+SF1->F1_FORNECE,"N","0","025,035",.T.)
		MSCBSAY(05,15,Posicione('SA2',1,xFilial("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA,"A2_NREDUZ"),"N","0","025,035",.T.)
		MSCBEND()
EndIf

Return .t.