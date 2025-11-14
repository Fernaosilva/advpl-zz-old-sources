#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³A100DEL   ³AUTOR: ³Luiz Cesar Silva             ³DATA: ³ 17/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de Entrada na Exclusao da Nota de Entrada com a finalidade ³±±
±±³          ³ de verificacao das Etiquetas associadas e efetuar eventual       ³±±
±±³          ³ bloqueio caso existam etiquetas associadas a mesma.              ³±±
±±³          ³ Retorno desta funcao (LOGICO)                                    ³±±
±±³          ³ .T. - Permite Exclusao da NF / .F. - Nao Permite a Exclusao da NF³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padrao para programas em RDMake. 		                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Compras                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    ³24/10/07³Reestruturacao do programa                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³17/03/11³Antes de excluir a nota de retorno do operador      ³±±
±±³               ³        ³logistico, verificar se as etiquetas do proejto PIA ³±±
±±³               ³        ³na tabela PAH estao disponiveis.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³07/05/13³Chamado 264820-Projeto melhorias PIA- Permitir a    ³±±
±±³               ³        ³exclusao da nota se as etiquetas do PIA foram       ³±±
±±³               ³        ³faturadas em emergencia.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto       ³02/10/13³ chamado 280605 - Nao permitir a exclusao de uma    ³±±
±±³               ³        ³ nota em contingencia do PIA se ja houve a geracao  ³±±
±±³               ³        ³ da nota de faturamento do processo                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³09/10/15³Chamado 331760 - Não permitir excluir Conhec. Frete ³±±
±±³               ³        ³ pelo documento de entrada.                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User Function A100DEL()
          
Local _lRet := .t.
Local _cxfilial := xfilial("CB0")
Local _aAreaAnt := GetArea()
Local _aNfsai  := {}
Local _aLocali := {}

If ! IsTelNet()  

   CB0->(DbSetOrder(6))                     	
   If CB0->(DbSeek(_cxFilial+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))	
      // Verificacao se ha etiquetas faturadas
      _cQuery := "SELECT CB0_NFSAI,CB0_LOCALI FROM  "+RetSqlName("CB0")
      _cQuery += " WHERE CB0_FILIAL ='"+_cxfilial+"' " 
      _cQuery += "   AND CB0_NFENT  ='" + SF1->F1_DOC +"'"
      _cQuery += "   AND CB0_SERIEE ='" + SF1->F1_SERIE + "'"
      _cQuery += "   AND CB0_FORNEC ='" + SF1->F1_FORNECE + "'"
      _cQuery += "   AND CB0_LOJAFO ='" + SF1->F1_LOJA + "'"
      _cQuery += "   AND (CB0_NFSAI<> ' ' OR CB0_LOCALI<> ' ')"
      _cQuery += "   AND D_E_L_E_T_<>'*' "

      _cQuery  := ChangeQuery(_cQuery)

      If ( Select ( "TRB1" ) <> 0 )
	    dbSelectArea ("TRB1")
        dbCloseArea ()
      Endif
      DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TRB1", .F.)                  
      dbSelectArea ("TRB1")
      dbgotop()       
                                                             
      While !eof()
         if TRB1->CB0_NFSAI<>' '
              aadd(_aNFSAI,TRB1->CB0_NFSAI)
         endif   
         
         if TRB1->CB0_LOCALI<>' '
              aadd(_aLOCALI,TRB1->CB0_LOCALI)
         endif            
         TRB1->(dbskip())
      End
         
      dbSelectArea ("TRB1")
      dbCloseArea ()
      
      if  !Empty(_aNFSAI)   
          // Para qualquer etiqueta ja faturada nao permite exclusao da Nota de Entrada         
   	      Alert("Nao sera possivel excluir a nota, as etiquetas ja foram faturadas")  
          _lret:= .f.
      elseif !Empty(_aLocali)
          // Para Etiquetas ja distribuidas devera ser feita liberacao do enderecamento
          Alert("Para exclusao da nota as etiquetas deverao ser transferidas p/ HFI, e posteriormente efetuar HFI devolucao")  	      
          _lret:= .f.
	  Endif
	  
   Endif	  
EndIf	  


*--------------------------------------------------------------------*
*Alberto - 17/03/11 - Verificar se etiquetas na tabela PAH estao disponiveis *
*--------------------------------------------------------------------*
If SF1->F1_TIPO ='B'
  _cOperLog := GetAdvFVal("SA1","A1_A_OPER",XFILIAL("SA1")+SF1->F1_FORNECE+SF1->F1_LOJA,1,"")
  _cEtiq:= " "                           
  _cNota:= " "
  If !empty(_cOperLog)
	  Dbselectarea("PAH")
	  Dbsetorder(4)
	  Dbseek(xfilial("PAH")+SF1->F1_DOC+SF1->F1_SERIE)
	  If found()
	  	 While !eof() .and. PAH->PAH_FILIAL+PAH_A_NFRT+PAH_A_SRRT  == XFILIAL("PAH")+SF1->F1_DOC+SF1->F1_SERIE
             //Alberto - 07/05/13-Chamado 264820-Permitir a exclusao se a etiqueta foi faturada em emergencia
             //Alberto - 02/10/13-Chamado 280605-Nao permitir a exclusao das notas recebidas em contingencia e que ha ocorreu o faturamento
		     If (PAH->PAH_A_ST == 'F' .AND. PAH->PAH_A_CONT <>'EME' ) .or.  PAH->PAH_A_ST == 'G'
		        _cEtiq += ALLTRIM(PAH->PAH_A_ETIQ)+","
		        If !PAH->PAH_A_NFFT $ _cNota
		           _cNota += PAH->PAH_A_NFFT+","
		        Endif
		     Endif  
		     Dbskip()
	  	 Enddo
         If !empty(_cEtiq)
	          // Para qualquer etiqueta ja faturada nao permite exclusao da Nota de Entrada         
   		      Alert("Nao sera possivel excluir a nota, pois a(s) etiqueta(s) "+_cEtiq+" ja foram faturadas pelo projeto PIA, atraves da nota "+_cNota)  
            _lret:= .f.
         Endif
	  Endif
  Endif


Endif

//Alex Borges - 09/10/15 - Chamado 331760
If Alltrim(FUNNAME()) $ 'MATA103'
	If Alltrim(SF1->F1_TIPO) == "C" .And. Alltrim(SF1->F1_ORIGLAN) == "F" 
		dbSelectArea("SF8")
		dbSetOrder(3)
		If dbSeek(xFilial("SF8")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
			Help(" ",1,"A100NDELFR")
			_lret := .F.
			Return(_lret)
		EndIf
	EndIf
EndIf

RestArea(_aAreaAnt)

Return(_lret)
