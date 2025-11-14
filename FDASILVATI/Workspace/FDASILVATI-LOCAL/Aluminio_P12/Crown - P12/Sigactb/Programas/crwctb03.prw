#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
*
#define STR0001  "Importação de Lançamentos contábeis"
#define STR0002  "Aguarde"
#define STR0003  "Este processamento poderá levar alguns minutos..."
*
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CRWCTB03  ³AUTOR: ³Marcos Cesar           ³DATA: ³ 22/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Browser da rotina de Importa‡„o de lancamentos contabeis.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Contabilidade Gerencial - CROWN Embalagens                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto        ³03/10/07³Nao importar registros com valor 0            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

USER FUNCTION CRWCTB03()
//Declaracao da variaveis utilizadas no programa
SetPrvt("_aArea,_cArea,_cPerg,_cNomeArq,_cArqInd,_lErro")
*                            
//Armazena configuracao atual
_aArea := GetArea()
*           
_cArea    := "CT2"     //Tabela de Lancamentos contabeis. 
_bImporta := { || MsAguarde({|| CTB03IMP() },,) }  
cCadastro := "INTERFACE LANÇAMENTOS CONTABEIS"
// Monta arrays                                              
aRotina := {; 
           { "Pesquisar"  , "AxPesqui"         , 0 , 1 },;
           { "Visualizar" , "AxVisual"         , 0 , 2 },; 
           { "Importar"   , "EVAL(_bImporta) " , 0 , 3 }}   
*                                                         
DbSelectArea(_cArea)
DbSetOrder(1)
*
MBROWSE(06,01,22,75,_cArea)
*
//Retorna configuracao anterior
RestArea(_aArea)
*              
Return                     



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CTB03IMP  ³AUTOR: ³Marcos Cesar           ³DATA: ³ 22/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina de Importa‡„o de Lancamentos Cont…beis, validar… ou ³±±
±±³          ³ n„o a continua‡„o da importa‡„o das Ordens de Produ‡„o     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Contabilidade Gerencial - CROWN Embalagens                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
STATIC FUNCTION CTB03IMP()
*
_cPerg := "CTB003    "
CTB03Perg()                     
*
DEFINE MSDIALOG oDlg FROM  96,9 TO 320,612 TITLE OemToAnsi(STR0001) PIXEL //"Importacao de Lancamentos contabeis"
@ 11,6 TO 90,287 LABEL "" OF oDlg  PIXEL
@ 16, 15 SAY "- Esta rotina tem como função importar Lançamentos Contábeis gerados pela PROPAY. " 	SIZE 268, 8 OF oDlg PIXEL
@ 26, 15 SAY "- Selecione a opção parâmetros para a configuração dos dados a importar." 			SIZE 268, 8 OF oDlg PIXEL
DEFINE SBUTTON FROM 93, 193 TYPE 5 ACTION Pergunte(_cPerg,.T.) 	ENABLE OF oDlg
DEFINE SBUTTON FROM 93, 223 TYPE 1 ACTION Processa({|lEnd| CTB03VAL()},"AGUARDE","Este processamento poderá levar alguns minutos...",.F.) ENABLE OF oDlg
DEFINE SBUTTON FROM 93, 253 TYPE 2 ACTION oDlg:End() 			ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg CENTERED
*
Return .t.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CTB03VAL  ³AUTOR: ³Marcos Cesar           ³DATA: ³ 23/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Fun‡„o para consistencias dos registros a importar.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Contabilidade Gerencial - CROWN Embalagens                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION CTB03VAL()
*                             
_lErro    := .F.
_cNomeArq := Upper(GetSrvProfString("StartPath",""))+"\PROPAY\"+ALLTRIM(MV_PAR02)+".DBF
_cExerc   := STRZERO(YEAR(MV_PAR01),4,0)
_dIniExer := CTOD("01/"+STRZERO(MONTH(MV_PAR01),2,0)+"/"+STRZERO(YEAR(MV_PAR01),4,0))
*
IF !FILE(_cNomeArq)
  MsgStop("O arquivo "+_cNomeArq+" não existe.")   
  Return .t.
ENDIF
*                
dbUseArea( .T.,'DBFCDXADS', _cNomeArq , "LCONT", .T. , .F. )
*
DbSelectArea("LCONT")
_cArqInd := Criatrab(Nil,.F.) 
MsCreate( _cArqInd , dbStruct(), 'DBFCDXADS')
*
IndRegua("LCONT", _cArqInd ,"CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA+CT2_TPSALD+CT2_EMPORI+CT2_FILORI+CT2_MOEDLC",,,"Selecionando Registros...") 
_cIndBusca := "DTOS(LCONT->CT2_DATA)+ LCONT->CT2_LOTE + LCONT->CT2_SBLOTE + LCONT->CT2_DOC+"
_cIndBusca += "LCONT->CT2_LINHA + LCONT->CT2_TPSALD + LCONT->CT2_EMPORI + LCONT->CT2_FILORI + LCONT->CT2_MOEDLC"
*
DbSelectArea("LCONT")
DBSetOrder(1) 
DbGoTop()
If EOF()
  MsgStop("Não há registros a serem importados.")   
  _lErro := .T.
ElseIf xFilial("CT2") # LCONT->CT2_FILIAL 
  MsgStop("A Filial contida no arquivo de importação é diferente da empresa posicionada.")   
  _lErro := .T.  
ElseIf LCONT->CT2_DATA # MV_PAR01
  MsgStop("A data do lançamento contida no arquivo de importação é diferente da data informada.")   
  _lErro := .T.  
Endif             
*
If !_lErro  
  DbSelectArea("CT2")     
  DBSetOrder(1)                               	
  If DbSeek(xFilial("CT2")+&_cIndBusca)
    MsgStop("Movimentação já Importada - Data: "+DTOS(LCONT->CT2_DATA)+" Lote: "+LCONT->CT2_LOTE+" Sub-Lote: "+;
             LCONT->CT2_SBLOTE+" Documento: "+LCONT->CT2_DOC)
  Else 
    *
    DbSelectArea("CTG")     
    DBSetOrder(2)                               	
    DbSeek(xFilial("CTG"))
    While !EOF() .AND. CTG_FILIAL = xFilial("CTG") 
      If CTG_EXERC = _cExerc   
        If CTG_DTINI = _dIniExer
          If CTG_STATUS # "1"
            MsgStop("Calendário bloqueado, lançamentos não permitido.")             
          Else    
            MsAguarde({|| CTB03GER() },"AGUARDE","Este processamento poderá levar alguns minutos...")
            Exit  
          Endif
        Endif
      Endif
      *
      DbSelectArea("CTG")
      DbSetOrder(2)
      DBSKIP()
    End    
    *
  Endif  
Endif  
*
dbSelectArea("LCONT")
dbCloseArea()
Ferase(Alltrim(_cArqInd)+".*")                          
*
Return .t.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CTB03GER  ³AUTOR: ³Marcos Cesar           ³DATA: ³ 23/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Fun‡„o para consistencias dos registros a importar.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Contabilidade Gerencial - CROWN Embalagens                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION CTB03GER()
*
DbSelectArea("LCONT")
DBSetOrder(1) 
While !EOF() .AND. xFilial("CT2") = LCONT->CT2_FILIAL
*-----------------------------
* Alberto - 03/10/07
* Rejeitar registros com valor 0
*-----------------------------
  If LCONT->CT2_VLR01 = 0 .AND. LCONT->CT2_DC <>'4'
	  DbSelectArea("LCONT")
	  DBSKIP()
	  LOOP
  Endif
*-----------------------------
  
  RecLock("CT2",.T.)
  CT2_FILIAL :=	LCONT->CT2_FILIAL	; 	CT2_DATA    :=	MV_PAR01			;	CT2_LOTE   := LCONT->CT2_LOTE	
  CT2_SBLOTE :=	LCONT->CT2_SBLOTE	; 	CT2_DOC	    :=	LCONT->CT2_DOC		;	CT2_LINHA  := LCONT->CT2_LINHA
  CT2_DC	 :=	LCONT->CT2_DC		;	CT2_DEBITO	:=	LCONT->CT2_DEBITO	;	CT2_CREDIT := LCONT->CT2_CREDIT
  CT2_DCD	 :=	LCONT->CT2_DCD		;	CT2_DCC	    :=	LCONT->CT2_DCC		;	CT2_MOEDLC := LCONT->CT2_MOEDLC
  CT2_VLR01	 :=	LCONT->CT2_VLR01	;   CT2_MOEDAS	:=	LCONT->CT2_MOEDAS	;   CT2_HP	   := LCONT->CT2_HP
  CT2_HIST	 :=	LCONT->CT2_HIST  	;	CT2_CRITER	:=	LCONT->CT2_CRITER	; 	CT2_CCD	   := LCONT->CT2_CCD
  CT2_CCC	 :=	LCONT->CT2_CCC		; 	CT2_ITEMD	:=	LCONT->CT2_ITEMD	; 	CT2_ITEMC  := LCONT->CT2_ITEMC
  CT2_CLVLDB :=	LCONT->CT2_CLVLDB	;	CT2_CLVLCR	:=	LCONT->CT2_CLVLCR	;	CT2_VLR02  := LCONT->CT2_VLR02
  CT2_VLR03	 :=	LCONT->CT2_VLR03	;   CT2_VLR04	:=	LCONT->CT2_VLR04	; 	CT2_VLR05  := LCONT->CT2_VLR05
  CT2_ATIVDE :=	LCONT->CT2_ATIVDE 	;	CT2_ATIVCR	:=	LCONT->CT2_ATIVCR 	;	CT2_EMPORI := LCONT->CT2_EMPORI
  CT2_FILORI :=	LCONT->CT2_FILORI  	;	CT2_INTERC	:=	LCONT->CT2_INTERC	;	CT2_IDENTC := LCONT->CT2_IDENTC
  CT2_TPSALD :=	LCONT->CT2_TPSALD	;	CT2_SEQUEN	:=	LCONT->CT2_SEQUEN	;	CT2_MANUAL := LCONT->CT2_MANUAL
  CT2_ORIGEM :=	LCONT->CT2_ORIGEM	; 	CT2_ROTINA	:=	LCONT->CT2_ROTINA	;	CT2_AGLUT  := LCONT->CT2_AGLUT
  CT2_LP 	 :=	LCONT->CT2_LP		;	CT2_SEQHIS	:=	LCONT->CT2_SEQHIS	;	CT2_SEQLAN := LCONT->CT2_LINHA//	CT2_SEQLAN := LCONT->CT2_SEQLAN
  CT2_DTVENC :=	LCONT->CT2_DTVENC	;	CT2_VALOR	:=	LCONT->CT2_VALOR	;	CT2_CONVER := LCONT->CT2_CONVER
  CT2_SLBASE :=	LCONT->CT2_SLBASE	; 	CT2_DTLP	:=	LCONT->CT2_DTLP		;	CT2_VALR02 := LCONT->CT2_VALR02
  CT2_VALR03 :=	LCONT->CT2_VALR03	;	CT2_VALR04	:=	LCONT->CT2_VALR04	;	CT2_VALR05 := LCONT->CT2_VALR05
  CT2_DATATX :=	LCONT->CT2_DATATX	;	CT2_TAXA	:=	LCONT->CT2_TAXA		;	CT2_DTTX02 := LCONT->CT2_DTTX02
  CT2_TAXA02 :=	LCONT->CT2_TAXA02	;	CT2_DTTX03	:=	LCONT->CT2_DTTX03 	;	CT2_TAXA03 := LCONT->CT2_TAXA03
  CT2_DTTX04 :=	LCONT->CT2_DTTX04	;	CT2_TAXA04	:=	LCONT->CT2_TAXA04 	;	CT2_DTTX05 := LCONT->CT2_DTTX05
  CT2_TAXA05 :=	LCONT->CT2_TAXA05	;	CT2_CRCONV	:=	LCONT->CT2_CRCONV 	;	CT2_KEY	   := LCONT->CT2_KEY
  CT2_SEGOFI :=	LCONT->CT2_SEGOFI	;	CT2_DTCV3	:=	LCONT->CT2_DTCV3	;	CT2_USERGA := LCONT->CT2_USERGA
  CT2_USERGI :=	LCONT->CT2_USERGI
  MsUnLock()            
  *
  DbSelectArea("LCONT")
  DbSetOrder(1)
  DBSKIP()
End
*
CTBA190(.T.,MV_PAR01,MV_PAR01,xFilial("CT2"),xFilial("CT2"),"1",.F.,"  ")
*
Return .t.    


                        
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CTB03PERG ³AUTOR: ³Marcos Cesar           ³DATA: ³ 23/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina de valida‡„o para perguntas do parametros.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Contabilidade Gerencial - CROWN Embalagens                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
STATIC FUNCTION CTB03PERG()
_cAlias := Alias()
*
dbSelectArea("SX1")
dbSetOrder(1)
*
_cPerg := _cPerg
_aRegs := {}
*
            // Grupo/Ordem/Pergunta          /Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(_aRegs,{_cPerg,"01","Data do Lançamento ?	","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"02","Arq. a Importar    ?	","","","mv_ch2","C",60,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
*
For i:=1 to Len(_aRegs)
  If !dbSeek(_cPerg+_aRegs[i,2])
    RecLock("SX1",.T.)
    For j:=1 to FCount()
      If j <= Len(_aRegs[i])
        FieldPut(j,_aRegs[i,j])
      Endif
    Next
    MsUnlock()
  Endif
Next
dbSelectArea(_cAlias)
Return