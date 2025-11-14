#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ AluEst29  ³AUTOR: ³CRISTIANE             ³DATA: ³ 09/05/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Gatilho para validar se o produto tem estrutura CH 243558  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padrao para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ OP Prevista  (mata 651)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	   ³ ALTERACAO OCORRIDA      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³ 21/11/16  ³ Chamado 355527. Projeto A028/16. Permitir    ³±±
±±³            ³           ³ geracao de OP para produto sem estrutura     ³±±
±±³            ³           ³ para requisicao de tampa basica.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre (MRC) ³21/03/17   ³ Chamado 361896 - Verifica de Produto foi     ³±±
±±³            ³           ³ totalmente preenchido pelos departamentos    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Sidnei Lima³02/03/18   ³ Chamado 374098 - Verifica qual informacoes   ³±±
±±³            ³           ³ do Produto estão incompletas, a avisa a area ³±±
±±³            ³           ³ especfica.                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function ALUEST29()

LOCAL _cProduto := SPACE(15)

If !( Alltrim( FUNNAME() ) = "U_ALUACD06")						// Alex Borges - 21/11/16 - Chamado 355527
	If SG1->( dbSeek( xFilial("SG1") + M->C2_PRODUTO ) )
		_cProduto := M->C2_PRODUTO
	Else  
	    //Sidnei Lima - 15/03/2018 - Chamado 374098  
        //MsgAlert("Produto sem estrutura !!!" + CRLF+CRLF + "Entrar em contato com o Depto de Cadastro de Estrutura do Produto " + M->C2_PRODUTO )		
		MsgAlert("Produto sem estrutura !!!" + CRLF+CRLF + "Entrar em contato com o Depto.Controladoria de Cadastro de estrutura do Produto " + M->C2_PRODUTO )		                                                                            
		_cProduto := SPACE(15)
	Endif

	//---André (MRC) - 21/01/2017 - Chamado: 361896 - Verifica se Produto esta totalmente preenchido pelos departamentos
	If GetMV("CE_ETAPA2")
		dbSelectArea("SB1")
		dbSetOrder( 1 )                                             	
		
		If dbSeek( xFilial("SB1") + M->C2_PRODUTO )
		
		     //Sidnei Lima - 02/03/2018 - Chamado 374098 
			 //If ( SB1->B1_A_OKCOM = "2" .OR. SB1->B1_A_FIS = "2" .OR. SB1->B1_A_OKPRO = "2" .OR. SB1->B1_A_OKLOG = "2" .OR. SB1->B1_A_OKCON = "2" )

				//MsgInfo("Cadastro de Produto incompleto !!!!" + CRLF+CRLF + "Contate Comercial para maiores detalhes", "Bloqueio de OP")

				//---André (MRC) - 21/03/2016
				//Chamado: 361896 - Retornar BRANCO no codigo do produto impedindo geração de ordem de produção
								
				//_cProduto := SPACE( 15 )

			//Endif   		

            if Alltrim(SB1->B1_A_OKCOM)== "2"                                                                                                                                      
    		   MsgInfo("Cadastro de Produto incompleto !!!!" + CRLF+CRLF + "Entrar em contato com o Depto.Comercial para maiores detalhes", "Bloqueio de OP")
			   _cProduto := SPACE( 15 )
			endif
			      
			if Alltrim(SB1->B1_A_FIS)== "2"
  			   MsgInfo("Cadastro de Produto incompleto !!!!" + CRLF+CRLF + "Entrar em contato com o Depto.Fiscal para maiores detalhes", "Bloqueio de OP")
  			   _cProduto := SPACE( 15 ) 
  			endif   
  			          
  			if Alltrim(SB1->B1_A_OKPRO)== "2"
               MsgInfo("Cadastro de Produto incompleto !!!!" + CRLF+CRLF + "Entrar em contato com o Depto.Produção para maiores detalhes", "Bloqueio de OP")  			           
               _cProduto := SPACE( 15 )
            endif   
                        
            if Alltrim(SB1->B1_A_OKLOG)== "2"                        
               MsgInfo("Cadastro de Produto incompleto !!!!" + CRLF+CRLF + "Entrar em contato com o Depto.Logística para maiores detalhes", "Bloqueio de OP")  			           
               _cProduto := SPACE( 15 )
            endif   
                        
            if Alltrim(SB1->B1_A_OKCON)== "2"        
               MsgInfo("Cadastro de Produto incompleto !!!!" + CRLF+CRLF + "Entrar em contato com o Depto.Controladoria para maiores detalhes", "Bloqueio de OP")  			                  
               _cProduto := SPACE( 15 )
            endif   
            
			//Fim - Sidnei Lima
		Endif
	Endif

Else
	_cProduto := M->C2_PRODUTO
EndIf

Return( _cProduto )