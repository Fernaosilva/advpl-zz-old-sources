
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
#include "COLORS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSR903    บAutor  ณPaulo Carnelossi   บ Data ณ  21/05/04   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime relacao com cadastro comissใo por equipe de vendas  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PLSR903()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local wnrel
Local cDesc1 := "Este programa tem como objetivo imprimir os cadastros"
Local cDesc2 := "de comissoes das Equipes de vendedores."
Local cDesc3 := ""
Local cString := "BXL"
Local Tamanho := "M"

PRIVATE cTitulo:= "Cadastro de Comissoes da Equipe de Vendedores"
PRIVATE cabec1
PRIVATE cabec2
PRIVATE ccabec1
PRIVATE ccabec2
PRIVATE ccabec3

Private aReturn := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
Private cPerg   := "PLR903"
Private nomeprog:= "PLSR903" 
Private nLastKey:=0
Inclui := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Definicao dos cabecalhos                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cabec1 := ""
cabec2 := ""

ccabec1:= "+--------Meta--------------+ +---Parc/Qtde--+"
ccabec2:= "   De      Ate      Ident.      De    Ate    Perc.       Valor Beneficiario"
ccabec3:= "   ----    -----    --------    --    ---    ------      ----- ------------"
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Envia controle para a funcao SETPRINT                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
wnrel := "PLSR903"

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho,,.F.)

If nLastKey == 27
   Return
End

SetDefault(aReturn,cString)

If nLastKey == 27
   Return ( NIL )
End

RptStatus({|lEnd| R903Imp(@lEnd,wnRel,cString)},cTitulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณ Fun…o    ณR903Imp   ณ Autor ณ Paulo Carnelossi      ณ Data ณ 21/05/04 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Descri…o ณ Impressao Cadastro de Regras de comissao por eq. vendas    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Sintaxe   ณR903Imp(lEnd,wnRel,cString)                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso       ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function R903Imp(lEnd,wnRel,cString)
Local cbcont,cbtxt
Local tamanho:= "M"
Local nTipo, nRegBXL
Local cEquipe, cVendedor, cOperadora, lTitulo, cCodVen
Local bCondSeq := {||BXL->BXL_SEQ >= mv_par02 .And. BXL->BXL_SEQ <= mv_par04}
Local bCondVen := {||BXJ->BXJ_CODVEN >= mv_par07 .And. BXJ->BXJ_CODVEN <= mv_par08}
Local bCondVen1 := {||BXM->BXM_CODVEN >= mv_par07 .And. BXM->BXM_CODVEN <= mv_par08}
Local bCondOper := {||BXJ->BXJ_CODINT >= mv_par05 .And. BXJ->BXJ_CODINT <= mv_par06}
Local nRecBXL	:=	nRecBXM	:=	nRecBXJ	:= 0
Local cChaveBXJ, cChaveBXM, cChaveBXK
Local cRegraEquipe, cRegraCompEquipe
Local aCposBXL, aCposBXM, aCposBXJ

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

nTipo:=GetMv("MV_COMP")

dbSelectArea("BXL")
aCposBXL := R903CposRel("BXL") 
dbSelectArea("BXM")
aCposBXM := R903CposRel("BXM") 
dbSelectArea("BXJ")
aCposBXJ := R903CposRel("BXJ") 

dbSelectArea("BXL")
SetRegua(RecCount())
dbSeek(xFilial("BXL")+mv_par01, .T.)

While BXL->(! Eof() .And. BXL_FILIAL == xFilial("BXL") .And. BXL_CODEQU <= mv_par03)
	
	IncRegua()
	nRecBXL := BXL->(Recno())
	dFinal := If(Empty(BXL->BXL_VLDFIM),CtoD("31/12/49"), BXL->BXL_VLDFIM)
	
	If Eval(bCondSeq) .And. R903AnalData(BXL->BXL_VLDINI, dFinal, { mv_par09, mv_par10 })

		IF li > 45
			cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		End
	   
		cEquipe     := BXL_CODEQU+" - "+AllTrim(BXL->BXL_DESEQU) 
		cEquipe     := "Equipe : "+Alltrim(cEquipe)+ "       ("+BXL->BXL_SEQ+") "
		PlsRelCab(@Li,,"BXL","** "+cEquipe+" **",aCposBXL)  
		BXL->(dbGoto(nRecBXL))
		
		Li += 2

		//Impressao das Regras da Equipe de Vendas
		cChaveBXJ  := xFilial("BXJ")+BXL->BXL_SEQ
		dbSelectArea("BXJ")
		dbSetOrder(2)
		MsSeek(cChaveBXJ, .T.)

		While  BXJ->(! EOF() .And. BXJ_FILIAL+BXJ_SEQBXL == cChaveBXJ)
		
			If Eval(bCondOper)
				IF li > 45
					cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
				End
				
				If BXJ->BXJ_TIPO <> "3"  // Equipe de Vendas
				   BXJ->(dbSkip())
				   Loop
				EndIf   
				   
				cRegraEquipe := cEquipe+" ->Regras da Equipe de Vendas<- "
				M->BXJ_DESVEN := Posicione("SA3",1,xFilial("SA3")+BXJ->BXJ_CODVEN,"A3_NOME")
				nRecBXJ := BXJ->(Recno())
				PlsRelCab(@Li,,"BXJ","** "+cRegraEquipe+" **",aCposBXJ)
				BXJ->(dbGoto(nRecBXJ))
				BXL->(dbGoto(nRecBXL))
				li++
				li++
	         
				//Impressao dos itens das Regras da Equipe de Vendas
				cChaveBXK  := xFilial("BXK")+BXJ->BXJ_SEQ
				dbSelectArea("BXK")
				dbSetOrder(1)
				MsSeek(cChaveBXK, .T.)
		      lTitulo := .T.
		      
				While  BXK->(! EOF() .And. BXK_FILIAL+BXK_SEQBXJ == cChaveBXK)
				
					IF li > 58
						cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
						lTitulo := .T.
					End
					
					If lTitulo
						@ li, 001 PSAY cCabec1
						li++
						@ li, 001 PSAY cCabec2
						li++
						@ li, 001 PSAY cCabec3
						li++
						lTitulo := .F.
					EndIf
		         
				   @ li, 001 PSAY Transform(BXK->BXK_METADE,"@R 999.99")
				   @ li, 010 PSAY Transform(BXK->BXK_METAAT,"@R 999.99")
				   @ li, 021 PSAY BXK->BXK_IDMETA
		
				   @ li, 031 PSAY Transform(BXK->BXK_QTDDE,"9999")
				   @ li, 038 PSAY Transform(BXK->BXK_QTDATE,"9999")
	
				   @ li, 045 PSAY Transform(BXK->BXK_PERCON,"@R 999.99")
				   @ li, 055 PSAY Transform(BXK->BXK_VALCON,"@E 9,999.99")
	
				   @ li, 065 PSAY x3Combo("BXK_BENEF", BXK->BXK_BENEF)
					li++
		   
					BXK->(dbSkip())
				
				End
	      EndIf   
         dbSelectArea("BXJ")
         BXJ->(dbSkip())
         
   	End
   
		//Impressao dos membros componentes da equipe de vendas	
		cChaveBXM  := xFilial("BXM")+BXL->BXL_SEQ
		dbSelectArea("BXM")
		dbSetOrder(1)
		MsSeek(cChaveBXM, .T.)
	
		While  BXM->(! EOF() .And. BXM_FILIAL+BXM_SEQBXL == cChaveBXM)
		
			If !Eval(bCondVen1)
			   BXM->(dbSkip())
			   Loop
			EndIf   

			IF li > 45
				cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			End
			
			cVendedor := cEquipe+ " -> Vendedor: "+BXM->BXM_CODVEN + " - "+Alltrim(Posicione("SA3",1,xFilial("SA3")+BXM->BXM_CODVEN,"A3_NOME"))+" <-"
			nRecBXM := BXM->(Recno())
			PlsRelCab(@Li,,"BXM","** "+cVendedor+" **",aCposBXM)
			BXM->(dbGoto(nRecBXM))
			BXL->(dbGoto(nRecBXL))
			li++
			li++
	
			//Impressao das Regras da Equipe de Vendas por Componente
			cChaveBXJ  := xFilial("BXJ")+BXL->BXL_SEQ
			dbSelectArea("BXJ")
			dbSetOrder(2)
			MsSeek(cChaveBXJ, .T.)
	
			While  BXJ->(! EOF() .And. BXJ_FILIAL+BXJ_SEQBXL == cChaveBXJ)
			
				If Eval(bCondOper) .And. ;
					Eval(bCondVen) .And. ;
					BXJ->BXJ_CODVEN == BXM->BXM_CODVEN
					
					IF li > 45
						cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
					End
					
					If BXJ->BXJ_TIPO <> "2" // Vendedor/Equipe
					   BXJ->(dbSkip())
					   Loop
					EndIf   
					   
					cRegraCompEquipe := cVendedor
					M->BXJ_DESVEN := Posicione("SA3",1,xFilial("SA3")+BXJ->BXJ_CODVEN,"A3_NOME")
					nRecBXJ := BXJ->(Recno())
					PlsRelCab(@Li,,"BXJ","** "+cRegraCompEquipe+" **",aCposBXJ)
					BXL->(dbGoto(nRecBXL))
					BXM->(dbGoto(nRecBXM))
					BXJ->(dbGoto(nRecBXJ))
					li++
					li++
		         
					//Impressao dos itens das Regras da Equipe de Vendas
					cChaveBXK  := xFilial("BXK")+BXJ->BXJ_SEQ
					dbSelectArea("BXK")
					dbSetOrder(1)
					MsSeek(cChaveBXK, .T.)
			      lTitulo := .T.
			      
					While  BXK->(! EOF() .And. BXK_FILIAL+BXK_SEQBXJ == cChaveBXK)
					
						IF li > 58
							cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
							lTitulo := .T.
						End
						
						If lTitulo
							@ li, 001 PSAY cCabec1
							li++
							@ li, 001 PSAY cCabec2
							li++
							@ li, 001 PSAY cCabec3
							li++
							lTitulo := .F.
						EndIf
			         
					   @ li, 001 PSAY Transform(BXK->BXK_METADE,"@R 999.99")
					   @ li, 010 PSAY Transform(BXK->BXK_METAAT,"@R 999.99")
					   @ li, 021 PSAY BXK->BXK_IDMETA
			
					   @ li, 031 PSAY Transform(BXK->BXK_QTDDE,"9999")
					   @ li, 038 PSAY Transform(BXK->BXK_QTDATE,"9999")
		
					   @ li, 045 PSAY Transform(BXK->BXK_PERCON,"@R 999.99")
					   @ li, 055 PSAY Transform(BXK->BXK_VALCON,"@E 9,999.99")
		
					   @ li, 065 PSAY x3Combo("BXK_BENEF", BXK->BXK_BENEF)
						li++
			   
						BXK->(dbSkip())
					
					End
		      EndIf
		      
	         dbSelectArea("BXJ")
	         BXJ->(dbSkip())
	         
	   	End
	
	   	dbSelectArea("BXM")
	   	dbSkip()
   	
		End
   	
	EndIf	
	
	dbSelectArea("BXL")	
   BXL->(dbSkip())
	
End

IF li != 80
	roda(cbcont,cbtxt,tamanho)
End
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Recupera a Integridade dos dados                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("BXL")

Set Device To Screen

If aReturn[5] = 1
   Set Printer To
	dbCommitAll()
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return
                                           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณR903CposRel บAutor ณPaulo Carnelossi    บ Data ณ 25/05/04   บฑฑ
ฑฑฬออออออออออุออออออออออออสออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna Array com campos a ser impresso pela funcao         บฑฑ
ฑฑบ          ณPlsRelCab()                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R903CposRel(cAlias)
Local aCposAux:={}, aCpos:={}, aCposExc := {}
Local nI

Store Header cAlias TO aCposAux For .T.

If 		cAlias == "BXL"
			aAdd(aCposExc, "BXL_CODEQU")
			aAdd(aCposExc, "BXL_DESEQU")
			aAdd(aCposExc, "BXL_SEQ")
			
ElseIf 	cAlias == "BXM"
			aAdd(aCposExc, "BXM_CODVEN")
			aAdd(aCposExc, "BXM_DESVEN")
			aAdd(aCposExc, "BXM_SEQBXL")

ElseIf 	cAlias == "BXJ"
			aAdd(aCposExc, "BXJ_CODEQU")
			aAdd(aCposExc, "BXJ_DESEQU")
			aAdd(aCposExc, "BXJ_CODVEN")
			aAdd(aCposExc, "BXJ_DESVEN")
			aAdd(aCposExc, "BXJ_SEQBXL")
			aAdd(aCposExc, "BXJ_TIPO")

ElseIf 	cAlias == "BXK"
			aAdd(aCposExc, "BXK_TIPO")
			aAdd(aCposExc, "BXK_SEQBXL")

EndIf

For nI := 1 TO Len(aCposAux)

	If ASCAN(aCposExc, AllTrim(aCposAux[nI][2])) == 0
		aAdd(aCpos, {	.T., ;              			// se imprime o campo 
						AllTrim(aCposAux[nI][2]),; 	// nome do campo
						AllTrim(aCposAux[nI][1]),; 	//descricao do campo
						AllTrim(aCposAux[nI][1]),; 	//titulo do campo
						AllTrim(aCposAux[nI][2]),; 	//nome do campo novamente
						aCposAux[nI][4] } )     	// tamanho do campo
	EndIf

Next

Return(aCpos)


Static Function R903AnalData(dInicio, dFinal, aPeriodoVal)
Local lRet := .T.

If dInicio < aPeriodoVal[1] .And. dFinal < aPeriodoVal[1] 
	lRet := .F.
ElseIf dInicio > aPeriodoVal[2] .And. dFinal > aPeriodoVal[2] 	
   lRet := .F.
EndIf


Return(lRet)   
