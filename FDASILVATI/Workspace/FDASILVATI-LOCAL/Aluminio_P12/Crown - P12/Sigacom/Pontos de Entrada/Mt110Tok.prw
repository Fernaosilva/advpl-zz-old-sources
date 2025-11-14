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
±±³ Marion    	  ³04/04/06³ Tratamento em alteracoes Sc incluindo itens  ³±±
±±³ Cristiane 	  ³14/01/09³ Tratamento em copia de SC para nao validar o ³±±
±±³	              ³        ³ usuario                                      ³±± 
±±³Allan Bonfim   ³29/12/09³ Validar também pelo código do usuário	      ³±±
±±³Alex Borges    ³12/03/18³ Chamado 362811. Protheus 12.                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User Function MT110TOK()  

*-------------------------------------------------------------------------------*
* Alterado por Marion em 04/04/06 - Tratamento em alteracoes de Sc incluindo novos itens *
*-------------------------------------------------------------------------------*
Local _cArea		:= GetArea()                              
*--------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 29/12/2009                              *
*--------------------------------------------------------------*
Local _cAltSC		:=GetMV("MV_ALTERAS") // Este parametro contem o ID do usuário que será exceção no ponto do entrada
Local _cSolicitante	:=""
Local _cNumSC 		:= CA110NUM   
Local _lcond		:= .F.       

//Alex Borges - 12/03/18 - Chamado 362811                           
IF !EMPTY(_cNumSC)
	IF FUNNAME() <> 'EICSI400' //Alex Borges - 12/03/18 - Chamado 362811
		DbSelectArea("SC1")
		DbSetOrder(1)
		DbSeek(xFilial("SC1") + _cNumSC)
		Do While !Eof() .and. SC1->C1_NUM == _cNumSC
		   _cSolicitante:=alltrim(SC1->C1_SOLICIT)
		   _cCodUser:=alltrim(SC1->C1_USER)     
		*--------------------------------------------------------------*
		   DbSelectArea("SC1")
		   DbSkip()
		Enddo   
		*-------------------------------------------------------------------------------*
		
		*-------------------------------------------------------------------------------*
		* Alterado por Cristiane em 14/01/09 - Tratamento em copia de Sc                *
		*-------------------------------------------------------------------------------*
		If Altera .and. lCopia = .F. 
		   *-------------------------------------------------------------------------------*
		   * Alterado por Marion em 04/04/06 - Tratamento em alteracoes de Sc incluindo novos itens *
		   *-------------------------------------------------------------------------------*
		   //If alltrim(Substr(CUSUARIO,7,10)) == alltrim(SC1->C1_SOLICIT)       
		*--------------------------------------------------------------* 
		*  Alterado por Allan Bonfim - 29/12/2009                              *
		*--------------------------------------------------------------*
		   If ALLTRIM(SUBSTR(cusername,1,10)) == _cSolicitante .or. __cuserid $ _cAltSC .or. __cuserid == _cCodUser    
		*--------------------------------------------------------------*   
		      RestArea(_cArea)
		   *-------------------------------------------------------------------------------*	  
		   _lcond := .T.
		   else           
		      *-------------------------------------------------------------------------------*
		      * Alterado por Marion em 04/04/06 - Tratamento em alteracoes de Sc incluindo novos itens *
		      *-------------------------------------------------------------------------------*
		   	  //Alert("Somente o usuario " + SC1->C1_SOLICIT + " poderá alterar essa SC")
			  Alert("Somente o usuario " + _cSolicitante + " poderá alterar essa SC")
			  RestArea(_cArea)
		      *-------------------------------------------------------------------------------*	  
		   _lcond := .F.
		   Endif                                                                      
		Else  
		   *-------------------------------------------------------------------------------*
		   * Alterado por Marion em 04/04/06 - Tratamento em alteracoes de Sc incluindo novos itens *
		   *-------------------------------------------------------------------------------*
		   RestArea(_cArea)             
		   *-------------------------------------------------------------------------------*	     
		   _lcond := .T.
		Endif  
	//Alex Borges - 12/03/18 - Chamado 362811
	ELSE            
		DbSelectArea("SC1")
		DbSetOrder(1)
		IF DbSeek(xFilial("SC1") + _cNumSC)
			RECLOCK("SC1",.F.)
			SC1->C1_COTACAO := 'IMPORT'
			SC1->(MSUNLOCK())           
			ALERT("PASSOU NO SC1 RECLOCK")
		ENDIF
	ENDIF 
ENDIF

   
Return (_lcond)