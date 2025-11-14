#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"             
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUFAT28  ³AUTOR: ³Valdir Faria                     ³DATA: ³ 05/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Gera NF de Sucata									                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³Chamado³ ALTERACAO OCORRIDA 			                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    |14/08/08| Geracao de movimentos no SD3 e SDB                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    |30/09/08| Revisao tamanho Nota fiscal  		                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Marion        |18/03/09|165589 |Tratamento Serie - Chamado 165589 	            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    |24/04/09|       |Correcao especie da nota (Nota Fiscal eletronica³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    |08/09/09|       |Correcao local padrao	          		    	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Katia (JMJ)   |24/02/10|       |Ajuste no pulo de numeração das notas fiscais   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane     |05/04/10|       |Nao arredondar as casas decimais	  		    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane     |05/04/10|       |Acertar a tabela de numeracao da nota fiscal    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Allan Bonfim  |04/10/10|204977 |Correção quantidade sucata - Chamado 204977     ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Allan Bonfim  |04/02/11|212046 |Correção geração nota sucata - Chamado 212046   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane     |10/10/11|       |Acertar a tabela de numeracao da nota fiscal    ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Fernando Avela|27/06/12|       |Projeto de Migracao PROTHEUS 11                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane     |18/07/13|274794 |Tirei o cgiabardo da variavel _lPrimeiro        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    |10/11/14|308848 |Melhorias na validação de consistencias das     ³±±
±±³               |        |       |informações.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³06/03/15³316822 ³Projeto A005/15 - Grava campo F1_HORA           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    |03/07/17|362811 | Ajuste de Layout Protheus 12                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User function ALUFAT28()

Local _oDlg
Private _lTemRet:=.f.
Private _lTemSuc:=.f.
Private _lInverte	:= .F.
Private _cArqTrb3  := CriaTrab(NIL,.F.)

Private _cArq  := CriaTrab(NIL,.F.)
Private _nOpca	  := 0
Private _aButton   := {}
Private nUsado	  := 0
Private _cMarca    := Getmark()
Private _nItens:=0
Private _aSize  	  := MsAdvSize(,.F.,400)
Private _aObjects  := { { 50, 25, .T., .F. } , { 250, 900, .T., .T. }}
Private _aInfo     := { _aSize[ 1 ], _aSize[ 2 ], _aSize[ 3 ], _aSize[ 4 ], 5, 5 }
Private aPosObj   := MsObjSize( _aInfo, _aObjects, .T. )
Private _aCores := {{'PBF_TIPOMV = "SUC"', 'BR_AMARELO' }}  

aadd(_aButton , {"BAR",{ || _fLegFech()}, "Legenda"} )

Private _acampos	:= {	 {"PBF_OK"        ,"C",02,0 },;
{"PBF_FILIAL" ,"C",02,0 },;
{"PBF_TIPOMV" ,"C",03,0 },;
{"PBF_CODONS" ,"C",08,0 },;
{"PBF_PROC" ,"C",6,0 }}

Private _acampos2 := {	 {"PBF_OK",,"Ok",""},;
{"PBF_CODONS" ,,"On Site","@X",""},;
{"PBF_TIPOMV" ,,"Tipo Mov","@X",""},;
{"PBF_PROC"   ,,"Processo","@X",""}}

While .t.
  CrwFFil()
  define msDialog _oDlg title 'Retorno' from 00,00 to 480,980 pixel

  If SELECT("TFAT2")<>0
     TFAT2->(DbCloseArea())
  EndIf

  _cChave  := "PBF_CODONS+PBF_PROC+PBF_TIPOMV"
  dbcreate(_cArqTrb3,_aCampos)
  dbUseArea(.T.,,_cArqTrb3,"TFAT2",.F.,.F.)

  IndRegua("TFAT2",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")

  PBF->(dbsetorder(1))
  PBF->(dbgotop())
  
  while PBF->(!eof())
    DbSelectArea("TFAT2")
    
    IF !TFAT2->(dbseek(PBF->PBF_CODONS+PBF->PBF_PROC)) .AND. TFAT2->(RecLock("TFAT2",.T.))

	   TFAT2->PBF_CODONS := PBF->PBF_CODONS
	   TFAT2->PBF_PROC   := PBF->PBF_PROC
	   TFAT2->PBF_TIPOMV := PBF->PBF_TIPOMV
	   TFAT2->(MsUnlock())
	Endif
    DbSelectArea("PBF")
	PBF->(dbskip())
	
  Enddo
  TFAT2->(DbGotop())
  _oMark:=MsSelect():New("TFAT2","PBF_OK","",_aCampos2,_lInverte,@_cMarca,{035, 005, 240, 470},,,,,_aCores)
  _oMark:bMark:= {|| FECHMark(_cMarca)}
  _oMark:oBrowse:bAllMark := {||RdMarkAll("TFAT2", _oMark, _cMarca,"PBF_OK")}
  _oMark:oBrowse:lhasMark = .T.
  _oMark:oBrowse:lCanAllmark := .F.

 _nOpca    := 0

 ACTIVATE MSDIALOG _oDlg ON INIT EnchoiceBar(_oDlg,{||iif(VldTela(),(_nOpca:=1,_oDlg:End()),_oDlg:refresh())},{||(_nOpca:=2, _oDlg:End())},,_aButton)

 If _nOpca == 1 // Se confirmado o processamento
   If _nItens<>0
   U_fAltdBase(.t.)
   Processa({|| _fCRWPROC()},"Aguarde ...")
   U_fAltdBase(.f.)
   _nItens:=0
   Endif

 EndIf

 If SELECT("TFAT2")<>0
	TFAT2->(dbclosearea())
 EndIf
 If _nOpca == 2 // Saida
    Exit
 EndIf

End

dbSelectArea("PBF")
RetIndex("PBF")
dbSetOrder(1)
Ferase(_cArqTrb3+OrdBagExt())

Return

Static Function _fCRWPROC()

_cArqTrb4  := CriaTrab(NIL,.F.)  

Private _acampos	:= {	 {"PB6_OK"        ,"C",02,0 },;
{"PB6_FILIAL" ,"C",02,0 },;
{"PB6_CODONS" ,"C",08,0 },;
{"PB6_CODETI ","C",10,0 },;
{"PB6_CODPRO" ,"C",15,0 },;
{"PB6_REC"  ,"N",10,0 },;
{"PB6_QUANT" ,"N",17,3 }}

If SELECT("TFAT")<>0
   TFAT->(DbCloseArea())
EndIf

Incproc("Analisando informações....")

_cChave  := "PB6_CODONS+PB6_CODPRO+PB6_CODETI"
dbcreate(_cArqTrb4,_aCampos)
dbUseArea(.T.,,_cArqTrb4,"TFAT",.F.,.F.)

IndRegua("TFAT",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")

TFAT2->(DbGoTop())

_lgrv := .f.

 
//*  Alterado por Allan Bonfim - 04/10/2010                              
                        
//_cNumsuc := ""         

_aArea	:= GetArea()
Begin Transaction

  While !TFAT2->(eof())

 
//*  Alterado por Cristiane - 10/10/2011                                *
                        
      IF !Empty(TFAT2->PBF_OK)    
		//_cNumsuc := TFAT2->PBF_PROC
   
		_cQuery := " SELECT PBF_CODETI,PB6_CODONS,PB6_CODETI,PB6_CODPRO,PB6_QUANT,PB6.R_E_C_N_O_ AS PB6_RECNO FROM " + RETSQLNAME("PBF") + " PBF "
		_cQuery += " INNER JOIN " + RETSQLNAME("PB6") + " PB6 "
		//_cQuery += " ON (PBF_CODONS = PB6_CODONS AND PBF_CODETI = PB6_CODETI AND PBF_QUANT  = PB6_QUANT AND PBF_TIPOMV = PB6_TIPOMV AND PBF_FILIAL = PB6_FILIAL AND PBF_CODPRO = PB6_CODPRO) "
		_cQuery += " ON (PBF_CODONS = PB6_CODONS AND PBF_CODETI = PB6_CODETI AND PBF_TIPOMV = PB6_TIPOMV AND PBF_FILIAL = PB6_FILIAL AND PBF_CODPRO = PB6_CODPRO) "
		_cQuery += " WHERE PBF_PROC = '" + TFAT2->PBF_PROC + "' "
		_cQuery += " AND PBF_TIPOMV = 'SUC' "
		_cQuery += " AND PBF_CODONS = '" + TFAT2->PBF_CODONS + "' "
		_cQuery += " AND PBF.D_E_L_E_T_ <> '*'"
		_cQuery += " AND PB6.D_E_L_E_T_ <> '*'"
		_cQuery += " AND PB6_PRCSUC = '" + TFAT2->PBF_PROC + "' "
		_cQuery += " ORDER BY PBF_CODETI"
				
		MEMOWRITE("ALUFAT28.SQL",_cQuery)
		
		_cQuery := ChangeQuery(_cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), "CQUERY", .F., .T.)
		CQUERY->(dbGoTop())
                        		
		While CQUERY->(!EOF())

			TFAT->(Reclock("TFAT",.T.))
			TFAT->PB6_OK     := "*"
			TFAT->PB6_CODONS := CQUERY->PB6_CODONS
			TFAT->PB6_CODETI := CQUERY->PB6_CODETI
			TFAT->PB6_CODPRO := CQUERY->PB6_CODPRO
			TFAT->PB6_QUANT  := CQUERY->PB6_QUANT
			TFAT->PB6_REC    := CQUERY->PB6_RECNO
			TFAT->(MsUnlock())
			CQUERY->(dbSkip())
		Enddo
		
		CQUERY->(dbCloseArea())         
         /*PBF->(dbsetorder(1))
         IF PBF->(dbseek(xfilial("PBF")+TFAT2->PBF_CODONS+TFAT2->PBF_PROC+"SUC"))
              
            While !PBF->(eof()) .and. TFAT2->PBF_PROC=PBF->PBF_PROC .AND. PBF->PBF_TIPOMV='SUC'

               _cNumsuc := TFAT2->PBF_PROC
            
               PB6->(dbsetorder(1))
               if PB6->(dbseek(xFilial("PB6")+PBF->PBF_CODONS+PBF->PBF_CODETI))                                                       
                  // GRAVA TEMPORARIO
                  While !PB6->(eof()) .and. TFAT2->PBF_CODONS=PB6->PB6_CODONS .AND. ALLTRIM(PBF->PBF_CODETI)=ALLTRIM(PB6->PB6_CODETI)                   
                     if TFAT2->PBF_PROC=PB6->PB6_PRCSUC .AND. TFAT->(Reclock("TFAT",.T.))
                        TFAT->PB6_OK     := "*"
            	        TFAT->PB6_CODONS := PB6->PB6_CODONS
	                    TFAT->PB6_CODETI := PB6->PB6_CODETI
	                    TFAT->PB6_CODPRO := PB6->PB6_CODPRO
	                    TFAT->PB6_QUANT  := PB6->PB6_QUANT
                        TFAT->PB6_REC    := PB6->(recno())
                        TFAT->(MsUnlock())
                     endif
                     PB6->(dbskip())
                  end                    
               Endif                                    
               PBF->(dbskip())               
            END               
            
         ENDIF*/   
         
      ENDIF
    
      TFAT2->(dbskip())
  end
RestArea(_aArea)                                                       

  fSUCDepf()
     
End Transaction     
                    
Return


Static Function fSUCDepf()


Local _ldv := .t. // Parametro para impressao de sucata e devolucoes

u_ALUFAT11(.F.)      
_lPrimeiro:=.t.
_cNumReq:=""
 
//*  Alterado por Allan Bonfim - 04/10/2010                              *
 
//_cxCodons := ""
 
_cxPrcSUC := ""

_xEndter:=Alltrim(MV_PAR08)

DbSelectArea("TFAT")
DbGotop()
// PRIMEIRO SUCATA

//*Alterado por Marion em 18/03/09 - Acerto Serie*

_cSerie:=GetMv("CE_SERNFS")


While TFAT->(!Eof())

  IF !Empty(TFAT->PB6_OK)
     
     IncProc("Consolidando informações...")
     
     DbSelectArea("SA1")
     DbSetOrder(1)
     DbSeek(xFilial("SA1")+TFAT->PB6_CODONS)

     // Luiz Cesar - 08/09/2009 - Carrega local padrao
     _cLocDFec :=  SA1->A1_DEPFECH

     _xcCF:=NIL
     DbSelectArea("SF4")
     DbSetOrder(1)
     _xTes:= MV_PAR03
     If DbSeek(xFilial("SF4")+_xTes)
        _xcCF:=SF4->F4_CF
     Endif
                           
     PB5->(dbsetorder(1))   
 
//  Alterado por Allan Bonfim - 04/02/2011                              
     
     If !PB5->(dbseek(xFilial("PB5")+TFAT->PB6_CODONS+TFAT->PB6_CODETI))
          TFAT->(dbskip())
          Loop   
	 Endif


     // Luiz Cesar - 30/09/08 - Revisao busca Nota fiscal verifica tamanho campos
     DbSelectArea("SD2")
     DbsetOrder(3)
     DbSeek(xFilial("SD2")+PB5->PB5_NFORI+PB5->PB5_SERORI+SA1->A1_COD+SA1->A1_LOJA)
     While !Eof() .and.( xFilial("SD2")+PB5->PB5_NFORI+PB5->PB5_SERORI+SA1->A1_COD+SA1->A1_LOJA)=;
                            (SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
          If SD2->D2_IDENTB6=PB5->PB5_IDENTB
             Exit
          Endif
          DbSelectArea("SD2")
          DbSkip()
     End

     // Posiciona no pedido referente a nota de remessa para identificacao do almoxarifado
     SC5->(dbsetorder(1))
     SC5->(dbseek(xFilial("SC5")+SD2->D2_PEDIDO))

     DbSelectArea("SB6")
     DbSetOrder(1)
     DbSeek(xFilial("SB6")+PB5->PB5_CODPRO+PB5->PB5_CODONS+PB5->PB5_IDENTB)
     While !Eof() .and.(xFilial("SB6")+PB5->PB5_CODPRO+PB5->PB5_CODONS+PB5->PB5_IDENTB)= (SB6->B6_FILIAL+SB6->B6_PRODUTO+SB6->B6_CLIFOR+SB6->B6_LOJA+SB6->B6_IDENT)
        If SB6->B6_PODER3='R'
           EXIT
        Endif
        DbSkip()
     End
     DbSelectArea("SB1")
     DbSetOrder(1)
     DbSeek(xFilial("SB1")+PB5->PB5_CODPRO)
     DbSelectArea("TFAT")
     If  _lPrimeiro
        _aItens       :=  {}
        _nValMer    :=0
        _lPrimeiro   := .F.
        
        //* Katia JMJ - 24/02/10 Retirada a funcao NxtSx5Nota  *
        //* Cristiane - 05/04/10  Bloquea a tabela de numeracao*
        //*                      da nota fiscal                *
        
        _cSerieNFS:=GetMv("CE_SERNFS")
        _cNota := strzero(9)
        
        DbSelectArea("SX5")
        If DbSeek(xFilial("SX5")+'01'+_cSerieNFS)
           _cNota := SX5->X5_DESCRI
		 	RecLock("SX5",.F.) 
        Endif
        
        
//        _cNota:=NxtSX5Nota( cSerieNFS,.T.,SuperGetMv("MV_TPNRNFS"))      
//        RollBAckSx8()
        
        //* Cristiane - 18/07/13  *
        
        _lPrimeiro:=.F.
        
     Endif

      DbSelectArea("TFAT")                                             
     _nQtdSuc := 0

     // CALCULA O TOTAL DE SUCATA GERADA PARA A ETIQUETA
     
     While !TFAT->(eof()) .and. PB5->PB5_CODETI=TFAT->PB6_CODETI
                       
        IF !Empty(TFAT->PB6_OK)
           _nQtdSuc := _nQtdSuc +TFAT->PB6_QUANT
        Endif
           
        TFAT->(dbskip()) 
     end

     _nValMer    :=      _nValMer  + SD2->D2_PRCVEN*_nQtdSuc
        
   // *************
    _aLinha := {}
	aadd(_aLinha,{"D1_ITEM",       Strzero(Len(_aItens)+1,4),                                NIL})
	aadd(_aLInha,{"D1_FORMUL",     "S"                      ,                                NIL})
	aadd(_aLInha,{"D1_COD",        PB5->PB5_CODPRO,                                        NIL})
	aadd(_aLInha,{"D1_A_NCM",      SB1->B1_POSIPI,                                           NIL})
	aadd(_aLInha,{"D1_CDESCRI",    SB1->B1_DESC,                                             NIL})
	aadd(_aLInha,{"D1_TES",        _xTes                                                 ,NIL})
	aadd(_aLInha,{"D1_QUANT",      _nQtdSuc                                        ,NIL})
	aadd(_aLInha,{"D1_UM",         SB1->B1_UM                                               ,NIL})
	aadd(_aLInha,{"D1_VUNIT",      SD2->D2_PRCVEN                                           ,NIL})
	aadd(_aLInha,{"D1_TOTAL",      NOROUND(SD2->D2_PRCVEN*_nQTDSUC)                ,NIL})
	aadd(_aLInha,{"D1_CF",         _xcCF                                                    ,NIL})
	aadd(_aLInha,{"D1_CUSTO",      NOROUND(SD2->D2_PRCVEN*_nQTDSUC)                ,NIL})
	If SF4->F4_PODER3 ='D'
		aadd(_aLInha,{"D1_NFORI",    IIF(SF4->F4_PODER3 ='D',PB5->PB5_NFORI,""),           NIL})
		aadd(_aLInha,{"D1_SERIORI",  IIF(SF4->F4_PODER3 ='D',PB5->PB5_SERORI,""),          NIL})
		aadd(_aLInha,{"D1_ITEMORI",  IIF(SF4->F4_PODER3 ='D',SD2->D2_ITEM,""),               NIL})
	EndIF
	aadd(_aLInha,{"D1_LOCAL",SB6->B6_LOCAL       ,                                           NIL}) 
	aadd(_aLInha,{"D1_PETVALI",     "X",                                                     NIL})
	aadd(_aLInha,{"D1_CRWVANF",     "X",                                                     NIL})
	aadd(_aLInha,{"D1_IDENTB6",     IIF(SF4->F4_PODER3 ='D',PB5->PB5_IDENTB,""),             NIL})
	aadd(_aLInha,{"D1_FORNECE",     SA1->A1_COD,                                             NIL})
	aadd(_aLInha,{"D1_LOJA",        SA1->A1_LOJA,                                            NIL})
	aadd(_aLInha,{"D1_EMISSAO",     ddatabase,                                               NIL})
	aadd(_aLInha,{"D1_DTDIGIT",     ddatabase,                                               NIL})
	aadd(_aLInha,{"D1_TIPO",        "B",                                                     NIL})
	aadd(_aLInha,{"D1_TP",          SB1->B1_TIPO,                                            NIL})
	aadd(_aLInha,{"D1_CLASFIS",     (SB1->B1_ORIGEM +SB1->B1_CLASFIS) ,                      NIL})
	aadd(_aLInha,{"D1_CPESOLQ",     SB1->B1_PESO*_NQTDSUC,                                   NIL})
	aadd(_aLInha,{"D1_CONTA",       SB1->B1_CONTA,                                           NIL})
	aadd(_aLInha,{"D1_PESO",        SB1->B1_PESO*_NQTDSUC,                                   NIL})
	aadd(_aLInha,{"D1_BASEICM",     0,                                                       NIL})
	aadd(_aLInha,{"D1_PICM",        0,                                                       NIL})
	aadd(_aLInha,{"D1_VALICM",      0,                                                       NIL})
	aadd(_aLInha,{"D1_BASEIPI",     0,                                                       NIL})
	aadd(_aLInha,{"D1_IPI",         0,                                                       NIL})
	aadd(_aLInha,{"D1_VALIPI",      0,                                                       NIL})
	aadd(_aLInha,{"D1_DOC",         _cNota,                                                  NIL})
	aadd(_aLInha,{"D1_SERIE",       _cSerieNFS ,                                             NIL})
	aadd(_aLInha,{"D1_NUMSEQ",      ProxNum(),                                               NIL})  
   
   
    aadd(_aItens,_aLinha)                               
   
   // **************

        //* Cristiane - 05/04/10 -         
    
/*     Aadd( _aItens,{ {Substr("D1_FILIAL"+Space(10),1,10),xFilial("SD1"),NIL},;
                     {Substr("D1_ITEM"+Space(10),1,10),Strzero(Len(_aItens)+1,4),NIL},;   
         {Substr("D1_FORMUL"+Space(10),1,10),"S",NIL},;
         {Substr("D1_COD"+Space(10),1,10),PB5->PB5_CODPRO,NIL},;
         {Substr("D1_A_NCM"+Space(10),1,10),SB1->B1_POSIPI,NIL},;
         {Substr("D1_UM"+Space(10),1,10),SB1->B1_UM,NIL},;
         {Substr("D1_CDESCRI"+Space(10),1,10),SB1->B1_DESC,NIL},;
         {Substr("D1_QUANT"+Space(10),1,10),_nQtdSuc,NIL},;
         {Substr("D1_CF"+Space(10),1,10),_xcCF,NIL},;
         {Substr("D1_VUNIT"+Space(10),1,10),SD2->D2_PRCVEN,NIL},;
         {Substr("D1_TOTAL"+Space(10),1,10),NOROUND(SD2->D2_PRCVEN*_nQTDSUC),NIL},;
         {Substr("D1_CUSTO"+Space(10),1,10),NOROUND(SD2->D2_PRCVEN*_nQTDSUC),NIL},;
         {Substr("D1_TES"+Space(10),1,10),_xTes,NIL},;
         {Substr("D1_LOCAL"+Space(10),1,10),SB6->B6_LOCAL,NIL},;   
         {Substr("D1_NFORI"+Space(10),1,10),PB5->PB5_NFORI,NIL},;
         {Substr("D1_SERIORI"+Space(10),1,10),PB5->PB5_SERORI,NIL},;
         {Substr("D1_ITEMORI"+Space(10),1,10),SD2->D2_ITEM,NIL},;
         {Substr("D1_PETVALI"+Space(10),1,10),"X",NIL},;      
         {Substr("D1_CRWVANF"+Space(10),1,10),"X",NIL},;      
         {Substr("D1_IDENTB6"+Space(10),1,10),PB5->PB5_IDENTB,NIL},;   
         {Substr("D1_FORNECE"+Space(10),1,10),SA1->A1_COD,NIL},;
         {Substr("D1_LOJA"+Space(10),1,10),SA1->A1_LOJA,NIL},;
         {Substr("D1_EMISSAO"+Space(10),1,10),ddatabase,NIL},;
         {Substr("D1_DTDIGIT"+Space(10),1,10),ddatabase,NIL},;
         {Substr("D1_TIPO"+Space(10),1,10),"B",NIL},;
         {Substr("D1_TP"+Space(10),1,10),SB1->B1_TIPO,NIL},;
         {Substr("D1_CLASFIS"+Space(10),1,10),(SB1->B1_ORIGEM +SB1->B1_CLASFIS) ,NIL},;
         {Substr("D1_CPESOLQ"+Space(10),1,10),SB1->B1_PESO*_NQTDSUC,NIL},;
         {Substr("D1_CONTA"+Space(10),1,10),SB1->B1_CONTA,NIL},;
         {Substr("D1_PESO"+Space(10),1,10),SB1->B1_PESO*_NQTDSUC,NIL},;
         {Substr("D1_BASEICM"+Space(10),1,10),0,NIL},;
         {Substr("D1_PICM"+Space(10),1,10),0,NIL},;
         {Substr("D1_VALICM"+Space(10),1,10),0,NIL},;
         {Substr("D1_BASEIPI"+Space(10),1,10),0,NIL},;
         {Substr("D1_IPI"+Space(10),1,10),0,NIL},;
         {Substr("D1_VALIPI"+Space(10),1,10),0,NIL},;
         {Substr("D1_DOC"+Space(10),1,10),_cNota,NIL},;
         {Substr("D1_SERIE"+Space(10),1,10),_cSerieNFS,NIL},;
         {Substr("D1_CODNOR"+Space(10),1,10),"000001",NIL},; //Alterado por Fernando Avelar - Migracao Protheus 11 - 27/06/2012         
         {Substr("D1_NUMSEQ"+Space(10),1,10),ProxNum(),NIL}})
        
     If Empty(_cSerie)
        _cSerie:=SD2->D2_SERIE
     Endif

     _Sai:="D1_NUMLOTE/D1_LOTECTL/D1_DTVALID/D1_SEGUM/D1_ORDEM/D1_OPER/D1_REGWMS"
     DbSelectArea("SX3")
     DbSetOrder(1)
     If Dbseek('SD1')
	     Do While !Eof() .And. SX3->X3_ARQUIVO=='SD1'
		       If X3USO(SX3->X3_USADO) .And. cNivel>=SX3->X3_NIVEL .AND. SX3->X3_VISUAL<>'V' .And.!Alltrim(SX3->X3_CAMPO)$_Sai
					nY := aScan(_aItens[Len(_aItens)],{|x| AllTrim(x[1])==Alltrim(SX3->X3_CAMPO)})
					
					If nY == 0
				       aAdd(_aItens[Len(_aItens)], {SX3->X3_CAMPO, CriaVar(ALLTRIM(SX3->X3_CAMPO)) , NIL})
				       
					EndIf
		       EndIf 
		       dbSkip()
         End
     Endif
     
     */
  Else
     TFAT->(dbskip())   
  Endif
  

End

IncProc("Efetuando entrada da Nota fiscal de Retorno de Remessa...")

// Luiz Cesar - 24/04/2009 - Troca da especie de NFE para SPED

_cEspecieNF:=GetMv("CE_ESPDEP")

_aCabec :=  {{Substr("F1_FILIAL"+Space(10),1,10), xFilial("SF1"),NIL},;
             {Substr("F1_RECBMTO"+Space(10),1,10), ddatabase,NIL},;
             {Substr("F1_FORNECE"+Space(10),1,10), SA1->A1_COD,NIL},;
             {Substr("F1_LOJA"+Space(10),1,10), SA1->A1_LOJA ,NIL},;
             {Substr("F1_EMISSAO"+Space(10),1,10), ddatabase,NIL},;
             {Substr("F1_DTDIGIT"+Space(10),1,10), ddatabase,NIL},;
             {Substr("F1_EST"+Space(10),1,10), SA1->A1_EST,NIL},;
             {Substr("F1_VALMERC"+Space(10),1,10), _nValMer,NIL},;
             {Substr("F1_VALBRUT"+Space(10),1,10), _nValMer,NIL},;
             {Substr("F1_TIPO"+Space(10),1,10), "B",NIL},;
             {Substr("F1_FORMUL"+Space(10),1,10), "S",NIL},;
 		     {Substr("F1_HORA"+Space(10),1,10),Substr(Time(),1,5),Nil},;
             {Substr("F1_SERIE"+Space(10),1,10), _cSerieNFS,NIL},;    
             {Substr("F1_DOC"+Space(10),1,10), _cNota,NIL},;      
             {Substr("F1_ESPECIE"+Space(10),1,10), _cEspecieNF,NIL}}
                  
     //* Katia - 24/02/2010                                       *
     //* Retirada pois esta solicitando novas variaveis sem neces- *
     //* sidade. Gerando logs de erro                              *
     
/*DbSelectArea("SX3")
DbSetOrder(1)
If Dbseek('SF1')
  
	     Do While !Eof() .And. SX3->X3_ARQUIVO=='SF1'
		       If X3USO(SX3->X3_USADO) .And. cNivel>=SX3->X3_NIVEL
					nY := aScan(_aCabec,{|x| AllTrim(x[1])==Alltrim(SX3->X3_CAMPO)})
					If nY == 0
				       aAdd(_aCabec, {SX3->X3_CAMPO, CriaVar(ALLTRIM(SX3->X3_CAMPO)) , NIL})
					EndIf
		       EndIf
		       dbSkip()
         End
Endif*/


Private  lMsHelpAuto := .T.  // se .t. direciona as mensagens de help
Private  lMsErroAuto := .F.  // necessario a criacao, pois sera

DbSelectArea("SF1")
DbSetOrder(1)
MSExecAuto({|x,y,z| MATA103(x,y,z)},_aCabec,_aItens,3)    


// * Cristiane - 05/04/10  Acerta a tabela de numeracao*
 

If lMsErroAuto
   SX5->(MsUnlock())
   MostraErro()
   DisarmTransaction()
   Break 
Else
	/*dbSelectArea("SX5")
    _nTamNF := TamSX3("F2_DOC")[1] 
    DbSeek(xFilial("SX5")+'01'+_cSerieNFS)
    SX5->(MsUnlock())
	RecLock("SX5",.F.)         
    X5_DESCRI  :=  StrZero(Val(_cNota)+1,_nTamNf)
	X5_DESCSPA :=  StrZero(Val(_cNota)+1,_nTamNf)
	X5_DESCENG :=  StrZero(Val(_cNota)+1,_nTamNf)
    SX5->(MsUnlock())*/ // Alex Borges - 10/11/14 - Chamado 308848 
	
	
	// Alex Borges - 10/11/14 - Chamado 308848     
    //Verifica se foi gerado o cabeçalho da NF
    _aAliasSF1 := SF1->(GetArea())
	_nTamNFF1 := TamSX3("F1_DOC")[1]
	_nTamSRF1 := TamSX3("F1_SERIE")[1]
	DbSelectArea("SF1")
	DbSetOrder(1)
	If !dbSeek(xFilial("SF1")+Alltrim(_cNota)+SPACE(_nTamNFF1- Len(Alltrim(_cNota)))+_cSerieNFS+SPACE(_nTamSRF1- Len(Alltrim(_cSerieNFS)))+SA1->A1_COD+SA1->A1_LOJA)
		Alert("Houve um problema na geração da Nota Fiscal de Retorno da Remessa!")
		SX5->(MsUnlock())
		DisarmTransaction()
		Return .F.
	Else
		//Verifica se os itens da Nota Fiscal foi gerada 
		_aAliasSD1 := SD1->(GetArea())
		dbSelectArea("SD1")
		_nTamNFD1 := TamSX3("D1_DOC")[1]
		_nTamSRD1 := TamSX3("D1_SERIE")[1]
		SD1->(dbSetOrder(1))
		IF !SD1->(dbSeek(xFilial("SD1")+Alltrim(_cNota)+SPACE(_nTamNFD1- Len(Alltrim(_cNota)))+_cSerieNfs+SPACE(_nTamSRD1- Len(Alltrim(_cSerieNfs)))+SA1->A1_COD+SA1->A1_LOJA))
			Alert("Houve um problema na geração dos itens da Nota Fiscal de Retorno da Remessa!")
			//Destrava o X5
			SX5->(MsUnlock())
			DisarmTransaction()
			Return .F.
		Else
			dbSelectArea("SX5")
		    _nTamNF := TamSX3("F2_DOC")[1] 
		    If DbSeek(xFilial("SX5")+'01'+_cSerieNFS)
			    //Destrava o X5
			    SX5->(MsUnlock())
				//Acrescenta a numeração da NF
				If RecLock("SX5",.F.)         
				    X5_DESCRI  :=  StrZero(Val(_cNota)+1,_nTamNf)
					X5_DESCSPA :=  StrZero(Val(_cNota)+1,_nTamNf)
					X5_DESCENG :=  StrZero(Val(_cNota)+1,_nTamNf)
				    SX5->(MsUnlock())
				EndIf
			EndIf
		Endif
		RestArea(_aAliasSD1)
    EndIf
    RestArea(_aAliasSF1)
    

    TFAT->(DbGotop())
    //_cxCodons := TFAT->PB6_CODONS
   
    While TFAT->(!Eof())                    
      
      If !Empty(TFAT->PB6_OK)             

         dbSelectArea("PB6")
         GO TFAT->PB6_REC
         
         if Reclock("PB6",.F.)
            PB6->PB6_NFRETS := SF1->F1_DOC
            PB6->PB6_SERETS := SF1->F1_SERIE
            PB6->(Msunlock())
         endif                               
              
      Endif
      TFAT->(DbSkip())
   End
                           
//*  Alterado por Allan Bonfim - 04/10/2010                              

   /*PBF->(dbsetorder(1))
   if  PBF->(dbseek(xFilial("PBF")+_cxCODONS+_cNUMSUC+"SUC"))
       While !PBF->(eof()) .and. _cxCODONS = PBF->PBF_CODONS .AND. _cNUMSUC=PBF->PBF_PROC ;
                           .and. PBF->PBF_TIPOMV="SUC"
            if PBF->(Reclock("PBF",.F.))
               PBF->(dbdelete())
               PBF->(Msunlock())
            endif                                     
            PBF->(dbskip())
       End     
   Endif    */
   
TFAT2->(Dbgotop())

While !TFAT2->(eof())

      IF !Empty(TFAT2->PBF_OK)    

	   	PBF->(dbsetorder(1))
                                    
		If  PBF->(dbseek(xFilial("PBF")+TFAT2->PBF_CODONS+TFAT2->PBF_PROC+"SUC"))
	       While !PBF->(eof()) .and. TFAT2->PBF_CODONS = PBF->PBF_CODONS .AND. TFAT2->PBF_PROC=PBF->PBF_PROC .and. PBF->PBF_TIPOMV="SUC"	                           
	            if PBF->(Reclock("PBF",.F.))
	               PBF->(dbdelete())
	               PBF->(Msunlock())
	            endif                                     
	            PBF->(dbskip())
	       End     
	   Endif    
		
  	EndIf
  	TFAT2->(dbskip())
EndDo     


// Luiz Cesar - 14/08/2008 - Geracao de movimentos no SD3 e SDB

   if !GerInternos(SC5->C5_DEPOSIT,_xEndter)
      U_fAltdBase(.f.)
      DisarmTransaction() // Alex Borges 10/11/2014 - Chamado 308848
      Return
   endif
   _CCLI:=SF1->F1_FORNECE
   _CLJA:=SF1->F1_LOJA
 
//*  Alterado por Allan Bonfim - 04/10/2010                              
   If MsgYesNo("Nota de Sucata : " + SF1->F1_DOC + " Serie : "+SF1->F1_SERIE +  ", gerada. Deseja Imprimir?","AVISO")   
         _ldv := .T.  // FLAG PARA NOTA DE SUCATA/DEVOLUCAO
    	 U_NotaACD2(SF1->F1_DOC+SF1->F1_SERIE+"1",SF1->F1_FORNECE,SF1->F1_LOJA,_ldv)  
   Endif 	 
EndIf

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ RCrwEFil ³ Autor ³ Antonio Domingos      ³ Data ³ 01/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inverter a marca para todos regitros marcados/desmarcados. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ bAllMark:={|| RdMarkAll(cAlias, oMark, cMarca, cCpoMark)}  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias := Alias do arquivo utilizado no RDMarkBrow.        ³±±
±±³          ³ oMark  := Objeto RDMarkBrowse.                             ³±±
±±³          ³ cMarca := cMarca ( cMarca:=GetMark() ).                    ³±±
±±³          ³ cCpoMark := Campo de controle ex: E1_OK.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ oMark:oBrowse:bAllMark                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Crown                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CrwFFil()
Local _cFilter1

DbSelectArea("PBA")
DbSetOrder(1)

dbSelectArea("PBF")
_cFilter1 := '!Empty(PBF_PROC) .and. PBF_TIPOMV="SUC" .and. PBF_FILIAL==xFilial("PBF") .AND. '
_cFilter1 := _cFilter1+'PBA->(DbSeek(xFilial("PBA")+PBF->PBF_CODONS+__cUserID)) '

dbSelectarea("PBF")
Retindex("PBF")
_cArq	  := CriaTrab(NIL,.f.)
_cKey     := IndexKey()
_nIndex   :=  RetIndex("PBF")
IndRegua("PBF",_cArq,_cKey,,_cFilter1,"Selecionando Registros...")
_nIndex  := RetIndex("PBF")
DbSetOrder(_nIndex+1)
DbGotop()

DlgRefresh()

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ RDMarkAll³ Autor ³ Antonio Domingos      ³ Data ³ 01/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inverter a marca para todos regitros marcados/desmarcados. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ bAllMark:={|| RdMarkAll(cAlias,_oMark, _cMarca, cCp_oMark)}³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias := Alias do arquivo utilizado no RDMarkBrow.        ³±±
±±³          ³ _oMark  := Objeto RDMarkBrowse.                            ³±±
±±³          ³ _cMarca := _cMarca ( _cMarca:=GetMark() ).                 ³±±
±±³          ³ cCp_oMark := Campo de controle ex: E1_OK.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ _oMark:obrowse:bAllMark                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso    ³ RDSelect()					                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RDMarkAll( cAlias, _oMark, _cMarca, cCp_oMark )
Local nRecno    := TFAT2->(Recno())

TFAT2->(DbGoTop())
Do While TFAT2->(!Eof())

	TFAT2->(RecLock("TFAT2",.F.))
	If Empty(TFAT2->PBF_OK)
		TFAT2->PBF_OK := _cMarca
        _nItens++
	Else
        _nItens--
		TFAT2->PBF_OK := " "
	EndIf
	TFAT2->(MsUnlock())

	TFAT2->(DbSkip())
EndDo
TFAT2->(DbGoTo(nRecno))

_oMark:obrowse:Refresh()

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FECHMark  ºAutor  ³Antonio Domingos    º Data ³  01/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca ou desmarca as FECHuetas de selecao                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FECHMark(_cMarca)
    
// Desmarca o registro ja marcado


If !Empty(TFAT2->PBF_OK)
   _lMarcart:=.f.
   _nItens++
    IsMark("PBF_OK",_cMarca,_lInverte)   
Else
   _lMarcart:=.t.
   _nItens--
Endif
Return( .F. )


Static Function _fLegFech()

BrwLegenda("Retorno/Estorno","legenda",{{"BR_AMARELO","HFI"}})   //HFI
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldTela   ºAutor  ³Antonio Domingos    º Data ³  01/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida a tela toda na Transferencia de FECHueta            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function VldTela()
local _lRet := .T.

If  _nItens<=0
	MsgStop("Não há itens marcados!!","ATENÇÃO!!!")
	_lRet:=.f.
EndIf
If _lRet
		If MsgYesNo("CONFIRMA ?","AVISO")
		ELSE
        _lRet:=.F.
		ENDIF

Endif
return(_lRet)


Static function GerInternos(_cDeposit,_xEndTer)

Local _aMata := {}

IncProc("Gerando Movimento Interno...")

SD1->(dbsetorder(3))
SD1->(dbseek(xfilial("SD1")+dtos(SF1->F1_EMISSAO)+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))

While !SD1->(eof())  .and. SD1->D1_DOC=SF1->F1_DOC .and. SD1->D1_SERIE=SF1->F1_SERIE ;
                      .and. SD1->D1_FORNECE=SF1->F1_FORNECE .and. SD1->D1_LOJA=SF1->F1_LOJA ;
                      .and. SD1->D1_EMISSAO=SF1->F1_EMISSAO

      SB1->(dbsetorder(1))
      SB1->(DbSeek(xFilial("SB1")+SD1->D1_COD))
                   
      IF SB1->B1_LOCALIZ == "S"
         _aMata:= {{"D3_TM"     ,"503",nil},;
                      {"D3_COD"    ,SD1->D1_COD ,nil},;
                      {"D3_QUANT"  ,SD1->D1_QUANT,nil},;
                      {"D3_LOCAL"  ,_cLocDFec 		,nil},;
                      {"D3_LOCALIZ",_xEndTer 		,nil},;
		              {"D3_ORIGEM"  , XFILIAL("SD3")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_ITEM, NIL},;
                      {"D3_EMISSAO",dDataBase		,nil}}

         lMSErroAuto := .F.
         lMSHelpAuto := .T.
         MSEXECAUTO({|x|MATA240(x)},_aMata)

         If lMsErroAuto
   	        MostraErro()
	        DisarmTransaction() // Alex Borges 10/11/2014 - Chamado 308848
	        Return .F.
         EndIf

         If lMSErroAuto
	        Return (.F.)
         EndIf
      EndIf      
      SD1->(dbskip())
         
End
                 
Return (.T.)