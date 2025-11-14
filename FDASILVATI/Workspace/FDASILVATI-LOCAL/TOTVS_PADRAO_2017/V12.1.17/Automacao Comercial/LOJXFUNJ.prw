#Include 'Protheus.ch'


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±³Funcao    ³LJEAICOMPANY³ Autor ³ Alan Oliveira ³ Data ³26/11/10  		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao para identificar se deve gerar xml do contas a Rece-³±±
±±³          ³ ber. No processo de integracao Live Bematech x Protheus    ³±±
±±³          ³ apenas os títulos de um cliente (codigo Branch) no cadastro ±±
±±³          ³ De/Para empresas XXD quando incluidos na Matriz devem gerar ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ljeaicompany(SE1->E1_CLIENTE)                      		  	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCliente - Código do cliente na geracao do contas a receber³±±
±±³          ³ 															  		³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ ExpL1 = .T.             									  		³±±
±±³          ³                                     						  	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Integracao EAI - Live Bematech x Protheus			  			³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Ljeaicompany(cCliente)

Local aCompany := SuperGetMv("MV_EAICOMP",,"")//Paramentro da Integracao EAI que deve ser preenchido para identificar a Matriz.
Local lRet     := .T.

If !Empty(aCompany)
	aCompany := StrTokArr(aCompany, "|")
	/*
	Referência
	Company
	Branch
	Empresa
	Filial
	*/
	
	If Len(aCompany) == 5 
		   //APENAS TITULOS DE UMA BRANCH INCLUÍDO NA MATRIZ DEVEM GERAR XML 
		If !Len(FWEAIEMPFIL(Padr(aCompany[2],12), Padr(cCliente,12),  PADR("BEMATECH",15))) > 0 .AND. aCompany[5] == Alltrim(cFilant) .OR.;
		   !aCompany[5] == Alltrim(cFilant) 
			lRet 	 := .F.
		Endif
	Else
		lRet 	 := .F.
	Endif	                                                                                                                                                                   
Endif
 
Return lRet 