#INCLUDE "rwmake.ch"          
#INCLUDE "ACOMPOP.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACOMPOP     บ Autor ณ TOTVS            บ Data ณ  26/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relat๓rio para o acompanhamento de produ็๕es que utilizam  บฑฑ
ฑฑบ          ณ roteiro de opera็๕es.                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function ACOMPOP()       


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local cDesc1        := STR0001	//"Este programa tem como objetivo imprimir relatorio "
Local cDesc2        := STR0002	//"de acordo com os parametros informados pelo usuario."
Local cDesc3        := ""
Local cPict         := ""
Local titulo     	:= STR0003	//"Acompanhamento de OP"
Local nLin			:= 80

Local Cabec1       	:= STR0004	//"Ordem de            Produto          Descricao               Roteiro    Operacao        Decricao        Quantidade        Status"
Local Cabec2       	:= STR0005	//"Producao                                                    Utilizado                                    Apontada               "
Local imprime      	:= .T.
Local aOrd := {}
Local cPerg			:= STR0006	//"ACOMPOP"
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite           := 130
Private tamanho          := STR0007	//"M"
Private nomeprog         := STR0006	//"ACOMPOP"
Private nTipo            := 18
Private aReturn          := { STR0008/*"Zebrado"*/, 1, STR0009/*"Administracao"*/, 2, 2, 1, "", 1}
Private nLastKey        := 0
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := STR0006	//"ACOMPOP"

Private cString := ""

Pergunte(cPerg,.T.)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  26/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nOrdem
Local cQuery  
Local cQuery2
Local cOP
Local nTotal := 0
Local cNumi		:= SubStr(MV_PAR02,1,6)
Local cItemi	:= SubStr(MV_PAR02,7,2)
Local cSeqi		:= SubStr(MV_PAR02,9,3)
Local cNumf		:= SubStr(MV_PAR03,1,6)
Local cItemf	:= SubStr(MV_PAR03,7,2)
Local cSeqf		:= SubStr(MV_PAR03,9,3)
Local cOPOri	:= ""

If Select("TbSC2") > 0
	DbSelectArea("TbSC2")
	DbCloseArea()
Endif

cQuery := " Select C2_NUM,C2_ITEM,C2_SEQUEN,SC2.C2_PRODUTO,SB1.B1_DESC,SC2.C2_ROTEIRO,SC2.C2_QUANT FROM "+RetSqlName("SC2")+" SC2 "
cQuery += " INNER JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_COD = SC2.C2_PRODUTO "
CQuery += " Where "
CQuery += " C2_Filial = '"+xFilial("SC2")+"' And "
CQuery += " B1_Filial = '"+xFilial("SB1")+"' And "
CQuery += " C2_NUM >= '"+cNumi+"' And "
CQuery += " C2_ITEM >= '"+cItemi+"' And "	
cQuery += " C2_SEQUEN >= '"+cSeqi+"' And "
CQuery += " C2_NUM <= '"+cNumf+"' And "
CQuery += " C2_ITEM <= '"+cItemf+"' And "	
cQuery += " C2_SEQUEN <= '"+cSeqf+"' And "
cQuery += " SC2.C2_EMISSAO >='"+DTOS(MV_PAR04)+"' AND "
cQuery += " SC2.C2_EMISSAO <='"+DTOS(MV_PAR05)+"' AND "
cQuery += " SC2.D_E_L_E_T_ ='' AND "
cQuery += " SB1.D_E_L_E_T_ = '' "		
DbUseArea(.T.,"TOPCONN",TcGenQry(,,ChangeQuery(cQuery)),"TbSC2",.T.,.T.)

If MV_PAR01 == 1
   		Cabec1       := STR0004	//"Ordem de            Produto          Descricao               Roteiro    Operacao        Decricao        Quantidade        Status"
		Cabec2       := STR0005	//"Producao                                                    Utilizado                                    Apontada               "
Else
   		Cabec1       := STR0010	//"Ordem de            Produto          Descricao               Roteiro    Operacao        Decricao        Quantidade        Data            Tempo       Operador      Status"
		Cabec2       := STR0011	//"Producao                                                    Utilizado                                    Apontada                                                         "
		tamanho  := STR0012	//"G"
		Limite	 := 200
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ SETREGUA -> Indica quantos registros serao processados para a regua ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SetRegua(RecCount())

TbSC2->(dbGoTop())
While TbSC2->(!EOF())
	cOPOri	:=	TbSC2->C2_NUM+TbSC2->C2_ITEM+TbSC2->C2_SEQUEN

   //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
   //ณ Verifica o cancelamento pelo usuario...                             ณ
   //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

   If lAbortPrint
      @nLin,00 PSAY STR0013	//"*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif
   If nLin > 55 
   		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   		nLin := 8
   Endif
   If MV_PAR01 = 1                                                                                                            
		If nLin > 55 
      		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
     		 nLin := 8
   		Endif
        If cOP == cOPOri
        	While TbSG2->(!EOF())
        		SH6->(DbSetOrder(3))        	
        		If SH6->(DbSeek(xFilial("SH6")+TbSC2->C2_PRODUTO+Left(cOPOri+Space(Len(SH6->H6_OP)),Len(SH6->H6_OP))+TbSG2->G2_OPERAC))
        			While SH6->(H6_PRODUTO+H6_OP+H6_OPERAC) == TbSC2->C2_PRODUTO+Left(cOPOri+Space(Len(SH6->H6_OP)),Len(SH6->H6_OP))+TbSG2->G2_OPERAC
        				nTotal += SH6->H6_QTDPROD
        				SH6->(DbSkip())
        			Enddo
	 		       	@nLin,075 PSAY TbSG2->G2_OPERAC
		        	@nLin,088 PSAY TbSG2->G2_DESCRI
		        	@nLin,104 PSAY cValtoChar(nTotal) PICTURE  Posicione("SX3", 2, "C2_QUANT","X3_PICTURE")
		        	@nLin,111 PSAY "/"
		        	@nLin,112 PSAY cValtoChar(TbSC2->C2_QUANT)PICTURE   Posicione("SX3", 2, "C2_QUANT","X3_PICTURE")
		        	If(nTotal >= TbSC2->C2_QUANT)
		        		@nLin,120 PSAY STR0014	//"Finalizado"
		        	Elseif (nTotal < TbSC2->C2_QUANT)
		        		@nLin,120 PSAY STR0015	//"Parcial"
		        	Endif
			    Else
		        	@nLin,075 PSAY TbSG2->G2_OPERAC
		        	@nLin,088 PSAY TbSG2->G2_DESCRI
		        	@nLin,104 PSAY cValtoChar(nTotal) PICTURE  Posicione("SX3", 2, "C2_QUANT","X3_PICTURE")
		        	@nLin,111 PSAY "/"
		        	@nLin,112 PSAY cValtoChar(TbSC2->C2_QUANT)PICTURE  Posicione("SX3", 2, "C2_QUANT","X3_PICTURE")
			    	@nLin,119 PSAY STR0016	//"Nใo Iniciado"
		      	Endif
		   		nLin := nLin + 1 
		   		nTotal := 0
		   		TbSG2->(DbSkip())
	        Enddo
      	    TbSC2->(dbSkip()) 
  		Else
  			@nLin,000 PSAY Replicate("-",limite)
  			nLin := nLin + 1
  			cOP := cOPOri
  			@nLin,000 PSAY Alltrim(cOPOri)
  			@nLin,020 PSAY Alltrim(TbSC2->C2_PRODUTO)
  			@nLin,037 PSAY Alltrim(TbSC2->B1_DESC)
  			@nLin,064 PSAY TbSC2->C2_ROTEIRO
  			nLin := nLin + 1
  			@nLin,000 PSAY Replicate("-",limite)           
 		    nLin := nLin + 1 

			If Select("TbSG2") > 0
				DbSelectArea("TbSG2")
				DbCloseArea()
			Endif 		           
			
 		    cQuery2 := " Select * FROM "+RetSqlName("SG2")+" "
 		    cQuery2 += " WHERE G2_CODIGO = '"+TbSC2->C2_ROTEIRO+"' AND "
 		    cQuery2 += " G2_PRODUTO ='"+TbSC2->C2_PRODUTO+"' "
 		    DbUseArea(.T.,"TOPCONN",TcGenQry(,,ChangeQuery(cQuery2)),"TbSG2",.T.,.T.)
  		Endif
   Else      
   If cOP == cOPOri
        	While TbSG2->(!EOF())
        		SH6->(DbSetOrder(3))        	
        		If SH6->(DbSeek(xFilial("SH6")+TbSC2->C2_PRODUTO+Left(cOPOri+Space(Len(SH6->H6_OP)),Len(SH6->H6_OP))+TbSG2->G2_OPERAC))
        			While SH6->(H6_PRODUTO+H6_OP+H6_OPERAC) == TbSC2->C2_PRODUTO+Left(cOPOri+Space(Len(SH6->H6_OP)),Len(SH6->H6_OP))+TbSG2->G2_OPERAC
						@nLin,075 PSAY TbSG2->G2_OPERAC
			        	@nLin,088 PSAY TbSG2->G2_DESCRI        				
			        	@nLin,103 PSAY SH6->H6_QTDPROD PICTURE Posicione("SX3", 2, "H6_QTDPROD","X3_PICTURE")
			        	@nLin,122 PSAY DTOC(SH6->H6_DTAPONT)
			        	@nLin,139 PSAY SH6->H6_TEMPO
			        	@nLin,150 PSAY SH6->H6_OPERADO
        				nTotal += SH6->H6_QTDPROD
        				nLin := nLin + 1        			
        				SH6->(DbSkip())
        			Enddo                  
  					@nLin,000 PSAY Replicate("-",limite)           
		 		    nLin := nLin + 1 
        			@nLin,000 PSAY STR0017	//"Totais"
					@nLin,075 PSAY TbSG2->G2_OPERAC
		        	@nLin,088 PSAY TbSG2->G2_DESCRI
		        	@nLin,103 PSAY cValtoChar(nTotal) PICTURE  Posicione("SX3", 2, "C2_QUANT","X3_PICTURE")
		        	@nLin,110 PSAY "/"
		        	@nLin,111 PSAY cValtoChar(TbSC2->C2_QUANT)PICTURE  Posicione("SX3", 2, "C2_QUANT","X3_PICTURE")
		        	If(nTotal >= TbSC2->C2_QUANT)
		        		@nLin,163 PSAY STR0014	//"Finalizado"
		        	Elseif (nTotal < TbSC2->C2_QUANT)
		        		@nLin,163 PSAY STR0015	//"Parcial"
		        	Endif
		  			nLin := nLin + 1
  					@nLin,000 PSAY Replicate("_",limite)
	  				nLin := nLin + 1
			    Else
		  			@nLin,000 PSAY Replicate("-",limite)           
		 		    nLin := nLin + 1 
        			@nLin,000 PSAY STR0017	//"Totais"
					@nLin,075 PSAY TbSG2->G2_OPERAC
		        	@nLin,088 PSAY TbSG2->G2_DESCRI        			
		        	@nLin,103 PSAY cValtoChar(nTotal) PICTURE  Posicione("SX3", 2, "C2_QUANT","X3_PICTURE")
		        	@nLin,110 PSAY "/"
		        	@nLin,111 PSAY cValtoChar(TbSC2->C2_QUANT)PICTURE  Posicione("SX3", 2, "C2_QUANT","X3_PICTURE")
			    	@nLin,163 PSAY STR0016	//"Nใo Iniciado"
		  			nLin := nLin + 1
		      	Endif
		   		nLin := nLin + 1 
		   		nTotal := 0
		   		TbSG2->(DbSkip())
	        Enddo
      	    TbSC2->(dbSkip()) 
  		Else
  			@nLin,000 PSAY Replicate("_",limite)
  			nLin := nLin + 1
  			cOP := cOPOri
  			@nLin,000 PSAY Alltrim(cOPOri)
  			@nLin,020 PSAY Alltrim(TbSC2->C2_PRODUTO)
  			@nLin,037 PSAY Alltrim(TbSC2->B1_DESC)
  			@nLin,064 PSAY TbSC2->C2_ROTEIRO
  			nLin := nLin + 1
  			@nLin,000 PSAY Replicate("_",limite)           
 		    nLin := nLin + 1 

			If Select("TbSG2") > 0
				DbSelectArea("TbSG2")
				DbCloseArea()
			Endif 		           
			
 		    cQuery2 := " Select * FROM "+RetSqlName("SG2")+" "
 		    cQuery2 += " WHERE G2_CODIGO = '"+TbSC2->C2_ROTEIRO+"' AND "
 		    cQuery2 += " G2_PRODUTO ='"+TbSC2->C2_PRODUTO+"' "
 		    DbUseArea(.T.,"TOPCONN",TcGenQry(,,ChangeQuery(cQuery2)),"TbSG2",.T.,.T.)
  		Endif   
   Endif   
   
Enddo
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return
