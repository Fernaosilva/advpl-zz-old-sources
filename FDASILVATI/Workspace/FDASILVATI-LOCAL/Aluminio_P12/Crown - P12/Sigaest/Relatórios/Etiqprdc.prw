#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ETIQPRDC  ³AUTOR: ³                       ³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³Impressao etiquetas - Producao auto data informada          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Embalagens                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Katia Bugov   ³19012007³Erro ao iniciar impressao faltava includes    ³±±
±±³ Marion        ³27/10/08³Projeto Aruma                                 ³±±
±±³ Luiz Cesar    ³11/03/10³ Configuracao cadastro de linhas              ³±±
±±³ Luis Alberto  ³06/12/10³Projeto Ponta Grossa                          ³±±
±±³ Cristiane     ³25/01/12³Pegar Turno do SX1 / Servidor. Chamado(236360)³±±
±±³ Cristiane     ³21/08/12³Ajustei SX1 sem o parametro 02 Chamado(236360)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³04/11/13³ PROJETO A027/13 - ARUMA TERESINA - FASE II   ³±±
±±³               ³		   ³CHAMADO: 284710 - Tratamentos para nova filial³±±
±±³               ³        ³ARUMA Teresina                                ³±±
±±³Adriano Guedes ³16/09/14³chamado 3036320 novo layout etiqueta producao ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³12/10/15³Chamado 331747. Caso for sucata de devolução de±±
±±³               ³		   ³cliente obrigar a digitação do num. da ARMC.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³07/07/16³CHAMADO: 350681 - Inclusoa das novas filiais  ³±±
±±³               ³		   ³Cema Estancia e Teresina.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³20/12/17³CHAMADO: 371895 - Projeto Producao Data       ³±±
±±³               ³		   ³Informada.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³04/01/18³CHAMADO: 373212 - Correcao Impressao Retrabalho±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³18/01/18³CHAMADO: 373323 - Ajuste impressao tracos rtrab±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function EtiqPrdc(nQtde,_DtOrig,_HrOrig,cRtrab)

Local cData      

//----------------------------------------
// Alterado por Marion em 27/10/08 - Aruma
//----------------------------------------
//Local cTime      := left(time(),5)
Local cTime      := U_RETTIME()     //left(time(),5
//----------------------------------------

//----------------------------------------
// Alterado por Cristiane  - 25/01/2012
//----------------------------------------
 Local _cTurno     := mv_par02
//----------------------------------------
Local cOP        := SC2->(C2_NUM+C2_ITEM+C2_SEQUEN) 
Local cLinha     := AllTrim(SC2->C2_CLINHA)
Local cTamanho   := SB1->B1_TAMANHO
Local cProduto   := SC2->C2_PRODUTO 
Local cNumDes    := SB1->B1_CVINR
Local nTotLatas  := nQtde 
Local aDadosEti  := {cProduto,nTotLatas,__cUserId,NIL,NIL,NIL,NIL,NIL,NIL,SC2->C2_LOCAL,cOP,nil}
Local cNumEti    := CBGrvEti("01",aDadosEti)
Local cCodBar    := cNumEti
Local cSequencial:= ""
Local cTipLinha  := If(cLinha=="1","A","B")
Local lRetrabalho := .F.
Local cCRWLin := ""
Local cCRW_SN := ""
Local cCRWSeqA := ""
Local cCRWSeqB := ""
Local cCRWSeq := ""
Local cCRWDesc := ""
Local cCRWStr := ""
Local _cRet := ""
Local ni := 0 
Local ni2 := 0
Local nCRWi := 0 
Local nCRWi2 := 0

 //Alberto-06/12/10- Projeto Ponta Grossa
 //Parametro para individualizar filiais que produzem latas
Local _cFilLata := GetMv("CE_FILLATA")  //Alberto-06/12/10- Projeto Ponta Grossa

Private lExecuta := .T.
Private nARMC    := 0

DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1") + SC2->C2_PRODUTO)

If OPRet(cOP)
	U_CRCGrPA1(cOP,{cNumEti})
	lRetrabalho := .T.
EndIf


// Luiz Cesar - 11/03/2010 - busca cadastro de linha                                                 
PBH->(dbsetorder(1))
PBH->(dbseek( xFilial("PBH")+cLinha ))
cCrwLin := PBH->PBH_A_TLIN

cCRW_SN  := GetMV("MV_CRWSEQ")

If Time() > "06:00:00"

   If cCRW_SN == "N"

      // Luiz Cesar - 11/03/2010 - Substituida gravacao de sequencia    
      _cxFilial := xfilial("PBH")
      PBH->(dbsetorder(1))
      PBH->(dbseek(_cxFilial))     
      While !PBH->(eof()) .and. _cxFilial=PBH->PBH_FILIAL                           
            if PBH->(Reclock("PBH",.F.))
               if PBH->PBH_A_COD="1"
                  PBH->PBH_A_SEQ := "000"
               else
                  PBH->PBH_A_SEQ := "500"
               endif
               MsUnlock()
            endif
            PBH->(dbskip())
      End
   
      cCRW_SN := GetMV("MV_CRWSEQ")
      If RecLock("SX6",.f.)
	      SX6->X6_CONTEUDO := "S"
	      MsUnLock()
      EndIf

   EndIf

EndIf //Time() > "06:00:00"

If Time() > "00:00:00" .and. Time() < "06:00:00" .and. cCRW_SN == "S"

   cCRWSeq := GetMV("MV_CRWSEQ")
   If RecLock("SX6",.f.)
      SX6->X6_CONTEUDO := "N"
      MsUnLock()
   EndIf

EndIf //Time()   > "00:00:00" .and. Time() < "06:00:00" .and. ;

PBH->(dbsetorder(1))
IF PBH->(dbseek( xFilial("PBH")+cLinha ))

   cCRWSeqA := PBH->PBH_A_SEQ
   cCRWSeqA := StrZero(Int(Val(cCRWSeqA)+1),3)
   If RecLock("PBH",.f.)     
      PBH->PBH_A_SEQ := cCRWSeqA
      MsUnLock()
   EndIf

EndIf    

//----------------------------------------
// Alterado por Cristiane  - 25/01/2012
//---------------------------------------- 
If SM0->M0_CODIGO+SM0->M0_CODFIL     = '0101'
       _cPerg :="ETICF1    "
ElseIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0102'
       _cPerg :="ETICF2    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0104'
       _cPerg :="ETICF3    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0301' .OR. SM0->M0_CODIGO+SM0->M0_CODFIL = '0105'  // Ricardo Lima - 07/07/16
       _cPerg :="ETICF5    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0302'
       _cPerg :="ETICF3    "
ELSEIF SM0->M0_CODIGO+SM0->M0_CODFIL = '0303' .or. SM0->M0_CODIGO+SM0->M0_CODFIL = '0106' // Ricardo Lima - 08/07/16 //Felipe - 09/10/13 - Inclusao de grupo de perguntas para Teresina
	_cPerg :="ETICF6    "
EndIf
dbselectarea("SX1")
dbsetorder(1)
dbseek(_cPerg+"02")
_cTurno  := alltrim(X1_CNT01)
MV_PAR02:= alltrim(X1_CNT01)  

//----------------------------------------

RecLock("CB0",.f.)
// Luiz Cesar - chamado 371895 - Producao Data Informada - 20/12/2017
_DtNasc := U_RetData()
CB0->CB0_DTNASC := _DtNasc
CB0->CB0_A_ORIG := if(!Empty(_DtOrig),_DtOrig,_DtNasc)
CB0->CB0_CRWSEQ := cCRWLin+cCRWSeqA
CB0->CB0_CLINHA := cLinha 
CB0->CB0_CTURNO := _cTurno                        
CB0->CB0_TM     := cTM
CB0->CB0_CRWHOR := cTime              
CB0->CB0_A_HRO  := if(!Empty(_HROrig),_HROrig,cTime)
//Alex Borges - 02/10/15 - Chamado 331747
If ALLTRIM(CB0->CB0_CODPRO) = Alltrim(Getmv("CE_SUCATA4")) //"Sucata por devolução" 
    //Abre a tela para o operador preencher o número da A.R.M.C.
    While lExecuta
	    ARMC() // Enquanto o usuário não digitar a A.R.M.C. a rotina não continua
    EndDo
	If nARMC <> 0
		CB0->CB0_A_ARMC := Padl(nARMC,TamSX3("CB0_A_ARMC")[1],'0') //Grava o numero da A.R.M.C.
	EndIf
	
Endif
MsUnlock()

cData := Dtoc(CB0->CB0_DTNASC) 

//cDtFabr := cData
//cHrFabr := cTime

// Luiz Cesar - chamado 371895 - Producao Data Informada - 20/12/2017
cDtFabr := Dtoc(CB0->CB0_A_ORIG)
cHrFabr := CB0->CB0_A_HRO

// Adriano Guedes chamado 303632 16/09/14
For ni := 1 to 57
    ni2 := 57 - ni
    If !Empty(SubStr(SB1->B1_DESC,ni2,1))
       nCRWi := ni
       Exit
    Endif
Next
For ni := 1 to nCRWi
    cCRWStr := cCRWStr + "."
Next    
//------------------------------------------
CB5SetImp(MV_PAR01,,,175)

//MSCBLOADGRF("LOGOCBV.GRF") 
MSCBLOADGRF("LOGOCBV.DGI")

MSCBBEGIN(2,4)                             
MSCBBOX(001,003,077,133,5)

// Linhas Horizontais
// Adriano Guedes chamado 303632 16/09/14----------
//MSCBLineH(001,041,053,5)  ADRIANO 
MSCBLineH(001,041,044,5)//  ADRIANO
MSCBLineH(020,062,030,5) 
//MSCBLineH(030,064,053,5) ADRIANO
MSCBLineH(030,064,044,5) // ADRIANO     
MSCBLineH(020,076,030,5)    
MSCBLineH(030,096,044,5)
MSCBLineH(020,103,030,5)   

// Linhas Verticais
//MSCBLineV(020,041,133,5) ADRIANO GUEDES
//MSCBLineV(030,041,133,5) ADRIANO GUEDES
MSCBLineV(020,003,133,5)
MSCBLineV(030,003,133,5)	
MSCBLineV(044,003,133,5)
MSCBLineV(053,003,133,5)	
//--------------------------------------------------
// Logotipo
//--------------------------------
// Alberto 06/12/10 - Projeto Ponta Grossa
//--------------------------------
//MSCBGRAFIC(005,110,"LOGOCBV")                   
MSCBGRAFIC(010,110,"LOGOCBV")                   

// Textos

*--------------------------------------------------*
* Alterado por Marion em 12/04/2006 - Tratamento da CEA *
*--------------------------------------------------*
//If Alltrim(SM0->M0_CODIGO+SM0->M0_CODFIL) == "3301" 
*--------------------------------------------------*
* Alterado por Marion em 17/07/2007 - Tratamento da CEMA *
*--------------------------------------------------*
If Alltrim(SM0->M0_CODIGO+SM0->M0_CODFIL) == "0101" 
   MSCBSAY(005,047,'RAZAO SOCIAL A DEFIN',"B","B","022,014") 
   MSCBSAY(010,047,'ENDERECO A DEFINIR ENDERECO A DEFINIR ENDERECO A ',"B","B","011,007") 
   MSCBSAY(013,052,'CEP A DEFINIR  - MANAUS   - AM - BRASIL',"B","B","011,007") 
   MSCBSAY(016,050,'FONE: A DEFINIR       - FAX: A DEFINIR      ',"B","B","011,007") 
*--------------------------------------------------*
* Alterado por Marion em 17/07/2007 - Tratamento da CEMA *
*--------------------------------------------------*
//ElseIf Alltrim(SM0->M0_CODIGO+SM0->M0_CODFIL) == "0201" 
ElseIf Alltrim(SM0->M0_CODIGO+SM0->M0_CODFIL) == "0102"
*--------------------------------------------------*
   MSCBSAY(005,047,'CROWN EMBALAGENS S/A',"B","B","022,014") 
   MSCBSAY(010,047,'RODOVIA DOM GABRIEL PAULINO BUENO COUTO, KM 80,24',"B","B","011,007") 
   MSCBSAY(013,052,'CEP: 13315-970 - CABREUVA - SP - BRASIL',"B","B","011,007") 
   MSCBSAY(016,050,'FONE: (11) 4529-1000 - FAX: (11) 4529-1045',"B","B","011,007") 
//--------------------------------
// Marion 27/10/08 - Projeto Aruma
//--------------------------------
ElseIf Alltrim(SM0->M0_CODIGO+SM0->M0_CODFIL) == "0301"
   MSCBSAY(005,047,'ARUMA PRODUTORA DE EMBALAGENS DO SERGIPE LTDA',"B","B","018,010") 
   MSCBSAY(010,047,'RODOVIA BR 101 KM 133 - DISTRITO DO GROTAO',"B","B","011,007") 
   MSCBSAY(013,052,'CEP: 49200-000 - ESTANCIA - SE - BRASIL',"B","B","011,007") 
   MSCBSAY(016,050,'FONE: (79) 3111-2000 - FAX: (79) 3111-2000',"B","B","011,007") 
//--------------------------------
//--------------------------------
// Alberto 06/12/10 - Projeto Ponta Grossa
//--------------------------------
ElseIf Alltrim(SM0->M0_CODIGO+SM0->M0_CODFIL) == "0105"  // Ricardo Lima - 27/09/16
   MSCBSAY(005,047,'CROWN EMBALAGENS S/A',"B","B","018,010") 
   MSCBSAY(010,047,'RODOVIA BR 101 KM 133 - DISTRITO DO GROTAO',"B","B","011,007") 
   MSCBSAY(013,052,'CEP: 49200-000 - ESTANCIA - SE - BRASIL',"B","B","011,007") 
   MSCBSAY(016,050,'FONE: (79) 3111-2000 - FAX: (79) 3111-2000',"B","B","011,007")
   
//Felipe - 04/11/13 - Projeto Teresina
ElseIf Alltrim(SM0->M0_CODIGO+SM0->M0_CODFIL) == "0303"
   MSCBSAY(005,047,'ARUMA PRODUTORA DE EMBALAGENS DO SERGIPE LTDA',"B","B","018,010") 
 //MSCBSAY(010,047,'RODOVIA TER 150 KM 16 - POV. SANTA HELENA',"B","B","011,007") 
   MSCBSAY(010,047,'VIA ESTR. ARTERIAL 02 QUADRA F - POLO EMPR. NORTE',"B","B","011,007")  
   MSCBSAY(013,052,'CEP: 64000-000 - TERESINA - PI - BRASIL',"B","B","011,007") 
   MSCBSAY(016,050,'FONE: (86) xxxx-xxxx - FAX: (86) xxxx-xxxx',"B","B","011,007") 
   
ElseIf Alltrim(SM0->M0_CODIGO+SM0->M0_CODFIL) == "0106"
   MSCBSAY(005,047,'CROWN EMBALAGENS S/A',"B","B","018,010") 
 //MSCBSAY(010,047,'RODOVIA TER 150 KM 16 - POV. SANTA HELENA',"B","B","011,007") 
   MSCBSAY(010,047,'VIA ESTR. ARTERIAL 02 QUADRA F - POLO EMPR. NORTE',"B","B","011,007")  
   MSCBSAY(013,052,'CEP: 64000-000 - TERESINA - PI - BRASIL',"B","B","011,007") 
   MSCBSAY(016,050,'FONE: (86) xxxx-xxxx - FAX: (86) xxxx-xxxx',"B","B","011,007")   
   
Else
   MSCBSAY(005,047,ALLTRIM(SM0->M0_NOMECOM),"B","B","018,014") 
   MSCBSAY(010,047,ALLTRIM(SM0->M0_ENDENT),"B","B","011,007") 
   MSCBSAY(013,052,'CEP: '+SUBSTR(SM0->M0_CEPENT,1,5)+'-'+SUBSTR(SM0->M0_CEPENT,6,3)+' - '+ALLTRIM(SM0->M0_CIDENT)+' - '+SM0->M0_ESTENT +' - BRASIL',"B","B","011,007") 
//   MSCBSAY(016,050,'FONE: '+ALLTRIM(SM0->M0_TEL)+' - FAX: '+ALLTRIM(SM0->M0_FAX),"B","B","011,007")  
   MSCBSAY(016,050,'FONE: '+Transform(ALLTRIM(SM0->M0_TEL), "@R (99)9999-9999" )+' - FAX: '+Transform(ALLTRIM(SM0->M0_FAX), "@R (99)9999-9999" ),"B","B","011,007")  

//--------------------------------
Endif

//MSCBSAY(022,123,'DATA:',"B","D","018,010")   
MSCBSAY(022,123,'FABR:',"B","D","018,010")   
MSCBSAY(027,123,'HORA:',"B","D","018,010")   
MSCBSAY(021,092,'TURNO:',"B","D","018,010")   
MSCBSAY(021,065,'LINHA',"B","D","018,010")   
MSCBSAY(021,047,'TAMANHO',"B","D","018,010")   
MSCBSAY(031,113,'N. ETIQUETA',"B","D","018,010")   
MSCBSAY(031,077,'COD. PRODUTO',"B","D","018,010")   

// Luiz Cesar - chamado 371895 - Producao Data Informada - 20/12/2017
if !empty(_DtOrig) .and. !empty(cRtrab) .and. cRtrab="S" // chamado 373212 - correcao retrabalho - 04/01/2018
   MSCBSAY(031,045,'INF.R',"B","D","018,010")  
else
   MSCBSAY(031,045,'N. DESENHO',"B","D","018,010")  
Endif
   
MSCBSAY(045,116,'DESCRICAO',"B","D","018,010")   
IF SB1->B1_TIPO = 'MP' .OR. SB1->B1_TIPO = 'SC'                   //FELIPE - PROJETO SUCATA
	MSCBSAY(045,044,'PESO (KG)',"B","D","018,010")
ELSE
    *--------------------------------------------------*
    * Alterado por Marion em 12/04/2006 - Tratamento da CEA *
    *--------------------------------------------------*
    //If Alltrim(SM0->M0_CODIGO+SM0->M0_CODFIL) == "3301" 
    *--------------------------------------------------*
    * Alterado por Marion em 17/07/2007 - Tratamento da CEMA *
    *--------------------------------------------------*
    If Alltrim(SM0->M0_CODIGO+SM0->M0_CODFIL) == "0101" 
    *--------------------------------------------------*
      // MSCBSAY(045,044,'QTDE.TAMPAS',"B","D","018,010") Adriano Guedes chamado 303632 16/09/14
       MSCBSAY(021,024,'QTDE.TAMPAS',"B","D","018,010")  //Adriano Guedes chamado 303632 16/09/14 	
    *--------------------------------------------------*
    * Alterado por Marion em 17/07/2007 - Tratamento da CEMA *
    *--------------------------------------------------*
    //ElseIf Alltrim(SM0->M0_CODIGO+SM0->M0_CODFIL) == "0201" 
    //--------------------------------
    // Marion 27/10/08 - Projeto Aruma
    //--------------------------------
    //--------------------------------
    // Alberto 06/12/10 - Projeto Ponta Grossa
    //--------------------------------
//    ElseIf Alltrim(SM0->M0_CODIGO+SM0->M0_CODFIL) $ "0102/0301"
    ElseIf Alltrim(SM0->M0_CODIGO+SM0->M0_CODFIL)  $ _cFilLata
    //--------------------------------
    *--------------------------------------------------*
	 //  MSCBSAY(045,044,'QTDE. LATAS',"B","D","018,010")  Adriano Guedes chamado 303632 16/09/14
	 MSCBSAY(021,024,'QTDE. LATAS',"B","D","018,010")    // Adriano Guedes chamado 303632 16/09/14
	Endif   
ENDIF
//MSCBSAY(045,034,'SEQ.',"B","D","018,010")  Adriano Guedes chamado 303632 16/09/14
MSCBSAY(031,020,'SEQUENCIAL',"B","D","018,010") // Adriano Guedes chamado 303632 16/09/14  
//MSCBSAY(045,006,'DOC.',"B","D","018,010")   

// DADOS

//   MSCBSAY(002,011,SubStr(cData,4,2),"B","G","180,065")             //MES   Adriano Guedes chamado 303632 16/09/14
MSCBSAY(002,011,SubStr(cDtFabr,4,2),"B","G","180,065")             //MES  
MSCBSAY(022,104,cDtFabr,"B","B","022,014")                          //DATA
MSCBSAY(026,107,cHrFabr,"B","B","022,014")                          //HORA
MSCBSAY(021,087,_cTurno,"B","D","036,020")                         //TURNO 
MSCBSAY(026,080,"OP "+SubStr(cOP,1,6),"B","B","022,014")         //OP    
MSCBSAY(025,067,cLinha,"B","D","033,021")                         //LINHA
MSCBSAY(025,047,cTamanho,"B","D","033,021")                       //TAMANHO  
MSCBSAY(037,097,cNumEti,"B","B","044,035")                        //ETIQUETA
MSCBSAY(037,065,cProduto,"B","B","033,021")                       //PRODUTO
// Luiz Cesar - chamado 371895 - Producao Data Informada
IF !empty(_DtOrig)  .and. !empty(cRtrab) .and. cRtrab="S" // chamado 373212- correcao retrabalho
   MSCBSAY(037,041,cData,"B","B","022,014")                          //DATA
   MSCBSAY(041,045,cTime,"B","B","022,014")                          //HORA
else
   MSCBSAY(037,044,cNumDes,"B","D","033,021")                         // DESENHO
endif   

nCRWi2 := 57 - nCRWi                                               
//cCRWDesc := SubStr(SB1->B1_DESC,1,nCRWi2) + cCRWStr  Adriano Guedes chamado 303632 16/09/14
cCRWDesc := SubStr(SB1->B1_DESC,1,nCRWi2) + cCRWStr                          //   Adriano Guedes chamado 303632 16/09/14
//MSCBSAY(048,010,cCRWDesc,"B","B","022,014")    //DESCRICAO  Adriano Guedes chamado 303632 16/09/14
MSCBSAY(048,004,cCRWDesc,"B","B","022,014")    //DESCRICAO Adriano Guedes chamado 303632 16/09/14

IF SB1->B1_TIPO = 'MP' .OR. SB1->B1_TIPO = 'SC'                           // FELIPE - PROJETO SUCATA
  //	MSCBSAY(048,044,Str(nTotLatas),"B","B","025,017")                      //PESO   Adriano Guedes chamado 303632 16/09/14
		MSCBSAY(025,013,Str(nTotLatas),"B","B","025,017")                      //PESO   Adriano Guedes chamado 303632 16/09/14
ELSE
  //	MSCBSAY(048,044,Str(nTotLatas),"B","D","033,021")                      //QTDE LATAS Adriano Guedes chamado 303632 16/09/14
  MSCBSAY(025,013,Str(nTotLatas),"B","D","033,021")                      //QTDE LATAS   Adriano Guedes chamado 303632 16/09/14
ENDIF
//MSCBSAY(047,022,CB0->CB0_CRWSEQ,"B","B","043,025")                //SEQUENCIAL   Adriano Guedes chamado 303632 16/09/14
MSCBSAY(034,012,CB0->CB0_CRWSEQ,"B","B","063,035")                //SEQUENCIAL     Adriano Guedes chamado 303632 16/09/14
//MSCBSAY(050,004,SD3->D3_DOC,"B","D","022,014")                //DOCUMENTO
MSCBSAYBAR(053,011,cCodBar,"R","C",24,.F.,.F.,.T.,,6,5,.F.,.F.,,,)
// Luiz Cesar - chamado 373323 - ajuste impressao tracos
If lRetrabalho .and. cRtrab="N"  
    MSCBSAY(041,056,"--","B","D","033,021")
EndIf  
MSCBEND()

MSCBCLOSEPRINTER() 

//Felipe - 03/01/2012 - Retirar todo o IF ate 29/02/2012
If SM0->M0_CODIGO + SM0->M0_CODFIL == "0301" .OR. SM0->M0_CODIGO + SM0->M0_CODFIL == "0105"  // Ricardo Lima - 07/07/16
	_cRet := _cRet + "- Turno: "  + _cTurno
	_cRet := _cRet + " - Linha: " + cLinha
	_cRet := _cRet + " - O.P.: "  + Alltrim(cOP)
	_cRet := _cRet + " - Etiq: "  + cNumEti
	Return _cRet
EndIf

Return                             

//--verifica se OP e' de retravalho
Static Function OPRet(cOP)
PA1->(dbSetOrder(1))
Return PA1->(dbSeek(xFilial()+cOP))    


//Alex Borges - 12/10/15 - Chamado 331747
Static Function ARMC

lRet := .T.
nTamCmp   := TamSX3("CB0_A_ARMC")[1]
_lOk      := .F.
     
DEFINE MSDIALOG oDlg1 Title "NUMERO DA A.R.M.C." from 00,00 TO 100,250 pixel
	@ 012,010 Say "NUM. A.R.M.C...: " Size 50,07 Of oDlg1 Pixel
	@ 012,070 Msget nARMC Size 20,07 of oDlg1 Pixel VALID NAOVAZIO() PICTURE PesqPictQt("CB0_A_ARMC") 
	DEFINE SBUTTON FROM 035,090 TYPE 1 ACTION  (_lOk := .T.,oDlg1:End())  ENABLE OF oDlg1
ACTIVATE MSDIALOG oDlg1 CENTER
		
If _lOk
	If MsgYesNo("Confirma a A.R.M.C. "+Alltrim(STR(nARMC))+" ?" ,"AVISO")
		lExecuta := .F.
	EndIF          
EndIf
		    
Return lRet