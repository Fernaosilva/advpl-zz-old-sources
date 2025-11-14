#include "rwmake.ch"        // incluido pelo assistente de conversao do AP6 IDE em 04/11/02

User Function F240fil()        // incluido pelo assistente de conversao do AP6 IDE em 04/11/02

Local _lForExc := .T.
Local _cNatDes := GETMV("CE_F420FIL") // RICARDO LIMA - 24/10/14  "357,329,337,355,339,330"
SetPrvt("CFILTRO,")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ F240FIL  ³ Autor ³ Nilza                 ³ Data ³ 05.02.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada para filtrar duplicatas na emissao do     ³±±
±±³          ³ bordero de pagamentos. Nao entra as duplicatas com diverg. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFIN                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³  Motivo da Alteracao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar  ³11/01/08³Verifica se os Fornecedores possuem PA           ³±±  
±±³Allan Bonfim³11/01/11³Filtro que anteriormente era executado pela 	  ³±±
±±³			   ³		³função FA240CHECF - Chamado 210311			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe     ³30/08/11³PROJETO BOLETO CODIGO DE BARRAS / DDA            ³±±
±±³            ³        ³Adiciona o filtro somente titulos com codigo de  ³±±
±±³            ³        ³barras quando o modelo de pagamento for 99       ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane  ³28/12/11³Inclui tipo NDF na listagem da tela. CH 233485   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane  ³18/12/12³Nao mostrar o fornecedor Maia.       CH 244896   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Claudio R  ³15/04/13³Incluso filtro para nao informar fornecedor com  ³±±
±±³            ³        ³CPF - chamado 263991							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane  ³29/04/13³O filtro do chamado 263991 - coloquei no if so de³±±
±±³            ³        ³modelo 99.                   				      ³±±
±±³ Cristiane  ³17/07/13³O filtro do chamado 263991 - coloquei condicao   ³±±
±±³            ³        ³de ' em outra posicao.      				      ³±±
±±³ Alex Borges³21/05/14³Chamado 296131, Proj A26/13, otimização do fluxo ³±±
±±³            ³        ³de divergencia, alterado para o PE F240TDOK.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³24/10/14³ filtra natureza do RH Chamado:  307844          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³28/10/14³ filtra titulos com dados bancarios preenchidos  ³±±
±±³            ³        ³ Chamado de Numero: 308052                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges ³11/11/14³ Chamado 308953. Tratamento para checar a natureza±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
  Luiz Cesar - 11/01/2008 - Utilizacao da funcao interna do programa FINA240-Geracao de Bordero 
                            para montagem correta do filtro dos titulos que serao considerados                 
                            e na sequencia Mostra 
*/                                                                                            

// Alex Borges - Chamado 296131 - 21/05/2014. Foi alterado o ponto de entrada para F240TDOK.PRW.
/*If MsgYesNo("Verifica se ha Fornecedores com PA/NDF  S/N",OemToAnsi('ATENCAO'))

*--------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 11/01/2011 	- 18/12/12                *
*--------------------------------------------------------------*
   //_cfilBordero := SE2->(FA240CHECF())
   _cfilBordero	:= SE2->('DTOS(E2_VENCREA)>="'+DTOS(dVenIni240)+'".and. ')
   _cfilBordero += SE2->('DTOS(E2_VENCREA)<="'+DTOS(dVenFim240)+'".and. ')
   _cfilBordero += SE2->('!(E2_TIPO$"'+MVPROVIS+"/"+MV_CPNEG+"/"+MVABATIM+ "/PRE"+'").and. ')
   _cfilBordero += SE2->('(!E2_TIPO$"'+MVPAGANT+'".or. E2_NUMBCO=="'+ space(Len(E2_NUMBCO)) + '").AND. ') 
   _cfilBordero += SE2->('E2_IMPCHEQ <> "S" .and. ')
   _cfilBordero += SE2->('E2_FILIAL=="' +xFilial("SE2")+ '".and. ' )   
   _cfilBordero += SE2->('E2_MOEDA='+AllTrim(Str(nMoeda,2))+' .and. ')
   _cfilBordero += SE2->('(E2_SALDO>0.AND.E2_NUMBOR="' + space(Len(E2_NUMBOR)) + '").AND. Left(')  
   _cfilBordero += SE2->('E2_NOMFOR,5)  <> "MAIA"')
*--------------------------------------------------------------*
   
   _aFornec := {}                                                                       
   _cFil := xFilial("SE2")                    

   SE2->(dbsetorder(3))
   SE2->(dbseek(xfilial("SE2")+DTOS(dVenIni240),.T.))

   While !SE2->(eof()) .AND. SE2->E2_FILIAL=_cFil .and. SE2->E2_VENCREA <= dVenFim240

      if SE2->(&(_cfilBordero))
         _cFornece := ALLTRIM(SE2->E2_FORNECE+SE2->E2_LOJA)
         if ascan(_aFornec,_cFornece)=0
            aadd(_aFornec,_cFornece)
         endif                 
      endif   
      SE2->(dbskip())
   end

*--------------------------------------------------*
*Cristiane    28/12/11	- 18/12/12                       *
*--------------------------------------------------*
   if !empty(_aFornec)

      _cQuery :=" SELECT E2_FORNECE,E2_LOJA,E2_NOMFOR,E2_EMISSAO,E2_PREFIXO,E2_NUM,E2_VALOR,E2_TIPO " 
      _cquery +="   FROM " +Retsqlname("SE2") 
      _cquery +="  WHERE E2_FILIAL='"+xFilial("SE2")+"'"
      _cQuery +="    AND E2_TIPO in ('PA','NDF')
      _cQuery +="    AND E2_SALDO>0 " 
      _cQuery +="    AND ( E2_NOMFOR NOT LIKE 'MAIA%' "       
      _cQuery +="    OR (" 
      For i:= 1 to Len(_aFornec)
          if i<> 1
             _cQuery += "  OR "                              
          endif   
          _cQuery += "E2_FORNECE='"+substr(_aFornec[i],1,6) + "' AND " + "E2_LOJA='" + substr(_aFornec[i],7,2)+"'"
      Next
      _cQuery +=")"
      _cQuery +=" ) AND D_E_L_E_T_<>'*' "
      _cQuery := ChangeQuery(_cQuery)    
*--------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 11/01/2011                              *
*--------------------------------------------------------------*      
      MEMOWRITE("F240FIL.SQL",_cQuery)
*--------------------------------------------------------------*      
      If ( Select ( "TRBX" ) <> 0 )
	     dbSelectArea ("TRBX")
	     dbCloseArea ()
      Endif                       
      
      DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TRBX", .F.)                  
   
      If !TRBX->(eof())
         TRBX->(dbgotop())

         _aFornec := {}              
*--------------------------------------------------*
*Cristiane    28/12/11	                                 *
*--------------------------------------------------*

         While !TRBX->(eof())
            aadd(_aFornec,;
            Alltrim(TRBX->E2_FORNECE+" "+TRBX->E2_LOJA+" "+TRBX->E2_NOMFOR+" " + TRBX->E2_PREFIXO+" " +TRBX->E2_NUM+" " +TRANSFORM(TRBX->E2_VALOR,"@E 999999,999.99")+" "+TRBX->E2_TIPO))
            TRBX->(dbskip())
         end                                                              
*--------------------------------------------------*     
         nList:= 1
         DEFINE MSDIALOG _oDlg FROM 0,0 TO 312,508 PIXEL TITLE "Fornecedores com Pagamentos Antecipados"
         oList:= tListBox():New(10,26,{|u|if(Pcount()>0,nList:=u,nList)},_aFornec,200,100,,_oDlg,,,,.T.)
         oButton:=tButton():New(120,160,"OK",_oDlg,{||_oDlg:End()},50,20,,,,.T.) 
         ACTIVATE MSDIALOG _oDlg CENTERED
 
      Endif   
   Endif
endif // FIM CHECAGEM DE PA's'  */ 

If ( Select ( "TRBX" ) <> 0 )
   dbSelectArea ("TRBX")
   dbCloseArea ()
Endif                       

// RICARDO LIMA - 24/10/14
//cFiltro := "E2_DIVERG <> 'S' .AND. !ALLTRIM(E2_NATUREZ) $ '"+ _cNatDes +"' " Alex Borges - 11/11/2014 - Chamado 308953

//Alex Borges - 11/11/2014 - 308953 
//Cria Array com as naturezas
_aNatur := CTBSplit(_cNatDes, ",")

cFil := ""
// Monta uma String com as naturezas que deverao ser desconsideradas para montagem do bordero
For i:= 1 To Len(_aNatur)
	If Empty(cFil)
		cFil += " ALLTRIM(E2_NATUREZ) <> '"+_aNatur[i]+"' "
	Else
		cFil += ".AND. ALLTRIM(E2_NATUREZ) <> '"+_aNatur[i]+"' "
	EndIf
Next i

// Incrementa o filtro.
cFiltro := "E2_DIVERG <> 'S' "+ IIF(Empty(cFil),""," .AND. ("+cFil+") ")

// RICARDO LIMA - 28/10/14
If Alltrim(cModPgto) == "45"
	cFiltro += " .AND. E2_A_BCFOR <> ' ' .AND. E2_A_AGFOR <> ' ' .AND. E2_A_CTFOR <> ' ' "
ENDIF


//Felipe - 30/08/11 - Filtra somente titulos com codigo de barras quando modelo 99

If Alltrim(cModPgto) == "99"
	cFiltro := cFiltro + " .AND. !Empty(E2_CODBAR) "

//EndIf  // Cristiane 29/04/2013
    *--------------------------------------------------*
    *Claudio Rocha   15/04/13 - 21/05/2013                   * 
    *--------------------------------------------------*

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SA2")
If SX2->X2_MODO == "C"
	_lForExc := .F.
EndIf
    _cQuery :="   SELECT E2_FORNECE,e2_LOJA            "
	_cQuery +="   FROM " +Retsqlname("SE2") +" SE2, "+Retsqlname("SA2") +" SA2 "
	_cQuery +="   WHERE E2_FILIAL='"+xFilial("SE2")+"'"
	_cQuery +="     AND E2_SALDO>0                     "
	_cQuery +="     AND E2_NOMFOR NOT LIKE 'MAIA%'    "
	_cQuery +="     AND LENGTH(Trim(A2_CGC)) < '12'    "
	_cQuery +="     AND A2_MSBLQL = '2'                "
	If _lForExc
   	 _cQuery +="     AND A2_FILIAL = E2_FILIAL         "
	EndIf
	_cQuery +="     AND A2_COD = E2_FORNECE            "
	_cQuery +="     AND SA2.D_E_L_E_T_ <> '*'          "
	_cQuery +="     AND SE2.D_E_L_E_T_ <> '*'          "
	_cQuery +="   GROUP BY E2_FORNECE,E2_LOJA   

	If ( Select ( "TRBX" ) <> 0 )
		dbSelectArea ("TRBX")
	    dbCloseArea ()
	Endif                       

	_cQuery  := ChangeQuery(_cQuery)
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBX", .F., .F. )   
    
    //Crisitane - 17/07/13
	If !TRBX->(eof())
		TRBX->(dbgotop())
		cFiltro 	+= " .and. !E2_FORNECE $ '"
		_cFil		:= " "
		_cFil	+= TRBX->E2_FORNECE
		While !TRBX->(eof())
			TRBX->(dbskip())
			IF !EMPTY(TRBX->E2_FORNECE)
				_cFil	+= "/"+TRBX->E2_FORNECE
			ENDIF
		end
		
		//Felipe - 12/03/14 - Deslocado para dentro do If TRBX
		If Len(_cFil)>0
			_cFil		+= "'"
			cFiltro		+= _cFil
		EndIf
		
	EndIf
EndIf	
*--------------------------------------------------*     

Return(cFiltro)

