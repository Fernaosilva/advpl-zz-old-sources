#INCLUDE "rwmake.ch"                
#INCLUDE "TOPCONN.CH"
#include "Font.ch"
#include 'Ap5Mail.ch'
            

#xtranslate TRACO_BOLD1  => oPrn:Line( Linha - 1 , 10 , Linha - 1 , 3500 ) ; //2340 
; oPrn:Line( Linha     , 10 , Linha     , 3500 ) ;
; oPrn:Line( Linha + 1 , 10 , Linha + 1 , 3500 )

#xtranslate TRACO_NORMAL  => oPrn:Line( Linha     , 10 , Linha     , 3500 )   

#xtranslate TRACO_QUADRAC => oPrn:Line( Linha     , 1010 , Linha      ,1060)
#xtranslate TRACO_QUADRAD => oPrn:Line( Linha     , 1060 , Linha + 50 ,1060)
#xtranslate TRACO_QUADRAE => oPrn:Line( Linha     , 1010 , Linha + 50 ,1010)
#xtranslate TRACO_QUADRAB => oPrn:Line( Linha + 50, 1010 , Linha + 50 ,1060)
                                                                           
#xtranslate TRACO_QUADRAC1 => oPrn:Line( Linha     ,1300 , Linha      ,1350)
#xtranslate TRACO_QUADRAD1 => oPrn:Line( Linha     ,1350 , Linha + 50 ,1350)
#xtranslate TRACO_QUADRAE1 => oPrn:Line( Linha     ,1300 , Linha + 50 ,1300)
#xtranslate TRACO_QUADRAB1 => oPrn:Line( Linha + 50,1300 , Linha + 50 ,1350)

#xtranslate TRACO_QUADRAC2 => oPrn:Line( Linha         ,600  , Linha       ,2400)
#xtranslate TRACO_QUADRAD2 => oPrn:Line( Linha         ,2400 , Linha + 1500 ,2400)
#xtranslate TRACO_QUADRAE2 => oPrn:Line( Linha         ,600  , Linha + 1500 , 600)
#xtranslate TRACO_QUADRAB2 => oPrn:Line( Linha + 1500  ,600  , Linha + 1500 ,2400)                                         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CRWFAT06 ³ AUTOR ³ Felipe Geraldo        ³ DATA ³ 07/06/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Relatorio de Acerto Cambial							      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAFAT -Faturamento - Alumínio					          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³   Materiais/Distribuicao/Logistica      	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Marion        ³27/02/07³ Inclusao das informacoes da CEA 	          ³±±
±±³ Marion        ³02/04/07³ Tratamento para CEA e ARJ  	              ³±±
±±³ Marion        ³05/04/07³ Tratamento para rotina de Rebate 	          ³±±
±±³ Marion        ³13/04/07³ Inclusao informacoes da Distribuidora  	  ³±±
±±³ Alberto       ³05/07/07³ Alteracao do filtro do produto para 		  ³±±
±±³               ³        ³ considerar ate o cod. 4331999999999 para     ³±±
±±³               ³        ³ Manaus, Aracaju e Distribuidora   			  ³±±
±±³ Alberto       ³28/09/07³ Gravacao do campo ZS_PRCVEN na tabela PB1	  ³±±
±±³               ³        ³ (campo PB1_PRTPBR)			                  ³±±
±±³ Alberto       ³01/10/07³ Alteracao no calculo do valor do ipi 	      ³±±
±±³ Alberto       ³01/11/07³ Alteracao do filtro do produto para	      ³±±
±±³               ³        ³ considerar ate do cod.4320000000000 a  	  ³±±
±±³               ³        ³ 432099999999 em Cabreuva.  	              ³±±
±±³ Alberto       ³02/01/08³ Alteracao na ordem de impressao considera    ³±±
±±³               ³        ³ tipo no indice temporario da tabela 		  ³±±
±±³               ³        ³ temporaria ACECAM.    			 	          ³±±
±±³ Marion        ³16/01/09³ Projeto Aruma   	                          ³±±
±±³ Marion        ³02/02/09³ Projeto Aruma - Lata 473ml  	              ³±±
±±³ Marion        ³09/03/09³ Tratamento para latas 16oz. 	              ³±±
±±³ Luiz Cesar    ³07/04/09³ Correcao do numero da nota fiscal 		      ³±±  
±±³ Allan Bonfim  ³23/11/09³ Impress.TOTAL LATAS CABREUVA Cham.175359	  ³±±  
±±³ Allan Bonfim  ³05/01/10³ Impress. Notas Devol. Aruma Cham. 187458	  ³±±  
±±³ J.Francisco   ³14/06/10³ Criacao de 4 calculos de Rebates com controle³±±  
±±³               ³        ³ de tam.12oz e 16oz com seu percentual de Lata³±±
±±³               ³        ³ e Tampa por Rebate trpca de cálculo do frete ³±±
±±³               ³        ³ para Milheiro 								  ³±±  
±±³ Allan Bonfim  ³30/06/10³ Tratamento para o PA19 - Chamado 199547      ³±±  
±±³ Allan Bonfim  ³01/07/10³ Considerar apenas a tabela de preço informada³±± 
±±³               ³        ³ nos parâmetros - Chamado 199913			  ³±±
±±³ J.Francisco   ³02/08/10³ Correcao dos grupos de 350 ml                ³±±  
±±³               ³        ³ PA19/PA36/PA38/PA40/PA42 pertence a          ³±±
±±³               ³        ³ latas de 350ml chamado 201766                ³±±
±±³ J.Francisco   ³02/08/10³ Considerar 100% do Rebate quando tiver       ³±±  
±±³               ³        ³ movto com tampas chamado 201768              ³±±
±±³ Allan Bonfim  ³28/10/10³ Correção do cálculo do PIS/COFINS - Arumã  - ³±± 
±±³               ³        ³ Chamado 179163								  ³±±
±±³ Alberto       ³06/12/10³ Projeto Ponta Grossa.                        ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³09/10/13³ PROJETO A027/13 - ARUMA TERESINA - FASE II   ³±±
±±³               ³        ³CHAMADO: 284710 - Tratamentos para nova filial³±±
±±³               ³        ³ARUMA Teresina                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³07/07/16³Inclusao das novas filiais Cema Estancia e    ³±±
±±³               ³        ³Teresina, CHAMADO: 350681.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

USER FUNCTION CRWFAT06()

SetPrvt("cPerg,cQuery,nPag,nPagAnt,cNomeArq,aCampos,cIndex,aInd,nQtdTot")

Private _aCpoTRBSF4:= {	{ "CODIGO"  , "C" ,3 , 0},;
                        { "DUPLIC"  , "C" ,1 , 0}}

Private _aCpoTRBSZH:= {	{ "ESTDEST" , "C" ,2 , 0},;
                        { "ALIQICM" , "N" ,5 , 2}}

Private _aCpoTRBSA1:= {	{ "COD"     , "C" ,6 , 0},;
                        { "LOJA"    , "C" ,2 , 0},;
                        { "NREDUZ"  , "C" ,20, 0}}

Private _aCpoTSZR:=   { { "CODTAB"  , "C" ,3 , 0},;
                        { "CLIENTE" , "C" ,6 , 0},;
                        { "LOJACL"  , "C" ,2, 0 },;
                        { "DATADE"  , "D" ,8, 0 },;
                        { "DATAATE" , "D" ,8, 0 }}


*---------------------------------*
* Incluido por Marion em 13/04/07 *
*---------------------------------*
Private _aCpoDISSF4:= {	{ "CODIGO"  , "C" ,3 , 0},;
                        { "DUPLIC"  , "C" ,1 , 0}}

Private _aCpoDISSZH:= {	{ "ESTDEST" , "C" ,2 , 0},;
                        { "ALIQICM" , "N" ,5 , 2}}

Private _aCpoDISSA1:= {	{ "COD"     , "C" ,6 , 0},;
                        { "LOJA"    , "C" ,2 , 0},;
                        { "NREDUZ"  , "C" ,20, 0}}
*---------------------------------*

*---------------------------------*
* Incluido por Marion em 02/04/07 *
*---------------------------------*
Private _dDataDeCEA  := Ctod("00/00/00")
Private _dDataAteCEA := Ctod("00/00/00")
Private _cCodCliCEA  := ""
Private _cLojaCliCEA  := ""
Private _dDataDeARJ  := Ctod("00/00/00")
Private _dDataAteARJ := Ctod("00/00/00")
Private _dVencReb1 := Ctod("00/00/00") 
Private _dVencReb2 := Ctod("00/00/00")
Private _dVencReb3 := Ctod("00/00/00")
Private _dVencReb4 := Ctod("00/00/00")
Private _dVencOutr := Ctod("00/00/00")
Private _dVencCamb := Ctod("00/00/00")
Private _cCodCliARJ  := ""
Private _cLojaCliARJ  := ""
Private _cCodCli      := Space(06)
Private _cLojaCli     := Space(02)        
*---------------------------------*

*---------------------------------*
* Incluido por Marion em 13/04/07 *
*---------------------------------*
Private _dDataDeDIST  := Ctod("00/00/00")
Private _dDataAteDIST := Ctod("00/00/00")
Private _cCodCliDIST  := ""
Private _cLojaCliDIST := ""
*---------------------------------*

*------------------------------------------*
*Incluido por Marion em 16/01/09 - Projeto Aruma*
*------------------------------------------*
Private _dDataDeAru  := Ctod("00/00/00")
Private _dDataAteAru := Ctod("00/00/00")
Private _cCodCliAru  := ""
Private _cLojaCliAru := ""                     
Private _dDataDe := Ctod("00/00/00") 
Private _dDataAte := Ctod("00/00/00")
*------------------------------------------*

*---------------------------------------*
*Incluido por Marion em 09/03/09 - Latas 16oz*
*---------------------------------------*
Private _c16ozIni := GETMV('CE_16OZINI')
Private _c16ozFim := GETMV('CE_16OZFIM')
*---------------------------------------*
*------------------------------------------*
*Incluido por Alberto em 06/12/10 - Projeto Ponta Grossa
*------------------------------------------*
Private _dDataDePG  := Ctod("00/00/00")
Private _dDataAtePG := Ctod("00/00/00")
Private _cCodCliPG  := ""
Private _cLojaCliPG := ""                     
*------------------------------------------*

//Felipe - 09/10/13 - Projeto Teresina
Private _dDataDeTer  := Ctod("00/00/00")
Private _dDataAteTer := Ctod("00/00/00")
Private _cCodCliTer  := ""
Private _cLojaCliTer := ""                     

cPerg      := "FAT06     "
VldPerg()
cIndex     := ""
aInd       := {}
cNomeArq   := ""
aCampos    := {}
Linha      := 0
nOpcA      := 0
nPag       := 0
nPagAnt    := 0
_bQebra    := .T.
_bTcq      := .T.
MV_PAR01   := ""
MV_PAR02   := "" 
MV_PAR11   := ""
MV_PAR12   := ""
MV_PAR03   := 0
MV_PAR04   := 0
MV_PAR05   := 0
MV_PAR06   := 0
MV_PAR07   := 0
MV_PAR08   := 0
MV_PAR09   := 0
MV_PAR10   := 0


oDlg := oSend( MSDialog(), "New", 8, 10, 18, 63,"Relatorio Acerto Cambial",,,.F.,,,,,GetWndDefault(),.F.,,,.F.)
@ 20,18  SAY "Este relatorio tem como funcao, Imprimir o Relatorio de Acerto Cambial "
@ 30,18  SAY "        de acordo com a tabela de preco digitada nos parametros        "
@ 57,170 BMPBUTTON TYPE 05 ACTION (Pergunte("FAT06"))

bOk     := {||nOpcA := 1, oSend(oDlg, "End")}
bCancel := {||nOpcA := 0, oSend(oDlg, "End")}
bInit   := {|| EnchoiceBar(oDlg, bOk, bCancel) }

oSend( oDlg, "Activate",,,,.T.,,, bInit )

If nOpca == 0
	Return
EndIf

MsAguarde({|| FilFat06() },"Aguarde","Este processamento poderá levar alguns minutos...")

If _bTcq
  	DBSelectArea("TCQ")
	Dbcloseare()
	DBSelectArea("TCQ2")
	Dbcloseare()
	DBSelectArea("TCQ3")
	Dbcloseare()
	DBSelectArea("TCQ4")
	Dbcloseare()
  	DBSelectArea("TCQ5")
	Dbcloseare()
	DBSelectArea("TCQ6")
	Dbcloseare()
	DBSelectArea("TCQ7")
	Dbcloseare()
	DBSelectArea("TCQ8")
	Dbcloseare()

    //------------------------------------------------
    // Incluido por Marion em 16/01/09 - Projeto Aruma
    //------------------------------------------------
	DBSelectArea("TCQ9")
	Dbcloseare()
	DBSelectArea("TCQ10")
	Dbcloseare()
    //------------------------------------------------

    //------------------------------------------------
    // Incluido por Alberto em 06/12/10 - Projeto Ponta Grossa
    //------------------------------------------------
	DBSelectArea("TCQ11")
	Dbcloseare()
	DBSelectArea("TCQ12")
	Dbcloseare()
    //------------------------------------------------
    
    //Felipe - 09/10/13 - Projeto Teresina
	DBSelectArea("TCQ13")
	Dbcloseare()
	DBSelectArea("TCQ14")
	Dbcloseare()
    
    DBSelectArea("SZH33")
    Dbcloseare()
    DBSelectArea("TRBSZH")
    Dbcloseare()                   
	DBSelectArea("ACECAM")
	Use
	Ferase(cNomeArq+".DTC")         // Elimina arquivos de Trabalho
	Ferase(cNomeArq+OrdBagExt())    // Elimina arquivos de Trabalho
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ FilFat06 ³ Autor ³ Felipe                ³ Data ³07/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Filtra as NF para geracao do relatorio                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³02/01/07³      ³Nao sair nf complemento de preco(qtd <>0) ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FilFat06()

Local _lCliExc := .T.

*--------------------------------------*
* Incluido por J.Francisco em 14/06/10 *
*--------------------------------------*
_nTotQL12 := 0
_nTotQL16 := 0
_nTotQT12 := 0
_nTotQT16 := 0
*--------------------------------------*

//_nTotQL := 0
//_nTotQT := 0
_nValIcm  := 0
_nTotCIPL := 0
_nTotSIPL := 0
_nTotSIRL := 0
_nTotACL  := 0
_nTotCIPT := 0
_nTotSIPT := 0
_nTotSIRT := 0
_nTotACT  := 0
_TotFrete := 0
_TotGeral := 0

//Felipe - 21/03/13 - Ajuste do dbseek passando xFilial do SA1
dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SA1")
If SX2->X2_MODO == "C"
	_lCliExc := .F.
EndIf

DbSelectArea("SZR")
DbSetOrder(1)
//------------------------------------------------
// Incluido por Marion em 16/01/09 - Projeto Aruma
//------------------------------------------------
If !Empty(MV_PAR01) 
//------------------------------------------------
   If !DbSeek("02" + MV_PAR01)
      MsgStop("Tabela digitada nao encontrada em CBV")	
	  _bTcq := .F.
	  Return nil
   Else
       _cCodCli   := SZR->ZR_CLIENTE
	   _cLojaCli  := SZR->ZR_LOJACLI
	   If Substr(DTOS(SZR->ZR_DATAATE),5,2) <> Substr(DTOS(SZR->ZR_DATADE),5,2) .AND. Substr(DTOS(SZR->ZR_DATAATE),7,2) = "01"
	      _dDatade   := SZR->ZR_DATADE
		  _dDataAte  := LastDay(SZR->ZR_DATADE)
	   Else
	      _dDatade   := SZR->ZR_DATADE
		  _dDataAte  := SZR->ZR_DATAATE
	   EndIf
   EndIf
EndIf

*---------------------------------*
* Incluido por Marion em 02/04/07 *
*---------------------------------*
If !Empty(MV_PAR02) 
*---------------------------------*
   If !DbSeek("03" + MV_PAR02)
      MsgStop("Tabela digitada nao encontrada em ARJ")
	  _bTcq := .F.	
	  Return nil
   Else
      _cCodCliARJ   := SZR->ZR_CLIENTE
	  _cLojaCliARJ  := SZR->ZR_LOJACLI
	  If Substr(DTOS(SZR->ZR_DATAATE),5,2) <> Substr(DTOS(SZR->ZR_DATADE),5,2) .AND. Substr(DTOS(SZR->ZR_DATAATE),7,2) = "01"
	     _dDatadeARJ   := SZR->ZR_DATADE
		 _dDataAteARJ  := LastDay(SZR->ZR_DATADE)
	  Else
		 _dDatadeARJ   := SZR->ZR_DATADE
		 _dDataAteARJ  := SZR->ZR_DATAATE
	  EndIf
   EndIf                    
Endif   

*--------------------------------------------------------* 
* Incluido por Marion - 27/02/2007 - Tratamento para CEA *
*--------------------------------------------------------* 

//Gera Arq SZR330
If !Empty(MV_PAR11) 
   _cQuery  := "SELECT * FROM SZR010 WHERE ZR_FILIAL = '01' AND D_E_L_E_T_ <> '*'"
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SZR33", .F., .F. )
   _cTabAux := CriaTrab(_aCpoTSZR, .T.)
   dbUseArea(.T.,,_cTabAux,"TRBSZR",.F.)
   IndRegua("TRBSZR",_cTabAux,"CODTAB",,)   
   DbSelectArea("SZR33")
   DbGoTop()
   Do While !Eof()
      Reclock("TRBSZR",.T.)
      CODTAB  := SZR33->ZR_CODTAB
      CLIENTE := SZR33->ZR_CLIENTE
      LOJACL  := SZR33->ZR_LOJACLI
      DATADE  := CTOD(Substr(SZR33->ZR_DATADE,7,2) + "/" + Substr(SZR33->ZR_DATADE,5,2) + "/" + Substr(SZR33->ZR_DATADE,3,2))
      DATAATE := CTOD(Substr(SZR33->ZR_DATAATE,7,2) + "/" + Substr(SZR33->ZR_DATAATE,5,2) + "/" + Substr(SZR33->ZR_DATAATE,3,2))
      MsUnlock()
      DbSelectArea("SZR33")
      DbSkip()
   Enddo   
   DbSelectArea("TRBSZR")
   DbGoTop()
   If !DbSeek(MV_PAR11)
     _dDataDeCEA  := Ctod("00/00/00")
     _dDataAteCEA := Ctod("00/00/00")
     _cCodCliCEA   := ' '
     _cLojaCliCEA  := ' '
   Else
      _cCodCliCEA   := TRBSZR->CLIENTE
      _cLojaCliCEA  := TRBSZR->LOJACL
      If Substr(DTOC(TRBSZR->DATAATE),4,2) <> Substr(DTOC(TRBSZR->DATADE),4,2) .AND. Substr(DTOC(TRBSZR->DATAATE),1,2) = "01"
         _dDatadeCEA   := TRBSZR->DATADE
         _dDataAteCEA  := LastDay(TRBSZR->DATADE)
      Else
         _dDatadeCEA   := TRBSZR->DATADE
         _dDataAteCEA  := TRBSZR->DATAATE
      EndIf
   Endif
Endif   
*--------------------------------------------------------* 

*------------------------------------------------------------------* 
* Incluido por Marion - 13/04/2007 - Tratamento para DISTRIBUIDORA *
*------------------------------------------------------------------* 
//Gera Arq SZR090
If !Empty(MV_PAR12) 
   _cQuery  := "SELECT * FROM SZR090 WHERE ZR_FILIAL = '01' AND D_E_L_E_T_ <> '*'"
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SZR09", .F., .F. )
   _cTabAux := CriaTrab(_aCpoTSZR, .T.)
   dbUseArea(.T.,,_cTabAux,"DISSZR",.F.)
   IndRegua("DISSZR",_cTabAux,"CODTAB",,)   
   DbSelectArea("SZR09")
   DbGoTop()
   Do While !Eof()
      Reclock("DISSZR",.T.)
      CODTAB  := SZR09->ZR_CODTAB
      CLIENTE := SZR09->ZR_CLIENTE
      LOJACL  := SZR09->ZR_LOJACLI
      DATADE  := CTOD(Substr(SZR09->ZR_DATADE,7,2) + "/" + Substr(SZR09->ZR_DATADE,5,2) + "/" + Substr(SZR09->ZR_DATADE,3,2))
      DATAATE := CTOD(Substr(SZR09->ZR_DATAATE,7,2) + "/" + Substr(SZR09->ZR_DATAATE,5,2) + "/" + Substr(SZR09->ZR_DATAATE,3,2))
      MsUnlock()
      DbSelectArea("SZR09")
      DbSkip()
   Enddo   
   DbSelectArea("DISSZR")
   DbGoTop()
   If !DbSeek(MV_PAR12)
      _dDataDeDIST  := Ctod("00/00/00")
      _dDataAteDIST := Ctod("00/00/00")
      _cCodCliDIST  := ' '
	  _cLojaCliDIST := ' '
   Else
      _cCodCliDIST  := DISSZR->CLIENTE
	  _cLojaCliDIST := DISSZR->LOJACL
      If Substr(DTOC(DISSZR->DATAATE),4,2) <> Substr(DTOC(DISSZR->DATADE),4,2) .AND. Substr(DTOC(DISSZR->DATAATE),1,2) = "01"
	     _dDatadeDIST  := DISSZR->DATADE
	     _dDataAteDIST := LastDay(DISSZR->DATADE)
	  Else
	     _dDatadeDIST  := DISSZR->DATADE
	     _dDataAteDIST := DISSZR->DATAATE
	  EndIf
   Endif  
Endif
*--------------------------------------------------------* 


//------------------------------------------------
// Incluido por Marion em 16/01/09 - Projeto Aruma
//------------------------------------------------
//Gera Arq SZR030
If !Empty(MV_PAR13) 
   _cQuery  := "SELECT * FROM SZR030 WHERE ZR_FILIAL = '01' AND D_E_L_E_T_ <> '*'"
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SZR03", .F., .F. )
   _cTabAux := CriaTrab(_aCpoTSZR, .T.)
   dbUseArea(.T.,,_cTabAux,"ARUSZR",.F.)
   IndRegua("ARUSZR",_cTabAux,"CODTAB",,)   
   DbSelectArea("SZR03")
   DbGoTop()
   Do While !Eof()
      Reclock("ARUSZR",.T.)
      CODTAB  := SZR03->ZR_CODTAB
      CLIENTE := SZR03->ZR_CLIENTE
      LOJACL  := SZR03->ZR_LOJACLI
      DATADE  := CTOD(Substr(SZR03->ZR_DATADE,7,2) + "/" + Substr(SZR03->ZR_DATADE,5,2) + "/" + Substr(SZR03->ZR_DATADE,3,2))
      DATAATE := CTOD(Substr(SZR03->ZR_DATAATE,7,2) + "/" + Substr(SZR03->ZR_DATAATE,5,2) + "/" + Substr(SZR03->ZR_DATAATE,3,2))
      MsUnlock()
      DbSelectArea("SZR03")
      DbSkip()
   Enddo   
   DbSelectArea("ARUSZR")
   DbGoTop()
   If !DbSeek(MV_PAR13)
      _dDataDeARU  := Ctod("00/00/00")
      _dDataAteARU := Ctod("00/00/00")
      _cCodCliARU  := ' '
	  _cLojaCliARU := ' '
   Else
      _cCodCliARU  := ARUSZR->CLIENTE
	  _cLojaCliARU := ARUSZR->LOJACL
      _cCodCli     := ARUSZR->CLIENTE
      _cLojaCli    := ARUSZR->LOJACL
      If Substr(DTOC(ARUSZR->DATAATE),4,2) <> Substr(DTOC(ARUSZR->DATADE),4,2) .AND. Substr(DTOC(ARUSZR->DATAATE),1,2) = "01"
	     _dDatadeARU  := ARUSZR->DATADE
	     _dDataAteARU := LastDay(ARUSZR->DATADE)
	  Else
	     _dDatadeARU  := ARUSZR->DATADE
	     _dDataAteARU := ARUSZR->DATAATE
	  EndIf
   Endif  
Endif
//------------------------------------------------

//------------------------------------------------
// Incluido por Alberto em 06/12/10 - Projeto Ponta Grossa
//------------------------------------------------
//Gera Arq SZR030
If !Empty(MV_PAR23) 
   _cQuery  := "SELECT * FROM SZR010 WHERE ZR_FILIAL = '04' AND D_E_L_E_T_ <> '*'"
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SZR0104", .F., .F. )
   _cTabAux := CriaTrab(_aCpoTSZR, .T.)
   dbUseArea(.T.,,_cTabAux,"PGSZR",.F.)
   IndRegua("PGSZR",_cTabAux,"CODTAB",,)   
   DbSelectArea("SZR0104")
   DbGoTop()
   Do While !Eof()
      Reclock("PGSZR",.T.)
      CODTAB  := SZR0104->ZR_CODTAB
      CLIENTE := SZR0104->ZR_CLIENTE
      LOJACL  := SZR0104->ZR_LOJACLI
      DATADE  := CTOD(Substr(SZR0104->ZR_DATADE,7,2) + "/" + Substr(SZR0104->ZR_DATADE,5,2) + "/" + Substr(SZR0104->ZR_DATADE,3,2))
      DATAATE := CTOD(Substr(SZR0104->ZR_DATAATE,7,2) + "/" + Substr(SZR0104->ZR_DATAATE,5,2) + "/" + Substr(SZR0104->ZR_DATAATE,3,2))
      MsUnlock()
      DbSelectArea("SZR0104")
      DbSkip()
   Enddo   
   DbSelectArea("PGSZR")
   DbGoTop()
   If !DbSeek(MV_PAR23)
      _dDataDePG  := Ctod("00/00/00")
      _dDataAtePG := Ctod("00/00/00")
      _cCodCliPG  := ' '
	  _cLojaCliPG := ' '
   Else
      _cCodCliPG  := PGSZR->CLIENTE
	  _cLojaCliPG := PGSZR->LOJACL
      _cCodCli    := PGSZR->CLIENTE
      _cLojaCli   := PGSZR->LOJACL
      If Substr(DTOC(PGSZR->DATAATE),4,2) <> Substr(DTOC(PGSZR->DATADE),4,2) .AND. Substr(DTOC(PGSZR->DATAATE),1,2) = "01"
	     _dDatadePG  := PGSZR->DATADE
	     _dDataAtePG := LastDay(PGSZR->DATADE)
	  Else
	     _dDatadePG  := PGSZR->DATADE
	     _dDataAtePG := PGSZR->DATAATE
	  EndIf
   Endif  
Endif
//------------------------------------------------

//Felipe - 09/10/13 - Projeto Teresina
If !Empty(MV_PAR24) 
   _cQuery  := "SELECT * FROM SZR030 WHERE ZR_FILIAL = '03' AND D_E_L_E_T_ <> '*'"
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SZR0301", .F., .F. )
   _cTabAux := CriaTrab(_aCpoTSZR, .T.)
   dbUseArea(.T.,,_cTabAux,"TERSZR",.F.)
   IndRegua("TERSZR",_cTabAux,"CODTAB",,)   
   DbSelectArea("SZR0301")
   DbGoTop()
   Do While !Eof()
      Reclock("TERSZR",.T.)
      CODTAB  := SZR0301->ZR_CODTAB
      CLIENTE := SZR0301->ZR_CLIENTE
      LOJACL  := SZR0301->ZR_LOJACLI
      DATADE  := CTOD(Substr(SZR0301->ZR_DATADE,7,2) + "/" + Substr(SZR0301->ZR_DATADE,5,2) + "/" + Substr(SZR0301->ZR_DATADE,3,2))
      DATAATE := CTOD(Substr(SZR0301->ZR_DATAATE,7,2) + "/" + Substr(SZR0301->ZR_DATAATE,5,2) + "/" + Substr(SZR0301->ZR_DATAATE,3,2))
      MsUnlock()
      DbSelectArea("SZR030101")
      DbSkip()
   Enddo   
   DbSelectArea("TERSZR")
   DbGoTop()
   If !DbSeek(MV_PAR13)
      _dDataDeTer  := Ctod("00/00/00")
      _dDataAteTer := Ctod("00/00/00")
      _cCodCliTer  := ' '
	  _cLojaCliTer := ' '
   Else
      _cCodCliTer  := TERSZR->CLIENTE
      _cLojaCliTer := TERSZR->LOJACL
      _cCodCli     := TERSZR->CLIENTE
      _cLojaCli    := TERSZR->LOJACL
      If Substr(DTOC(TERSZR->DATAATE),4,2) <> Substr(DTOC(TERSZR->DATADE),4,2) .AND. Substr(DTOC(TERSZR->DATAATE),1,2) = "01"
	     _dDatadeTer  := TERSZR->DATADE
	     _dDataAteTer := LastDay(TERSZR->DATADE)
	  Else
	     _dDatadeTer  := TERSZR->DATADE
	     _dDataAteTer := TERSZR->DATAATE
	  EndIf
   Endif  
Endif

*--------------------------------------------------------------* 
* Alterado por Cristiane - 02/01/2007                          *
*--------------------------------------------------------------*
cQuery  := "SELECT * "
cQuery  += "FROM SD2"+SUBSTR(cnumemp,1,2)+"0 "
cQuery  += "WHERE D2_FILIAL = '02' AND "      
cQuery  += "D2_EMISSAO BETWEEN '"+DTOS(_dDataDe)+"' AND '"+DTOS(_dDataAte)+"' AND "
cQuery  += "D2_CLIENTE = '" + _cCodCli + "' AND D2_LOJA = '" + _cLojaCli + "' AND "
*------------------
*Alberto - 01/11/07
*------------------
*---------------------------------------*
*Alterado por Marion em 09/03/09 - Latas 16oz*
*---------------------------------------*
cQuery  += "(D2_COD BETWEEN '402090000000000' AND '402091999999999' OR D2_COD BETWEEN '" + _c16ozIni + "' AND '" + _c16ozIni + "' OR D2_COD BETWEEN '402100000000000' AND '402199999999999' OR D2_COD BETWEEN '452100000000000' AND '452199999999999'  OR D2_COD BETWEEN '432000000000000' AND '432099999999999') AND "
*---------------------------------------*
*------------------                          
cQuery  += "D_E_L_E_T_ <> '*' AND D2_QUANT<>0 "
cQuery  += "ORDER BY D2_COD,D2_DOC"
cQuery  := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F.)

cQuery  := "SELECT * "
cQuery  += "FROM SD1"+SUBSTR(cnumemp,1,2)+"0 "
*--------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 05/01/2010                      *
*--------------------------------------------------------------*
If cnumemp == '0301'
	cQuery  += "WHERE D1_FILIAL = '01' AND D1_TIPO = 'D' AND "	
Elseif cnumemp == '0104' // Alberto - 06/12/10- Projeto Ponta Grossa
	cQuery  += "WHERE D1_FILIAL = '04' AND D1_TIPO = 'D' AND "	
Elseif cnumemp == '0303' // Felipe - 09/10/13 - Projeto Teresina
	cQuery  += "WHERE D1_FILIAL = '03' AND D1_TIPO = 'D' AND "	
Else
	cQuery  += "WHERE D1_FILIAL = '02' AND D1_TIPO = 'D' AND "	
EndIf
*--------------------------------------------------------------*
cQuery  += "D1_DTDIGIT BETWEEN '"+DTOS(_dDataDe)+"' AND '"+DTOS(_dDataAte)+"' AND "
cQuery  += "D1_FORNECE = '" + _cCodCli + "' AND D1_LOJA = '" + _cLojaCli + "' AND "
*------------------
*Alberto - 01/11/07
*------------------
*---------------------------------------*
*Alterado por Marion em 09/03/09 - Latas 16oz*
*---------------------------------------*
cQuery  += "(D1_COD BETWEEN '402090000000000' AND '402091999999999' OR D1_COD BETWEEN '" + _c16ozIni + "' AND '" + _c16ozIni + "' OR D1_COD BETWEEN '402100000000000' AND '402199999999999' OR D1_COD BETWEEN '452100000000000' AND '452199999999999'  OR D1_COD BETWEEN '432000000000000' AND '432099999999999') AND "
*---------------------------------------*
*------------------
cQuery  += "D_E_L_E_T_ <> '*' AND D1_QUANT<>0 "
cQuery  := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ2", .F.)

cQuery  := "SELECT * "
cQuery  += "FROM SD2"+SUBSTR(cnumemp,1,2)+"0 "
cQuery  += "WHERE D2_FILIAL = '03' AND "
cQuery  += "D2_EMISSAO BETWEEN '"+DTOS(_dDataDeARJ)+"' AND '"+DTOS(_dDataAteARJ)+"' AND "
cQuery  += "D2_CLIENTE = '" + _cCodCliARJ + "' AND D2_LOJA = '" + _cLojaCliARJ + "' AND "
//----------------------------------
//Alterado por Luis Alberto 05/07/07
//----------------------------------
cQuery  += "D2_COD BETWEEN '403100000000000' AND '433199999999999' AND "
//----------------------------------
cQuery  += "D_E_L_E_T_ <> '*' AND D2_QUANT<>0 "
cQuery  += "ORDER BY D2_COD,D2_DOC"
cQuery  := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ3", .F.)

cQuery  := "SELECT * "
cQuery  += "FROM SD1"+SUBSTR(cnumemp,1,2)+"0 "
cQuery  += "WHERE D1_FILIAL = '03' AND D1_TIPO = 'D' AND "
cQuery  += "D1_DTDIGIT BETWEEN '"+DTOS(_dDataDeARJ)+"' AND '"+DTOS(_dDataAteARJ)+"' AND "
cQuery  += "D1_FORNECE = '" + _cCodCliARJ + "' AND D1_LOJA = '" + _cLojaCliARJ + "' AND "
//----------------------------------
//Alterado por Luis Alberto 05/07/07
//----------------------------------
cQuery  += "D1_COD BETWEEN '403100000000000' AND '433199999999999' AND "
//----------------------------------
cQuery  += "D_E_L_E_T_ <> '*' AND D1_QUANT<>0"
cQuery  := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ4", .F.)
*--------------------------------------------------------------*

*--------------------------------------------------------* 
* Incluido por Marion - 27/02/2007 - Tratamento para CEA *
*--------------------------------------------------------* 
cQuery  := "SELECT * "
cQuery  += "FROM SD2010 "
cQuery  += "WHERE D2_FILIAL = '01' AND "
cQuery  += "D2_EMISSAO BETWEEN '"+DTOS(_dDataDeCEA)+"' AND '"+DTOS(_dDataAteCEA)+"' AND "
cQuery  += "D2_CLIENTE = '" + _cCodCliCEA + "' AND D2_LOJA = '" + _cLojaCliCEA + "' AND "
//----------------------------------
//Alterado por Luis Alberto 05/07/07
//----------------------------------
cQuery  += "D2_COD BETWEEN '403100000000000' AND '433199999999999' AND "
//----------------------------------
cQuery  += "D_E_L_E_T_ <> '*' AND D2_QUANT<>0 "
cQuery  += "ORDER BY D2_COD,D2_DOC"
cQuery  := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ5", .F.)

cQuery  := "SELECT * "
cQuery  += "FROM SD1010 "
cQuery  += "WHERE D1_FILIAL = '01' AND D1_TIPO = 'D' AND "
cQuery  += "D1_DTDIGIT BETWEEN '"+DTOS(_dDataDeCEA)+"' AND '"+DTOS(_dDataAteCEA)+"' AND "
cQuery  += "D1_FORNECE = '" + _cCodCliCEA + "' AND D1_LOJA = '" + _cLojaCliCEA + "' AND "
//----------------------------------
//Alterado por Luis Alberto 05/07/07
//----------------------------------
cQuery  += "D1_COD BETWEEN '403100000000000' AND '433199999999999' AND "
//----------------------------------
cQuery  += "D_E_L_E_T_ <> '*' AND D1_QUANT<>0"
cQuery  := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ6", .F.)
*--------------------------------------------------------------*

*------------------------------------------------------------------* 
* Incluido por Marion - 13/04/2007 - Tratamento para DISTRIBUIDORA *
*------------------------------------------------------------------* 
cQuery  := "SELECT * "
cQuery  += "FROM SD2090 "
cQuery  += "WHERE D2_FILIAL = '01' AND "
cQuery  += "D2_EMISSAO BETWEEN '"+DTOS(_dDataDeDIST)+"' AND '"+DTOS(_dDataAteDIST)+"' AND "
cQuery  += "D2_CLIENTE = '" + _cCodCliDIST + "' AND D2_LOJA = '" + _cLojaCliDIST + "' AND "
//----------------------------------
//Alterado por Luis Alberto 05/07/07
//----------------------------------
cQuery  += "D2_COD BETWEEN '403100000000000' AND '433199999999999' AND "
//----------------------------------
cQuery  += "D_E_L_E_T_ <> '*' AND D2_QUANT<>0 "
cQuery  += "ORDER BY D2_COD,D2_DOC"
cQuery  := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ7", .F.)

cQuery  := "SELECT * "
cQuery  += "FROM SD1090 "
cQuery  += "WHERE D1_FILIAL = '01' AND D1_TIPO = 'D' AND "
cQuery  += "D1_DTDIGIT BETWEEN '"+DTOS(_dDataDeDIST)+"' AND '"+DTOS(_dDataAteDIST)+"' AND "
cQuery  += "D1_FORNECE = '" + _cCodCliDIST + "' AND D1_LOJA = '" + _cLojaCliDIST + "' AND "
//----------------------------------
//Alterado por Luis Alberto 05/07/07
//----------------------------------
cQuery  += "D1_COD BETWEEN '403100000000000' AND '433199999999999' AND "
//----------------------------------
cQuery  += "D_E_L_E_T_ <> '*' AND D1_QUANT<>0"
cQuery  := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ8", .F.)
*--------------------------------------------------------------*

//------------------------------------------------
// Incluido por Marion em 16/01/09 - Projeto Aruma
//------------------------------------------------
cQuery  := "SELECT * "
cQuery  += "FROM SD2030 "
cQuery  += "WHERE D2_FILIAL = '01' AND "
cQuery  += "D2_EMISSAO BETWEEN '"+DTOS(_dDataDeARU)+"' AND '"+DTOS(_dDataAteARU)+"' AND "
cQuery  += "D2_CLIENTE = '" + _cCodCliARU + "' AND D2_LOJA = '" + _cLojaCliARU + "' AND "
*---------------------------------------*
*Alterado por Marion em 09/03/09 - Latas 16oz*
*---------------------------------------*
cQuery  += "(D2_COD BETWEEN '402090000000000' AND '402091999999999' OR D2_COD BETWEEN '" + _c16ozIni + "' AND '" + _c16ozIni + "' OR D2_COD BETWEEN '402100000000000' AND '402199999999999' OR D2_COD BETWEEN '452100000000000' AND '452199999999999'  OR D2_COD BETWEEN '432000000000000' AND '432099999999999') AND "
*---------------------------------------*
cQuery  += "D_E_L_E_T_ <> '*' AND D2_QUANT<>0 "
cQuery  += "ORDER BY D2_COD,D2_DOC"
cQuery  := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ9", .F.)

cQuery  := "SELECT * "
cQuery  += "FROM SD1030 "
cQuery  += "WHERE D1_FILIAL = '01' AND D1_TIPO = 'D' AND "
cQuery  += "D1_DTDIGIT BETWEEN '"+DTOS(_dDataDeARU)+"' AND '"+DTOS(_dDataAteARU)+"' AND "
cQuery  += "D1_FORNECE = '" + _cCodCliARU + "' AND D1_LOJA = '" + _cLojaCliARU + "' AND "
*--------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 05/01/2010                      *
*--------------------------------------------------------------*
If cnumemp == '0301'
	cQuery  += "(D1_COD BETWEEN '402090000000000' AND '402091999999999' OR D1_COD BETWEEN '" + _c16ozIni + "' AND '" + _c16ozIni + "' OR D1_COD BETWEEN '402100000000000' AND '402199999999999' OR D1_COD BETWEEN '452100000000000' AND '452199999999999'  OR D1_COD BETWEEN '432000000000000' AND '432099999999999') AND "
Else
	cQuery  += "D1_COD BETWEEN '403100000000000' AND '433199999999999' AND "
EndIf
*--------------------------------------------------------------*

cQuery  += "D_E_L_E_T_ <> '*' AND D1_QUANT<>0"
cQuery  := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ10", .F.)
//------------------------------------------------

//--------------------------------------------------------
// Incluido por Alberto em 06/12/10 - Projeto Ponta Grossa
//--------------------------------------------------------
cQuery  := "SELECT * "
cQuery  += "FROM SD2010 "
cQuery  += "WHERE D2_FILIAL = '04' AND "
cQuery  += "D2_EMISSAO BETWEEN '"+DTOS(_dDataDePG)+"' AND '"+DTOS(_dDataAtePG)+"' AND "
cQuery  += "D2_CLIENTE = '" + _cCodCliPG + "' AND D2_LOJA = '" + _cLojaCliPG + "' AND "
*---------------------------------------*
*Alterado por Marion em 09/03/09 - Latas 16oz*
*---------------------------------------*
cQuery  += "(D2_COD BETWEEN '402090000000000' AND '402091999999999' OR D2_COD BETWEEN '" + _c16ozIni + "' AND '" + _c16ozIni + "' OR D2_COD BETWEEN '402100000000000' AND '402199999999999' OR D2_COD BETWEEN '452100000000000' AND '452199999999999'  OR D2_COD BETWEEN '432000000000000' AND '432099999999999') AND "
*---------------------------------------*
cQuery  += "D_E_L_E_T_ <> '*' AND D2_QUANT<>0 "
cQuery  += "ORDER BY D2_COD,D2_DOC"
cQuery  := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ11", .F.)

cQuery  := "SELECT * "
cQuery  += "FROM SD1010 "
cQuery  += "WHERE D1_FILIAL = '04' AND D1_TIPO = 'D' AND "
cQuery  += "D1_DTDIGIT BETWEEN '"+DTOS(_dDataDePG)+"' AND '"+DTOS(_dDataAtePG)+"' AND "
cQuery  += "D1_FORNECE = '" + _cCodCliPG + "' AND D1_LOJA = '" + _cLojaCliPG + "' AND "
*--------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 05/01/2010                      *
*--------------------------------------------------------------*
If cnumemp == '0104'
	cQuery  += "(D1_COD BETWEEN '402090000000000' AND '402091999999999' OR D1_COD BETWEEN '" + _c16ozIni + "' AND '" + _c16ozIni + "' OR D1_COD BETWEEN '402100000000000' AND '402199999999999' OR D1_COD BETWEEN '452100000000000' AND '452199999999999'  OR D1_COD BETWEEN '432000000000000' AND '432099999999999') AND "
Else
	cQuery  += "D1_COD BETWEEN '403100000000000' AND '433199999999999' AND "
EndIf
*--------------------------------------------------------------*

cQuery  += "D_E_L_E_T_ <> '*' AND D1_QUANT<>0"
cQuery  := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ12", .F.)
//------------------------------------------------

//Felipe - 09/10/13 - Projeto Teresina
cQuery  := "SELECT * "
cQuery  += "FROM SD2030 "
cQuery  += "WHERE D2_FILIAL = '03' AND "
cQuery  += "D2_EMISSAO BETWEEN '"+DTOS(_dDataDeTer)+"' AND '"+DTOS(_dDataAteTer)+"' AND "
cQuery  += "D2_CLIENTE = '" + _cCodCliTer + "' AND D2_LOJA = '" + _cLojaCliTer + "' AND "
cQuery  += "(D2_COD BETWEEN '402090000000000' AND '402091999999999' OR D2_COD BETWEEN '" + _c16ozIni + "' AND '" + _c16ozIni + "' OR D2_COD BETWEEN '402100000000000' AND '402199999999999' OR D2_COD BETWEEN '452100000000000' AND '452199999999999'  OR D2_COD BETWEEN '432000000000000' AND '432099999999999') AND "
cQuery  += "D_E_L_E_T_ <> '*' AND D2_QUANT<>0 "
cQuery  += "ORDER BY D2_COD,D2_DOC"
cQuery  := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ13", .F.)

cQuery  := "SELECT * "
cQuery  += "FROM SD1030 "
cQuery  += "WHERE D1_FILIAL = '03' AND D1_TIPO = 'D' AND "
cQuery  += "D1_DTDIGIT BETWEEN '"+DTOS(_dDataDeTer)+"' AND '"+DTOS(_dDataAteTer)+"' AND "
cQuery  += "D1_FORNECE = '" + _cCodCliTer + "' AND D1_LOJA = '" + _cLojaCliTer + "' AND "
If cnumemp == '0304'
	cQuery  += "(D1_COD BETWEEN '402090000000000' AND '402091999999999' OR D1_COD BETWEEN '" + _c16ozIni + "' AND '" + _c16ozIni + "' OR D1_COD BETWEEN '402100000000000' AND '402199999999999' OR D1_COD BETWEEN '452100000000000' AND '452199999999999'  OR D1_COD BETWEEN '432000000000000' AND '432099999999999') AND "
Else
	cQuery  += "D1_COD BETWEEN '403100000000000' AND '433199999999999' AND "
EndIf
cQuery  += "D_E_L_E_T_ <> '*' AND D1_QUANT<>0"
cQuery  := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ14", .F.)

// LUIZ CESAR - 07/04/2009 - Correcao do Arquivo de trabalho
cNomeArq := ""
aCampos  := {}
AADD(aCampos, { "FILIAL"  , "C",02,0})
AADD(aCampos, { "TIPO"    , "C",1,0})    //L-LATA T-TAMPA
AADD(aCampos, { "CODPRO"  , "C",15,0})
AADD(aCampos, { "GRUPO"   , "C",04,0})
AADD(aCampos, { "CODCLI"  , "C",06,0})
AADD(aCampos, { "LOJACLI" , "C",03,0})
AADD(aCampos, { "DESCLI"  , "C",30,0})
AADD(aCampos, { "NUMNF"   , "C",09,0})
AADD(aCampos, { "EMISSAO" , "C",08,0})
AADD(aCampos, { "QUANT"   , "N",14,4})
AADD(aCampos, { "TOTBRUTO", "N",15,4})
AADD(aCampos, { "TOTLIQ"  , "N",15,4})
AADD(aCampos, { "TOTREAL" , "N",15,4})
AADD(aCampos, { "ACCAMBI" , "N",15,4})
cNomeArq := CriaTrab(aCampos)
dbUseArea( .T.,, cNomeArq, "ACECAM", .F. , .F. )

IndRegua("ACECAM",cNomeArq,"FILIAL+TIPO+CODPRO+NUMNF",,,"Selecionando Registros...")

//SAIDA LATA OU TAMPA CBV
DBSelectArea("TCQ")
DBGotop()
While !Eof()
	
	//Nao imprime NF de remessa
	DbSelectArea("SF4")
	DbSetOrder(1)
	//DbSeek("01"+TCQ->D2_TES) 
	DbSeek("02"+TCQ->D2_TES)
	If SF4->F4_DUPLIC <> "S"
		DBSelectArea("TCQ")
		DbSkip()
		Loop
	EndIf  

*--------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 01/07/2010                      *
*--------------------------------------------------------------*
	//Desconsiderar registros de outras tabelas de Preço
	DbSelectArea("SZS")
	DbSetOrder(1)
	If !DbSeek("02"+ALLTRIM(MV_PAR01)+ALLTRIM(TCQ->D2_COD))
		DBSelectArea("TCQ")
		DbSkip()
		Loop
	EndIf	  	
*--------------------------------------------------------------*	
	//Calcula ICMS na NF de fat. consignado onde o mesmo e zero
	If TCQ->D2_VALICM = 0
		DbSelectArea("SZH")
		DbSetOrder(1)
		//DbSeek("01"+TCQ->D2_EST) 
		DbSeek("02"+TCQ->D2_EST)
		_nValIcm := TCQ->D2_TOTAL * (SZH->ZH_ALIQICM/100)
	EndIf
	                    
	//------------------------------------------------
    // Alterado por Marion em 16/01/09 - Projeto Aruma
    //------------------------------------------------
    // Alterado por Alberto em 06/12/10 - Projeto Ponta Grossa
    If SM0->M0_CODIGO+SM0->M0_CODFIL $ '0301/0104/0303/0105/0106' // Ricardo Lima - 07/07/16
       DbSelectArea("SA1")
	   DbSetOrder(1)
	   DbSeek(xFilial("SA1")+TCQ->D2_CLIENTE+TCQ->D2_LOJA)
	Else
	//------------------------------------------------
       DbSelectArea("SA1")
	   DbSetOrder(1)
	   DbSeek("02"+TCQ->D2_CLIENTE+TCQ->D2_LOJA)
    Endif
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	//DbSeek("01"+TCQ->D2_COD) 
	DbSeek("02"+TCQ->D2_COD)
	
	DbSelectArea("ACECAM")
	Reclock("ACECAM",.T.)
	
	FILIAL   := TCQ->D2_FILIAL

    *---------------------------------------*
    *Alterado por Marion em 09/03/09 - Latas 16oz*
    *---------------------------------------*
    IF TCQ->D2_COD < '402100000000000' .OR. (TCQ->D2_COD >= _c16ozIni .and. TCQ->D2_COD <= _c16ozFim) .OR. (TCQ->D2_COD >'432000000000000' .AND.TCQ->D2_COD <'432099999999999')
    *---------------------------------------*
	   TIPO   := "L"
	ELSE
	   TIPO   := "T"
	ENDIF
 
	CODPRO   := TCQ->D2_COD
	GRUPO    := TCQ->D2_GRUPO
	CODCLI   := TCQ->D2_CLIENTE
	DESCLI   := SUBSTR(SA1->A1_NREDUZ,1,15)
	NUMNF    := TCQ->D2_DOC
	EMISSAO  := TCQ->D2_EMISSAO
	QUANT    := TCQ->D2_QUANT
	TOTBRUTO := TCQ->D2_TOTAL  //SEM IPI
	If TCQ->D2_VALICM = 0
		TOTLIQ   := TCQ->D2_TOTAL  - _nValIcm       - TCQ->D2_VALIMP5 -TCQ->D2_VALIMP6 //TOTAL - ICMS - PIS - COFINS
	Else
		TOTLIQ   := TCQ->D2_TOTAL  - TCQ->D2_VALICM - TCQ->D2_VALIMP5 -TCQ->D2_VALIMP6 //TOTAL - ICMS - PIS - COFINS
	EndIf
	
	//Grava o total real de acordo com o tipo do produto
	If ALLTRIM(TCQ->D2_GRUPO) $ "PA01/PA11"
		TOTREAL := (MV_PAR04 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ->D2_GRUPO) $ "PA02/PA12"
		TOTREAL := (MV_PAR03 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ->D2_GRUPO) $ "PA03/PA04/PA05/PA06/PA13/PA14"
		TOTREAL := (MV_PAR05 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ->D2_GRUPO) $ "PA21/PA23/PA31/PA33"
		TOTREAL := (MV_PAR06 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ->D2_GRUPO) $ "PA22/PA24/PA32/PA34"
		TOTREAL := (MV_PAR07 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ->D2_GRUPO) $ "PA25/PA35"
		TOTREAL := (MV_PAR08 * MV_PAR09) * ACECAM->QUANT
    //----------------------------------------------------------                                                  
	// Alterado por Marion em 02/02/09 - Projeto Aruma Latas 473
    //----------------------------------------------------------                                                  				
	ElseIf ALLTRIM(TCQ->D2_GRUPO) $ "PA15"                                                                                             
		TOTREAL := (MV_PAR14 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ->D2_GRUPO) $ "PA16"                                                                                             
		TOTREAL := (MV_PAR17 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ->D2_GRUPO) $ "PA17/PA18"                                                                                             
		TOTREAL := (MV_PAR20 * MV_PAR09) * ACECAM->QUANT
*--------------------------------------------------*
* Alterado por Allan Bonfim - 30/06/2010           *
*--------------------------------------------------*
	ElseIf ALLTRIM(TCQ->D2_GRUPO) $ "PA36/PA19"         
*--------------------------------------------------*	                                                                                    
		TOTREAL := (MV_PAR15 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ->D2_GRUPO) $ "PA37"                                                                                             
		TOTREAL := (MV_PAR16 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ->D2_GRUPO) $ "PA38"                                                                                             
		TOTREAL := (MV_PAR18 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ->D2_GRUPO) $ "PA39"                                                                                             
		TOTREAL := (MV_PAR19 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ->D2_GRUPO) $ "PA40/PA42"                                                                                             
		TOTREAL := (MV_PAR21 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ->D2_GRUPO) $ "PA41/PA43"                                                                                             
		TOTREAL := (MV_PAR22 * MV_PAR09) * ACECAM->QUANT
    //------------------------------------------------                                                  			
	Else
		TOTREAL := 0
	EndIf
	//Grava o acerto cambial
	ACCAMBI := TOTREAL -  TOTLIQ
	MsUnlock()
	
	DBSelectArea("TCQ")
	DBSkip()
	
End

//ENTRADA LATA OU TAMPA CBV
DBSelectArea("TCQ2")
DBGotop()
While !Eof()       

*--------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 01/07/2010                      *
*--------------------------------------------------------------*
	//Desconsiderar registros de outras tabelas de Preço
	DbSelectArea("SZS")
	DbSetOrder(1)
	If !DbSeek("02"+ALLTRIM(MV_PAR01)+ALLTRIM(TCQ2->D1_COD))
		DBSelectArea("TCQ2")
		DbSkip()
		Loop
	EndIf
*--------------------------------------------------------------*		

	DbSelectArea("SB1")
	DbSetOrder(1)
	//DbSeek("01"+TCQ2->D1_COD) 
	DbSeek("02"+TCQ2->D1_COD)
	
	DbSelectArea("ACECAM")
	Reclock("ACECAM",.T.)
	FILIAL   := TCQ2->D1_FILIAL
    
    *---------------------------------------*
    *Alterado por Marion em 09/03/09 - Latas 16oz*
    *---------------------------------------*
    IF TCQ2->D1_COD < '402100000000000' .OR. (TCQ2->D1_COD >= _c16ozIni .and. TCQ2->D1_COD <= _c16ozFim) .OR. (TCQ2->D1_COD >'432000000000000' .AND.TCQ2->D1_COD <'432099999999999')
    *---------------------------------------*
	   TIPO   := "L"
	ELSE
	   TIPO   := "T"
	ENDIF
	CODPRO   := TCQ2->D1_COD
	GRUPO    := TCQ2->D1_GRUPO
	NUMNF    := TCQ2->D1_DOC
	EMISSAO  := TCQ2->D1_DTDIGIT
	QUANT    := TCQ2->D1_QUANT * -1
	TOTBRUTO := TCQ2->D1_TOTAL * -1//SEM IPI
	TOTLIQ   := (TCQ2->D1_TOTAL  - TCQ2->D1_VALICM - TCQ2->D1_VALIMP5 -TCQ2->D1_VALIMP6) * -1 //TOTAL - ICMS - PIS - COFINS
	
	//Grava o total real de acordo com o tipo do produto
	If ALLTRIM(TCQ2->D1_GRUPO) $ "PA01/PA11"
		TOTREAL := (MV_PAR04 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ2->D1_GRUPO) $ "PA02/PA12"
		TOTREAL := (MV_PAR03 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ2->D1_GRUPO) $ "PA03/PA04/PA05/PA06/PA13/PA14"
		TOTREAL := (MV_PAR05 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ2->D1_GRUPO) $ "PA21/PA23/PA31/PA33"
		TOTREAL := (MV_PAR06 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ2->D1_GRUPO) $ "PA22/PA24/PA32/PA34"
		TOTREAL := (MV_PAR07 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ2->D1_GRUPO) $ "PA25/PA35"
		TOTREAL := (MV_PAR08 * MV_PAR09) * ACECAM->QUANT
    //----------------------------------------------------------                                                  
	// Alterado por Marion em 02/02/09 - Projeto Aruma Latas 473
    //----------------------------------------------------------                                                  				
	ElseIf ALLTRIM(TCQ2->D1_GRUPO) $ "PA15"                                                                                             
		TOTREAL := (MV_PAR14 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ2->D1_GRUPO) $ "PA16"                                                                                             
		TOTREAL := (MV_PAR17 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ2->D1_GRUPO) $ "PA17/PA18"                                                                                             
		TOTREAL := (MV_PAR20 * MV_PAR09) * ACECAM->QUANT  
*--------------------------------------------------*
* Alterado por Allan Bonfim - 30/06/2010           *
*--------------------------------------------------*
	ElseIf ALLTRIM(TCQ2->D1_GRUPO) $ "PA36/PA19"       
*--------------------------------------------------*	                                                                                      
		TOTREAL := (MV_PAR15 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ2->D1_GRUPO) $ "PA37"                                                                                             
		TOTREAL := (MV_PAR16 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ2->D1_GRUPO) $ "PA38"                                                                                             
		TOTREAL := (MV_PAR18 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ2->D1_GRUPO) $ "PA39"                                                                                             
		TOTREAL := (MV_PAR19 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ2->D1_GRUPO) $ "PA40/PA42"                                                                                             
		TOTREAL := (MV_PAR21 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ2->D1_GRUPO) $ "PA41/PA43"                                                                                             
		TOTREAL := (MV_PAR22 * MV_PAR09) * ACECAM->QUANT
    //------------------------------------------------                                                  			
	Else
		TOTREAL := 0
	EndIf
	
	//Grava o acerto cambial
	ACCAMBI := TOTREAL -  TOTLIQ
	MsUnlock()
	
	DBSelectArea("TCQ2")
	DBSkip()
	
End

//SAIDA TAMPA ARJ
DBSelectArea("TCQ3")
DBGotop()
While !Eof()
	              
	//Nao imprime NF de remessa
	DbSelectArea("SF4")
	DbSetOrder(1)
	//DbSeek("02"+TCQ3->D2_TES) 
	DbSeek("03"+TCQ3->D2_TES)
	If SF4->F4_DUPLIC <> "S"
		DBSelectArea("TCQ3")
		DbSkip()
		Loop
	EndIf
	
	//Calcula ICMS na NF de fat. consignado onde o mesmo e zero
	If TCQ3->D2_VALICM = 0
		DbSelectArea("SZH")
		DbSetOrder(1)
		//DbSeek("02"+TCQ3->D2_EST) 
		DbSeek("03"+TCQ3->D2_EST)
		_nValIcm := TCQ3->D2_TOTAL * (SZH->ZH_ALIQICM/100)
	EndIf	
       
	//------------------------------------------------
    // Alterado por Marion em 16/01/09 - Projeto Aruma
    //------------------------------------------------
    // Alterado por Alberto em 06/12/10 - Projeto Ponta Grossa
    If SM0->M0_CODIGO+SM0->M0_CODFIL $ '0301/0104/0303/0105/0106' // Ricardo Lima - 07/07/16
       DbSelectArea("SA1")
	   DbSetOrder(1)
	   DbSeek(xFilial("SA1")+TCQ3->D2_CLIENTE+TCQ3->D2_LOJA)
	Else
	//------------------------------------------------
   	   DbSelectArea("SA1")
	   DbSetOrder(1)
	   DbSeek("03"+TCQ3->D2_CLIENTE+TCQ3->D2_LOJA)
	Endif   
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	//DbSeek("02"+TCQ3->D2_COD) 
	DbSeek("03"+TCQ3->D2_COD)
	
	DbSelectArea("ACECAM")
	Reclock("ACECAM",.T.)
	FILIAL   := TCQ3->D2_FILIAL
    *---------------------------------------*
    *Alterado por Marion em 09/03/09 - Latas 16oz*
    *---------------------------------------*
    IF TCQ3->D2_COD < '402100000000000' .OR. (TCQ3->D2_COD >= _c16ozIni .and. TCQ3->D2_COD <= _c16ozFim) .OR. (TCQ3->D2_COD >'432000000000000' .AND.TCQ3->D2_COD <'432099999999999')
    *---------------------------------------*
	   TIPO   := "L"
	ELSE
	   TIPO   := "T"
	ENDIF
	CODPRO   := TCQ3->D2_COD
	GRUPO    := TCQ3->D2_GRUPO
	CODCLI   := TCQ3->D2_CLIENTE
	DESCLI   := SUBSTR(SA1->A1_NREDUZ,1,15)
	NUMNF    := TCQ3->D2_DOC
	EMISSAO  := TCQ3->D2_EMISSAO
	QUANT    := TCQ3->D2_QUANT
	TOTBRUTO := TCQ3->D2_TOTAL  //SEM IPI
	If TCQ3->D2_VALICM = 0
		TOTLIQ   := TCQ3->D2_TOTAL  - _nValIcm - TCQ3->D2_VALIMP5 -TCQ3->D2_VALIMP6 //TOTAL - ICMS - PIS - COFINS
	Else
		TOTLIQ   := TCQ3->D2_TOTAL  - TCQ3->D2_VALICM - TCQ3->D2_VALIMP5 -TCQ3->D2_VALIMP6 //TOTAL - ICMS - PIS - COFINS
	EndIf
	
	//Grava o total real de acordo com o tipo do produto
	If ALLTRIM(TCQ3->D2_GRUPO) $ "PA01/PA11"
		TOTREAL := (MV_PAR04 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ3->D2_GRUPO) $ "PA02/PA12"
		TOTREAL := (MV_PAR03 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ3->D2_GRUPO) $ "PA03/PA04/PA05/PA06/PA13/PA14"
		TOTREAL := (MV_PAR05 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ3->D2_GRUPO) $ "PA21/PA23/PA31/PA33"
		TOTREAL := (MV_PAR06 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ3->D2_GRUPO) $ "PA22/PA24/PA32/PA34"
		TOTREAL := (MV_PAR07 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ3->D2_GRUPO) $ "PA25/PA35"
		TOTREAL := (MV_PAR08 * MV_PAR09) * ACECAM->QUANT
    //----------------------------------------------------------                                                  
	// Alterado por Marion em 02/02/09 - Projeto Aruma Latas 473
    //----------------------------------------------------------                                                  				
	ElseIf ALLTRIM(TCQ3->D2_GRUPO) $ "PA15"                                                                                             
		TOTREAL := (MV_PAR14 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ3->D2_GRUPO) $ "PA16"                                                                                             
		TOTREAL := (MV_PAR17 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ3->D2_GRUPO) $ "PA17/PA18"                                                                                             
		TOTREAL := (MV_PAR20 * MV_PAR09) * ACECAM->QUANT
*--------------------------------------------------*
* Alterado por Allan Bonfim - 30/06/2010           *
*--------------------------------------------------*                                                                                          		
	ElseIf ALLTRIM(TCQ3->D2_GRUPO) $ "PA36/PA19"                                                                                             
*--------------------------------------------------*                                                                                          			
		TOTREAL := (MV_PAR15 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ3->D2_GRUPO) $ "PA37"                                                                                             
		TOTREAL := (MV_PAR16 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ3->D2_GRUPO) $ "PA38"                                                                                             
		TOTREAL := (MV_PAR18 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ3->D2_GRUPO) $ "PA39"                                                                                             
		TOTREAL := (MV_PAR19 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ3->D2_GRUPO) $ "PA40/PA42"                                                                                             
		TOTREAL := (MV_PAR21 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ3->D2_GRUPO) $ "PA41/PA43"                                                                                             
		TOTREAL := (MV_PAR22 * MV_PAR09) * ACECAM->QUANT
    //------------------------------------------------                                                  			
	Else
		TOTREAL := 0
	EndIf
	
	//Grava o acerto cambial
	ACCAMBI := TOTREAL -  TOTLIQ
	MsUnlock()
	
	DBSelectArea("TCQ3")
	DBSkip()
	
End

//ENTRADA TAMPA ARJ
DBSelectArea("TCQ4")
DBGotop()
While !Eof()
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	//DbSeek("02"+TCQ4->D1_COD) 
	DbSeek("03"+TCQ4->D1_COD)
	
	DbSelectArea("ACECAM")
	Reclock("ACECAM",.T.)
	FILIAL   := TCQ4->D1_FILIAL
    *---------------------------------------*
    *Alterado por Marion em 09/03/09 - Latas 16oz*
    *---------------------------------------*
    IF TCQ4->D1_COD < '402100000000000' .OR. (TCQ4->D1_COD >= _c16ozIni .and. TCQ4->D1_COD <= _c16ozFim) .OR. (TCQ4->D1_COD >'432000000000000' .AND.TCQ4->D1_COD <'432099999999999')
    *---------------------------------------*
	   TIPO   := "L"
	ELSE
	   TIPO   := "T"
	ENDIF
	CODPRO   := TCQ4->D1_COD
	GRUPO    := TCQ4->D1_GRUPO
	NUMNF    := TCQ4->D1_DOC
	EMISSAO  := TCQ4->D1_DTDIGIT
	QUANT    := TCQ4->D1_QUANT * -1
	TOTBRUTO := TCQ4->D1_TOTAL * -1 //SEM IPI
	TOTLIQ   := (TCQ4->D1_TOTAL  - TCQ4->D1_VALICM - TCQ4->D1_VALIMP5 -TCQ4->D1_VALIMP6) * -1 //TOTAL - ICMS - PIS - COFINS
	
	//Grava o total real de acordo com o tipo do produto
	If ALLTRIM(TCQ4->D1_GRUPO) $ "PA01/PA11"
		TOTREAL := (MV_PAR04 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ4->D1_GRUPO) $ "PA02/PA12"
		TOTREAL := (MV_PAR03 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ4->D1_GRUPO) $ "PA03/PA04/PA05/PA06/PA13/PA14"
		TOTREAL := (MV_PAR05 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ4->D1_GRUPO) $ "PA21/PA23/PA31/PA33"
		TOTREAL := (MV_PAR06 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ4->D1_GRUPO) $ "PA22/PA24/PA32/PA34"
		TOTREAL := (MV_PAR07 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ4->D1_GRUPO) $ "PA25/PA35"
		TOTREAL := (MV_PAR08 * MV_PAR09) * ACECAM->QUANT
    //----------------------------------------------------------                                                  
	// Alterado por Marion em 02/02/09 - Projeto Aruma Latas 473
    //----------------------------------------------------------                                                  				
	ElseIf ALLTRIM(TCQ4->D1_GRUPO) $ "PA15"                                                                                             
		TOTREAL := (MV_PAR14 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ4->D1_GRUPO) $ "PA16"                                                                                             
		TOTREAL := (MV_PAR17 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ4->D1_GRUPO) $ "PA17/PA18"                                                                                             
		TOTREAL := (MV_PAR20 * MV_PAR09) * ACECAM->QUANT
*--------------------------------------------------*
* Alterado por Allan Bonfim - 30/06/2010           *
*--------------------------------------------------*                                                                                          		
	ElseIf ALLTRIM(TCQ4->D1_GRUPO) $ "PA36/PA19"                                                                                             
*--------------------------------------------------*   	
		TOTREAL := (MV_PAR15 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ4->D1_GRUPO) $ "PA37"                                                                                             
		TOTREAL := (MV_PAR16 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ4->D1_GRUPO) $ "PA38"                                                                                             
		TOTREAL := (MV_PAR18 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ4->D1_GRUPO) $ "PA39"                                                                                             
		TOTREAL := (MV_PAR19 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ4->D1_GRUPO) $ "PA40/PA42"                                                                                             
		TOTREAL := (MV_PAR21 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ4->D1_GRUPO) $ "PA41/PA43"                                                                                             
		TOTREAL := (MV_PAR22 * MV_PAR09) * ACECAM->QUANT
    //------------------------------------------------                                                  			
	Else
		TOTREAL := 0
	EndIf
	
	//Grava o acerto cambial
	ACCAMBI := TOTREAL -  TOTLIQ
	MsUnlock()
	
	DBSelectArea("TCQ4")
	DBSkip()
	
End

*--------------------------------------------------------* 
* Incluido por Marion - 27/02/2007 - Tratamento para CEA *
*--------------------------------------------------------* 

//Gera Arq SF4330
If !Empty(MV_PAR11) 
   //_cQuery  := "SELECT * FROM SF4330 WHERE F4_FILIAL = '01' AND D_E_L_E_T_ <> '*'" 
   _cQuery  := "SELECT * FROM SF4010 WHERE F4_FILIAL = '01' AND D_E_L_E_T_ <> '*'"
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SF433", .F., .F. )
   _cTabAux := CriaTrab(_aCpoTRBSF4, .T.)
   dbUseArea(.T.,,_cTabAux,"TRBSF4",.F.)
   IndRegua("TRBSF4",_cTabAux,"CODIGO",,)   
   DbSelectArea("SF433")
   DbGoTop()
   Do While !Eof()
      Reclock("TRBSF4",.T.)
      CODIGO := SF433->F4_CODIGO
      DUPLIC := SF433->F4_DUPLIC
      MsUnlock()
      DbSelectArea("SF433")
      DbSkip()
   Enddo   
Endif

//Gera Arq SZH330
//_cQuery  := "SELECT * FROM SZH330 WHERE ZH_FILIAL = '01' AND D_E_L_E_T_ <> '*'" 
_cQuery  := "SELECT * FROM SZH010 WHERE ZH_FILIAL = '01' AND D_E_L_E_T_ <> '*'"
_cQuery  := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SZH33", .F., .F. )
_cTabAux := CriaTrab(_aCpoTRBSZH, .T.)
dbUseArea(.T.,,_cTabAux,"TRBSZH",.F.)
IndRegua("TRBSZH",_cTabAux,"ESTDEST",,)   
DbSelectArea("SZH33")
DbGoTop()
Do While !Eof()
   Reclock("TRBSZH",.T.)
   ESTDEST := SZH33->ZH_ESTDEST
   ALIQICM := SZH33->ZH_ALIQICM
   MsUnlock()
   DbSelectArea("SZH33")
   DbSkip()
Enddo   

//Gera Arq SA1330
If !Empty(MV_PAR11) 
   //Felipe - 21/03/13 - Ajuste do dbseek passando xFilial do SA1
   //_cQuery  := "SELECT * FROM SA1330 WHERE A1_FILIAL = '01' AND D_E_L_E_T_ <> '*'" 
   If _lCliExc
	   _cQuery  := "SELECT * FROM SA1010 WHERE A1_FILIAL = '01' AND D_E_L_E_T_ <> '*'"
   Else
	   _cQuery  := "SELECT * FROM SA1010 WHERE A1_FILIAL = ' ' AND D_E_L_E_T_ <> '*'"
   Endif
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SA133", .F., .F. )
   _cTabAux := CriaTrab(_aCpoTRBSA1, .T.)
   dbUseArea(.T.,,_cTabAux,"TRBSA1",.F.)
   IndRegua("TRBSA1",_cTabAux,"COD+LOJA",,)   
   DbSelectArea("SA133")
   DbGoTop()
   Do While !Eof()
      Reclock("TRBSA1",.T.)
      COD    := SA133->A1_COD
      LOJA   := SA133->A1_LOJA
      NREDUZ := SA133->A1_NREDUZ
      MsUnlock()
      DbSelectArea("SA133")
      DbSkip()
   Enddo   
Endif   

//SAIDA TAMPA CEA
DbSelectArea("TCQ5")
DBGotop()
While !Eof()
	
	//Nao imprime NF de remessa
    DbSelectArea("TRBSF4")
	DbSeek(ALLTRIM(TCQ5->D2_TES))
	If TRBSF4->DUPLIC <> "S"
	   DBSelectArea("TCQ5")
	   DbSkip()
	   Loop
	EndIf
	//Calcula ICMS na NF de fat. consignado onde o mesmo e zero
	If TCQ5->D2_VALICM = 0
		DbSelectArea("TRBSZH")
		DbSeek(ALLTRIM(TCQ5->D2_EST))
		_nValIcm := TCQ5->D2_TOTAL * (TRBSZH->ALIQICM/100)
	EndIf     

    DbSelectArea("TRBSA1")
	DbSeek(ALLTRIM(TCQ5->D2_CLIENTE)+ALLTRIM(TCQ5->D2_LOJA))
        
	DbSelectArea("ACECAM")
	Reclock("ACECAM",.T.)
	FILIAL   := "MA"
    *---------------------------------------*
    *Alterado por Marion em 09/03/09 - Latas 16oz*
    *---------------------------------------*
    IF TCQ5->D2_COD < '402100000000000' .OR. (TCQ5->D2_COD >= _c16ozIni .and. TCQ5->D2_COD <= _c16ozFim) .OR. (TCQ5->D2_COD >'432000000000000' .AND.TCQ5->D2_COD <'432099999999999')
    *---------------------------------------*
	   TIPO   := "L"
	ELSE
	   TIPO   := "T"
	ENDIF
	CODPRO   := TCQ5->D2_COD   
	GRUPO    := TCQ5->D2_GRUPO   
	CODCLI   := TCQ5->D2_CLIENTE
	DESCLI   := SUBSTR(TRBSA1->NREDUZ,1,15)
	NUMNF    := TCQ5->D2_DOC
	EMISSAO  := TCQ5->D2_EMISSAO
	QUANT    := TCQ5->D2_QUANT
	TOTBRUTO := TCQ5->D2_TOTAL  //SEM IPI
	If TCQ5->D2_VALICM = 0
		TOTLIQ   := TCQ5->D2_TOTAL  - _nValIcm - TCQ5->D2_VALIMP5 -TCQ5->D2_VALIMP6 //TOTAL - ICMS - PIS - COFINS
	Else
		TOTLIQ   := TCQ5->D2_TOTAL  - TCQ5->D2_VALICM - TCQ5->D2_VALIMP5 -TCQ5->D2_VALIMP6 //TOTAL - ICMS - PIS - COFINS
	EndIf
	
	//Grava o total real de acordo com o tipo do produto
	If ALLTRIM(TCQ5->D2_GRUPO) $ "PA01/PA11"
		TOTREAL := (MV_PAR04 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ5->D2_GRUPO) $ "PA02/PA12"
		TOTREAL := (MV_PAR03 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ5->D2_GRUPO) $ "PA03/PA04/PA05/PA06/PA13/PA14"
		TOTREAL := (MV_PAR05 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ5->D2_GRUPO) $ "PA21/PA23/PA31/PA33"
		TOTREAL := (MV_PAR06 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ5->D2_GRUPO) $ "PA22/PA24/PA32/PA34"
		TOTREAL := (MV_PAR07 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ5->D2_GRUPO) $ "PA25/PA35"
		TOTREAL := (MV_PAR08 * MV_PAR09) * ACECAM->QUANT
    //----------------------------------------------------------                                                  
	// Alterado por Marion em 02/02/09 - Projeto Aruma Latas 473
    //----------------------------------------------------------                                                  				
	ElseIf ALLTRIM(TCQ5->D2_GRUPO) $ "PA15"                                                                                             
		TOTREAL := (MV_PAR14 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ5->D2_GRUPO) $ "PA16"                                                                                             
		TOTREAL := (MV_PAR17 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ5->D2_GRUPO) $ "PA17/PA18"                                                                                             
		TOTREAL := (MV_PAR20 * MV_PAR09) * ACECAM->QUANT  
*--------------------------------------------------*
* Alterado por Allan Bonfim - 30/06/2010           *
*--------------------------------------------------*                                                                                          		
	ElseIf ALLTRIM(TCQ5->D2_GRUPO) $ "PA36/PA19"                                                                                                    
*--------------------------------------------------*   			
		TOTREAL := (MV_PAR15 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ5->D2_GRUPO) $ "PA37"                                                                                             
		TOTREAL := (MV_PAR16 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ5->D2_GRUPO) $ "PA38"                                                                                             
		TOTREAL := (MV_PAR18 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ5->D2_GRUPO) $ "PA39"                                                                                             
		TOTREAL := (MV_PAR19 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ5->D2_GRUPO) $ "PA40/PA42"                                                                                             
		TOTREAL := (MV_PAR21 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ5->D2_GRUPO) $ "PA41/PA43"                                                                                             
		TOTREAL := (MV_PAR22 * MV_PAR09) * ACECAM->QUANT
    //------------------------------------------------                                                  			
	Else
		TOTREAL := 0
	EndIf
	
	//Grava o acerto cambial
	ACCAMBI := TOTREAL -  TOTLIQ
	MsUnlock()
	
	DBSelectArea("TCQ5")
	DBSkip()
	
End

//ENTRADA TAMPA CEA
DBSelectArea("TCQ6")
DBGotop()         
While !Eof()       

	DbSelectArea("ACECAM")
	Reclock("ACECAM",.T.)
	FILIAL   := "MA" //TCQ4->D1_FILIAL
    *---------------------------------------*
    *Alterado por Marion em 09/03/09 - Latas 16oz*
    *---------------------------------------*
    IF TCQ6->D1_COD < '402100000000000' .OR. (TCQ6->D1_COD >= _c16ozIni .and. TCQ6->D1_COD <= _c16ozFim) .OR. (TCQ6->D1_COD >'432000000000000' .AND.TCQ6->D1_COD <'432099999999999')
    *---------------------------------------*
	   TIPO   := "L"
	ELSE
	   TIPO   := "T"
	ENDIF
	CODPRO   := TCQ6->D1_COD     
	GRUPO    := TCQ6->D1_GRUPO
	NUMNF    := TCQ6->D1_DOC
	EMISSAO  := TCQ6->D1_DTDIGIT
	QUANT    := TCQ6->D1_QUANT * -1
	TOTBRUTO := TCQ6->D1_TOTAL * -1 //SEM IPI
	TOTLIQ   := (TCQ6->D1_TOTAL  - TCQ6->D1_VALICM - TCQ6->D1_VALIMP5 -TCQ6->D1_VALIMP6) * -1 //TOTAL - ICMS - PIS - COFINS
	
	//Grava o total real de acordo com o tipo do produto
	If ALLTRIM(TCQ6->D1_GRUPO) $ "PA01/PA11"
		TOTREAL := (MV_PAR04 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ6->D1_GRUPO) $ "PA02/PA12"
		TOTREAL := (MV_PAR03 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ6->D1_GRUPO) $ "PA03/PA04/PA05/PA06/PA13/PA14"
		TOTREAL := (MV_PAR05 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ6->D1_GRUPO) $ "PA21/PA23/PA31/PA33"
		TOTREAL := (MV_PAR06 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ6->D1_GRUPO) $ "PA22/PA24/PA32/PA34"
		TOTREAL := (MV_PAR07 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ6->D1_GRUPO) $ "PA25/PA35"
		TOTREAL := (MV_PAR08 * MV_PAR09) * ACECAM->QUANT
    //----------------------------------------------------------                                                  
	// Alterado por Marion em 02/02/09 - Projeto Aruma Latas 473
    //----------------------------------------------------------                                                  				
	ElseIf ALLTRIM(TCQ6->D1_GRUPO) $ "PA15"                                                                                             
		TOTREAL := (MV_PAR14 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ6->D1_GRUPO) $ "PA16"                                                                                             
		TOTREAL := (MV_PAR17 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ6->D1_GRUPO) $ "PA17/PA18"                                                                                             
		TOTREAL := (MV_PAR20 * MV_PAR09) * ACECAM->QUANT
*--------------------------------------------------*
* Alterado por Allan Bonfim - 30/06/2010           *
*--------------------------------------------------*                                                                                          		
	ElseIf ALLTRIM(TCQ6->D1_GRUPO) $ "PA36/PA19"                                                                                                    
*--------------------------------------------------*   			
		TOTREAL := (MV_PAR15 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ6->D1_GRUPO) $ "PA37"                                                                                             
		TOTREAL := (MV_PAR16 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ6->D1_GRUPO) $ "PA38"                                                                                             
		TOTREAL := (MV_PAR18 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ6->D1_GRUPO) $ "PA39"                                                                                             
		TOTREAL := (MV_PAR19 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ6->D1_GRUPO) $ "PA40/PA42"                                                                                             
		TOTREAL := (MV_PAR21 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ6->D1_GRUPO) $ "PA41/PA43"                                                                                             
		TOTREAL := (MV_PAR22 * MV_PAR09) * ACECAM->QUANT
    //------------------------------------------------                                                  			
	Else
		TOTREAL := 0
	EndIf
	
	//Grava o acerto cambial
	ACCAMBI := TOTREAL -  TOTLIQ
	MsUnlock()
	
	DBSelectArea("TCQ6")
	DBSkip()
	
End
*--------------------------------------------------------* 

*------------------------------------------------------------------* 
* Incluido por Marion - 13/04/2007 - Tratamento para DISTRIBUIDORA *
*------------------------------------------------------------------* 

//Gera Arq SF4090
If !Empty(MV_PAR12) 
   _cQuery  := "SELECT * FROM SF4090 WHERE F4_FILIAL = '01' AND D_E_L_E_T_ <> '*'"
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SF409", .F., .F. )
   _cTabAux := CriaTrab(_aCpoDISSF4, .T.)
   dbUseArea(.T.,,_cTabAux,"DISSF4",.F.)
   IndRegua("DISSF4",_cTabAux,"CODIGO",,)   
   DbSelectArea("SF409")
   DbGoTop()
   Do While !Eof()
      Reclock("DISSF4",.T.)
      CODIGO := SF409->F4_CODIGO
      DUPLIC := SF409->F4_DUPLIC
      MsUnlock()
      DbSelectArea("SF409")
      DbSkip()
   Enddo   

   //Gera Arq SZH090
   _cQuery  := "SELECT * FROM SZH090 WHERE ZH_FILIAL = '01' AND D_E_L_E_T_ <> '*'"
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SZH09", .F., .F. )
   _cTabAux := CriaTrab(_aCpoDISSZH, .T.)
   dbUseArea(.T.,,_cTabAux,"DISSZH",.F.)
   IndRegua("DISSZH",_cTabAux,"ESTDEST",,)   
   DbSelectArea("SZH09")
   DbGoTop()
   Do While !Eof()
      Reclock("DISSZH",.T.)
      ESTDEST := SZH09->ZH_ESTDEST
      ALIQICM := SZH09->ZH_ALIQICM
      MsUnlock()
      DbSelectArea("SZH09")
      DbSkip()
   Enddo   

   //Gera Arq SA1090
   //Felipe - 21/03/13 - Ajuste do dbseek passando xFilial do SA1
   If _lCliExc
	   _cQuery  := "SELECT * FROM SA1090 WHERE A1_FILIAL = '01' AND D_E_L_E_T_ <> '*'"	   
   Else
	   _cQuery  := "SELECT * FROM SA1090 WHERE A1_FILIAL = ' ' AND D_E_L_E_T_ <> '*'"
   Endif   
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SA109", .F., .F. )
   _cTabAux := CriaTrab(_aCpoDISSA1, .T.)
   dbUseArea(.T.,,_cTabAux,"DISSA1",.F.)
   IndRegua("DISSA1",_cTabAux,"COD+LOJA",,)   
   DbSelectArea("SA109")
   DbGoTop()
   Do While !Eof()
      Reclock("DISSA1",.T.)
      COD    := SA109->A1_COD
      LOJA   := SA109->A1_LOJA
      NREDUZ := SA109->A1_NREDUZ
      MsUnlock()
      DbSelectArea("SA109")
      DbSkip()
   Enddo   
Endif   

//------------------------------------------------
// Incluido por Marion em 16/01/09 - Projeto Aruma
//------------------------------------------------
//Gera Arq SF4030
If !Empty(MV_PAR13) 
   _cQuery  := "SELECT * FROM SF4030 WHERE F4_FILIAL = '01' AND D_E_L_E_T_ <> '*'"
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SF403", .F., .F. )
   _cTabAux := CriaTrab(_aCpoDISSF4, .T.)
   dbUseArea(.T.,,_cTabAux,"ARUSF4",.F.)
   IndRegua("ARUSF4",_cTabAux,"CODIGO",,)   
   DbSelectArea("SF403")
   DbGoTop()
   Do While !Eof()
      Reclock("ARUSF4",.T.)
      CODIGO := SF403->F4_CODIGO
      DUPLIC := SF403->F4_DUPLIC
      MsUnlock()
      DbSelectArea("SF403")
      DbSkip()
   Enddo   

   //Gera Arq SZH030
   _cQuery  := "SELECT * FROM SZH030 WHERE ZH_FILIAL = '01' AND D_E_L_E_T_ <> '*'"
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SZH03", .F., .F. )
   _cTabAux := CriaTrab(_aCpoDISSZH, .T.)
   dbUseArea(.T.,,_cTabAux,"ARUSZH",.F.)
   IndRegua("ARUSZH",_cTabAux,"ESTDEST",,)   
   DbSelectArea("SZH03")
   DbGoTop()
   Do While !Eof()
      Reclock("ARUSZH",.T.)
      ESTDEST := SZH03->ZH_ESTDEST
      ALIQICM := SZH03->ZH_ALIQICM
      MsUnlock()
      DbSelectArea("SZH03")
      DbSkip()
   Enddo   

   //Gera Arq SA1030
   //Felipe - 21/03/13 - Ajuste do dbseek passando xFilial do SA1
   If _lCliExc
	   _cQuery  := "SELECT * FROM SA1030 WHERE A1_FILIAL = '01' AND D_E_L_E_T_ <> '*'"	   
   Else
	   _cQuery  := "SELECT * FROM SA1030 WHERE A1_FILIAL = ' ' AND D_E_L_E_T_ <> '*'"
   Endif      
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SA103", .F., .F. )
   _cTabAux := CriaTrab(_aCpoDISSA1, .T.)
   dbUseArea(.T.,,_cTabAux,"ARUSA1",.F.)
   IndRegua("ARUSA1",_cTabAux,"COD+LOJA",,)   
   DbSelectArea("SA103")
   DbGoTop()
   Do While !Eof()
      Reclock("ARUSA1",.T.)
      COD    := SA103->A1_COD
      LOJA   := SA103->A1_LOJA
      NREDUZ := SA103->A1_NREDUZ
      MsUnlock()
      DbSelectArea("SA103")
      DbSkip()
   Enddo   
Endif   
//------------------------------------------------

//------------------------------------------------
// Incluido por Alberto em 06/12/10 - Projeto Ponta Grossa
//------------------------------------------------
//Gera Arq SF4010
If !Empty(MV_PAR23) 
   _cQuery  := "SELECT * FROM SF4010 WHERE F4_FILIAL = '04' AND D_E_L_E_T_ <> '*'"
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SF40104", .F., .F. )
   _cTabAux := CriaTrab(_aCpoDISSF4, .T.)
   dbUseArea(.T.,,_cTabAux,"PGSF4",.F.)
   IndRegua("PGSF4",_cTabAux,"CODIGO",,)   
   DbSelectArea("SF40104")
   DbGoTop()
   Do While !Eof()
      Reclock("PGSF4",.T.)
      CODIGO := SF40104->F4_CODIGO
      DUPLIC := SF40104->F4_DUPLIC
      MsUnlock()
      DbSelectArea("SF40104")
      DbSkip()
   Enddo   

   //Gera Arq SZH010
   _cQuery  := "SELECT * FROM SZH010 WHERE ZH_FILIAL = '04' AND D_E_L_E_T_ <> '*'"
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SZH0104", .F., .F. )
   _cTabAux := CriaTrab(_aCpoDISSZH, .T.)
   dbUseArea(.T.,,_cTabAux,"PGSZH",.F.)
   IndRegua("PGSZH",_cTabAux,"ESTDEST",,)   
   DbSelectArea("SZH0104")
   DbGoTop()
   Do While !Eof()
      Reclock("PGSZH",.T.)
      ESTDEST := SZH0104->ZH_ESTDEST
      ALIQICM := SZH0104->ZH_ALIQICM
      MsUnlock()
      DbSelectArea("SZH0104")
      DbSkip()
   Enddo   

   //Gera Arq SA1010
   //Felipe - 21/03/13 - Ajuste do dbseek passando xFilial do SA1   
   If _lCliExc
	   _cQuery  := "SELECT * FROM SA1010 WHERE A1_FILIAL = '01' AND D_E_L_E_T_ <> '*'"	   
   Else
	   _cQuery  := "SELECT * FROM SA1010 WHERE A1_FILIAL = ' ' AND D_E_L_E_T_ <> '*'"
   Endif         
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SA10104", .F., .F. )
   _cTabAux := CriaTrab(_aCpoDISSA1, .T.)
   dbUseArea(.T.,,_cTabAux,"PGSA1",.F.)
   IndRegua("PGSA1",_cTabAux,"COD+LOJA",,)   
   DbSelectArea("SA10104")
   DbGoTop()
   Do While !Eof()
      Reclock("PGSA1",.T.)
      COD    := SA10104->A1_COD
      LOJA   := SA10104->A1_LOJA
      NREDUZ := SA10104->A1_NREDUZ
      MsUnlock()
      DbSelectArea("SA10104")
      DbSkip()
   Enddo   
Endif   
//------------------------------------------------

//Felipe - 09/10/13 - Projeto Teresina
If !Empty(MV_PAR24) 
   //Gera Arq SF4030
   _cQuery  := "SELECT * FROM SF4030 WHERE F4_FILIAL = '03' AND D_E_L_E_T_ <> '*'"
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SF40303", .F., .F. )
   _cTabAux := CriaTrab(_aCpoDISSF4, .T.)
   dbUseArea(.T.,,_cTabAux,"TERSF4",.F.)
   IndRegua("TERSF4",_cTabAux,"CODIGO",,)   
   DbSelectArea("SF40303")
   DbGoTop()
   Do While !Eof()
      Reclock("PGSF4",.T.)
      CODIGO := SF40303->F4_CODIGO
      DUPLIC := SF40303->F4_DUPLIC
      MsUnlock()
      DbSelectArea("SF40303")
      DbSkip()
   Enddo   

   //Gera Arq SZH030
   _cQuery  := "SELECT * FROM SZH030 WHERE ZH_FILIAL = '03' AND D_E_L_E_T_ <> '*'"
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SZH0303", .F., .F. )
   _cTabAux := CriaTrab(_aCpoDISSZH, .T.)
   dbUseArea(.T.,,_cTabAux,"TERSZH",.F.)
   IndRegua("TERSZH",_cTabAux,"ESTDEST",,)   
   DbSelectArea("SZH0104")
   DbGoTop()
   Do While !Eof()
      Reclock("TERSZH",.T.)
      ESTDEST := SZH0303->ZH_ESTDEST
      ALIQICM := SZH0303->ZH_ALIQICM
      MsUnlock()
      DbSelectArea("SZH0303")
      DbSkip()
   Enddo   

   //Gera Arq SA1030
   If _lCliExc
	   _cQuery  := "SELECT * FROM SA1030 WHERE A1_FILIAL = '03' AND D_E_L_E_T_ <> '*'"	   
   Else
	   _cQuery  := "SELECT * FROM SA1030 WHERE A1_FILIAL = ' ' AND D_E_L_E_T_ <> '*'"
   Endif         
   _cQuery  := ChangeQuery(_cQuery)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "SA10303", .F., .F. )
   _cTabAux := CriaTrab(_aCpoDISSA1, .T.)
   dbUseArea(.T.,,_cTabAux,"TERSA1",.F.)
   IndRegua("TERSA1",_cTabAux,"COD+LOJA",,)   
   DbSelectArea("SA10303")
   DbGoTop()
   Do While !Eof()
      Reclock("TERSA1",.T.)
      COD    := SA10303->A1_COD
      LOJA   := SA10303->A1_LOJA
      NREDUZ := SA10303->A1_NREDUZ
      MsUnlock()
      DbSelectArea("SA10303")
      DbSkip()
   Enddo   
Endif

//SAIDA TAMPA DISTRIBUIDORA
DbSelectArea("TCQ7")
DBGotop()         
While !Eof()
	
	//Nao imprime NF de remessa
    DbSelectArea("DISSF4")
	DbSeek(ALLTRIM(TCQ7->D2_TES))
	If DISSF4->DUPLIC <> "S"
	   DBSelectArea("TCQ7")
	   DbSkip()
	   Loop
	EndIf
	//Calcula ICMS na NF de fat. consignado onde o mesmo e zero
	If TCQ7->D2_VALICM = 0
		DbSelectArea("DISSZH")
		DbSeek(ALLTRIM(TCQ7->D2_EST))
		_nValIcm := TCQ7->D2_TOTAL * (DISSZH->ALIQICM/100)
	EndIf            

    DbSelectArea("DISSA1")
	DbSeek(ALLTRIM(TCQ7->D2_CLIENTE)+ALLTRIM(TCQ7->D2_LOJA))
       
	DbSelectArea("ACECAM")
	Reclock("ACECAM",.T.)
	FILIAL   := "DI"
    *---------------------------------------*
    *Alterado por Marion em 09/03/09 - Latas 16oz*
    *---------------------------------------*
    IF TCQ7->D2_COD < '402100000000000' .OR. (TCQ7->D2_COD >= _c16ozIni .and. TCQ7->D2_COD <= _c16ozFim) .OR. (TCQ7->D2_COD >'432000000000000' .AND.TCQ7->D2_COD <'432099999999999')
    *---------------------------------------*
	   TIPO   := "L"
	ELSE
	   TIPO   := "T"
	ENDIF
	CODPRO   := TCQ7->D2_COD 
	GRUPO    := TCQ7->D2_GRUPO
	CODCLI   := TCQ7->D2_CLIENTE
	DESCLI   := SUBSTR(DISSA1->NREDUZ,1,15)
	NUMNF    := TCQ7->D2_DOC
	EMISSAO  := TCQ7->D2_EMISSAO
	QUANT    := TCQ7->D2_QUANT
	TOTBRUTO := TCQ7->D2_TOTAL  //SEM IPI
	If TCQ7->D2_VALICM = 0
		TOTLIQ   := TCQ7->D2_TOTAL  - _nValIcm - TCQ7->D2_VALIMP5 -TCQ7->D2_VALIMP6 //TOTAL - ICMS - PIS - COFINS
	Else
		TOTLIQ   := TCQ7->D2_TOTAL  - TCQ7->D2_VALICM - TCQ7->D2_VALIMP5 -TCQ7->D2_VALIMP6 //TOTAL - ICMS - PIS - COFINS
	EndIf
	
	//Grava o total real de acordo com o tipo do produto
	If ALLTRIM(TCQ7->D2_GRUPO) $ "PA01/PA11"
		TOTREAL := (MV_PAR04 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ7->D2_GRUPO) $ "PA02/PA12"
		TOTREAL := (MV_PAR03 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ7->D2_GRUPO) $ "PA03/PA04/PA05/PA06/PA13/PA14"
		TOTREAL := (MV_PAR05 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ7->D2_GRUPO) $ "PA21/PA23/PA31/PA33"
		TOTREAL := (MV_PAR06 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ7->D2_GRUPO) $ "PA22/PA24/PA32/PA34"
		TOTREAL := (MV_PAR07 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ7->D2_GRUPO) $ "PA25/PA35"
		TOTREAL := (MV_PAR08 * MV_PAR09) * ACECAM->QUANT
    //----------------------------------------------------------                                                  
	// Alterado por Marion em 02/02/09 - Projeto Aruma Latas 473
    //----------------------------------------------------------                                                  				
	ElseIf ALLTRIM(TCQ7->D2_GRUPO) $ "PA15"                                                                                             
		TOTREAL := (MV_PAR14 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ7->D2_GRUPO) $ "PA16"                                                                                             
		TOTREAL := (MV_PAR17 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ7->D2_GRUPO) $ "PA17/PA18"                                                                                             
		TOTREAL := (MV_PAR20 * MV_PAR09) * ACECAM->QUANT  
*--------------------------------------------------*
* Alterado por Allan Bonfim - 30/06/2010           *
*--------------------------------------------------*                                                                                          		
	ElseIf ALLTRIM(TCQ7->D2_GRUPO) $ "PA36/PA19"                    
*--------------------------------------------------*   					                                                                         
		TOTREAL := (MV_PAR15 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ7->D2_GRUPO) $ "PA37"                                                                                             
		TOTREAL := (MV_PAR16 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ7->D2_GRUPO) $ "PA38"                                                                                             
		TOTREAL := (MV_PAR18 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ7->D2_GRUPO) $ "PA39"                                                                                             
		TOTREAL := (MV_PAR19 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ7->D2_GRUPO) $ "PA40/PA42"                                                                                             
		TOTREAL := (MV_PAR21 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ7->D2_GRUPO) $ "PA41/PA43"                                                                                             
		TOTREAL := (MV_PAR22 * MV_PAR09) * ACECAM->QUANT
    //------------------------------------------------                                                  			
	Else
		TOTREAL := 0
	EndIf
	
	//Grava o acerto cambial
	ACCAMBI := TOTREAL -  TOTLIQ
	MsUnlock()
	
	DBSelectArea("TCQ7")
	DBSkip()
	
End

//ENTRADA TAMPA DISTRIBUIDORA
DBSelectArea("TCQ8")
DBGotop()
While !Eof()         

	DbSelectArea("ACECAM")
	Reclock("ACECAM",.T.)
	FILIAL   := "DI" //TCQ4->D1_FILIAL
    *---------------------------------------*
    *Alterado por Marion em 09/03/09 - Latas 16oz*
    *---------------------------------------*
    IF TCQ8->D1_COD < '402100000000000' .OR. (TCQ8->D1_COD >= _c16ozIni .and. TCQ8->D1_COD <= _c16ozFim) .OR. (TCQ8->D1_COD >'432000000000000' .AND.TCQ8->D1_COD <'432099999999999')
    *---------------------------------------*
	   TIPO   := "L"
	ELSE
	   TIPO   := "T"
	ENDIF
	CODPRO   := TCQ8->D1_COD
	GRUPO    := TCQ8->D1_GRUPO
	NUMNF    := TCQ8->D1_DOC
	EMISSAO  := TCQ8->D1_DTDIGIT
	QUANT    := TCQ8->D1_QUANT * -1
	TOTBRUTO := TCQ8->D1_TOTAL * -1 //SEM IPI
	TOTLIQ   := (TCQ8->D1_TOTAL  - TCQ8->D1_VALICM - TCQ8->D1_VALIMP5 -TCQ8->D1_VALIMP6) * -1 //TOTAL - ICMS - PIS - COFINS
	
	//Grava o total real de acordo com o tipo do produto
	If ALLTRIM(TCQ8->D1_GRUPO) $ "PA01/PA11"
		TOTREAL := (MV_PAR04 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ8->D1_GRUPO) $ "PA02/PA12"
		TOTREAL := (MV_PAR03 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ8->D1_GRUPO) $ "PA03/PA04/PA05/PA06/PA13/PA14"
		TOTREAL := (MV_PAR05 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ8->D1_GRUPO) $ "PA21/PA23/PA31/PA33"
		TOTREAL := (MV_PAR06 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ8->D1_GRUPO) $ "PA22/PA24/PA32/PA34"
		TOTREAL := (MV_PAR07 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ8->D1_GRUPO) $ "PA25/PA35"
		TOTREAL := (MV_PAR08 * MV_PAR09) * ACECAM->QUANT
    //----------------------------------------------------------                                                  
	// Alterado por Marion em 02/02/09 - Projeto Aruma Latas 473
    //----------------------------------------------------------                                                  				
	ElseIf ALLTRIM(TCQ8->D1_GRUPO) $ "PA15"                                                                                             
		TOTREAL := (MV_PAR14 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ8->D1_GRUPO) $ "PA16"                                                                                             
		TOTREAL := (MV_PAR17 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ8->D1_GRUPO) $ "PA17/PA18"                                                                                             
		TOTREAL := (MV_PAR20 * MV_PAR09) * ACECAM->QUANT
*--------------------------------------------------*
* Alterado por Allan Bonfim - 30/06/2010           *
*--------------------------------------------------*                                                                                          		                                      
	ElseIf ALLTRIM(TCQ8->D1_GRUPO) $ "PA36/PA19"                                                                                             
*--------------------------------------------------*  	
		TOTREAL := (MV_PAR15 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ8->D1_GRUPO) $ "PA37"                                                                                             
		TOTREAL := (MV_PAR16 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ8->D1_GRUPO) $ "PA38"                                                                                             
		TOTREAL := (MV_PAR18 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ8->D1_GRUPO) $ "PA39"                                                                                             
		TOTREAL := (MV_PAR19 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ8->D1_GRUPO) $ "PA40/PA42"                                                                                             
		TOTREAL := (MV_PAR21 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ8->D1_GRUPO) $ "PA41/PA43"                                                                                             
		TOTREAL := (MV_PAR22 * MV_PAR09) * ACECAM->QUANT
    //------------------------------------------------                                                  			
    Else
		TOTREAL := 0
	EndIf
	
	//Grava o acerto cambial
	ACCAMBI := TOTREAL -  TOTLIQ
	MsUnlock()
	
	DBSelectArea("TCQ8")
	DBSkip()
	
End
*--------------------------------------------------------* 


//------------------------------------------------
// Incluido por Marion em 16/01/09 - Projeto Aruma
//------------------------------------------------
//SAIDA LATA ARUMA
DbSelectArea("TCQ9")
DBGotop()         
While !Eof()
	
	//Nao imprime NF de remessa
    DbSelectArea("ARUSF4")
	DbSeek(ALLTRIM(TCQ9->D2_TES))
	If ARUSF4->DUPLIC <> "S"
	   DBSelectArea("TCQ9")
	   DbSkip()
	   Loop
	EndIf
	//Calcula ICMS na NF de fat. consignado onde o mesmo e zero
	If TCQ9->D2_VALICM = 0
		DbSelectArea("ARUSZH")
		DbSeek(ALLTRIM(TCQ9->D2_EST))
		_nValIcm := TCQ9->D2_TOTAL * (ARUSZH->ALIQICM/100)
	EndIf          

    DbSelectArea("ARUSA1")
	DbSeek(ALLTRIM(TCQ9->D2_CLIENTE)+ALLTRIM(TCQ9->D2_LOJA))
    
    DbSelectArea("SA1")
	DbSeek(xFilial("SA1")+ALLTRIM(TCQ9->D2_CLIENTE)+ALLTRIM(TCQ9->D2_LOJA))
                                                     
	DbSelectArea("ACECAM")
	Reclock("ACECAM",.T.)
	FILIAL   := "AR"
    *---------------------------------------*
    *Alterado por Marion em 09/03/09 - Latas 16oz*
    *---------------------------------------*
    IF TCQ9->D2_COD < '402100000000000' .OR. (TCQ9->D2_COD >= _c16ozIni .and. TCQ9->D2_COD <= _c16ozFim) .OR. (TCQ9->D2_COD >'432000000000000' .AND.TCQ9->D2_COD <'432099999999999')
    *---------------------------------------*
	   TIPO   := "L"
	ELSE
	   TIPO   := "T"
	ENDIF
	CODPRO   := TCQ9->D2_COD 
	GRUPO    := TCQ9->D2_GRUPO
	CODCLI   := TCQ9->D2_CLIENTE
	DESCLI   := SUBSTR(ARUSA1->NREDUZ,1,15)
	NUMNF    := TCQ9->D2_DOC
	EMISSAO  := TCQ9->D2_EMISSAO
	QUANT    := TCQ9->D2_QUANT
	TOTBRUTO := TCQ9->D2_TOTAL  //SEM IPI
	If TCQ9->D2_VALICM = 0
		TOTLIQ   := TCQ9->D2_TOTAL  - _nValIcm - TCQ9->D2_VALIMP5 -TCQ9->D2_VALIMP6 //TOTAL - ICMS - PIS - COFINS
	Else
		TOTLIQ   := TCQ9->D2_TOTAL  - TCQ9->D2_VALICM - TCQ9->D2_VALIMP5 -TCQ9->D2_VALIMP6 //TOTAL - ICMS - PIS - COFINS
	EndIf
	
	//Grava o total real de acordo com o tipo do produto
	If ALLTRIM(TCQ9->D2_GRUPO) $ "PA01/PA11"
		TOTREAL := (MV_PAR04 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ9->D2_GRUPO) $ "PA02/PA12"
		TOTREAL := (MV_PAR03 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ9->D2_GRUPO) $ "PA03/PA04/PA05/PA06/PA13/PA14"
		TOTREAL := (MV_PAR05 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ9->D2_GRUPO) $ "PA21/PA23/PA31/PA33"
		TOTREAL := (MV_PAR06 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ9->D2_GRUPO) $ "PA22/PA24/PA32/PA34"
		TOTREAL := (MV_PAR07 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ9->D2_GRUPO) $ "PA25/PA35"
		TOTREAL := (MV_PAR08 * MV_PAR09) * ACECAM->QUANT
	    //----------------------------------------------------------                                                  
	// Alterado por Marion em 02/02/09 - Projeto Aruma Latas 473
    //----------------------------------------------------------                                                  				
	ElseIf ALLTRIM(TCQ9->D2_GRUPO) $ "PA15"                                                                                             
		TOTREAL := (MV_PAR14 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ9->D2_GRUPO) $ "PA16"                                                                                             
		TOTREAL := (MV_PAR17 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ9->D2_GRUPO) $ "PA17/PA18"                                                                                             
		TOTREAL := (MV_PAR20 * MV_PAR09) * ACECAM->QUANT
*--------------------------------------------------*
* Alterado por Allan Bonfim - 30/06/2010           *
*--------------------------------------------------*                                                                                          		                                                                                                                                 	
	ElseIf ALLTRIM(TCQ9->D2_GRUPO) $ "PA36/PA19"                                                                                             
*--------------------------------------------------* 	
		TOTREAL := (MV_PAR15 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ9->D2_GRUPO) $ "PA37"                                                                                             
		TOTREAL := (MV_PAR16 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ9->D2_GRUPO) $ "PA38"                                                                                             
		TOTREAL := (MV_PAR18 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ9->D2_GRUPO) $ "PA39"                                                                                             
		TOTREAL := (MV_PAR19 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ9->D2_GRUPO) $ "PA40/PA42"                                                                                             
		TOTREAL := (MV_PAR21 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ9->D2_GRUPO) $ "PA41/PA43"                                                                                             
		TOTREAL := (MV_PAR22 * MV_PAR09) * ACECAM->QUANT
    //------------------------------------------------                                                  			
	Else
		TOTREAL := 0
	EndIf
	
	//Grava o acerto cambial
	ACCAMBI := TOTREAL -  TOTLIQ
	MsUnlock()
	
	DBSelectArea("TCQ9")
	DBSkip()
End

//ENTRADA LATA ARUMA
DBSelectArea("TCQ10")
DBGotop()
While !Eof()                 

	DbSelectArea("ACECAM")
	Reclock("ACECAM",.T.)
	FILIAL   := "AR" 
    *---------------------------------------*
    *Alterado por Marion em 09/03/09 - Latas 16oz*
    *---------------------------------------*
    IF TCQ10->D1_COD < '402100000000000' .OR. (TCQ10->D1_COD >= _c16ozIni .and. TCQ10->D1_COD <= _c16ozFim) .OR. (TCQ10->D1_COD >'432000000000000' .AND.TCQ10->D1_COD <'432099999999999')
    *---------------------------------------*
	   TIPO   := "L"
	ELSE
	   TIPO   := "T"
	ENDIF
	CODPRO   := TCQ10->D1_COD
	GRUPO    := TCQ10->D1_GRUPO
	NUMNF    := TCQ10->D1_DOC
	EMISSAO  := TCQ10->D1_DTDIGIT
	QUANT    := TCQ10->D1_QUANT * -1
	TOTBRUTO := TCQ10->D1_TOTAL * -1 //SEM IPI
	TOTLIQ   := (TCQ10->D1_TOTAL  - TCQ10->D1_VALICM - TCQ10->D1_VALIMP5 -TCQ10->D1_VALIMP6) * -1 //TOTAL - ICMS - PIS - COFINS
	
	//Grava o total real de acordo com o tipo do produto
	If ALLTRIM(TCQ10->D1_GRUPO) $ "PA01/PA11"
		TOTREAL := (MV_PAR04 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ10->D1_GRUPO) $ "PA02/PA12"
		TOTREAL := (MV_PAR03 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ10->D1_GRUPO) $ "PA03/PA04/PA05/PA06/PA13/PA14"
		TOTREAL := (MV_PAR05 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ10->D1_GRUPO) $ "PA21/PA23/PA31/PA33"
		TOTREAL := (MV_PAR06 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ10->D1_GRUPO) $ "PA22/PA24/PA32/PA34"
		TOTREAL := (MV_PAR07 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ10->D1_GRUPO) $ "PA25/PA35"
		TOTREAL := (MV_PAR08 * MV_PAR09) * ACECAM->QUANT
    //----------------------------------------------------------                                                  
	// Alterado por Marion em 02/02/09 - Projeto Aruma Latas 473
    //----------------------------------------------------------                                                  				
	ElseIf ALLTRIM(TCQ10->D1_GRUPO) $ "PA15"                                                                                             
		TOTREAL := (MV_PAR14 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ10->D1_GRUPO) $ "PA16"                                                                                             
		TOTREAL := (MV_PAR17 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ10->D1_GRUPO) $ "PA17/PA18"                                                                                             
		TOTREAL := (MV_PAR20 * MV_PAR09) * ACECAM->QUANT 
*--------------------------------------------------*
* Alterado por Allan Bonfim - 30/06/2010           *
*--------------------------------------------------*                                                                                          		                                                                                                                                 	                                                                                          		
	ElseIf ALLTRIM(TCQ10->D1_GRUPO) $ "PA36/PA19"                                                                                             
*--------------------------------------------------* 	
		TOTREAL := (MV_PAR15 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ10->D1_GRUPO) $ "PA37"                                                                                             
		TOTREAL := (MV_PAR16 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ10->D1_GRUPO) $ "PA38"                                                                                             
		TOTREAL := (MV_PAR18 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ10->D1_GRUPO) $ "PA39"                                                                                             
		TOTREAL := (MV_PAR19 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ10->D1_GRUPO) $ "PA40/PA42"                                                                                             
		TOTREAL := (MV_PAR21 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ10->D1_GRUPO) $ "PA41/PA43"                                                                                             
		TOTREAL := (MV_PAR22 * MV_PAR09) * ACECAM->QUANT
    //------------------------------------------------                                                  			
	Else
		TOTREAL := 0
	EndIf
	
	//Grava o acerto cambial
	ACCAMBI := TOTREAL -  TOTLIQ
	MsUnlock()
	
	DBSelectArea("TCQ10")
	DBSkip()
	
End
//------------------------------------------------

//------------------------------------------------
// Incluido por Alberto em 06/12/10 - Projeto Ponta Grossa
//------------------------------------------------
//SAIDA LATA PONTA GROSSA
DbSelectArea("TCQ11")
DBGotop()         
While !Eof()
	
	//Nao imprime NF de remessa
    DbSelectArea("PGSF4")
	DbSeek(ALLTRIM(TCQ11->D2_TES))
	If PGSF4->DUPLIC <> "S"
	   DBSelectArea("TCQ11")
	   DbSkip()
	   Loop
	EndIf
	//Calcula ICMS na NF de fat. consignado onde o mesmo e zero
	If TCQ11->D2_VALICM = 0
		DbSelectArea("PGSZH")
		DbSeek(ALLTRIM(TCQ11->D2_EST))
		_nValIcm := TCQ11->D2_TOTAL * (PGSZH->ALIQICM/100)
	EndIf          

    DbSelectArea("PGSA1")
	DbSeek(ALLTRIM(TCQ11->D2_CLIENTE)+ALLTRIM(TCQ11->D2_LOJA))
    
    DbSelectArea("SA1")
	DbSeek(xFilial("SA1")+ALLTRIM(TCQ11->D2_CLIENTE)+ALLTRIM(TCQ11->D2_LOJA))
                                                     
	DbSelectArea("ACECAM")
	Reclock("ACECAM",.T.)
	FILIAL   := "04"
    *---------------------------------------*
    *Alterado por Marion em 09/03/09 - Latas 16oz*
    *---------------------------------------*
    IF TCQ11->D2_COD < '402100000000000' .OR. (TCQ11->D2_COD >= _c16ozIni .and. TCQ11->D2_COD <= _c16ozFim) .OR. (TCQ11->D2_COD >'432000000000000' .AND.TCQ11->D2_COD <'432099999999999')
    *---------------------------------------*
	   TIPO   := "L"
	ELSE
	   TIPO   := "T"
	ENDIF
	CODPRO   := TCQ11->D2_COD 
	GRUPO    := TCQ11->D2_GRUPO
	CODCLI   := TCQ11->D2_CLIENTE
	DESCLI   := SUBSTR(PGSA1->NREDUZ,1,15)
	NUMNF    := TCQ11->D2_DOC
	EMISSAO  := TCQ11->D2_EMISSAO
	QUANT    := TCQ11->D2_QUANT
	TOTBRUTO := TCQ11->D2_TOTAL  //SEM IPI
	If TCQ11->D2_VALICM = 0
		TOTLIQ   := TCQ11->D2_TOTAL  - _nValIcm - TCQ11->D2_VALIMP5 -TCQ11->D2_VALIMP6 //TOTAL - ICMS - PIS - COFINS
	Else
		TOTLIQ   := TCQ11->D2_TOTAL  - TCQ11->D2_VALICM - TCQ11->D2_VALIMP5 -TCQ11->D2_VALIMP6 //TOTAL - ICMS - PIS - COFINS
	EndIf
	
	//Grava o total real de acordo com o tipo do produto
	If ALLTRIM(TCQ11->D2_GRUPO) $ "PA01/PA11"
		TOTREAL := (MV_PAR04 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ11->D2_GRUPO) $ "PA02/PA12"
		TOTREAL := (MV_PAR03 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ11->D2_GRUPO) $ "PA03/PA04/PA05/PA06/PA13/PA14"
		TOTREAL := (MV_PAR05 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ11->D2_GRUPO) $ "PA21/PA23/PA31/PA33"
		TOTREAL := (MV_PAR06 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ11->D2_GRUPO) $ "PA22/PA24/PA32/PA34"
		TOTREAL := (MV_PAR07 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ11->D2_GRUPO) $ "PA25/PA35"
		TOTREAL := (MV_PAR08 * MV_PAR09) * ACECAM->QUANT
	    //----------------------------------------------------------                                                  
	// Alterado por Marion em 02/02/09 - Projeto Aruma Latas 473
    //----------------------------------------------------------                                                  				
	ElseIf ALLTRIM(TCQ11->D2_GRUPO) $ "PA15"                                                                                             
		TOTREAL := (MV_PAR14 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ11->D2_GRUPO) $ "PA16"                                                                                             
		TOTREAL := (MV_PAR17 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ11->D2_GRUPO) $ "PA17/PA18"                                                                                             
		TOTREAL := (MV_PAR20 * MV_PAR09) * ACECAM->QUANT
*--------------------------------------------------*
* Alterado por Allan Bonfim - 30/06/2010           *
*--------------------------------------------------*                                                                                          		                                                                                                                                 	
	ElseIf ALLTRIM(TCQ11->D2_GRUPO) $ "PA36/PA19"                                                                                             
*--------------------------------------------------* 	
		TOTREAL := (MV_PAR15 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ11->D2_GRUPO) $ "PA37"                                                                                             
		TOTREAL := (MV_PAR16 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ11->D2_GRUPO) $ "PA38"                                                                                             
		TOTREAL := (MV_PAR18 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ11->D2_GRUPO) $ "PA39"                                                                                             
		TOTREAL := (MV_PAR19 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ11->D2_GRUPO) $ "PA40/PA42"                                                                                             
		TOTREAL := (MV_PAR21 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ11->D2_GRUPO) $ "PA41/PA43"                                                                                             
		TOTREAL := (MV_PAR22 * MV_PAR09) * ACECAM->QUANT
    //------------------------------------------------                                                  			
	Else
		TOTREAL := 0
	EndIf
	
	//Grava o acerto cambial
	ACCAMBI := TOTREAL -  TOTLIQ
	MsUnlock()
	
	DBSelectArea("TCQ11")
	DBSkip()
End

//ENTRADA LATA PONTA GROSSA
DBSelectArea("TCQ12")
DBGotop()
While !Eof()                 

	DbSelectArea("ACECAM")
	Reclock("ACECAM",.T.)
	FILIAL   := "04" 
    *---------------------------------------*
    *Alterado por Marion em 09/03/09 - Latas 16oz*
    *---------------------------------------*
    IF TCQ12->D1_COD < '402100000000000' .OR. (TCQ12->D1_COD >= _c16ozIni .and. TCQ12->D1_COD <= _c16ozFim) .OR. (TCQ12->D1_COD >'432000000000000' .AND.TCQ12->D1_COD <'432099999999999')
    *---------------------------------------*
	   TIPO   := "L"
	ELSE
	   TIPO   := "T"
	ENDIF
	CODPRO   := TCQ12->D1_COD
	GRUPO    := TCQ12->D1_GRUPO
	NUMNF    := TCQ12->D1_DOC
	EMISSAO  := TCQ12->D1_DTDIGIT
	QUANT    := TCQ12->D1_QUANT * -1
	TOTBRUTO := TCQ12->D1_TOTAL * -1 //SEM IPI
	TOTLIQ   := (TCQ12->D1_TOTAL  - TCQ12->D1_VALICM - TCQ12->D1_VALIMP5 -TCQ12->D1_VALIMP6) * -1 //TOTAL - ICMS - PIS - COFINS
	
	//Grava o total real de acordo com o tipo do produto
	If ALLTRIM(TCQ12->D1_GRUPO) $ "PA01/PA11"
		TOTREAL := (MV_PAR04 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ12->D1_GRUPO) $ "PA02/PA12"
		TOTREAL := (MV_PAR03 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ12->D1_GRUPO) $ "PA03/PA04/PA05/PA06/PA13/PA14"
		TOTREAL := (MV_PAR05 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ12->D1_GRUPO) $ "PA21/PA23/PA31/PA33"
		TOTREAL := (MV_PAR06 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ12->D1_GRUPO) $ "PA22/PA24/PA32/PA34"
		TOTREAL := (MV_PAR07 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ12->D1_GRUPO) $ "PA25/PA35"
		TOTREAL := (MV_PAR08 * MV_PAR09) * ACECAM->QUANT
    //----------------------------------------------------------                                                  
	// Alterado por Marion em 02/02/09 - Projeto Aruma Latas 473
    //----------------------------------------------------------                                                  				
	ElseIf ALLTRIM(TCQ12->D1_GRUPO) $ "PA15"                                                                                             
		TOTREAL := (MV_PAR14 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ12->D1_GRUPO) $ "PA16"                                                                                             
		TOTREAL := (MV_PAR17 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ12->D1_GRUPO) $ "PA17/PA18"                                                                                             
		TOTREAL := (MV_PAR20 * MV_PAR09) * ACECAM->QUANT 
*--------------------------------------------------*
* Alterado por Allan Bonfim - 30/06/2010           *
*--------------------------------------------------*                                                                                          		                                                                                                                                 	                                                                                          		
	ElseIf ALLTRIM(TCQ12->D1_GRUPO) $ "PA36/PA19"                                                                                             
*--------------------------------------------------* 	
		TOTREAL := (MV_PAR15 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ12->D1_GRUPO) $ "PA37"                                                                                             
		TOTREAL := (MV_PAR16 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ12->D1_GRUPO) $ "PA38"                                                                                             
		TOTREAL := (MV_PAR18 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ12->D1_GRUPO) $ "PA39"                                                                                             
		TOTREAL := (MV_PAR19 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ12->D1_GRUPO) $ "PA40/PA42"                                                                                             
		TOTREAL := (MV_PAR21 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ12->D1_GRUPO) $ "PA41/PA43"                                                                                             
		TOTREAL := (MV_PAR22 * MV_PAR09) * ACECAM->QUANT
    //------------------------------------------------                                                  			
	Else
		TOTREAL := 0
	EndIf
	
	//Grava o acerto cambial
	ACCAMBI := TOTREAL -  TOTLIQ
	MsUnlock()
	
	DBSelectArea("TCQ12")
	DBSkip()
	
End
//------------------------------------------------

//Felipe - 09/10/13 - Projeto Teresina

//SAIDA LATA PONTA GROSSA
DbSelectArea("TCQ13")
DBGotop()         
While !Eof()
	
	//Nao imprime NF de remessa
	DbSelectArea("TERSF4")
	DbSeek(ALLTRIM(TCQ13->D2_TES))
	If TERSF4->DUPLIC <> "S"
	   DBSelectArea("TCQ13")
	   DbSkip()
	   Loop
	EndIf

	//Calcula ICMS na NF de fat. consignado onde o mesmo e zero
	If TCQ13->D2_VALICM = 0
		DbSelectArea("TERSZH")
		DbSeek(ALLTRIM(TCQ13->D2_EST))
		_nValIcm := TCQ13->D2_TOTAL * (TERSZH->ALIQICM/100)
	EndIf          

    DbSelectArea("TERSA1")
	DbSeek(ALLTRIM(TCQ13->D2_CLIENTE)+ALLTRIM(TCQ13->D2_LOJA))
    
    DbSelectArea("SA1")
	DbSeek(xFilial("SA1")+ALLTRIM(TCQ13->D2_CLIENTE)+ALLTRIM(TCQ13->D2_LOJA))
                                                     
	DbSelectArea("ACECAM")
	Reclock("ACECAM",.T.)
	FILIAL   := "04"

    IF TCQ13->D2_COD < '402100000000000' .OR. (TCQ13->D2_COD >= _c16ozIni .and. TCQ13->D2_COD <= _c16ozFim) .OR. (TCQ13->D2_COD >'432000000000000' .AND.TCQ13->D2_COD <'432099999999999')
	   TIPO   := "L"
	ELSE
	   TIPO   := "T"
	ENDIF

	CODPRO   := TCQ13->D2_COD 
	GRUPO    := TCQ13->D2_GRUPO
	CODCLI   := TCQ13->D2_CLIENTE
	DESCLI   := SUBSTR(TERSA1->NREDUZ,1,15)
	NUMNF    := TCQ13->D2_DOC
	EMISSAO  := TCQ13->D2_EMISSAO
	QUANT    := TCQ13->D2_QUANT
	TOTBRUTO := TCQ13->D2_TOTAL  //SEM IPI
	If TCQ13->D2_VALICM = 0
		TOTLIQ   := TCQ13->D2_TOTAL  - _nValIcm - TCQ13->D2_VALIMP5 -TCQ13->D2_VALIMP6 //TOTAL - ICMS - PIS - COFINS
	Else
		TOTLIQ   := TCQ13->D2_TOTAL  - TCQ13->D2_VALICM - TCQ13->D2_VALIMP5 -TCQ13->D2_VALIMP6 //TOTAL - ICMS - PIS - COFINS
	EndIf
	
	//Grava o total real de acordo com o tipo do produto
	If ALLTRIM(TCQ13->D2_GRUPO) $ "PA01/PA11"
		TOTREAL := (MV_PAR04 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ13->D2_GRUPO) $ "PA02/PA12"
		TOTREAL := (MV_PAR03 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ13->D2_GRUPO) $ "PA03/PA04/PA05/PA06/PA13/PA14"
		TOTREAL := (MV_PAR05 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ13->D2_GRUPO) $ "PA21/PA23/PA31/PA33"
		TOTREAL := (MV_PAR06 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ13->D2_GRUPO) $ "PA22/PA24/PA32/PA34"
		TOTREAL := (MV_PAR07 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ13->D2_GRUPO) $ "PA25/PA35"
		TOTREAL := (MV_PAR08 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ13->D2_GRUPO) $ "PA15"                                                                                             
		TOTREAL := (MV_PAR14 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ13->D2_GRUPO) $ "PA16"                                                                                             
		TOTREAL := (MV_PAR17 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ13->D2_GRUPO) $ "PA17/PA18"
		TOTREAL := (MV_PAR20 * MV_PAR09) * ACECAM->QUANT 
	ElseIf ALLTRIM(TCQ13->D2_GRUPO) $ "PA36/PA19"
		TOTREAL := (MV_PAR15 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ13->D2_GRUPO) $ "PA37"                                                                                             
		TOTREAL := (MV_PAR16 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ13->D2_GRUPO) $ "PA38"                                                                                             
		TOTREAL := (MV_PAR18 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ13->D2_GRUPO) $ "PA39"                                                                                             
		TOTREAL := (MV_PAR19 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ13->D2_GRUPO) $ "PA40/PA42"                                                                                             
		TOTREAL := (MV_PAR21 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ13->D2_GRUPO) $ "PA41/PA43"                                                                                             
		TOTREAL := (MV_PAR22 * MV_PAR09) * ACECAM->QUANT
	Else
		TOTREAL := 0
	EndIf
	
	//Grava o acerto cambial
	ACCAMBI := TOTREAL -  TOTLIQ
	MsUnlock()
	
	DBSelectArea("TCQ13")
	DBSkip()
End

//ENTRADA LATA PONTA GROSSA
DBSelectArea("TCQ14")
DBGotop()
While !Eof()                 

	DbSelectArea("ACECAM")
	Reclock("ACECAM",.T.)
	FILIAL   := "03" 

	IF TCQ12->D1_COD < '402100000000000' .OR. (TCQ14->D1_COD >= _c16ozIni .and. TCQ14->D1_COD <= _c16ozFim) .OR. (TCQ14->D1_COD >'432000000000000' .AND.TCQ14->D1_COD <'432099999999999')
	   TIPO   := "L"
	ELSE
	   TIPO   := "T"
	ENDIF
	CODPRO   := TCQ14->D1_COD
	GRUPO    := TCQ14->D1_GRUPO
	NUMNF    := TCQ14->D1_DOC
	EMISSAO  := TCQ14->D1_DTDIGIT
	QUANT    := TCQ14->D1_QUANT * -1
	TOTBRUTO := TCQ14->D1_TOTAL * -1 //SEM IPI
	TOTLIQ   := (TCQ14->D1_TOTAL  - TCQ14->D1_VALICM - TCQ14->D1_VALIMP5 -TCQ14->D1_VALIMP6) * -1 //TOTAL - ICMS - PIS - COFINS
	
	//Grava o total real de acordo com o tipo do produto
	If ALLTRIM(TCQ14->D1_GRUPO) $ "PA01/PA11"
		TOTREAL := (MV_PAR04 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ14->D1_GRUPO) $ "PA02/PA12"
		TOTREAL := (MV_PAR03 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ14->D1_GRUPO) $ "PA03/PA04/PA05/PA06/PA13/PA14"
		TOTREAL := (MV_PAR05 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ14->D1_GRUPO) $ "PA21/PA23/PA31/PA33"
		TOTREAL := (MV_PAR06 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ14->D1_GRUPO) $ "PA22/PA24/PA32/PA34"
		TOTREAL := (MV_PAR07 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ14->D1_GRUPO) $ "PA25/PA35"
		TOTREAL := (MV_PAR08 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ14->D1_GRUPO) $ "PA15"                                                                                             
		TOTREAL := (MV_PAR14 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ14->D1_GRUPO) $ "PA16"                                                                                             
		TOTREAL := (MV_PAR17 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ14->D1_GRUPO) $ "PA17/PA18"                                                                                             
		TOTREAL := (MV_PAR20 * MV_PAR09) * ACECAM->QUANT 
	ElseIf ALLTRIM(TCQ14->D1_GRUPO) $ "PA36/PA19"                                                                                             
		TOTREAL := (MV_PAR15 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ14->D1_GRUPO) $ "PA37"                                                                                             
		TOTREAL := (MV_PAR16 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ14->D1_GRUPO) $ "PA38"                                                                                             
		TOTREAL := (MV_PAR18 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ14->D1_GRUPO) $ "PA39"                                                                                             
		TOTREAL := (MV_PAR19 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ14->D1_GRUPO) $ "PA40/PA42"                                                                                             
		TOTREAL := (MV_PAR21 * MV_PAR09) * ACECAM->QUANT
	ElseIf ALLTRIM(TCQ14->D1_GRUPO) $ "PA41/PA43"                                                                                             
		TOTREAL := (MV_PAR22 * MV_PAR09) * ACECAM->QUANT
	Else
		TOTREAL := 0
	EndIf
	
	//Grava o acerto cambial
	ACCAMBI := TOTREAL -  TOTLIQ
	MsUnlock()
	
	DBSelectArea("TCQ14")
	DBSkip()
	
End

DBSelectArea("ACECAM")
DBGotop()
If EOF()
	MSGSTOP("Nao ha dados a serem gerados com estes parametros.")
	Return nil
Endif

// Alberto - 01/02/08
//InddRegua("ACECAM",cNomeArq,"FILIAL+CODPRO+NUMNF",,,"Selecionando Registros...")
IndRegua("ACECAM",cNomeArq,"FILIAL+TIPO+CODPRO+NUMNF",,,"Selecionando Registros...")

oPrn:= TMSPrinter():New("Relatorio de Acerto Cambial")
oPrn:SetLandscape()      //SetPorTrait - SetLandscape()

oFont1    := TFont():New("Arial"      ,9,07,.F.,.T.,5,.T.,5,.T.,.F.)
oFont2    := TFont():New("Courier New",9,14,.F.,.T.,5,.F.,5,.T.,.F.)
oFont3    := TFont():New("Courier New",9,10,.F.,.T.,5,.F.,5,.T.,.F.)
oFont4    := TFont():New("Courier New",9,12,.F.,.F.,5,.T.,5,.T.,.F.)
oFont5    := TFont():New("Arial"      ,9,14,.F.,.T.,5,.T.,5,.T.,.F.)

oPrn :StartPage()

DBSelectArea("ACECAM")
DBGotop()
_cCabAnt := ACECAM->CODPRO
FAT06CAB()
oPrn:Say( Linha ,0010 , ACECAM->CODPRO                                 , oFont3 )
WHILE !EOF()
    *---------------------------------------*
    *Alterado por Marion em 09/03/09 - Latas 16oz*
    *---------------------------------------*
	If ACECAM->CODPRO < '402100000000000' .OR. (ACECAM->CODPRO >= _c16ozIni .and. ACECAM->CODPRO <= _c16ozFim) .OR. (ACECAM->CODPRO >'432000000000000' .AND.ACECAM->CODPRO <'432099999999999')
    *---------------------------------------*
*--------------------------------------*
* Incluido por J.Francisco em 14/06/10 *
*--------------------------------------*            
*--------------------------------------------------*
* Alterado por Allan Bonfim - 30/06/2010           *
*--------------------------------------------------*                                                                                          		                                                                                                                                 	                                                                                          		
*--------------------------------------------------*
* Alterado por J.Francisco em 02/08/10          *
*--------------------------------------------------*                                                                                          		                                                                                                                                 	                                                                                          		
//        If ACECAM->GRUPO $ 'PA15/PA16/PA17/PA18/PA36/PA37/PA38/PA39/PA40/PA41/PA42/PA43/PA19'
        If ACECAM->GRUPO $ 'PA15/PA16/PA17/PA18/PA37/PA39/PA41/PA43'
*--------------------------------------------------* 	
*--------------------------------------------------*                                                                                          		                                                                                                                                 	                                                                                          		
		   _nTotQL16 := _nTotQL16 + ACECAM->QUANT 
		else
		   _nTotQL12 := _nTotQL12 + ACECAM->QUANT
		Endif
//        _nTotQL := _nTotQL + ACECAM->QUANT
*--------------------------------------*
		_nTotCIPL := _nTotCIPL + ACECAM->TOTBRUTO
		_nTotSIPL := _nTotSIPL + ACECAM->TOTLIQ
		_nTotSIRL := _nTotSIRL + ACECAM->TOTREAL
		_nTotACL  := _nTotACL  + ACECAM->ACCAMBI
	Else
*--------------------------------------*
* Incluido por J.Francisco em 14/06/10 *
*--------------------------------------*  
*--------------------------------------------------*
* Alterado por Allan Bonfim - 30/06/2010           *
*--------------------------------------------------* 
*--------------------------------------------------*
* Alterado por J.Francisco em 02/08/10          *
*--------------------------------------------------*                                                                                          		                                                                                                                                 	                                                                                          		
//        If ACECAM->GRUPO $ 'PA15/PA16/PA17/PA18/PA36/PA37/PA38/PA39/PA40/PA41/PA42/PA43/PA19'
        If ACECAM->GRUPO $ 'PA15/PA16/PA17/PA18/PA37/PA39/PA41/PA43'
*--------------------------------------------------*         
*--------------------------------------------------*                                                                                          		                                                                                                                                 	                                                                                          		
		   _nTotQT16 := _nTotQT16 + ACECAM->QUANT 
		else
		   _nTotQT12 := _nTotQT12 + ACECAM->QUANT
		Endif
//        _nTotQT := _nTotQT + ACECAM->QUANT
*--------------------------------------*
		_nTotCIPT := _nTotCIPT + ACECAM->TOTBRUTO
	  	_nTotSIPT := _nTotSIPT + ACECAM->TOTLIQ
		_nTotSIRT := _nTotSIRT + ACECAM->TOTREAL
		_nTotACT  := _nTotACT  + ACECAM->ACCAMBI		
	EndIf
	
	If nPag = 0 .or. Linha > 2310 //2410
		FAT06CAB()
	Endif     
	
	If ACECAM->CODPRO <> _cCabAnt
		If nPag = nPagAnt
			If nPag = 0 .or. Linha > 2310  //2410
				FAT06CAB()
			Endif     
			Linha += 70
		EndIf
		If ACECAM->TIPO = 'T' .AND. _bQebra  
			
			If nPag = 0 .or. Linha > 2410
				FAT06CAB()
			Endif     
			
			oPrn:Say( Linha , 0010 , "TOTAL LATA"                                    , oFont2 )
*--------------------------------------*
* Incluido por J.Francisco em 14/06/10 *
*--------------------------------------*
			oPrn:Say( Linha , 0750 , Transform(_nTotQL12+_nTotQL16    , "@E 99,999,999.9999")   , oFont2 )
//			oPrn:Say( Linha , 0750 , Transform(_nTotQL    , "@E 9,999,999.9999")   , oFont2 )
*--------------------------------------*
			oPrn:Say( Linha , 1250 , Transform(_nTotCIPL    , "@E 99,999,999.9999")  , oFont2 )
			oPrn:Say( Linha , 1750 , Transform(_nTotSIPL    , "@E 99,999,999.9999")  , oFont2 )
			oPrn:Say( Linha , 2250 , Transform(_nTotSIRL    , "@E 99,999,999.9999")  , oFont2 )
			oPrn:Say( Linha , 2750 , Transform(_nTotACL     , "@E 99,999,999.9999") , oFont2 )
			Linha += 70
			TRACO_NORMAL
			Linha += 70
			oPrn:Say( Linha ,0010  , "TAMPAS"                                       , oFont2 )
			_bQebra := .F.
			Linha += 70
			oPrn:Say( Linha ,0010  , ACECAM->CODPRO                                 , oFont3 )
		Else
			oPrn:Say( Linha ,0010  , ACECAM->CODPRO                                 , oFont3 )
		EndIf
		_cCabAnt := ACECAM->CODPRO
	Else
		_cCabAnt := ACECAM->CODPRO
	EndIf
		
	oPrn:Say( Linha , 0300 , ACECAM->NUMNF                                      , oFont3 )
	oPrn:Say( Linha , 0500 , SUBSTR(ACECAM->EMISSAO,7,2)+"/"+SUBSTR(ACECAM->EMISSAO,5,2)+"/"+SUBSTR(ACECAM->EMISSAO,1,4) , oFont3 )
	oPrn:Say( Linha , 0800 , Transform(ACECAM->QUANT    , "@E 999,999.9999")    , oFont3 )
	oPrn:Say( Linha , 1250 , Transform(ACECAM->TOTBRUTO , "@E 9,999,999.9999") , oFont3 )
	oPrn:Say( Linha , 1750 , Transform(ACECAM->TOTLIQ   , "@E 9,999,999.9999") , oFont3 )
	oPrn:Say( Linha , 2250 , Transform(ACECAM->TOTREAL  , "@E 9,999,999.9999") , oFont3 )
	oPrn:Say( Linha , 2750 , Transform(ACECAM->ACCAMBI  , "@E 9,999,999.9999") , oFont3 )
	nPagAnt := nPag
		
 	Linha += 50
	DbSkip()
	
End

Linha += 70
If nPag = 0 .or. Linha > 2310 //2410
	FAT06CAB()
Endif     

*------------------------------------------*
*Incluido por Marion em 16/01/09 - Projeto Aruma*
*------------------------------------------* 
*-----------------------------------------*
*Alterado por Allan Bonfim em 23/11/09     *
*------------------------------------------*
   oPrn:Say( Linha , 0010 , "TOTAL LATA"                                    , oFont2 )
*--------------------------------------*
* Incluido por J.Francisco em 14/06/10 *
*--------------------------------------*
   oPrn:Say( Linha , 0750 , Transform(_nTotQL12 + _nTotQL16    , "@E 99,999,999.9999")   , oFont2 )
//   oPrn:Say( Linha , 0750 , Transform(_nTotQL    , "@E 9,999,999.9999")   , oFont2 )
*--------------------------------------*
   oPrn:Say( Linha , 1250 , Transform(_nTotCIPL    , "@E 99,999,999.9999")  , oFont2 )
   oPrn:Say( Linha , 1750 , Transform(_nTotSIPL    , "@E 99,999,999.9999")  , oFont2 )
   oPrn:Say( Linha , 2250 , Transform(_nTotSIRL    , "@E 99,999,999.9999")  , oFont2 )
   oPrn:Say( Linha , 2750 , Transform(_nTotACL     , "@E 99,999,999.9999") , oFont2 )
   Linha += 70
*----------------------------------------*
*------------------------------------------*

oPrn:Say( Linha , 0010 , "TOTAL TAMPA"                                   , oFont2 )
oPrn:Say( Linha , 0750 , Transform(_nTotQT12+_nTotQT16    , "@E 99,999,999.9999")   , oFont2 )
//oPrn:Say( Linha , 0750 , Transform(_nTotQT    , "@E 9,999,999.9999")   , oFont2 )
oPrn:Say( Linha , 1250 , Transform(_nTotCIPT    , "@E 99,999,999.9999")  , oFont2 )
oPrn:Say( Linha , 1750 , Transform(_nTotSIPT    , "@E 99,999,999.9999")  , oFont2 )
oPrn:Say( Linha , 2250 , Transform(_nTotSIRT    , "@E 99,999,999.9999")  , oFont2 )
oPrn:Say( Linha , 2750 , Transform(_nTotACT     , "@E 99,999,999.9999") , oFont2 )

Linha += 70
TRACO_NORMAL
Linha += 70

If nPag = 0 .or. Linha > 2310 //2410
	FAT06CAB()
Endif     
*--------------------------------------*
* Incluido por J.Francisco em 14/06/10 *
*--------------------------------------*
_nTotFrete := (_nTotQL12+_nTotQL16) * MV_PAR10
//_nTotFrete := (_nTotQL / 196.056) * MV_PAR10
*--------------------------------------*
oPrn:Say( Linha , 0010 , "TOTAL FRETE"                                     , oFont2 )
oPrn:Say( Linha , 0750 , Transform(_nTotFrete   , "@E 9,999,999,999.9999") , oFont2 )

Linha += 70

If nPag = 0 .or. Linha > 2310 //2410
	FAT06CAB()
Endif     

_nTotGeral := _nTotFrete + _nTotACT + _nTotACL
oPrn:Say( Linha , 0010 , "TOTAL GERAL"                                       , oFont2 )
oPrn:Say( Linha , 0750 , Transform(_nTotGeral     , "@E 9,999,999,999.9999") , oFont2 )

ImpCapa()

oPrn:EndPage() 	 		
oPrn:Preview()  	// Visualiza antes de imprimir

oFont1:End()
oFont2:End()
oFont3:End()
oFont4:End()
oFont5:End()

ACSendMail()

*-----------------------------------*
* Incluido por Marion em 05/04/2007 *
*-----------------------------------*
CRWRebate()
*-----------------------------------*

MS_FLUSH()                           

If !Empty(MV_PAR11) 
   DBSelectArea("SF433")
   Dbcloseare()
   DBSelectArea("SZR33")
   Dbcloseare()
   DBSelectArea("TRBSZR")
   Dbcloseare()                   
   DBSelectArea("SA133")
   Dbcloseare()
   DBSelectArea("TRBSA1")
   Dbcloseare()         
   DBSelectArea("TRBSF4")
   Dbcloseare()         
Endif
If !Empty(MV_PAR12) 
   DBSelectArea("SZR09")
   Dbcloseare()   
   DBSelectArea("DISSZR")
   Dbcloseare()                      
   DBSelectArea("SF409")
   Dbcloseare()
   DBSelectArea("SZH09")
   Dbcloseare()
   DBSelectArea("SA109")
   Dbcloseare()
  DBSelectArea("DISSA1")
  Dbcloseare()         
  DBSelectArea("DISSF4")
  Dbcloseare()         
  DBSelectArea("DISSZH")
  Dbcloseare()
Endif
//------------------------------------------------
// Incluido por Marion em 16/01/09 - Projeto Aruma
//------------------------------------------------
If !Empty(MV_PAR13) 
   DBSelectArea("ARUSZR")
   Dbcloseare()                      
   DBSelectArea("SF403")
   Dbcloseare()
   DBSelectArea("SZH03")
   Dbcloseare()
   DBSelectArea("SA103")
   Dbcloseare()
   DBSelectArea("SZR03")
   Dbcloseare()
  DBSelectArea("ARUSA1")
  Dbcloseare()         
  DBSelectArea("ARUSF4")
  Dbcloseare()         
  DBSelectArea("ARUSZH")
  Dbcloseare()
Endif
//------------------------------------------------
//------------------------------------------------
// Incluido por Alberto em 06/12/10 - Projeto Ponta Grossa
//------------------------------------------------
If !Empty(MV_PAR23) 
   DBSelectArea("PGSZR")
   Dbcloseare()                      
   DBSelectArea("SF40104")
   Dbcloseare()
   DBSelectArea("SZH0104")
   Dbcloseare()
   DBSelectArea("SA10104")
   Dbcloseare()
   DBSelectArea("SZR0104")
   Dbcloseare()
  DBSelectArea("PGSA1")
  Dbcloseare()         
  DBSelectArea("PGSF4")
  Dbcloseare()         
  DBSelectArea("PGSZH")
  Dbcloseare()
Endif
//------------------------------------------------

//Felipe - 09/10/13 - Projeto Teresina
If !Empty(MV_PAR24) 
   DBSelectArea("TERSZR")
   Dbcloseare()                      
   DBSelectArea("SF40303")
   Dbcloseare()
   DBSelectArea("SZH0303")
   Dbcloseare()
   DBSelectArea("SA10303")
   Dbcloseare()
   DBSelectArea("SZR0303")
   Dbcloseare()
   DBSelectArea("TERSA1")
   Dbcloseare()         
   DBSelectArea("TERSF4")
   Dbcloseare()         
   DBSelectArea("TERSZH")
   Dbcloseare()
Endif

Return nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Fat06Cab ³ Autor ³ Felipe                ³ Data ³07/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime o cabecalho do relatorio                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Fat06Cab()

If Linha <> 0
    oPrn:EndPage() 	 		
Endif
If nPagAnt = 0
	nPagAnt += 1
Else
	nPagAnt := nPag
Endif
nPag    += 1
Linha   := 10
//oPrn:Say( Linha , 010  , "CROWN/CRWFAT06"                              , oFont1 )
oPrn:SayBitmap(Linha,010, "LGRL99.BMP" , 250, 50)
oPrn:Say( Linha , 1300 , "ACERTO CAMBIAL"                               , oFont2 )
oPrn:Say( Linha , 2950 , "PAG........:"                                 , oFont1 )
oPrn:Say( Linha , 3100 , STRZERO(nPag,3)                                , oFont1 )
Linha += 80
oPrn:Say( Linha , 10   , "De: "+DTOC(SZR->ZR_DATADE)+" Ate: "+DTOC(SZR->ZR_DATAATE)  , oFont1 )
oPrn:Say( Linha , 1200 , "CLIENTE: " + ACECAM->DESCLI                                 , oFont2 )
oPrn:Say( Linha , 2950 , "Emissao: "+DTOC(dDataBase)                                  , oFont1 )
Linha += 60
Fat06Qeb()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Fat06Qeb ³ Autor ³ Felipe                ³ Data ³07/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime a quebra por produto                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Fat06Qeb()
Linha += 30
TRACO_NORMAL
Linha += 20
oPrn:Say( Linha , 0010 , "PRODUTO"                                      , oFont2 )
oPrn:Say( Linha , 0300 , "NF"                                           , oFont2 )
oPrn:Say( Linha , 0500 , "EMISSAO"                                      , oFont2 )
oPrn:Say( Linha , 0800 , "QUANTIDADE"                                   , oFont2 )
oPrn:Say( Linha , 1250 , "TOTAL C IMP P"                                , oFont2 )
oPrn:Say( Linha , 1750 , "TOTAL S IMP P"                                , oFont2 )
oPrn:Say( Linha , 2250 , "TOTAL S IMP R"                                , oFont2 )
oPrn:Say( Linha , 2750 , "ACERTO CAMBIAL"                               , oFont2 )
Linha += 70
TRACO_NORMAL
Linha += 30

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VldPerg  ³ Autor ³ Felipe Geraldo        ³ Data ³ 07/06/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria as perguntas no SX1, caso nao existam					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ SIGAFAT                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VldPerg()
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := cPerg
aRegs := {}

//          Grupo/Ordem/Pergunta/PersPa/Pereng/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Tabela CBV     ","","","mv_ch1","C",03,0,0,"G","","mv_par01",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Tabela ARJ     ","","","mv_ch1","C",03,0,0,"G","","mv_par02",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Pr. Lata Refri ","","","mv_ch2","N",15,5,0,"G","","mv_par03",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Pr. Lata Cerve ","","","mv_ch3","N",15,5,0,"G","","mv_par04",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Pr. Lata Outro ","","","mv_ch4","N",15,5,0,"G","","mv_par05",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Pr. Tampa Tradi","","","mv_ch5","N",15,5,0,"G","","mv_par06",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Pr. Tampa Color","","","mv_ch6","N",15,5,0,"G","","mv_par07",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Pr. Tampa Promo","","","mv_ch7","N",15,5,0,"G","","mv_par08",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"09","Ptax Real      ","","","mv_ch8","N",15,5,0,"G","","mv_par09",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"10","Frete          ","","","mv_ch9","N",15,5,0,"G","","mv_par10",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"11","Tabela CEA     ","","","mv_cha","C",03,0,0,"G","","mv_par11",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"12","Tabela DIST    ","","","mv_chb","C",03,0,0,"G","","mv_par12",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
//------------------------------------------------
// Incluido por Marion em 16/01/09 - Projeto Aruma
//------------------------------------------------
AADD(aRegs,{cPerg,"13","Tabela ARUMA   ","","","mv_chc","C",03,0,0,"G","","mv_par13",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
//------------------------------------------------
//------------------------------------------------------------
// Incluido por Marion em 02/02/09 - Projeto Aruma Latas 473ml
//------------------------------------------------------------ 
AADD(aRegs,{cPerg,"14","Pr. Cerv 473  ","","","mv_chd","N",15,5,0,"G","","mv_par14",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})   
AADD(aRegs,{cPerg,"15","Pr. Cerv Prom ","","","mv_che","N",15,5,0,"G","","mv_par15",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})       
AADD(aRegs,{cPerg,"16","Pr. Cer 473 Pr","","","mv_chf","N",15,5,0,"G","","mv_par16",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})   
AADD(aRegs,{cPerg,"17","Pr. Refr 473  ","","","mv_chg","N",15,5,0,"G","","mv_par17",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})   
AADD(aRegs,{cPerg,"18","Pr. Refr Prom ","","","mv_chh","N",15,5,0,"G","","mv_par18",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})       
AADD(aRegs,{cPerg,"19","Pr. Ref 473 Pr","","","mv_chi","N",15,5,0,"G","","mv_par19",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})   
AADD(aRegs,{cPerg,"20","Pr. Outr 473  ","","","mv_chj","N",15,5,0,"G","","mv_par20",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})   
AADD(aRegs,{cPerg,"21","Pr. Outr Prom ","","","mv_chl","N",15,5,0,"G","","mv_par21",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})       
AADD(aRegs,{cPerg,"22","Pr. Out 473 Pr","","","mv_chm","N",15,5,0,"G","","mv_par22",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})   
//------------------------------------------------------------
//------------------------------------------------
// Incluido por Alberto em 06/12/10 - Projeto Ponta Grossa
//------------------------------------------------
AADD(aRegs,{cPerg,"23","Tabela Ponta Grossa","","","mv_chn","C",03,0,0,"G","","mv_par23",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})

//Felipe -  09/10/13 - Projeto Teresina
AADD(aRegs,{cPerg,"24","Tabela Teresina","","","mv_cho","C",03,0,0,"G","","mv_par24",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
dbSelectArea(_sAlias)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ACSendMail³ Autor ³ Felipe                ³ Data ³23/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia relatorio por e-mail                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ACSendMail

Local _cServer   := "mail.crowncork.com.br"
Local _cAccount  := SPACE(20)
Local _cEnvia    := SPACE(100)
Local _cRecebe   := SPACE(100)
Local _cPassword := SPACE(20)
Local _lEnviado  := .f.
Local _cPath     := "\RELATO\CBV\COMERCIAL\ACAMBIAL\"
Local _nPag      := 1
Local _bTmp      := .T.
Local _catch     := {}
Local _cFiles    := ""
_cMensagem       := "Relatorio de Acerto Cambial, referente " + DTOC(SZR->ZR_DATADE) + " a " + DTOC(SZR->ZR_DATAATE)

If MsgYesNo("Deseja Enviar o Relatorio Por E-Mail ?" ,"AVISO")
	
	@ 200,1 TO 380,380 DIALOG oACDlg TITLE OemToAnsi("Envio de Relatorio por E-mail")
	@ 02,10 TO 085,180
	@ 10,018 Say "Destinatario:"
	@ 10,058 Get _cRecebe Size 100,50
	@ 25,018 Say "Remetente:"
	@ 25,058 Get _cAccount Size 50,50
	@ 40,018 Say "Senha E-mail:"
	@ 40,058 Get _cPassword Size 50,50	
	@ 60,130 BMPBUTTON TYPE 01 ACTION Close(oACDlg)
	Activate Dialog oACDlg Centered          
	_cRecebe   := ALLTRIM(_cRecebe)
	_cAccount  := ALLTRIM(_cAccount)
	_cPassword := ALLTRIM(_cPassword)
	_cEnvia    := _cAccount + "@crowncork.com.br"
	
	If Empty(_cRecebe) .OR. Empty(_cAccount) .OR. Empty(_cPassword)
		MsgAlert("Nem todos os campos foram preenchidos. E-mail nao sera enviado.")
		Return
	Else
		MsgAlert("Sera enviado para " + _cRecebe)
	EndIf
	
	//DELETA TODOS ARQUIVOS EXISTENTES NO DIRETORIO
	While _bTmp
		If File (_cPath + "ACAMBIAL_PAG" + ALLTRIM(Transform(_nPag,"99")) + ".JPG")
			FErase(_cPath+"ACAMBIAL_PAG" + ALLTRIM(Transform(_nPag,"99")) + ".JPG")
			_nPag := _nPag + 1
		Else
			_bTmp := .F.
		EndIf
	End
	
	//GERA OS NOVOS ARQUIVOS
	oprn:SaveAllAsJpeg(_cPath+"ACAMBIAL",1700,1280,200)
	
	_nPag      := 1
	_bTmp      := .T.
    
   	//INSERE TODAS AS PAGINAS NO MESMO ARRAY
    While _bTmp
		If File (_cPath + "ACAMBIAL_PAG" + ALLTRIM(Transform(_nPag,"99")) + ".JPG")
			AADD(_catch,_cPath + "ACAMBIAL_PAG" + ALLTRIM(Transform(_nPag,"99")) + ".JPG")
			_nPag := _nPag + 1
		Else
			_bTmp := .F.
		EndIf
	End

	If Empty(_catch)
		MsgAlert("Nao anexou nenhum arquivo. E-mail nao sera enviado.")
		Return
	EndIf

	CONNECT SMTP SERVER _cServer ACCOUNT _cAccount PASSWORD _cPassword Result _lConectou    

	If _lConectou
		MsgAlert("Conectado com servidor de E-Mail - " + _cServer)
	Endif   

	ConfirmMailRead( .T. )
    
    //O ANEXO NAO PODE SER UM ARRAY
    For nX:= 1 to Len(_catch) - 1
	     _cFiles := _cFiles + "," + _catch[nX] 
	Next
	 _cFiles := _catch[nX] + _cFiles 
	 
	SEND MAIL FROM _cEnvia;
		 TO _cRecebe;
	     SUBJECT "Relatorio de Acerto Cambial" ;
	     BODY _cMensagem ;
	     ATTACHMENT _cFiles;
		 RESULT _lEnviado  
	     
	If _lEnviado
		MsgAlert("Enviado E-Mail")
	Else
		_cMensagem := ""
		GET MAIL ERROR _cMensagem 
		Alert(_cMensagem)
	Endif

	DISCONNECT SMTP SERVER Result _lDisConectou

	If _lDisConectou
		MsgAlert("Desconectado com servidor de E-Mail - " + _cServer)
	Endif

	Return nil
Else
	Return nil
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpCapa  ³ Autor ³ Felipe                ³ Data ³23/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime a capa do relatorio                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ImpCapa

oPrn:EndPage() 	 		                                      

Linha := 10
oPrn:SayBitmap(Linha,010, "LGRL99.BMP" , 250, 50)
oPrn:Say( Linha , 1300 , "ACERTO CAMBIAL"                               , oFont2 )
oPrn:Say( Linha , 2950 , "PAG........:"                                 , oFont1 )
oPrn:Say( Linha , 3100 , STRZERO(nPag,3)                                , oFont1 )
Linha += 80
oPrn:Say( Linha , 10   , "De: "+DTOC(SZR->ZR_DATADE)+" Ate: "+DTOC(SZR->ZR_DATAATE)  , oFont1 )
oPrn:Say( Linha , 1200 , "CLIENTE: " + SUBSTR(SA1->A1_NREDUZ,1,15)                    , oFont2 )
oPrn:Say( Linha , 2950 , "Emissao: "+DTOC(dDataBase)                                  , oFont1 )
Linha += 60
TRACO_BOLD1
Linha += 60

TRACO_QUADRAC2
TRACO_QUADRAE2
TRACO_QUADRAD2
TRACO_QUADRAB2

//------------------------------------------------
// Alterado por Marion em 16/01/09 - Projeto Aruma
//------------------------------------------------
If SM0->M0_CODIGO+SM0->M0_CODFIL $ '0301' .OR. SM0->M0_CODIGO+SM0->M0_CODFIL $ '0105' // Ricardo Lima - 07/07/16
   DbSelectArea("SZR")
   DbSetOrder(1)
   DbSeek(xFilial("SZR") + MV_PAR13)
//------------------------------------------------
//------------------------------------------------
// Alterado por Alberto em 06/12/10 - Projeto Ponta Grossa
//------------------------------------------------
Elseif SM0->M0_CODIGO+SM0->M0_CODFIL $ '0104'
   DbSelectArea("SZR")
   DbSetOrder(1)
   DbSeek(xFilial("SZR") + MV_PAR23)

//Felipe -  09/10/13 - Projeto Teresina
Elseif SM0->M0_CODIGO+SM0->M0_CODFIL $ '0303' .OR. SM0->M0_CODIGO+SM0->M0_CODFIL $ '0106' // Ricardo Lima - 07/07/16
   DbSelectArea("SZR")
   DbSetOrder(1)
   DbSeek(xFilial("SZR") + MV_PAR24)   

Else
//------------------------------------------------
   DbSelectArea("SZR")
   DbSetOrder(1)
   DbSeek("02" + MV_PAR01)
Endif   

Linha += 10
oPrn:Say( Linha , 710  , "      P A R A M E T R O S  U T I L I Z A D O S" , oFont2)
Linha += 100
oPrn:Say( Linha , 710 , "DESCRICAO                 UNIDADE      PR. REAL    PR. PREV" , oFont4)
Linha += 60
oPrn:Say( Linha , 710 , "Tabela Precos Cabreuva:      " + MV_PAR01 , oFont4)
Linha += 60
oPrn:Say( Linha , 710 , "Tabela Precos Aracaju:       " + MV_PAR02 , oFont4)
Linha += 60
oPrn:Say( Linha , 710 , "Tabela Precos Manaus:        " + MV_PAR11 , oFont4)
Linha += 60
oPrn:Say( Linha , 710 , "Tabela Precos Distribuidora: " + MV_PAR12 , oFont4)
Linha += 60
//------------------------------------------------
// Incluido por Marion em 16/01/09 - Projeto Aruma
//------------------------------------------------
oPrn:Say( Linha , 710 , "Tabela Precos Estancia:      " + MV_PAR13 , oFont4)
Linha += 60
//------------------------------------------------
//------------------------------------------------
// Incluido por Alberto em 06/12/10 - Projeto Ponta Grossa
//------------------------------------------------
oPrn:Say( Linha , 710 , "Tabela Precos Ponta Grossa:      " + MV_PAR23 , oFont4)
Linha += 60
//------------------------------------------------

//Felipe - 09/10/13 - Projeto Teresina
oPrn:Say( Linha , 710 , "Tabela Precos Teresina:      " + MV_PAR24 , oFont4)
Linha += 60

oPrn:Say( Linha , 710 , "Preco Lata Refrigerante:     " + "US$/1000     " + ALLTRIM(Transform(MV_PAR03,"@E 9,999,999.9999")) + "     " + ALLTRIM(Transform(SZR->ZR_PR_REFR,"@E 9,999,999.9999")) , oFont4)
Linha += 60
//-----------------------------------------------------------
// Incluido por Marion em 02/02/09 - Projeto Aruma Lata 473ml
//-----------------------------------------------------------
oPrn:Say( Linha , 710 , "Preco Lata Refri Promo:      " + "US$/1000     " + ALLTRIM(Transform(MV_PAR18,"@E 9,999,999.9999")) + "     " + ALLTRIM(Transform(SZR->ZR_A_PREPR,"@E 9,999,999.9999")) , oFont4)
Linha += 60
oPrn:Say( Linha , 710 , "Preco Lata Refri 473ml:      " + "US$/1000     " + ALLTRIM(Transform(MV_PAR17,"@E 9,999,999.9999")) + "     " + ALLTRIM(Transform(SZR->ZR_A_PRRE4,"@E 9,999,999.9999")) , oFont4)
Linha += 60
oPrn:Say( Linha , 710 , "Preco Lata Refri 473ml Pr:   " + "US$/1000     " + ALLTRIM(Transform(MV_PAR19,"@E 9,999,999.9999")) + "     " + ALLTRIM(Transform(SZR->ZR_A_PR4PR,"@E 9,999,999.9999")) , oFont4)
Linha += 60
//-----------------------------------------------------------
oPrn:Say( Linha , 710 , "Preco Lata Cerveja:          " + "US$/1000     " + ALLTRIM(Transform(MV_PAR04,"@E 9,999,999.9999")) + "     " + ALLTRIM(Transform(SZR->ZR_PR_CERV,"@E 9,999,999.9999")) , oFont4)
Linha += 60
//-----------------------------------------------------------
// Incluido por Marion em 02/02/09 - Projeto Aruma Lata 473ml
//-----------------------------------------------------------
oPrn:Say( Linha , 710 , "Preco Lata Cerv Promo:       " + "US$/1000     " + ALLTRIM(Transform(MV_PAR15,"@E 9,999,999.9999")) + "     " + ALLTRIM(Transform(SZR->ZR_A_PCEPR,"@E 9,999,999.9999")) , oFont4)
Linha += 60
oPrn:Say( Linha , 710 , "Preco Lata Cerv 473ml:       " + "US$/1000     " + ALLTRIM(Transform(MV_PAR14,"@E 9,999,999.9999")) + "     " + ALLTRIM(Transform(SZR->ZR_A_PRCE4,"@E 9,999,999.9999")) , oFont4)
Linha += 60
oPrn:Say( Linha , 710 , "Preco Lata Cerv 473ml Pr:    " + "US$/1000     " + ALLTRIM(Transform(MV_PAR16,"@E 9,999,999.9999")) + "     " + ALLTRIM(Transform(SZR->ZR_A_PC4PR,"@E 9,999,999.9999")) , oFont4)
Linha += 60
//-----------------------------------------------------------
oPrn:Say( Linha , 710 , "Preco Lata Outros:           " + "US$/1000     " + ALLTRIM(Transform(MV_PAR05,"@E 9,999,999.9999")) + "     " + ALLTRIM(Transform(SZR->ZR_PR_OUTR,"@E 9,999,999.9999")) , oFont4)
Linha += 60
//-----------------------------------------------------------
// Incluido por Marion em 02/02/09 - Projeto Aruma Lata 473ml
//-----------------------------------------------------------
oPrn:Say( Linha , 710 , "Preco Lata Outr Promo:       " + "US$/1000     " + ALLTRIM(Transform(MV_PAR21,"@E 9,999,999.9999")) + "     " + ALLTRIM(Transform(SZR->ZR_A_POUPR,"@E 9,999,999.9999")) , oFont4)
Linha += 60
oPrn:Say( Linha , 710 , "Preco Lata Outr 473ml:       " + "US$/1000     " + ALLTRIM(Transform(MV_PAR20,"@E 9,999,999.9999")) + "     " + ALLTRIM(Transform(SZR->ZR_A_PROU4,"@E 9,999,999.9999")) , oFont4)
Linha += 60
oPrn:Say( Linha , 710 , "Preco Lata Outr 473ml Pr:    " + "US$/1000     " + ALLTRIM(Transform(MV_PAR22,"@E 9,999,999.9999")) + "     " + ALLTRIM(Transform(SZR->ZR_A_PO4PR,"@E 9,999,999.9999")) , oFont4)
Linha += 60
//-----------------------------------------------------------

oPrn:Say( Linha , 710 , "Preco Tampa Tradicional:     " + "US$/1000     " + ALLTRIM(Transform(MV_PAR06,"@E 9,999,999.9999")) + "     " + ALLTRIM(Transform(SZR->ZR_PR_TAMP,"@E 9,999,999.9999")) , oFont4)
Linha += 60
oPrn:Say( Linha , 710 , "Preco Tampa Colorida:        " + "US$/1000     " + ALLTRIM(Transform(MV_PAR07,"@E 9,999,999.9999")) + "     " + ALLTRIM(Transform(SZR->ZR_PR_TAM1,"@E 9,999,999.9999")) , oFont4)
Linha += 60
oPrn:Say( Linha , 710 , "Preco Tampa Promocional:     " + "US$/1000     " + ALLTRIM(Transform(MV_PAR08,"@E 9,999,999.9999")) + "     " + ALLTRIM(Transform(SZR->ZR_PR_TAM2,"@E 9,999,999.9999")) , oFont4)
Linha += 60       
oPrn:Say( Linha , 710 , "PTAX:                        " + "R$           " + ALLTRIM(Transform(MV_PAR09,"@E 9,999,999.9999")) + "      " + ALLTRIM(Transform(SZR->ZR_PTAX,"@E 9,999,999.9999")) , oFont4)
Linha += 60
oPrn:Say( Linha , 710 , "Valor Frete:                 " + "R$/CARGA     " + ALLTRIM(Transform(MV_PAR10,"@E 9,999,999.9999")), oFont4)
Linha += 250
oPrn:Say( Linha , 1010 , "R E S U M O  V A L O R E S" , oFont2)
Linha += 100
oPrn:Say( Linha , 1010 , "Valor R$:                   " + ALLTRIM(Transform(_nTotGeral,"@E 9,999,999,999.9999")), oFont4)
Linha += 60
oPrn:Say( Linha , 1010 , "Valor US$:                  " + ALLTRIM(Transform(_nTotGeral/MV_PAR09,"@E 9,999,999,999.9999")), oFont4)
Linha += 200
oPrn:Say( Linha , 1100 , "NCC"                , oFont2)
oPrn:Say( Linha , 1400 , "COMPLEMENTO PRECO"  , oFont2)

If _nTotGeral < 0
	oPrn:Say( Linha , 1020 , "X" , oFont2)
Else
	oPrn:Say( Linha , 1310 , "X" , oFont2)
EndIf

TRACO_QUADRAC
TRACO_QUADRAE
TRACO_QUADRAD
TRACO_QUADRAB

TRACO_QUADRAC1
TRACO_QUADRAE1
TRACO_QUADRAD1
TRACO_QUADRAB1

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CRWRebate ³ Autor ³ Adriano Marion        ³ Data ³05/04/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Grava dados para o cadastro de Rebate (PB2/PB1)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CRWRebate

Local _cNum    := Space(06) 
Local _nVlReb1 := 0
Local _nVlReb2 := 0
Local _nPercLt := 0
Local _nPercTp := 0
Local _nAno    := 0
Local _nMes    := 0
Local _nIpiReal   := 0
Local _nVlRepasse := 0
Local _nTpCea   := 0
Local _nTpArj   := 0
Local _nTpCBV   := 0
Local _nTpDist  := 0
Local _nTpARU   := 0
Local _nTpPG    := 0  //Alberto - 06/12/10- Projeto Ponta Grossa
Local _nTpTer   := 0  //Felipe - 09/10/13 - Projeto Teresina
Local _nVlIpi   := 0
Local _nVlPCof  := 0
Local _nPcofDev := 0
*--------------------------------------*
* Incluido por J.Francisco em 14/06/10 *
*--------------------------------------*

Local _nTamReb1  := 0
Local _nVlReb3   := 0
Local _nVlReb4   := 0
Local _nTamReb2  := 0
Local _nPercLT2  := 0
Local _nPercTP2  := 0
Local _nTamReb3  := 0
Local _nPercLT3  := 0
Local _nPercTP3  := 0
Local _nTamReb4  := 0
Local _nPercLT4  := 0
Local _nPercTP4  := 0
Local _cDescrR1  := SPACE(15)
Local _cDescrR2  := SPACE(15)
Local _cDescrR3  := SPACE(15)
Local _cDescrR4  := SPACE(15)
Local _cProporc  := "N"
Local _nPropT12  := 100.00
Local _nPropT16  := 100.00
Local _nTotQtam  := 0

If MsgYesNo("Deseja Gravar dados para o Cadastro de Provisoes/Rebate ?" ,"AVISO")
	
	@ 100,1 TO 500,650 DIALOG oREBDlg TITLE OemToAnsi("Grava dados para Provisoes/Rebate")
	@ 002,010 TO 175,310
	@ 010,018 Say "Numero:"
	@ 010,062 Get _cNum Size 50,50
	@ 025,018 Say "Ano (AAAA):"
	@ 025,062 Get _nAno Picture "9999" Valid _nAno >= 2005 .and. _nAno <= 2020 Size 50,50	
	@ 040,018 Say "Mes (MM):"
	@ 040,062 Get _nMes Picture "99" Valid _nMes >= 01 .and. _nMes <= 12 Size 50,50	

	@ 185,160 BMPBUTTON TYPE 01 ACTION Close(oREBDlg)
	Activate Dialog oREBDlg Centered          


	DbSelectArea("PB2")
	DbSetOrder(1)
	If !DbSeek(xFilial("PB2") + _cNum + _cCodCli + _cLojaCli) 
	   MsgAlert("Processo de Rebate nao encontrado para este cliente.")
	   Return
    Endif

	DbSelectArea("PB1")
	DbSetOrder(1)
	If DbSeek(xFilial("PB1") + _cNum + _cCodCli + _cLojaCli + StrZero(_nAno,4) + StrZero(_nMes,2)) 
       If PB1->PB1_STATUS == "F"
          MsgAlert("Processo ja encerrado para este mes.")
	      Return
	   Endif      	   
	   _dVencOutr := PB1_VEOUTR
       _dVencCamb := PB1_VECAMB
       _dVencReb1 := PB1_VEREB1
       _nVlReb1   := PB1_REBAT1
       _nTamReb1  := PB1_TAMRE1
       _nPercLT   := PB1_PERLAT
       _nPercTP   := PB1_PERTAM
       _cDescrR1  := PB1_DESRE1
       _dVencReb2 := PB1_VEREB2
       _nVlReb2   := PB1_REBAT2
       _nTamReb2  := PB1_TAMRE2
       _nPercLT2  := PB1_PERLT2
       _nPercTP2  := PB1_PERTP2
       _cDescrR2  := PB1_DESRE2
       _dVencReb3 := PB1_VEREB3
       _nVlReb3   := PB1_REBAT3
       _nTamReb3  := PB1_TAMRE3
       _nPercLT3  := PB1_PERLT3
       _nPercTP3  := PB1_PERTP3
       _cDescrR3  := PB1_DESRE3
       _dVencReb4 := PB1_VEREB4
       _nVlReb4   := PB1_REBAT4
       _nTamReb4  := PB1_TAMRE4
       _nPercLT4  := PB1_PERLT4
       _nPercTP4  := PB1_PERTP4
       _cDescrR4  := PB1_DESRE4
    Endif
    
	@ 100,1 TO 500,650 DIALOG oREBDlg TITLE OemToAnsi("Grava dados para Provisoes/Rebate")
	@ 002,010 TO 175,310

	@ 010,018 Say "Numero:"
	@ 010,062 Say _cNum 
	@ 025,018 Say "Ano (AAAA):"
	@ 025,062 Say _nAno
	@ 040,018 Say "Mes (MM):"
	@ 040,062 Say _nMes 
	@ 025,182 Say "Venc Outros:"
	@ 025,242 Get _dVencOutr Picture "@!" Valid !Empty(_dVencOutr) Size 50,50	
	@ 040,182 Say "Venc Cambial:"
	@ 040,242 Get _dVencCamb Picture "@!" Valid !Empty(_dVencCamb) Size 50,50	

 
	
	@ 070,070 Say "Rebate 1"
	@ 070,130 Say "Rebate 2"
	@ 070,190 Say "Rebate 3"
	@ 070,250 Say "Rebate 4"

	@ 085,018 Say "Vencto Rebate:"
	@ 100,018 Say "Vr.Rebate    :"
	@ 115,018 Say "Tam Reb 12/16:"
	@ 130,018 Say "%.Reb Lt     :"
	@ 145,018 Say "%.Reb TP     :"
	@ 160,018 Say "Descrição Reb:"


	@ 085,062 Get _dVencReb1 Picture "@!" Valid !Empty(_dVencReb1) .or. (Empty(_dVencReb1) .and. _nTamReb1 = 0) Size 50,50	
	@ 100,062 Get _nVlReb1   Picture "@E 999,999.9999" Size 50,50
	@ 115,062 Get _nTamReb1  Picture "99" Valid _nTamReb1 = 12 .or. _nTamReb1 = 16 .or. _nTamReb1 = 0 Size 50,50
	@ 130,062 Get _nPercLT   Picture "@E 9,999.9999" Size 50,50
	@ 145,062 Get _nPercTP   Picture "@E 9,999.9999" Size 50,50
	@ 160,062 Get _cDescrR1  Picture "@!" Size 50,50

	@ 085,122 Get _dVencReb2 Picture "@!" Valid !Empty(_dVencReb2) .or. (Empty(_dVencReb2) .and. _nTamReb2 = 0) Size 50,50	
	@ 100,122 Get _nVlReb2   Picture "@E 999,999.9999" Size 50,50
	@ 115,122 Get _nTamReb2  Picture "99" Valid _nTamReb2 = 12 .or. _nTamReb2 = 16 .or. _nTamReb2 = 0 Size 50,50
	@ 130,122 Get _nPercLT2  Picture "@E 9,999.9999" Size 50,50
	@ 145,122 Get _nPercTP2  Picture "@E 9,999.9999" Size 50,50
	@ 160,122 Get _cDescrR2  Picture "@!" Size 50,50

	@ 085,182 Get _dVencReb3 Picture "@!" Valid !Empty(_dVencReb3) .or. (Empty(_dVencReb3) .and. _nTamReb3 = 0) Size 50,50	
	@ 100,182 Get _nVlReb3   Picture "@E 999,999.9999" Size 50,50
	@ 115,182 Get _nTamReb3  Picture "99" Valid _nTamReb3 = 12 .or. _nTamReb3 = 16 .or. _nTamReb3 = 0 Size 50,50
	@ 130,182 Get _nPercLT3  Picture "@E 9,999.9999" Size 50,50
	@ 145,182 Get _nPercTP3  Picture "@E 9,999.9999" Size 50,50
	@ 160,182 Get _cDescrR3  Picture "@!" Size 50,50

	@ 085,242 Get _dVencReb4 Picture "@!" Valid !Empty(_dVencReb4) .or. (Empty(_dVencReb4) .and. _nTamReb4 = 0) Size 50,50	
	@ 100,242 Get _nVlReb4   Picture "@E 999,999.9999" Size 50,50
	@ 115,242 Get _nTamReb4  Picture "99" Valid _nTamReb4 = 12 .or. _nTamReb4 = 16 .or. _nTamReb4 = 0 Size 50,50
	@ 130,242 Get _nPercLT4  Picture "@E 9,999.9999" Size 50,50
	@ 145,242 Get _nPercTP4  Picture "@E 9,999.9999" Size 50,50
	@ 160,242 Get _cDescrR4  Picture "@!" Size 50,50

		
	@ 185,160 BMPBUTTON TYPE 01 ACTION Close(oREBDlg)
	Activate Dialog oREBDlg Centered          

*--------------------------------------*

	DbSelectArea("PB2")
	DbSetOrder(1)
	If !DbSeek(xFilial("PB2") + _cNum + _cCodCli + _cLojaCli) 
	   MsgAlert("Processo de Rebate nao encontrado para este cliente.")
	   Return
	Else
*--------------------------------------*
* Incluido por J.Francisco em 14/06/10 *
*--------------------------------------*
//       _nVlReb1 := PB2->PB2_REB1
//       _nVlReb2 := _nRebate2
//       _nVlReb2 := PB2->PB2_REB2
//       _nPercLt := PB2->PB2_PERCLT
//       _nPercTp := PB2->PB2_PERCTP
*--------------------------------------*
       _nPr_tamp := 0
       
       //Calcula valor da recuperacao de impostos
       DbSelectArea("ACECAM")
       DbGoTop()
       Do While !Eof()
          If ACECAM->TIPO = 'L'          
             DbSkip()
             Loop
          Endif   
          If ACECAM->FILIAL == "MA"
	         _nTpCea := _nTpCea + ACECAM->QUANT
		       *----------------------
    		   * Alberto - 01/10/07
		       *----------------------
			   DbSelectArea("SZS")
			   DbSetOrder(1)
	    	   If DbSeek("01" + SZR->ZR_CODTAB+ACECAM->CODPRO) 
    	    	  _nPr_tamp := SZS->ZS_PRCVEN
		       Endif 
          ElseIf ACECAM->FILIAL == "02"
	         _nTpArj := _nTpArj + ACECAM->QUANT
          ElseIf ACECAM->FILIAL == "DI"
	         _nTpDist := _nTpDist + ACECAM->QUANT
          ElseIf ACECAM->FILIAL == "01"
	         _nTpCBV := _nTpCBV + ACECAM->QUANT
          //------------------------------------------------
          // Incluido por Marion em 16/01/09 - Projeto Aruma
          //------------------------------------------------
          ElseIf ACECAM->FILIAL == "AR"
	         _nTpARU := _nTpARU + ACECAM->QUANT
          //------------------------------------------------         
          //------------------------------------------------
          // Incluido por Alberto em 06/12/10 - Projeto Ponta Grossa
          //------------------------------------------------
          ElseIf ACECAM->FILIAL == "04"
	         _nTpPG := _nTpPG + ACECAM->QUANT
          //------------------------------------------------         
          
          //Felipe -  09/10/13 - Projeto Teresina
          ElseIf ACECAM->FILIAL == "03"
	         _nTpTer := _nTpTer + ACECAM->QUANT
          
          Endif
          
          DbSelectArea("ACECAM")
          DbSkip()
       Enddo   		             

       //Calcula valor da recuperacao do IPI
       _nIpiReal   := (_nPr_Tamp / SZR->ZR_PTAX) * PB2->PB2_IPIPER / 100                
       *----------------------
       _nVlRepasse := (_nIpiReal - PB2->PB2_IPIDEV) * PB2->PB2_IMPREP / 100
       //------------------------------------------------
       // Incluido por Marion em 16/01/09 - Projeto Aruma
       //------------------------------------------------
       If SM0->M0_CODIGO+SM0->M0_CODFIL $ "0301" .or. SM0->M0_CODIGO+SM0->M0_CODFIL $ "0105" // Ricardo Lima - 07/07/16
          _nVlIPI     := _nVlRepasse * _nTpARU
       Elseif SM0->M0_CODIGO+SM0->M0_CODFIL $ "0104" //Incluido por Alberto em 06/12/10 - Projeto Ponta Grossa
          _nVlIPI     := _nVlRepasse * _nTpPG
       Elseif SM0->M0_CODIGO+SM0->M0_CODFIL $ "0303" .OR. SM0->M0_CODIGO+SM0->M0_CODFIL $ "0106" // Ricardo Lima - 07/07/16 //Felipe - 09/10/13 - Projeto Teresina
          _nVlIPI     := _nVlRepasse * _nTpTer          
       Else
          _nVlIPI     := _nVlRepasse * _nTpCea          
       Endif   

       //Calculo valor da recuperacai do Pis/Cofins
       _nPcofDev    := SZR->ZR_PR_TAMP / (1-(TRBSZH->ALIQICM/100)-(PB2->PB2_PCOFFA/100)) * (PB2->PB2_PCOFFA/100)  
       _nPcofReal   := SZR->ZR_PR_TAMP / (1-(TRBSZH->ALIQICM/100)-(PB2->PB2_PCOFCR/100)) * (PB2->PB2_PCOFCR/100)        
       _nVlRepasse  := (_nPcofReal - _nPcofDev - PB2->PB2_PCOFDE) * PB2->PB2_IMPREP / 100

*--------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 28/10/10                        		   *
*--------------------------------------------------------------*
		_nVlPCof    := _nVlRepasse * _nTpCea
*--------------------------------------------------------------*

       *----------------------
       * Alberto - 28/09/07
       *----------------------
	   DbSelectArea("SZS")
	   DbSetOrder(3)
       If DbSeek(xFilial("SZS") + SZR->ZR_CODTAB) 
          _nPr_tamp := SZS->ZS_PRCVEN
       Else
          _nPr_tamp := 0
       Endif 
       *----------------------


	   DbSelectArea("PB1")
	   DbSetOrder(1)
       If DbSeek(xFilial("PB1") + _cNum + _cCodCli + _cLojaCli + StrZero(_nAno,4) + StrZero(_nMes,2)) 
	      If PB1->PB1_STATUS == "F"
             MsgAlert("Processo ja encerrado para este mes.")
	         Return	   
	      Else
	         If MsgYesNo("Processo ja gravado para este cliente/periodo. Deseja regravar ?" ,"AVISO")
	            If RecLock("PB1",.f.)
  	               PB1->PB1_FILIAL := xFilial("PB1")
	               PB1->PB1_NUM    := _cNum
	               PB1->PB1_CODCLI := _cCodCli
   	               PB1->PB1_LOJACL := _cLojaCli
	               PB1->PB1_ANOMES := Val(StrZero(_nAno,4)+StrZero(_nMes,2))
*--------------------------------------*
* Incluido por J.Francisco em 14/06/10 *
*--------------------------------------*
	               PB1->PB1_VOLLAT := _nTotQL12+_nTotQL16
 	               PB1->PB1_VOLTAM := _nTotQT12+_nTotQT16
//	               PB1->PB1_VOLLAT := _nTotQL
// 	               PB1->PB1_VOLTAM := _nTotQT
*--------------------------------------*
	               PB1->PB1_VOLCEA := _nTpCEA
	               PB1->PB1_VOLARJ := _nTpARJ
	               PB1->PB1_VOLDIS := _nTpDist
	               PB1->PB1_VOLCBV := _nTpCBV
                   //------------------------------------------------
                   // Incluido por Marion em 16/01/09 - Projeto Aruma
                   //------------------------------------------------
                   PB1->PB1_VOLARU := _nTpARU	               
                   //------------------------------------------------	               
                   //------------------------------------------------
                   // Incluido por Alberto em 06/12/10 - Projeto Ponta Grossa
                   //------------------------------------------------
                   PB1->PB1_VOLPG := _nTpPG
                   //------------------------------------------------	               

                   //Felipe - 09/10/13 - Projeto Teresina
                    PB1->PB1_VOLTER := _nTpTer
                    
	               PB1->PB1_PTAX   := MV_PAR09
	               PB1->PB1_PTAXFA := SZR->ZR_PTAX
*--------------------------------------*
* Incluido por J.Francisco em 14/06/10 *
*--------------------------------------*
   	               PB1->PB1_REBAT1 := _nVlReb1
   	               PB1->PB1_REBAT2 := _nVlReb2
   	               PB1->PB1_REBAT3 := _nVlReb3
   	               PB1->PB1_REBAT4 := _nVlReb4
  	               PB1->PB1_PERLAT := _nPercLt
   	               PB1->PB1_PERTAM := _nPercTp
  	               PB1->PB1_PERLT2 := _nPercLt2
   	               PB1->PB1_PERTP2 := _nPercTp2
  	               PB1->PB1_PERLT3 := _nPercLt3
   	               PB1->PB1_PERTP3 := _nPercTp3
  	               PB1->PB1_PERLT4 := _nPercLt4
  	               PB1->PB1_PERTP4 := _nPercTp4
  	               if (_nTotQT12 <> 0 .and. _nTotQT16 <> 0) .or. (_nTotQT12 == 0 .and. _nTotQT16 == 0)
  	                  _cProporc  := "N"
  	               Else
  	                  _cProporc  := "S"
  	                  _nPropT12  := (_nTotQL12 / (_nTotQL12 +_nTotQL16) * 100)
  	                  _nPropT16  := (_nTotQL16 / (_nTotQL12 +_nTotQL16) * 100)
                      _nTotQtam  := (_nTotQT12 + _nTotQT16)
                   *--------------------------------------*
                   * Alterado por J.Francisco em 02/08/10 *
                   *--------------------------------------*
                      if _nPropT12 <> 0 .or. _nPropT16 <> 0
                         _nTotQT12  := (_nTotQtam * _nPropT12) / 100
                         _nTotQT16  := (_nTotQtam * _nPropT16) / 100
                      Else
                         _nTotQT12  := _nTotQtam
                         _nTotQT16  := _nTotQtam
                      Endif
  	               Endif   
                   IF _nTamReb1 = 12
   	                  PB1->PB1_TOTRE1 := (_nTotQL12*(_nVlReb1*_nPercLt/100)) + (_nTotQT12*(_nVlReb1*_nPercTp/100))
   	               ElseIF _nTamReb1 = 16   
   	                  PB1->PB1_TOTRE1 := (_nTotQL16*(_nVlReb1*_nPercLt/100)) + (_nTotQT16*(_nVlReb1*_nPercTp/100))
   	               Endif   
                   IF _nTamReb2 = 12
                      PB1->PB1_TOTRE2 := (_nTotQL12*(_nVlReb2*_nPercLt2/100)) + (_nTotQT12*(_nVlReb2*_nPercTp2/100))
                   ElseIF _nTamReb2 = 16
                      PB1->PB1_TOTRE2 := (_nTotQL16*(_nVlReb2*_nPercLt2/100)) + (_nTotQT16*(_nVlReb2*_nPercTp2/100))
                   Endif   
                   IF _nTamReb3 = 12
                      PB1->PB1_TOTRE3 := (_nTotQL12*(_nVlReb3*_nPercLt3/100)) + (_nTotQT12*(_nVlReb3*_nPercTp3/100))
                   ElseIF _nTamReb3 = 16
                      PB1->PB1_TOTRE3 := (_nTotQL16*(_nVlReb3*_nPercLt3/100)) + (_nTotQT16*(_nVlReb3*_nPercTp3/100))
                   Endif   
                   IF _nTamReb4 = 12
                      PB1->PB1_TOTRE4 := (_nTotQL12*(_nVlReb4*_nPercLt4/100)) + (_nTotQT12*(_nVlReb4*_nPercTp4/100))
                   ElseIF _nTamReb4 = 16
                      PB1->PB1_TOTRE4 := (_nTotQL16*(_nVlReb4*_nPercLt4/100)) + (_nTotQT16*(_nVlReb4*_nPercTp4/100))
                   Endif   
                   *--------------------------------------*
// 	               PB1->PB1_TOTRE1 := (_nTotQL*(_nVlReb1*_nPercLt/100)) + (_nTotQT*(_nVlReb1*_nPercTp/100))
//                 PB1->PB1_TOTRE2 := (_nTotQL*(_nVlReb2*_nPercLt/100)) + (_nTotQT*(_nVlReb2*_nPercTp/100))
	               PB1->PB1_VEREB1 := _dVencReb1 
                   PB1->PB1_VEREB2 := _dVencReb2
	               PB1->PB1_VEREB3 := _dVencReb3 
                   PB1->PB1_VEREB4 := _dVencReb4
	               PB1->PB1_TAMRE1 := _nTamReb1 
                   PB1->PB1_TAMRE2 := _nTamReb2
	               PB1->PB1_TAMRE3 := _nTamReb3 
                   PB1->PB1_TAMRE4 := _nTamReb4
                   PB1->PB1_DESRE1 := _cDescrR1
                   PB1->PB1_DESRE2 := _cDescrR2
                   PB1->PB1_DESRE3 := _cDescrR3
                   PB1->PB1_DESRE4 := _cDescrR4
                   
*--------------------------------------*
   	               PB1->PB1_CAMBIA := _nTotGeral* -1
                   PB1->PB1_VEOUTR := _dVencOutr
                   PB1->PB1_VECAMB := _dVencCamb
   	               PB1->PB1_PRTPPR := SZR->ZR_PR_TAMP
			       *----------------------
			       * Alberto - 28/09/07
			       *----------------------
   	               PB1->PB1_PRTPBR := _nPr_Tamp
			       *----------------------
   	               PB1->PB1_ALQICM := TRBSZH->ALIQICM
   	               PB1->PB1_VLIPI  := _nVlIpi * -1
   	               PB1->PB1_VLPCOF := _nVlPCof * -1
   	               PB1->PB1_STATUS := "A"
   	               MsUnlock()
   	            Endif
             Endif
	      Endif      
	   Else         
          If RecLock("PB1",.t.)
             PB1->PB1_FILIAL := xFilial("PB1")
	         PB1->PB1_NUM    := _cNum
	         PB1->PB1_CODCLI := _cCodCli
   	         PB1->PB1_LOJACL := _cLojaCli
	         PB1->PB1_ANOMES := Val(StrZero(_nAno,4)+StrZero(_nMes,2))
*--------------------------------------*
* Incluido por J.Francisco em 14/06/10 *
*--------------------------------------*
             PB1->PB1_VOLLAT := _nTotQL12+_nTotQL16
             PB1->PB1_VOLTAM := _nTotQT12+_nTotQT16
//	         PB1->PB1_VOLLAT := _nTotQL
//	         PB1->PB1_VOLTAM := _nTotQT
*--------------------------------------*
             PB1->PB1_VOLCEA := _nTpCEA
             PB1->PB1_VOLARJ := _nTpARJ
             PB1->PB1_VOLDIS := _nTpDist
             PB1->PB1_VOLCBV := _nTpCBV
             //------------------------------------------------
             // Incluido por Marion em 16/01/09 - Projeto Aruma
             //------------------------------------------------
             PB1->PB1_VOLARU := _nTpARU
             //------------------------------------------------
             //------------------------------------------------
             // Incluido por Alberto em 06/12/10 - Projeto Ponta Grossa
             //------------------------------------------------
             PB1->PB1_VOLPG := _nTpPG
             //------------------------------------------------ 

             //Felipe - 09/10/13 - Projeto Teresina
             PB1->PB1_VOLTER := _nTpTer             
             
	         PB1->PB1_PTAX   := MV_PAR09
             PB1->PB1_PTAXFA := SZR->ZR_PTAX
*--------------------------------------*
* Incluido por J.Francisco em 14/06/10 *
*--------------------------------------*
   	         PB1->PB1_REBAT1 := _nVlReb1
   	         PB1->PB1_REBAT2 := _nVlReb2
   	         PB1->PB1_REBAT3 := _nVlReb3
   	         PB1->PB1_REBAT4 := _nVlReb4
  	         PB1->PB1_PERLAT := _nPercLt
   	         PB1->PB1_PERTAM := _nPercTp
  	         PB1->PB1_PERLT2 := _nPercLt2
   	         PB1->PB1_PERTP2 := _nPercTp2
  	         PB1->PB1_PERLT3 := _nPercLt3
   	         PB1->PB1_PERTP3 := _nPercTp3
  	         PB1->PB1_PERLT4 := _nPercLt4
  	         PB1->PB1_PERTP4 := _nPercTp4
             if (_nTotQT12 <> 0 .and. _nTotQT16 <> 0) .or. (_nTotQT12 == 0 .and. _nTotQT16 == 0)
                _cProporc  := "N"
             Else
                _cProporc  := "S"
                _nPropT12  := (_nTotQL12 / (_nTotQL12 +_nTotQL16) * 100)
                _nPropT16  := (_nTotQL16 / (_nTotQL12 +_nTotQL16) * 100)
                _nTotQtam  := (_nTotQT12 + _nTotQT16)
                *--------------------------------------*
                * Alterado por J.Francisco em 02/08/10 *
                *--------------------------------------*
                if _nPropT12 <> 0 .or. _nPropT16 <> 0
                   _nTotQT12  := (_nTotQtam * _nPropT12) / 100
                   _nTotQT16  := (_nTotQtam * _nPropT16) / 100
                Else
                   _nTotQT12  := _nTotQtam
                   _nTotQT16  := _nTotQtam
                Endif     
             Endif   
             IF _nTamReb1 = 12
   	            PB1->PB1_TOTRE1 := (_nTotQL12*(_nVlReb1*_nPercLt/100)) + (_nTotQT12*(_nVlReb1*_nPercTp/100))
   	         ElseIF _nTamReb1 = 16
   	            PB1->PB1_TOTRE1 := (_nTotQL16*(_nVlReb1*_nPercLt/100)) + (_nTotQT16*(_nVlReb1*_nPercTp/100))
   	         Endif   
             IF _nTamReb2 = 12
                PB1->PB1_TOTRE2 := (_nTotQL12*(_nVlReb2*_nPercLt2/100)) + (_nTotQT12*(_nVlReb2*_nPercTp2/100))
             ElseIF _nTamReb2 = 16
                PB1->PB1_TOTRE2 := (_nTotQL16*(_nVlReb2*_nPercLt2/100)) + (_nTotQT16*(_nVlReb2*_nPercTp2/100))
             Endif   
             IF _nTamReb3 = 12
                PB1->PB1_TOTRE3 := (_nTotQL12*(_nVlReb3*_nPercLt3/100)) + (_nTotQT12*(_nVlReb3*_nPercTp3/100))
             ElseIF _nTamReb3 = 16
                PB1->PB1_TOTRE3 := (_nTotQL16*(_nVlReb3*_nPercLt3/100)) + (_nTotQT16*(_nVlReb3*_nPercTp3/100))
             Endif   
             IF _nTamReb4 = 12
                PB1->PB1_TOTRE4 := (_nTotQL12*(_nVlReb4*_nPercLt4/100)) + (_nTotQT12*(_nVlReb4*_nPercTp4/100))
             ElseIF _nTamReb4 = 16
                PB1->PB1_TOTRE4 := (_nTotQL16*(_nVlReb4*_nPercLt4/100)) + (_nTotQT16*(_nVlReb4*_nPercTp4/100))
             Endif   
               *--------------------------------------*
// 	         PB1->PB1_TOTRE1 := (_nTotQL*(_nVlReb1*_nPercLt/100)) + (_nTotQT*(_nVlReb1*_nPercTp/100))
//           PB1->PB1_TOTRE2 := (_nTotQL*(_nVlReb2*_nPercLt/100)) + (_nTotQT*(_nVlReb2*_nPercTp/100))
             PB1->PB1_VEREB1 := _dVencReb1 
             PB1->PB1_VEREB2 := _dVencReb2
             PB1->PB1_VEREB3 := _dVencReb3 
             PB1->PB1_VEREB4 := _dVencReb4
             PB1->PB1_TAMRE1 := _nTamReb1 
             PB1->PB1_TAMRE2 := _nTamReb2
             PB1->PB1_TAMRE3 := _nTamReb3 
             PB1->PB1_TAMRE4 := _nTamReb4
             PB1->PB1_DESRE1 := _cDescrR1
             PB1->PB1_DESRE2 := _cDescrR2
             PB1->PB1_DESRE3 := _cDescrR3
             PB1->PB1_DESRE4 := _cDescrR4
*--------------------------------------*
   	         PB1->PB1_CAMBIA := _nTotGeral*-1
             PB1->PB1_VEOUTR := _dVencOutr
             PB1->PB1_VECAMB := _dVencCamb
             PB1->PB1_PRTPPR := SZR->ZR_PR_TAMP
             *----------------------
	         * Alberto - 28/09/07
	         *----------------------
   	            PB1->PB1_PRTPBR := _nPr_Tamp
	         *----------------------
             PB1->PB1_ALQICM := TRBSZH->ALIQICM
             PB1->PB1_VLIPI  := _nVlIpi * -1
             PB1->PB1_VLPCOF := _nVlPCof * -1
   	         PB1->PB1_STATUS := "A"
             MsUnlock()
   	      Endif 	         
	   Endif
    Endif
Endif

Return 