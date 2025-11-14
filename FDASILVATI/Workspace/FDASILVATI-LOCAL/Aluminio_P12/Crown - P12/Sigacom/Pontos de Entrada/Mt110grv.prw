#include "rwmake.ch"   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±ºPrograma  ³MT110TOK  ³Autor  ³Ricardo Baldoni     	³ Data ³  13/07/05º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de entrada que valida o usuario que esta realizando  ³±±
±±³	         ³ a alteracao de SC. Este deve ser o mesmo que incluiu a SC  ³±±
±±³          ³ anteriormente. 											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³	Compras - Aluminio			                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane 	  ³14/01/09³ Tratamento em copia de SC para nao validar o ³±±
±±³	              ³        ³ usuario                                      ³±± 
±±³Allan Bonfim   ³29/12/09³ Validar também pelo código do usuário	      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges 	  ³30/09/14³ Chamado 305776 . Ao alterar uma solicitação  ³±±
±±³          	  ³        ³ não estava limpando alguns campos custom.    ³±±
±±³          	  ³        ³ consequentemente esta dando problema no PE   ³±±
±±³          	  ³        ³ MT110CP2 linha 69.                           ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

User Function MT110GRV()

*--------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 29/12/2009                             *
*--------------------------------------------------------------*
Local _AltSC	:=GetMV("MV_ALTERAS") // Este parametro contem o ID do usuário que será exceção no ponto do entrada
Local _usuario	:=""
Local _usuario	:=alltrim(SC1->C1_SOLICIT)
Local _cCodUser	:=alltrim(SC1->C1_USER)   
Local _lcond	:= .F.
Local _aArea     := GetArea()  //Variavel "gravacao" da area

DbSelectArea("SC1") // Solicitacao de Compras
Reclock("SC1",.F.)
SC1->C1_APROV  := "B"        // Solicitacao Bloqueada
SC1->C1_WF     := " "        // Sergio em Jan/2007 - Controle do WF
SC1->C1_WFID   := " "        // Sergio em Jan/2007 - Controle do WF
SC1->C1_LIBERAD := " "       // Alex Borges - 30/09/14 -  Chamado 305776 
SC1->C1_CRWUSUL := " "       // Alex Borges - 30/09/14 -  Chamado 305776 
SC1->C1_CRWCOTL := " "       // Alex Borges - 30/09/14 -  Chamado 305776 
SC1->C1_DATALIB := CTOD("")  // Alex Borges - 30/09/14 -  Chamado 305776 
MsUnLock()

RestArea(_aArea)

*-------------------------------------------------------------------------------*
* Alterado por Cristiane em 14/01/09 - Tratamento em copia de Sc                *
*-------------------------------------------------------------------------------*
If Altera .and. lCopia = .F. 
*-------------------------------------------------------------------------------*
	If ALLTRIM(SUBSTR(cusername,1,10)) == alltrim(SC1->C1_SOLICIT) .or. __cuserid $ _AltSC .or. __cuserid == _cCodUser 
*--------------------------------------------------------------*
		_lcond	:= .T.
	else           
		Alert("Somente o usuario " + SC1->C1_SOLICIT + " poderá alterar essa SC")
		_lcond	:= .F.
	Endif                                                                      
Else               
	_lcond	:= 	.T.
Endif         

Return (_lcond)