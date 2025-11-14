#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSR760  º Autor ³ Angelo Sperandio   º Data ³  10/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Emite relatorio de mapa de pagamento                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSR760()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   cDesc1       := "Este programa tem como objetivo listar a relacao de"
Local   cDesc2       := "pagamentos da rede de atendimento, conforme parametros"
Local   cDesc3       := "informados."
Local   cPict        := ""
Local   imprime      := .T.
Local   aOrd         := {"Emissao","Lote+Emissao"}
Private cTitulo      := "Mapa de Pagamento"
Private cCabec1      := "Emissao    Vencto     Pfx  Numero    Fornec.   Nome Fornecedor                  Codigo / Descricao                                Valor           Irrf          Inss        Pis       Cofins      Csll       Liquido"
Private cCabec2      := ""
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 220
Private cTamanho     := "G"
Private cNomeprog    := "PLSR760" // Coloque aqui o nome do programa para impressao no cabecalho
Private nCaracter    := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private nLimite	     := 220
Private wnrel        := "PLSR760" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cPerg        := "PLR760"
Private cAlias       := "SE2"
Private nLi          := 70
Private nLinPag      := 58   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta perguntas e consultas padrao                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AtuSXB()
CriaSX1() 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cAlias,cNomeProg,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,cTamanho,,.T.)
If  nLastKey == 27
	Return
EndIf
SetDefault(aReturn,cAlias)
If  nLastKey == 27
    Return
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza perguntas                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)            
cLotDe  	:= mv_par01
cLotAte     := mv_par02
cEmissDe	:= DTOS(mv_par03)
cEmissAte   := DTOS(mv_par04)
cRDAde   	:= mv_par05
cRDAate  	:= mv_par06
cPrefixDe 	:= mv_par07
cPrefixAte	:= mv_par08
cTitDe  	:= mv_par09
cTitAte 	:= mv_par10
cForDe  	:= mv_par11                                
cForAte 	:= mv_par12                         
cClaPre     := mv_par13
nTipRel     := 2 //mv_par14
nTotais     := 1 //mv_par15
nCaracter   := If(aReturn[4]==1,15,18)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunReport(cCabec1,cCabec2,cTitulo) },cTitulo)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  14/04/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(cCabec1,cCabec2,cTitulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOrdem    := aReturn[8] 
Local cCod  	:= ""
Local cDesc 	:= "" 
Local nTotDia  	:= 0
Local nTotLot  	:= 0
Local nTotGer 	:= 0
Local dEmissao 	:= CTOD("")
Local nVlDia	:= 0
Local nTotSE2   := 0
Local aTotGer   := {}
Local nPos
Local i
Local cLotAnt
Local dDatAnt
Local cPfxAnt
Local cNumAnt
Local nValor
Local nIrrf
Local nInss
Local nPis
Local nCofins
Local nCsl  
Local nDiaVlr   := 0
Local nDiaIrf   := 0
Local nDiaIns   := 0
Local nDiaPis   := 0
Local nDiaCof   := 0
Local nDiaCsl   := 0
Local nLotVlr   := 0
Local nLotIrf   := 0
Local nLotIns   := 0
Local nLotPis   := 0
Local nLotCof   := 0
Local nLotCsl   := 0
Local nTotVlr   := 0
Local nTotIrf   := 0
Local nTotIns   := 0
Local nTotPis   := 0
Local nTotCof   := 0
Local nTotCsl   := 0
Local aTitulos  := {}
Local lTemTit
Local lTemDia
Local LtemLot         
Local aStruSE2 := SE2->(DbStruct())   
Local nCntFor
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta query                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT E2_PREFIXO, E2_NUM,  E2_PARCELA, E2_TIPO,    E2_EMISSAO, E2_VENCREA, E2_PLLOTE, E2_CODRDA, E2_NATUREZ, "
cQuery += "        E2_FORNECE,E2_LOJA, E2_VALOR,   E2_IRRF, E2_INSS,    E2_VRETPIS, E2_VRETCOF, E2_VRETCSL, R_E_C_N_O_ AS E2_RECNO"
cQuery += " FROM " + RetSqlName("SE2") 
cQuery += " WHERE E2_FILIAL  =  '" + xFilial("SE2") + "' "
cQuery += "   AND E2_PREFIXO >= '" + cPrefixDe + "' AND E2_PREFIXO <= '" + cPrefixAte + "' "
cQuery += "   AND E2_NUM     >= '" + cTitDe    + "' AND E2_NUM     <= '" + cTitAte    + "' "
cQuery += "   AND E2_EMISSAO >= '" + cEmissDe  + "' AND E2_EMISSAO <= '" + cEmissAte  + "' "
cQuery += "   AND E2_FORNECE >= '" + cForDe    + "' AND E2_FORNECE <= '" + cForAte    + "' "
cQuery += "   AND E2_CODRDA  >= '" + cRDAde    + "' AND E2_CODRDA  <= '" + cRDAate    + "' "
cQuery += "   AND SUBSTRING(E2_ORIGEM,1,4) = 'PLSM' "
If  ! Empty(aReturn[7])
	cQuery += " AND (" + PLSParSQL(aReturn[7]) + ") "
EndIf
cQuery += "   AND D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY E2_PREFIXO, E2_NUM, E2_PARCELA "

cQuery:=ChangeQuery(cQuery) 
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.F.,.T.)    
For nCntFor := 1 To Len(aStruSE2)
	If ( aStruSE2[nCntFor,2]<>"C" )
			TcSetField("TRB",aStruSE2[nCntFor,1],aStruSE2[nCntFor,2],aStruSE2[nCntFor,3],aStruSE2[nCntFor,4])
	EndIf
Next nCntFor   

TRB->(DbGoTop())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona indices                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BMS->(DbSetOrder(1))
SA2->(DbSetOrder(1))
BLR->(DbSetOrder(1))
BI3->(DbSetOrder(1))
BBB->(DbSetOrder(1))   
BAU->(DbSetOrder(1))   
BLR->(DbSetOrder(1))   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Incializa VARIAVEIS                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTotDia := 0
nTotLot := 0
nPosLot := 1
nPosPfx := 2
nPosNum := 3
nPosTip := 4
nPosEmi := 5
nPosVlr := 6
nPosIrf := 7
nPosIns := 8
nPosPis := 9
nPosCof := 10
nPosCsl := 11
nPosRda := 12
nPosRec := 13
nPosVen := 14  
nPosFor	:= 15
nPosLoj := 16
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa o arquivo de trabalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! TRB->(EOF())
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿       
   //³ VerIfica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  lAbortPrint
       @nLi,00 PSAY "*** CANCELADO PELO OPERADOR ***"
       Exit
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Inicializa variaveis                                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cPfxAnt := TRB->E2_PREFIXO
   cNumAnt := TRB->E2_NUM    
   nVlrIrf := 0
   nVlrInss := 0
   nVlrpis  := 0
   nVlrCof  := 0
   nVlrCsl  := 0
         
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Processa o titulo (Prefixo+Num)                                          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   While ! TRB->(EOF()) .and. TRB->E2_PREFIXO == cPfxAnt ;
                         .and. TRB->E2_NUM     == cNumAnt
  	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³ Seleciona lote                                                      ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If (Subs(TRB->E2_PLLOTE,7,4) < cLotDe .or. Subs(TRB->E2_PLLOTE,7,4) > cLotAte) //.and. empty(TRB->E2_PARCELA)
          TRB->(dbSkip())
          Loop
      EndIf       
  	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³ Salta titulos referentes a abatimentos                              ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If  TRB->E2_TIPO $ MVABATIM .or. ;
          TRB->E2_TIPO $ "TXA,TX ,INS,ISS" .or. ;
          TRB->E2_TIPO == MVINSS .or. ;
          TRB->E2_TIPO == MVTAXA     
          TRB->(dbSkip())
          Loop
      EndIf       
      
     

	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³ Acessa BAU-Cadastro de RDA                                          ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If  Trb->E2_CODRDA <> BAU->BAU_CODIGO
          BAU->(msSeek(xFilial("BAU")+Trb->E2_CODRDA))
      EndIf
      If  ! empty(cClaPre) .and. ! BAU->BAU_TIPPRE $ cClaPre
          TRB->(dbSkip())
          Loop
      EndIf
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Salva titulo no array aTitulos                                           ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
      
      nTotDia := 0
nTotLot := 0
nPosLot := 1
nPosPfx := 2
nPosNum := 3
nPosTip := 4
nPosEmi := 5
nPosVlr := 6
nPosIrf := 7
nPosIns := 8
nPosPis := 9
nPosCof := 10
nPosCsl := 11
nPosRda := 12
nPosRec := 13
nPosVen := 14  
nPosFor := 15
nPosLoj := 16   
nPosPar := 17

      nPos := aScan(aTitulos,{|x| x[nPosPfx]+x[nPosNum]+x[nPosFor]+x[nPosLoj]  == TRB->(E2_PREFIXO+E2_NUM+E2_FORNECE+E2_LOJA)}) 
      If  nPos == 0
          If  empty(TRB->E2_PARCELA)
              aadd(aTitulos,{space(10),TRB->E2_PREFIXO,TRB->E2_NUM,"",ctod(""),0,0,0,0,0,0,"","",ctod(""),TRB->E2_FORNECE,TRB->E2_LOJA,TRB->E2_PARCELA})
              nPos := len(aTitulos)
          Else
              TRB->(dbSkip()) // se nao estava no array e temn parcela, eh porque refere-se a impostos de um titulo nao selecionado
              Loop
          EndIf
      EndIf
  	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³ Salva valores                                                       ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      nValor := Trb->E2_VALOR
      If  empty(Trb->E2_PARCELA) // indica que eh o titulo principal
          If  Trb->E2_TIPO == "NDF"
              nValor := nValor * -1
          EndIf
          If  nOrdem == 2
              aTitulos[nPos,nPosLot] := Trb->E2_PLLOTE
          EndIf
          aTitulos[nPos,nPosTip] := Trb->E2_TIPO
          aTitulos[nPos,nPosEmi] := Trb->E2_EMISSAO
          aTitulos[nPos,nPosVlr] := nValor  
          If Trb->E2_TIPO != "NDF"
	          aTitulos[nPos,nPosIrf] := Trb->E2_IRRF
	          aTitulos[nPos,nPosIns] := Trb->E2_INSS
	          aTitulos[nPos,nPosPis] := Trb->E2_VRETPIS
	          aTitulos[nPos,nPosCof] := Trb->E2_VRETCOF
	          aTitulos[nPos,nPosCsl] := Trb->E2_VRETCSL
          Endif
          aTitulos[nPos,nPosRda] := Trb->E2_CODRDA
          aTitulos[nPos,nPosRec] := Trb->E2_RECNO
          aTitulos[nPos,nPosVen] := Trb->E2_VENCREA
      Else
          If  Alltrim(Trb->E2_PARCELA) $ StrZero(1, TamSX3("E2_PARCELA")[1])
              aTitulos[nPos,nPosIns] := nValor
          Else
              aTitulos[nPos,nPosIrf] := nValor
          EndIf
      EndIf
 	  
 	  If BAU->BAU_TIPPE =='F'.and. BAU->BAU_CALIMP =='3'    // Pessoa física com pagamento em folha
	
		cQry := " SELECT E2_TIPO, E2_NATUREZ, E2_VALOR, R_E_C_N_O_ AS E2_RECNO "
		cQry += " FROM " + RetSqlName("SE2") 
		cQry += " WHERE E2_FILIAL  =  '" + xFilial("SE2") + "' "
		cQry += "   AND E2_TITPAI = '" +TRB->E2_PREFIXO+TRB->E2_NUM+TRB->E2_PARCELA+TRB->E2_TIPO+TRB->E2_FORNECE+TRB->E2_LOJA+ "' "
		cQry += "   AND SUBSTRING(E2_ORIGEM,1,4) = 'PLSM' "
		cQry += "   AND D_E_L_E_T_ = ' ' "
	    
		cQry:=ChangeQuery(cQry) 
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TRBIMP",.F.,.T.)    
		
		For nCntFor := 1 To Len(aStruSE2)
		If ( aStruSE2[nCntFor,2]<>"C" )
			TcSetField("TRBIMP",aStruSE2[nCntFor,1],aStruSE2[nCntFor,2],aStruSE2[nCntFor,3],aStruSE2[nCntFor,4])
		EndIf
		Next nCntFor
		
		TRBIMP->(DbGoTop())                    
		While TRBIMP->(!EOF())
		 
          If Alltrim(TRBIMP->E2_NATUREZ) == &(GetNewPar('MV_IRF','"IRF"'))
         	 nVlrIrf  := TRBIMP->E2_VALOR
          Elseif Alltrim(TRBIMP->E2_NATUREZ) == GetNewPar('MV_PISNAT','PIS')
             nVlrpis := TRBIMP->E2_VALOR
          ElseIf Alltrim(TRBIMP->E2_NATUREZ) == GetNewPar('MV_COFINS','COFINS')
          	nVlrCof  := TRBIMP->E2_VALOR   
          ElseIf Alltrim(TRBIMP->E2_NATUREZ) == GetNewPar('MV_CSLL','CSLL')
          	nVlrCsl  :=   TRBIMP->E2_VALOR     
          ElseIf Alltrim(TRBIMP->E2_TIPO) =='INS'	
    	     nVlrInss := TRBIMP->E2_VALOR
	      Endif
	      
		
		TRBIMP->(Dbskip())
	    Enddo
	    TRBIMP->(DbCloseArea())
	 Endif
 	  
 	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³ Acessa proximo registro                                             ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  TRB->(dbSkip())
   EndDo 
   //Grava impostos pessoa física
	If nVlrIrf + nVlrInss+ nVlrPis+nVlrCof+nVlrCsl > 0
		nPos := aScan(aTitulos,{|x| x[nPosPfx]+x[nPosNum] == cPfxAnt+cNumAnt}) 
		If nPos > 0
			aTitulos[nPos,nPosIrf] := nVlrIrf
	 		aTitulos[nPos,nPosIns] := nVlrInss
	        aTitulos[nPos,nPosPis] := nVlrPis
	        aTitulos[nPos,nPosCof] := nVlrCof
	        aTitulos[nPos,nPosCsl] := nVlrCsl
		Endif                                           
   	Endif                                         
EndDo                                         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo de trabalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Incializa VARIAVEIS                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  len(aTitulos) > 0
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Ordena array aTitulos                                               ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If  nOrdem == 1
		aTitulos := aSort(aTitulos,,, { |x, y| dtos(x[nPosEmi])+x[nPosPfx]+x[nPosNum] < dtos(y[nPosEmi])+y[nPosPfx]+y[nPosNum]})
    Else  
		aTitulos := aSort(aTitulos,,, { |x, y| x[nPosLot]+dtos(x[nPosEmi])+x[nPosPfx]+x[nPosNum] < y[nPosLot]+dtos(y[nPosEmi])+y[nPosPfx]+y[nPosNum]})
    EndIf
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Inicializa variaveis                                                ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    cLotAnt := aTitulos[1,nPosLot]
    dDatAnt := aTitulos[1,nPosEmi]
    cPfxAnt := aTitulos[1,nPosPfx]
    cNumAnt := aTitulos[1,nPosNum]
    lTemTit := .F.
    lTemDia := .F.
    lTemLot := .F.
    If  nTotais == 1 .and. nOrdem == 2 // lote
        cLinha := "Lote: " + aTitulos[1,nPosLot] + " - " + Posicione("BAF",1,xFilial("BAF")+PlsIntPad()+aTitulos[1,nPosLot],"BAF_HISTIT")
        R760Linha(cLinha,1,0)                   
    EndIf
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Processa array aTitulos                                             ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    For nPos := 1 to len(aTitulos)
    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿       
    	//³ Posiciona no SE2-Contas a Pagar                                     ³
    	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        SE2->(dbGoTo(aTitulos[nPos,nPosRec]))
    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	//³ VerIfica se houve quebra de data                                    ³
    	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If  nTotais == 1
            If     nOrdem == 1 // emissao
        	       If  dDatAnt <> aTitulos[nPos,nPosEmi] .and. lTemDia
                       nLiq   := nDiaVlr - nDiaIrf - nDiaIns - nDiaPis - nDiaCof - nDiaCsl
                       cLinha := padr(dtoc(dDatAnt) + space(80),80) + ;
                                  "Total nesta data" + space(25) + ;
                                  transform(nDiaVlr,"@E 999,999,999,999.99") + space(01) + ;
                                  transform(nDiaIrf,"@E 999,999,999,999.99") + space(01) + ;  
                                  transform(nDiaIns,"@E 999,999.99") + space(01) + ;
                                  transform(nDiaPis,"@E 999,999.99") + space(01) + ;
                                  transform(nDiaCof,"@E 999,999.99") + space(01) + ;
                                  transform(nDiaCsl,"@E 999,999.99") + space(02) + ;
                                  transform(nLiq   ,"@E 999,999,999,999.99")
                       R760Linha(cLinha,2,0)                   
                       nDiaVlr := 0
                       nDiaIrf := 0
                       nDiaIns := 0
                       nDiaPis := 0
                       nDiaCof := 0
                       nDiaCsl := 0
                       lTemDia := .F.
    	           Else
    	               nLi++
    	           EndIf
            ElseIf nOrdem == 2 // lote+emissao
        	       If  cLotAnt+dtos(dDatAnt) <> aTitulos[nPos,nPosLot]+dtos(aTitulos[nPos,nPosEmi]) .and. lTemDia
                       nLiq   := nDiaVlr - nDiaIrf - nDiaIns - nDiaPis - nDiaCof - nDiaCsl
                       cLinha := padr(dtoc(dDatAnt) + space(80),80) + ;
                                  "Total nesta data" + space(25) + ;
                                  transform(nDiaVlr,"@E 999,999,999,999.99") + space(01) + ;                                
                                  transform(nDiaIrf,"@E 999,999,999,999.99") + space(01) + ;  
                                  transform(nDiaIns,"@E 999,999.99") + space(01) + ;
                                  transform(nDiaPis,"@E 999,999.99") + space(01) + ;
                                  transform(nDiaCof,"@E 999,999.99") + space(01) + ;
                                  transform(nDiaCsl,"@E 999,999.99") + space(02) + ;
                                  transform(nLiq   ,"@E 999,999,999,999.99")
                       R760Linha(cLinha,2,0)                   
                       nDiaVlr := 0
                       nDiaIrf := 0
                       nDiaIns := 0
                       nDiaPis := 0
                       nDiaCof := 0
                       nDiaCsl := 0
                       lTemDia := .F.
    	           Else
    	               nLi++
    	           EndIf
        	       If  cLotAnt <> aTitulos[nPos,nPosLot] .and. lTemLot
                       nLiq   := nLotVlr - nLotIrf - nLotIns - nLotPis - nLotCof - nLotCsl
                       cLinha := space(8) + space(72) + ;
                                  "Total neste lote" + space(25) + ;
                                  transform(nLotVlr,"@E 999,999,999,999.99") + space(01) + ;
                                  transform(nLotIrf,"@E 999,999,999,999.99") + space(01) + ; 
                                  transform(nLotIns,"@E 999,999.99") + space(01) + ;
                                  transform(nLotPis,"@E 999,999.99") + space(01) + ;
                                  transform(nLotCof,"@E 999,999.99") + space(01) + ;
                                  transform(nLotCsl,"@E 999,999.99") + space(02) + ;
                                  transform(nLiq   ,"@E 999,999,999,999.99")
                       R760Linha(cLinha,2,0)                   
    		           cLinha := Replicate("-",nLimite)
                       R760Linha(cLinha,1,0)
                       cLinha := "Lote: " + aTitulos[nPos,nPosLot] + " - " + Posicione("BAF",1,xFilial("BAF")+PlsIntPad()+aTitulos[nPosLot,nPosLot],"BAF_HISTIT")
                       R760Linha(cLinha,1,0)                   
                       nLotVlr := 0
                       nLotIrf := 0
                       nLotIns := 0
                       nLotPis := 0
                       nLotCof := 0
                       nLotCsl := 0
                       lTemLot := .F.
    	           Else
    	               nLi++
    	           EndIf
    	    EndIf
    	EndIf                           
    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿       
    	//³ Posiciona no SA2-Fornecedores                                       ³
    	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If  SA2->(A2_FILIAL+A2_COD+A2_LOJA) <> xFilial("SA2")+SE2->(E2_FORNECE+E2_LOJA)
    	    SA2->(msSeek(xFilial("SA2")+SE2->(E2_FORNECE+E2_LOJA)))
    	EndIf
    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿       
    	//³ Lista SE2-Contas a Pagar                                            ³
    	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	    cLinTit := dtoc(aTitulos[nPos,nPosEmi]) + space(1) + ;
   	               dtoc(aTitulos[nPos,nPosVen]) + space(1) + ;
   	               aTitulos[nPos,nPosPfx] + space(01) + ;
   	               aTitulos[nPos,nPosNum] + space(01) + ;
   	               SE2->E2_FORNECE+"-"+SE2->E2_LOJA + space(01) + ;
   	               substr(SA2->A2_NOME,1,40) + space(01)
   	    cLinTit := padr(cLinTit,80)
    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	//³ Processa BMS-Composicao do Pagamento                                ³
    	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	BMS->(msSeek(xFilial("BMS")+SE2->(E2_PLOPELT+E2_CODRDA+E2_PLOPELT+E2_PLLOTE)))
        cCodAnt := ""
        nTotBMS := 0
        nTotLin := 0
        lTemTit := .F.
        cOpeAnt := BMS->BMS_OPERDA
        cLanAnt := BMS->BMS_CODLAN
        cSerAnt := BMS->BMS_CODSER
    	While ! BMS->(eof()) .and. BMS->(BMS_FILIAL+BMS_OPERDA+BMS_CODRDA+BMS_OPELOT+BMS_ANOLOT+BMS_MESLOT+BMS_NUMLOT) == ;
                                    xFilial("BMS")+SE2->(E2_PLOPELT+E2_CODRDA+E2_PLOPELT+E2_PLLOTE)
       	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	   //³ Lista BMS                                                           ³
    	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           If  cCodAnt <> BMS->BMS_CODLAN
    	       BLR->(msSeek(xFilial("BLR")+BMS->BMS_OPERDA+BMS->BMS_CODLAN))
               cLinCod := BMS->BMS_CODLAN + space(01) //+ ;
    	   EndIf
           If  BLR->BLR_DEBCRE == "3"
    	       BMS->(DbSkip())
               Loop
           EndIf               
    	   If  nTipRel == 1 // analitico - lista cada produto
        	   If  ! Empty(BMS->BMS_CODPLA)
        	       BI3->(msSeek(xFilial("BI3")+BMS->BMS_OPERDA+BMS->BMS_CODPLA))//POSICIONA PRODUTO SAUDE
    	    	   cLinDeb := BMS->BMS_CODPLA + space(01) + ;
    		                  substr(BI3->BI3_DESCRI+space(40),1,31) + space(01)
      		       cCod    := BMS->BMS_CODPLA		
	    	       cDesc   := substr(BI3->BI3_DESCRI+space(11),1,31)
    	       Else
    		       BBB->(msSeek(xFilial("BBB")+BMS->BMS_CODSER))//POSICIONA SERVICOS		
    		       clinDeb := BMS->BMS_CODSER + " " + space(01) + ;
    	                      substr(BBB->BBB_DESCRI+space(11),1,31) + space(01)
    		       cCod    := BMS->BMS_CODSER + " "
	               cDesc   := substr(BBB->BBB_DESCRI+space(11),1,31)
    	       EndIf
    	   Else
    	       If  BMS->BMS_CODLAN+BMS->BMS_CODSER <> cLanAnt+cSerAnt
   		           cCod    := cSerAnt + " "
                   If  cLanAnt == "101"
        	           BLR->(msSeek(xFilial("BLR")+cOpeAnt+cLanAnt))
	                   cDesc   := substr(BLR->BLR_DESCRI+space(11),1,31)
                   Else
    		           BBB->(msSeek(xFilial("BBB")+cSerAnt))//POSICIONA SERVICOS		
	                   cDesc   := substr(BBB->BBB_DESCRI+space(11),1,31)
    		       EndIf
       	           cLinha := cLinTit + ;
       	                     cLanAnt + space(01) + ;
   		                     cSerAnt + " " + space(01) + ;
   	                         cDesc   + space(01) + ;
   		                     transform(nTotLin,"@E 999,999,999,999.99")
                   R760Linha(cLinha,1,0)
                   nTotLin := 0
                   cLinTit := space(80)
    	       Else
   		           cCod    := BMS->BMS_CODSER
                   If  BMS->BMS_CODLAN == "101"
        	           BLR->(msSeek(xFilial("BLR")+BMS->BMS_OPERDA+BMS->BMS_CODLAN))
	                   cDesc   := substr(BLR->BLR_DESCRI+space(11),1,31)
                   Else
    		           BBB->(msSeek(xFilial("BBB")+cCod))//POSICIONA SERVICOS		
	                   cDesc   := substr(BBB->BBB_DESCRI+space(11),1,31)
    		       EndIf
    	       EndIf
    	   EndIf
           If  nTotais == 1
    	       If  nTipRel == 1
        	       cLinha := cLinTit + ;
        	                 cLinCod + ;
    	                     cLinDeb + ;
    		                 transform(BMS->BMS_VLRPAG,"@E 999,999,999,999.99")
                   R760Linha(cLinha,1,0)
                   cLinTit := space(80)
               EndIf
           EndIf
       	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	   //³ Posiciona BLR                                                       ³
    	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           If  BLR->BLR_PROPRI+BLR->BLR_CODLAN <> BMS->BMS_CODLAN
    	       BLR->(msSeek(xFilial("BLR")+BMS->BMS_OPERDA+BMS->BMS_CODLAN))
    	   EndIf
       	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	   //³ Acumula para o resumo total                                         ³
    	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           If  empty(BMS->BMS_CODSER)
               i := aScan(aTotGer,{ |x| x[1] == BMS->BMS_CODLAN})
           Else
               i := aScan(aTotGer,{ |x| x[1] == BMS->BMS_CODLAN .and. x[3] == BMS->BMS_CODSER+" "})
           EndIf
           If  i == 0
    	       BLR->(msSeek(xFilial("BLR")+BMS->BMS_OPERDA+BMS->BMS_CODLAN))
               If  empty(BMS->BMS_CODSER)
                   aadd(aTotGer,{BMS->BMS_CODLAN,"",space(4)           ,substr(BLR->BLR_DESCRI,1,31)          ,BMS->BMS_VLRPAG})
               Else
    		       BBB->(msSeek(xFilial("BBB")+BMS->BMS_CODSER))//POSICIONA SERVICOS		
                   aadd(aTotGer,{BMS->BMS_CODLAN,"",BMS->BMS_CODSER+" ",substr(BBB->BBB_DESCRI+space(11),1,31),BMS->BMS_VLRPAG})
               EndIf
           Else
               aTotGer[i,5] += BMS->BMS_VLRPAG
           EndIf
           If      BLR->BLR_DEBCRE == "1" // debito
                   nTotBMS -= BMS->BMS_VLRPAG                            
           ElseIf  BLR->BLR_DEBCRE == "2" // credito
                   nTotBMS += BMS->BMS_VLRPAG                            
           EndIf
           nTotLin += BMS->BMS_VLRPAG                            
           cCodAnt := BMS->BMS_CODLAN
           cOpeAnt := BMS->BMS_OPERDA
           cLanAnt := BMS->BMS_CODLAN
           cSerAnt := BMS->BMS_CODSER
           lTemTit := .T.
           lTemDia := .T.
           lTemLot := .T.
       	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
     	   //³ Acessa proximo registro                                             ³
    	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	   BMS->(DbSkip())
    	EndDo	
    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	//³ Lista ultimo total                                                  ³
    	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If  nTipRel == 2 // sintetico - lista apenas totais com cod de pagamento
            cCod    := cSerAnt + " "
    		BBB->(msSeek(xFilial("BBB")+cSerAnt))//POSICIONA SERVICOS		
            If  cLanAnt == "101"
        	    BLR->(msSeek(xFilial("BLR")+cOpeAnt+cLanAnt))
	            cDesc   := substr(BLR->BLR_DESCRI+space(11),1,30)
            Else
                clinDeb := cSerAnt + " " + space(01) + ;
        	               substr(BBB->BBB_DESCRI+space(31),1,31) + space(01)
    		    cCod    := cSerAnt + " "
	            cDesc   := substr(BBB->BBB_DESCRI+space(11),1,30)
    		EndIf
            cLinha := cLinTit + ;
       	              cLanAnt + space(01) + ;
   		              cSerAnt + " " + space(01) + ;
   	                  cDesc   + space(02) + ;
   		              transform(nTotLin,"@E 999,999,999,999.99")
            R760Linha(cLinha,1,0)
            cLinTit := space(80)
    	EndIf
    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	//³ VerIfica se total do BMS = E2_VALOR                                 ³
    	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If  nTotais == 1 .and. lTemTit
            nLiq   := nTotBMS - aTitulos[nPos,nPosIrf] - aTitulos[nPos,nPosIns] - aTitulos[nPos,nPosPis] - aTitulos[nPos,nPosCof] - aTitulos[nPos,nPosCsl]
            cLinha := space(80) + "Total" + space(36) + ;
                      transform(nTotBMS               ,"@E 999,999,999,999.99") + space(01) + ;   
                      transform(aTitulos[nPos,nPosIrf],"@E 999,999,999,999.99") + space(01) + ; 
                      transform(aTitulos[nPos,nPosIns],"@E 999,999.99") + space(01) + ;
                      transform(aTitulos[nPos,nPosPis],"@E 999,999.99") + space(01) + ;
                      transform(aTitulos[nPos,nPosCof],"@E 999,999.99") + space(01) + ;
                      transform(aTitulos[nPos,nPosCsl],"@E 999,999.99") + space(02) + ;
                      transform(nLiq                  ,"@E 999,999,999,999.99")
            R760Linha(cLinha,1,0)
        EndIf
    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿       
    	//³ Acumula no total do dia                                             ³
    	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        nDiaVlr += nTotBMS
        nDiaIrf += aTitulos[nPos,nPosIrf]
        nDiaIns += aTitulos[nPos,nPosIns]
        nDiaPis += aTitulos[nPos,nPosPis]
        nDiaCof += aTitulos[nPos,nPosCof]
        nDiaCsl += aTitulos[nPos,nPosCsl]
        dDatAnt := aTitulos[nPos,nPosEmi]
        nLotVlr += nTotBMS
        nLotIrf += aTitulos[nPos,nPosIrf]
        nLotIns += aTitulos[nPos,nPosIns]
        nLotPis += aTitulos[nPos,nPosPis]
        nLotCof += aTitulos[nPos,nPosCof]
        nLotCsl += aTitulos[nPos,nPosCsl]
        nTotVlr += nTotBMS
        nTotIrf += aTitulos[nPos,nPosIrf]
        nTotIns += aTitulos[nPos,nPosIns]
        nTotPis += aTitulos[nPos,nPosPis]
        nTotCof += aTitulos[nPos,nPosCof]
        nTotCsl += aTitulos[nPos,nPosCsl]
        dDatAnt := aTitulos[nPos,nPosEmi]
    Next
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Lista total do dia                                                  ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If  nTotais == 1 .and. lTemDia
        nLiq   := nDiaVlr - nDiaIrf - nDiaIns - nDiaPis - nDiaCof - nDiaCsl
        cLinha := padr(dtoc(dDatAnt) + space(80),80) + ;
                   "Total nesta data" + space(25) + ;
                   transform(nDiaVlr,"@E 999,999,999,999.99") + space(01) + ;                 
                   transform(nTotIrf,"@E 999,999,999,999.99") + space(01) + ;  
                   transform(nDiaIns,"@E 999,999.99") + space(01) + ;
                   transform(nDiaPis,"@E 999,999.99") + space(01) + ;
                   transform(nDiaCof,"@E 999,999.99") + space(01) + ;
                   transform(nDiaCsl,"@E 999,999.99") + space(02) + ;
                   transform(nLiq   ,"@E 999,999,999,999.99")
        R760Linha(cLinha,2,0)                   
    EndIf    
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Lista total do lote                                                 ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If  nTotais == 1 .and. nOrdem == 2 .and. lTemLot
        nLiq   := nLotVlr - nLotIrf - nLotIns - nLotPis - nLotCof - nLotCsl
        cLinha := space(80) + ;
                   "Total neste lote" + space(25) + ;
                   transform(nLotVlr,"@E 999,999,999,999.99") + space(01) + ;                 
                   transform(nTotIrf,"@E 999,999,999,999.99") + space(01) + ;  
                   transform(nLotIns,"@E 999,999.99") + space(01) + ;
                   transform(nLotPis,"@E 999,999.99") + space(01) + ;
                   transform(nLotCof,"@E 999,999.99") + space(01) + ;
                   transform(nLotCsl,"@E 999,999.99") + space(02) + ;
                   transform(nLiq   ,"@E 999,999,999,999.99")
        R760Linha(cLinha,2,0)                   
        cLinha := Replicate("-",nLimite)
        R760Linha(cLinha,1,0)
    EndIf    
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Lista total geral                                                   ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    nLiq   := nTotVlr - nTotIrf - nTotIns - nTotPis - nTotCof - nTotCsl
    cLinha := space(80) + ;
               "Total geral     " + space(25) + ;
               transform(nTotVlr,"@E 999,999,999,999.99") + space(01) + ;          
               transform(nTotIrf,"@E 999,999,999,999.99") + space(01) + ;    
               transform(nTotIns,"@E 999,999.99") + space(01) + ;
               transform(nTotPis,"@E 999,999.99") + space(01) + ;
               transform(nTotCof,"@E 999,999.99") + space(01) + ;
               transform(nTotCsl,"@E 999,999.99") + space(02) + ;
               transform(nLiq   ,"@E 999,999,999,999.99")
    If  nOrdem == 1
        R760Linha(cLinha,2,0)                   
    Else
        R760Linha(cLinha,1,0)                   
    EndIf
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Lista resumo final                                                  ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If  nLi > (nLinPag - len(aTotGer) - 7)
        nLin := 80
    EndIf
    cLinha := "Resumo final:"
    R760Linha(cLinha,1,0)
    aSort(aTotGer,,, { |x, y| x[1]+x[3] < y[1]+y[3] })
    For i := 1 to len(aTotGer)
        cLinha := space(80) + ;
                  aTotGer[i,1] + space(1) + ;
                  aTotGer[i,3] + space(1)  + ;
                  aTotGer[i,4] + space(1)  + ;
                  Transform(aTotGer[i,5],"@E 999,999,999,999.99")
        R760Linha(cLinha,1,0)
    Next
    cLinha := space(80) + ;
               "Total geral     " + space(25) + ;
               transform(nTotVlr,"@E 999,999,999,999.99") 
    R760Linha(cLinha,1,0)                   
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  aReturn[5]==1
    dbCommitAll()
    SET PRINTER TO
    OurSpool(wnrel)
EndIf
MS_FLUSH()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ R760Linha ³ Autor ³ Angelo Sperandio     ³ Data ³ 03.02.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Imprime linha de detalhe                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function R760Linha(cLinha,nAntes,nApos)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declara variaveis                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local i 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salta linhas antes                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i := 1 to nAntes
    nli++
Next    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime cabecalho                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nli > nLinPag
    nli := Cabec(cTitulo,cCabec1,cCabec2,cNomeProg,cTamanho,nCaracter)
    nli++
EndIf    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime linha de detalhe                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ nLi, 0 pSay cLinha
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salta linhas apos                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i := 1 to nApos
    nli++
Next    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CriaSX1   ³ Autor ³ Angelo Sperandio     ³ Data ³ 03.02.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza SX1                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function CriaSX1()

Local aRegs	:= {} 
Local x, y

cPerg := padr("PLR760",Len(SX1->X1_GRUPO)) 

aadd(aRegs,{cPerg,"01","Lote De ?"          ,"","","mv_ch1","C", 4,0,0,"G","","mv_par01",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","","BFAPLS"   ,""})
aadd(aRegs,{cPerg,"02","Lote Ate ?"         ,"","","mv_ch2","C", 4,0,0,"G","","mv_par02",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","","BFAPLS"   ,""})
aadd(aRegs,{cPerg,"03","Emissao De ?"       ,"","","mv_ch3","D", 8,0,0,"G","","mv_par03",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"04","Emissao Ate ?"      ,"","","mv_ch4","D", 8,0,0,"G","","mv_par04",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"05","RDA De ?"           ,"","","mv_ch5","C", 6,0,0,"G","","mv_par05",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"BA0PLS","BA0"),""})
aadd(aRegs,{cPerg,"06","RDA Ate ?"          ,"","","mv_ch6","C", 6,0,0,"G","","mv_par06",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"BA0PLS","BA0"),""})
aadd(aRegs,{cPerg,"07","Prefixo De ?"       ,"","","mv_ch7","C", 3,0,0,"G","","mv_par07",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"08","Prefixo Ate ?"      ,"","","mv_ch8","C", 3,0,0,"G","","mv_par08",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"09","Titulo De ?"        ,"","","mv_ch9","C", 9,0,0,"G","","mv_par09",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"10","Titulo Ate ?"       ,"","","mv_cha","C", 9,0,0,"G","","mv_par10",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"11","Fornecedor De ?"    ,"","","mv_chb","C", 6,0,0,"G","","mv_par11",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","","SA2",""})
aadd(aRegs,{cPerg,"12","Fornecedor Ate ?"   ,"","","mv_chc","C", 6,0,0,"G","","mv_par12",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","","SA2",""})
aadd(aRegs,{cPerg,"13","Classes RDA ?"      ,"","","mv_chd","C",99,0,0,"G","","mv_par13",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","","BY0PL1"   ,""})

DbSelectArea("SX1")
SX1->( DbSetOrder(1) )
For x := 1 to Len(aRegs)
	If SX1->(dbSeek(cPerg+aRegs[x,2],.F.))
		For y:= 1 to Len(aRegs[x])
			If !Empty(aRegs[x,y]) .and. AllTrim(aRegs[x,y]) # AllTrim(SX1->(FieldGet(y)))
				RecLock('SX1',.F.)
				dbDelete()
				msUnlock()
				Exit
			EndIf
		Next
	EndIf
Next

PlsVldPerg( aRegs )
    
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuSXB    ºAutor  ³Microsiga           º Data ³  01/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza o SXB                                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLSR760                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSXB()

Local aSXB    := {}
Local aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
Local i		  := 0
Local j		  := 0
Local bAtu	  := .F.

DbSelectArea("SXB")
SX1->(DbSetOrder(1))

If !SXB->(DbSeek("BFAPLS"))
	bAtu := .T.
	aAdd(aSXB,{"BFAPLS","1","01","DB","Numero Lote Pagto","Numero Lote Pagto","Numero Lote Pagto","BAF",""})
	aAdd(aSXB,{"BFAPLS","2","01","01","Operadora + Ano Lote","Operadora + Ano Lote","Operator + Lot Year","",""})
	aAdd(aSXB,{"BFAPLS","4","01","01","Operadora","Operadora","Operator","BAF_CODOPE",""})
	aAdd(aSXB,{"BFAPLS","4","01","02","Numero Lote","Num.Lote","Lot Number","BAF_NUMLOT",""})
	aAdd(aSXB,{"BFAPLS","4","01","03","Ano Lote","Ano Lote","Lot Year","BAF_ANOLOT",""})
	aAdd(aSXB,{"BFAPLS","4","01","04","Mes Lote","Mes Lote","Lot Month","BAF_MESLOT",""})
	aAdd(aSXB,{"BFAPLS","5","01","","","","","BAF->BAF_NUMLOT",""})
EndIf

If !SXB->(DbSeek("BY0PL1"))
	bAtu := .T.
	aAdd(aSXB,{"BY0PL1","1","01","RE","Tp Rede Atendimento","Tp Rede Atendimento","Tp Rede Atendimento","BAU",""})
	aAdd(aSXB,{"BY0PL1","2","01","01","","","","PLSTIPPRE(@mv_par13)",""})
	aAdd(aSXB,{"BY0PL1","5","01","","","","","BAU->BAU_CODIGO",""})
EndIf

If !SXB->(DbSeek("BA0PLS"))
	bAtu := .T.
	aAdd(aSXB,{"BA0PLS","1","01","RE","","","","BAU",""})
	aAdd(aSXB,{"BA0PLS","2","01","01","","","","PLSPESCRE(PLSINTPAD())",""})
	aAdd(aSXB,{"BA0PLS","5","01","01","","","","BAU_CODIGO",""})
EndIf

If bAtu
	For i:= 1 To Len(aSXB)
		RecLock("SXB",.T.)
		For j:=1 To Len(aSXB[i])
			If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
	Next i
EndIf
If SXB->( DbSeek("BY0PL15",.F.) ) .and. Upper(AllTrim(SXB->XB_CONTEM)) <> 'MV_PAR13'
	RecLock('SXB',.F.)
	SXB->XB_CONTEM := 'MV_PAR13'
	msUnlock()
EndIf

Return
