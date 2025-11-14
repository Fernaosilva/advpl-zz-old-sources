# INCLUDE "PROTHEUS.CH"
# INCLUDE "TOPCONN.CH"
#Define ENTER CHR(13)+CHR(10)                       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUCOM13  ³AUTOR: ³Alberto	            ³DATA: ³ 15/09/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Gerar relacao em excel com os dados das solicitacoes de    ³±±
±±³          ³ compra   												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras - Aluminio			                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto       ³12/01/10³Informar o codigo e o nome do fornecedor do   ³±±
±±³               ³        ³pedido de compras ao inves da SC              ³±±
±±³ Alberto       ³14/01/10³Incluido os seguintes campos: Qtde Pedido,Qtde³±±
±±³               ³        ³entrege, unitario. Incluida pergunta para     ³±±
±±³               ³        ³filtrar os pedidos em aberto    			  ³±±
±±³ Fernando      ³03/02/10³Incluido campo DATA EMBARQUE (W3_DT_EMB) no   ³±±
±±³               ³        ³arquivo CSV 					              ³±± 
±±³ Fernando      ³16/03/10³Incluido campo COMPRADOR (SW2->W2_COMPRA) no  ³±±
±±³               ³        ³arquivo CSV 					              ³±±
±±³ Allan Bonfim  ³30/12/10³Correção no filtro Fornecedor (MV_PAR05 e 06)-³±±
±±³               ³        ³Chamado 208814 					              ³±±
±±³ Michele Silva ³07/02/12³Inclusao da coluna com o campo C7_OBS         ³±±
±±³               ³        ³Chamado 236619 					              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe (MRC)  ³22/02/12³Tratamento do conteudo dos campos C7_OBS e    ³±±
±±³               ³        ³C1_DESCRI, pois alguns caracteres truncam     ³±±
±±³               ³        ³o excel - Chamado 236619                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane     ³23/08/13³Chamdo 278233 Ajustei a variavel _cDescriC1   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³31/08/15³Chamdo 329688, Ajuste na query para nao trazer³±±
±±³               ³        ³pedidos com eliminacao de residuo             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

User Function ALUCOM13()
Local _aSays	:= {}
Local _aButtons:= {}
Local _nOpc		:= 0
Local _nCOI		:= 0
Local _oListBox
Local _lOk		:= .F.
Local _oOk 		:= LoadBitMap( GetResources(), "LBOK")
Local _oNo 		:= LoadBitMap( GetResources(), "LBNO")
Local _nNUMPO   := "" //FTA
Local _nCodCom  := "" //FTA

//Local _dDtEmb
Private _cProg	:= FunName()
Private _cTitulo	:= "Solicitacao de compras" + _cProg
Private _cPerg	:= "ALUCOM13  "
Private _aPLCO09 := GetArea()
//Cria Perguntas no SX1
ValidPerg() 
//Carrega Perguntas
Pergunte(_cPerg,.F.)
//Verifica se tem o Excel Instalado
If !ApOleClient("MSExcel")
   ApMsgInfo("Microsoft Excel não instalado! Tente novamente...",FunName()) 
   Return
EndIf    

aAdd(_aSays, " Este programa tem como objetivo gerar planilha Excel, " )
aAdd(_aSays, " com base na validação do operador. " )
                                                           
aAdd(_aButtons, { 5, .T., { || Pergunte(_cPerg,.t.) }})
aAdd(_aButtons, { 1, .T., { || _nOpc := 1, FechaBatch() }})
aAdd(_aButtons, { 2, .T., { || FechaBatch() }})

FormBatch( "Gerar Planilha", _aSays, _aButtons )

If _nOpc == 1 
	Processa({|| APLCOM09() },"Processando... Aguarde") 
endif 
RestArea(_aPLCO09)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: | APLCOM09 ³AUTOR: ³Alberto                ³DATA: ³ 04/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Funcao auxiliar para processamento da funcao principal     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras - Plastico                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               |        ³                                              ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

Static Function APLCOM09() 

Local _cDescriC1 := ""
Local _cDescriEx := ""
Local _cObsC7    := ""
Local _cObsEx    := ""
Local _nPosPV1   := 0
Local _nPosPV2   := 0

//CRIA ARQUIVO ANTENTANDO PARA NOMENCLATURA...
Private _cFileName := ALLTRIM(MV_PAR17)
Private _cDirPad := "C:\"
Private _cArq
IF ALLTRIM(_cFileName) == ""
	_cFileName := 'ALUCOM01.CSV"
ELSE
	_cFileName := _cFileName +".CSV"
ENDIF

_cArq := cGetFile(_cDirPad, "Selecione o diretório para salvar o arquivo...",,,,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE)
_cArq += _cFileName
_nArq  	:= FCreate( _cArq )
//Verifica se conseguiu criar arquivo
If _nArq == -1
   ApMsgInfo("Nao conseguiu criar o arquivo! " + _cArq, FunName())
   Return
EndIf   
//CRIANDO ARQUIVO TEMPORÁRIO...   
//Alberto - 12/01/10 - Utilizar o fornecedor do pedido ao inves da SC
//Fernando - 03/01/10 - adicionado campo C7_PO_EIC / W3_DT_EMB
//Alterado por Allan Bonfim - 30/12/2010
_cQuery := " SELECT DISTINCT C1_FILIAL,C1_PRODUTO,C1_DESCRI,C1_NUM,C1_ITEM,C7_FORNECE,C7_LOJA,C1_EMISSAO,C1_SOLICIT,C1_CRWUSUL,C1_DATALIB,C1_NUM_SI,C7_NUM,C7_NUMSC,C7_ITEMSC,C7_EMISSAO,C7_PO_EIC,C7_FORNECE,C7_LOJA,C7_QUANT,C7_PRECO,C7_MOEDA,C7_QUJE,C7_RESIDUO,C7_COMPRAD,C7_PO_EIC,W3_DT_EMB,C7_OBS"+ENTER
_cQuery += " FROM " +RETSQLNAME("SC1")+ " SC1 ,"+RETSQLNAME("SC7")+ " SC7 ,"+RETSQLNAME("SW3")+ " SW3 "+ENTER
_cQuery += " WHERE C1_FILIAL ='"+xFilial("SC1")+"'" + ENTER
_cQuery += " AND C1_NUM = C7_NUMSC " + ENTER
_cQuery += " AND C1_FILIAL = C7_FILIAL " + ENTER
_cQuery += " AND C1_ITEM = C7_ITEMSC " + ENTER
_cQuery += " AND C7_FILIAL = W3_FILIAL " + ENTER //Fernando 03/02/10
_cQuery += " AND C7_PO_EIC = W3_PO_NUM " + ENTER //Fernando 03/02/10
_cQuery += " AND C7_PRODUTO = W3_COD_I " + ENTER //Fernando 03/02/10
_cQuery += " AND SW3.D_E_L_E_T_ <> '*' " + ENTER //fernando 03/02/10
_cQuery += " AND SC1.D_E_L_E_T_ <> '*' " + ENTER
_cQuery += " AND SC7.D_E_L_E_T_ <> '*' " + ENTER
_cQuery += " AND C1_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' " + ENTER
_cQuery += " AND C1_NUM     BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' " + ENTER      
//Alterado por Allan Bonfim - 30/12/2010
_cQuery += " AND C7_FORNECE BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' " + ENTER
_cQuery += " AND C7_LOJA    BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' " + ENTER  
_cQuery += " AND C1_PRODUTO BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' " + ENTER
_cQuery += " AND C1_CC      BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"' " + ENTER
_cQuery += " AND C1_FILIAL  BETWEEN '"+MV_PAR15+"' AND '"+MV_PAR16+"' " + ENTER
_cQuery += " AND C1_IMPORT  ='S' " + ENTER
//Alberto -14/01/10 - Filtrar pedidos
_cQuery += " AND C7_NUM     BETWEEN '"+MV_PAR18+"' AND '"+MV_PAR19+"' " + ENTER
If MV_PAR20 = 2 //Somente pedidos em aberto
	_cQuery += "AND ( C7_QUANT-C7_QUJE > 0 AND C7_RESIDUO = ' ' )"  // Ricardo Lima - 31/08/15
Endif
_cQuery += " ORDER BY C1_FILIAL,C1_NUM,C1_ITEM" +ENTER
//Alterado por Allan Bonfim - 30/12/2010                             *
MEMOWRITE("ALUCOM13.SQL",_cQuery)      

//VERIFICA SE JA EXISTE ALIAS ABERTO OU NAO...
If Select('QUERY') > 0
	QUERY->(DbCloseArea())  	
EndIf
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"QUERY", .F., .T.)
DBSELECTAREA("QUERY")
//CABECALHO
_cCOItens := "Solicitacao de Compras;"
FWrite(_nArq, _cCOItens + ENTER )
*-----------------------------------------------*
* Alberto - 12/01/10 - incluido o nome do fornecedor *
* Fernando - 03/01/10 - incluido data de liberacao   *
*-----------------------------------------------*
//_cCOItens := "Filial;Produto;Descrição;Solicitacao Compra;Item;Fornece;Loja;Data Emissão;Solicitante;Aprovador;Liberacao;Solicitacao Importacao;Pedido;Emissao;Dt Lib Niv1;Liberador Niv1;Dt Lib Niv2;Liberador Niv2"
_cCOItens := "Filial;Produto;Descrição;Solicitacao Compra;Item;Fornece;Loja;Nome;Data Emissão;Solicitante;Aprovador;Liberacao;Solicitacao Importacao;Pedido;Emissao;Dt Lib Niv1;Liberador Niv1;Dt Lib Niv2;Liberador Niv2;Qtde Pedido;Qtde entrege;Unitario;Moeda;Eliminado por residuo;Dt Embarque;Comprador;Obs" //MLS20120207 - Chamado 236619
*--------------------------------------------------------------*
FWrite(_nArq, _cCOItens + ENTER )

DbSelectArea("QUERY")  
//Gravando Itens no Arquivo CSV
While QUERY->(!Eof())

//*-----------------------------------------------*
//* Fernando - 03/01/10 - incluido funcao posicione    *
//*-----------------------------------------------*
//       _dDtEmb := Posicione("SW3",1,xFilial("SW3")+QUERY->C7_PO_EIC,"SW3->W3_DT_EMB")
//*--------------------------------------------------------------*
      
       _cPedido := QUERY->C7_NUM
       _cItemPed:= QUERY->C1_ITEM
       _dEmissaoPC:=CTOD("  /  /  ")
       _cSolic  := ' '
       _cItemSol:= ' '
       _dEmissaoSC:=CTOD("  /  /  ")
       _dDtLibSC := CTOD("  /  /  ")
       _cLibSC   := ' '
       _dDtContr := CTOD("  /  /  ")
       _cContr   := ' '

       _dDtPCNv1:=CTOD("  /  /  ") 
       _dDtPCNv2:=CTOD("  /  /  ") 
       _cLbPCNv1:=" "
       _cLbPCNv2:=" "
       _cDescDiv:=" "
       
       //Felipe - 22/02/12 - Zera as variaveis
       _cDescriEx:= "" 
       _cDescriC1:= Alltrim(QUERY->C1_DESCRI)
       _cObsEx   := ""
       _cObsC7   := Alltrim(QUERY->C7_OBS)
       _nPosPV1  := 0
       _nPosPV2  := 0       
       
       _dDtIniSC3:=CTOD("  /  /  ") 
       _dDtFimSC3:=CTOD("  /  /  ") 

       If !EMPTY(QUERY->C7_NUM)
          // Localiza liberacoes
		  DbSelectArea("SCR")  
		  Dbsetorder(4) //CR_NUM+CR_NIVEL
		  Dbseek(xfilial("SCR")+QUERY->C7_NUM)
		  While !eof() .and. CR_NUM = QUERY->C7_NUM
             If CR_NIVEL =='01' .and. !EMPTY(CR_LIBAPRO)  //Liberacao nivel 1
		       _dDtPCNv1:=CR_DATALIB
    		   IF PswSeek(CR_USER)  
			      _aUser:= PswRet(1)
                  _cLbPCNv1 := _aUser[1][2]
               ENDIF
             Elseif  CR_NIVEL =='02' .and. !EMPTY(CR_LIBAPRO) //Liberacao nivel 2
		       _dDtPCNv2:=CR_DATALIB
    		   IF PswSeek(CR_USER)  
			      _aUser:= PswRet(1)
                  _cLbPCNv2 := _aUser[1][2]
               ENDIF
             Endif
             dbskip() 
		  Enddo
       Endif

	   _nNUMPO  := QUERY->C7_NUM  //Fernando 16/03/10
	   _nCodCom :=Posicione("SW2",1,xFilial("SW2")+_nNUMPO,"SW2->W2_COMPRA") //Fernando 16/03/10
	   
	   DbSelectArea("QUERY") 

		//Felipe - 22/02/12 - Se houver, retira sinal de menos (-) na primeira posicao da string
		If Substr(_cObsC7,1,1) == "-"
			_cObsC7 := Substr(_cObsC7,2,Len(_cObsC7)-1)
		EndIf
		
		//Felipe - 22/02/12 - Valida se na string nao existe ponto e virgula (;)
		_nPosPV1 := AT(";",_cObsC7)
		If _nPosPV1 > 0
			For _ni:=1 To Len(_cObsC7)
				If SubStr(_cDescriC1,_ni,1) <> ";"
			       _cObsEx := _cObsEx + SubStr(_cObsC7,_ni,1)
			 	Else
			 		_cObsEx := _cObsEx + " "
			 	EndIf
			Next
		Else
			_cObsEx := _cObsC7
		EndIf
		
		//Felipe - 22/02/12 - Se houver, retira sinal de menos (-) na primeira posicao da string 
		//Cristiane - 23/08/13 - Ajustei o nome da variavel _cDescriC1
		If Substr(_cDescriC1,1,1) == "-"
			_cDescriC1 := Substr(_cDescriC1,2,Len(_cDescriC1)-1)
		EndIf
		
		//Felipe - 22/02/12 - Valida se na string nao existe ponto e virgula (;)
		_nPosPV2 := AT(";",_cDescriC1)
		If _nPosPV2 > 0
			For _nj:=1 To Len(_cDescriC1)
				If SubStr(_cDescriC1,_nj,1) <> ";"
			       _cDescriEx := _cDescriEx + SubStr(_cDescriC1,_nj,1)
			 	Else
			 		_cDescriEx := _cDescriEx + " "
			 	EndIf
			Next
		Else
			_cDescriEx := _cDescriC1
		EndIf
	 
       
       //Alberto - 12/01/10 - Utilizar o fornecedor do pedido ao inves da SC
	   _cNome := GetAdvFVal("SA2","A2_NREDUZ",XFILIAL("SA2")+QUERY->C7_FORNECE+QUERY->C7_LOJA,1,"")     
      //Felipe - 22/02/12 - Substitui QUERY->C1_DESCRI pela variavel ja tradada _cDescriEx
      //_cCOItens := QUERY->("'"+C1_FILIAL+";"+"'"+C1_PRODUTO+";"+C1_DESCRI+";"+"'"+C1_NUM+";"+"'"+C1_ITEM+";"+"'"+C7_FORNECE+";"+"'"+C7_LOJA+";"+_cNome+";"+DTOC(STOD(C1_EMISSAO))+";"+C1_SOLICIT+";")
	   _cCOItens := QUERY->("'"+C1_FILIAL+";"+"'"+C1_PRODUTO+";"+_cDescriEx+";"+"'"+C1_NUM+";"+"'"+C1_ITEM+";"+"'"+C7_FORNECE+";"+"'"+C7_LOJA+";"+_cNome+";"+DTOC(STOD(C1_EMISSAO))+";"+C1_SOLICIT+";")
       _cCOItens += QUERY->(C1_CRWUSUL+";"+DTOC(STOD(C1_DATALIB))+";"+"'"+C1_NUM_SI+";")
	   _cCOItens += QUERY->("'"+C7_NUM+";"+DTOC(STOD(C7_EMISSAO))+";")
	   _cCOItens += DTOC(_dDtPCNv1)+";"+"'"+_cLbPCNv1+";"+DTOC(_dDtPCNv2)+";"+"'"+_cLbPCNv2+";"
       //Alberto 14/01/10  - Inclusao de campos na planilha
       //Fernando 03/01/10 - incluido DT Embarque / Comprador
       _cCOItens += QUERY->(Transform(C7_QUANT,"@E 999,999,999.99")+";") 
       _cCOItens += QUERY->(Transform(C7_QUJE,"@E 999,999,999.99")+";") 
       _cCOItens += QUERY->(Transform(C7_PRECO,"@E 999,999,999.99")+";") 
       _cCOItens += QUERY->(Transform(C7_MOEDA,"@E 99")+";") 
	   _cCOItens += QUERY->(C7_RESIDUO+";")
	   _cCOItens += QUERY->(DTOC(STOD(W3_DT_EMB))+";")
       _cCOItens += Posicione("SY1",1,xFilial("SY1")+_nCodCom,"SY1->Y1_NOME")+";" //Fernando 16/03/10
	   _cCOItens += _cObsEx  //MLS20120207 - Chamado 236619
		FWrite(_nArq, _cCOItens + ENTER )

       dbskip()

EndDo	            

//DbSelectArea("QUERY")  
//Gravando Itens no Arquivo CSV
//While QUERY->(!Eof())
//	   _cCOItens := QUERY->("'"+C1_FILIAL+";"+"'"+C1_PRODUTO+";"+C1_DESCRI+";"+"'"+C1_NUM+";"+"'"+C1_ITEM+";"+"'"+C1_FORNECE+";"+"'"+C1_LOJA+";"+DTOC(STOD(C1_EMISSAO))+";"+C1_SOLICIT+";")
//       _cCOItens += QUERY->(C1_CRWUSUL+";"+DTOC(STOD(C1_DATALIB))+";"+"'"+C1_NUM_SI+";")
//		FWrite(_nArq, _cCOItens + ENTER )
//	DBSELECTAREA("QUERY")               
//	QUERY->(DbSkip())     	
//EndDo	            
//FECHO A QUERY PRINCIPAL...
QUERY->(DbCloseArea())  
//ABRINDO EXCEL...
IncProc("Abrindo Excel...")
FClose(_nArq)
//Abre o Excel com os dados
oExcel:= MSExcel():New()
oExcel:WorkBooks:Open(_cArq)
oExcel:SetVisible(.T.)
oExcel:Destroy()

Return() 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: | ValidPerg³AUTOR: ³Alberto                ³DATA: ³ 15/09/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Cria grupo de perguntas no SX1 para compatibilziar com     ³±±
±±³          ³ qualquer ambiente ou versao do sistema.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras - Plastico                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               |        ³                                              ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function ValidPerg()
Local _sAlias:=Alias()
Local _aRegs := {}
Local _nI,_nJ
	dbSelectArea("SX1")
	dbSetOrder(1)
	_cPerg := PADR(_cPerg,10)
		// Grupo/Ordem/Pergunta/Perg.Spa/Perg.Eng/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/DefSpa01/DefEng01/Cnt01/Var02/Def02/DefSpa02/DefEng02/Cnt02/Var03/Def03/DefSpa03/DefEng03/Cnt03/Var04/Def04/DefSpa04/DefEng04/Cnt04/Var05/Def05/DefSpa05/DefEng05/Cnt05/F3/PYME/GRPSXG/HELP/PICTURE/IDFIL
		aAdd(_aRegs,{_cPerg,"01","Da Emissão?"		,"","","mv_ch1","D",8,0,0,"G","","MV_PAR01",""	,""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"02","Ate a Emissão?"	    ,"","","mv_ch2","D",8,0,0,"G","","MV_PAR02",""	,""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"03","Da Solicitacao?"   ,"","","mv_ch3","C",6,0,0,"G","","MV_PAR03","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"04","Ate a Solicitacao" ,"","","mv_ch4","C",6,0,0,"G","","MV_PAR04","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"05","Do Fornecedor?"	    ,"","","mv_ch5","C", 6,0,0,"G","","MV_PAR05","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SA2","","","","",""})
		aAdd(_aRegs,{_cPerg,"06","Ate o Fornecedor?" ,"","","mv_ch6","C", 6,0,0,"G","","MV_PAR06","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SA2","","","","",""})
		aAdd(_aRegs,{_cPerg,"07","Da Loja?"			,"","","mv_ch7","C", 2,0,0,"G","" ,"MV_PAR07","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"08","Ate a Loja?"	    ,"","","mv_ch8","C", 2,0,0,"G","" ,"MV_PAR08","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})		
		aAdd(_aRegs,{_cPerg,"09","Do Produto?"	    ,"","","mv_ch9","C", 15,0,0,"G","","MV_PAR09","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SB1","","","","",""})
		aAdd(_aRegs,{_cPerg,"10","Até o Produto?"    ,"","","mv_cha","C", 15,0,0,"G","","MV_PAR10","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SB1","","","","",""})
		aAdd(_aRegs,{_cPerg,"11","Do Grupo?"	        ,"","","mv_chb","C", 4,0,0,"G","","MV_PAR11","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SBM","","","","",""})
		aAdd(_aRegs,{_cPerg,"12","Ate o Grupo?"      ,"","","mv_chc","C", 4,0,0,"G","","MV_PAR12","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","SBM","","","","",""})
		aAdd(_aRegs,{_cPerg,"13","Do Centro de Custo?" ,"","","mv_chd","C", 20,0,0,"G","","MV_PAR13","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","CTT","","","","",""})
		aAdd(_aRegs,{_cPerg,"14","Ate o Centro de Custo?","","","mv_che","C", 20,0,0,"G","","MV_PAR14","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","CTT","","","","",""})
		aAdd(_aRegs,{_cPerg,"15","Da Filial?"			,"","","mv_chf","C", 2,0,0,"G","" ,"MV_PAR15","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"16","Ate a Filial?"	    ,"","","mv_chg","C", 2,0,0,"G","" ,"MV_PAR16","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})		
		aAdd(_aRegs,{_cPerg,"17","Nome do Arquivo?"  ,"","","mv_chh","C", 20,0,0,"G","","MV_PAR17","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
        *------------------------------------*
        *Alberto 14/01/10 -Inclusao de perguntas *
        *------------------------------------*
		aAdd(_aRegs,{_cPerg,"18","Pedido de?     "   ,"","","mv_chi","C",6,0,0,"G","","MV_PAR18","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"19","Pedido ate"        ,"","","mv_chj","C",6,0,0,"G","","MV_PAR19","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"20","Lista quais pedidos?","","","mv_chk","N", 01,0,0,"C","","MV_PAR20","Todos","","","","","Em aberto","",""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
        *------------------------------------*
	For _nI:=1 to Len(_aRegs)
		If !dbSeek(_cPerg+_aRegs[_nI,2])
			RecLock("SX1",.T.)
			For _nJ:=1 to FCount()
				If _nJ <= Len(_aRegs[_nI])
					FieldPut(_nJ,_aRegs[_nI,_nJ])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	
	dbSelectArea(_sAlias)

Return  

