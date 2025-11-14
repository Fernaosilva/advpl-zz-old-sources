#include "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUCTB01  ³AUTOR: ³Felipe Geraldo         ³DATA: ³ 31/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Lancamento Padrao 532/002   								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake.   				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.  		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA         	 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Allan Bonfim   ³26/10/09³Buscar a conta débito do cadastro da          ³±±
±±³               ³        ³natureza - IPI	  - Chamado 184181        	  ³±±
±±³Allan Bonfim   ³23/10/09³Trazer a conta débito de ICMS LP 530-005 -    ³±± 
±±³				  ³		   ³Chamado 184071	  							  ³±± 
±±³Allan Bonfim   ³27/11/09³Trazer a conta débito de INSS LP532-002 -  	  ³±± 
±±³				  ³		   ³Chamado 184176        						  ³±±  
±±³Allan Bonfim   ³17/02/10³Trazer a conta débito de ISS LP532-002 -  	  ³±± 
±±³				  ³		   ³Chamado 190465   	  						  ³±± 
±±³Esequias       ³29/10/10³Inclusao de tratativa para contabilizacao do  ³±±
±±³               ³        ³fornecedor de ativo fixo                      ³±±
±±³Esequias       ³23/11/10³Inclusao restore area "SD1" - chamado 205184  ³±± 
±±³Esequias       ³24/11/10³Alterada tratativa da variavel _cTes, alterado³±± 
±±³               ³        ³restore de "SD1" para "SF4" - chamado 205184  ³±± 
±±³Esequias       ³16/12/10³Inclusao de posicionamento da tabela SD1, uti-³±± 
±±³               ³        ³lizado para baixas de titulos - chamado 205184³±±
±±³Michele Silva  ³20/06/11³Alteracao na condição para natureza ICMS conf.³±± 
±±³               ³        ³chamado 214022                                ³±±
±±³Michele Silva  ³11/08/11³Alteracao na contabil. variação cambial para  ³±± 
±±³               ³        ³atender chamado 213443 - LP 599 - 001/002     ³±±
±±³Michele Silva  ³26/08/11³Alteracao para atender chamado 226619         ³±± 
±±³Luis Alberto   ³20/12/12³Alteracao para atender chamado 250973.        ³±± 
±±³               ³        ³Reposionar o registro da tabela SA2 para que  ³±±
±±³               ³        ³descricao do fornecedor nao saia incorreta.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³01/12/14³Ajuste para pegar o cfop da nota nao da TES   ³±±
±±³               ³        ³Chamado: 310414.                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±    
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCTB01()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sava areas abertas                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

*--------------------------------------------------------
* Esequias - 23/11/10 / 24/11/10 / 16/12/10
*--------------------------------------------------------
Local aArea := GetArea()
Local aSF4Area := SF4->( GetArea() ) 
Local aSD1Area := SD1->( GetArea() )
Local aSA2Area := SA2->( GetArea() ) //Luis Alberto- 20/12/2012- chamado 250973-Reposcionamento SA2

SetPrvt("_NCONTA")
*--------------------------------------------------------

_nconta  := " "

If ALLTRIM(SE2->E2_FORNECE) $ "UNIAO"
	If ALLTRIM(SE2->E2_NATUREZ) $ "IRF"
		_nconta := SED->ED_DEBITO       
	ElseIf ALLTRIM(SE2->E2_NATUREZ) $ "PIS/COFINS/CSLL"
		_nconta := SED->ED_DEBITO
*--------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 26/10/2009   						   *
*--------------------------------------------------------------*
	ElseIf ALLTRIM(SE2->E2_NATUREZ) $ "IPI"
		_nconta := SED->ED_DEBITO            	
*--------------------------------------------------------------*		
	Else
		_nconta := SA2->A2_CONTA	
*--------------------------------------------------------------* 
* Alterado por Allan Bonfim -  23/10/2009   						   *
*--------------------------------------------------------------*
	EndIf

//Alterado por Michele Silva - 20/06/2011 (alterado o operador de $ para == no caso do ICMS

ElseIf ALLTRIM(SE2->E2_FORNECE) $ "ESTADO"	
		If ALLTRIM(SE2->E2_NATUREZ) == "ICMS"
			_nconta := SED->ED_DEBITO            
		Else
			_nconta := SA2->A2_CONTA	 
		EndIf   
*--------------------------------------------------------------* 
* Alterado por Allan Bonfim -  27/11/2009						       *
*--------------------------------------------------------------*
ElseIf ALLTRIM(SE2->E2_FORNECE) $ "INPS/INSS"	
		If ALLTRIM(SE2->E2_NATUREZ) $ "INSS"
			_nconta := SED->ED_DEBITO             
		Else
			_nconta := SA2->A2_CONTA 
		Endif        
*--------------------------------------------------------------*		                  
*--------------------------------------------------------------* 
* Alterado por Allan Bonfim -  17/02/2010						       *
*--------------------------------------------------------------*		
ElseIf ALLTRIM(SE2->E2_FORNECE) $ "MUNIC"	
		If ALLTRIM(SE2->E2_NATUREZ) $ "ISS"
			_nconta := SED->ED_DEBITO             
		Else
			_nconta := SA2->A2_CONTA 
		Endif  				             
Else

*--------------------------------------------------------
* Esequias - 29/10/10
*--------------------------------------------------------
* Esequias - 24/11/10 / 16/12/10
*--------------------------------------------------------   
	_cTes := IF (Empty(SE2->E2_NUM),SD1->D1_TES,Posicione("SD1",1,xfilial("SD1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA,"D1_TES"))
*-------------------------------------------------------- 	
	DbSelectArea("SF4")
	DbSetOrder(1)
	if DbSeek(xFilial("SF4")+_cTes)
		If !SF4->F4_ATUATF == 'S'        //Michele (26/08/11)
			_nconta := SA2->A2_CONTA // Conta Forncedor Cadastrado
		Else
		   // RICARDO LIMA - 01/12/14
			IF SUBSTR(ALLTRIM(SD1->D1_CF),1,1) == '3'
				_nconta := "2110206" // Conta Fornecedor Ativo Internacionais
			Else
				_nconta := "2110106" // Conta Fornecedor Ativo Nacional
			Endif
		Endif
	
	Else
	_aAreaSA2 := SA2->(GETAREA())
	   IF Posicione("SA2",1,xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA,"A2_EST") <> "EX" .AND. SE2->E2_MOEDA == 2 .AND. (SE2->E2_ORIGEM == "FINA050 " .OR. SE2->E2_ORIGEM == "SIGAEIC ")    //MICHELE (22/08/2011)
	      _nconta := "2110206"

	   EndIf
	RESTAREA(_aAreaSA2)   
	EndIf

    IF Empty(_nconta)
       _nconta := SA2->A2_CONTA
    Endif
*--------------------------------------------------------	
Endif
*--------------------------------------------------------------*	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura areas utilizadas                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*--------------------------------------------------------
* Esequias - 23/11/10 / 24/11/10 / 16/12/10
*--------------------------------------------------------
RestArea(aSD1Area)
RestArea(aSF4Area)
RestArea(aSA2Area)//Luis Alberto- 20/12/2012- chamado 250973-Reposcionamento SA2

*--------------------------------------------------------
RestArea(aArea)

Return(_nconta)
