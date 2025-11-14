#INCLUDE "rwmake.ch"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F240TIT   º Autor ³ Alex Borges        º Data ³  13/06/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ O ponto de entrada utilizado no momento da seleção do forneº±±
±±º          ³ cedor na montagem do bordero.	    					  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS                            			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges ³13/06/14³ Chamado 294360, melhoria na tela de pagamento   ³±±
±±³            ³        ³ antecipado.                                     ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function F240TIT 

Local lRet       := .T.
	
If !empty((cAliasSE2)->E2_OK)
	//Busca os títulos de NDF e PA dos fornecedores selecionados
	_cQuery :=" SELECT E2_FORNECE,E2_LOJA,E2_NOMFOR,E2_EMISSAO,E2_PREFIXO,E2_NUM,E2_VALOR,E2_TIPO, E2_EMISSAO, E2_VENCTO, E2_HIST " 
	_cquery +="   FROM " +Retsqlname("SE2") 
    _cquery +="  WHERE E2_FILIAL='"+xFilial("SE2")+"'"
    _cQuery +="    AND E2_TIPO in ('PA','NDF')
    _cQuery +="    AND E2_SALDO>0 " 
    _cQuery +="    AND E2_FORNECE='"+(cAliasSE2)->E2_FORNECE + "' AND " + "E2_LOJA='" + (cAliasSE2)->E2_LOJA+"'"
    _cQuery +=" AND D_E_L_E_T_<>'*' "
    _cQuery +=" ORDER BY E2_FORNECE,E2_LOJA,E2_NUM "
    
    _cQuery := ChangeQuery(_cQuery) 
       
    If ( Select ( "TRBX" ) <> 0 )
	    dbSelectArea ("TRBX")
    	dbCloseArea ()
      	Endif                       
      
      	DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TRBX", .F.)                  
	
	If !TRBX->(eof())
 		TRBX->(dbgotop())

        _aFornec := {}              
        _aTit :={}
        While !TRBX->(eof())
        	//aadd(_aFornec,;
            //Alltrim(TRBX->E2_FORNECE+" "+TRBX->E2_LOJA+" "+TRBX->E2_NOMFOR+" " + TRBX->E2_PREFIXO+" " +TRBX->E2_NUM+" " +TRANSFORM(TRBX->E2_VALOR,"@E 999999,999.99")+" "+TRBX->E2_TIPO)) // Alex Borges 11/06/2014 - Chamado 294360
            aadd(_aTit,;
            {TRBX->E2_FORNECE,TRBX->E2_LOJA,ALLTRIM(TRBX->E2_NOMFOR), ALLTRIM(TRBX->E2_TIPO), ALLTRIM(TRBX->E2_PREFIXO),TRBX->E2_NUM,Dtoc(Stod(TRBX->E2_EMISSAO)),DtoC(Stod(TRBX->E2_VENCTO));
            ,Transform(TRBX->E2_VALOR, PesqPict("SE2","E2_VALOR")),ALLTRIM(TRBX->E2_HIST)})
            TRBX->(dbskip())
        end                                                              
  
        nList:= 1
        DEFINE MSDIALOG _oDlg FROM 0,0 TO 650,908 PIXEL TITLE "Fornecedores com Pagamentos Antecipados"
        @ 10,10 LISTBOX oList VAR _cVar FIELDS HEADER ;
		"Fornecedor" , "Loja" ,"Nome Forn","Tipo", "Prefixo", "Num. Titulo","Emissao", "Vencimento", "Valor", "Obs"  SIZE 440,260 OF oDlg PIXEL
		oList:SetArray( _aTit )
		oList:bLine := {|| {_aTit[oList:nAt,1] ,;
		                    _aTit[oList:nAt,2] ,;
		                    _aTit[oList:nAt,3] ,;
		                    _aTit[oList:nAt,4] ,;
		                    _aTit[oList:nAt,5] ,;
		                    _aTit[oList:nAt,6] ,;
		                    _aTit[oList:nAt,7] ,;
		                    _aTit[oList:nAt,8] ,;
		                    _aTit[oList:nAt,9] ,;
		                    _aTit[oList:nAt,10]  }} 
        
        /*oList:= tListBox():New(10,26,{|u|if(Pcount()>0,nList:=u,nList)},_aFornec,200,100,,_oDlg,,,,.T.)
        oButton:=tButton():New(120,150,"Avançar",_oDlg,{||lRet:=.T.,_oDlg:End()},50,20,,,,.T.)
        oButton:=tButton():New(120,200,"Cancelar",_oDlg,{||lRet:=.F.,_oDlg:End()},50,20,,,,.T.)*/ // Alex Borges 11/06/2014 - Chamado 294360
        oButton:=tButton():New(290,340,"Avançar",_oDlg,{||lRet:=.T.,_oDlg:End()},50,20,,,,.T.)
        oButton:=tButton():New(290,390,"Cancelar",_oDlg,{||lRet:=.F.,_oDlg:End()},50,20,,,,.T.)
        ACTIVATE MSDIALOG _oDlg CENTERED
  
	Endif   
Endif

Return lRet