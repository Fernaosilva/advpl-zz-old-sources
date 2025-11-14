#include "rwmake.ch"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ J.Francisco  ³29/10/10³ Projeto Produtos Novos  A024-10   			   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

User Function CRWFAT04(_cCodPro,_cCodTes)
//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CRWFAT04 ³ Autor ³ Felipe Geraldo        ³ Data ³   22.05.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o valor do produto com  impostos(Projeto Pricelist)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CRWFAT04                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Marion       ³21/01/09³ Projeto Aruma - Lata 473 ML                     ³±±   
±±³ Allan Bonfim ³07/06/10³ Tratamento PA19 - Chamado 197981				³±± 
±±³ Alberto      ³05/01/11³ Alteracao no calculo do preco de venda,quando o ³±±    
±±³ 			 ³		  ³ TES possuir diferimento de ICMS.Alteracao para  ³±±
±±³ 			 ³		  ³ atender a legislacao do estado do Parana,planta ³±±
±±³ 			 ³   	  ³ Ponta Grossa.Chamado 208.430                    ³±±
±±³ J.Francisco  ³17/01/11³ Projeto Produtos Novos           				³±±  
±±³              ³        ³ Chamado : 208014 Projeto A024/10                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo³25/04/12³PROJETO 012/12 - Configuracao de DANFE p/ EXPOR- ³±±
±±³CH 241662	 ³        ³TACAO - Tratamento para PIS/COFINS Isento        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA  ³11/04/16³ altera calculo para considerar tes aliquota ou  ³±±
±±³ 			 ³		  ³ tes isento. CHAMADO: 344946                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

_cAlias   := GetArea()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ J.Francisco  ³17/01/11³ Projeto Produtos Novos  A024-10   			   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

_nAliqPis := GetMv("MV_TXPIS")
_nAliqCof := GetMv("MV_TXCOFIN")
_nValImp  := (_nAliqPis + _nAliqCof) / 100
_nPrcVen  := 0
_nPiCfPauta := 0
_nPiCfAliq  := 0
_nPtax    := M->ZR_PTAX
_cPauta   := ' '

dbSelectArea("PBS")
dbSetOrder(1) 
If  dbSeek(xFilial("PBS")+M->ZR_CODTAB+Posicione("SB1",1,xFilial("SB1")+_cCodPro, "B1_GRUPO"))
    
    _nPrcPreco := (PBS->PBS_A_PVUS * _nPtax) + PBS->PBS_A_PVRL
    
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1") + M->ZR_CLIENTE + M->ZR_LOJACLI)
	_cEstCli  := SA1->A1_EST
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+_cCodPro)

    _cPauta := Posicione("SBM",1,xFilial("SBM")+SB1->B1_GRUPO, "BM_A_PCPTA")  
    
    // RICARDO LIMA - 11/04/16
    if M->ZR_A_VLIS = "S"
	 _cPauta := 'I' 
	endif
    
	If !ALLTRIM(SB1->B1_TIPO) $ "ME/AF"	    
		If _cPauta == 'S'
			_nPiCfPauta := (SB1->B1_VLR_PIS + SB1->B1_VLR_COF)
		
		//Felipe Geraldo - 25/04/12 - Tratamento para PIS/COFINS Isento
		ElseIf _cPauta == 'I'
			_nPiCfPauta := 0
 			_nPiCfAliq  := 0
 						
		Else	   
 			_nPiCfAliq  := _nValImp
		Endif    
	Endif   
	 
	dbSelectArea("SZH")
	dbSetOrder(1)
	If dbSeek(xFilial("SZH")+_cEstCli)
		_nAliqIcm := SZH->ZH_ALIQICM
	Else
		_nAliqIcm := 0
	EndIf
	
    IF !Empty(_cCodTes)
	   dbSelectArea("SF4")
	   dbSetOrder(1)
	   if dbSeek(xFilial("SF4")+_cCodTes) .And. F4_ICMSDIF == '3'
	      _nValIcm  := IIF(SF4->F4_PICMDIF<>0,Round(   (  ( _nAliqIcm * (100 - SF4->F4_PICMDIF) ) / 10000) ,2),_nAliqIcm / 100)
	   Else   	
	      _nValIcm  := _nAliqIcm / 100
	   Endif
	Else
	   _nValIcm  := _nAliqIcm / 100	
	Endif   
	
	_nPrcVen := Round( ( (_nPrcPreco + _nPiCfPauta) / (1 - (_nValIcm + _nPiCfAliq) ) ) ,4) 
	
Endif 


//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

RestArea(_cAlias)

Return (_nPrcVen)