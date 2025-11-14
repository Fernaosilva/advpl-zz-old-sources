#include "KEXR160.ch"    
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR160	³ Autor ³ Humberto S. Favero    ³ Data ³ 08.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio Diario de Producao de Envelopes             	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXR160()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local cDesc1      := STR0001
Local cDesc2      := STR0002
Local cDesc3      := "" 
Local cQuery      := "" 
Local aRegs       := {}  
Private M_PAG     := 1
Private cTamanho  := "G"
Private cString   := "PA2"
Private cTitulo   := STR0003
Private cPerg     := "KEXR16"
Private cWnrel    := "KEXR160"
Private nLastKey  := 0      
Private aOrdem    := {STR0030,STR0031,STR0032,STR0033,STR0034}   
Private aReturn   := {STR0004, 1,STR0005, 2, 2, 1, "",1 }  // ("Zebrado", ,"Administracao", , , , "", )
Private nTipo     := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AADD(aRegs,{cPerg,"01",STR0006,STR0006,STR0006,"MV_CH1","C",04,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
	AADD(aRegs,{cPerg,"02",STR0007,STR0007,STR0007,"MV_CH2","C",04,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
	AADD(aRegs,{cPerg,"03",STR0008,STR0008,STR0008,"MV_CH3","C",02,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"04",STR0009,STR0009,STR0009,"MV_CH4","C",02,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"05",STR0012,STR0012,STR0012,"MV_CH5","C",15,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
	AADD(aRegs,{cPerg,"06",STR0013,STR0013,STR0013,"MV_CH6","C",15,0,0,"G","(mv_par06>=mv_par05)","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
	AADD(aRegs,{cPerg,"07",STR0040,STR0040,STR0040,"MV_CH7","C",06,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
	AADD(aRegs,{cPerg,"08",STR0041,STR0041,STR0041,"MV_CH8","C",06,0,0,"G","(mv_par08>=mv_par07)","mv_par08",STR0050,"","","","",STR0051,"","","","","","","","","","","","","","","","","","","SA1",""})
	AADD(aRegs,{cPerg,"09",STR0042,STR0042,STR0042,"MV_CH9","C",10,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"10",STR0043,STR0043,STR0043,"MV_CHa","C",10,0,0,"G","(mv_par10>=mv_par09)","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"11",STR0044,STR0044,STR0044,"MV_CHb","D",08,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"12",STR0045,STR0045,STR0045,"MV_CHc","D",08,0,0,"G","(mv_par12>=mv_par11)","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","",""})
ValidPerg(aRegs,"KEXR16")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("KEXR16",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros ³
//³ mv_par01	  //	Da Classe           ³
//³ mv_par02	  //	Ate a Classe        ³
//³ mv_par03	  //	Da Loja             ³
//³ mv_par04	  //	Ate a Loja          ³
//³ mv_par05	  //	Do Produto          ³
//³ mv_par06	  //	Ate o Produto       ³
//³ mv_par07	  //	Do Cliente          ³
//³ mv_par08	  //	Ate o Cliente       ³
//³ mv_par09	  //	Do Envelope         ³
//³ mv_par10	  //	Ate o Envelope      ³
//³ mv_par11	  //	Da Data             ³
//³ mv_par12	  //	Ate a Data          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrdem,,cTamanho,,)
If nLastKey = 27
	Return
Endif
SetDefault(aReturn,cString)
If nLastKey = 27
	Return
Endif
nTipo := IF( aReturn[4]==1,15,18)
RptStatus({|lEnd| LJK070Imp(cTamanho)},cTitulo)
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LjK070IMP³ Autor ³ Humberto              ³ Data ³ 19.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio Diario de Producao e Envelopes      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK070Imp(cTamanho) 
Local cCabec1  := ""
Local cCabec2  := ""
Local cOrigem      := ""
Local cnomeprog    := "KEXR160"
Local aCampos      := {}
Local cNomeArq     := ""
Local cConPA2      := ""
Local cIndex       := ""
Local nRecPA2      := 0
Local cChavPA2     := ""
Local nIndPA2      := 0
Local cIndPA2      := ""
Private nTGrpQtd   := 0
Private nTGrpDes   := 0
Private nTGrpPrv   := 0
Private nTGrpVle   := 0
Private nTGrpPer   := 0
Private nTDtaQtd   := 0
Private nTDtaDes   := 0
Private nTDtaPrv   := 0
Private nTDtaVle   := 0
Private nTDtaPer   := 0
Private nTLjaQtd   := 0
Private nTLjaDes   := 0
Private nTLjaPrv   := 0
Private nTLjaVle   := 0
Private nTLjaPer   := 0
Private nTCliQtd   := 0
Private nTCliDes   := 0
Private nTCliPrv   := 0
Private nTCliVle   := 0
Private nTCliPer   := 0
Private nTEnvQtd   := 0
Private nTEnvDes   := 0
Private nTEnvPrv   := 0
Private nTEnvVle   := 0 
Private nTEnvPer   := 0
Private nTCodQtd   := 0
Private nTCodDes   := 0
Private nTCodPrv   := 0
Private nTCodVle   := 0  
Private nTCodPer   := 0
Private nTGeralQtd := 0
Private nTGeralDes := 0
Private nTGeralPrv := 0
Private nTGeralVle := 0  
Private nTGeralPer := 0
Private nContreg   := 0 
Private dData      := Date()
Private cOrg       := ""
Private cCli       := ""
Private cGrupo     := ""
Private li         := 80
Private nOpc	    := 0
Private cCod       := ""
Private cEnv       := ""

Do Case 
   Case aReturn[8]=1
		cCabec1                := STR0014
		cCabec2                := STR0015
		cTitulo := cTitulo + " - " +STR0030
   Case aReturn[8]=2
		cCabec1                := STR0025
		cCabec2                := STR0026
		cTitulo := cTitulo + " - " +STR0031		
   Case aReturn[8]=3
		cCabec1                := STR0046
		cCabec2                := STR0047
		cTitulo := cTitulo + " - " +STR0032		
   Case aReturn[8]=4
		cCabec1                := STR0048
		cCabec2                := STR0049
		cTitulo := cTitulo + " - " +STR0033		
   Case aReturn[8]=5
		cCabec1                := STR0050
		cCabec2                := STR0051
		cTitulo := cTitulo + " - " +STR0034		
   Otherwise 
   Return(.T.)
Endcase


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta IndRegua para PA2 para criacao da Area TRB  ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndPA2:= CriaTrab(NIL,.F.)
DbSelectArea("PA2")
DbSetorder(1)
cChavPA2:= IndexKey()  
IndRegua("PA2",cIndPA2,cChavPA2,,lr070chec(), STR0016)
//nIndPA2:= RetIndex("PA2")
dbSelectArea("PA2")
#IFNDEF TOP
	dbSetIndex(cIndPA2+OrdBagExt())
#ENDIF
//dbSetOrder(nIndPA2+1)
//dbGoTop()             
If Bof() .And. EOF()
   Set Device To Screen
   Help(" ",1,"RECNO")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os indices 							         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RetIndex("PA2")
	Set Filter To
	dbGoTop()     
	Ferase(cIndPA2+OrdBagExt())
	Return
End
SetRegua(RecCount())
aTam:=TamSX3("PA2_FILIAL")
AADD(aCampos,{"DESTINO" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_FILIAL")
AADD(aCampos,{"ORIGEM" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_PRODUT")
AADD(aCampos,{"COD" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_QUANT")
AADD(aCampos,{"QUANT" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_DTAINC")
AADD(aCampos,{"DTAINC" ,"D",aTam[1],aTam[2]})
aTam:=TamSX3("B1_GRUPO")
AADD(aCampos,{"GRUPO" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("B1_DESC")
AADD(aCampos,{"DESCCOD" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("BM_DESC")
AADD(aCampos,{"DESCGRP" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("A1_NREDUZ")
AADD(aCampos,{"DESCCLI" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_CODCLI")                    
AADD(aCampos,{"CODCLI" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_ENVELO")
AADD(aCampos,{"ENVELO" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_VRUNIT")
AADD(aCampos,{"VRUNIT" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("B0_PRV1")
AADD(aCampos,{"PRV1" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_SINAL")
AADD(aCampos,{"SINAL" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("PA8_QTD")
AADD(aCampos,{"PERDA" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("B2_CM1")
AADD(aCampos,{"CUSTO" ,"N",aTam[1],aTam[2]})
cNomeArq := CriaTrab(aCampos)           //CRIACAO DE AREA DE TRABALHO PARA TRATAMENTO DA QUEBRA POR VENDEDOR
dbUseArea( .T.,, cNomeArq, "TRB", , , .F. ) 
//TRANSFERE OS DADOS NECESSARIOS PARA A AREA DE TRABALHO
While !PA2->(EOF())
    IncRegua()
    DbSelectArea("PA1")
    DbSetOrder(1)
    DbGoTop()
	 DbSeek(PA2->PA2_FILIAL+PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA2->PA2_LOJA)
    DbSelectArea("PA8")
    DbSetOrder(1)
    DbGoTop()
	 DbSeek(xFilial()+DTOS(PA1->PA1_DTAINC)+PA2->PA2_PRODUT) 
    DbSelectArea("SA1")
    DbSetOrder(1)
    DbGoTop()
    DbSeek(xFilial("SA1")+PA2->PA2_CLIENT+PA2->PA2_LOJA)
    DbSelectArea("SB1")
    DbSetOrder(1)
    DbGoTop()
    DbSeek(xFilial("SB1")+PA2->PA2_PRODUT)
    DbSelectArea("SBM")
    DbSetOrder(1)
    DbGoTop()
    DbSeek(xFilial("SBM")+SB1->B1_GRUPO)
    DbSelectArea("SB1")
    DbSetOrder(1)
    DbGoTop()
    DbSeek(xFilial("SB1")+PA2->PA2_PRODUT)
    DbSelectArea("SB0")
    DbSetOrder(1)
    DbGoTop()
    DbSeek(xFilial("SB0")+PA2->PA2_PRODUT)
	IF SB1->B1_GRUPO >= MV_PAR01 .AND. SB1->B1_GRUPO <= MV_PAR02 .AND.;
  	  PA2->PA2_FILIAL >= MV_PAR03  .AND. PA2->PA2_FILIAL <= MV_PAR04 .AND.;
  	  PA1->PA1_CODCLI >= mv_par07 .AND. PA1->PA1_CODCLI <= mv_par08 .AND.;
  	  DTOS(PA1->PA1_DTAINC) >= DTOS(mv_par11) .AND. DTOS(PA1->PA1_DTAINC) <= DTOS(mv_par12)	  
		Reclock("TRB",.T.)
  		TRB->ORIGEM := PA2->PA2_FILIAL               
    	TRB->COD    := PA2->PA2_PRODUT
    	TRB->CODCLI := PA1->PA1_CODCLI
    	TRB->QUANT  := PA2->PA2_QUANT
    	TRB->DTAINC := PA1->PA1_DTAINC
    	TRB->GRUPO  := SB1->B1_GRUPO
    	TRB->ENVELO := PA2->PA2_ENVELO
    	TRB->VRUNIT := PA2->PA2_VRUNIT
    	TRB->PRV1   := VERTAB(2)          // Retorna o Preco da Tabela definodo pelo   
                                            // cadastro de clientes                                  

    	TRB->SINAL  := TRB->VRUNIT*TRB->QUANT
    	TRB->CUSTO  := SB2->B2_CM1
    	TRB->PERDA  := PA8->PA8_QTD
    	TRB->DESCCOD:= SB1->B1_DESC
    	TRB->DESCGRP:= SBM->BM_DESC
    	TRB->DESCCLI:= SA1->A1_NREDUZ
    	MSUnlock()     
    EndIF
    PA2->(Dbskip())
End   	
cIndex	:= CriaTrab(NIL,.F.)
Do Case //SELECIONA INDICE PARA A ORDEM SELECIONADA DEVIDO AS DIFERENTES QUEBRAS
   Case aReturn[8]=1
   		cConPA2  := "DTOS(DTAINC)+ORIGEM+CODCLI+GRUPO"
   Case aReturn[8]=2
        cConPA2   := "DTOS(DTAINC)+ORIGEM+GRUPO+CODCLI"
   Case aReturn[8]=3
        cConPA2   := "DTOS(DTAINC)+ORIGEM+COD+GRUPO"
   Case aReturn[8]=4
        cConPA2   := "DTOS(DTAINC)+ORIGEM+GRUPO+COD"
   Case aReturn[8]=5
        cConPA2   := "DTOS(DTAINC)+ORIGEM+CODCLI+ENVELO"
   Otherwise 
   Return(.T.)
Endcase
IndRegua("TRB",cIndex,cConPA2,,,STR0016)
dbClearIndex()
dbSetIndex(cIndex+OrdBagExt())
dbSetOrder(1)
dbGoTop()	  
cOrg   := TRB->ORIGEM
cCli   := TRB->CODCLI
dData  := TRB->DTAINC
cGrupo := TRB->GRUPO
cCod   := TRB->COD                       
cEnv   := TRB->ENVELO 
nContreg:=0
While !TRB->(Eof())  //INICIO DO BLOCO DE IMPRESSAO DAS LINHAS COM CHAMADAS PARA AS FUNCOES DE SUBTOTAIS
     IncRegua()
     nLastKey := Inkey()
     IF lEnd
	     	// CANCELADO PELO OPERADOR
			@PROW()+1,001 PSAY STR0017 // "Operacao Cancelada pelo Operador"
   		Exit
	  EndIf 
     If li >= 50 
	     cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,nTipo)
	     li := PROW() + 1		//8
	  End
Do Case 
   Case aReturn[8]=1
     SubTotal1() //CHAMA FUNCAO SUBTOTAL ESPECIFICA PARA A ORDEM 1
     @ li , 000 PSAY DTOC(TRB->DTAINC)
	  @ li , 011 PSAY TRB->ORIGEM
     @ li , 016 PSAY TRB->CODCLI
	  @ li , 027 PSAY SUBSTR(TRB->DESCCLI,1,15)
	  @ li , 042 PSAY TRB->GRUPO
	  @ li , 050 PSAY SUBSTR(TRB->DESCGRP,1,15)
	  @ li , 065 PSAY TRB->COD
	  @ li , 081 PSAY SUBSTR(TRB->DESCCOD,1,15)
	  @ li , 096 PSAY TRB->ENVELO
	  @ li , 128 PSAY TRB->VRUNIT Picture "9999,999.99"
	  @ li , 142 PSAY TRB->PRV1 Picture "9999,999.99"
	  @ li , 154 PSAY TRB->QUANT  Picture "99999.99"
	  @ li , 164 PSAY TRB->PERDA Picture "999,999"
	  @ li , 173 PSAY TRB->CUSTO Picture "9999,999.99"
	  @ li , 185 PSAY TRB->SINAL Picture "999,999,999.99"
	  nTGrpQtd   := nTGrpQtd + TRB->QUANT 
	  nTGrpDes   := nTGrpDes  + TRB->CUSTO 
	  nTGrpPrv   := nTGrpPrv + TRB->VRUNIT
	  nTGrpVle   := nTGrpVle + TRB->SINAL 
	  nTGrpPer   := nTGrpPer + TRB->PERDA 
     nTDtaQtd   := nTDtaQtd + TRB->QUANT 
	  nTDtaDes   := nTDtaDes  + TRB->CUSTO 
     nTDtaPrv   := nTDtaPrv + TRB->VRUNIT
	  nTDtaVle   := nTDtaVle + TRB->SINAL 
	  nTDtaPer   := nTDtaPer + TRB->PERDA 
	  nTLjaQtd   := nTLjaQtd+ TRB->QUANT 
	  nTLjaDes   := nTLjaDes  + TRB->CUSTO 
	  nTLjaPrv   := nTLjaPrv + TRB->VRUNIT
	  nTLjaVle   := nTLjaVle + TRB->SINAL 
	  nTLjaPer   := nTLjaPer + TRB->PERDA 
	  nTCliQtd   := nTCliQtd + TRB->QUANT 
	  nTCliDes   := nTCliDes  + TRB->CUSTO 
	  nTCliPrv   := nTCliPrv + TRB->VRUNIT
	  nTCliVle   := nTCliVle + TRB->SINAL 
	  nTCliPer   := nTCliPer + TRB->PERDA 
	  nTGeralQtd := nTGeralQtd + TRB->QUANT 
	  nTGeralDes := nTGeralDes + TRB->CUSTO 
	  nTGeralPrv := nTGeralPrv + TRB->VRUNIT
	  nTGeralVle := nTGeralVle + TRB->SINAL 
	  nTGeralPer := nTGeralPer + TRB->PERDA 
	  nContreg := nContreg + 1
	  li := li + 1
		IF  nContReg == LastRec()
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
			li := li + 1
			@ li , 000 PSAY STR0019      // "Ttl.Clt "
			@ li , 018 PSAY cCli
			@ li , 128 PSAY nTCliPrv Picture "9999,999.99"
			@ li , 154 PSAY nTCliQtd Picture "99999.99"
			@ li , 164 PSAY nTCliPer Picture "999,999"
			@ li , 173 PSAY nTCliDes Picture "9999,999.99"
			@ li , 185 PSAY nTCliVle Picture "999,999,999.99"
			li := li + 1
			nTCliQtd := 0 
			nTCliDes := 0
			nTCliPrv := 0
			nTCliVle := 0
			nTCliPer := 0
			cCli     := TRB->CODCLI
			li := li + 1
			@ li , 000 PSAY STR0020      // "Ttl.Lja.Orig "
			@ li , 025 PSAY cOrg
			@ li , 128 PSAY nTLjaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTLjaQtd Picture "99999.99"
			@ li , 164 PSAY nTLjaPer Picture "999,999"
			@ li , 173 PSAY nTLjaDes Picture "9999,999.99"
			@ li , 185 PSAY nTLjaVle Picture "999,999,999.99"
			li := li + 1
			nTLjaQtd := 0 
			nTLjaDes := 0
			nTLjaPrv := 0
			nTLjaVle := 0
			nTLjaPer := 0
			cOrg     := TRB->ORIGEM
  			li := li + 1
  			@ li , 000 PSAY STR0021    //"Ttl.Dta "
  			@ li , 015 PSAY DTOC(dData)
			@ li , 128 PSAY nTDtaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTDtaQtd Picture "99999.99"
			@ li , 164 PSAY nTDtaPer Picture "999,999"
			@ li , 173 PSAY nTDtaDes Picture "9999,999.99"
			@ li , 185 PSAY nTDtaVle Picture "999,999,999.99"
  			li := li + 1
  			nTDtaQtd := 0 
  			nTDtaDes := 0
  			nTDtaPrv := 0
  			nTDtaVle := 0
  			nTDtaPer := 0
  			dData    := TRB->DTAINC  
		EndIF
     TRB->(DbSkip())      
   Case aReturn[8]=2
     SubTotal2() //CHAMA FUNCAO SUBTOTAL ESPECIFICA PARA A ORDEM 2
     @ li , 000 PSAY DTOC(TRB->DTAINC)
	  @ li , 011 PSAY TRB->ORIGEM
	  @ li , 016 PSAY TRB->GRUPO
	  @ li , 022 PSAY SUBSTR(TRB->DESCGRP,1,15)
     @ li , 039 PSAY TRB->CODCLI
	  @ li , 050 PSAY SUBSTR(TRB->DESCCLI,1,15)
	  @ li , 065 PSAY TRB->COD
	  @ li , 081 PSAY SUBSTR(TRB->DESCCOD,1,15)
	  @ li , 096 PSAY TRB->ENVELO
	  @ li , 128 PSAY TRB->VRUNIT Picture "9999,999.99"
	  @ li , 142 PSAY TRB->PRV1 Picture "9999,999.99"
	  @ li , 154 PSAY TRB->QUANT  Picture "99999.99"
	  @ li , 164 PSAY TRB->PERDA Picture "999,999"
	  @ li , 173 PSAY TRB->CUSTO Picture "9999,999.99"
	  @ li , 185 PSAY TRB->SINAL Picture "999,999,999.99"
	  nTGrpQtd   := nTGrpQtd + TRB->QUANT 
	  nTGrpDes   := nTGrpDes  + TRB->CUSTO 
	  nTGrpPrv   := nTGrpPrv + TRB->VRUNIT
	  nTGrpVle   := nTGrpVle + TRB->SINAL 
	  nTGrpPer   := nTGrpPer + TRB->PERDA 
     nTDtaQtd   := nTDtaQtd + TRB->QUANT 
	  nTDtaDes   := nTDtaDes  + TRB->CUSTO 
     nTDtaPrv   := nTDtaPrv + TRB->VRUNIT
	  nTDtaVle   := nTDtaVle + TRB->SINAL 
	  nTDtaPer   := nTDtaPer + TRB->PERDA 
	  nTLjaQtd   := nTLjaQtd+ TRB->QUANT 
	  nTLjaDes   := nTLjaDes  + TRB->CUSTO 
	  nTLjaPrv   := nTLjaPrv + TRB->VRUNIT
	  nTLjaVle   := nTLjaVle + TRB->SINAL 
	  nTLjaPer   := nTLjaPer + TRB->PERDA 
	  nTCliQtd   := nTCliQtd + TRB->QUANT 
	  nTCliDes   := nTCliDes  + TRB->CUSTO 
	  nTCliPrv   := nTCliPrv + TRB->VRUNIT
	  nTCliVle   := nTCliVle + TRB->SINAL 
	  nTCliPer   := nTCliPer + TRB->PERDA 
	  nTGeralQtd := nTGeralQtd + TRB->QUANT 
	  nTGeralDes := nTGeralDes + TRB->CUSTO 
	  nTGeralPrv := nTGeralPrv + TRB->VRUNIT
	  nTGeralVle := nTGeralVle + TRB->SINAL 
	  nTGeralPer := nTGeralPer + TRB->PERDA 
	  nContreg := nContreg + 1
	  li := li + 1
		IF  nContReg == LastRec()
			li := li + 1
			@ li , 000 PSAY STR0019      // "Ttl.Clt "
			@ li , 018 PSAY cCli
			@ li , 128 PSAY nTCliPrv Picture "9999,999.99"
			@ li , 154 PSAY nTCliQtd Picture "99999.99"
			@ li , 164 PSAY nTCliPer Picture "999,999"
			@ li , 173 PSAY nTCliDes Picture "9999,999.99"
			@ li , 185 PSAY nTCliVle Picture "999,999,999.99"
			li := li + 1
			nTCliQtd := 0 
			nTCliDes := 0
			nTCliPrv := 0
			nTCliVle := 0
			nTCliPer := 0
			cCli     := TRB->CODCLI
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
			li := li + 1
			@ li , 000 PSAY STR0020      // "Ttl.Lja.Orig "
			@ li , 025 PSAY cOrg
			@ li , 128 PSAY nTLjaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTLjaQtd Picture "99999.99"
			@ li , 164 PSAY nTLjaPer Picture "999,999"
			@ li , 173 PSAY nTLjaDes Picture "9999,999.99"
			@ li , 185 PSAY nTLjaVle Picture "999,999,999.99"
			li := li + 1
			nTLjaQtd := 0 
			nTLjaDes := 0
			nTLjaPrv := 0
			nTLjaVle := 0
			nTLjaPer := 0
			cOrg     := TRB->ORIGEM
  			li := li + 1
  			@ li , 000 PSAY STR0021    //"Ttl.Dta "
  			@ li , 015 PSAY DTOC(dData)
			@ li , 128 PSAY nTDtaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTDtaQtd Picture "99999.99"
			@ li , 164 PSAY nTDtaPer Picture "999,999"
			@ li , 173 PSAY nTDtaDes Picture "9999,999.99"
			@ li , 185 PSAY nTDtaVle Picture "999,999,999.99"
  			li := li + 1
  			nTDtaQtd := 0 
  			nTDtaDes := 0
  			nTDtaPrv := 0
  			nTDtaVle := 0
  			nTDtaPer := 0
  			dData    := TRB->DTAINC  
		EndIF
     TRB->(DbSkip())      
   Case aReturn[8]=3
     SubTotal3() //CHAMA FUNCAO SUBTOTAL ESPECIFICA PARA A ORDEM 3
     @ li , 000 PSAY DTOC(TRB->DTAINC)
	  @ li , 011 PSAY TRB->ORIGEM
	  @ li , 016 PSAY TRB->COD
	  @ li , 032 PSAY SUBSTR(TRB->DESCCOD,1,15)
	  @ li , 047 PSAY TRB->GRUPO
	  @ li , 055 PSAY SUBSTR(TRB->DESCGRP,1,15)
     @ li , 071 PSAY TRB->CODCLI
	  @ li , 081 PSAY SUBSTR(TRB->DESCCLI,1,15)
	  @ li , 096 PSAY TRB->ENVELO
	  @ li , 128 PSAY TRB->VRUNIT Picture "9999,999.99"
	  @ li , 142 PSAY TRB->PRV1 Picture "9999,999.99"
	  @ li , 154 PSAY TRB->QUANT  Picture "99999.99"
	  @ li , 164 PSAY TRB->PERDA Picture "999,999"
	  @ li , 173 PSAY TRB->CUSTO Picture "9999,999.99"
	  @ li , 185 PSAY TRB->SINAL Picture "999,999,999.99"
	  nTGrpQtd   := nTGrpQtd + TRB->QUANT 
	  nTGrpDes   := nTGrpDes  + TRB->CUSTO 
	  nTGrpPrv   := nTGrpPrv + TRB->VRUNIT
	  nTGrpVle   := nTGrpVle + TRB->SINAL 
	  nTGrpPer   := nTGrpPer + TRB->PERDA 
     nTDtaQtd   := nTDtaQtd + TRB->QUANT 
	  nTDtaDes   := nTDtaDes  + TRB->CUSTO 
     nTDtaPrv   := nTDtaPrv + TRB->VRUNIT
	  nTDtaVle   := nTDtaVle + TRB->SINAL 
	  nTDtaPer   := nTDtaPer + TRB->PERDA 
	  nTLjaQtd   := nTLjaQtd+ TRB->QUANT 
	  nTLjaDes   := nTLjaDes  + TRB->CUSTO 
	  nTLjaPrv   := nTLjaPrv + TRB->VRUNIT
	  nTLjaVle   := nTLjaVle + TRB->SINAL 
	  nTLjaPer   := nTLjaPer + TRB->PERDA 
	  nTCodQtd   := nTCodQtd + TRB->QUANT 
	  nTCodDes   := nTCodDes  + TRB->CUSTO 
	  nTCodPrv   := nTCodPrv + TRB->VRUNIT
	  nTCodVle   := nTCodVle + TRB->SINAL 
	  nTCodPer   := nTCodPer + TRB->PERDA 
	  nTGeralQtd := nTGeralQtd + TRB->QUANT 
	  nTGeralDes := nTGeralDes + TRB->CUSTO 
	  nTGeralPrv := nTGeralPrv + TRB->VRUNIT
	  nTGeralVle := nTGeralVle + TRB->SINAL 
	  nTGeralPer := nTGeralPer + TRB->PERDA 
	  nContreg := nContreg + 1
	  li := li + 1
		IF  nContReg == LastRec()
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
				li := li + 1
				@ li , 000 PSAY STR0029       //"Ttl.Produto"
		      @ li , 018 PSAY cCod
				@ li , 128 PSAY nTCodPrv Picture "9999,999.99"
				@ li , 154 PSAY nTCodQtd Picture "99999.99"
				@ li , 164 PSAY nTCodPer Picture "999,999"
				@ li , 173 PSAY nTCodDes Picture "9999,999.99"
				@ li , 185 PSAY nTCodVle Picture "999,999,999.99"
				li := li + 1
				nTCodQtd := 0 
				nTCodDes := 0	
				nTCodPrv := 0
				nTCodVle := 0
				nTCodPer := 0
				cCod    := TRB->COD
			li := li + 1
			@ li , 000 PSAY STR0020      // "Ttl.Lja.Orig "
			@ li , 025 PSAY cOrg
			@ li , 128 PSAY nTLjaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTLjaQtd Picture "99999.99"
			@ li , 164 PSAY nTLjaPer Picture "999,999"
			@ li , 173 PSAY nTLjaDes Picture "9999,999.99"
			@ li , 185 PSAY nTLjaVle Picture "999,999,999.99"
			li := li + 1
			nTLjaQtd := 0 
			nTLjaDes := 0
			nTLjaPrv := 0
			nTLjaVle := 0
			nTLjaPer := 0
			cOrg     := TRB->ORIGEM
  			li := li + 1
  			@ li , 000 PSAY STR0021    //"Ttl.Dta "
  			@ li , 015 PSAY DTOC(dData)
			@ li , 128 PSAY nTDtaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTDtaQtd Picture "99999.99"
			@ li , 164 PSAY nTDtaPer Picture "999,999"
			@ li , 173 PSAY nTDtaDes Picture "9999,999.99"
			@ li , 185 PSAY nTDtaVle Picture "999,999,999.99"
  			li := li + 1
  			nTDtaQtd := 0 
  			nTDtaDes := 0
  			nTDtaPrv := 0
  			nTDtaVle := 0
  			nTDtaPer := 0
  			dData    := TRB->DTAINC  
		EndIF
     TRB->(DbSkip())  
   Case aReturn[8]=4
     SubTotal4() //CHAMA FUNCAO SUBTOTAL ESPECIFICA PARA A ORDEM 4
     @ li , 000 PSAY DTOC(TRB->DTAINC)
	  @ li , 011 PSAY TRB->ORIGEM
	  @ li , 016 PSAY TRB->GRUPO
	  @ li , 024 PSAY SUBSTR(TRB->DESCGRP,1,15)
	  @ li , 039 PSAY TRB->COD
	  @ li , 055 PSAY SUBSTR(TRB->DESCCOD,1,15)
     @ li , 071 PSAY TRB->CODCLI
	  @ li , 080 PSAY SUBSTR(TRB->DESCCLI,1,15)
	  @ li , 096 PSAY TRB->ENVELO
	  @ li , 128 PSAY TRB->VRUNIT Picture "9999,999.99"
	  @ li , 142 PSAY TRB->PRV1 Picture "9999,999.99"
	  @ li , 154 PSAY TRB->QUANT  Picture "99999.99"
	  @ li , 164 PSAY TRB->PERDA Picture "999,999"
	  @ li , 173 PSAY TRB->CUSTO Picture "9999,999.99"
	  @ li , 185 PSAY TRB->SINAL Picture "999,999,999.99"
	  nTGrpQtd   := nTGrpQtd + TRB->QUANT 
	  nTGrpDes   := nTGrpDes  + TRB->CUSTO 
	  nTGrpPrv   := nTGrpPrv + TRB->VRUNIT
	  nTGrpVle   := nTGrpVle + TRB->SINAL 
	  nTGrpPer   := nTGrpPer + TRB->PERDA 
     nTDtaQtd   := nTDtaQtd + TRB->QUANT 
	  nTDtaDes   := nTDtaDes  + TRB->CUSTO 
     nTDtaPrv   := nTDtaPrv + TRB->VRUNIT
	  nTDtaVle   := nTDtaVle + TRB->SINAL 
	  nTDtaPer   := nTDtaPer + TRB->PERDA 
	  nTLjaQtd   := nTLjaQtd+ TRB->QUANT 
	  nTLjaDes   := nTLjaDes  + TRB->CUSTO 
	  nTLjaPrv   := nTLjaPrv + TRB->VRUNIT
	  nTLjaVle   := nTLjaVle + TRB->SINAL 
	  nTLjaPer   := nTLjaPer + TRB->PERDA 
	  nTCodQtd   := nTCodQtd + TRB->QUANT 
	  nTCodDes   := nTCodDes  + TRB->CUSTO 
	  nTCodPrv   := nTCodPrv + TRB->VRUNIT
	  nTCodVle   := nTCodVle + TRB->SINAL 
	  nTCodPer   := nTCodPer + TRB->PERDA 
	  nTGeralQtd := nTGeralQtd + TRB->QUANT 
	  nTGeralDes := nTGeralDes + TRB->CUSTO 
	  nTGeralPrv := nTGeralPrv + TRB->VRUNIT
	  nTGeralVle := nTGeralVle + TRB->SINAL 
	  nTGeralPer := nTGeralPer + TRB->PERDA 
	  nContreg := nContreg + 1
	  li := li + 1
		IF  nContReg == LastRec()
				li := li + 1
				@ li , 000 PSAY STR0029       //"Ttl.Produto"
		      @ li , 018 PSAY cCod
				@ li , 128 PSAY nTCodPrv Picture "9999,999.99"
				@ li , 154 PSAY nTCodQtd Picture "99999.99"
				@ li , 164 PSAY nTCodPer Picture "999,999"
				@ li , 173 PSAY nTCodDes Picture "9999,999.99"
				@ li , 185 PSAY nTCodVle Picture "999,999,999.99"
				li := li + 1
				nTCodQtd := 0 
				nTCodDes := 0	
				nTCodPrv := 0
				nTCodVle := 0
				nTCodPer := 0
				cCod    := TRB->COD
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
			li := li + 1
			@ li , 000 PSAY STR0020      // "Ttl.Lja.Orig "
			@ li , 025 PSAY cOrg
			@ li , 128 PSAY nTLjaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTLjaQtd Picture "99999.99"
			@ li , 164 PSAY nTLjaPer Picture "999,999"
			@ li , 173 PSAY nTLjaDes Picture "9999,999.99"
			@ li , 185 PSAY nTLjaVle Picture "999,999,999.99"
			li := li + 1
			nTLjaQtd := 0 
			nTLjaDes := 0
			nTLjaPrv := 0
			nTLjaVle := 0
			nTLjaPer := 0
			cOrg     := TRB->ORIGEM
  			li := li + 1
  			@ li , 000 PSAY STR0021    //"Ttl.Dta "
  			@ li , 015 PSAY DTOC(dData)
			@ li , 128 PSAY nTDtaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTDtaQtd Picture "99999.99"
			@ li , 164 PSAY nTDtaPer Picture "999,999"
			@ li , 173 PSAY nTDtaDes Picture "9999,999.99"
			@ li , 185 PSAY nTDtaVle Picture "999,999,999.99"
  			li := li + 1
  			nTDtaQtd := 0 
  			nTDtaDes := 0
  			nTDtaPrv := 0
  			nTDtaVle := 0
  			nTDtaPer := 0
  			dData    := TRB->DTAINC  
		EndIF
     TRB->(DbSkip())  
   Case aReturn[8]=5
     SubTotal5() //CHAMA FUNCAO SUBTOTAL ESPECIFICA PARA A ORDEM 5
     @ li , 000 PSAY DTOC(TRB->DTAINC)
	  @ li , 011 PSAY TRB->ORIGEM
     @ li , 016 PSAY TRB->CODCLI
	  @ li , 027 PSAY SUBSTR(TRB->DESCCLI,1,15)
	  @ li , 042 PSAY TRB->ENVELO
	  @ li , 053 PSAY TRB->COD
	  @ li , 069 PSAY SUBSTR(TRB->DESCCOD,1,15)
	  @ li , 084 PSAY TRB->GRUPO
	  @ li , 092 PSAY SUBSTR(TRB->DESCGRP,1,15)
	  @ li , 128 PSAY TRB->VRUNIT Picture "9999,999.99"
	  @ li , 142 PSAY TRB->PRV1 Picture "9999,999.99"
	  @ li , 154 PSAY TRB->QUANT  Picture "99999.99"
	  @ li , 164 PSAY TRB->PERDA Picture "999,999"
	  @ li , 173 PSAY TRB->CUSTO Picture "9999,999.99"
	  @ li , 185 PSAY TRB->SINAL Picture "999,999,999.99"
	  nTEnvQtd   := nTGrpQtd + TRB->QUANT 
	  nTEnvDes   := nTGrpDes  + TRB->CUSTO 
	  nTEnvPrv   := nTGrpPrv + TRB->VRUNIT
	  nTEnvVle   := nTGrpVle + TRB->SINAL 
	  nTEnvPer   := nTEnvPer + TRB->PERDA 
     nTDtaQtd   := nTDtaQtd + TRB->QUANT 
	  nTDtaDes   := nTDtaDes  + TRB->CUSTO 
     nTDtaPrv   := nTDtaPrv + TRB->VRUNIT
	  nTDtaVle   := nTDtaVle + TRB->SINAL 
	  nTDtaPer   := nTDtaPer + TRB->PERDA 
	  nTLjaQtd   := nTLjaQtd+ TRB->QUANT 
	  nTLjaDes   := nTLjaDes  + TRB->CUSTO 
	  nTLjaPrv   := nTLjaPrv + TRB->VRUNIT
	  nTLjaVle   := nTLjaVle + TRB->SINAL 
	  nTLjaPer   := nTLjaPer + TRB->PERDA 
	  nTCliQtd   := nTCliQtd + TRB->QUANT 
	  nTCliDes   := nTCliDes  + TRB->CUSTO 
	  nTCliPrv   := nTCliPrv + TRB->VRUNIT
	  nTCliVle   := nTCliVle + TRB->SINAL 
	  nTCliPer   := nTCliPer + TRB->PERDA 
	  nTGeralQtd := nTGeralQtd + TRB->QUANT 
	  nTGeralDes := nTGeralDes + TRB->CUSTO 
	  nTGeralPrv := nTGeralPrv + TRB->VRUNIT
	  nTGeralVle := nTGeralVle + TRB->SINAL 
	  nTGeralPer := nTGeralPer + TRB->PERDA 
	  nContreg := nContreg + 1
	  li := li + 1
		IF  nContReg == LastRec()
  		 	li := li + 1
			@ li , 000 PSAY STR0028      // "Ttl.Env."
			@ li , 019 PSAY cEnv
			@ li , 128 PSAY nTEnvPrv Picture "9999,999.99"
			@ li , 154 PSAY nTEnvQtd Picture "99999.99"
			@ li , 164 PSAY nTEnvPer Picture "999,999"
			@ li , 173 PSAY nTEnvDes Picture "9999,999.99"
			@ li , 185 PSAY nTEnvVle Picture "999,999,999.99"
			li := li + 1
			nTEnvQtd := 0 
			nTEnvDes := 0
			nTEnvPrv := 0
			nTEnvVle := 0
			cEnv   := TRB->ENVELO
			li := li + 1
			@ li , 000 PSAY STR0019      // "Ttl.Clt "
			@ li , 018 PSAY cCli
			@ li , 128 PSAY nTCliPrv Picture "9999,999.99"
			@ li , 154 PSAY nTCliQtd Picture "99999.99"
			@ li , 164 PSAY nTCliPer Picture "999,999"
			@ li , 173 PSAY nTCliDes Picture "9999,999.99"
			@ li , 185 PSAY nTCliVle Picture "999,999,999.99"
			li := li + 1
			nTCliQtd := 0 
			nTCliDes := 0
			nTCliPrv := 0
			nTCliVle := 0
			nTCliPer := 0
			cCli     := TRB->CODCLI
			li := li + 1
			@ li , 000 PSAY STR0020      // "Ttl.Lja.Orig "
			@ li , 025 PSAY cOrg
			@ li , 128 PSAY nTLjaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTLjaQtd Picture "99999.99"
			@ li , 164 PSAY nTLjaPer Picture "999,999"
			@ li , 173 PSAY nTLjaDes Picture "9999,999.99"
			@ li , 185 PSAY nTLjaVle Picture "999,999,999.99"
			li := li + 1
			nTLjaQtd := 0 
			nTLjaDes := 0
			nTLjaPrv := 0
			nTLjaVle := 0
			nTLjaPer := 0
			cOrg     := TRB->ORIGEM
  			li := li + 1
  			@ li , 000 PSAY STR0021    //"Ttl.Dta "
  			@ li , 015 PSAY DTOC(dData)
			@ li , 128 PSAY nTDtaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTDtaQtd Picture "99999.99"
			@ li , 164 PSAY nTDtaPer Picture "999,999"
			@ li , 173 PSAY nTDtaDes Picture "9999,999.99"
			@ li , 185 PSAY nTDtaVle Picture "999,999,999.99"
  			li := li + 1
  			nTDtaQtd := 0 
  			nTDtaDes := 0
  			nTDtaPrv := 0
  			nTDtaVle := 0
  			nTDtaPer := 0
  			dData    := TRB->DTAINC  
		EndIF
     TRB->(DbSkip())      
   Otherwise 
   Return(.T.)
 Endcase
EndDo
li:=li+2   //TOTALIZADOR GERAL 
@ li , 000 PSAY STR0022     //"Total Geral:"
@ li , 128 PSAY nTGeralPrv  Picture "9999,999.99"
@ li , 154 PSAY nTGeralQtd Picture "99999.99"
@ li , 164 PSAY nTGeralPer Picture "999,999"
@ li , 173 PSAY nTGeralDes Picture "9999,999.99"
@ li , 185 PSAY nTGeralVle Picture "999,999,999.99"
DbCloseArea("TRB")
Roda(0,"",cTamanho)
Set Filter To

RetIndex("PA2")

If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	ourspool(cWnrel)
Endif
MS_FLUSH()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SubTotal1³ Autor ³ Humberto da S. Favero ³ Data ³ 09/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de SubTotais       						              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SubToTal1() 												           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function SubTotal1()
Do Case 
	Case dData <> TRB->DTAINC 
  		nOpc:=1
	Case cOrg  <> TRB->ORIGEM 
  		nOpc:=2
	Case cCli  <> TRB->CODCLI
  		nOpc:=3
	Case cGrupo <> TRB->GRUPO 
  		nOpc:=4
	Otherwise 
		Return(.T.)
Endcase
	IF  nOpc = 4  // Quebra Por Grupo de Produto
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
	ElseIF  nOpc = 3  // Quebra Cliente 
		IF nTGrpQtd <> 0
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
		EndIF
			li := li + 1
			@ li , 000 PSAY STR0019      // "Ttl.Clt "
			@ li , 018 PSAY cCli
			@ li , 128 PSAY nTCliPrv Picture "9999,999.99"
			@ li , 154 PSAY nTCliQtd Picture "99999.99"
			@ li , 164 PSAY nTCliPer Picture "999,999"
			@ li , 173 PSAY nTCliDes Picture "9999,999.99"
			@ li , 185 PSAY nTCliVle Picture "999,999,999.99"
			li := li + 1
			nTCliQtd := 0 
			nTCliDes := 0
			nTCliPrv := 0
			nTCliVle := 0
			nTCliPer := 0
			cCli     := TRB->CODCLI
	ElseIF  nOpc = 2 // Quebra Por Loja
    	IF nTCliQtd <> 0
			IF nTGrpQtd <> 0
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
			EndIF
			li := li + 1
			@ li , 000 PSAY STR0019      // "Ttl.Clt "
			@ li , 018 PSAY cCli
			@ li , 128 PSAY nTCliPrv Picture "9999,999.99"
			@ li , 154 PSAY nTCliQtd Picture "99999.99"
			@ li , 164 PSAY nTCliPer Picture "999,999"
			@ li , 173 PSAY nTCliDes Picture "9999,999.99"
			@ li , 185 PSAY nTCliVle Picture "999,999,999.99"
			li := li + 1
			nTCliQtd := 0 
			nTCliDes := 0
			nTCliPrv := 0
			nTCliVle := 0
			nTCliPer := 0
			cCli     := TRB->CODCLI
    	EndIF
			li := li + 1
			@ li , 000 PSAY STR0020      // "Ttl.Lja.Orig "
			@ li , 025 PSAY cOrg
			@ li , 128 PSAY nTLjaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTLjaQtd Picture "99999.99"
			@ li , 164 PSAY nTLjaPer Picture "999,999"
			@ li , 173 PSAY nTLjaDes Picture "9999,999.99"
			@ li , 185 PSAY nTLjaVle Picture "999,999,999.99"
			li := li + 1
			nTLjaQtd := 0 
			nTLjaDes := 0
			nTLjaPrv := 0
			nTLjaVle := 0
			nTLjaPer := 0
			cOrg     := TRB->ORIGEM
	ElseIF  nOpc = 1 // Quebra Por Data
		IF nTLjaQtd<> 0
			IF  nTCliQtd <> 0
				IF nTGrpQtd <> 0
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
				EndIF
			li := li + 1
			@ li , 000 PSAY STR0019      // "Ttl.Clt "
			@ li , 018 PSAY cCli
			@ li , 128 PSAY nTCliPrv Picture "9999,999.99"
			@ li , 154 PSAY nTCliQtd Picture "99999.99"
			@ li , 164 PSAY nTCliPer Picture "999,999"
			@ li , 173 PSAY nTCliDes Picture "9999,999.99"
			@ li , 185 PSAY nTCliVle Picture "999,999,999.99"
			li := li + 1
			nTCliQtd := 0 
			nTCliDes := 0
			nTCliPrv := 0
			nTCliVle := 0
			nTCliPer := 0
			cCli     := TRB->CODCLI
    		EndIF
			li := li + 1
			@ li , 000 PSAY STR0020      // "Ttl.Lja.Orig "
			@ li , 025 PSAY cOrg
			@ li , 128 PSAY nTLjaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTLjaQtd Picture "99999.99"
			@ li , 164 PSAY nTLjaPer Picture "999,999"
			@ li , 173 PSAY nTLjaDes Picture "9999,999.99"
			@ li , 185 PSAY nTLjaVle Picture "999,999,999.99"
			li := li + 1
			nTLjaQtd := 0 
			nTLjaDes := 0
			nTLjaPrv := 0
			nTLjaVle := 0
			nTLjaPer := 0
			cOrg     := TRB->ORIGEM
		EndIF
  			li := li + 1
  			@ li , 000 PSAY STR0021    //"Ttl.Dta "
  			@ li , 015 PSAY DTOC(dData)
			@ li , 128 PSAY nTDtaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTDtaQtd Picture "99999.99"
			@ li , 164 PSAY nTDtaPer Picture "999,999"
			@ li , 173 PSAY nTDtaDes Picture "9999,999.99"
			@ li , 185 PSAY nTDtaVle Picture "999,999,999.99"
  			li := li + 1
  			nTDtaQtd := 0 
  			nTDtaDes := 0
  			nTDtaPrv := 0
  			nTDtaVle := 0
  			nTDtaPer := 0
  			dData    := TRB->DTAINC  
	EndIF
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SubTotal2³ Autor ³ Humberto da S. Favero ³ Data ³ 09/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de SubTotais       						      		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SubToTal2() 												           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function SubTotal2()
Do Case 
	Case dData <> TRB->DTAINC 
  		nOpc:=1
	Case cOrg  <> TRB->ORIGEM 
  		nOpc:=2
	Case cGrupo <> TRB->GRUPO 
  		nOpc:=3
	Case cCli  <> TRB->CODCLI
  		nOpc:=4
	Otherwise 
		Return(.T.)
Endcase
	IF  nOpc = 4  // Quebra Cliente
			li := li + 1
			@ li , 000 PSAY STR0019      // "Ttl.Clt "
			@ li , 018 PSAY cCli
			@ li , 128 PSAY nTCliPrv Picture "9999,999.99"
			@ li , 154 PSAY nTCliQtd Picture "99999.99"
			@ li , 164 PSAY nTCliPer Picture "999,999"
			@ li , 173 PSAY nTCliDes Picture "9999,999.99"
			@ li , 185 PSAY nTCliVle Picture "999,999,999.99"
			li := li + 1
			nTCliQtd := 0 
			nTCliDes := 0
			nTCliPrv := 0
			nTCliVle := 0
			nTCliPer := 0
			cCli     := TRB->CODCLI
	ElseIF  nOpc = 3  // Quebra Grupo de Produto 
		IF nTCliQtd <> 0
			li := li + 1
			@ li , 000 PSAY STR0019      // "Ttl.Clt "
			@ li , 018 PSAY cCli
			@ li , 128 PSAY nTCliPrv Picture "9999,999.99"
			@ li , 154 PSAY nTCliQtd Picture "99999.99"
			@ li , 164 PSAY nTCliPer Picture "999,999"
			@ li , 173 PSAY nTCliDes Picture "9999,999.99"
			@ li , 185 PSAY nTCliVle Picture "999,999,999.99"
			li := li + 1
			nTCliQtd := 0 
			nTCliDes := 0
			nTCliPrv := 0
			nTCliVle := 0
			nTCliPer := 0
			cCli     := TRB->CODCLI
		EndIF
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
	ElseIF  nOpc = 2 // Quebra Por Loja
    	IF nTGrpQtd <> 0
			IF nTCliQtd <> 0
			li := li + 1
			@ li , 000 PSAY STR0019      // "Ttl.Clt "
			@ li , 018 PSAY cCli
			@ li , 128 PSAY nTCliPrv Picture "9999,999.99"
			@ li , 154 PSAY nTCliQtd Picture "99999.99"
			@ li , 164 PSAY nTCliPer Picture "999,999"
			@ li , 173 PSAY nTCliDes Picture "9999,999.99"
			@ li , 185 PSAY nTCliVle Picture "999,999,999.99"
			li := li + 1
			nTCliQtd := 0 
			nTCliDes := 0
			nTCliPrv := 0
			nTCliVle := 0
			nTCliPer := 0
			cCli     := TRB->CODCLI
			EndIF
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
    	EndIF
			li := li + 1
			@ li , 000 PSAY STR0020      // "Ttl.Lja.Orig "
			@ li , 025 PSAY cOrg
			@ li , 128 PSAY nTLjaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTLjaQtd Picture "99999.99"
			@ li , 164 PSAY nTLjaPer Picture "999,999"
			@ li , 173 PSAY nTLjaDes Picture "9999,999.99"
			@ li , 185 PSAY nTLjaVle Picture "999,999,999.99"
			li := li + 1
			nTLjaQtd := 0 
			nTLjaDes := 0
			nTLjaPrv := 0
			nTLjaVle := 0
			nTLjaPer := 0
			cOrg     := TRB->ORIGEM
	ElseIF  nOpc = 1 // Quebra Por Data
		IF nTLjaQtd<> 0
			IF  nTGrpQtd <> 0
				IF nTCliQtd <> 0
			li := li + 1
			@ li , 000 PSAY STR0019      // "Ttl.Clt "
			@ li , 018 PSAY cCli
			@ li , 128 PSAY nTCliPrv Picture "9999,999.99"
			@ li , 154 PSAY nTCliQtd Picture "99999.99"
			@ li , 164 PSAY nTCliPer Picture "999,999"
			@ li , 173 PSAY nTCliDes Picture "9999,999.99"
			@ li , 185 PSAY nTCliVle Picture "999,999,999.99"
			li := li + 1
			nTCliQtd := 0 
			nTCliDes := 0
			nTCliPrv := 0
			nTCliVle := 0
			nTCliPer := 0
			cCli     := TRB->CODCLI
				EndIF
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
	  		EndIF
			li := li + 1
			@ li , 000 PSAY STR0020      // "Ttl.Lja.Orig "
			@ li , 025 PSAY cOrg
			@ li , 128 PSAY nTLjaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTLjaQtd Picture "99999.99"
			@ li , 164 PSAY nTLjaPer Picture "999,999"
			@ li , 173 PSAY nTLjaDes Picture "9999,999.99"
			@ li , 185 PSAY nTLjaVle Picture "999,999,999.99"
			li := li + 1
			nTLjaQtd := 0 
			nTLjaDes := 0
			nTLjaPrv := 0
			nTLjaVle := 0
			nTLjaPer := 0
			cOrg     := TRB->ORIGEM
		EndIF
  			li := li + 1
  			@ li , 000 PSAY STR0021    //"Ttl.Dta "
  			@ li , 015 PSAY DTOC(dData)
			@ li , 128 PSAY nTDtaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTDtaQtd Picture "99999.99"
			@ li , 164 PSAY nTDtaPer Picture "999,999"
			@ li , 173 PSAY nTDtaDes Picture "9999,999.99"
			@ li , 185 PSAY nTDtaVle Picture "999,999,999.99"
  			li := li + 1
  			nTDtaQtd := 0 
  			nTDtaDes := 0
  			nTDtaPrv := 0
  			nTDtaVle := 0
  			nTDtaPer := 0
  			dData    := TRB->DTAINC  
	EndIF
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SubTotal3³ Autor ³ Humberto da S. Favero ³ Data ³ 09/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de SubTotais       						              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SubToTal3() 												           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function SubTotal3()
Do Case 
	Case dData <> TRB->DTAINC 
  		nOpc:=1
	Case cOrg <> TRB->ORIGEM 
  		nOpc:=2
	Case cCod <> TRB->COD 
  		nOpc:=3
	Case cGrupo <> TRB->GRUPO 
    	nOpc:=4
   	Otherwise 
   		Return(.T.)
Endcase
	IF  nOpc = 4  // Quebra Por Grupo de Produto
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
	ElseIF  nOpc = 3  // Quebra Produto 
		IF nTGrpQtd <> 0
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
		EndIF
				li := li + 1
				@ li , 000 PSAY STR0029       //"Ttl.Produto"
		      @ li , 018 PSAY cCod
				@ li , 128 PSAY nTCodPrv Picture "9999,999.99"
				@ li , 154 PSAY nTCodQtd Picture "99999.99"
				@ li , 164 PSAY nTCodPer Picture "999,999"
				@ li , 173 PSAY nTCodDes Picture "9999,999.99"
				@ li , 185 PSAY nTCodVle Picture "999,999,999.99"
				li := li + 1
				nTCodQtd := 0 
				nTCodDes := 0	
				nTCodPrv := 0
				nTCodVle := 0
				nTCodPer := 0
				cCod    := TRB->COD
	ElseIF  nOpc = 2 // Quebra Por Loja
    	IF nTCodQtd <> 0
			IF nTGrpQtd <> 0
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
			EndIF
				li := li + 1
				@ li , 000 PSAY STR0029       //"Ttl.Produto"
		      @ li , 018 PSAY cCod
				@ li , 128 PSAY nTCodPrv Picture "9999,999.99"
				@ li , 154 PSAY nTCodQtd Picture "99999.99"
				@ li , 164 PSAY nTCodPer Picture "999,999"
				@ li , 173 PSAY nTCodDes Picture "9999,999.99"
				@ li , 185 PSAY nTCodVle Picture "999,999,999.99"
				li := li + 1
				nTCodQtd := 0 
				nTCodDes := 0	
				nTCodPrv := 0
				nTCodVle := 0
				nTCodPer := 0
				cCod    := TRB->COD
    	EndIF
			li := li + 1
			@ li , 000 PSAY STR0020      // "Ttl.Lja.Orig "
			@ li , 025 PSAY cOrg
			@ li , 128 PSAY nTLjaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTLjaQtd Picture "99999.99"
			@ li , 164 PSAY nTLjaPer Picture "999,999"
			@ li , 173 PSAY nTLjaDes Picture "9999,999.99"
			@ li , 185 PSAY nTLjaVle Picture "999,999,999.99"
			li := li + 1
			nTLjaQtd := 0 
			nTLjaDes := 0
			nTLjaPrv := 0
			nTLjaVle := 0
			nTLjaPer := 0
			cOrg     := TRB->ORIGEM
	ElseIF  nOpc = 1 // Quebra Por Data
		IF nTLjaQtd<> 0
			IF  nTCodQtd <> 0
				IF nTGrpQtd <> 0
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
				EndIF
				li := li + 1
				@ li , 000 PSAY STR0029       //"Ttl.Produto"
		      @ li , 018 PSAY cCod
				@ li , 128 PSAY nTCodPrv Picture "9999,999.99"
				@ li , 154 PSAY nTCodQtd Picture "99999.99"
				@ li , 164 PSAY nTCodPer Picture "999,999"
				@ li , 173 PSAY nTCodDes Picture "9999,999.99"
				@ li , 185 PSAY nTCodVle Picture "999,999,999.99"
				li := li + 1
				nTCodQtd := 0 
				nTCodDes := 0	
				nTCodPrv := 0
				nTCodVle := 0
				nTCodPer := 0
				cCod    := TRB->COD
    		EndIF
			li := li + 1
			@ li , 000 PSAY STR0020      // "Ttl.Lja.Orig "
			@ li , 025 PSAY cOrg
			@ li , 128 PSAY nTLjaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTLjaQtd Picture "99999.99"
			@ li , 164 PSAY nTLjaPer Picture "999,999"
			@ li , 173 PSAY nTLjaDes Picture "9999,999.99"
			@ li , 185 PSAY nTLjaVle Picture "999,999,999.99"
			li := li + 1
			nTLjaQtd := 0 
			nTLjaDes := 0
			nTLjaPrv := 0
			nTLjaVle := 0
			nTLjaPer := 0
			cOrg     := TRB->ORIGEM
		EndIF
  			li := li + 1
  			@ li , 000 PSAY STR0021    //"Ttl.Dta "
  			@ li , 015 PSAY DTOC(dData)
			@ li , 128 PSAY nTDtaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTDtaQtd Picture "99999.99"
			@ li , 164 PSAY nTDtaPer Picture "999,999"
			@ li , 173 PSAY nTDtaDes Picture "9999,999.99"
			@ li , 185 PSAY nTDtaVle Picture "999,999,999.99"
  			li := li + 1
  			nTDtaQtd := 0 
  			nTDtaDes := 0
  			nTDtaPrv := 0
  			nTDtaVle := 0
  			nTDtaPer := 0
  			dData    := TRB->DTAINC  
	EndIF
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SubTotal4³ Autor ³ Humberto da S. Favero ³ Data ³ 09/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de SubTotais       						              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SubToTal4() 												           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function SubTotal4()
Do Case 
	Case dData <> TRB->DTAINC 
  		nOpc:=1
	Case cOrg <> TRB->ORIGEM 
  		nOpc:=2
	Case cGrupo <> TRB->GRUPO 
  		nOpc:=3
	Case cCod <> TRB->COD 
  		nOpc:=4
	Otherwise 
		Return(.T.)
Endcase
	IF  nOpc = 4  // Quebra Por Produto
				li := li + 1
				@ li , 000 PSAY STR0029       //"Ttl.Produto"
		      @ li , 018 PSAY cCod
				@ li , 128 PSAY nTCodPrv Picture "9999,999.99"
				@ li , 154 PSAY nTCodQtd Picture "99999.99"
				@ li , 164 PSAY nTCodPer Picture "999,999"
				@ li , 173 PSAY nTCodDes Picture "9999,999.99"
				@ li , 185 PSAY nTCodVle Picture "999,999,999.99"
				li := li + 1
				nTCodQtd := 0 
				nTCodDes := 0	
				nTCodPrv := 0
				nTCodVle := 0
				nTCodPer := 0
				cCod    := TRB->COD
	ElseIF  nOpc = 3  // Quebra Por Grupo de Produto 
		IF nTCodQtd <> 0
				li := li + 1
				@ li , 000 PSAY STR0029       //"Ttl.Produto"
		      @ li , 018 PSAY cCod
				@ li , 128 PSAY nTCodPrv Picture "9999,999.99"
				@ li , 154 PSAY nTCodQtd Picture "99999.99"
				@ li , 164 PSAY nTCodPer Picture "999,999"
				@ li , 173 PSAY nTCodDes Picture "9999,999.99"
				@ li , 185 PSAY nTCodVle Picture "999,999,999.99"
				li := li + 1
				nTCodQtd := 0 
				nTCodDes := 0	
				nTCodPrv := 0
				nTCodVle := 0
				nTCodPer := 0
				cCod    := TRB->COD
		EndIF
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
	ElseIF  nOpc = 2 // Quebra Por Loja
    	IF nTGrpQtd <> 0
			IF nTCodQtd <> 0
				li := li + 1
				@ li , 000 PSAY STR0029       //"Ttl.Produto"
		      @ li , 018 PSAY cCod
				@ li , 128 PSAY nTCodPrv Picture "9999,999.99"
				@ li , 154 PSAY nTCodQtd Picture "99999.99"
				@ li , 164 PSAY nTCodPer Picture "999,999"
				@ li , 173 PSAY nTCodDes Picture "9999,999.99"
				@ li , 185 PSAY nTCodVle Picture "999,999,999.99"
				li := li + 1
				nTCodQtd := 0 
				nTCodDes := 0	
				nTCodPrv := 0
				nTCodVle := 0
				nTCodPer := 0
				cCod    := TRB->COD
			EndIF
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
    	EndIF
			li := li + 1
			@ li , 000 PSAY STR0020      // "Ttl.Lja.Orig "
			@ li , 025 PSAY cOrg
			@ li , 128 PSAY nTLjaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTLjaQtd Picture "99999.99"
			@ li , 164 PSAY nTLjaPer Picture "999,999"
			@ li , 173 PSAY nTLjaDes Picture "9999,999.99"
			@ li , 185 PSAY nTLjaVle Picture "999,999,999.99"
			li := li + 1
			nTLjaQtd := 0 
			nTLjaDes := 0
			nTLjaPrv := 0
			nTLjaVle := 0
			nTLjaPer := 0
			cOrg     := TRB->ORIGEM
	ElseIF  nOpc = 1 // Quebra Por Data
		IF nTLjaQtd<> 0
			IF  nTGrpQtd <> 0
				IF nTCodQtd <> 0
				li := li + 1
				@ li , 000 PSAY STR0029       //"Ttl.Produto"
		      @ li , 018 PSAY cCod
				@ li , 128 PSAY nTCodPrv Picture "9999,999.99"
				@ li , 154 PSAY nTCodQtd Picture "99999.99"
				@ li , 164 PSAY nTCodPer Picture "999,999"
				@ li , 173 PSAY nTCodDes Picture "9999,999.99"
				@ li , 185 PSAY nTCodVle Picture "999,999,999.99"
				li := li + 1
				nTCodQtd := 0 
				nTCodDes := 0	
				nTCodPrv := 0
				nTCodVle := 0
				nTCodPer := 0
				cCod    := TRB->COD
				EndIF
			li := li + 1
			@ li , 000 PSAY STR0018      // "Ttl.Cls "
			@ li , 027 PSAY cGrupo
			@ li , 128 PSAY nTGrpPrv Picture "9999,999.99"
			@ li , 154 PSAY nTGrpQtd Picture "99999.99"
         @ li , 164 PSAY nTGrpPer Picture "999,999"
			@ li , 173 PSAY nTGrpDes Picture "9999,999.99"
			@ li , 185 PSAY nTGrpVle Picture "999,999,999.99"
			li := li + 1
			nTGrpQtd := 0 
			nTGrpDes := 0
			nTGrpPrv := 0
			nTGrpVle := 0
			nTGrpPer := 0
			cGrupo   := TRB->GRUPO
    		EndIF
			li := li + 1
			@ li , 000 PSAY STR0020      // "Ttl.Lja.Orig "
			@ li , 025 PSAY cOrg
			@ li , 128 PSAY nTLjaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTLjaQtd Picture "99999.99"
			@ li , 164 PSAY nTLjaPer Picture "999,999"
			@ li , 173 PSAY nTLjaDes Picture "9999,999.99"
			@ li , 185 PSAY nTLjaVle Picture "999,999,999.99"
			li := li + 1
			nTLjaQtd := 0 
			nTLjaDes := 0
			nTLjaPrv := 0
			nTLjaVle := 0
			nTLjaPer := 0
			cOrg     := TRB->ORIGEM
		EndIF
  			li := li + 1
  			@ li , 000 PSAY STR0021    //"Ttl.Dta "
  			@ li , 015 PSAY DTOC(dData)
			@ li , 128 PSAY nTDtaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTDtaQtd Picture "99999.99"
			@ li , 164 PSAY nTDtaPer Picture "999,999"
			@ li , 173 PSAY nTDtaDes Picture "9999,999.99"
			@ li , 185 PSAY nTDtaVle Picture "999,999,999.99"
  			li := li + 1
  			nTDtaQtd := 0 
  			nTDtaDes := 0
  			nTDtaPrv := 0
  			nTDtaVle := 0
  			nTDtaPer := 0
  			dData    := TRB->DTAINC  
	EndIF
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SubTotal5³ Autor ³ Humberto da S. Favero ³ Data ³ 09/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de SubTotais       						              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SubToTal5() 												           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function SubTotal5()
Do Case 
	Case dData <> TRB->DTAINC 
  		nOpc:=1
	Case cOrg <> TRB->ORIGEM 
  		nOpc:=2
	Case cCli  <> TRB->CODCLI 
  		nOpc:=3
	Case cEnv <> TRB->ENVELO 
  		nOpc:=4
	Otherwise 
		Return(.T.)
Endcase
	IF  nOpc = 4  // Quebra Por Envelope
  		 	li := li + 1
			@ li , 000 PSAY STR0028      // "Ttl.Env."
			@ li , 019 PSAY cEnv
			@ li , 128 PSAY nTEnvPrv Picture "9999,999.99"
			@ li , 154 PSAY nTEnvQtd Picture "99999.99"
			@ li , 164 PSAY nTEnvPer Picture "999,999"
			@ li , 173 PSAY nTEnvDes Picture "9999,999.99"
			@ li , 185 PSAY nTEnvVle Picture "999,999,999.99"
			li := li + 1
			nTEnvQtd := 0 
			nTEnvDes := 0
			nTEnvPrv := 0
			nTEnvVle := 0
			cEnv   := TRB->ENVELO
	ElseIF  nOpc = 3  // Quebra Cliente 
		IF nTEnvQtd <> 0
  		 	li := li + 1
			@ li , 000 PSAY STR0028      // "Ttl.Env."
			@ li , 019 PSAY cEnv
			@ li , 128 PSAY nTEnvPrv Picture "9999,999.99"
			@ li , 154 PSAY nTEnvQtd Picture "99999.99"
			@ li , 164 PSAY nTEnvPer Picture "999,999"
			@ li , 173 PSAY nTEnvDes Picture "9999,999.99"
			@ li , 185 PSAY nTEnvVle Picture "999,999,999.99"
			li := li + 1
			nTEnvQtd := 0 
			nTEnvDes := 0
			nTEnvPrv := 0
			nTEnvVle := 0
			cEnv   := TRB->ENVELO
		EndIF
			li := li + 1
			@ li , 000 PSAY STR0019      // "Ttl.Clt "
			@ li , 018 PSAY cCli
			@ li , 128 PSAY nTCliPrv Picture "9999,999.99"
			@ li , 154 PSAY nTCliQtd Picture "99999.99"
			@ li , 164 PSAY nTCliPer Picture "999,999"
			@ li , 173 PSAY nTCliDes Picture "9999,999.99"
			@ li , 185 PSAY nTCliVle Picture "999,999,999.99"
			li := li + 1
			nTCliQtd := 0 
			nTCliDes := 0
			nTCliPrv := 0
			nTCliVle := 0
			nTCliPer := 0
			cCli     := TRB->CODCLI
	ElseIF  nOpc = 2 // Quebra Por Loja
    	IF nTCliQtd <> 0
			IF nTEnvQtd <> 0
  		 	li := li + 1
			@ li , 000 PSAY STR0028      // "Ttl.Env."
			@ li , 019 PSAY cEnv
			@ li , 128 PSAY nTEnvPrv Picture "9999,999.99"
			@ li , 154 PSAY nTEnvQtd Picture "99999.99"
			@ li , 164 PSAY nTEnvPer Picture "999,999"
			@ li , 173 PSAY nTEnvDes Picture "9999,999.99"
			@ li , 185 PSAY nTEnvVle Picture "999,999,999.99"
			li := li + 1
			nTEnvQtd := 0 
			nTEnvDes := 0
			nTEnvPrv := 0
			nTEnvVle := 0
			cEnv   := TRB->ENVELO
			EndIF
			li := li + 1
			@ li , 000 PSAY STR0019      // "Ttl.Clt "
			@ li , 018 PSAY cCli
			@ li , 128 PSAY nTCliPrv Picture "9999,999.99"
			@ li , 154 PSAY nTCliQtd Picture "99999.99"
			@ li , 164 PSAY nTCliPer Picture "999,999"
			@ li , 173 PSAY nTCliDes Picture "9999,999.99"
			@ li , 185 PSAY nTCliVle Picture "999,999,999.99"
			li := li + 1
			nTCliQtd := 0 
			nTCliDes := 0
			nTCliPrv := 0
			nTCliVle := 0
			nTCliPer := 0
			cCli     := TRB->CODCLI
    	EndIF
			li := li + 1
			@ li , 000 PSAY STR0020      // "Ttl.Lja.Orig "
			@ li , 025 PSAY cOrg
			@ li , 128 PSAY nTLjaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTLjaQtd Picture "99999.99"
			@ li , 164 PSAY nTLjaPer Picture "999,999"
			@ li , 173 PSAY nTLjaDes Picture "9999,999.99"
			@ li , 185 PSAY nTLjaVle Picture "999,999,999.99"
			li := li + 1
			nTLjaQtd := 0 
			nTLjaDes := 0
			nTLjaPrv := 0
			nTLjaVle := 0
			nTLjaPer := 0
			cOrg     := TRB->ORIGEM
	ElseIF  nOpc = 1 // Quebra Por Data
		IF nTLjaQtd<> 0
			IF  nTCliQtd <> 0
				IF nTEnvQtd <> 0
  		 	li := li + 1
			@ li , 000 PSAY STR0028      // "Ttl.Env."
			@ li , 019 PSAY cEnv
			@ li , 128 PSAY nTEnvPrv Picture "9999,999.99"
			@ li , 154 PSAY nTEnvQtd Picture "99999.99"
			@ li , 164 PSAY nTEnvPer Picture "999,999"
			@ li , 173 PSAY nTEnvDes Picture "9999,999.99"
			@ li , 185 PSAY nTEnvVle Picture "999,999,999.99"
			li := li + 1
			nTEnvQtd := 0 
			nTEnvDes := 0
			nTEnvPrv := 0
			nTEnvVle := 0
			cEnv   := TRB->ENVELO
				EndIF
			li := li + 1
			@ li , 000 PSAY STR0019      // "Ttl.Clt "
			@ li , 018 PSAY cCli
			@ li , 128 PSAY nTCliPrv Picture "9999,999.99"
			@ li , 154 PSAY nTCliQtd Picture "99999.99"
			@ li , 164 PSAY nTCliPer Picture "999,999"
			@ li , 173 PSAY nTCliDes Picture "9999,999.99"
			@ li , 185 PSAY nTCliVle Picture "999,999,999.99"
			li := li + 1
			nTCliQtd := 0 
			nTCliDes := 0
			nTCliPrv := 0
			nTCliVle := 0
			nTCliPer := 0
			cCli     := TRB->CODCLI
    		EndIF
			li := li + 1
			@ li , 000 PSAY STR0020      // "Ttl.Lja.Orig "
			@ li , 025 PSAY cOrg
			@ li , 128 PSAY nTLjaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTLjaQtd Picture "99999.99"
			@ li , 164 PSAY nTLjaPer Picture "999,999"
			@ li , 173 PSAY nTLjaDes Picture "9999,999.99"
			@ li , 185 PSAY nTLjaVle Picture "999,999,999.99"
			li := li + 1
			nTLjaQtd := 0 
			nTLjaDes := 0
			nTLjaPrv := 0
			nTLjaVle := 0
			nTLjaPer := 0
			cOrg     := TRB->ORIGEM
		EndIF
  			li := li + 1
  			@ li , 000 PSAY STR0021    //"Ttl.Dta "
  			@ li , 015 PSAY DTOC(dData)
			@ li , 128 PSAY nTDtaPrv Picture "9999,999.99"
			@ li , 154 PSAY nTDtaQtd Picture "99999.99"
			@ li , 164 PSAY nTDtaPer Picture "999,999"
			@ li , 173 PSAY nTDtaDes Picture "9999,999.99"
			@ li , 185 PSAY nTDtaVle Picture "999,999,999.99"
  			li := li + 1
  			nTDtaQtd := 0 
  			nTDtaDes := 0
  			nTDtaPrv := 0
  			nTDtaVle := 0
  			nTDtaPer := 0
  			dData    := TRB->DTAINC  
	EndIF
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Lr070Chec³ Autor ³ Pilar S Alabaladejo   ³ Data ³ 19/11/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra os registros									              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Lr070Chec() 												           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function Lr070Chec()
cQuery :=          'PA2_ENVELO >="' + mv_par09 + '".And.'
cQuery := cQuery + 'PA2_ENVELO <="' + mv_par10 + '".And.'
cQuery := cQuery + 'PA2_PRODUT >="' + mv_par05 + '".And.'
cQuery := cQuery + 'PA2_PRODUT <="' + mv_par06 + '".And.'
cQuery := cQuery + 'PA2_FILIAL >="' + mv_par03 + '".And.'
cQuery := cQuery + 'PA2_FILIAL <="' + mv_par04 + '"'
Return (cQuery)                             