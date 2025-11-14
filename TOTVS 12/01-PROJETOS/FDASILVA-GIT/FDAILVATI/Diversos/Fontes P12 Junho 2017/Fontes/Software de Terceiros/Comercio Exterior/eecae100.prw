#INCLUDE "EECAE100.ch"    
#define PC_CF "8" //Processo de exportação de café
#define PC_CM "9" //Processo de exportação de commodites 
#define ST_CD "Q" //processo/embarque cancelado por devolução (EE7/EEC)  //NCF - 25/05/2015
#define ST_ME "R" //Processo com câmbio em movimento no exterior         //NCF - 25/11/2015 
  
#define ENTER CHR(13)+CHR(10)
/*
Programa        : EECAE100.PRW
Objetivo        : Manutencao de Embarques de processos de exportacao
Autor           : Heder M Oliveira
Data/Hora       : 26/01/99 12:44   
Obs.            :
Revisão         : Alcir Alves - Adaptação da rotina de rateio para criação de novas categorias,inclusão de uma nova campo no array de rateio definindo uma categoria de rateio
Data/Hora       : 08/11/05 16:00
Revisao         : Osman Medeiros Jr.    
Data/Hora       : 04/06/01 17:11
Revisao         : Jeferson Barros Jr. - Melhoria no desempenho da manutenção de processos.
Data/Hora       : 24/07/01 13:00
Revisao         : Gustavo Carreiro    - Integração com Drawback
Data/Hora       : 15/02/02 15:20
Revisao         : Osman Medeiros Jr.  - Manutençao de Invoices.  
Data/Hora       : 22/06/05 10:11
*/                          
#include "EEC.CH"

#COMMAND E_RESET_AREA => EEC->(dbSetOrder(1)) ;;
                         WorkIP->(EECEraseArq(cNomARQIP,cNomArq5)) ;;
                         WorkDe->(EECEraseArq(cNomArq1))  ;;
                         WorkAg->(EECEraseArq(cNomArq2))  ;;
                         WorkIn->(EECEraseArq(cNomArq3))  ;;
                         WorkEm->(EECEraseArq(cNomArq4))  ;;
                         WorkNF->(EECEraseArq(cNomArq6))  ;;
                         WorkNo->(EECEraseArq(cNomArq7))  ;;
                         IF(Select("WorkDoc")  > 0,WorkDoc->(EECEraseArq(cNomArq8,cNomArq82)),) ;;
                         IF(Select("WorkCalc") > 0,WorkCalc->(EECEraseArq(cNomArq9)),) ;;
                         IF(Select("WorkInv") > 0,WorkInv->(EECEraseArq(cArqCapInv)),) ;;
                         IF(Select("WorkDetInv") > 0,WorkDetInv->(EECEraseArq(cArqDetInv,cArq2DetInv)),) ;;
                         If(Select("WORKSLD_AD") > 0,WORKSLD_AD->(EECEraseArq(cArqAdiant)),) ;; // By JPP - 08/02/2006 - 10:50
                         If(Select("WkEY5") > 0,WkEY5->(EECEraseArq(cArqWkEY5, cArq2WkEY5)),) ;;
                         If(Select("WkEY6") > 0,WkEY6->(EECEraseArq(cArqWkEY6)),) ;;
                         If(Select("WkEY7") > 0,WkEY7->(EECEraseArq(cArqWkEY7, cArq2WkEY7)),) ;;
                         IF(Select("WorkGrp")  > 0, WorkGrp->(EECEraseArq(cNomArqGrp)),) ;;
                         IF(Select("WorkOpos") > 0,WorkOpos->(EECEraseArq(cNomArqOpos)),) ;;
                         If(Select("WKEXZ") > 0, WKEXZ->(EECEraseArq(cArqCapOIC)),) ;;
                         If(Select("WKEY2") > 0, WKEY2->(EECEraseArq(cArqDetOIC)),) ;;
                         If(Select("WkArm") > 0, WkArm->(EECEraseArq(cWorkArmazem)),) ;;
                         If(Select("WkEYU") > 0, WkEYU->(EECEraseArq(cArqWkEYU)),) ;; // By JPP - 14/11/2007 - 14:00
                         If(Select("Wk_NfRem") > 0, Wk_NfRem->(EECEraseArq(cArqNFRem)),) ;;
                         If(Select("WorkEDG") > 0, WorkEDG->(EECEraseArq(cArqDrawSC)),) ;; //TRP-16/02/2009
                         If(Select("WKEWI") > 0, WKEWI->(EECEraseArq(cArqWkEWI)),)
                        
//DFS - 25/10/12 - Troca de DbZap para AvZap devido ao error.log 'Zap function is not supported in DBF'
#COMMAND E_ZAP_AREA =>EEC->(DBSETORDER(1))  ;;
                        AvZap("WorkIP")     ;;
                        AvZap("WorkDe")     ;;
                        AvZap("WorkAg")     ;;
                        AvZap("WorkIn")     ;;
                        AvZap("WorkEm")     ;;
                        AvZap("WorkNF")     ;;
                        AvZap("WorkNo")     ;;
                        IF(Select("WorkDoc")  > 0,AvZap("WorkDoc") ,) ;;
                        IF(Select("WorkCalc") > 0,AvZap("WorkCalc"),) ;; 
                        IF(Select("WorkInv")  > 0,AvZap("WorkInv"),)  ;;
                        IF(Select("WorkDetInv")  > 0,AvZap("WorkDetInv"),) ;;
                        IF(Select("WkEY5")  > 0,AvZap("WkEY5"),) ;;
                        IF(Select("WkEY6")  > 0,AvZap("WkEY6"),) ;;
                        IF(Select("WkEY7")  > 0,AvZap("WkEY7"),) ;;
                        If(Select("WkArm") > 0,AvZap("WkArm"),) ;;
                        IF(Select("WorkGrp")  > 0,AvZap("WorkGrp"),) ;;
                        IF(Select("WorkOpos") > 0,AvZap("WorkOpos"),) ;;
                        If(Select("WKEXZ") > 0, AvZap("WKEXZ"),) ;;
                        If(Select("WKEY2") > 0, AvZap("WKEY2"),) ;;
                        If(Select("WkArm") > 0, AvZap("WkArm"),) ;;
                        If(Select("WkEYU") > 0, AvZap("WkEYU"),) ;; // By JPP - 14/11/2007 - 14:00
                        If(Select("Wk_NfRem") > 0, AvZap("Wk_NfRem"),) ;;
                        If(Select("WorkEDG") > 0, AvZap("WorkEDG"),);;  //TRP-16/02/2009
                        If(Select("WKEWI") > 0, AvZap("WKEWI"),)

#xTranslate SumTotal() => Eval(bTotal,"SOMA")
#xTranslate SubTotal() => Eval(bTotal,"SUBTRAI")

Static cFilterBrw  := ""

/*
Funcao      : EECAE100()
Parametros  : 
Retorno     : .T.
Objetivos   : Executar mbrowse
Autor       : Heder M Oliveira
Data/Hora   : 26/01/99 14:13
Revisao     : Jeferson Barros Jr - 24/07/01 13:25 - Melhoria no desempenho da manutenção de processos.
Obs.        :
*/
*------------------
Function EECAE100(nRecEEC,nOpcBrowse)
*------------------
Local nOrderSX3 := SX3->(IndexOrd()), i
Local lRet:=.T.,cOldArea:=select(),cAlias:="EEC",cAVG0034

Local cExpFilter := ""  // PLB 03/08/07 - Filtro a ser aplicado antes do MBrowse

Local cCodId   := UPPER(AvKey(GetMV("MV_AVG0035",,"PORT."),"X5_CHAVE")) //FSM - 12/05/11

Private oUpdAtu
Private lValLC := .F. //LGS-04/07/2014
Private lCpoAcrDcr := AVFLAGS("ACR_DEC_DES_MUL_JUROS_CAMBIO_EXP") //NCF - 14/08/2015 - Tratamento Acresc./Decres./Multa/Juros/Desconto no controle de cambio SIGAEEC x SIGAFIN
Private lExcTitEET := .F.  // GFp - 19/08/2016
//AjustaSX3() //LRS - 25/06/2015 Nopado, P12 não utiliza AjustaSX..
Ae100AtuDic() // JPM - 20/03/06
//AjustaSX7() //LRS - 25/06/2015 Nopado, P12 não utiliza AjustaSX..
//AjustaSXB() //LRS - 25/06/2015 Nopado, P12 não utiliza AjustaSX..

// *** GFP - Tratamento para carga padrão da tabela EYG - 19/08/2011
If FindFunction("AvUpdate01")
   oUpdAtu := AvUpdate01():New()
EndIf

If ValType(oUpdAtu) == "O" .AND. &("MethIsMemberOf(oUpdAtu,'TABLEDATA')") .AND. Type("oUpdAtu:lSimula") == "L"
   If ChkFile("EYG")
      oUpdAtu:aChamados := {{nModulo,{|o| EDadosEYG(o)}}}
      oUpdAtu:Init(,.T.)
   EndIf
EndIf
// *** Fim GFP


// by CAF 13/01/2005 - Abrir o EXB, na 8.11 o Protheus não abre os arquivos pelo menu.
dbSelectArea("EXB")
dbSelectArea("SYS")
IF SX2->(dbSeek("EXL"))
   dbSelectArea("EXL")
Endif
IF SX2->(dbSeek("EXM"))
   dbSelectArea("EXM")
Endif
IF SX2->(dbSeek("EES"))
   dbSelectArea("EES")
Endif
IF SX2->(dbSeek("EXP"))
   dbSelectArea("EXP")
Endif
IF SX2->(dbSeek("EXR"))
   dbSelectArea("EXR")
Endif

//Tabelas de Armazéns
IF SX2->(dbSeek("EY5"))
   dbSelectArea("EY5")
Endif
IF SX2->(dbSeek("EY7"))
   dbSelectArea("EY7")
Endif

dbSelectArea("EEF")

//Private lIntegra:=if(valtype(GetMV("MV_EECFAT"))=="L",GetMV("MV_EECFAT"),.F.)
Private lIntegra:=IsIntFat() // ** By JBJ 29/05/02

Private lInt := lIntegra // lIntegra nao cabia no x3_when do ee9_sldini

Private cFilSB1Aux  := xFilial("SB1"), lAbriuExp:= .F.
Private cTIPMEN:=TM_SIT,cIDCAPA

Private cCadastro:=AVTITCAD("EEC")//"Embarque"

// caf 25/03/2004
Private cWHENOD,cVIA,cWHENSA1,cWHENSA2,lMV0039,aMEMOITEM

Private bTotal := {|x| x := if(x=="SOMA",1,-1),;
                      M->EEC_PESLIQ += x*If(lConvUnid,AvTransUnid(WorkIp->EE9_UNPES,If(!Empty(M->EEC_UNIDAD),M->EEC_UNIDAD,"KG"),WorkIp->EE9_COD_I,WorkIp->EE9_PSLQTO,.F.),WorkIp->EE9_PSLQTO),;
                      M->EEC_PESBRU += x*If(lConvUnid,AvTransUnid(WorkIp->EE9_UNPES,If(!Empty(M->EEC_UNIDAD),M->EEC_UNIDAD,"KG"),WorkIp->EE9_COD_I,WorkIp->EE9_PSBRTO,.F.),WorkIp->EE9_PSBRTO),;
                      M->EEC_TOTPED += x*WorkIP->EE9_PRCINC,;
                      M->EEC_TOTITE += x*1,;
                      AE100TTela(.F.)}

Private aMemos := { {"EEC_CODMAR","EEC_MARCAC"},;
                    {"EEC_DSCGEN","EEC_GENERI"},;
                    {"EEC_CODMEM","EEC_OBS"},;
                    {"EEC_CODOBP","EEC_OBSPED"},;
                    {"EEC_INFGER","EEC_VMINGE"} } // GFP - 28/05/2014
                       
Private lLibPes:= GetNewPar("MV_AVG0009",.F.)                       
 
Private aCampoPed:={}, aPITDELETADOS:={}, aPITPOS, lPITGRAVA, cNOMARQ, cNOMARQIP
  
Private aCAMPOPIT:={}

Private lSITUACAO:=.T. 
   
Private oItens,oVlrTotSCob, oPedido, oLiquido, oBruto, cITEPIC:=AVSX3("EEC_TOTITE",AV_PICTURE),;
        cTPEPIC:=AVSX3("EEC_TOTPED",AV_PICTURE), cPLIPIC:=AVSX3("EEC_PESLIQ",AV_PICTURE),;
        cPBRPIC:=AVSX3("EEC_PESBRU",AV_PICTURE),cPESQDESP,aHDENCHOICE

Private aCamposEXL := {}
          
Private cNomArq5 // Indice 2 para o WorkIP

//cria variaveis para Embalagens
Private cNOMARQ4

//Cria variaveis para Cambio
Private aITEMCAMBIO

//Cria variaveis para Itens processos
Private aITEMENCHOICE

//Cria variaveis para Registro documentos
Private aITEMREGDOC

//Cria variaveis para transito
Private aITEMTRANSITO

//Cria variaveis para faturamento
Private aITEMFATURA

// Cria variaveis para Depesas ...
Private aDeEnchoice, aDePos, aDeBrowse
Private cNomArq1

// Cria variaveis para agentes/empresas
Private aAgEnchoice, aAgPos, aAgBrowse
Private cNomArq2

// Cria variaveis para instituicoes
Private aInEnchoice, aInPos, aInBrowse
Private cNomArq3

// Alterado por Heder M Oliveira - 8/13/1999
Private cCodImport := Space(AVSX3("EEC_IMPORT",AV_TAMANHO)) // Usado na funcao AE100IMPORT

// Cria variaveis para Notas Fiscais AWR Sexta Feira 13/08/1999
Private aNFDeletados:={}
Private cNomArq6

// Cria variaveis para Notify's.
Private aNoEnchoice, aNoPos, aNoBrowse
Private cNomArq7 

Private lFilter := .T.  //TRP - 28/11/2011 - Variável criada para a Kaefer (088686), que será utilizada em rdmake para desabilitar os filtros da mBrowse.
Private cCodIt := ""  // GFP - 04/03/2013

// Cria variaveis para a agenda de atividades.
Private aDocBrowse, aDocDeletados:={}
Private cNomArq8, cNomArq82
Private cTPMODU := "" 
Private lTemTPMODU
Private bTPMODUECF

Private aPreCalcBrowse, aPreCalcDeletados:={}
Private cNomArq9

//RMD - Verifica se possui tratamentos de consignação
Private lConsign := EECFlags("CONSIGNACAO")
If lConsign .And. !Type("cTipoProc") == "C"
   Private cTipoProc := PC_RG
EndIf

// ** AAF - 13/09/04 - Trata Back To Back ?
Private lBACKTO    := GetMV("MV_BACKTO",,.F.) .AND. ChkFile("EXK") ;
                      .AND. EE8->( FieldPos("EE8_INVPAG") > 0 ) .AND. EE9->( FieldPos("EE9_INVPAG") > 0  );
                      .And. (!lConsign .Or. cTipoProc $ PC_BN+PC_BC)
                      //RMD - 02/05/06 - Não inclui o tratamento de Back To Back no pedido regular quando estiver habilitada a rotina específica de Back to Back.

//Cria variáveis para uso nas funções do Drawback
Private lIntDraw := (!lConsign .OR. !lBackTo) .And. GetMV("MV_EEC_EDC",,.F.) .And. ( GetMV("MV_AVG0024",,"") != SM0->M0_CODFIL .Or. Empty( GetMV("MV_AVG0024",,"") ) )//PLB 07/02/06 - Verifica se existe a integração com o Módulo SIGAEDC e se está na filial de Off-Shore
Private lIntFina := GetMV("MV_EEC_EFF",,.F.) //Verifica se existe a integração com o Módulo SIGAEFF
SX3->(DBSETORDER(2))
Private lExistEDD   := SX3->(dbSeek("EDD_FILIAL"))  //GFC - 18/07/2003 - Drawback Anterioridade
Private lOkEE9_ATO  := SX3->(dbSeek("EE9_ATOCON"))
Private lYSTPMODU   := SX3->(DBSEEK("YS_TPMODU")) .AND. SX3->(DBSEEK("YS_MOEDA"))
Private lOkYS_PREEMB:= SX3->(dbSeek("YS_PREEMB")) .and. SX3->(dbSeek("YS_INVEXP"))
lTemTPMODU := SX3->(DbSeek("ECF_TPMODU"))

//RMD - 17/05/06
If lIntDraw .And. lConsign .And. cTipoProc $ PC_VR+PC_VB
   lIntDraw := .F.
EndIf

//Selecionar Pedido(Integrado com Faturamento - SIGAFAT) não Faturado.
Private lSelNotFat := SuperGetMV("MV_AVG0067", .F., .F., xFilial("EE9")) .Or. (AvFlags("EEC_LOGIX") .And. cTipoProc $ PC_BN+PC_BC) //MCF - 19/07/2016


Private lNRotinaLC := .f.
//JPM - 23/12/04 - Define se é a nova rotina de Carta de Crédito
lNRotinaLC :=    (EEL->(FieldPos("EEL_SLDVNC")) # 0) ;
           .And. (EEL->(FieldPos("EEL_SLDEMB")) # 0) ;
           .And. (EEL->(FieldPos("EEL_RENOVA")) # 0)

//JPM - 01/02/05 - Define se é o tratamento de comissão com mais de um agente por item.
Private lTratComis := GETMV("MV_AVG0077",,.F.)

Private cOcorre := OC_EM

// By OMJ - 17/06/05 - Tratamento de Faturas
Private cArqCapInv
Private aInvEnchoice, aInvBrowse

Private cArqDetInv,cArq2DetInv
Private aDetInvBrowse
Private aDetInvEnchoice,aAltDetInv
Private aCInvDeletados := {}
Private aDInvDeletados := {}
Private lRefazRateio   := .F.

//Manutenção de OIC´s
Private aCapOICDel := {}
Private aDetOICDel := {}
Private aEXZBrowse := {}
Private aEY2Browse := {}
Private aSafras    := {}

//Bruno Akyo Kubagawa - 27 de Janeiro de 2011 
//Verificar quebra por OIC e tratamento para marcação do OIC
Private lQuebraOIC := GetMv("MV_AVG0199",,.F.)
Private lMarcacao  := GetMv("MV_AVG0200",,.F.)
//TRP - 17/02/2009 - Variáveis para o controle de drawback sem cobertura cambial
Private lDrawSC := ChkFile("EDG")   //Verifica se a tabela para Draw Back sem cobertura cambial existe (EDG)
Private aDelEdg := {}
Private cArqDrawSC
//RMD - 09/05/06 - Tratamento de venda por consignação
Private cArqWkEY5, cArq2WkEY5, cArqWkEY6, cArqWkEY7, cArq2WkEY7
Private aEY7Deletados := {}

//TRP - 29/10/10 - Notas Fiscais dos Fabricantes
Private aEWIDel:= {}
Private cArqWkEWI
//Retorno do F3 nos Itens do Pedido
Private cRetF3BtB

Private cArqWkEYU, aCampoEYU, lItFabric := GetMv("MV_AVG0138",,.F.), aItFabPos, aEYUDel,nRegFabrIt  // By JPP - 14/11/2007 - 14:00

Private lIntEmb := EECFlags("INTEMB")
// PLB 21/06/07 - Verifica se o Drawback possui Multi-Filial
Private lMFilEDC  := VerSenha(115)  ;
                     .And.  Posicione("SX2",1,"ED1","X2_MODO") == "C" ;
                     .And.  Posicione("SX2",1,"ED2","X2_MODO") == "C" ;
                     .And.  Posicione("SX2",1,"EDD","X2_MODO") == "C" ;
                     .And.  Posicione("SX2",1,"EE9","X2_MODO") == "E" ;
                     .And.  Posicione("SX2",1,"SW8","X2_MODO") == "E" ;
                     .And.  ED1->( FieldPos("ED1_FILORI") ) > 0  ;
                     .And.  ED2->( FieldPos("ED2_FILORI") ) > 0  ;
                     .And.  EDD->( FieldPos("EDD_FILEXP") ) > 0  ;
                     .And.  EDD->( FieldPos("EDD_FILIMP") ) > 0

//FSM - 12/05/11
Private cSXBID    := IncSpace(cCodId+"-"+Tabela("ID",cCodId),AVSX3("EE4_IDIOMA",AV_TAMANHO),.f.)

Private nTotPesBru := 0, nPesBrEmb := 0   // GFP - 07/01/2014

Private lTotRodape := EEC->(FieldPos("EEC_TOTFOB")) # 0  .AND. EEC->(FieldPos("EEC_TOTLIQ")) # 0   // GFP - 11/04/2014

If Select("Header_p") = 0
   AbreEEC()
EndIf

If lTemTPMODU
   cTPMODU:='EXPORT'
   bTPMODUECF := {|| ECF->ECF_TPMODU = 'EXPORT' }
Else
   bTPMODUECF := {|| .T. }
EndIf

If lIntDraw
   // ** AAF 18/04/05 - Verifica se o F3 de Ato Concessório está ativado.
   If SX3->( dbSeek("EE9_ATOCON") ) .AND. Empty(SX3->X3_F3)
      RecLock("SX3",.F.)
      SX3->X3_F3 := "EI1"
      SX3->( MsUnLock() )
   Endif
   // **
Else
   // ** AAF 18/04/05 - Retirae o F3 de Ato Concessório caso não haja integração.
   If SX3->( dbSeek("EE9_ATOCON") ) .AND. !Empty(SX3->X3_F3)
      RecLock("SX3",.F.)
      SX3->X3_F3 := "   "
      SX3->( MsUnLock() )
   Endif
   // **
   If lExistEDD
      Private fWorkAnt, fWorkAnt2, fWorkAnt3
   EndIf
EndIf

SX3->(DBSETORDER(nOrderSX3))

Private cFilED3, cFilSA5:=xFilial("SA5"), cFilED0, cFilEE9:=xFilial("EE9"), cFilEDD, cFilED1, cFilED2
Private cFilEE8:=xFilial("EE8"), cFilSYS:=xFilial("SYS"), cFilEDE

// Flag para verificacao de intermediario na geracao do embarque...
Private lIntermed :=.f.

Private cItens:=""

Private lALTERA:=.T.

//RMD - 06/05/08 - Declarado lCambio como .F. para caso algum campo customizado para a fase de câmbio utilize esta variável na condição de when.
Private lCambio := .F.

// Flag para conversao de unidades ...
Private lConvUnid:=.f.

// Flag para tratamento de commodities ...
Private lCommodity:=.f. // ** By JBJ - 22/06/2002 - 17:36 ...

// ** By JBJ - 11/11/2002 - Flag para acionamento de Adiantamentos (pagamento antecipado).
Private lPagtoAnte := GetMv("MV_AVG0039",,.f.)

// ** By JBJ - 06/12/2002 - Flag para teste nos gatilhos na manutencao de pagamento antecipado.
Private lIsEmb := .t.

// ** By JBJ - 29/10/2003 - Flag para habilitar botão de digitação dos dados do siscomex. (RE/SD/Ato concessório).
Private lDigDataSis := .f.

Private lRecriaPed := .f., lAtuFil := .f.

Private aEECCamposEditaveis := {}

/* Array de controle de dados importantes para os tratamentos de pré-calculo. Os valores que serão gravados
   no array, servirá para verificar qdo as despesas terão que se reapuradas. */
Private aDadosPreCalc := {}

Private cFilBr := "", cFilEx := ""

Private lB2BFat := IsProcNotFat()
              
Private bTiraMark := {|| WorkIP->WP_FLAG:="",;
                       If((lIntegra .Or. AvFlags("EEC_LOGIX") ) .and. !lB2BFat .and. !lSelNotFat, WorkIP->WP_SLDATU := WorkIP->EE9_SLDINI, WorkIP->WP_SLDATU += WorkIP->EE9_SLDINI ),; //ER - 03/12/2008. Apenas quando for integração com o Faturamento, sem a possibilidade de incluir Embarques sem Nota e em processos regulares que o saldo será copiado e não adicionado ao campo WP_SLDATU.
                       WORKIP->WP_OLDINI := WorkIP->EE9_SLDINI,;
                       WorkIP->EE9_SLDINI := 0,;
                       SubTotal(),;
                       WorkIP->EE9_PRCTOT := 0,;
                       WorkIP->EE9_PRCINC := 0,;
                       If(!lLibPes,WorkIP->EE9_PSLQTO := 0,),; // JPM - !lLibPes - 23/02/06 - Não zerar os pesos quando for digitação manual.
                       If(!lLibPes,WorkIP->EE9_PSBRTO := 0,),;
                       WorkIP->EE9_QTDEM1 := 0,;
                       AEAntMarca(2), AE108VlMark(.F.) }


// ** JPM - 03/03/05 - Define se haverão os novos tratamentos de alteração de valores após o embarque.
Private lAltValPosEmb := GetMv("MV_AVG0081",,.f.)

// ** JPM - 09/03/05 - Habilita os novos tratamentos de multi Off-Shore
Private lMultiOffShore := GetMv("MV_AVG0083",,.f.) .And. EEC->(FieldPos("EEC_NIOFFS")) > 0;
                                                   .And. EEC->(FieldPos("EEC_CLIENF")) > 0;
                                                   .And. EEC->(FieldPos("EEC_CLOJAF")) > 0
                                                   

/* By JBJ - 24/02/2005 - Flag para habilitar/desabilitar a rotina de
                         levantamento de campos e replicação de dados na filial de off-shore. */
Private lReplicaDados := GetMv("MV_AVG0079",,.f.)

Private aProdComDif:={}

//JPM - variável que define se é uma replicacao de processo - Novos tratamentos de Multi Off-Shore
Private lReplicacao := .f.

// ** Variáveis utilizadas na função de replicação de dados.
Private cArqMain, cArqMain2, cArqMain3, cArqMain4

// By JPP - 08/02/2006 - 10:50 - Arquivo temporário utilizado na validação e controle de adiantamentos.
Private cArqAdiant

//ER - 13/11/2008.
Private lNfRemessa := .F.
If GetMv("MV_AVG0174",.T.)
   lNfRemessa := GetMv("MV_AVG0174",.F.,.F.) .and. lIntegra
EndIf
/* WFS 26/01/2010
   Inclusão do tratamento de nota fiscal de remessa, para atender
   ao convênio ICMS n.º 84 no DOU de 29/09/09 */
If lNfRemessa
   ChkFile("EYY")
   Select("EYY")

   If FieldPos("EYY_PEDIDO") == 0 .And. FieldPos("EYY_SEQUEN") == 0 .And. FieldPos("EYY_FASE") == 0
      MsgInfo(STR0199 + ENTER +; //STR0199	"Para continuar utilizando a rotina de notas fiscais de remessa será necessário "
              STR0200 + ENTER +; //STR0200 "aplicar o compatibilizador UE080265. Favor contactar o suporte técnico "
              STR0201, STR0035) //STR0201	"da Trade - Easy ou do fornecedor do seu sistema."//STR0035	"Atenção"
      lNfRemessa:= .F.
   EndIf
EndIf


Private aNfRemDeletados := {}
Private cArqNFRem

If EEC->(FieldPos("EEC_INFCOF")) # 0 //LGS-30/10/2015
   aaDD(aMemos,{"EEC_INFCOF","EEC_VMDCOF"})
EndIf

/* JPM - 22/09/05 - Substituído por função genérica
// ** By JBJ - 22/06/2002 - 17:38 ...
cAVG0034 := GETMV("MV_AVG0034",,"")
cAVG0034 := IF(ALLTRIM(cAVG0034)=".","",cAVG0034)
If GetMv("MV_AVG0029",,.F.) .And. !Empty(cAVG0034)
   lCommodity:=.t.
EndIf
*/

lCommodity := EECFlags("COMMODITY")

// ** By JBJ - 14/06/2002 - 15:35 ...
If (EEC->(FieldPos("EEC_UNIDAD")) # 0) .And. (EE9->(FieldPos("EE9_UNPES")) # 0) .And.;
   (EE9->(FieldPos("EE9_UNPRC")) # 0)
   lConvUnid :=.t.
EndIf

/* JPM - 22/09/05 - Substituído por função genérica (Inclusive joga o conteúdo das variáveis cFilBr e cFilEx
cFilBr := GETMV("MV_AVG0023",,"")
cFilBr := IF(ALLTRIM(cFilBr)=".","",cFilBr)
cFilEx := GETMV("MV_AVG0024",,"")
cFilEx := IF(ALLTRIM(cFilEx)=".","",cFilEx)
If !Empty(cFilBr) .And. !Empty(cFilEx) .And.;
      (EEC->(FieldPos("EEC_INTERM")) # 0) .And. (EEC->(FieldPos("EEC_COND2")) # 0) .And.;
      (EEC->(FieldPos("EEC_DIAS2")) # 0) .And. (EEC->(FieldPos("EEC_INCO2")) # 0) .And.;
      (EEC->(FieldPos("EEC_PERC")) # 0) 
   lIntermed := .T.
EndIf
*/
lIntermed := EECFlags("INTERMED")

// ** JPM - 20/10/05 - variáveis referentes à rotina de controle de quantidades entre filiais Brasil e Off-Shore
If EECFlags("INTERMED")  // If EECFlags("CONTROL_QTD")  // By JPP - 21/09/2006 - 09:00 - A rotina controle de quantidade passou a ser padrão para Off-Shore
   Private aConsolida := {}
   Ap104KeyX3(aConsolida) // acerta tamanho

   // Campos da work de agrupamento e da msselect
   Private aGrpCpos  := {"WP_FLAG",;
                         "EE9_PEDIDO","EE9_ORIGEM","EE9_COD_I" ,"EE9_VM_DES",;
                         "EE9_FORN"  ,"EE9_FOLOJA","EE9_FABR"  ,"EE9_FALOJA",;
                         "EE9_PART_N","EE9_PRECO" ,"EE9_UNIDAD","EE9_SLDINI",;
                         "EE9_PRCTOT","EE9_PRCINC","EE9_PSLQUN","EE9_PSLQTO",;
                         "EE9_EMBAL1","EE9_QTDEM1","EE9_QE"    ,"EE9_PSBRUN",;
                         "EE9_PSBRTO","WP_SLDATU"}
   Ap104KeyX3(aGrpCpos) // acerta tamanho
   
   // Informações referentes aos campos acima. "S" - Sempre igual, "N" - Não é sempre igual, "T" - Totaliza
   // Obs.: para cada posição do aGrpCpos, deve ter uma posição correspondente no aGrpInfo
   Private aGrpInfo  := {"S",;
                         "S","S","S","S",; // "S","S","S","N",; // By JPP - 06/11/2006 - 14:40 - Para o campo EE9_VM_DES as informações devem ser sempre iguais para todo o grupo. Se for "N" o campo não aparece na enchoice.
                         "S","S","S","S",;
                         "S","N","S","T",;
                         "T","T","S","T",;
                         "S","T","S","S",;
                         "T","T"}
      
   Private bConsolida, cGrpFilter, cConsolida := Ap104StrCpos(aConsolida)// variáveis para filtro
   Private b2Consolida, c2GrpFilter // filtro da filial oposta

   ASize(aGrpCpos,Len(aGrpCpos)+Len(aConsolida)) //redimensiona para colocar os campos do aConsolida.
   ASize(aGrpInfo,Len(aGrpCpos))
   For i := 1 To Len(aConsolida)
      If (nPos := AScan(aGrpCpos,aConsolida[i])) > 0
         aGrpInfo[nPos] := "S"
         ASize(aGrpCpos,Len(aGrpCpos)-1)
         ASize(aGrpInfo,Len(aGrpCpos))
      Else
         AIns(aGrpCpos,i+4)
         aGrpCpos[i+4] := aConsolida[i]
         AIns(aGrpInfo,i+4)
         aGrpInfo[i+4] := "S" // sempre igual
      EndIf
   Next
EndIf

Private cNomArqGrp, cNomArqOpos // arquivos das works WorkGrp(agrupamentos) e WorkOpos(Itens da filial oposta)
Private aGrpBrowse

If EECFLAGS("CAFE")
   Private cEmpOIC, cComplOic // By JPP - 03/01/2005 10:40
EndIF

Private cWorkArmazem // Manutenção de Armazéns
Private cArqCapOIC, cArqDetOIC, cArq2CapOIC, cArq2DetOIC//Nome dos arquivos das works usadas na manutenção de OIC´s

Private cFilAtu  := xFilial("EEC")
Private lFilBr   := cFilAtu == cFilBr
Private cFilOpos := If(lFilBr,cFilEx,cFilBr)
Private lFilEx   := !lFilBr 

// ** By JPP - 14/03/2007 - Desabilita/Habilita mensagem(opção) para eliminar saldo de pedidos embarcados parcialmente.
Private lMsgZeraSaldo := GetMv("MV_AVG0136",,.F.)

Private aRotina := MenuDef(If(cTipoProc == PC_RG, "EECAE100", ProcName(1)), .T.)
//RMD - 17/08/12 - Cria backup do aRotina por conta de problemas em builds específicos
Private __BkpAROT := aClone(aRotina)

Private lNfRemNovaVersao:= .F.                     

Private __KeepUsrFiles := .F.

// ** By JBJ - 29/10/2003 - Flag para habilitar botão de digitação dos dados do siscomex. (RE/SD/Ato concessório).

Private lGrade := AvFlags("GRADE")

lDigDataSis := GetMv("MV_AVG0054",,.f.)

If lIntDraw .and. lOkEE9_ATO
   cFilED3 := xFilial("ED3")
   cFilED0 := xFilial("ED0")
   cFilED1 := xFilial("ED1")
   cFilED2 := xFilial("ED2")
   ED2->(dbSetOrder(2))
   ED0->(dbSetOrder(2))
   ED1->(dbSetOrder(1))
   If lExistEDD
      cFilEDD := xFilial("EDD")
      cFilEDE := xFilial("EDE")
   EndIf
EndIf
lMV0039 := GETMV("MV_AVG0039",,.F.)

// CAMPO MEMO DOS ITENS
aMEMOITEM := {{"EE9_DESC","EE9_VM_DES"}}

If EECFlags("AMOSTRA")
   aAdd(aMEMOITEM,{"EE9_QUADES","EE9_DSCQUA"})
EndIf

If EECFlags("INTTRA")
   aAdd(aMemoItem, {"EE9_DINTCD", "EE9_DINT"})
EndIf

//AOM - 26/04/2011 - Operação Especial
Private lOperacaoEsp := AvFlags("OPERACAO_ESPECIAL")

//RMD - 11/04/14
Private lLeadTime := SB1->(FieldPos("B1_LEADTI")) > 0 .AND. EDC->(FieldPos("EDC_LEADTI")) > 0 .and.;
             SB1->(FieldPos("B1_PRODUC")) > 0 .AND. EDC->(FieldPos("EDC_PRODUC")) > 0 .and.;
             GetMv("MV_AVG0184",.F.,.F.)

// ** Cria arquivos temporários
MsAguarde({||AE102CriaWork()},STR0017)

If Type("EEC->EEC_TSISC") <> "U" // FJH 13/10/05 Adicionando campo EEC_TSISC
   aAdd(aEECCamposEditaveis,"EEC_TSISC")
   aAdd(aHdEnchoice,"EEC_TSISC")
Endif

//GFP - 07/01/2014
If GetMv("MV_EEC0037",,.F.)
   aAdd(aEECCamposEditaveis,"EEC_QTDEMB")
   aAdd(aHdEnchoice,"EEC_QTDEMB")
EndIf

If EEC->(FieldPos("EEC_DESSEG")) > 0 //LRS 11/09/2015
   aAdd(aEECCamposEditaveis,"EEC_DESSEG")
   aAdd(aHdEnchoice,"EEC_DESSEG")
EndIf

If EEC->(FieldPos("EEC_INFCOF")) # 0 //LGS-12/11/2015
   aAdd(aEECCamposEditaveis,"EEC_VMDCOF")
   aAdd(aHdEnchoice,"EEC_VMDCOF")
EndIf

/*
Rotina para incluir no aEECCamposEditaveis os campos de usuário.
Autor: Alexsander Martins dos Santos
Data e Hora: 13/08/2004 às 17:20
*/
/*
SX3->(dbSetOrder(1))
SX3->(dbSeek("EEC"))

While SX3->(!Eof() .and. X3_ARQUIVO == "EEC")
   If SX3->X3_PROPRI = "U"
      aAdd(aEECCamposEditaveis, SX3->X3_CAMPO)
   EndIf
   SX3->(dbSkip())
End
*/

If ExistBlock("EECAE100")
   ExecBlock("EECAE100",.F.,.F.,{ "ALTERA_FILTRO" })
Endif

Begin Sequence
// Verifica se o Modulo ativo eh o SIGAEEC ou SIGAEDC
   IF ! AmIin(29,50) 
      Help(" ",1,"AVG0000624") // MsgStop("Função não autorizada para este módulo !","Aviso")
      Break
   Endif

   IF ExistBlock("EECPEM42")
      If ! ExecBlock("EECPEM42",.F.,.F.,"EMBARQUE")
         Break
      Endif
   Endif
   If lConsign
      If cTipoProc == PC_BN
         cCadastro := STR0152//"Embarque de Back To Back Regular"
      ElseIf cTipoProc == PC_RC
         cCadastro := STR0153 //"Embarque de Remessa por Consignação"
      ElseIf cTipoProc == PC_BC
         cCadastro := STR0154//"Embarque de Remessa por Consignação com Back To Back"
      ElseIf cTipoProc == PC_VR
         cCadastro := STR0155//"Embarque de Venda por Consignação"
      ElseIf cTipoProc == PC_VB
         cCadastro := STR0156//"Embarque de Venda por Consignação com Back To Back"
      ElseIf cTipoProc == PC_CF
         cCadastro := STR0202 //STR0202	"Embarque de Exportação de Café"
      ElseIf cTipoProc == PC_CM
         cCadastro := STR0203 //STR0203	"Embarque de Exportação de Açúcar"
      EndIf
   EndIf
  /*
   EECFilterProc("EEC", If(Type("cTipoProc") == "C", cTipoProc, Nil))
   // ** By JBJ - 10/11/03  - 11:12.
   SetMbrowse(cAlias)
   // mBrowse( 6, 1,22,75,cAlias)
   EE7->(DbClearFilter())
  */

   //FSM - 02/08/2012
   If EECFlags("TIT_PARCELAS")
      bSetKey:=SetKey(VK_F11)
      SetKey(VK_F11,{|| AE100F11() })
   EndIf

   If ValType(nOpcBrowse) == "N" .AND. ValType(nRecEEC) == "N" .AND.;
      nOpcBrowse <= Len(aRotina) .AND. EEC->(dbGoTo(nRecEEC),!EoF())
      Private inclui:=.F.
      Private altera:=.F.
      Eval(&("{|| "+aRotina[nOpcBrowse][2]+"('EEC',EEC->(RecNo()),"+Str(nOpcBrowse)+")}"))
   Else
      // ** PLB 03/08/07 - Quando for TOP o filtro será utilizado como parâmetro do MBrowse, a tabela NÂO será filtrada com DBSetFilter()
      If lFilter
         cExpFilter := EECFilterProc("EEC", If(Type("cTipoProc") == "C", cTipoProc, Nil), , .T. )
         SetMbrowse(cAlias,cExpFilter)
         EEC->( DBClearFilter() )
      Else
         SetMbrowse(cAlias)   
      Endif
      // **
   EndIf
   
End Sequence

// Abre novamente o arquivo de SB1(Itens)-Importação caso tenha sido aberto o SB1(Produtos)-Exportacao       
If nModulo == 50                 // Verifica se esta no SIGAEDC
   If lAbriuExp
      FechaArqExp("SB1",.T.)
   Endif   
EndIf

// ** Apaga os arquivos temporários
E_RESET_AREA

If( ExistBlock("EECAE100") , ExecBlock("EECAE100",.F.,.F.,{"FINAL"}) , )	

If lIntDraw .and. lOkEE9_ATO
   ED2->(dbSetOrder(1))
   ED0->(dbSetOrder(1))
EndIf

//FSM - 02/08/2012
If EECFlags("TIT_PARCELAS")
   SetKey(VK_F11,bSetKey)
EndIf

//DFS - 21/07/12 - Para conter os parametros de configurações financeiros na rotina de cambio de exportacão 
If IsIntEnable("001")
	SetKey (VK_F12,{|a,b| AF201PergFin()})  //MCF - 18/09/2014
EndIf

dbSelectArea(cOldArea)
Return lRet
        
/*
Funcao     : MenuDef()
Parametros : cOrigem, lMBrowse
Retorno    : aRotina
Objetivos  : Menu Funcional
Autor      : Adriane Sayuri Kamiya
Data/Hora  : 05/02/07 - 15:16
*/

Static Function MenuDef(cOrigem, lMBrowse)
Local aRotAdic := {}        
Local aRotina  := { { STR0001, "AxPesqui" , 0 , 1},;  //"Pesquisar "
                    { STR0002, "AE100MAN" , 0 , 2},;  //"Visualizar"
                    { STR0003, "AE100MAN" , 0 , 3},;  //"Incluir   "
                    { STR0004, "AE100MAN" , 0 , 4},;  //"Alterar   "
                    { STR0005, "AE100MAN" , 0 , 4,3}} //"Cancelar  "  // DFS - Alteração do numero, para posicionar no registro cancelado
Default lMBrowse := .F.
Default cOrigem  := AvMnuFnc()                      	

Begin Sequence

   If lMBrowse .And. !EECFlags("ESTUFAGEM")
      aAdd(aRotina, {STR0151,"EECAE104",0,4}) //"Container/Lotes"
   EndIf

   // Verifica se esta no SIGAEDC
   If lMBrowse .And. nModulo == 50
      lAbriuExp := AbreArqExp("SB1",ALLTRIM(GETMV("MV_EMPEXP",,"")),ALLTRIM(GETMV("MV_FILEXP",,"  ")),cFilSB1Aux) // Abre arq. produtos de outra Empresa/Filial de acordo com os parametros.
      If lAbriuExp
         cFilSB1Aux   := If(Empty(ALLTRIM(GETNEWPAR("MV_FILEXP","  "))), Space(02), ALLTRIM(GETNEWPAR("MV_FILEXP","  ")))
         aRotina := { { STR0001, "AxPesqui" , 0 , 1},;  //"Pesquisar "
                      { STR0002, "AE100MAN" , 0 , 2}}   //"Visualizar"
      Endif
   EndIf

   If lMBrowse .And. lIntDraw                   
      aAdd(aRotina,{ STR0124, "AE100ESTAC", 0 , 6}) //"Estorno do Ato"
   EndIf
             
   If GetMv("MV_AVG0039",,.f.)
      aAdd(aRotina,{STR0118,"AE100Adian",0,4})  //"Adiantamentos"
                                                ////DFS - Alteração de 8 para 4, para que posicione no registro correto 
   EndIf

   If GetMv("MV_AVG0041",,.F.)
      aAdd(aRotina,{STR0119,"EECLO100",0,2})  //"Lotes"
   EndIf

   If lMBrowse .And. lIntermed .And. lCommodity
      //DFS - 20/09/2010 - Nopado para que o sistema faça de acordo com a novo tratamento de commodities feito pelo governo, onde não é obrigado a confecção de RV.
      //If (xFilial("EEC") == cFilEx) //AvKey(GetMv("MV_AVG0024"),"EEC_FILIAL"))
      // ** Disponibiliza a opção de fixação de preço no embarque somente na filial de off-shore.
      aAdd(aRotina,{STR0128,"AE105FixPrice",0,7}) //"Fixação Preço"
      //EndIf
   EndIf
 
   If lMBrowse .And. EECFlags("CAFE")
      //RMD - 07/05/08 - Deve ser informado "1" na quarta posição, indicando pesquisa, caso contrário a mBrowse reposiciona a tabela no final da execução.
      //aAdd(aRotina,{STR0159,"AE108BuscaOic",0,7}) //"Pesquisa por OIC"
      //aAdd(aRotina,{STR0159,"AE108BuscaOic",0,1}) //"Pesquisa por OIC"
      aAdd(aRotina,{STR0204,"AE108BuscaOic",0,1}) //"Pesquisa por OIC" //DFS - Alteração para que o atalho funcione corretamente (ALT + E) //STR0204	"Pesquisa por OIC"
   EndIf

   If lMBrowse .And. lMultiOffShore .And. (xFilial("EEC") == cFilEx)
      aAdd(aRotina,{STR0205,"AE108MultiOff",0,4}) //STR0205	"Repl. Embarque"
   EndIf

   If lMBrowse .And. EECFlags("ESTUFAGEM")
      aAdd(aRotina,{STR0206,"AE110ESTUF",0,4})//STR0206	"Estufagem"
      aAdd(aRotina,{STR0248,"AE110BuscaCont",0,1}) //RMD - 17/10/14 - Busca por container "Busca Containers"
   EndIf
   
   If lMBrowse .And. EECFlags("INTTRA")
      aAdd(aRotina,{STR0207,"AVFRM101",0,4}) //STR0207	"IMonitor"
      aAdd(aRotina,{STR0208,"AE110HISTPROC",0,4}) //STR0208	"Histórico"
      aAdd(aRotina,{STR0209,"EICY0100",0,4}) //STR0209	"Hist. de Documentos"
   EndIf

   aADD(aRotina,{ STR0210, "MsDocument", 0, 4 } ) //STR0210	"Conhecimento"

   //Integração Itaú por carta remessa eletronica, FRS - 04/12/09
   /* WFS 26/07/2010 - implementada a chamada de menu.
   If lMBrowse .And. AvFlags("INTITAU")
      aAdd(aRotina, {"Carta Remessa", "EI200INTITAU()", 0, 7})
   EndIf*/

   // P.E. utilizado para adicionar itens no Menu da mBrowse
   Do Case

      Case Upper(cOrigem) $ "EECAE100" //Processo de Exportação
           If ExistBlock("EAE100MNU")
	          aRotAdic := ExecBlock("EAE100MNU",.f.,.f.)
           EndIf

      Case Upper(cOrigem) $ "AE100B2BREG" //Processo de Exportação com Back to Back
           If ExistBlock("EB2BEMNU")
	          aRotAdic := ExecBlock("EB2BEMNU",.f.,.f.)
           EndIf

      Case Upper(cOrigem) $ "AE100REMCONSIG" //Embarques de Consignação do Tipo Remessa
           If ExistBlock("EB2BRCEMNU")
	          aRotAdic := ExecBlock("EB2BRCEMNU",.f.,.f.)
           EndIf

      Case Upper(cOrigem) $ "AE100B2BCONSIG" //Embarques de Remessa de Consignação com Back to Back
           If ExistBlock("EB2BCEMNU")
	          aRotAdic := ExecBlock("EB2BCEMNU",.f.,.f.)
           EndIf
           
      Case Upper(cOrigem) $ "AE100VENDREG" //Embarques de Consignação do Tipo Venda Regular
           If ExistBlock("EAE100VMNU")
	          aRotAdic := ExecBlock("EAE100VMNU",.f.,.f.)
           EndIf
           
      Case Upper(cOrigem) $ "AE100VENDB2B" //Embarques de Consignação do Tipo Venda com Back To Back
           If ExistBlock("EAE100VCMNU")
	          aRotAdic := ExecBlock("EAE100VCMNU",.f.,.f.)
           EndIf
   End Case

	If ValType(aRotAdic) == "A"
		AEval(aRotAdic,{|x| AAdd(aRotina,x)})
	EndIf

End Sequence

Return aRotina 

/*
Funcao      : AE100B2BReg()
Parametros  : Nenhum.
Retorno     : .T.
Objetivos   : Chama a manutenção de embarques de back to back regular.
Autor       : Rodrigo Mendes Diaz
Data/Hora   : 28/04/06
*/
*---------------------*
Function AE100B2BReg()
*---------------------*
Private cTipoProc := PC_BN
Return EECAE100()
                                     
/*
Funcao      : AE100RemConsig()
Parametros  : Nenhum.
Retorno     : .T.
Objetivos   : Chama a manutenção de embarque para Embarques de Consignação do Tipo Remessa
Autor       : Rodrigo Mendes Diaz
Data/Hora   : 28/04/06
*/
*------------------------*
Function AE100RemConsig()
*------------------------*
Private cTipoProc := PC_RC
Return EECAE100()

/*
Funcao      : AP100B2BConsig()
Parametros  : Nenhum.
Retorno     : .T.
Objetivos   : Chama a manutenção de embarques de Remessa de Consignação com Back to Back.
Autor       : Rodrigo Mendes Diaz
Data/Hora   : 28/04/06
*/
*------------------------*
Function AE100B2BConsig()
*------------------------*
Private cTipoProc := PC_BC
Return EECAE100()

/*
Funcao      : AP100VendReg()
Parametros  : Nenhum.
Retorno     : .T.
Objetivos   : Chama a manutenção de embarque para embarques de Consignação do Tipo Venda Regular
Autor       : Rodrigo Mendes Diaz
Data/Hora   : 28/04/06
*/
*----------------------*
Function AE100VendReg()
*----------------------*
Private cTipoProc := PC_VR
Return EECAE100()

/*
Funcao      : AP100VendB2B()
Parametros  : Nenhum.
Retorno     : .T.
Objetivos   : Chama a manutenção de embarque para embarques de Consignação do Tipo Venda com Back To Back
Autor       : Rodrigo Mendes Diaz
Data/Hora   : 28/04/06
*/
*----------------------*
Function AE100VendB2B()
*----------------------*
Private cTipoProc := PC_VB
Return EECAE100()
                                     
/*
Funcao      : AE100CAFE()
Parametros  : Nenhum.
Retorno     : .T.
Objetivos   : Chama a manutenção de embarque para embarques de Exportação de Café
Autor       : Rodrigo Mendes Diaz
Data/Hora   : 26/05/08
*/
*----------------------*
Function AE100Cafe()
*----------------------*
Private cTipoProc := PC_CF
Return EECAE100()

/*
Funcao      : AE100COMM()
Parametros  : Nenhum.
Retorno     : .T.
Objetivos   : Chama a manutenção de embarque para embarques de Exportação de commodities
Autor       : Igor de Araújo Chiba  
Data/Hora   :  12/06/2008
*/
*----------------------*
Function AE100COMM()
*----------------------*
Private cTipoProc := PC_CM
Return EECAE100()
                                     
/*
Funcao      : AE100MAN(cAlias,nReg,nOpc )
Parametros  : cAlias:= alias arq.
              nReg:=num.registro
              nOpc:=opcao escolhida
Retorno     : .T.
Objetivos   : Executar enchoice
Autor       : Heder M Oliveira
Data/Hora   : 26/01/98 15:20
Revisao     : Jeferson Barros Jr - 24/07/01 13:46 - Melhoria no desempenho da manutenção de processos.  
Obs.        :
*/
*----------------------------------
Function AE100MAN(cAlias,nReg,nOpc)
*----------------------------------

Local lRet:=.T.,cOldArea:=select(), i
Local lGravaOk, lOK:=.T.
Local aAltera
Local aPos
Local oDlg
Local aOrd:=SaveOrd("EEC")
Local aDespInt := X3DIReturn()
Local bCancel := {|| IF(nOpc == VISUALIZAR .Or. nOpc == EXCLUIR .Or. MsgYesNo(STR0164,STR0063),(nOpcA:=0,oDlg:End()),) } //"Confirma cancelar entrada de dados ?"LRL 07/03/05 //STR0063  "Aviso"
Local lInverte := .f.
Local nOrdemSX3 := SX3->(IndexOrd()), nInc:=0
Local lGRV := .T.  //LRL 08/12/2003 - Premite a gravação
Local cFolder, nRecAux := 0
Local aEnchoiceAux := aClone(aItemEnchoice), j:=0, aDelItem:={}, aDelCapa:={}
Local aHdEnchAux   := aClone(aHdEnchoice)
Local aAuxOrd
Local lRetPto      := .T.
Local aGrp
Local aBackupEdit
Local cChave := "" //CRF
Local dDtFim
Local cStEmb := ""
Local cDescStEmb := ""
Local lEaiBuffer := .F.
Local lDtEmbAux := .F. //TRP - 09/03/2015 - Variável auxiliar
//RRC - Integração SIGAEEC x SIGAESS (Despesas Internacionais)
Local lEECESS := GetMv("MV_ESS0014",,.T.) .And. AvFlags("CONTROLE_SERVICOS_AQUISICAO") .And. EXL->(FieldPos("EXL_NBSFR")) > 0 .And. EXL->(FieldPos("EXL_NBSSE")) > 0 .And. EXL->(FieldPos("EXL_NBSFA")) > 0
Private cEvDtEmba := ""
Private dDtEmbarque
Private oMacroCapa //CRF
Private oMacroDet //CRF
Private lEECMarks:= .T. //TRP - 05/12/2011 - Variável utilizada em rdmake para desabilitar a Pergunta referente a sobreposição da Marcação. 
Private lMensaAg := .F., lTemAgente := .F.
Private lOkFinal:= .F. //MCF - 21/12/2015

Private aInterm
Private nOpcA:=0

Private aEncOffShore

If Type("aDadosOffShore") = "A"
   lReplicacao := .t.
Else
   lReplicacao := .f.
EndIf

//define se é um processo replicado
Private lProcReplicado

If lReplicacao .Or. (nOpc <> INCLUIR .And. lMultiOffShore .And. !Empty(EEC->EEC_NIOFFS))
   lProcReplicado := .t.
Else
   lProcReplicado := .f.
EndIf

Private lDtEmba := If(nOpc == ALTERAR .And. !lReplicacao,!Empty(EEC->EEC_DTEMBA),.f.)

If Type("lNotShowScreen") <> "L" // Para não mostrar a tela principal
   Private lNotShowScreen := .F.
EndIf

Private aButtons := {}
Private aTela[0][0],aGets[0],nUsado:=0   
Private cMarca := GetMark(), oMsSelect
     
Private aCampos:={},aHeader:={},lSITUACAO:=.T.
Private lDescIt := GetMv("MV_AVG0119",, .F.) // FJH 03/02/06
   
Private aAgDeletados:={}, aInDeletados:={}, aDeDeletados:={}, aNoDeletados:={}

// ** By EDS - 11/12/2002 - Variaveis para verificação de campos para estorno da contabilização
Private aEstornaECF:={}, aIncluiECF:={}, cFilECF, cFilECG 
SX3->(DBSETORDER(2))
Private lOkEstor:= SX3->(dbSeek("ECF_PREEMB")) .And. SX3->(dbSeek("ECF_FASE")) .And. SX3->(dbSeek("ECF_PREEMB")) .And. ;
			       SX3->(dbSeek("EEQ_FASE")) .And. SX3->(dbSeek("EEQ_EVENT")) .And. SX3->(dbSeek("EEQ_NR_CON")) .And. ;
			       SX3->(dbSeek("EET_DTDEMB"))
Private lContEst  := GETMV("MV_CONTEST",,.T.)   // Gera Estorno para contabilização
Private lIntCont  := GETMV("MV_EEC_ECO",,.F.)   // Define Integração entre SIGAEEC - SIGAECO
Private lAchou := .F. //LRL08/12/2003
Private lLockInv := .F.  // PLB 20/09/06 - Utilizada na Função AE108ManutInv()

Private lItEstufado := .F.
Private aAtuEstufagem := {}

If lOkEstor
   cFilECF := xFilial("ECF")
   cFilECG := xFilial("ECG")
Endif

SX3->(DBSETORDER(nOrdemSX3))

Private lMUserEDC := FindFunction("EDCMultiUser")
If lIntDraw
   If lMUserEDC
      Private oMUserEDC := EDCMultiUser():Novo()  // PLB 05/12/06 - Inicializa objeto para controle multi-usuário do Drawback
   EndIf
   If lExistEDD .and. Select("WorkAnt")<>0  
      //DFS - 25/10/12 - Troca de DbZap para AvZap devido ao error.log 'Zap function is not supported in DBF'   
      AvZap("WorkAnt")
   EndIf
EndIf

// **By JBJ - 09/08/2001 - Para uso na função VIAODF3()
Private nSelecao := nOpc, aApropria := {}
// **
Private oSayPesBru,oSayPesLiq,oSayVlrSCob

// AMS - 02/08/2004. Indica se a função AE104NFCompara() foi executada.
Private lNFCompara := .F.

//Guarda as invoices e os campos do Back To Back
Private aColsBtB   :={}
Private aHeaderBtB :={}

//Necessario para que o filtro possa ser atualizado
Private cFilter

//Usada nas validações da vinculação dos itens
Private aItemVinc := {}
Private aDetail := {}

Private nItFab, onItFab
If lBACKTO
   cFilEXK := xFilial("EXK")
   AP106Cols(OC_EM)
Endif
// **
// ** JPM - 20/10/05 - Define se o controle de quantidades entre Br e Off-Shore está ativo.
Private lConsolida := EECFlags("INTERMED")  // EECFlags("CONTROL_QTD")  // By JPP - 21/09/2006 - 09:00 - A rotina controle de quantidade passou a ser padrão para Off-Shore
Private lConsolOffShore := .f. // define se tem offshore
//JPM - 23/12/04 - Array de pedidos a desvincular de carta de crédito na gravação
Private aDesvinculados := {} // Controle de Saldo de L/C.
Private aItensDesv     := {}
Private lContNfCompara := GetMv("MV_AVG0130",,.T.) // By JPP - 13/12/2006 - 16:00 - Habilitar a rotina de comparação de notas fiscais na integração com o Contábil
Private oEncCapa //ASK
Private oEncEXL //ASK
Private nTotVlrSCob // GFP - 31/10/2012
//AOM - Operações Especiais - 04/05/2011
If AvFlags("OPERACAO_ESPECIAL")
   Private oOperacao := EASYOPESP():New() //AOM - 28/04/2011 - Inicializando a classe para tratamento de operações especiais 
EndIf

Private lExibeTela := .T.

// *** Guarda os filtros definidos pelo usuário
Private cUserFiltroEE9 := ""
// ***


Private lEmbEstAdi := .F.
Private nOpcPE := nOpc   // GFP - 15/01/2013
//DFS - 03/06/13 - Inclusão de variáveis para manipulação via ponto de entrada.
Private dDtEmb 
Private dDtMemEmb
Private aControleAlt := {}  // GFP - 19/08/2014 
Private aOpcPedFat   := {}  // NCF - 11/03/2015
Private lDevTotItEmb := AVFLAGS("EEC_LOGIX") .And. EES->(FieldPos("EES_QTDDEV")) > 0 ;
                                             .And. EES->(FieldPos("EES_VALDEV")) > 0 ;
                                             .And. EES->(FieldPos("EES_QTDORI")) > 0 // NCF - 25/05/2015
//JAP - 26/06/06 - O lAltera deve ser iniciado como .T. permitindo a edição dos campos no incluir após uma alteração.
If !lAltera
   lAltera := .T.
EndIf

//*** 16/07/13 - Verifica se o fluxo alternativo foi utilizado (legado)
If nOpc <> INCLUIR .And. !lIntEmb .And. EEC->(FieldPos("EEC_PEDFAT")) > 0 .And. !Empty(EEC->EEC_PEDFAT)
	lIntEmb := .T.
EndIf
//***

Begin Sequence
   
   nTotVlrSCob := 0 // GFP - 31/10/2012

   //Limpa os registros de insumos já deletados
   aDelEdg := {}

   /* Para a filial de off-shore, os campos referentes ao siscomex, não são exibidos
      na tela de itens. */
   If lIntermed .And. SM0->M0_CODFIL == cFilEx
      aDelCapa := {"EEC_INTERM","EEC_COND2","EEC_DIAS2","EEC_INCO2","EEC_PERC","EEC_VLRIE"}
      For j:=1 To Len(aDelCapa)
          nPos := aScan(aHdEnchoice,aDelCapa[j])
          If nPos > 0
             aHdEnchoice := aDel(aHdEnchoice,nPos)
             aHdEnchoice := aSize(aHdEnchoice,Len(aHdEnchoice)-1)
          EndIf
      Next
                                              	
      aDelItem:={"EE9_RE","EE9_DTRE","EE9_ATOCON","EE9_RV","EE9_FINALI","EE9_NRSD","EE9_RC","EE9_DTAVRB","EE9_MAXCOM"}
      For j:=1 To Len(aDelItem)
          nPos := aScan(aItemEnchoice,aDelItem[j])
          If nPos > 0
             aItemEnchoice := aDel(aItemEnchoice,nPos)
             aItemEnchoice := aSize(aItemEnchoice,Len(aItemEnchoice)-1)
          EndIf
      Next
   EndIf
   
   If EEC->(FieldPos("EEC_VLRIE")) # 0 .AND. WorkIP->(FieldPos("EE9_VLRIE")) > 0 // GFP - 17/12/2015 - LRS - 21/01/2016
      aAdd(aHdEnchoice,"EEC_VVLIE")
   EndIf
   
   If EEC->(FieldPos("EEC_INFGER")) # 0  // GFP - 28/05/2014
      aAdd(aHdEnchoice,"EEC_VMINGE")
   EndIf
   
   // ** Limpa os arquivos temporários.
   E_ZAP_AREA

   IF lDevTotItEmb .And. nOpc == ALTERAR                           //NCF - 25/05/2015 - Devolução de Embarque Faturado.
      If EEC->EEC_STATUS == ST_CD
         MsgInfo("Processo devolvido não pode sofrer alterações!",STR0035)
         Break   
      EndIf
   Endif

   // ** AAF 13/09/04 - Adiciona botão da rotina de Back to Back
   If lBACKTO
      AP106EnchBar(OC_EM)
   Endif
   // **

   IF nOpc # INCLUIR .And. nOpc # ALTERAR
      aAdd(aButtons,{"NOTE",{|| IF(Empty(M->EEC_PREEMB),Help(" ",1,"AVG0000020"),EECAA101(M->EEC_IDIOMA,,OC_EM,M->EEC_PAISET,,M->EEC_PREEMB)) },STR0007/*,STR0187*/}) //"Documentos/Fax"### "Docto/Fax"
   Endif

   // ** by jbj - 21/09/04 - 11:12 (Botão para manutenção de histórico para pre-calculo.
   If (EECFlags("HIST_PRECALC") .And. nOpc == VISUALIZAR)
      aAdd(aButtons,{"PESQUISA" /*"BMPCONS"*/,{|| aE104ViewHistPreCalc()},STR0140/*,STR0171*/}) //"Histórico Pré-Calculo"### "His.Pré-C"
   EndIf

   // ** by jbj - 16/09/04 - 11:42 (Botão para manutenção dos dados adicionais de embarque).
   SX3->(DbSetOrder(2)) 
   SXA->(DbSetOrder(1))
   If !EECFlags("COMPLE_EMB") .And. !EECFlags("COMPLE_EMB_CAPA")
      aAdd(aButtons,{"BMPTABLE",{|| Ae106Man(cAlias,nReg,nOpc)},STR0141/*,STR0172*/}) //"Dados Complementares"### "D.Compl"
   EndIf
   
   SX3->(DbSetOrder(1))

   // ** By JBJ - 08/08/2002 - 16:65
   If Select("EXB") > 0 .And. Select("WorkDoc") > 0
      aAdd(aButtons,{"S4SB014N",{|| IF(Empty(M->EEC_PREEMB),Help(" ",1,"AVG0000020"),If(Empty(M->EEC_IMPORT),;
           MsgStop(STR0142,STR0035),AP100Agenda(OC_EM)))},STR0143/*,STR0173*/})//"Informe o código do importador."###"Atenção"###"Agenda de Atividades/Documentos"### "Ag.At/Do"
   EndIf

   // *** EnchoiceBar ...
   IF !GetMv("MV_AVG0005") // Deixar de gravar embalagens ? 
      If !EECFlags("ESTUFAGEM")
         aAdd(aButtons,{"CONTAINR" /*"DBG14"*/,{|| IF(Empty(M->EEC_PREEMB),Help(" ",1,"AVG0000020"),AE100Volume()) }, STR0006}) //"Volumes"
      EndIf
   Endif

   If EECFlags("FRESEGCOM")
      aAdd(aButtons,{"POSCLI",  {|| If(Empty(M->EEC_PREEMB), Help(" ",1,"AVG0000020"), AP100AGEN(OC_EM, nOpc)) }, STR0133/*,STR0174*/}) //"Agentes de Comissão"### "Ag.Comis"
      aAdd(aButtons,{"PRECO",   {|| If(Empty(M->EEC_PREEMB), Help(" ",1,"AVG0000020"), AP100DespNac(OC_EM, nOpc)) }, STR0134/*,STR0175*/}) //"Despesas Nacionais"### "Desp.Nac"
      aAdd(aButtons,{"SIMULACAO", {|| If(Empty(M->EEC_PREEMB), Help(" ",1,"AVG0000020"), AE100DespInt(nOpc)) }, STR0135/*,STR0176*/}) //"Despesas Internacionais"### "Desp.Int"
   Else
      aAdd(aButtons,{"POSCLI",  {|| If(Empty(M->EEC_PREEMB), Help(" ",1,"AVG0000020"), AP100AGEN(OC_EM,nOpc)) }, STR0008}) //"Empresas"
      aAdd(aButtons,{"PRECO" ,  {|| If(Empty(M->EEC_PREEMB), Help(" ",1,"AVG0000020"), (M->cPESQDESP:=M->EEC_PREEMB, AP100DESP(OC_EM,nOpc)))}, STR0010}) //"Despesas"
   EndIf   

   aAdd(aButtons,{"TABPRICE" /*"SALARIOS"*/,{|| If(Empty(M->EEC_PREEMB), Help(" ",1,"AVG0000020"), AP100INST(OC_EM,nOpc)) },STR0009/*,STR0177*/}) //"Institui‡äes Banc rias"### "Inst.Ban"
   aAdd(aButtons,{"VENDEDOR",{|| If(Empty(M->EEC_PREEMB), Help(" ",1,"AVG0000020"), AP100Notify(OC_EM,nOpc))},STR0011}) //"Notify's"
   aAdd(aButtons,{"BUDGET" , {|| If(Empty(M->EEC_PREEMB), Help(" ",1,"AVG0000020"), AE100FATURA(cALIAS,nREG,nOPC))},STR0013/*,STR0178*/}) //"Faturamento"### "Faturam."

   // ** By JBJ - 18/09/03 - Manutenção de Fechamento de Praça.
   aAdd(aButtons,{"S4WB014A",{ || Ae105FechaPrc()}, STR0179/*, STR0180*/}) // "Fecham. de Praça"###"Fech.Pra"

   // ** By JBJ - 29/10/03 - Opção para digitação manual dos dados Siscomex. (RE/SD/Ato Concessório).
   If (lDigDataSis .And. nOpc # VISUALIZAR .And. nOpc # EXCLUIR)
      //aAdd(aButtons,{"BMPTRG",{ || Ae105DigDataSis()}, STR0130/*,STR0181*/}) //"RE/SD/Ato Concessório"### "RE/SD/Ato" 
      
      aAdd(aButtons,{"BMPTRG",{ || Ae105DigDataSis(), If( EEC->(FieldPos("EEC_INFGER")) # 0, M->EEC_VMINGE := GeraInfGerais(), ) }, STR0130/*,STR0181*/}) //"RE/SD/Ato Concessório"### "RE/SD/Ato" //NCF - 11/11/2014
   EndIf

   If EECFlags("INVOICE")  // ** By OMJ - 17/06/05 - Manutenção de Invoice.
      aAdd(aButtons,{"EDITWEB"/*"INVOICE1"*/,{ || Ae108ManutInv(nOpc) }, STR0182})// "Invoices"//RMD - 18/05/07 - Atualização da imagem utilizada no botão
   EndIf
   
   If EECFlags("CAFE") // RMD - 15/11/05 - Manutenção de OIC´s
      aAdd(aButtons,{"AVGLBPAR1"/*"AVGOIC1"*/	,{ || AE108ManOIC(nOpc) }, STR0160/*,STR0183*/}) //"Manutenção de OIC´s"### "Man.OICs"//RMD - 18/05/07 - Atualização da imagem utilizada no botão
      aAdd(aButtons,{"AVGBOX1",{|| Ae109Armazens() }, STR0165/*, STR0166*/})//"Controle de Armazéns"###"Armazéns"
   EndIf
   If lConsign .And. (cTipoProc == PC_VR .Or. cTipoProc == PC_VB)
      aAdd(aButtons, {"ARMAZEM",{|| Ae108SelItArm(nOpc) },STR0158/*,STR0184*/})//"Selecionar Produtos"### "Sel.Prod"
   EndIf
   
   //TRP - 09/03/2015
   lDtEmbAux:= lDtEmba
   
    If ExistBlock("EECAE100")
       ExecBlock("EECAE100",.F.,.F.,{"BUTTON_REMESSA"})
    Endif
   
   //DFS - 04/10/12 - Quando o parametro referente a nota fiscal de remessa estiver habilitado e data de embarque preenchida, sistema deve permitir a inclusão de NF's de Entrada também.
   If Type("lNFRemessa") == "L" .And. lNfRemessa .AND. lDtEmba
      aAdd(aButtons,{"PEDIDO",{|| AE110VincNfEnt()},STR0220/*, STR0221*/}) // STR0220	"Vincular NFs de Entrada" //STR0221	"NFs Entr."
   EndIf

   //TRP - 09/03/2015
   lDtEmba:= lDtEmbAux
   
   /*
   Substituido condição, para implementar o botão de alteração de item quando o embarque estiver efetivado.
   Autor : Alexsander Martins dos Santos
   Data e Hora : 04/06/04 às 12:10

   IF (nOpc != VISUALIZAR .And. nOpc != EXCLUIR .AND. lALTERA)
      //aAdd(aButtons,{"NOVACELULA",{|| If(EMPTY(M->EEC_PREEMB).OR.EMPTY(M->EEC_IMPORT),MSGINFO("Deve ser informado N. do Processo e Importador.","Aviso"),AE100DETMAN(WorkIP->EE9_PEDIDO))},"Processos"})
      aAdd(aButtons,{"NOVACELULA",{|| If(EMPTY(M->EEC_PREEMB).OR.EMPTY(M->EEC_IMPORT),HELP(" ",1,"AVG0000627"),AE100DETMAN(WorkIP->EE9_PEDIDO))},STR0014}) //"Processos"
   Else
      aAdd(aButtons,{"ANALITICO",{|| AE100VIEWIT() },STR0002}) //"Visualizar"
   Endif
   */
   
   Do Case
      Case nOpc = INCLUIR
           aAdd(aButtons, {"SDURECALL" /*"NOVACELULA"*/, {|| If(EMPTY(M->EEC_PREEMB) .OR. EMPTY(M->EEC_IMPORT), HELP(" ",1,"AVG0000627"), AE100DETMAN(WorkIP->EE9_PEDIDO))}, STR0014}) //"Processos"

      Case nOpc = ALTERAR

           If lProcReplicado .Or. (lIntermed .And. SM0->M0_CODFIL == cFilEx)
              If !lProcReplicado
                 aAuxOrd := SaveOrd({"EEC"})
                 EEC->(DbSetOrder(1))
                 If EEC->(DbSeek(cFilBr+EEC->EEC_PREEMB))
                    aAdd(aButtons, {"EDIT" /*"ALT_CAD"*/, {|| AE100DetIP()}, STR0004}) //"Alterar"
                 EndIf
                 RestOrd(aAuxOrd,.t.)
              Else
                 aAdd(aButtons, {"EDIT" /*"ALT_CAD"*/, {|| AE100DetIP()}, STR0004}) //"Alterar"
              EndIf

           ElseIf lIntermed .And. SM0->M0_CODFIL == cFilBr .And. EEC->EEC_INTERM $ cSim

              lLockInv := !Ax101IsEmbExt(EEC->EEC_PREEMB)  // PLB 20/09/06 - Utilizada na Funcao AE108ManutInv
              //If !Ax101IsEmbExt(EEC->EEC_PREEMB)
              If lLockInv
                 aAdd(aButtons, {"EDIT" /*"ALT_CAD"*/, {|| AE100DetIP()}, STR0004}) //"Alterar"
              Else
                 aAdd(aButtons, {"SDURECALL" /*"BMPINCLUIR"*/ /*"NOVACELULA"*/, {|| If (EMPTY(M->EEC_PREEMB) .OR. EMPTY(M->EEC_IMPORT), HELP(" ",1,"AVG0000627"), AE100DETMAN(WorkIP->EE9_PEDIDO))}, STR0014}) //"Processos"
              EndIf
              //RMD - 03/05/08 - Compara notas na filial Brasil
              If Empty(EEC->EEC_DTEMBA)
                 If (lIntegra .and. lSelNotFat) .or. (lIntCont .And. lContNfCompara) .Or. AvFlags("NFS_DESVINC") // By JPP - 13/12/2006 - 16:00
                    aAdd(aButtons, {"BMPVISUAL" /*"VERNOTA"*/, {|| AE104NFCompara(, If(lIntegra,"SD2","EES") )}, STR0136/*,STR0185*/}) //"Comparação dos Itens da NF contra os Itens do Embarque."### "Comp.NF."
                 EndIf
              EndIf

           ElseIf Empty(EEC->EEC_DTEMBA) 
              aAdd(aButtons, {"SDURECALL" /*"BMPINCLUIR"*/ /*"NOVACELULA"*/, {|| If(EMPTY(M->EEC_PREEMB) .OR. EMPTY(M->EEC_IMPORT), HELP(" ",1,"AVG0000627"), AE100DETMAN(WorkIP->EE9_PEDIDO))}, STR0014}) //"Processos"

              If (lIntegra .and. lSelNotFat) .or. (lIntCont .And. lContNfCompara) .Or. AvFlags("NFS_DESVINC")
                 aAdd(aButtons, {"BMPVISUAL" /*"VERNOTA"*/, {|| AE104NFCompara(, If(lIntegra,"SD2","EES") )}, STR0136/*,STR0185*/}) //"Comparação dos Itens da NF contra os Itens do Embarque."### "Comp.NF."
              EndIf
           Else
              aAdd(aButtons, {"EDIT" /*"ALT_CAD"*/, {|| AE100DetIP()}, STR0004}) //"Alterar"
           EndIf
      Otherwise
         aAdd(aButtons, {"BMPVISUAL" /*"ANALITICO"*/, {|| If(lConsolida,AE100DetIp(,,,,.t.),AE100VIEWIT())}, STR0002/*,STR0186*/}) //"Visualizar"### "Visualiz"
   EndCase

   IF nOpc == INCLUIR
      bVal_OK:={||lOkFinal := .T.,If(AE100LinOk(),(nOpcA:=1,If(!lNotShowScreen,oDlg:End(),)),nOpca:=0)} //MCF - 21/12/2015
      /*
      For nInc := 1 TO (cAlias)->(FCount())
         M->&((cAlias)->(FIELDNAME(nInc))) := CRIAVAR((cAlias)->(FIELDNAME(nInc)))
      Next nInc
      */
      RegToMemory("EEC",.T.)
      M->EEC_STATUS := ST_DC //aguardando confeccao documentos
      DSCSITEE7(.F.,OC_EM)
      cIDCAPA       := M->EEC_IDIOMA
      M->EEC_MARCAC := ""
      M->EEC_GENERI := ""
      M->EEC_OBSPED := ""
      M->EEC_OBS    := ""
      If EEC->(FieldPos("EEC_INFGER")) # 0  // GFP - 28/05/2014
         M->EEC_VMINGE := ""
      EndIf
      If EEC->(FieldPos("EEC_INFCOF")) # 0 //LGS-30/10/2015
         M->EEC_VMDCOF := ""
      EndIf
      // ** RMD - 28/04/06 - Tratamento para novos tipos de Pedido
      If lConsign
         M->EEC_TIPO := cTipoProc
      EndIf
      // **

      If EECFlags("COMPLE_EMB")
         /*
         For nInc := 1 TO EXL->(FCount())
            M->&(EXL->(FieldName(nInc))) := CriaVar(EXL->(FieldName(nInc)))
         Next*/
         RegToMemory("EXL",.T.) // Para criar os virtuais
       
         If EECFlags("INTTRA")
            M->EXL_BKCOM  := ""
            M->EXL_BKTPCO := ""
            M->EXL_SICOM  := ""
            M->EXL_BLCLM1 := ""
            M->EXL_BLCLM2 := ""
            M->EXL_BLCLM3 := ""
            M->EXL_SIRINS := ""
         EndIf

      EndIf
   Else
      IF nOPC = EXCLUIR .AND. ! EMPTY(EEC->EEC_DTEMBA)
         HELP(" ",1,"AVG0000075",,STR0015+TRANSF(DTOC(EEC->EEC_DTEMBA),"@d"),1,16) //"Embarcado em "
         BREAK
      ELSEIF nOPC = EXCLUIR .AND. ! AE100EEQ()
             // ** By JBJ - 03/02/03 - 14:36.
             MsgInfo(STR0120,STR0035) //"Embarque possui adiantamento(s) ou parcela(s) de câmbio e não pode ser Excluido/Cancelado."###"Atenção"
             //MSGINFO("Embarque possui adiantamento de câmbio e não pode ser Excluido/Cancelado.","Atenção")
             BREAK
      ElseIf nOpc = EXCLUIR .And. Ae102Nfc() // By JPP - 08/07/2005 15:35
             Break  // Não é Permitido excluir Embarque que possua nota fiscal Complementar.
      ElseIf nOpc == EXCLUIR .And. EECFlags("AMOSTRA") .And. !Am100VldEmb("EXCLUSAO", EEC->EEC_PREEMB)
         Break
      ENDIF

      For nInc := 1 TO (cAlias)->(FCount())
          M->&((cAlias)->(FIELDNAME(nInc))) := (cAlias)->(FieldGet(nInc))
      Next nInc

      cIDCAPA       := M->EEC_IDIOMA
      M->EEC_MARCAC := MSMM(EEC->EEC_CODMAR,AVSX3("EEC_MARCAC",AV_TAMANHO),,,LERMEMO)
      M->EEC_GENERI := MSMM(EEC->EEC_DSCGEN,AVSX3("EEC_GENERI",AV_TAMANHO),,,LERMEMO)
      M->EEC_OBSPED := MSMM(EEC->EEC_CODOBP,AVSX3("EEC_OBSPED",AV_TAMANHO),,,LERMEMO)
      M->EEC_OBS    := MSMM(EEC->EEC_CODMEM,AVSX3("EEC_OBS",AV_TAMANHO),,,LERMEMO)
      If EEC->(FieldPos("EEC_INFGER")) # 0  // GFP - 28/05/2014
         M->EEC_VMINGE := If(!Empty(MSMM(EEC->EEC_INFGER,AVSX3("EEC_VMINGE",AV_TAMANHO),,,LERMEMO)),MSMM(EEC->EEC_INFGER,AVSX3("EEC_VMINGE",AV_TAMANHO),,,LERMEMO),GeraInfGerais())
      EndIf
      If EEC->(FieldPos("EEC_INFCOF")) # 0 //LGS-30/10/2015
         M->EEC_VMDCOF := MSMM(EEC->EEC_INFCOF,AVSX3("EEC_VMDCOF",AV_TAMANHO),,,LERMEMO)
      EndIf
      //DFS - 19/07/12 - Carrega os campos virtuais para que não apresente error.log ao visualizar o embarque na rotina de Geração de R.E
      M->EEC_CLIEDE :=IF(!EMPTY(M->EEC_CLIENT),POSICIONE("SA1",1,XFILIAL("SA1")+M->EEC_CLIENT+M->EEC_CLLOJA,"A1_NOME"),"")
      M->EEC_EXPODE :=IF(!EMPTY(M->EEC_EXPORT),BUSCAF_F(M->EEC_EXPORT+M->EEC_EXLOJA,.F.),"")
      M->EEC_CONSDE :=IF(!EMPTY(M->EEC_CONSIG),POSICIONE("SA1",1,XFILIAL("SA1")+M->EEC_CONSIG+M->EEC_COLOJA,"A1_NOME"),"")
         
      // ** AAF - 13/09/04 - Carrega Dados no aColsBtB para o Back To Back
      IF lBACKTO .AND. nOpc <> INCLUIR
         AP106Dados(OC_EM)
      EndIF
      // **

      If EECFlags("COMPLE_EMB")
         EXL->(DbSetOrder(1))
         If EXL->(DbSeek(xFilial("EXL")+M->EEC_PREEMB))

            RegToMemory("EXL",.T.) // Para criar os virtuais

            For nInc := 1 TO EXL->(FCount())
                M->&(EXL->(FieldName(nInc))) := EXL->(FieldGet(nInc))
            Next

            //Campos Virtuais
            For nInc:= 1 To Len(aDespInt)
               SY6->(DBSetOrder(1))
               SY6->(DBSeek(xFilial()+M->&("EXL_CP"+aDespInt[nInc][1])+Str(M->&("EXL_DP"+aDespInt[nInc][1]), 3)))
               M->&("EXL_DC" + aDespInt[nInc][1]):= MSMM(SY6->Y6_DESC_P, 50)
               
               SY5->(DBSetOrder(1))
               SY5->(DBSeek(xFilial()+M->&("EXL_EM"+aDespInt[nInc][1])))               
               M->&("EXL_DE" + aDespInt[nInc][1]):= SY5->Y5_NOME
            Next
            
            If EECFlags("INTTRA")
               M->EXL_BKCOM  := MSMM(EXL->EXL_CBKCOM,AVSX3("EXL_BKCOM" ,AV_TAMANHO),,,LERMEMO)
               M->EXL_BKTPCO := MSMM(EXL->EXL_CBKTCO,AVSX3("EXL_BKTPCO",AV_TAMANHO),,,LERMEMO)
            EndIf
        
         Else
            RegToMemory("EXL",.T.) // Para criar os virtuais
            /*
            For nInc := 1 TO EXL->(FCount())
               M->&(EXL->(FieldName(nInc))) := CriaVar(EXL->(FieldName(nInc)))
            Next */
            
            If EECFlags("INTTRA")
               M->EXL_BKCOM  := ""
               M->EXL_BKTPCO := ""
               M->EXL_SICOM  := ""
               M->EXL_SIRINS := ""
            EndIf
            
         EndIf
      EndIf

      If Type("M->EXL_DTREC") == "D"
         M->EEC_DTREC := M->EXL_DTREC
      EndIf

      IF nOpc == VISUALIZAR
         bVal_OK:={||oDlg:End(),lRet := .F.}
      ElseIf nOpc == ALTERAR .or. nOpc == APRVCRED
         IF ! EEC->(RecLock("EEC",.F.,,.T.)) // By JPP - 20/07/2005 10:15 - Inclusão do quarto parametro.
            Break
         Endif

         /*JPM - na replicação de embarque, no início é uma alteração, e na gravação é simulada uma inclusão
         bVal_OK:={||If(AE100LinOk(),(nOpcA:=2,oDlg:End()),nOpca:=0)}*/

         bVal_OK:={||lOkFinal := .T., If(AE100LinOk(),; //MCF - 23/12/2015
                     (If(lReplicacao,nOpcA:=1,nOpcA:=2),oDlg:End(),lRet := .T.),;
                     (nOpca:=0, lRet := .F.))}
                                                          //ST_TR - Embarcado - Em Trânsito; ST_EC - Embarcado - Estocado em consignação
         If (M->EEC_STATUS $ ST_EM+ST_PC+ST_CC+ST_EP+ST_CO+ST_TR+ST_EC)
            lALTERA:=.F.
            If (M->EEC_STATUS $ ST_EM+ST_CC+ST_EP+ST_CO+ST_TR+ST_EC)

               If ExistBlock("EECAE100")
                  lRetPto := ExecBlock("EECAE100",.F.,.F.,{"EXIBEMSG"})

                  If ValType(lRetPto) <> "L"
                     lRetPto := .T.
                  EndIf
               EndIf

               If lRetPto
                  HELP(" ",1,"AVG0000075",,STR0015+TRANSF(DTOC(M->EEC_DTEMBA),"@d"),1,16) //"Embarcado em "
               EndIf

            ELSEIF (M->EEC_STATUS = ST_PC)
               HELP(" ",1,"AVG0000075",,STR0016+TRANSF(DTOC(M->EEC_FIM_PE),"@d"),1,16) //"Cancelado em "

               /* By JBJ - 12/05/04 - Para processos cancelados, não permitir alteração. Alterando a
                  opção para visualização. */

               AE100MAN(cAlias,nReg,VISUALIZAR)
               Return lRet
            ENDIF
         Else
            lALTERA := .T.
         Endif
      ElseIf nOpc == EXCLUIR
          IF ! EEC->(RecLock("EEC",.F.,,.T.))  // By JPP - 20/07/2005 10:15 - Inclusão do quarto parametro.
             Break
          Endif
          bVal_OK:={||nOpca:=0,IF(AE100MANE(),(oDlg:End(),lRet := .T.),lRet := .T.)}
      Endif
   Endif
   
   // GFP - 25/07/2012 - Campo "Categoria de Cota"
   If EE9->(FieldPos("EE9_CATCOT")) > 0
      aAdd(aItemEnchoice,"EE9_CATCOT")
   EndIf
   
   // GFP - 17/12/2015 - Tratamento Imposto de Exportação
   If EE9->(FieldPos("EE9_PERIE")) > 0
      aAdd(aItemEnchoice,"EE9_PERIE")
   EndIf
   If EE9->(FieldPos("EE9_BASIE")) > 0
      aAdd(aItemEnchoice,"EE9_BASIE")
   EndIf
   If EE9->(FieldPos("EE9_VLRIE")) > 0
      aAdd(aItemEnchoice,"EE9_VLRIE")
   EndIf
   
   M->EEC_PESLIQ:=M->EEC_PESBRU:=M->EEC_TOTITE:=M->EEC_TOTPED:=0
   lConsolOffShore := ((M->EEC_INTERM $ cSim) .And. lConsolida)

   // Carrrega dados do embarque
   MsAguarde({|| If(Type("oText") == "O",MsProcTxt(STR0070),.T.), lOK:=EECAE102()},STR0017)  //"Embarque"

   IF !lOK
      Break
   Endif

   //Verifica o parametro de conferencia de peso = .T., sendo ! Atribui o valor do banco.
   //Não traz os pesos totais na inclusão - ASK 03/10/06 - 12:35
   If nOpc <> INCLUIR
     If GetMv( "MV_AVG0004" )
	    M->EEC_PESLIQ := EEC->EEC_PESLIQ
	    M->EEC_PESBRU := EEC->EEC_PESBRU
     EndIf
   EndIf

   If EECFlags("HIST_PRECALC") .And. nOpc == ALTERAR
      Ae104TrataValores() // Apura os valores iniciais que são base para apuração das despesas.
   EndIf

   //JPM - 10/03/05 - campos da pasta intermediação não aparecem quando o usuário está logado na filial Exterior
   aEncOffShore := {}
   If lMultiOffShore .And. SM0->M0_CODFIL == cFilEx

      // Tratamentos para os campos referentes a intermediação na filial do exterior.
      SXA->(DbSetOrder(1))
      If SXA->(DbSeek("EEC"))
         Do While SXA->(!Eof()) .And. SXA->XA_ALIAS == "EEC"
            If AllTrim(SXA->XA_DESCRIC) == "Intermediacao"
               cFolder := SXA->XA_ORDEM
               Exit
            EndIf
            SXA->(DbSkip())
         EndDo
      EndIf

      aInterm := {}
      SX3->(DbSetOrder(1))
      SX3->(DbSeek("EEC"))

      While SX3->(!EoF()) .And. SX3->X3_ARQUIVO == "EEC"
         If SX3->X3_FOLDER == cFolder
            AAdd(aInterm,SX3->X3_CAMPO)
            If Type("M->"+aInterm[Len(aInterm)]) <> "U"
               &("M->"+aInterm[Len(aInterm)]) := CriaVar(aInterm[Len(aInterm)])
            EndIf
         EndIf
         SX3->(DbSkip())
      EndDo

      For i := 1 to len(aHDEnchoice)
         If AScan(aInterm,aHDEnchoice[i]) = 0
            AAdd(aEncOffShore,aHdEnchoice[i])
         Endif
      Next

   EndIf

   //JPM - 09/03/05
   If lReplicacao
      For i := 1 to Len(aDadosOffShore)
         If !Empty(aDadosOffShore[i][1])
            M->&(aDadosOffShore[i][1]) := aDadosOffShore[i][3]
         EndIf
      Next
      //Muda o campo de amarração com o embarque
      Ae108TrataWorks()
   EndIf
   If lConsolida
      WorkGrp->(DbSetFilter({|| WP_FLAG <> 'N'},"WP_FLAG <> 'N'"))
      WorkGrp->(dbGoTop())
   Else
      WorkIP->(DbSetFilter({|| WP_FLAG == cMarca },"WP_FLAG =='"+cMarca+"'"))
      WorkIP->(dbGoTop())
   EndIf
   
   /////////////////////////////////////////////////////////////
   //ER - Verifica se o Embarque não está integrado com o novo// 
   //fluxo de integração entre SigaEEC e SigaFAT.             //
   /////////////////////////////////////////////////////////////
   If lIntEmb
      If !FAT3IntFat(M->EEC_PREEMB,nOpc)
         
         ///////////////////////////////////////
         //Retira os campos TES e CF dos itens//
         ///////////////////////////////////////
         nPos := aScan(aItemEnchoice,"EE9_TES")
         If nPos > 0
            aItemEnchoice := aDel(aItemEnchoice,nPos)
            aItemEnchoice := aSize(aItemEnchoice,Len(aItemEnchoice)-1)
         EndIf
         
         nPos :=  aScan(aItemEnchoice,"EE9_CF")

         If nPos > 0
            aItemEnchoice := aDel(aItemEnchoice,nPos)
            aItemEnchoice := aSize(aItemEnchoice,Len(aItemEnchoice)-1)
         EndIf

      EndIf
   EndIf
   
   If ExistBlock("EECAE100")
      ExecBlock("EECAE100",.F.,.F.,{"ANTES_TELA_PRINCIPAL",nOpc})
   EndIf
   
   If !lExibeTela
	lRet := .F.
      Break
   EndIf

   // JPM - 06/12/05
   aBackupEdit := AClone(aEECCamposEditaveis)
   If nOpc <> INCLUIR
      If Len(aEECCamposEditaveis) <> 0
         If (nPos := AScan(aEECCamposEditaveis,"EEC_PREEMB")) > 0
            ADel(aEECCamposEditaveis,nPos)
            ASize(aEECCamposEditaveis,Len(aEECCamposEditaveis)-1)
         EndIf
      Else
         aEECCamposEditaveis := EECAClone(aHDEnchoice,"EEC_PREEMB")
      EndIf
   EndIf

   //OAP-31/01/2011 - Adequação para que tais campos de enquadramento não sejam visuais.
   If EECFlags("NOVOEX") 
      If Len(aEncOffShore) > 0
         ADEL(aEncOffShore,ASCAN(aEncOffShore,"EEC_ENQCO4"))
         ASize(aEncOffShore,Len(aEncOffShore)-1) //AOM - 11/05/2012
         ADEL(aEncOffShore,ASCAN(aEncOffShore,"EEC_ENQCO5"))
         ASize(aEncOffShore,Len(aEncOffShore)-1) //AOM - 11/05/2012
      Else
         ADEL(aHDEnchoice,ASCAN(aHDEnchoice,"EEC_ENQCO4"))
         ASize(aHDEnchoice,Len(aHDEnchoice)-1) //AOM - 11/05/2012
         ADEL(aHDEnchoice,ASCAN(aHDEnchoice,"EEC_ENQCO5"))
         ASize(aHDEnchoice,Len(aHDEnchoice)-1) //AOM - 11/05/2012
      EndIf
   EndIf

   //FSM - 21/07/2012
   If EECFlags("TIT_PARCELAS")
      aAdd(aHDEnchoice, "EEC_TITCAM")
   EndIf

   //CRF
   If FindFunction("EasyMacroDesc") .And. ChkFile("EWX")
      oMacroCAPA := EASYMACROLIST():New(STR0211)//STR0211	"Selecione o campo para alteração da macro."
      oMacroDet  := EASYMACROLIST():New(STR0211)//STR0211	"Selecione o campo para alteração da macro."
   
      If (nOpc == INCLUIR .Or. nOpc == ALTERAR)
         cValidBotao := "{||If ( Empty(M->EEC_PREEMB) , Msginfo('"+STR0212+"','"+STR0213+"'), oMacroCAPA:List() )}" //STR0212	'Informe o numero do processo' //STR0213 'Atenção'
         oMacroCAPA:AddButton(aButtons, cValidBotao,"MPWIZARD")
      EndIf

      If nOpc == INCLUIR
         cChave := ""
      Else
         cChave := xFilial("EEC")+M->EEC_PREEMB
      EndIf
   
      oMacroCAPA:Add("M", cChave, "EEC_GENERI", {{"EEC", "M"}, {"EXL", "M"}})
      oMacroCAPA:Add("M", cChave, "EEC_OBS"   , {{"EEC", "M"}, {"EXL", "M"}})
      oMacroCAPA:Add("M", cChave, "EEC_OBSPED", {{"EEC", "M"}, {"EXL", "M"}})
      oMacroDet:Add("M", cChave, "EE9_VM_DES", {{"EE9", "M"}})
   EndIf

   If GetMv("MV_EEC0037",,.F.)  // GFP - 07/01/2014
      EE5->(DbSetOrder(1))  //EE5_FILIAL+EE5_CODEMB
      EE5->(DbSeek(xFilial("EE5")+M->EEC_EMBAFI))
      nPesBrEmb  := EE5->EE5_PESO * M->EEC_QTDEMB
      M->EEC_PESBRU += nPesBrEmb
      nTotPesBru := M->EEC_PESBRU
   Else
      nTotPesBru := M->EEC_PESBRU // GFP - 10/03/2014
   EndIf
   
   If EEC->(FieldPos("EEC_VLRIE")) # 0 .AND. WorkIP->(FieldPos("EE9_VLRIE")) > 0  // GFP - 17/12/2015 LRS - 21/01/2016
      M->EEC_VVLIE := AE100VLRIE(1)
   EndIf

   DEFINE MSDIALOG oDlg TITLE cCadastro FROM DLG_LIN_INI,DLG_COL_INI TO DLG_LIN_FIM,DLG_COL_FIM STYLE nOR(DS_MODALFRAME, WS_POPUP) OF oMainWnd PIXEL

      aPosEnc:= PosDlgUp(oDlg)
      aPosEnc[3] += 30

      //EnChoice( cAlias, nReg, nOpc, , , ,If(Len(aEncOffShore) > 0,aEncOffShore,aHDEnchoice), aPosEnc, If(Len(aEECCamposEditaveis) <> 0, aEECCamposEditaveis,) )
      oEncCapa := Msmget():New( cAlias, nReg, nOpc, , , ,If(Len(aEncOffShore) > 0,aEncOffShore,aHDEnchoice), aPosEnc, If(Len(aEECCamposEditaveis) <> 0, aEECCamposEditaveis,),,,,,oDlg )

      SX3->(DbSetOrder(2))
      SXA->(DbSetOrder(1))
      If EECFlags("COMPLE_EMB") .And. EECFlags("COMPLE_EMB_CAPA");
         .And. ValType(nFolderExl := Val(RetAsc(Right(AllTrim(aGets[aScan(aGets, {|x| IncSpace("EEC_EXL", 10, .F.) $ x })]),1),1,.F.))) == "N" .And. nFolderExl > 0 //DFS - 02/03/11 - Tratamento para ordenação de pastas customizadas, independente da numeração.
                             //      Val(Right(AllTrim(aGets[aScan(aGets, {|x| IncSpace("EEC_EXL", 10, .F.) $ x })]),1))))
         oFolderExl := oEncCapa:oBox:aDialogs[nFolderExl]
         aGetsEEC := aClone(aGets)
         aTelaEEC := aClone(aTela)
         aGets := {}
         aTela := {}
         oEncEXL := MsmGet():New("EXL",nReg,nOpc,,,,aCamposEXL,;
                             {1,1,(oFolderExl:nClientHeight-6)/2,(oFolderExl:nClientWidth-4)/2},,,,,,;
                             oFolderExl)
         aGets := aClone(aGetsEEC)
         aTela := aClone(aTelaEEC)
      EndIf
      SX3->(DbSetOrder(1))
      
      //FDR - 25/06/12
      oEncCapa:oBox:Align := CONTROL_ALIGN_TOP
      
      aPos := PosDlg(oDlg)
      aPos[1] += 30
      aPos[3] -= 36
      
      oPanel1:=	TPanel():New(0,0, "", oDlg,, .T., ,,,0,0,,.T.)
      oPanel1:Align:= CONTROL_ALIGN_ALLCLIENT

      aPos[3] := aPos[3]/2
      aPos[4] := aPos[4]/2
            
      If lConsolida // JPM - 21/10/05 - consolidação de itens, na rotina de Controle de quantidades entre filiais Br e Ex
         aGrp := AClone(aGrpBrowse)
         ADel(aGrp,1) //tira coluna de flag.
         ASize(aGrp,Len(aGrp)-1)
         oMsSelect := MsSelect():New("WorkGrp",,,aGrp,@lInverte,@cMarca,aPos,,,oPanel1)
         oMsSelect:bAval := {|| AE100DetIp(,,,,.t.) } // Visualizar
      Else
         oMsSelect := MsSelect():New("WorkIP",,,aCampoPED,@lInverte,@cMarca,aPos,,,oPanel1)
         oMsSelect:bAval := {|| AE100ViewIt() }
      EndIf
      
      //FDR - 25/06/12
      oMsSelect:oBrowse:Align:= CONTROL_ALIGN_TOP

      aPos[1] := aPos[3]
      aPos[3] := aPos[1]+28
      
      oPanel2:=	TPanel():New(aPos[1],aPos[2], "", oPanel1,, .F., .F.,,, aPos[4], 40)
      oPanel2:Align:= CONTROL_ALIGN_ALLCLIENT

      aPos[3] := aPos[3]*2
      aPos[4] := aPos[4]*2       

      AE100TTELA(.T.,aPos,oPanel2)

      oDlg:lMaximized := .T.

      //RMD - 18/05/07 - Tira o foco da enchoice, para evitar erro de validação do campo EEC_DTEMBA
      If !Empty(M->EEC_DTEMBA)
         oMsSelect:oBrowse:SetFocus()
      EndIf

   // DFS - Troca da função EnchoiceBar por AvButtonBar, onde os botões não utilizados na capa do Embarque, foram retirados. 
   ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,bVal_Ok,bCancel,,aButtons),If(lNotShowScreen,Eval(bVal_Ok),Nil))
   aEECCamposEditaveis := AClone(aBackupEdit)   

   WorkIP->(dbClearFilter())
   If lConsolida
      WorkGrp->(dbClearFilter())
   EndIf
   //JPM - Se é uma replicação de processo, no começo simula uma alteraçào, e agora passa para inclusão
   If lReplicacao
      Inclui   := .t.
      nOpc     := INCLUIR
      nSelecao := nOpc
   EndIf
   
    If ExistBlock("EECPEM36")
      ExecBlock("EECPEM36",.F.,.F.,{"FECHA_TELA_PRINCIPAL"})
   Endif 
    
   IF nOpcA == 0
      IF nOpc == INCLUIR
         While __lSX8
            RollBackSX8()
         Enddo
      Endif
   Elseif nOpcA == 1 .or. nOpcA == 2 //Inclusão ou Alteração
   //LRL 08/12/2003
   // MJA 20/06/05 Para tratar em quais ocasiões pode-se alterar a data do embarque
      If lIntCont .AND.( nOpcA == 2 ).AND. (M->EEC_DTEMBA != EEC->EEC_DTEMBA) .AND. !EMPTY(EEC->EEC_DTEMBA)  // Caso Alteração Testa Integração e se Data foi Alterada  
         // ** AAF 09/01/08 - Tratamento do Estorno contábil na alteração da data de embarque
         AE100EstCon("ALTERA_DTEMBA")
         // **
      EndIf

      If lGRV
         For i := 1 To 2
            If FindFunction("EasyEAIBuffer")
               lEaiBuffer := .T.
               EasyEAIBuffer("INICIO")
            EndIf
            Begin Transaction
               
               If nOpc == INCLUIR
                  EEC->(dbGoBottom())
                  EEC->(dbSkip())
               EndIf
                  
               dDtEmbarque := EEC->EEC_DTEMBA
               dDtFim := EEC->EEC_FIM_PE
               cStEmb := EEC->EEC_STATUS
	           cDescStEmb := EEC->EEC_STTDES
	           cEvDtEmba := ""          
	                    
	           //DFS - 03/06/13 - As variáveis recebem o conteúdo da tabela e da memória
	           dDtEmb    := EEC->EEC_DTEMBA  
               dDtMemEmb := M->EEC_DTEMBA
	           
               //DFS - 03/06/13 - Inclusão de ponto de entrada para manipulação das datas.
               If ExistBlock("EECAE100")
                  ExecBlock("EECAE100",.F.,.F.,{"FECHAMENTO_EMBARQUE"})
               Endif
	           
	           //DFS - 03/06/13 - Mudança no tratamento para customização via ponto de entrada.
	           If (nOpc == INCLUIR .OR. Empty(dDtEmb)) .AND. !Empty(dDtMemEmb)
	              cEvDtEmba := "072"
   	           ElseIf nOpc <> INCLUIR .AND. !Empty(dDtEmb) .AND. Empty(dDtMemEmb)
	              cEvDtEmba := "074" 
	           ElseIf nOpc <> INCLUIR .AND. dDtEmb <> dDtMemEmb
	              cEvDtEmba := "073"
	           EndIf
		 
		       lEmbEstAdi := cEvDtEmba $ "073/074"
		       
		       If !Empty(cEvDtEmba) .AND. cEvDtEmba $ "073/074"
			      AE100EstAdi() //ESTORNO DA COMPENSACAO
				  AE100GerCom(.T.) //ESTORNO DE COMISSÕES BAIXADAS NO FINANCEIRO (deduzir/conta gráfica)
		       EndIf
			
               //Processa({||lGravaOk:=AE100Grava(Inclui),If(!Inclui .And. lGravaOk,Ap101AtuFil(OC_EM),nil)})
               Processa({||lGravaOk:=AE100Grava(Inclui)})

               // CRF
               If Type("oMacroCAPA") == "O" .And. Type("oMacroDet") == "O" .And. lGravaOk
                  If nOpcA == 1
                     cChave := xFilial("EEC")+M->EEC_PREEMB
                     oMacroCAPA:SaveMacro(cChave)
                     oMacroDet:SaveMacro(cChave)
                  ElseIf nOpcA == 2
                     oMacroCAPA:SaveMacro()
                     oMacroDet:SaveMacro() 
                  EndIf
               EndIf
            
      		   If lGravaOk .AND. !Empty(cEvDtEmba)
	   		      lGravaOk := AvStAction(cEvDtEmba)
	      	   EndIf
			   
			   If lGravaOk .AND. cEvDtEmba $ "072/073"
			      AE100GerCom(.F.) //Geração de títulos a receber referente a comissão (deduzir/conta gráfica)
			   EndIf
			   
			   lChangeEmb := !Empty(cEvDtEmba)

               //NCF - 27/01/2016 - CONTABILIZAÇÃO                         //Default é .F.
               IF !GETMV("MV_EEC_ECO",,.F.) .AND. GETMV('MV_EEC0048',,.T.) .And. FindFunction("L50EGERCTB") //se o modulo sigaeco estiver desligado
                  IF nOPC <> 3  .and. lChangeEmb .And. FindFunction("L50ERETREG")//!EMPTY(SW6->W6_DT_EMB)//IF !EMPTY(SW6->W6_DT_EMB)
                     aRegs:=L50ERETREG(xFilial("EEC"),EEC->EEC_PREEMB,"'121'",'')
                     L50ECANCTB(aRegs)
                  ENDIF      
                  IF !EMPTY(EEC->EEC_DTEMBA) 
                     L50EGERCTB('TE')
                  ENDIF                                                         
               ENDIF
			   
               If !lGravaOk
                  IF Inclui
                     While __lSX8
                        ELinkRollBackTran()     
                     Enddo
                  Endif
                  //Help(" ",1,"A110NAORE")
                  MsgInfo("A gravação não ocorreu devido à impossibilidade de integração com o módulo Financeiro. Verifique o Log Viewer.")
                  ELinkRollBackTran()
               Else

                  //Processa Gatilhos
                  EvalTrigger()
                  If __lSX8
                    ConfirmSX8()
                  Endif
               Endif
            
            End Transaction
  
            If !lGravaOk .And. !AvFlags("EEC_LOGIX")
               ELinkClearID() 
            EndIf
            bOnError := {|cFunName,nOpc| AP101RevReg(cFuncName,nOpc) }                    //NCF - 08/08/2014 - Reverter dados de algumas tabelas quando integrado ao Logix em modo de alteração
            If lEaiBuffer .And. !EasyEAIBuffer("FIM",bOnError)//!EasyEAIBuffer("FIM",,.F.)//                   de registro e o retorno Logix for inválido.
               If EEC->EEC_DTEMBA == dDtEmbarque
                  Exit
               EndIf
               M->EEC_DTEMBA := dDtEmbarque 
               M->EEC_FIM_PE := dDtFim
               M->EEC_STATUS := cStEmb
               M->EEC_STTDES := cDescStEmb
               lDtEmba := !lDtEmba
               
               If nOpc == INCLUIR
                  nOpc := ALTERAR
               EndIf
               
               M->EXL_LOTCON := EXL->EXL_LOTCON //Carregar com o conteudo da base, que está atualizado com relação a integração.
            Else
               Exit
            EndIf

         Next
      EndIf
   Endif

   IF ExistBlock("EECPEM41")
      ExecBlock("EECPEM41",.F.,.F.,{"FINAL",nOpca})
   Endif

   If nOpc == EXCLUIR
      If EEC->(Bof()) .Or. EEC->EEC_FILIAL <> xFilial("EEC")
         EEC->(DbSeek(xFilial("EEC")))
      EndIf
   EndIf

   //RRC - 13/12/2013 - Integração SIGAEEC x SIGAESS (Despesas Internacionais)
   If lEECESS .And. ValType(lGravaOk) == "L" .And. lGravaOk .And. (!Empty(EEC->EEC_DTEMBA) .Or. nOpc == ALTERAR .Or. nOpc  == EXCLUIR)
      AE100ESS(EEC->EEC_PREEMB,nOpc)
   EndIf

End Sequence

aItemEnchoice := aClone(aEnchoiceAux)
aHdEnchoice   := aClone(aHdEnchAux)

dbSelectArea(cOldArea)

//If(lIntDraw .and. lOkEE9_ATO, ED3->(msUnlockAll()) ,)
If lIntDraw  .And.  lMUserEDC
   oMUserEDC:Fim()  // PLB 05/12/06 - Solta registros presos e reinicializa objeto
EndIf

//AOM - 28/04/2011 - Operacao Especial
If AvFlags("OPERACAO_ESPECIAL")
   oOperacao:DeleteWork()
EndIf

RestOrd(aOrd)

/* by jbj - 09/06/05 - Irá disparar o camando MsUnLockAll() para todas as tabelas utilizadas
                       na rotina de embarque e pedido. */
Ae100UnLock()
@lValLC := .F. //LGS-04/07/2014
Return lRet

/*
Funcao      : AE100Grava(lInclui,lIntegracao)
Parametros  : lIntegracao => Chamada a partir de integração.
Retorno     :
Objetivos   :
Autor       : Cristiano A. Ferreira
              Heder M Oliveira
Data/Hora   : 02/08/99 10:30
Revisao     : WFS - Revisão dos tratamentos de saldo para itens da grade
Obs.        :
*/
Function AE100Grava(lInclui, lIntegracao, lAuto)

Local nSelect := Select()
Local lRet := .F.                                                                                                          

Local aOrd := SaveOrd({"EEK","EE7","EE9","EE8","SE1"})

// Declara array aProcs.
// aProcs por dimensao:
//    aProcs[n,1] := Nro. do Processo
//    aProcs[n,2] := Status:
//       1, o Processo foi marcado.
//       2, nao sera necessario alterar o status do Processo.    
//       3, o Processo foi desmarcado.
Local aProcs := {}
Local nProc  := 0, i, lALTSTS:=.T., nQtde, lTemSaldo:=.F. // bLastHandler // JBJ
Local nCubagem, nOrdEE9
Local nTotComis := 0, nTotFob := 0,nComisItem:=0
Local cForn, nTaxaFob, cMoedaFob, cCCAux
Local lPedAdia := .f., lCliAdia := .f., cProc
Local nOrderSX3 := SX3->(IndexOrd())
Local lOkEE9_CC, lTemAgente:=.f., xi:=0, z:=0, nInc:=0
Local nRecnoIt := 0

Local lITCubagem := SuperGetMV("MV_AVG0010", .F., .F., xFilial("EE7"))
Local nITCubagem := 0
Local nCountAg   := 0, lMensaAg
Local lFirst     := .f.

Local aProc:= {} //AAF 09/03/05
Local aDespInt, nRec
Local nPesoLiq  := 0 //LRL 11/03/05
Local nPesoBru  := 0 //LRL 11/03/05

Local nRecnoEEC := 0
Local aOrdEEC

Local lVerNFDev := .F. //ER - 06/03/2007
Local nQtdDev   := 0
Local aOrdEE8   := {}
Local aOrdSF2   := {} //LRS = 29/05/2015
Local cFatIt    := ""

Local aFil      := {}, cFil := ""

Local nTotAdia := 0  

Local lAltPedAdian := .T.

//RMD - 15/01/08 - Define se serão eliminados os resíduos do pedido de venda no faturamento
Local lElimResFat := .F.
Local lChkResFat  := .F.

Local aAdEFF := {}
Local aChaves := {}

Local dAntDtemba := EEC->EEC_DTEMBA

Local cOldFilter
Local bOldFilter

Local lGerouTit := .F.
Local lGeraTit  := .F.

Local aTit := {},;
      nCont:= 0
Local aParcelas := {}     //LGS - 14/08/2015
Local lTitparcelas := .F. //FSM - 27/08/2012
Local nTotPesoBrt  := 0   //LGS - 19/03/2015
Private cMoeda    := ""
Private cTitFin   := "" 
Private cFinNum   := "" 
Private cParcFin  := ""
Private cNatFin   := ""
Private cTipTit   := ""
Private cFinForn  := ""
Private cFinLoja  := ""
Private nMoeFin   := 0
Private nValorFin := 0
Private dDtEmis
Private dDtVenc

Private lEEQAuto := .F.
Private bEEQAuto 

Private aParcAlter := {}
Private aAltProc:= {} // AAF - 09/03/05 Processos a replicar alterações.
Private lAcertaSld := .T. //JPM - Variável private para ser alterada por ponto de entrada.

If Type("lItFabric") <> "L"
   Private lItFabric := GetMv("MV_AVG0138",,.F.)
EndIf

Default lIntegracao := .f.
Default lAuto := .F.

If Type("lSched") <> "L"
   Private lSched := lAuto
EndIf
If lSched .And. Type("oEECLog") <> "O"
   Private oEECLog := EECLog():New()
EndIf

If ValType(lITCubagem) <> "L"
   lITCubagem := .F.
EndIf

Private lGerAdEEC := .F.
If GetMV("MV_EFF0006",.T.)
   lGerAdEEC := GetMV("MV_EFF0006",,.F.)
EndIf

If ExistBlock("EECAE100")
   ExecBlock("EECAE100",.F.,.F.,{"GRV_EMBARQUE_INI"})
EndIf

//JPM - 10/03/05
If lReplicacao
   nRec := EEC->(RecNo())
   
   If lAcertaSld
      //executa acerto no saldo de itens do pedido
      Ae108AtuSld(.t.)
   EndIf
   
   //Atualiza campos do processo de origem
   EEC->(DbSetOrder(1))
   EEC->(DbSeek(xFilial()+aDadosOffShore[1][3]))
   EEC->(RecLock("EEC",.f.))
   For i := 1 to Len(aDadosOffShore)
      If !Empty(aDadosOffShore[i][2])
         EEC->&(aDadosOffShore[i][2]) := aDadosOffShore[i][3]
      EndIf
   Next
   EEC->(DbGoTo(nRec))
   
EndIf


SX3->(DBSETORDER(2))
lOkEE9_CC  := SX3->(dbSeek("EE9_CC"))
SX3->(DBSETORDER(nOrderSX3))

//AMS - 30/07/2004 às 17:09.
EE8->(dbSetOrder(1))

Private cInvoice, Wind, nTotalR:=0, a_CC:={}

//WFS - 12/01/09
If EECFlags("INTERMED")
   If Type("cConsolida") == "U"
      cConsolida := Ap104StrCpos(aConsolida)
   EndIf
EndIf
                            
Begin Sequence
   
   //Prepara objeto para receber as mensagens retornadas pelas funções de gravação, 
   //para não exibir mensagens na tela quando for chamada a partir de rotinas agendadas
   If lSched
      oEECLog:AddProc(StrTran(StrTran(STR0188 , "XXX", AllTrim(M->EEC_PREEMB)), "YYY", xFilial("EEC")))//"Gravação do embarque número: 'XXX' na filial: 'YYY'"
   EndIf
   

   //GFP - 19/05/2011
   If AvFlags("WORKFLOW")
      aChaves := EasyGroupWF("EMBARQUE_EEC")
   EndIf

   If !lIntegracao
      ProcRegua(LEN(aDeDeletados)+WorkDe->(LASTREC())+;
                LEN(aAgDeletados)+WorkAg->(LASTREC())+;
                LEN(aNFDeletados)+WorkNF->(LASTREC())+;// AWR Sexta Feira 13/08/1999 
                LEN(aInDeletados)+WorkIn->(LASTREC())+;
                LEN(aNoDeletados)+WorkNo->(LastRec())+;
                WorkIP->(LastRec())+3)
             
      IncProc(STR0018+Transf(M->EEC_PREEMB,AvSx3("EEC_PREEMB",AV_PICTURE))) //"Gravando dados do Processo: "
   EndIf

   If EECFlags("INTTRA") .AND. Type("aHDEnchoice") == "A"   //TRP - 13/03/2013
      //RMD - 29/11/09 - Registra o histórico de alterações no processo.
      cHistorico := Ae110MonHistProc("EEC", "EEC", "M")
      cHistorico += Ae110MonHistProc("EXL", "EXL", "M")
      If !Empty(Alltrim(cHistorico))
         Ae110CadHistProc(OC_EM, M->EEC_PREEMB, "", cHistorico)
      EndIf
   EndIf

   If !EECFlags("COMISSAO")
      // ** By JBJ - 02/04/02 14:32 - Carrega o valor FOB e a % de comissao...
      nTotFob := (M->EEC_TOTPED+M->EEC_DESCON)-(M->EEC_FRPREV+M->EEC_FRPCOM+M->EEC_SEGPRE+M->EEC_DESPIN+AvGetCpo("M->EEC_DESP1")+AvGetCpo("M->EEC_DESP2"))
      If M->EEC_TIPCVL="1"
         nTotComis := M->EEC_VALCOM  // Percetual (Pegar direto)
      ElseIf M->EEC_TIPCVL="2"
         nTotComis := Round(100*(M->EEC_VALCOM/nTotFob),2)
      ElseIf M->EEC_TIPCVL="3"
         SetComissao(OC_EM)  // ** By JBJ 25/03/03 - 15:54. (Cálculo da comissao por item).
      EndIf
   Else
      If !lTratComis
         // ** Efetua rateio para calcular o percentual para os agentes com comissão do tipo 'Valor Fixo'.
         EECComVlFix(OC_EM)
      EndIf

      // JPM - 27/01/05 - Não são mais dadas mensagens referentes a agentes na gravação quando está ativo o
      // novo tratamento de comissão com mais de um agente por item, exceto quando são agentes de perc. p/
      // item e em nenhum item há agentes preenchidos.

      /*If lMensaAg .Or. !lTratComis
         // ** Verifica se existe algum agente recebedor de comissao não utilizado.
         EECVerifyAg(OC_EM)
      EndIf*/
      If lTratComis
         If lTemAgente
            EECTotCom(OC_EM,, .T.)
         Else
            WorkIp->(DbGoTop())
            While WorkIp->(!EoF())
               WorkIp->EE9_PERCOM := 0
               WorkIp->EE9_VLCOM  := 0
               WorkIp->EE9_CODAGE := ""
               If EE9->(FieldPos("EE9_TIPCOM")) > 0
                  WorkIp->EE9_TIPCOM := ""
               EndIf
               WorkIp->(DbSkip())
            EndDo
            WorkIp->(DbGoTop())
         EndIf
      EndIf
	  
	  // LGS - 15/10/13 - Quando um item é desmarcado do embarque, pesquisa o mesmo na tabela "EXA" - Lotes Por Container e faz a exclusão do mesmo
      If GetMV("MV_AVG0005",,.F.)
      	WorkIp->(DbGoTop())
       	DbSelectArea("EXA")
       	DbSetOrder(2)
	    Do While WorkIP->(!Eof()) 
	    	 If WorkIP->(!Eof()) .And. Empty(WorkIP->WP_FLAG)
	   			EXA->(DbSeek(xFilial("EXA") + WorkIP->EE9_PREEMB + WorkIP->EE9_SEQEMB))
				If !Empty(EXA->EXA_COD_I)
		 			If EXA->EXA_COD_I  == WorkIP->EE9_COD_I .And.; 
		 			   EXA->EXA_SEQEMB == WorkIP->EE9_SEQEMB
		 			     EXA->(dbGoTo(Recno()))
		    			 EXA->(RecLock("EXA",.F.))
		    			 EXA->(dbDelete())
		    			 EXA->(MsUnlock())
		    		EndIf
		    	EndIf	 	
	     	    WorkIP->(DbSkip())
             Else
              WorkIP->(DbSkip())
             EndIf
	    EndDo
      EndIf
      /* by jbj - Acumular os valores de comissão dos agentes e gravar no campo de valor da comissao
                  na capa do processo.
                - Gravação do campo EEB_FOBAGE com o valor FOB total dos itens em que o agente foi
                  vinculado.  */

      WorkAg->(DbGoTop())
      M->EEC_VALCOM := 0
      lTemAgente    := .f.
      lFirst        := .t.
      nCountAg      := 0

      Do While WorkAg->(!Eof())
         If SubStr(WorkAg->EEB_TIPOAG,1,1) = CD_AGC  // Considera apenas os agentes recebedores de comissao.

            If lFirst
               M->EEC_TIPCOM := WorkAg->EEB_TIPCOM
               M->EEC_TIPCVL := "2" // Valor fixo.
               M->EEC_REFAGE := WorkAg->EEB_REFAGE
               lTemAgente := .t.
               lFirst     := .f.
            EndIf

            // ** Acumula o total de comissão.
            M->EEC_VALCOM += WorkAg->EEB_TOTCOM

            If EEB->(FieldPos("EEB_FOBAGE")) > 0
               WorkAg->EEB_FOBAGE := SumFobItEmb(WorkAg->EEB_CODAGE,WorkAg->EEB_TIPCOM)
            EndIf

            // ** Caso existirem agentes com tipo de comissão diferetes a capa do processo fica em branco..
            If M->EEC_TIPCOM <> WorkAg->EEB_TIPCOM
               M->EEC_TIPCOM := " "
            Endif
            nCountAg += 1
         EndIf
         WorkAg->(DbSkip())
      EndDo

      /* Caso existir mais de um agente de comissão a refencia do agente na capa do processo
         é gravada em branco. */
      If nCountAg > 1
         M->EEC_REFAGE := ""
      Endif 

      If !lTemAgente  // Caso nenhum agente seja encontrado os valore de comissao da capa são zerados.
         M->EEC_VALCOM := 0
         M->EEC_REFAGE := ""
         M->EEC_TIPCOM := ""
         M->EEC_TIPCVL := ""         
      EndIf
   EndIf

   // ** By CAF - 29/04/2002 - 13:58 - Correção no calculo do preco I (Compatibilização 508)
   Ae100PrecoI(.t., .f.)

   // ** By JBJ - 14/12/02 - 17:20 - Gravação do campo EEC_NRINVO, caso vazio.
   If Empty(M->EEC_NRINVO)
      M->EEC_NRINVO := AvKey(AllTrim(M->EEC_PREEMB),"EEC_NRINVO")
   EndIf

   // ** By JBJ - 10/11/03 - Gravação de chave para ordenação de processos.
   If lInclui .And. EECFlags("ORD_PROC")
      M->EEC_VLNFC := AP101GetKey(OC_EM)
   EndIf

   If EECFlags("HIST_PRECALC") 
      /* Tratamentos para apuração de despesas de acordo com o cadastro de tabela de pré-calculo.
         Inclusão e alteração de processos de embarque. */
      
      //DFS - 29/11/12 - Caso não exista a variavel de memoria, cria de acordo com o campo. 
      If Type("M->EXL_TABPRE") == "U"
         M->EXL_TABPRE := CriaVar("EXL_TABPRE")
      EndIf

      Do Case
         Case !lInclui .And. !Empty(M->EXL_TABPRE)
              If !Ae104TrataValores(.t.)
                 M->EXL_TABPRE := ""
              EndIf

         Case (lInclui .And. !Empty(M->EXL_TABPRE))
              If !aE104ApuraDesp() // Apura e grava a work das despesas.
                 M->EXL_TABPRE := ""
              EndIf

         Case Empty(M->EXL_TABPRE)
              If WorkCalc->(LastRec()) <> 0
                 WorkCalc->(DbGoTop())
                 Do While WorkCalc->(!Eof())
                    aAdd(aPreCalcDeletados,WorkCalc->WK_RECNO)
                    WorkCalc->(DbDelete())
                    WorkCalc->(DbSkip())
                 EndDo
              EndIf
      End Case
   EndIf

   //JPM - 21/12/04 - 17:18 - Atualização dos campos de saldo da carta de crédito
   If lNRotinaLC /* .And. (!lIntermed .Or. cFilEx <> xFilial("EEC")) */ // Nova rotina de Carta de Crédito
      If lReplicacao
         If !Empty(M->EEC_LC_NUM)
            AAdd(aDesvinculados,{cFilEx,M->EEC_PEDREF})
         EndIf
         If EECFlags("ITENS_LC")
            WorkIp->(DbGoTop())
            While WorkIp->(!Eof())
               If !Empty(WorkIp->EE9_LC_NUM) // Se não estiver vazio o nro da lc
                  If !Empty(WorkIp->EE9_SEQ_LC) .Or.; // só considera a seq. da L/C vazia se a L/C não controlar produtos.
                     Posicione("EEL",1,cFilEx+WorkIp->EE9_LC_NUM,"EEL_CTPROD") $ cNao

                     AAdd(aItensDesv,{cFilEx,M->EEC_PEDREF,WorkIp->EE9_SEQEMB})
                  EndIf
               EndIf
               WorkIp->(DbSkip())
            EndDo
         EndIf
      EndIf

      AE107AtuLC(lInclui)
   Endif

   //JPM - Alteração em valores após o embarque
   If lDtEmba .And. lAltValPosEmb .And. !Empty(M->EEC_DTEMBA)
      
      EEC->(DbSetOrder(1))
      EEC->(DbSeek(xFilial("EEC")+M->EEC_PREEMB))
      
      aParcelas := AF200TotParc(xFilial("EEC"))
      nTotPed   := aParcelas[1]
      nPgtAdt   := aParcelas[3] //LGS-14/08/2015
      
      If nPgtAdt > 0
         AAdd(aParcAlter,{M->EEC_TOTPED - nTotPed,"101",nPgtAdt})
      Else
         AAdd(aParcAlter,{M->EEC_TOTPED - nTotPed,"101"})
      EndIf
      
      If EECFlags("FRESEGCOM")
         If Type("M->EXL_MDFR") == "C"
            EC6->(DbSetOrder(1))
            EXL->(DbSetOrder(1))
            EXL->(DbSeek(xFilial("EXL")+M->EEC_PREEMB))
            
            aDespInt := X3DIReturn()
            
            For i := 1 to Len(aDespInt)
              
               If !GetMV("MV"+SubStr(aDespInt[i][2], 4), .T.)
                  Loop
               EndIf
               
               If !EC6->(DbSeek(xFilial("EC6")+AVKey("EXPORT", "EC6_TPMODU")+AVKey(GetMV("MV"+SubStr(aDespInt[i][2], 4)), "EC6_ID_CAM")))
                  Loop
               EndIf
               AAdd(aParcAlter,{&("M->EXL_VD"+aDespInt[i][1]) -;
                                &("EXL->EXL_VD"+aDespInt[i][1]),GetMV("MV"+SubStr(aDespInt[i][2], 4))})             
            Next            
         EndIf
   
         WorkAg->(DbGoTop())
         EEB->(DbSetOrder(1))
         While WorkAg->(!EoF())
            If Left(WorkAg->EEB_TIPOAG,1) <> CD_AGC
               WorkAg->(DbSkip())
               Loop
            EndIf
            EEB->(DbSeek(xFilial()+M->EEC_PREEMB+OC_EM+WorkAg->(EEB_CODAGE+EEB_TIPOAG)+;
                         If(FieldPos("EE9_TIPCOM") > 0,WorkAg->EEB_TIPCOM,"")           ))//JPM - 02/06/05
            AAdd(aParcAlter,{WorkAg->EEB_TOTCOM - EEB->EEB_TOTCOM,;
                            If(WorkAg->EEB_TIPCOM = "1","120",If(WorkAg->EEB_TIPCOM = "2","121","122"))})
            
            WorkAg->(DbSkip())
         EndDo         
      EndIf     
   EndIf
             
   If lInclui    // By JPP - 05/08/2005 - 14:45 - Não permite Incluir processos com o mesmo Código.
      EEC->(DbSetOrder(1))
      Do While .t.
         If lIntegracao    
            If EEC->(DbSeek(xFilial("EEC")+M->EEC_PREEMB))
               AE102TelaNProc(.T.)  // Exibe Mensagem de Cancelamento da gravação no servidor
               Break
            Else
               Exit
            EndIf
         Else
            If EEC->(DbSeek(xFilial("EEC")+M->EEC_PREEMB))
               If ! AE102TelaNProc(.F.) // Exibe tela solicitando a digitação de novo codigo para o processo. 
                  Break
               EndIf
            Else
               Exit
            EndIf
         EndIf
      EndDo
   EndIf      
   
   If lIntegra
      
      If lIntEmb
   
         ///////////////////////////////////////////////////
         //Integração com Faturamento (Gravação)          //
         //Geração de Pedido de Venda a partir do Embarque// 
         ///////////////////////////////////////////////////
         If !(lBackTo .and. Ap106IsBackTo()) .or. (lConsign .and. (ValType(cTipoProc) == "C" .and. (cTipoProc == PC_BC .or. cTipoProc == PC_RC )))
            
            ////////////////////////////////////////////////
            //Realiza novas validações para verificar se o//
            //Pedido de Venda poderá ser gerado através   //
            //do Embarque (Nova Integração.)              //
            ////////////////////////////////////////////////
            If FAT3IntFat(M->EEC_PREEMB,If(lInclui,INCLUIR,ALTERAR))
            
               lRet := FAT3EmbGerPV(If(lInclui,INCLUIR,ALTERAR),"GRV")
               If !lRet
                  Break
               Endif
            EndIf
         EndIf
      EndIf
      
      //ER - 06/03/2007 - Verifica se existe Parcela de Cambio para Notas de Devolução
      If Empty(M->EEC_DTEMBA) .and. !Empty(EEC->EEC_DTEMBA)  .And.  FindFunction("FAT3VerNFDev")
         lVerNFDev := .T. //Irá verificar a Presença de NFs de Devolução
      EndIf
   EndIf
   
   If IsIntEnable("001")
      If !(lRet := EECBxFiTit())//Baixa de titulos gerados pelo faturamento no SIGAFIN e compensação dos títulos de RA
         Break
      EndIf

      If !(lRet := AE100DespPr())
         Break
      EndIf
   EndIf
      
   // ***** Grava capa do embarque ***** \\
   // Alterado por Heder M Oliveira - 2/15/2000
   // *** by CAF 16/08/2000 17:10 Problemas com o envio ao SISCOMEX 3M AE100CRIT("EEC_NPARC") //RECALCULAR VALOR DA PARCELA, ESTUDAR MAIS POSSIBILIDADES DE ALTERACAO   
   E_Grava("EEC",lInclui) 
   
   If GetMv("MV_EEC0037",,.F.)  // GFP - 08/01/2013
      If EEC->(RecLock("EEC",.F.))
         EEC->EEC_QTDEMB := M->EEC_QTDEMB
         EEC->(MsUnlock())
      EndIf
   EndIf
   
   If EEC->(FieldPos("EEC_VLRIE")) # 0 .AND. WorkIP->(FieldPos("EE9_VLRIE")) > 0 // GFP - 17/12/2015 - LRS - 21/01/2016
      If EEC->(RecLock("EEC",.F.))
         EEC->EEC_VLRIE := AE100VLRIE(2)
         EEC->(MsUnlock())
      EndIf
   EndIf
      
   // GFP - 15/01/2013
   If( ExistBlock("EECAE100") , ExecBlock("EECAE100",.F.,.F.,{"GRV_CPOS_CUSTOM"}) , )	   

   // Gravacao dos campos memo ...
   If !lInclui // Alteracao - registros excluir
      MSMM(M->EEC_CODMAR,,,,EXCMEMO)
      MSMM(M->EEC_DSCGEN,,,,EXCMEMO)
      MSMM(M->EEC_CODOBP,,,,EXCMEMO)
      MSMM(M->EEC_CODMEM,,,,EXCMEMO)
      If EEC->(FieldPos("EEC_INFCOF")) # 0 //LGS-12/11/2015
         MSMM(M->EEC_INFCOF,,,,EXCMEMO)
      EndIf
   Endif

   MSMM(,AVSX3("EEC_MARCAC",AV_TAMANHO),,M->EEC_MARCAC,INCMEMO,,,"EEC","EEC_CODMAR")
   MSMM(,AVSX3("EEC_GENERI",AV_TAMANHO),,M->EEC_GENERI,INCMEMO,,,"EEC","EEC_DSCGEN")
   MSMM(,AVSX3("EEC_OBSPED",AV_TAMANHO),,M->EEC_OBSPED,INCMEMO,,,"EEC","EEC_CODOBP")
   MSMM(,AVSX3("EEC_OBS",AV_TAMANHO),,M->EEC_OBS,INCMEMO,,,"EEC","EEC_CODMEM")
   If EEC->(FieldPos("EEC_INFGER")) # 0  // GFP - 28/05/2014
      MSMM(,AVSX3("EEC_VMINGE",AV_TAMANHO),,M->EEC_VMINGE,INCMEMO,,,"EEC","EEC_INFGER")
   EndIf
   If EEC->(FieldPos("EEC_INFCOF")) # 0 //LGS-30/10/2015
      If Type("EEC_VMDCOF") == "U"
         M->EEC_VMDCOF := ""
      EndIf
      MSMM(,AVSX3("EEC_VMDCOF",AV_TAMANHO),,M->EEC_VMDCOF,INCMEMO,,,"EEC","EEC_INFCOF")
   EndIf
   // ***** ////////////////////// ***** \\

   // ***** Gravacao das Despesas/Agentes/Instituicoes/NFs ***** \\
   // BAK - Tratamento para Roolback
   lRet := AP100DSGrava(.F.,OC_EM,lIntegracao)
   If Valtype(lRet) == "L" .And. !lRet  // GRAVAR EET  // GFP - 15/01/2013
      Break
   EndIf

   AP100AGGrava(.F.,OC_EM,lIntegracao)  // GRAVAR EEB
   AP100INSGrava(.F.,OC_EM,lIntegracao) // GRAVAR EEJ
   AP100NoGrv(.F.,OC_EM,lIntegracao)    // GRAVAR EEN
   AE101Grava(.F.,aNFDeletados,lIntegracao)// GRAVAR EEM AWR Sexta Feira 13/08/1999 
   
   /////////////////////////////////////////
   //ER - 14/11/2008                      //
   //Gravação das Notas Fiscais de Remessa//
   /////////////////////////////////////////
//   If lNfRemessa
   If Type("lNFRemessa") == "L" .And. lNfRemessa
      AE110GravaNfRem(aNfRemDeletados)
   EndIf

   If EECFlags("INVOICE")  // ** By OMJ - 17/06/05 - Manutenção de Invoice.
      AE108InvGrv(.F.,"CAPA"   ,lIntegracao)    // GRAVAR EXP
      AE108InvGrv(.F.,"DETALHE",lIntegracao)    // GRAVAR EXR
   EndIf
   
   //If lConsign //LGS-18/08/2015-Retirado validação se processo é consignação ou não.
      If Empty(M->EEC_TIPO) .Or. M->EEC_TIPO $ (PC_RC+PC_BC+PC_VR+PC_VB)
         //RMD - 04/05/06 - Atualiza a tabela de produtos estocados em consignação.
         Ae108AtuEstoque(nSelecao, M->EEC_TIPO)
         If M->EEC_TIPO $ (PC_VR+PC_VB)
            //RMD - 11/05/06 - Grava tabela de vinculação entre o embarque e os armazéns
            Ae108CSGrava()
         EndIf
      EndIf
   //EndIf
   If EECFlags("CAFE") .And. (Type("cStatus") <> "C" .Or. !(cStatus $ ST_WI+ST_WO+ST_WN+ST_WR+ST_WA))
      Ae108WkOIC(.T.,"EXZ") //Grava tabelas referentes a Manutenção de OIC´s
      Ae108WkOIC(.T.,"EY2")
      Ae109GrvArm()//Grava Tabela de armazens de café
   EndIf
//WFS - 14/01/09
//   If lItFabric  // By JPP - 14/11/2007 - 14:00
   If Type ("lItFabric") == "L" .And. lItFabric
      AE109WKEYU(.T.,"EYU")
   EndIf
   
   //TRP - 17/02/2009 - Gravação dos insumos do produto exportado.
   If Type ("lDrawSC") == "L" .and. lDrawSC
      AE100GrvInsumos()   
   Endif
   //TRP - 29/1010 - Gravacão de Notas Fiscais
   If ChkFile("EWI")
       AE109WKEWI(.T.,"EWI")
   Endif 
   If lOkYS_PREEMB
      AE100CCGrv(.F.)          // GRAVAR SYS
   EndIf
   
   If ExistBlock("EECAE100") //ER - 06/10/2006 
      ExecBlock("EECAE100",.F.,.F.,"PE_GRAVA")
   EndIf

   If !lIntegracao
      // ** By JBJ - 12/08/2002 - 17:19
      // ** Grava os dados da agenda... (EXB)
      IF Select("WorkDoc") > 0 .And. Select("EXB") > 0
         If WorkDoc->(LastRec()) <> 0
            Ap100DocGrava(.f.,OC_EM) // Gravar EXB
         Else
            // ** Carrega os documentos obrigatorios para o importador ...
            AddTarefa(Posicione("SA1",1,xFilial("SA1")+M->EEC_IMPORT+M->EEC_IMLOJA,"A1_PAIS"),M->EEC_IMPORT+M->EEC_IMLOJA,.f.)
            If WorkDoc->(LastRec()) <> 0
               Ap100DocGrava(.f.,OC_EM)
            EndIf
         EndIf
      Endif
   EndIf

   // ***** Exclui embalagens ***** \\
   IF !GetMv("MV_AVG0005") // Deixar de gravar embalagens ? 
      EEK->(dbSetOrder(2))
      IF EEK->(dbSeek(xFilial()+OC_EM+M->EEC_PREEMB))
         While ! EEK->(Eof()) .And. EEK->EEK_FILIAL == xFilial("EEK") .And.;
               EEK->EEK_TIPO == OC_EM .And. EEK->EEK_PEDIDO == M->EEC_PREEMB                                       
            EEK->(RecLock("EEK",.F.))
            EEK->(dbDelete())
            EEK->(MSUnlock())

            EEK->(dbSkip())
         Enddo
      Endif
   Endif
   // ***** ///////////////// ***** \\

   If EECFlags("COMPLE_EMB")
      Ae106Grava(lInclui)
   EndIf

   If EECFlags("HIST_PRECALC")
      AP100PreCalcGrv(.f.,OC_EM)
   EndIf

   // ***** Gravacao dos itens embarcados/embalagens ***** \\
// IF lIntegra //AWR - 29/09/2005 - foi para depois do WHILE
//    AE100DelEEM()
// Endif
   aNFApaga :={}//AWR - 29/09/2005
   
   If(lIntDraw .and. lOkEE9_ATO , ED3->(dbSetOrder(2)) ,)
   WorkIP->(dbGoTop())
 
   While ! WorkIP->(EOF())
      
      If !Empty(WorkIP->WP_FLAG)
         If WorkIP->WP_RECNO <> 0
            //ER - 06/03/2007 - Verifica a Existencia de NFs de Devolução
            If lIntegra
               If lVerNFDev
                  aOrdEE8 := SaveOrd({"EE8","EE7","SC5"})  // GFP - 30/09/2014
               
                  EE8->(DbSetOrder(1))
                  If EE8->(DbSeek(xFilial("EE8")+WorkIp->EE9_PEDIDO+WorkIp->EE9_SEQUEN))
                     cFatIt := EE8->EE8_FATIT           
                  EndIf
               
                  nQtdDev := FAT3VerNFDev(M->EEC_PREEMB,WorkIp->EE9_NF,WorkIp->EE9_SERIE,cFatIt)
               
                  If nQtdDev > 0
                     WorkIp->EE9_SLDINI := WorkIp->EE9_SLDINI - nQtdDev //Qtde da NF de Saída - Qtde da NF de Devolução 

                     WorkIp->EE9_PSLQTO := WorkIp->EE9_SLDINI*WorkIp->EE9_PSLQUN //Peso Liquido Total
                     WorkIp->EE9_PSBRTO := WorkIp->EE9_SLDINI*WorkIp->EE9_PSBRUN //Peso Bruto Total                     
                     
                     //Apaga o Saldo do item do Pedido
                     If EE8->(DbSeek(xFilial("EE8")+WorkIp->EE9_PEDIDO+WorkIp->EE9_SEQUEN))
                        EE8->(RecLock("EE8",.F.))
                        EE8->EE8_SLDATU := EE8->EE8_SLDATU - nQtdDev
                        EE8->(MsUnlock())
                     EndIf
               
                  EndIf
            
                  RestOrd(aOrdEE8)
               EndIf
               /* RMD - 24/02/15 - Removido pois estava incoerente.
               If lSelNotFat .AND. (Empty(WorkIP->EE9_NF) .OR. Empty(WorkIP->EE9_SERIE))  // GFP - 30/09/2014
                  EE7->(DbSetOrder(1))  //EE7_FILIAL+EE7_PEDIDO
                  EE7->(DbSeek(xFilial("EE7")+WorkIp->EE9_PEDIDO))
                  SC5->(DbSetOrder(1))  // C5_FILIAL+C5_NUM
                  If SC5->(DbSeek(xFilial("SC5")+EE7->EE7_PEDFAT))
                     WorkIP->EE9_NF := SC5->C5_NOTA
                     WorkIP->EE9_SERIE := SC5->C5_SERIE
                  EndIf
               EndIf
               */
            EndIf
         EndIf
      EndIf

      /* aOrdSF2 := SaveOrd({"SF2"}) 
      IF GetMv("MV_AVG0067",,.F.) .AND. IsIntFat()/*GetMV("MV_EECFAT",,.F.)*/ //MCF - 21/10/2015 - Alterado para IsIntFat() para validação de  
         /*SF2->(dbSetOrder(1))                                                 //processos diferenciados (Back to Back, Remessa, etc.)
         IF SF2->(dbSeek(xFilial("SF2")+AvKey(WorkIp->EE9_NF,"F2_DOC")+AvKey(WorkIP->EE9_SERIE,"F2_SERIE")))
            WorkIp->EE9_PSLQTO := SF2->F2_PLIQUI
            WorkIp->EE9_PSBRTO := SF2->F2_PBRUTO
         EndIF
      EndIF
      RestOrd(aOrdSF2) */
	  
      If !lIntegracao
         IncProc()
      Else
         //LRL 11/03/05-----------------------------------------------
         If (WorkIp->EE9_SLDINI % WorkIp->EE9_QE) != 0
             WorkIp->EE9_QTDEM1 := Int(WorkIp->EE9_SLDINI /WorkIp->EE9_QE)+1
         Else
             WorkIp->EE9_QTDEM1 := Int(WorkIp->EE9_SLDINI/WorkIp->EE9_QE)
         Endif
            Ap101CalcPsBr(OC_EM,.T.,lLibPes) 
            nPesoBru+= WorkIp->EE9_PSBRTO
            nPesoLiq+= WorkIp->EE9_PSLQTO
         //-----------------------------------------------LRL 11/03/05
      EndIf
      
      nTotPesoBrt += WorkIp->EE9_PSBRTO 
                     
      IF (nProc:=aScan(aProcs,{|x| x[1] == WorkIP->EE9_PEDIDO})) == 0
         aAdd(aProcs, {WorkIP->EE9_PEDIDO,0})
         nProc := Len(aProcs)
      Endif

      IF EMPTY(WorkIP->WP_FLAG)
         IF WorkIP->WP_RECNO != 0
            // Desmarcou ...
            IF aProcs[nProc][2] == 0 .Or. aProcs[nProc][2] == 2
               aProcs[nProc][2] := 3
            Endif
            
            // *** CAF 07/06/2000 11:02
            IF lIntegra
               
               //////////////////////////////////////////////////////////////////////////////
               //ER - 04/12/2008                                                           //
               //Grava o Filtro da tabela EE7, para que filtros customizados não interfirem//
               //na busca da tabela.                                                       //
               //////////////////////////////////////////////////////////////////////////////
               cOldFilter := EE7->(dbFilter())
               bOldFilter := &("{|| "+if(Empty(cOldFilter),".T.",cOldFilter)+" }")
         
               ////////////////////////////
               //Apaga o filtro existente//
               ////////////////////////////
               If !Empty(cOldFilter)
                  EE7->(DbClearFilter()) 
               EndIf
               
               EE7->(DBSETORDER(1))
               EE7->(DBSEEK(XFILIAL("EE7")+WORKIP->EE9_PEDIDO))
               IF (EE7->(FIELDPOS("EE7_GPV")) = 0 .OR. EE7->EE7_GPV $ cSIM )
                  AE100GrvItSD2(WorkIP->EE9_PEDIDO,WorkIP->EE9_SEQUEN," ",WorkIP->EE9_NF,WorkIP->EE9_SERIE)
               ENDIF
               
               /////////////////////
               //Restaura o filtro//
               /////////////////////
               If !Empty(cOldFilter)
                  EE7->(dbSetFilter(bOldFilter,cOldFilter))
               Endif
         
            Endif
            
            EE9->(DBGOTO(WorkIP->WP_RECNO))
            
            //AADD(aNFApaga,AvKey(EE9->EE9_NF,"EEM_NRNF")+AvKey(EE9->EE9_SERIE,"EEM_SERIE")) nopado por WFS em 21/09/09
            AADD(aNFApaga,AvKey(EE9->EE9_NF,"EEM_NRNF")+AvKey(EE9->EE9_SERIE,"EEM_SERIE") + EEM->(Ap101FilNf()))
            If lIntDraw .and. lOkEE9_ATO .and. !Empty(EE9->EE9_ATOCON) .and. !Empty(EE9->EE9_SEQED3)
               ED3->(dbSeek(cFilED3+EE9->EE9_ATOCON+EE9->EE9_SEQED3))
               If !ED3->( IsLocked() )
                  ED3->(RECLOCK("ED3",.F.))
               EndIf
               ED3->ED3_SALDO += EE9->EE9_QT_AC
               ED3->ED3_SALNCM += AVTransUnid(ED3->ED3_UMPROD,ED3->ED3_UMNCM,ED3->ED3_PROD,EE9->EE9_QT_AC)
               If(M->EEC_COBCAM=="1",ED3->ED3_SAL_CO+=EE9->EE9_VL_AC,ED3->ED3_SAL_SE+=EE9->EE9_VL_AC)
               
               If EE9->(FieldPos("EE9_VLSCOB")) > 0
                  ED3->ED3_SAL_SE+=EE9->EE9_VLSCOB
               EndIf
               
               //WFS 18/12/08 - 076773
               If ExistBlock("EECAE100")
                  ExecBlock("EECAE100",.F.,.F.,"AE100GRAVA_SLD_ED3")
               EndIf
               ED3->(msUnlock()) 
               Ae101DelEDD() //AOM - 15/04/2010
            EndIf
            MSMM(EE9->EE9_DESC,,,,EXCMEMO)
            EE9->(RecLock("EE9",.F.))    
            nQtde := EE9->EE9_SLDINI
            EE9->(dbDelete())
            EE9->(MSUnlock())

            If lIntegra .And. nQtde == 0 .And. !lChkResFat
               If AEFatSaldo(EE9->EE9_PEDIDO,EE9->EE9_SEQUEN) // TLM 31/01/2008 Verifica se a quantidade embarcada do item é igual a liberada pelo faturamento 
                  If !lAuto
                     Do Case // SVG 26/08/08 1 exibe a mensagem , 2 Não exibe e elimina , 3 Não exibe e não elimina
                        Case GetMv("MV_AVG0169") == "1"
                           lElimResFat := MsgYesNo(STR0193, STR0035)//"Deseja eliminar os resíduos de todos os pedidos de venda associados ao embarque?"###"Atenção"
                        Case GetMv("MV_AVG0169") == "2"
                           lElimResFat := .T.
                        Case GetMv("MV_AVG0169") == "3"
                           lElimResFat := .F.
                     EndCase  
                       //lElimResFat := MsgYesNo(STR0193, STR0035)//"Deseja eliminar os resíduos de todos os pedidos de venda associados ao embarque?"###"Atenção"
                     lChkResFat  := .T.
                  Else
                     lElimResFat := .T.
                  EndIf
               EndIf
            EndIf
            AE100Saldo(WorkIP->EE9_PEDIDO,WorkIP->EE9_SEQUEN,nQtde,.T., lElimResFat,WorkIp->EE9_COD_I)
         Endif
   
         If Type("lConsolida") == "L" .And. lConsolida .And. !lIntegra //JPM - 10/11/05
            WorkGrp->(DbSeek(WorkIp->(Ap104SeqIt()))) // Se o item não estiver marcado, mas o grupo estiver, então, atualiza o saldo, pois o usuário pode ter liquidado o saldo
            While WorkGrp->(!EoF()) .And. WorkIp->(Ap104SeqIt()) == WorkGrp->(EE9_PEDIDO+EE9_ORIGEM)
               If WorkGrp->&(cConsolida) == WorkIp->&(cConsolida) .And. WorkGrp->WP_FLAG <> "N"
                  EE8->(DbSeek(xFilial("EE8")+WorkIp->(EE9_PEDIDO+EE9_SEQUEN))) //posiciona no item de pedido correspondente
                  EE8->(RecLock("EE8",.f.))
                  EE8->EE8_SLDATU := WorkIp->WP_SLDATU
                  EE8->(MsUnlock())
                  Exit
               EndIf
               WorkGrp->(DbSkip())
            EndDo
         EndIf
         
/*         If EECFlags("ESTUFAGEM") .And. !Empty(WorkIp->EE9_SEQEMB) //WFS 13/01/2010
            Ae110ExcItNE(M->EEC_PREE MB, WorkIp->EE9_SEQEMB)
         EndIf  */

         WorkIP->(dbSkip())
         Loop
      Endif

      IF !GetMv("MV_AVG0004 ",,.F.) //LRS - 1/10/2014 se a conferencia de peso estiver ativa não atualizar com o pso da EE9
         If EEC->(Islocked())
            EEC->EEC_PESBRU  := IF (nTotPesoBrt <> M->EEC_PESBRU, nTotPesoBrt, M->EEC_PESBRU) //WorkIp->EE9_PSBRTO    //LGS-19/03/2015
         Else
            Reclock("EEC",.F.) //MCF - 24/02/2014
            EEC->EEC_PESBRU  := IF (nTotPesoBrt <> M->EEC_PESBRU, nTotPesoBrt, M->EEC_PESBRU) //WorkIp->EE9_PSBRTO    //LGS-19/03/2015
            EEC->(Msunlock())
         EndIf
      EndIF
      
      If lOkYS_PREEMB .and. lOkEE9_CC
         //Prepara Array p/ SYS
         cInvoice := EEC->EEC_NRINVO
         cForn    := WorkIP->EE9_FORN
         cMoedaFob:= EEC->EEC_MOEDA
         //nTaxaFob := BuscaTaxa(cMoedaFob,dDataBase,.T.,.F.,.T.)
         cCCAux   := WorkIP->EE9_CC

         Ind:= ASCAN(a_CC,{|Tab|Tab[1]+Tab[2]+Tab[3] == cCCAux+cForn+cMoedaFob})
         IF Ind == 0
            AADD(a_CC,{cCCAux,cForn,cMoedaFob,WorkIP->EE9_SLDINI*WorkIP->EE9_PRECO,"H"})  //Alcir Alves - 08-11-05 - inclusão da posição 5 com o tipo de rateio
         ELSE
            a_CC[Ind,4]+=WorkIP->EE9_SLDINI*WorkIP->EE9_PRECO
         ENDIF

         nTotalR+=WorkIP->EE9_SLDINI*WorkIP->EE9_PRECO
      EndIf

      If WorkIP->WP_RECNO <> 0

         IF aProcs[nProc][2] == 0         
            aProcs[nProc][2] := 2
         Endif

         EE9->(dbGoTo(WorkIP->WP_RECNO))

         RecLock("EE9", .F.)

         If lIntDraw .and. lOkEE9_ATO
            SaldosED3(.F.)
         EndIf
       
         /*
         Atualização do saldo no pedido.
         Autor : Alexsander Martins dos Santos
         Date e Hora : 02/08/2004 às 11:49.
         */
         /*
         EE8->(dbSeek(xFilial()+WorkIP->(EE9_PEDIDO+EE9_SEQUEN)))

         RecLock("EE8", .F.)
         EE8->EE8_SLDATU += EE9->EE9_SLDINI
         */
         
         // ** by jbj - 25/05/05 - Geração de log para documentar histórico de atualização de saldo do preço.
         If !lConsolida
            If EE8->(dbSeek(xFilial()+WorkIP->(EE9_PEDIDO+EE9_SEQUEN)))
               RecLock("EE8", .F.)
               EE8->EE8_SLDATU += EE9->EE9_SLDINI
               EE8->(MsUnLock())
            Else
               EECMsg(STR0214+AllTrim(WorkIp->EE9_SEQEMB)+"'."+ENTER+; //STR0214	"O saldo do pedido não foi atualizado corretamente para o item: '"
                      STR0215,STR0035) //STR0215	"Enviar o arquivo saldo.log para a Trade-Easy"//STR0035	"Atenção"
               Ae100LogSaldo(lInclui)
            EndIf
         EndIf
      Else

         // IF aProcs[nProc][2] != 2
         aProcs[nProc][2] := 1
         // Endif
         RecLock("EE9",.T.)  // bloquear e incluir registro vazio
         If lIntDraw .and. lOkEE9_ATO
            SaldosED3(.T.)
         EndIf

      Endif

      If EECFlags("ESTUFAGEM") .And. Type("aAtuEstufagem") == "A"
         If (nPos := aScan(aAtuEstufagem, WorkIp->EE9_SEQEMB)) > 0 .And. WorkIp->EE9_SLDINI == EE9->EE9_SLDINI
            aDel(aAtuEstufagem, nPos)
            aSize(aAtuEstufagem, Len(aAtuEstufagem) - 1)
         EndIf
      EndIf

      AVReplace("WorkIP","EE9")

      EE9->EE9_FILIAL  := xFilial("EE9")
      EE9->EE9_PREEMB  := M->EEC_PREEMB
      If lIntDraw .and. lOkEE9_ATO
         EE9->EE9_FASEDR  := If(Empty(EE9->EE9_ATOCON), "" , "2")
      EndIf

      If !EECFlags("COMISSAO")
         // ** By JBJ - 01/04/2002 - 16:59  Impede comissao maior que 100%
         If M->EEC_TIPCVL = "1" .Or. M->EEC_TIPCVL = "2"
            EE9->EE9_PERCOM := If(nTotComis>99.99,99.99,Round(nTotComis,AVSX3("EE9_PERCOM",AV_DECIMAL)))
         EndIf
      EndIf

      if WorkIP->WP_RECNO # 0
         // *** Alteracao de campo memo
         ///MSMM(EE9->EE9_DESC,,,,EXCMEMO)
         ///EE9->(MSMM(EE9->EE9_DESC,AVSX3("EE9_VM_DES")[AV_TAMANHO],,WORKIP->EE9_VM_DES,INCMEMO,,,"EE9","EE9_DESC"))
         FOR I := 1 TO LEN(aMEMOITEM)
             IF EE9->(FIELDPOS(aMEMOITEM[I,1])) > 0
                MSMM(EE9->&(aMEMOITEM[I,1]),,,,EXCMEMO)
                EE9->(MSMM(EE9->&(aMEMOITEM[I,1]),AVSX3(aMEMOITEM[I,2],AV_TAMANHO),,WORKIP->&(aMEMOITEM[I,2]),INCMEMO,,,"EE9",aMEMOITEM[I,1]))
             ENDIF
         NEXT
      Else
         // *** Inclusao de campo memo
         ///EE9->(MSMM(,AVSX3("EE9_VM_DES")[AV_TAMANHO],,WORKIP->EE9_VM_DES,INCMEMO,,,"EE9","EE9_DESC"))
         FOR I := 1 TO LEN(aMEMOITEM) 
             IF EE9->(FIELDPOS(aMEMOITEM[I,1])) > 0 //.AND. EE9->(FIELDPOS(aMEMOITEM[I,2])) > 0 //LRS - 12/05/2015 - Nopado para não gerar mais erro ao deletar o embarque, e a descrição do produto sumir no ped. exp.
                EE9->(MSMM(,AVSX3(aMEMOITEM[I,2],AV_TAMANHO),,WORKIP->&(aMEMOITEM[I,2]),INCMEMO,,,"EE9",aMEMOITEM[I,1]))
             ENDIF
         NEXT
      EndIf
           
      EE9->(MsUnlock())
      
      If lIntegra .And. WorkIP->WP_SLDATU == 0 .And. !lChkResFat  
          If AEFatSaldo(EE9->EE9_PEDIDO,EE9->EE9_SEQUEN) // TLM 31/01/2008 Verifica se a quantidade embarcada do item é igual a liberada pelo faturamento 
             If !lAuto
                Do Case// SVG 26/08/08 1 exibe a mensagem , 2 Não exibe e elimina , 3 Não exibe e não elimina
                   Case GetMv("MV_AVG0169") == "1"
                      lElimResFat := MsgYesNo(STR0193, STR0035)//"Deseja eliminar os resíduos de todos os pedidos de venda associados ao embarque?"###"Atenção"
                   Case GetMv("MV_AVG0169") == "2"
                      lElimResFat := .T.
                   Case GetMv("MV_AVG0169") == "3" 
                      lElimResFat := .F.
                EndCase
                //lElimResFat := MsgYesNo(STR0193, STR0035)//"Deseja eliminar os resíduos de todos os pedidos de venda associados ao embarque?"###"Atenção"
                lChkResFat  := .T.
             Else
                lElimResFat := .T.
             EndIf
         EndIf
      EndIf   
      // Atualiza saldo no EE8
      If !lConsolida
         AE100Saldo(WorkIP->EE9_PEDIDO,WorkIP->EE9_SEQUEN,WorkIP->WP_SLDATU,, lElimResFat,WorkIp->EE9_COD_I)
      Else
         If nSelecao == INCLUIR
            AE100Saldo(WorkIP->EE9_PEDIDO,WorkIP->EE9_SEQUEN,WorkIp->EE9_SLDINI*-1, .T., lElimResFat,WorkIP->EE9_COD_I)
         Else
            AE100Saldo(WorkIP->EE9_PEDIDO,WorkIP->EE9_SEQUEN,If(WorkIp->WP_OLDINI > 0, WorkIp->WP_OLDINI - WorkIp->EE9_SLDINI, WorkIp->EE9_SLDINI*-1), .T., lElimResFat,WorkIP->EE9_COD_I)
         EndIf
      EndIf
         
      // *** CAF 07/06/2000 11:02
      IF lIntegra
         
         //////////////////////////////////////////////////////////////////////////////
         //ER - 04/12/2008                                                           //
         //Grava o Filtro da tabela EE7, para que filtros customizados não interfirem//
         //na busca da tabela.                                                       //
         //////////////////////////////////////////////////////////////////////////////
         cOldFilter := EE7->(dbFilter())
         bOldFilter := &("{|| "+if(Empty(cOldFilter),".T.",cOldFilter)+" }")
         
         ////////////////////////////
         //Apaga o filtro existente//
         ////////////////////////////
         If !Empty(cOldFilter)
            EE7->(DbClearFilter()) 
         EndIf

         EE7->(DBSETORDER(1))
         EE7->(DBSEEK(XFILIAL("EE7")+WORKIP->EE9_PEDIDO))
         IF EE7->(FIELDPOS("EE7_GPV")) = 0 .OR. EE7->EE7_GPV $ cSIM
            AE100GrvItSD2(WorkIP->EE9_PEDIDO,WorkIP->EE9_SEQUEN,M->EEC_PREEMB,WorkIP->EE9_NF,WorkIP->EE9_SERIE,WorkIp->(Ap101FilNf()))
            If (WorkIP->WP_RECNO = 0 ;//AWR - 29/09/2005 - Só inclui NF
                .AND. !(lSelNotFat .and. Empty(WorkIP->EE9_NF) .and. Empty(WorkIP->EE9_SERIE))) ;// FJH 11/10/05 Evita que sejam gravados no EEM registros sem Num. da Nota (MV_AVG0067 == .T.)
                .OR. lNFCompara // Grava o EEM e EES se o botão de comparação de notas for utilizado
               AE100GrvEEM(WorkIP->EE9_PEDIDO,WorkIP->EE9_SEQUEN,WorkIP->EE9_NF,WorkIP->EE9_SERIE,WorkIp->(Ap101FilNf()))
            ENDIF
         ENDIF
         
         /////////////////////
         //Restaura o filtro//
         /////////////////////
         If !Empty(cOldFilter)
            EE7->(dbSetFilter(bOldFilter,cOldFilter))
         Endif

      ElseIf WorkIP->(FieldPos("EE9_NF")) > 0 .And. WorkIP->(FieldPos("EE9_SERIE")) > 0  .And. AvFlags("NFS_DESVINC") // BAK - 18/05/2012
         //FSM - 17/01/2012 - Tratamento para gravar os campos EEM-PREEMB e EES_PREEMB
         AE100EEMGrv(WorkIP->EE9_PEDIDO,WorkIP->EE9_SEQUEN,WorkIP->EE9_NF,WorkIP->EE9_SERIE)
         
      Endif

      IF !GetMv("MV_AVG0005") // Deixar de gravar embalagens ? 
         AE100GrvEmb()
      Endif

      /*
      Recalculo de Cubagem através dos itens.
      Autor: Alexsander Martins dos Santos
      Data e Hora: 15/07/2004 às 09:58.
      */
      If lITCubagem
         nITCubagem += AP100Cubagem(.T., "IQ")
      EndIf
      //Final da rotina.
      
      If EECFlags("ESTUFAGEM")
         //RMD - 01/06/09 - Atualização do peso do item na relação de estufagem.
         AtuPesItEstuf()
         If WorkIp->WP_RECNO == 0
            Ae110AddItNE(M->EEC_PREEMB, WorkIp->(EE9_SEQEMB))
         EndIf
      EndIf

      If ExistBlock("EECAE100")
         ExecBlock("EECAE100", .F., .F., {"PE_GRV_EE9"})
      EndIf

      WorkIP->(DBSKIP())

   Enddo

   If EECFlags("ESTUFAGEM") .And. Type("aAtuEstufagem") == "A"
      //RMD - 01/06/09 - Recalcula os totais da estufagem, com os pesos atualizados.
      AtuPesEstuf()          
      For nInc := 1 To Len(aAtuEstufagem)
         Ae110RmItem(M->EEC_PREEMB, aAtuEstufagem[nInc])
         Ae110AddItNE(M->EEC_PREEMB, aAtuEstufagem[nInc])
      Next
   EndIf
      
   //ER - 27/02/2008 - Gravação do Custo Realizado, rateado por Item.
    ChkFile("EYW")
   If Select("EYW") > 0
      Ae109GrvCusto()
   EndIf
   
   IF lIntegra //AWR - 03/10/2005
      AE100DelEEM(aNFApaga)
   Endif
   
   //LRL-11/03/05----------------------------------------------
   If lIntegracao
      RecLock("EEC",.F.)
      EEC->EEC_PESLIQ := nPesoLiq
      EEC->EEC_PESBRU := nPesoBru

      If !Empty(EEC->EEC_DTEMBA)
         EEC->EEC_STATUS := ST_EM
         EEC->EEC_FIM_PE := dDataBase
      ElseIf Empty(EEC->EEC_DTEMBA) .And. EEC->EEC_STATUS=ST_EM
         EEC->EEC_STATUS := ST_AE
         EEC->EEC_FIM_PE := AVCTOD("")
      EndIf
      DSCSITEE7(.T.,OC_EM)

      EEC->(MsUnlock())
      AE100PrecoI(.T., .F.)
   EndIf
   //----------------------------------------------LRL-11/03/05
   //WFS (IF MV_AVG0010 == .T.) - 14/10/2008   
   If lITCubagem
      M->EEC_CUBAGE := nITCubagem
   EndIf
   
   If(lIntDraw .and. lOkEE9_ATO, ED3->(dbSetOrder(1)) ,)

   If lOkYS_PREEMB
      AE100CCGrv(.T.) //Grava SYS
   EndIf
   

   //WFS - Gravação do campo E1_HIST do título da NF
   If IsIntEnable("001") .And. IsIntFat()

      aTit:= AClone(INT101BuscaTit("WORKIP"))

      For nCont:= 1 To Len(aTit)

         SE1->(DbSetOrder(1))//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
               
         //E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, RecNo
         If SE1->(DBSeek(xFilial() + AvKey(aTit[nCont][1], "E1_PREFIXO") + AvKey(aTit[nCont][2], "E1_NUM") + ;
            AvKey(aTit[nCont][3], "E1_PARCELA") + AvKey(aTit[nCont][4], "E1_TIPO")))
            
            If Empty(SE1->E1_HIST)            
               SE1->(RecLock("SE1", .F.))
               SE1->E1_HIST:= 'Emb.:' + EEC->EEC_PREEMB
               SE1->(MsUnlock())
            EndIf
         EndIf

      Next      

   EndIF

   If lIntDraw .and. lExistEDD .and. Select("WorkAnt") <> 0
      nOrdEE9 := EE9->(IndexOrd())
      EE9->(dbSetOrder(2))
      dbSelectArea("WorkAnt")
      WorkAnt->(dbGoTop())
      Do While !WorkAnt->(EOF())
         EDD->(dbGoTo(WorkAnt->EDD_REC))
         If !(EDD->(BOF()) .or. EDD->(EOF())) //GFC - 09/12/04   
            //AOM - 19/12/2011
            IF AvFlags("SEQMI") .AND. Empty(EDD->EDD_HAWB)
               ED4->(dbSetOrder(8))  //ED4_AC+ ED4_SEQMI
               cSeqEDD := AvKey(WorkAnt->EDD_SEQMI,"ED4_SEQMI")
            ELSE
               ED4->(DbSetOrder(2))  //ED4_AC+ ED4_SEQSIS
               cSeqEDD := AvKey(WorkAnt->EDD_SEQSII,"ED4_SEQSIS")
            ENDIF
            //AOM - 29/09/10
            If ED4->(DbSeek(xFilial("ED4") + AvKey(EDD->EDD_AC,"ED4_AC") + cSeqEDD))
               If ED4->(RecLock("ED4",.F.))
                  If ED4->(FieldPos("ED4_SNCMEX")) > 0  .And. ED4->(FieldPos("ED4_SQTDEX")) > 0 .And. (!Empty(WorkAnt->EDD_PREEMB) .Or. !Empty(WorkAnt->EDD_PEDIDO))
                     If !Empty(EDD->EDD_PREEMB) .Or. !Empty(EDD->EDD_PEDIDO)
                        ED4->ED4_SNCMEX += ((EDD->EDD_QTD * ED4->ED4_QTDNCM/ED4->ED4_QTDCAL) - (WorkAnt->EDD_QTD * ED4->ED4_QTDNCM/ED4->ED4_QTDCAL))
                        ED4->ED4_SQTDEX +=  (EDD->EDD_QTD - WorkAnt->EDD_QTD)
                     Else
                        ED4->ED4_SNCMEX -= WorkAnt->EDD_QTD * ED4->ED4_QTDNCM/ED4->ED4_QTDCAL
                        ED4->ED4_SQTDEX -= WorkAnt->EDD_QTD
                     EndIf
                  EndIf  
               ED4->(MsUnlock())
               EndIf
            EndIf
            
            
            EDD->(RecLock("EDD",.F.))
            FOR xi := 1 TO FCount()
               cCampo := FIELDNAME(xi)
               If EDD->(FieldPos(cCampo)) # 0
                  EDD->&(cCampo) := WorkAnt->&(cCampo)
               EndIf
            NEXT xi
            EDD->(msUnlock())
            If EDD->EDD_QTD < 0
               AELogAnt()
            EndIf
         Else
            EDD->(RecLock("EDD",.T.))
            EDD->EDD_FILIAL := xFilial("EDD")
            FOR xi := 1 TO FCount()
               cCampo := FIELDNAME(xi)
               If EDD->(FieldPos(cCampo)) # 0
                  EDD->&(cCampo) := WorkAnt->&(cCampo)
               EndIf
            NEXT xi
            
            //AOM - 19/12/2011
            IF AvFlags("SEQMI") .AND. Empty(EDD->EDD_HAWB)
               ED4->(DbSetOrder(8)) //ED4_AC+ ED4_SEQMI 
               cSeqEDD := AvKey(WorkAnt->EDD_SEQMI,"ED4_SEQMI")
            ELSE
               ED4->(dbSetOrder(2))  //ED4_AC+ ED4_SEQSIS
               cSeqEDD := AvKey(WorkAnt->EDD_SEQSII,"ED4_SEQSIS")
            ENDIF 
            //AOM - 29/09/10
            If ED4->(DbSeek(xFilial("ED4") + AvKey(EDD->EDD_AC,"ED4_AC") + cSeqEDD ))
               If ED4->(RecLock("ED4",.F.))
                  If ED4->(FieldPos("ED4_SNCMEX")) > 0  .And. ED4->(FieldPos("ED4_SQTDEX")) > 0 .And. (!Empty(EDD->EDD_PREEMB) .Or. !Empty(EDD->EDD_PEDIDO))
                     ED4->ED4_SNCMEX -= EDD->EDD_QTD * ED4->ED4_QTDNCM/ED4->ED4_QTDCAL
                     ED4->ED4_SQTDEX -= EDD->EDD_QTD
                  EndIf
               ED4->(MsUnlock())
               EndIf
            EndIf
            
            EDD->(msUnlock())
            If EDD->EDD_QTD < 0
               AELogAnt()
            EndIf
         EndIf
         WorkAnt->(dbSkip())
      EndDo
      EE9->(dbSetOrder(nOrdEE9))
   EndIf
   
   // ***** //////////////////////////////////////// ***** \\
      
   EE8->(dbSetOrder(1))    // JBJ
   EE9->(dbSetOrder(1))
   EE7->(dbSetOrder(1))
   
   // ***** Atualizando Status dos Processos ***** \\
   
   For i:=1 To Len(aProcs)
      
      IF aProcs[i][2] == 2 // Nao altera o Status ...
         Loop
      Endif
      
      AE100Status(aProcs[i][1])

   Next i
   
   // ***** //////////////////////////////// ***** \\
   
   IF !GetMv("MV_AVG0005") // Deixar de gravar embalagens ? 
      If !lIntegracao
         IncProc()
      EndIf      
   
      nCubagem := M->EEC_CUBAGE
//    M->EEC_CUBAGE := 0   -- WFS -- 14/10/08
      
      // ***** Exclui Volumes ***** \\
      EEO->(dbSetOrder(1))
      EEO->(dbSeek(xFilial()+M->EEC_PREEMB))
      
      While EEO->(!Eof() .and. EEO_FILIAL == xFilial("EEO") .and. EEO_PREEMB == M->EEC_PREEMB)
         EEO->(RecLock("EEO",.F.))
         EEO->(dbDelete())
         EEO->(MsUnLock())
         EEO->(dbSkip())
      Enddo
      // ***** ////////////// ***** \\

      AE100Volume(.T.) // Grava Volumes no EEO ...

      IF (EEC->(RecLock("EEC",.F.)))
         EEC->EEC_TOTVOL := M->EEC_TOTVOL

         /*
         Condição para recalculo de cubagem.
         Autor: Alexsander Martins dos Santos
         Data e Hora: 21/07/2004 às 15:01.
         */
         
         //DFS - 21/12/12 - Retirado tratamento que somava valores na cubagem ao alterar qualquer registro do Embarque, salvar, quando não houvesse volume EEC_EMBAFI preenchido.
         /*If lITCubagem
	         EEC->EEC_CUBAGE := nCubagem
         Else
	         EEC->EEC_CUBAGE := M->EEC_CUBAGE
         Endif*/  
         
         EEC->EEC_CUBAGE := nCubagem

         IF Inclui .Or. Empty(EEC->EEC_NETWGT)
            EEC->EEC_NETWGT := Transf(PesoPallet("L"),"@E 999,999,999.99") 
         Endif
         IF Inclui .Or. Empty(EEC->EEC_GROSSW)
            EEC->EEC_GROSSW := Transf(PesoPallet("B"),"@E 999,999,999.99") 
         Endif
         EEC->(MsUnlock())
      ENDIF
   Else
      If !lIntegracao
         IncProc()
      EndIf
   Endif

   /* by jbj - 12/03/2005 - Atualização da filial de off-shore com os detalhes da
                            filial brasil. */

   If SM0->M0_CODFIL == cFilBr .And. M->EEC_INTERM $ cSim
      aOrdEEC := SaveOrd("EEC")
        
      EEC->(DbSetOrder(1))
      If EEC->(DbSeek(cFilEx+M->EEC_PREEMB))
         If EEC->(RecLock("EEC",.F.))
            EEC->EEC_IMPORT := M->EEC_CLIENT
            EEC->EEC_IMLOJA := M->EEC_CLLOJA
            EEC->EEC_IMPODE := Posicione("SA1",1,xFilial("SA1")+M->EEC_CLIENT,"A1_NOME")
            EEC->EEC_ENDIMP := EECMEND("SA1",1,M->EEC_CLIENT+M->EEC_CLLOJA,.T.,,1)
            EEC->EEC_END2IM := EECMEND("SA1",1,M->EEC_CLIENT+M->EEC_CLLOJA,.T.,,2)
            EEC->EEC_FORN   := If(!Empty(M->EEC_EXPORT),M->EEC_EXPORT,M->EEC_FORN)
            EEC->EEC_FOLOJA := If(!Empty(M->EEC_EXLOJA),M->EEC_EXLOJA,M->EEC_FOLOJA)

            If !Empty(M->EEC_COND2) .And. !Empty(M->EEC_DIAS2)
               EEC->EEC_CONDPA := M->EEC_COND2
               EEC->EEC_DIASPA := M->EEC_DIAS2
            EndIf
               
            If !Empty(M->EEC_INCO2)
               EEC->EEC_INCOTE := M->EEC_INCO2
            EndIf
         EndIf
      EndIf
      RestOrd(aOrdEEC,.t.)
   EndIf
   
   IF ExistBlock("EECAE100")   //GFC - 22/11/2004
      ExecBlock("EECAE100",.F.,.F.,{"ANTES_PARCELA",EEC->EEC_PREEMB})
   Endif
  
   If Type("lPagtoAnte") == "L" .And. lPagtoAnte .And. Select("WORKSLD_AD") > 0     // By JPP - 09/02/2006 - 11:10
      AE105GrvEstAd()  // Gravação do estorno dos adiantamentos vinculados
   EndIf 
   // *** caf 21/04/2001 Gravacao de parcelas de cambio com tratamento
   // de erros para evitar problemas com patch
   //bLastHandler := ErrorBlock({||.t.})
   If EECFlags("CAFE") .And. EEC->EEC_TIPO == "W"
      If M->EXL_TIPOWO $(ST_WI+ST_WO)
         EEC->(RecLock("EEC",.F.))
         nAux := M->EEC_TOTPED
         EEC->EEC_TOTPED := nCambioWO
         EEC->(MsUnlock())
         If !AvFlags("EEC_LOGIX")
            Begin Sequence
               AF200GPARC()  // GFP - 15/01/2013
            End Sequence
         Else
            // BAK - Tratamento para Roolback integrado
            lRet := AF200GPARC()
            If Valtype(lRet) == "L" .And. !lRet  // GFP - 15/01/2013
               Break
            EndIf
         EndIf
         EEC->(RecLock("EEC",.F.))
         EEC->EEC_TOTPED := nAux
         EEC->(MsUnlock())
      ElseIf M->EXL_TIPOWO == ST_WR

         If !AvFlags("EEC_LOGIX")
            Begin Sequence
               AF200GPARC()  // GFP - 15/01/2013
            End Sequence
         Else
            // BAK - Tratamento para Roolback integrado            
            lRet := AF200GPARC()
            If Valtype(lRet) == "L" .And. !lRet  // GFP - 15/01/2013
               Break
            EndIf
         EndIf
      EndIf
   Else
      //Begin Sequence
         /*
            ER - 31/07/2006
            Verifica se o Embarque é uma remessa, em caso positivo não gera Parcela de Cambio
         */
         If !lConsign .or. (lConsign .and. (ValType(cTipoProc) == "C" .and. (cTipoProc <> PC_BC .or. cTipoProc <> PC_RC )))
            //FSM - 27/08/2012
         	lTitparcelas := EECFlags("TIT_PARCELAS")
         	If lTitparcelas .And. Empty(EEC->EEC_TITCAM)
         		If EEC->(RecLock("EEC", .F.))
         		   EEC->EEC_TITCAM := If(Empty(M->EEC_TITCAM), EECGetFinN("SE1"), M->EEC_TITCAM)
         		   EEC->(MsUnlock())
         		EndIf
         	EnDIf
            // BAK - Tratamento para Roolback integrado 
            lRet := AF200GPARC()
            If Valtype(lRet) == "L" .And. !lRet  // GFP - 15/01/2013
               Break
            EndIf
         EndIf
         // ** AAF 20/09/04 - Gravação das Parcelas das Invoices a Pagar
         If lBACKTO .AND. Len(aColsBtB) > 0
            If !(lRet := AP106GrvParc())
               Break
            EndIf
         Endif
         // **
      //End Sequence

      //ErrorBlock(bLastHandler)
   EndIf

   /* Os tratamentos abaixo foram substituídos pelas novas regras do controle de quantidades 
      para ambientes com a rotina de off-shore habilitada. */
   /*
   If !lInclui .And. lIntermed
      // Para os ambientes com a rotina de replicação de dados ativa, o sistema irá realizar automaticamente
      // o acerto das quantidades para a filial do exterior.

      Do Case
         Case SM0->M0_CODFIL == cFilBr .And. (M->EEC_INTERM $ cSim)
              Ap101VldQtde(OC_EM,,.f.)
              If lIntegracao
                 Ap101AtuFil(OC_EM)
              EndIf

         Case SM0->M0_CODFIL == cFilEx
              Ap101VldQtde(OC_EM,,.f.)
              If lIntegracao
                 Ap101AtuFil(OC_EM,.f.,cFilEx)
              EndIf
      EndCase
   EndIf
   */

   //ER - 24/09/2007 -  Esta função está sendo chamada após a função AE100GerEmb().
   // ** Acerta as quantidades para os embarques nas filiais de off-shore.
   //If lIntegracao .And. lIntermed .And. SM0->M0_CODFIL == cFilBr .And. M->EEC_INTERM $ cSim .And. !EECFlags("CAFE")
   //   Ax101SetQtde(OC_EM)
   //EndIf
   
   If !lIntegracao
      // ** By JBJ - 12/11/2002 - 10:53 (Aviso de Adiantamentos disponíveis).
      If lPagtoAnte
         
         If Empty(M->EEC_DTEMBA)

            EEQ->(DbSetOrder(6))
         
            cFil := xFilial("EEQ")
          
            //ER - 29/06/2007 - Quando a tabela EEQ for compatilhada, o cFil será igual à "  ".
            If Empty(cFil)
               aAdd(aFil,cFil)
            Else   
               //Seleciona todas as Filiais
               aFil := AvgSelectFil(.F.)
            EndIf
   
            For i:=1 to Len(aFil)
               If !EEQ->(DbSeek(xFilial("EEQ")+"E"+M->EEC_PREEMB)) 
                  // ** Verifica se existe adiantamentos com saldo para o importador.
                  If EEQ->(DbSeek(aFil[i]+"C"+AvKey(AllTrim(M->EEC_IMPORT+M->EEC_IMLOJA),"EEQ_PREEMB")))
                     Do While EEQ->(!Eof()) .And. EEQ->EEQ_FILIAL == aFil[i] .And.;
                                                  EEQ->EEQ_FASE   == "C" .And.;
                                                  EEQ->EEQ_PREEMB == AvKey(AllTrim(M->EEC_IMPORT+M->EEC_IMLOJA),"EEQ_PREEMB") .And.;
                                                  !lCliAdia
                        If EEQ->EEQ_SALDO > 0
                           lCliAdia:=.t.
                        EndIf

                        EEQ->(DbSkip())
                     EndDo
                  EndIf
               EndIf
            Next                                                                                     

            If !lCliAdia // Caso não tenha adiantamentos para o cliente verifica os pedidos.
               EE9->(DbSetOrder(2))
               If EE9->(DbSeek(xFilial("EE9")+M->EEC_PREEMB))
                  cProc        := EE9->EE9_PEDIDO
                  lAltPedAdian := .T.
                  Do While EE9->(!Eof()) .And. EE9->EE9_FILIAL == xFilial("EE9") .And.;
                                               EE9->EE9_PREEMB == M->EEC_PREEMB .And. !lPedAdia
                     //If cProc <> EE9->EE9_PEDIDO
                     If lAltPedAdian
                        //If EEQ->(DbSeek(xFilial("EEQ")+"P"+cProc))
                        If EEQ->(DbSeek(xFilial("EEQ")+"P"+EE9->EE9_PEDIDO))
                           Do While EEQ->(!Eof()) .And. EEQ->EEQ_FILIAL == xFilial("EEQ") .And.;
                                                        EEQ->EEQ_FASE   == "P" .And.;
                                                        EEQ->EEQ_PREEMB == EE9->EE9_PEDIDO .And. !lPedAdia
                              If EEQ->EEQ_SALDO > 0
                                 lPedAdia:=.t.
                              EndIf
                              EEQ->(DbSkip())
                           EndDo
                        EndIf

                        cProc := EE9->EE9_PEDIDO
                     EndIf

                     EE9->(DbSkip())
                  
                     //ER - 17/05/2007
                     If cProc <> EE9->EE9_PEDIDO
                        lAltPedAdian := .T.
                     Else
                        lAltPedAdian := .F.                  
                     EndIf
                  
                  EndDo
               EndIf
            EndIf
            
            If lPedAdia .Or. lCliAdia
               EECMsg(STR0121+ENTER+; //"Este embarque possui adiantamento(s) não utilizado(s)."
                      STR0122,STR0063) //"Faça a vinculação do(s) mesmo(s) na manutenção de adiantamento(s)."###"Aviso"
            EndIf
         EndIf
      EndIf

      // ** By JBJ 26/03/03 - 10:36 (Mostra aviso, caso as comissões não estejam corretas (Comissao por item).
      Ap100ValCom(OC_EM,.f.)
   EndIf   

   ////////////////////////////////////////////////////
   // Integração com Faturamento (Gravação)          //
   // Geração de Pedido de Venda a Partir do Embarque//
   ////////////////////////////////////////////////////
   If lIntegra
      If lIntEmb
         //////////////////////////////////////////////////////////////////////////////////////////
         //Verifica se o Pedido é Back to Back  ou Remessa, em caso Positivo não gera Faturamento//
         //////////////////////////////////////////////////////////////////////////////////////////       
         If !((lBackTo .and. Ap106IsBackTo()) .or. (lConsign .and. (ValType(cTipoProc) == "C" .and. (cTipoProc == PC_BC .or. cTipoProc == PC_RC ))))

            ////////////////////////////////////////////////
            //Realiza novas validações para verificar se o//
            //Pedido de Venda poderá ser gerado através   //
            //do Embarque (Nova Integração.)              //
            ////////////////////////////////////////////////
            If FAT3IntFat(M->EEC_PREEMB,If(lInclui,INCLUIR,ALTERAR))

               ////////////////////////////////////////////////////////////////////////////////////////////////   
               //Verifica se não existe falha na integridade entre o Pedido de Exportacao e o Pedido de Venda//
               ////////////////////////////////////////////////////////////////////////////////////////////////   
               FAT3VerInt()
               
               ///////////////////////////////////////////////////
               //Exibe Mensagem com o nùmero do Pedido de Venda.//
               ///////////////////////////////////////////////////
               If !FAT3EmbGerPV(If(lInclui,INCLUIR,ALTERAR),"MSG")
                  Break
               EndIf
            EndIf
         EndIf
      EndIf
   EndIf
   
   // ** Se a flag de Intermediacao estiver ligada gera o embarque na filial do exterior.
   If lIntermed .and. !(lReplicaDados .and. nSelecao == ALTERAR)
      If !(lRet := AE100GerEmb(lInclui))
         Break
      EndIf
   EndIf
   
   //LRS - 24/03/2016 - Nopado
   //**LGS-22/05/2014 - Se for inclusao e tiver com o campo WP_FLAG vazio na work, chamo a função para gravar o campo D2_PREEMB
   //**                 Dessa forma sempre que incluir um embarque o campo será atualizado.
   //If EMPTY(WorkIP->WP_FLAG) .And. nSelecao == INCLUIR
   //	  AE100GrvItSD2(EE9->EE9_PEDIDO,EE9->EE9_SEQUEN,M->EEC_PREEMB,EE9->EE9_NF,EE9->EE9_SERIE,EE9->(Ap101FilNf()))
   //EndIf

   If nSelecao == ALTERAR
      // ** Acerta as quantidades para os embarques nas filiais de off-shore.
      If lIntermed .And. SM0->M0_CODFIL == cFilBr .And. M->EEC_INTERM $ cSim  .And. !EECFlags("COMMODITY")
         Ax101SetQtde(OC_EM)
      //EndIf WFS 09/01/09
      ElseIf EECFlags("COMMODITY")
         If !(lRet := AE100GerEmb(.F.))
            Break
         EndIf
      EndIf
   EndIf
   // ** AAF 14/09/04 - Grava Invoices a Pagar do Back to Back
   If lBACKTO
      AP106Grv(OC_EM)
   Endif
   // **
   
   If !lIntegracao
      // by CAF 13/03/2000 14:57
      IF ExistBlock("EECPEM00")
         ExecBlock("EECPEM00",.F.,.F.)
      Endif

      IncProc()
   EndIf

   // ** AAF 09/03/05 - Replica alterações
   If lReplicaDados .AND. Select("WK_MAIN") > 0 .And. !lIntegracao
      WK_MAIN->( dbSetOrder(2) )
      WK_MAIN->( dbGoTop() )
      Do While !WK_MAIN->( EoF() )

         aProc := AX100GrvRpl( WK_MAIN->WK_FILIAL, WK_MAIN->WK_PROC, WK_MAIN->WK_FASE )

         If Len(aProc) > 0
            aAdd(aAltProc,aProc)
         Endif
         
         //WK_MAIN->( dbSkip() )
      EndDo
      WK_MAIN->( E_EraseArq(cArqMain) )
      FErase(cArqMain2+OrdBagExt())
      FErase(cArqMain3+OrdBagExt())
      FErase(cArqMain4+OrdBagExt())

      nRecnoEEC := EEC->(Recno())

      If Len(aAltProc) > 0
         Processa({|| ProcRegua( Len(aAltProc) ),;//Acerta a base com as gravações das alterações replicadas para off-shore.
                      AX100GrvProcs(aAltProc)  },;
                      STR0216)//""//STR0216	"Atualizando processos relacionados"
      Endif

      EEC->(dbGoTo(nRecnoEEC))
   Endif
   //JAP - Verifica se o total de adiantametos é igual ao total do processo e altera o status para "Cambio Contratado"
   If lPagtoAnte .And. !Empty(M->EEC_DTEMBA)
      /* // By JPP 09/03/2006 - 11:00 - Definir status do cambio para o processo quando existir adiantamentos(Parcial/Total) e a data de embarque for preenchida.  
      EEQ->(DbSetOrder(6)) // Fase+Preemb+Parcela"
      EEQ->(DbSeek(xFilial("EEQ")+"E"+EEC->EEC_PREEMB))

      Do While EEQ->(!Eof()) .And. EEQ->EEQ_FILIAL == xFilial("EEQ") .And.;
                               EEQ->EEQ_FASE   == "E" .And.;
                               EEQ->EEQ_PREEMB == EEC->EEC_PREEMB
         
         If EEQ->EEQ_TIPO = "A"
            // ** Acumula os adiantamentos.
            nTotAdia += EEQ->EEQ_VL
         EndIf                     
         
         EEQ->(DbSkip())  
      EndDo

      If nTotAdia == M->EEC_TOTPED  
      */
         aF200Status("EEQ",nil,.t.)
      //EndIf
   EndIf

   ///////////////////////////////////////////////////////////////////////
   //ER - 19/08/2008.                                                   //
   //Se o adiantamento foi gerado por título no EFF, este será vinculado//
   //automaticamente no preenchimento da data de embarque.              //
   ///////////////////////////////////////////////////////////////////////
   EEC->(DbSetOrder(1))
   EEC->(DbSeek(xFilial("EEC")+M->EEC_PREEMB))
  
   If lGerAdEEC

      If lPagtoAnte      
         /////////////////////////////////////////////////////////////////
         //Verifica se existe parcela de adiantamento para esse embarque//
         /////////////////////////////////////////////////////////////////
         EEQ->(DbSetOrder(6))
         If EEQ->(DbSeek(xFilial("EEQ")+"E"+M->EEC_PREEMB))
         
            Do While EEQ->(!Eof()) .And. EEQ->EEQ_FILIAL == xFilial("EEQ") .And.;
                                         EEQ->EEQ_FASE   == "E" .And.;
                                         EEQ->EEQ_PREEMB == M->EEC_PREEMB
               
               ///////////////////////////
               //Parcela de Adiantamento//
               ///////////////////////////
               If EEQ->EEQ_TIPO == "A"
                  
                  ////////////////////////////////////////////////////
                  //Verifica se a parcela de adiantamento foi gerada//
                  //automaticamente por contrato do EFF.            //
                  ////////////////////////////////////////////////////
                  If EX400AdEFF(EEQ->EEQ_FAOR,EEQ->EEQ_PROR,EEQ->EEQ_PAOR)
                     aAdd(aAdEFF,EEQ->EEQ_PARC)
                  EndIf

               EndIf

               EEQ->(DbSkip())
            EndDo
         EndIf
         
         ///////////////////////////////////////////////////////////////////
         //Emula a vinculação automatica da parcela de adiantamento gerada//
         //pelo EFF com o contrato do Financiamento.                      //
         ///////////////////////////////////////////////////////////////////
         If Len(aAdEFF) > 0
            EEC->(DbSetOrder(1))
            If EEC->(DbSeek(xFilial("EEC")+M->EEC_PREEMB))
               
               /////////////////////////////////////
               //Preenchimento da Data de Embarque//
               /////////////////////////////////////
               If (!Empty(M->EEC_DTEMBA) .and. Empty(dAntDtemba))         
                  
                  lEEQAuto := .T.

                  //Emula a Liquidação e Vinculação da Parcela de Adiantamento.
                  bEEQAuto := {|| AF200AutoVincAd(aAdEFF,"INC_VINC")} 
 
                  AF200Man(EEC->EEC_PREEMB,EEQ->(RecNo()),ALTERAR)
           
               ////////////////////////////////
               //Retirada da Data de Embarque//
               ////////////////////////////////               
               ElseIf(Empty(M->EEC_DTEMBA) .and. !Empty(dAntDtemba))         
                  
                  lEEQAuto := .T.
                  
                  
                  //Emula o Estorno da Liquidação da Parcela de Adiantamento.
                  bEEQAuto := {|| AF200AutoVincAd(aAdEFF,"EST_LIQ")}
                 
                  AF200Man(EEC->EEC_PREEMB,EEQ->(RecNo()),ALTERAR)
                  
                  //Emula o Estorno da Vinculação da Parcela de Adiantamento.
                  bEEQAuto := {|| AF200AutoVincAd(aAdEFF,"EST_VINC")}
                 
                  AF200Man(EEC->EEC_PREEMB,EEQ->(RecNo()),ALTERAR)
               
               /////////////////////////////////
               //Alteração da Data de Embarque//
               /////////////////////////////////
               ElseIf M->EEC_DTEMBA <> dAntDtemba

                  lEEQAuto := .T.

                  //Emula o Estorno da Liquidação da Parcela de Adiantamento.
                  bEEQAuto := {|| AF200AutoVincAd(aAdEFF,"EST_LIQ")}
                
                  AF200Man(EEC->EEC_PREEMB,EEQ->(RecNo()),ALTERAR)
                  
                  //Emula o Estorno da Vinculação da Parcela de Adiantamento.
                  bEEQAuto := {|| AF200AutoVincAd(aAdEFF,"EST_VINC")}
                
                  AF200Man(EEC->EEC_PREEMB,EEQ->(RecNo()),ALTERAR)

                  //Emula a Liquidação e Vinculação da Parcela de Adiantamento.
                  bEEQAuto := {|| AF200AutoVincAd(aAdEFF,"INC_VINC")} 
                  
                  AF200Man(EEC->EEC_PREEMB,EEQ->(RecNo()),ALTERAR)

               EndIf
                   
            EndIf

         EndIf
      EndIf
   EndIf
   lRet := .t. 
   
   //AOM - 27/04/2011 - Operacao Especial
   If AvFlags("OPERACAO_ESPECIAL") .AND. Type("oOperacao") == "O"  // GFP - 07/08/2015
      oOperacao:SaveOperacao()
   EndIf


End Sequence

// *** GFP - 30/03/2011 :: 15h46 - Tratamento de WorkFlow.
If AvFlags("WORKFLOW")
   EasyGroupWF("EMBARQUE_EEC",aChaves)
EndIf

//Imprime log das mensagens retornadas
If lSched
   oEECLog:PrintLog()
EndIf
   
RestOrd(aOrd) // Restaura ordem dos alias ...

Select(nSelect)

Return lRet

/*
Função    : AtuPesItEstuf()
Autor     : Rodrigo Mendes Diaz
Data      : 01/06/09
Objetivo  : Atualizar o peso líquido do item atual (conforme posicionamento da WorkIp) na rotina de estufagem.
Parâmetros: Nenhum
Retorno   : Nenhum
*/
Static Function AtuPesItEstuf()
Local aOrd := SaveOrd("EYH")
Local nInc, cChave

   EYH->(DbSetOrder(2))
   For nInc := 1 To 2
      /*
         Configura a chave de busca (EYH_FILIAL+EYH_ESTUF+EYH_PREEMB+EYH_SEQEMB) para buscar primeiro por itens não estufados (EYH_ESTUF = N) 
         e depois por itens estufados (EYH_ESTUF = S)
      */
      cChave := xFilial()+If(nInc == 1, "N", "S")+M->EEC_PREEMB+WorkIp->EE9_SEQEMB
      
      //Atualiza o peso líquido do item em todas as referências ao item na tabela de estufagem
      If EYH->(DbSeek(cChave))
         While EYH->(!Eof() .And. EYH_FILIAL+EYH_ESTUF+EYH_PREEMB+EYH_SEQEMB == cChave)
            EYH->(RecLock("EYH", .F.))
            EYH->EYH_PSLQUN := WorkIp->EE9_PSLQUN
            EYH->(MsUnlock())
            EYH->(DbSkip())
         EndDo
      EndIf
   Next

RestOrd(aOrd, .T.)
Return Nil

/*
Função    : AtuPesEstuf()
Autor     : Rodrigo Mendes Diaz
Data      : 01/06/09
Objetivo  : Atualizar todos os pesos da estufagem do embarque atual (considerando que os peso líquido dos itens já foi atualizado na função AtuPesItEstuf()).
Parâmetros: Nenhum
Retorno   : Nenhum
*/
Static Function AtuPesEstuf()
Local aOrd := SaveOrd("EX9")

   //Atualiza primeiro o peso das embalagens/itens não estufados:
   Ae110AtuPeso("EYH", xFilial("EYH")+"N"+M->EEC_PREEMB, StrZero(0, AvSx3("EYH_ID", AV_TAMANHO)))
   
   //Agora atualiza as embalagens da composição de cada container relacionado ao embarque:
   EX9->(DbSetOrder(1))
   EX9->(DbSeek(xFilial()+M->EEC_PREEMB))
   While EX9->(!Eof() .And. EX9_FILIAL+EX9_PREEMB == xFilial()+M->EEC_PREEMB)
      Ae110AtuPeso("EYH", xFilial("EYH")+"S"+M->EEC_PREEMB, EX9->EX9_ID)
      EX9->(DbSkip())
   EndDo

RestOrd(aOrd, .T.)
Return Nil

//----------------------------------------------------------------------
Function PesoPallet(cTipo)
// Parametro: cTipo => "B" - Peso Bruto
//            cTipo => "L" - Peso Liquido

Local nPeso := 0
Local aOrd  := SaveOrd("EEO",1)
Local nNroEmb := 0

// Embalagem da Capa
IF !Empty(EEC->EEC_EMBAFI)
   nNroEmb := nNroEmb+1
Endif

// Embalagem dentro da outra
EEO->(dbSeek(xFilial()+EEC->EEC_PREEMB+AvKey(1,"EEO_SEQ")))

While EEO->(!Eof() .And. EEO_FILIAL==xFilial("EEO")) .And.;
      EEO->EEO_SEQ == AvKey(1,"EEO_SEQ") .And. nNroEmb < 3

   
      
   IF EEO->EEO_TIPO == TIPO_ITEM
      EEO->(dbSkip())
      Loop
   Endif
      
   IF EEO->EEO_CODEMB != EEC->EEC_EMBAFI
      nNroEmb := nNroEmb + 1
   Endif
   
   EEO->(dbSkip())
Enddo
  
IF cTipo == "B" // Peso Bruto
   // Posiciona no Pallet ...
   EEO->(dbSeek(xFilial()+EEC->EEC_PREEMB+AvKey(1,"EEO_SEQ")))
   IF nNroEmb > 2
      nPeso := EEO->EEO_PESBRU/EEO->EEO_QTDE
   Else
      nPeso := EEO->EEO_PESBRU
   Endif
Elseif cTipo == "L"
   EEO->(dbSeek(xFilial()+EEC->EEC_PREEMB+AvKey(1,"EEO_SEQ")))
   IF nNroEmb > 2
      nPeso := EEO->EEO_PESLIQ/EEO->EEO_QTDE
   Else
      nPeso := EEO->EEO_PESLIQ
   Endif
Endif

RestOrd(aOrd)

Return nPeso

/*
Funcao      : AE100LINOK
Parametros  :
Retorno     :
Objetivos   :
Autor       : Heder M Oliveira
Data/Hora   :
Revisao     :
Obs.        :
*/
Static Function AE100LinOk
   Local lRet:=.T.,cOldArea:=select(), nInc:=0
   Local lExistMV := SX6->(dbSeek(SM0->M0_CODFIL+"MV_AVG0008")) .Or. SX6->(dbSeek(Space(FWSizeFilial())+"MV_AVG0008"))
   //Local cFilEx:=GetMv("MV_AVG0024",,"")
   //Local cFilBr:=GetMv("MV_AVG0023",,"")
   Local nRecEEC := 0
   Local bVldEmbarque, cOldReadVar  // By JPP - 20/07/2005 10:25
   Local nPos := 0 
   Local aOrdWorkIP := SaveOrd("WorkIp")//FDR - 17/12/12
   
   Private aCampoVld :={}   // JPP - 01/08/2005 16:37
   Private lMsgCrit := .T. //Define se a mensagem de critica dos campos será exibida.

   Begin Sequence
   
      IF WorkIP->(BOF()).AND.WorkIP->(EOF()) .and. if(lExistMV,!GetMv("MV_AVG0008"),.t.)
         lRET:=.F.
         HELP(" ",1,"AVG0000070")
         BREAK
      ENDIF
      
      If !Ap104ValProc(nSelecao,OC_EM) // By JPP - 12/05/2006 - 13:30 - Não permitir a inclusão de processos já cadastrados em outra filial.
         lRET := .F.
         Break
      EndIf
       
      /*
      Nopado por ER - 18/09/2008.
      
      If lItFabric // By JPP 14/11/2007 - 14:00
         If !AE109VlEmb() 
            lRet := .F.
            Break
         EndIf
      EndIf      
      */
      
      /*
      ER - 16/09/05. 11:20
      Tratamento para verificar se dois usuários estão tentando incluir um embarque com o mesmo código,
      ao mesmo tempo.      
      */           
      IF !FreeForUse("EEC",xFilial("EEC")+M->EEC_PREEMB) .and. nSelecao == INCLUIR
         lRET:=.F.
         BREAK
      EndIf
      
      //FJH 25/08/05 Chamada da função que verifica se os campos obrigatorios dos agentes
      //             de comissao vinculados ao processo estão preenchidos.
      if(!AE106VerAgCom())
         lRet:=.F.
         Break
      Endif
      
      If ! Obrigatorio(aGets,aTela)
        lRET := .F.
         Break
      Endif
      
      If lConsign
         If (cTipoProc == PC_VR .Or. cTipoProc == PC_VB) .And. !Ae108ConsistArm()
            lRet := .F.
            Break
         EndIf
      EndIf
      
      /*
      //DFS - 06/06/13 - Inclusão de verificação caso não tenha sido preenchido o campo Volume
      If M->EEC_CALCEM == "1" .AND. Empty(M->EEC_EMBAFI)
         MsgStop(STR0238)//O campo 'Volume' não foi preenchido na pasta 'Embalagens'. Favor verificar!
      EndIf             
      */
      
      If EECFlags("COMPLE_EMB")
         If !Ae106Obrigat()
            lRET := .F.
            Break
         EndIf
      EndIf
       
      ///////////////////////////////////////////////////////////////
      //ER - 14/11/2008
      //Apura as Notas Fiscais de Remessa com os itens do Embarque.//
      ///////////////////////////////////////////////////////////////
//      If lNfRemessa
      If Type("lNFRemessa") == "L" .And. lNfRemessa
         AE110LoadNfRem()
      EndIf
      
      //FDR - 17/12/12
      WorkIP->( DBGoTop() )
      Do While WorkIp->(!EOF())
         If EE7->(DBSeek(xFilial("EE7")+WorkIp->EE9_PEDIDO))
            If EE7->EE7_IMPORT+EE7->EE7_IMLOJA # M->EEC_IMPORT+M->EEC_IMLOJA
               HELP(" ",1,"AVG0000626") // MsgStop("O importador do pedido é diferente do importador do processo atual !","Atenção")
               lRet:= .F. 
               Break
            EndIf
         EndIf   
         WorkIP->( DBSkip() )
      EndDo
      RestOrd(aOrdWorkIP,.t.)
      
      IF ExistBlock("EECAE100")   // JPP - 01/08/2005 16:37 - Inclusão do ponto de entrada.
         ExecBlock("EECAE100",.F.,.F.,{"EMB_LINOK"})
      Endif
     
      /// LCS - 25/04/2002 - ALTERACAO P/ HENCKEL/REGINA
      IF lALTERA
         For nInc:=1 TO LEN(aHDEnchoice)
            If Ascan(aCampoVld,aHDEnchoice[nInc]) > 0
               Loop
            EndIf
            If ! AE100Crit(aHDEnchoice[nInc],.F.)
               If lMsgCrit
                  MsgInfo(STR0147+AVSX3(aHDEnchoice[nInc], AV_TITULO)+STR0148+AVSX3(aHDEnchoice[nInc], 15)+".", STR0035) //"Verifique o campo "###" na pasta "###"Atenção"
               Else
                  lMsgCrit := .T.
               EndIf
               lRet:=.F.
               Break
            Endif
         Next nInc
      
         // By JPP - 09/06/2005 11:10 - Criticar campo EEC_NRINVO
         If ! AE100Crit("EEC_NRINVO")
            lRet := .F.
            Break
         EndIf
      EndIf
      
      // JPM - 05/03/05 - Validação para alteração de valores após o embarque
      If lAltValPosEmb .And. lDtEmba .And. !Empty(M->EEC_DTEMBA) //Se o sistema foi gravado anteriormente com a Data de Embarque e está ativa a rotina
         Ae100PrecoI(.t.)
         If !AE106AltVld()
            lRet := .f.
            Break
         EndIf
      EndIf
      
      If !EECFlags("ITENS_LC")
         // JPM - 22/12/04 - Tela para desvinculacao de carta de crédito e abatimento de saldo de outros processos
         If !Empty(M->EEC_LC_NUM) .and. lNRotinaLC // .And. (!lIntermed .Or. cFilEx <> xFilial("EEC"))
            If !AE107DesLC()
               lRet := .f.
               Break
            EndIf
         EndIf
      Else
         If !Ae107ValIt(OC_EM)
            lRet := .f.
            Break
         EndIf
      
      EndIf

      If lIntermed
         Do Case
            Case (SM0->M0_CODFIL == cFilBr .And. nSelecao == INCLUIR .And. !(M->EEC_INTERM $ cSim))
               /* Para a filial do brasil, na opção de inclusão, caso o processo não tenha tratamentos de off-shore,
                  se o processo não puder ser deletado na filial de off-shore, a inclusão é bloqueada */
               
               If !AE105VldOffShore(nSelecao)
                  lRet:=.f.
                  Break
               EndIf

            Case (SM0->M0_CODFIL == cFilBr .And. (M->EEC_INTERM $ cSim)) // Fil. Br com tratamento de Off-Shore

                // JPM - 06/12/05 - Valida se os campos de intermediação foram preenchidos.
                If !Ap104ValInterm()
                   lRet := .f.
                   Break
                EndIf

               /* Realiza todas as validações para lançamento de processos com
                  tratamentos de off-shore. */

               If !AE105VldOffShore(nSelecao)
                  lRet:=.f.
                  Break
               EndIf

               // ** PLB 19/09/06 - Verifica se o Cliente Final dos Pedidos é o mesmo do Embarque
               If lIntermed  .And.  M->EEC_INTERM $ cSim  .And.  xFilial("EEC") == cFilBr
                  aIpItens := {{"",""}}
                  EE7->( DBSetOrder(1) )
                  WorkIP->( DBGoTop() )
                  Do While !WorkIP->( EoF() )
                     If WorkIP->WP_FLAG == cMarca
                        If EE7->( DBSeek(xFilial("EE7")+WorkIp->EE9_PEDIDO) )  .And.  EE7->EE7_CLIENT != M->EEC_CLIENT
                           If AScan(aIpItens,{|x|x[1]==EE7->EE7_PEDIDO}) == 0
                              AAdd(aIpItens,Array(2))
                              AIns(aIpItens,1)
                              aIpItens[1] := {EE7->EE7_PEDIDO,EE7->EE7_CLIENT}
                           EndIf
                        EndIf
                     EndIf
                     WorkIP->( DBSkip() )
                  EndDo
                  WorkIP->( DBGoTop() )
                  ASize(aIpItens,Len(aIpItens)-1)
                  ASort(aIpItens,,,{|x,y|x[1]<y[1]})
                  If Len(aIpItens) > 0
                     aMsg := {}
                     aAdd(aMsg, {STR0167 + ENTER + ENTER, .T.})//"Os seguintes pedidos nao podem ter itens vinculados ao embarque pois o seu cliente final difere do cliente do embarque."
                     aAdd(aMsg, {STR0168 + ENTER + ENTER, .T.})//"Processos com tratamento off-shore devem ter o mesmo cliente no pedido e no embarque."
                     aAdd(aMsg, {EECMontaMsg({"EE9_PEDIDO", "EE7_CLIENT"}, aIpItens), .F.})
                     aAdd(aMsg, {ENTER + ENTER + STR0169 +M->EEC_CLIENT, .T.})//"Cliente do Embarque: "
                     EECView(aMsg, STR0058) // "Atenção"
                     lRet := .F.
                     Break
                  EndIf
                  aIpItens := {}
               EndIf
               // **

               nRecEEC := EEC->(Recno())
               lRecriaPed := .f.

               EEC->(dBSetOrder(1))
               If EEC->(DbSeek(cFilEx+M->EEC_PREEMB)) // ** Verifica se o Embarque existe na filial de off-shore.

                  /* by jbj - 08/03/2005 - 21:50.
                     O sistema não irá solicitar confirmação do usuário se a rotina de replicação de dados
                     estiver ativa */

                  If lReplicaDados
                     lRecriaPed := .f.
                  Else
                     lPergunta := .T.
                     If(ExistBlock("EECAE100"),ExecBlock("EECAE100",.F.,.F.,{"EMB_RECRIAPED"}), )  
                     If lPergunta
                        lRecriaPed := MsgYesNo(STR0097) //"Recriar o embarque na filial do exterior ?"
                     EndIf
                  EndIf
                 
                  /* by jbj - 11/04/05 - Tratamentos retirados em função das novas críticas dos tratamentos
                                         de off-shore. */

                  /*
                  If !lRecriaPed
                     // Como o embarque não será recriado na filial de offshore, 
                     //   valida as qtdes dos produtos entre as filiais. 

                     If !Ap101VldQtde(OC_EM,!lReplicaDados)
                        EEC->(DbGoTo(nRecEEC))
                        lRet:=.f.
                        Break
                     EndIf
                  EndIf
                  */
               EndIf

               EEC->(DbGoTo(nRecEEC))

            Case (SM0->M0_CODFIL == cFilEx)

               /* by jbj - 24/02/2005. (11:13).
                  Caso a rotina de replicação de dados esteja habilitada, neste ponto para a opção de alteração,
                  o sistema irá analisar todos os campos alterados e disponibilizar opções para que o usuário
                  indique onde deseja replicar as alterações. (embarques de off-shore).*/

               If lReplicaDados
                  If nSelecao == ALTERAR
                     If !AxFieldUpdate(OC_EM)
                        lRet:=.f.
                        Break
                     EndIf
                  EndIf
               EndIf

               /* Realiza todas as validações para a filial de off-shore, para os processos com tratamento de 
                  off-shore no brasil. */

               If !AE105VldOffShore(nSelecao,.f.)
                  lRet:=.f.
                  Break
               EndIf
         EndCase
      EndIf

      If EECFlags("INVOICE")  // ** By OMJ - 17/06/05 - Manutenção de Invoice.
         If !Ae108ValCpo("GRAVA_EMBARQUE")
            lRet := .F.
            Break
         EndIf
         
         If EECFlags("ITENS_LC")
            If !Ae107ValInv()
               lRet := .F.
               Break
            EndIf
         EndIf
      EndIf
       
      ////////////////////////////////////////////////////
      // Integração com Faturamento (Validação)         //
      // Geração de Pedido de Venda a Partir do Embarque//
      ////////////////////////////////////////////////////
      If lIntegra
         If lIntEmb
            
            ///////////////////////////////////////////////////////////////////////////////////////////
            //Verifica se existe o campo EE7_GPV nos Pedidos de Exportação que serão embarcados, e se//
            //algum estiver configurado para não gerar Pedido de Venda (EE7_GPV = 2 - Não) o embarque//
            //não poderá ser gerado com a nova integração entre SigaEEC e SigaFAT.                   //
            ///////////////////////////////////////////////////////////////////////////////////////////
            If EE7->(FieldPos("EE7_GPV")) <> 0            
               If !FAT3VerGPV(nSelecao)
                  lRet := .F.
                  Break
               EndIf
            EndIf
            
            //////////////////////////////////////////////////////////////////////////////////////////
            //Verifica se o Pedido é Back to Back  ou Remessa, em caso Positivo não gera Faturamento//
            //////////////////////////////////////////////////////////////////////////////////////////       
            If !(lBackTo .and. Ap106IsBackTo()) .or. (lConsign .and. (ValType(cTipoProc) == "C" .and. (cTipoProc == PC_BC .or. cTipoProc == PC_RC )))

               ////////////////////////////////////////////////
               //Realiza novas validações para verificar se o//
               //Pedido de Venda poderá ser gerado através   //
               //do Embarque (Nova Integração.)              //
               ////////////////////////////////////////////////
               If FAT3IntFat(M->EEC_PREEMB,nSelecao)
                 
                  lRet := FAT3EmbGerPV(nSelecao,"VLD")
               EndIf                                                                                     
            EndIf
         Endif
      EndIf
      
      IF Inclui        // By jpp 20/07/2005 10:25 - Verificar se o embarque já existe antes da gravação.
         bVldEmbarque := AVSX3("EEC_PREEMB",AV_VALID)
         cOldReadVar := __readvar
         __readvar := "M->EEC_PREEMB"
         lRet := Eval(bVldEmbarque)
         __readvar := cOldReadVar

         IF ! lRet
            Break
         Endif         
      Endif
      IF ExistBlock("EECPEM36")
         lRet := ExecBlock("EECPEM36",.F.,.F.)
         IF ValType(lRet) <> "L"
            lRet := .T.
         Elseif ! lRet
            Break
         Endif
      Endif

      /* by jbj - 24/02/2005. (11:13).
         Caso a rotina de replicação de dados esteja habilitada, neste ponto para a opção de alteração,
         o sistema irá analisar todos  os  campos alterados e disponibilizar opções para que o usuário
         indique onde deseja replicar as alterações. (embarques de off-shore).*/

      If lReplicaDados
         If !lIntermed .Or. (lIntermed .And. SM0->M0_CODFIL == cFilBr)
            If nSelecao == ALTERAR
               If !AxFieldUpdate(OC_EM)
                  lRet:=.f.
                  Break
               EndIf
            EndIf
         EndIf
      EndIf         

      /* by jbj - 11/04/05 - 17:20 - O sistema irá executar os tratamentos para acerto das alterações nas quantidades,
                                     a serem replicadas na filial do exterior. */
      /* ER - 24/09/2007 - Está função será chamada no AE100Grava.
      If nSelecao == ALTERAR
         If lIntermed .And. SM0->M0_CODFIL == cFilBr .And. M->EEC_INTERM $ cSim  .And. !EECFlags("CAFE")
            Ax101SetQtde(OC_EM)
         EndIf
      EndIf
      */
      
      IF GetMv("MV_AVG0004") //RMD - 08/09/05 - Conferencia dos Pesos
         If !EECGetPesos(OC_EM)
            lRet:=.f.
            Break
         EndIf
      Endif
      If Type("lPagtoAnte") == "L" .And. lPagtoAnte     // By JPP - 08/02/2006 - 14:00 - Rotina de pagamento antecipado(adiantamentos) Habilitada.
         If ! AE105VldAdiant() // Se o Valor Total de adiantamento vinculado for maior que o valor total do embarque.
            If ! AE105AtuAdiant() // Se a tela de estorno do adiantamento vinculado não for confirmada.
               lRet := .f.
               Break
            EndIf
         EndIf
      EndIf
      
      //ER - 09/02/2007
      If lBackTo    
         /* Função que irá verificar se existe alguma invoice que não tenha sido vinculada 
            a itens. Em caso positivo, a função irá exibir msg de alerta ao usuário. */
         lRet := Ap106ChkVincInv()
         If !lRet
            Break
         EndIf
      EndIf
      
      If EECFlags("ESTUFAGEM")
         nRecnoWkIp := WorkIp->(Recno())
         cFiltroAtu := WorkIp->(DbFilter())
         WorkIp->(DbClearFilter())
         aItEstuf := {}
         WorkIp->(DbGoTop())
         While WorkIp->(!Eof())
            If WorkIp->(Empty(WP_FLAG) .And. WP_RECNO <> 0)
               If Ae110IsEstuf(M->EEC_PREEMB, WorkIp->EE9_SEQEMB)
                  aAdd(aItEstuf, WorkIp->({EE9_SEQEMB, EE9_COD_I}))
               Else
                  Ae110RmItem(M->EEC_PREEMB, WorkIp->EE9_SEQEMB)
               EndIf
            EndIf
            WorkIp->(DbSkip())
         EndDo
         If Len(aItEstuf) > 0
            EECView({{STR0217 + ENTER + ENTER, .T.},; //STR0217	"Os seguintes itens foram desmarcados, porém eles já haviam sido estufados:"
                     {EECMontaMsg({"EE9_SEQEMB", "EE9_COD_I"}, aItEstuf) + ENTER, .F.},;
                     {STR0218 +; //STR0218	"Para poder desmarcar efetivamente estes itens do processo de embaque, cancele a estufagem destes itens movendo-os para a aba "
                      STR0219, .T.}}) //STR0219	"'Itens não estufados' na rotina de Estufagem."
            lRet := .F.
         EndIf
         If !Empty(cFiltroAtu)
            WorkIp->(DbSetFilter((&("{||" + cFiltroAtu + "}")), cFiltroAtu))
         EndIf
         WorkIp->(DbGoTop())
         WorkIp->(DbGoTo(nRecnoWkIp))
      EndIf

      lTemAgente := .F.
      lMensaAg := .F.
      // ** Verifica se existe algum item não agenciado.
      WorkAg->(DbGoTop())
      Do While WorkAg->(!Eof()) .And. !lTemAgente
         If Left(WorkAg->EEB_TIPOAG,1) = CD_AGC
            lTemAgente := .t.
            lMensaAg := .t.
            If lTratComis
               If WorkAg->EEB_TIPCVL <> "3"
                  lMensaAg := .f.
               Else
                  WorkIp->(DbGoTop())
                  While WorkIp->(!EoF())
                     If !Empty(WorkIp->EE9_CODAGE)
                        lMensaAg := .f.
                        Exit
                     EndIf
                     WorkIp->(DbSkip())
                  EndDo
               EndIf
            EndIf
            If lMensaAg
               If EECTrataIt(nil,OC_EM) .And. !lTratComis
                  EECTotCom(OC_EM,, .T.)
                  EECComVlFix(OC_EM) // ** Efetua rateio para calcular o percentual para os agentes com comissão do tipo 'Valor Fixo'.
               EndIf
            EndIf
         EndIf
         WorkAg->(DbSkip())
      EndDo
      lTemAgente := .F.
      lMensaAg := .F.

   End Sequence

   dbSelectArea(cOldArea)

Return lRet

/*
Funcao      :
Parametros  :
Retorno     :
Objetivos   :
Autor       : Heder M Oliveira
Data/Hora   :
Revisao     : Leandro Diniz de Brito - Substituicao dos botoes(button) por Radio - 18/07/2003
Obs.        :
*/
Static Function AE100MANE( )

Local lRet:=.T.,cOldArea:=select(),cFilItem:=Xfilial("EE9"),bDel,lEstorna
Local oDlgID,aExecutar:={STR0019,STR0020,STR0021} //"&Cancelar"###"&Eliminar"###"&Retornar"

Local bOk:={|| nOpcao:=1, oDLGID:END()} /*bBotao1*/
Local bBotao2:={||cExecutar:=aExecutar[2], nOpcao:=1, oDLGID:END()} /*cExecutar:=aExecutar[1],*/
Local bCancel:={||nOpcao:=0, lRet:=.F., oDLGID:END()}   /*bBotao3*/

Local cTit:=STR0022+ALLTRIM(M->EEC_PREEMB)+STR0023 //"Cancelar ou Eliminar Registro do Processo : "###" ?"
Local cExecutar:=aExecutar[3] 

Local lLoop:= .F.

Local aProcs := {}
Local i, bDelFat,bLastHandler, lRetPE, lALTSTS:= .T.
Local aItens:={STR0005,STR0144} //"Cancelar"###"Eliminar"
Local lEXC //LRL 08/12/2003 - Permite a exclusão
Local lIsFilBr := .f.
Local cFil, j:=0
Local aSaveOrd := SaveOrd({"EEM","EEC"})
Local aProcMultiOffShore :={}, lEliminar := .f.
Local lExcluiPV := .F.
Local nValDev := 0 
Private nOpcao:=0   //TRP - 23/11/2011 - Variável utilizada em rdmake.
Private aAlias
Private lAtuStatus := .T.
Private nRadio:=1 //AAF - 24/09/04 - Declarada como private
Private xAtuPed := .f.
Private lPE_Exclui := .T. 

If lDevTotItEmb    //NCF - 25/05/2015 - Devolução de Embarque Faturado.
   aAdd(aExecutar,"&Devolver")
   aAdd(aItens   ,"Cancelar por Devolução") 
EndIf

   IF lIntegra
      IF !Empty(EEC->EEC_PEDDES) .Or. !Empty(EEC->EEC_PEDEMB)
         HELP(" ",1,"AVG0000628") //MsgInfo("Primeiro estorne as notas complementares !","Aviso")
         lRet := .F.
      Endif
   Endif

   If EECFlags("CAFE") .And. EXL->(FieldPos("EXL_TIPOWO")) > 0
      If !Empty(M->EXL_TIPOWO)
         MsgInfo(STR0154, STR0035)//"Não é possível excluir porque este embarque faz parte de um processo de Wash-Out"###"Atenção"
         lRet := .F.
      EndIf
   EndIf
   
   ///////////////////////////////////////////////////////////////////
   //Ponto de Entrada para verificações adicionais antes da exclusão//
   ///////////////////////////////////////////////////////////////////
   If ExistBlock("EECPAE01")
      ExecBlock("EECPAE01",.F.,.F.,{"VAL_EXCLUIR"})
   Endif

   If !lPE_Exclui
      lRet := .F.
   EndIf

   DO WHILE lRet

     nOpcao := 0
     DEFINE MSDIALOG oDlgID FROM 20,30 TO /*27*/30,80  TITLE cTit OF oMAINWND //FSM - 26/07/2011  
        If AVFLAGS("EEC_LOGIX") .And. Len(aItens) >= 3
           @ 40,027 Radio nRadio  ITEMS aItens[1],aItens[2],aItens[3]  size /*50*/70,10 of oDlgID pixel
        Else
           @ 40,027 Radio nRadio  ITEMS aItens[1],aItens[2]  size 50,10 of oDlgID pixel
        EndIf
     ACTIVATE MSDIALOG oDlgID ON INIT EnchoiceBar(oDlgID,bOk,bCancel) CENTERED
     
     //TRP - 23/11/2011 - Ponto de Entrada para customização do Avinteg Exportação.
     If ExistBlock("EECAE100")
        ExecBlock("EECAE100",.F.,.F., {"AE100MANE_POS_TELA"})
     Endif
     
     Begin Transaction // JPM - 06/04/06 - colocado o tratamento de transações.

     Begin Sequence

     If nOpcao == 1

        If lIntDraw  .And.  lMUserEDC  .And.  !oMUserEDC:Reserva("EMBARQUE_EXP","ESTORNA")  // PLB 05/12/06
           lRet := .F.
           Break
        EndIf
        
        //AOM - 28/04/2011- Operacao especial 
        If !VldOpeAE100("EXC_EMB")
           lRet := .F.
           Break   
        EndIf
        
        /*
        AMS - 22/11/2004 - 11:42. Na exclusão do embarque caso existe NF relacionada, irá apresentar msg de
                                  confirmação para exclusão.
        */
        If EEM->(dbSeek(xFilial()+M->EEC_PREEMB))
           If !lIntEmb
              If !MsgYesNo(STR0137+lower(aItens[nRadio])+STR0138, STR0035) //"Foram encontradas NF(s) para este embarque. Deseja "###" o embarque?"###"Atenção"
                 lRet := .F.
                 Break
              EndIf
           Else
              /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
              //Quanto o fluxo alternativo de integração entre SigaEEC e SigaFat está habilitado, o embarque não poderá ser excluído caso//
              //exista NFs vinculadas a este.                                                                                            //
              /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
              MsgInfo(STR0195,STR0035)//"Foram encontradas NF(s) para este embarque. As NF(s) devem ser estornadas para o cancelamento/exclusão do embarque."###"Atenção"
              lRet := .F.
              Break
           EndIf
        EndIf

        /* by jbj - 20/07/04 - Para processos com tratamento de intermediação, o sistema valida se o cancelamento
                               ou a eliminação poderá ser realizada, visto que para a rotina de off-shore, os
                               pedidos cancelados/eliminados e uma filial são automaticamente cancelados ou
                               eliminados na outra filial que faz parte da intermediação. */
        If lIntermed
           If nRadio == 1 // Opção de cancelamento.
              If !Ap104CanCancel(OC_EM)
                 lRet := .F.
                 Break
              EndIf
           EndIf

           If !Ae100Crit("EEC_INTERM")
              lRet := .F.
              Break
           EndIf
        EndIf
        
        If lIntegra

           If lIntEmb
      
              //////////////////////////////////////////////////////////////////////////////////////////
              //Verifica se o Pedido é Back to Back  ou Remessa, em caso Positivo não gera Faturamento//
              //////////////////////////////////////////////////////////////////////////////////////////
              If !(lBackTo .and. Ap106IsBackTo()) .or. (lConsign .and. (ValType(cTipoProc) == "C" .and. (cTipoProc == PC_BC .or. cTipoProc == PC_RC) )) 
        
                 ////////////////////////////////////////////////
                 //Realiza novas validações para verificar se o//
                 //Pedido de Venda poderá ser gerado através   //
                 //do Embarque (Nova Integração.)              //
                 ////////////////////////////////////////////////
                 If FAT3IntFat(M->EEC_PREEMB,EXCLUIR)

                    ////////////////////////////////////////////////////////////////////////////////////////////////
                    //Caso o Pedido esteja cancelado e a opção escolhida seja Excluir, não exclui Pedido de Venda,// 
                    //já que este foi excluido ao Cancelar o Pedido.                                              //
                    ////////////////////////////////////////////////////////////////////////////////////////////////
                    If (cExecutar == aExecutar[2] .and. EEC->EEC_STATUS <> ST_PC) .or. cExecutar <> aExecutar[2]
           
                       lExcluiuPV := FAT3EmbGerPV(EXCLUIR,"GRV") //cancelar
           
                       If !lExcluiuPV
                          lRet := .F.
                          Break
                       Endif        
                    EndIf
                 EndIf
              EndIf
           EndIf
        EndIf

        If /*lConsign .And. */Empty(cTipoProc) .Or. cTipoProc $ (PC_RC+PC_VR+PC_VB) //LGS-18/08/2015-Retirado validação se processo é consignação ou não.
           Ae108AtuEstoque(EXCLUIR, cTipoProc)
        EndIf

        IF ExistBlock("EECAE100")
           lRetPE := ExecBlock("EECAE100",.F.,.F.,{"PE_EXC",EEC->EEC_PREEMB})
           // Verifica o retorno do ponto de entrada, se retornar false cancela a exclusao
        Endif
        IF ValType(lRetPE) == "L" .And. ! lRetPE
           lRet := .F.
           Break
        Endif

        If lIntCont
           // ** AAF 09/01/08 - Tratamento dos eventos de estorno no contábil
           If !AE100EstCon("ELIMINA_EMBARQUE")
              Break
           EndIf
           // **
        EndIf

        IF ExistBlock("EECAE100")
           lRetPE := ExecBlock("EECAE100",.F.,.F.,{"PE_EXC",EEC->EEC_PREEMB})
           // Verifica o retorno do ponto de entrada, se retornar false cancela a exclusao
        Endif
        IF ValType(lRetPE) == "L" .And. ! lRetPE
           lRet := .F.
           Break
        Endif

        // Validação para a opção de cancelar para processos cancelados.
        IF nRadio == 1  .AND. (EEC->EEC_STATUS==ST_PC) 
           MsgAlert(STR0198) //"Não é possível alterar o processo, pois o mesmo encontra-se cancelado."
           lLoop:= .T.
           Break                 
        Endif

        If lOkYS_PREEMB
           AE100CCGRV(.F.)
        EndIf
        
        If(lIntDraw .and. lOkEE9_ATO , ED3->(dbSetOrder(2)) ,)
        
        EE9->(dbSetOrder(2))
        If EE9->(dbSeek(cFilItem+EEC->EEC_PREEMB))

            While !EE9->(EOF()) .AND. ; 
               cFilItem+EEC->EEC_PREEMB==EE9->EE9_FILIAL+EE9->EE9_PREEMB

               If lIntDraw .and. lOkEE9_ATO .and. !Empty(EE9->EE9_ATOCON)
                  VoltaSaldoED3("C")
                  If lExistEDD  //GFC - 18/07/2003 - Drawback Anterioridade
                     EDD->(dbSetOrder(3))
                     If EDD->(dbSeek(cFilEDD+EE9->EE9_PREEMB+EE9->EE9_PEDIDO+EE9->EE9_SEQUEN+EE9->EE9_COD_I+EE9->EE9_ATOCON+EE9->EE9_SEQED3))
                        ACDelAnt()
                     EndIf
                  EndIf
               EndIf
              
               RECLOCK("EE9",.F.)
               If lIntDraw .and. lOkEE9_ATO
                  EE9->EE9_ATOCON := ""
                  EE9->EE9_SEQED3 := ""
                  EE9->EE9_QT_AC  := 0
                  EE9->EE9_VL_AC  := 0
               EndIf 
               //NCF - 25/05/2015 - "Cancelar por devolução"
               If lDevTotItEmb .and. nRadio == 3 
                  //EES_FILIAL+EES_PREEMB+EES_NRNF+EES_SERIE+EES_PEDIDO+EES_SEQUEN
                  If ChkFile("EES")
                     EES->(DbSetOrder(1))
                     If EES->(DbSeek( xFilial("EES") + AvKey(EE9->EE9_PREEMB,"EES_PREEM") + AvKey(EE9->EE9_NF,"EES_NRNF") + AvKey(EE9->EE9_SERIE,"EES_SERIE") + AvKey(EE9->EE9_PEDIDO,"EES_PEDIDO") + AvKey(EE9->EE9_SEQUEN,"EES_SEQUEN")  )) 
                        EES->(RecLock("EES",.F.))
                        
						/*
						If EES->EES_QTDE < EES->EES_QTDDEV
                           nValDev := (EES->EES_QTDORI - EES->EES_QTDDEV) * (EES->EES_QTDORI / EES->EES_VLNFM) 
                        Else
                           nValDev := EES->EES_VLNFM
                        EndIF                        
						*/

						   EES->EES_QTDE   := 0
                        EES->EES_QTDDEV := EES->EES_QTDORI
                        EES->EES_VALDEV := EES->EES_VLNFM
                        EES->(MsUnLock())
                     EndIf
                  EndIf               
               EndIf
               
               If nRadio == 1                          //NCF - 25/05/2015 - "Cancelar por devolução"
                  EE9->EE9_STATUS := ST_PC
               ElseIf If( lDevTotItEmb , nRadio == 3, .F.)
                  EE9->EE9_STATUS := ST_CD
                  EE9->EE9_SLDINI := 0
               EndIf
               
               EE9->(MsUnlock())
              
               EE9->(DBSKIP(1))
            Enddo
        Endif
        If(lIntDraw .and. lOkEE9_ATO , ED3->(dbSetOrder(1)) ,)

        If nRadio == 1 .Or. If( lDevTotItEmb , nRadio == 3, .F.) //Cancelar   //NCF - 25/05/2015 - "Cancelar por devolução"
   
           
        
           /*
           //JPM - 29/12/04 - Atualização dos campos relativos a carta de crédito
           If lNRotinaLC .And. !Empty(EEC->EEC_LC_NUM)// .And. (!lIntermed .Or. cFilEx <> xFilial("EEC"))
              AE107DelLC()
           Endif
           */
        
           EEC->(RecLock("EEC",.F.))

           //cancelar pedido
           EEC->EEC_FIM_PE:=dDATABASE
           
           If nRadio == 1
              EEC->EEC_STATUS:=ST_PC        
           ElseIf nRadio == 3                        //NCF - 25/05/2015 - "Cancelar por devolução"
              EEC->EEC_STATUS:=ST_CD    
           EndIf
    
           //atualizar descricao de status
           DSCSITEE7(.T.,OC_EM)
           EEC->(MsUnlock())

        //If nRadio == 1  // Cancelar.
        
           If lIntermed
              cFil := If(SM0->M0_CODFIL==cFilBr,cFilEx,cFilBr)
              AE100CanEmb(cFil)

              /* by jbj - 18/04/05 - Caso o ambiente possua habilitado os tratamentos de MultiOffShore,
                                     o sistema  irá  cancelar automaticamente  os níveis  de  off-shore
                                     existentes. */
              If lMultiOffShore
                 aProcMultiOffShore := LoadEmbOffShore(SM0->M0_CODFIL,EEC->EEC_PREEMB)
                 For j:=1 To Len(aProcMultiOffShore)
                    Ae100CanEmb(cFilEx,aProcMultiOffShore[j][2])
                 Next
              EndIf
           EndIf
        EndIf

        //JPM - 29/12/04 - Atualização dos campos relativos a carta de crédito
        If lNRotinaLC .And. !Empty(EEC->EEC_LC_NUM)// .And. (!lIntermed .Or. cFilEx <> xFilial("EEC"))
           AE107DelLC()
        Endif

        If nRadio == 2  // Eliminar.

           //JPM - executa acerto no saldo dos itens do pedido e limpa campos de intermed. do proc de origem
           //If lProcReplicado
           //   Ae108AtuSld(.f.)
           //   Ae108LimpaInterm()
           ///EndIf

           If lIntermed
              If lMultiOffShore .And. EEC->EEC_INTERM $ cSim
                 aProcMultiOffShore := LoadEmbOffShore(SM0->M0_CODFIL,EEC->EEC_PREEMB,.t.)
                 For j:= 1 To Len(aProcMultiOffShore)
                    EEC->(DbGoTo(aProcMultiOffShore[j][3]))

                        xAtuPed   := Empty(EEC->EEC_NIOFFS)
                    lIsFilBr  := EEC->EEC_FILIAL  == cFilBr
                    lEliminar := (EEC->EEC_FILIAL == cFilEx .And. Empty(EEC->EEC_NIOFFS))

                        // JPM - 05/04/06 - Desvio para definir se o saldo será atualizado.
                        If ExistBlock("EECAE100")
                           ExecBlock("EECAE100",.F.,.F.,{"DEL_MULTI_OFFSHORE"})
                        EndIf
     
                        If !(lRet := Ae100DelEmb(lIsFilBr,nil,xAtuPed,lEliminar))
                           Break
                        EndIf
                 Next
              Else
                 lIsFilBr := (SM0->M0_CODFIL <> cFilEx)
                 If !(lRet :=  Ae100DelEmb(lIsFilBr,nil,nil,.t.))
                    lLoop := .F.
                    Break
                 EndIf
              EndIf            
           Else
              If !(lRet := Ae100DelEmb())
                 lLoop := .F.
                 Break
              EndIf
           EndIf
    //CRF
           If Type("oMacroCAPA") == "O" .And. Type("oMacroDet") == "O"
              oMacroCapa:ExcluiMacro()
              oMacroDet:ExcluiMacro()
           EndIf 
        Endif

        // *** caf 21/04/2001 Gravacao de parcelas de cambio com tratamento
        // de erros para evitar problemas com patch
        bLastHandler := ErrorBlock({||.t.})
        //Begin Sequence
        If !(lRet := AF200GPARC())
           lLoop := .F.
           Break
        EndIf
        //End Sequence
        ErrorBlock(bLastHandler)
        // ***

        If ExistBlock("EECPAE01")
           ExecBlock("EECPAE01",.F.,.F.,"EXCLUINDO TUDO")
        Endif
        
           //AOM - 27/04/2011 - Operacao Especial
        If AvFlags("OPERACAO_ESPECIAL") 
           oOperacao:SaveOperacao()
        EndIf
        
        lRet:=.T.
     EndIf
     
     End Sequence
     
     End Transaction
     
     ELinkClearID()     
     
     If lLoop
        lLoop:= .F.
        LOOP
     Endif

     EXIT
   Enddo

dbSelectArea(cOldArea)

RestOrd(aSaveOrd,.t.)

Return lRet
               
/*
Funcao      : AE100DETMAN(cPedido)
Parametros  : cPedido              
Retorno     : .T. 
Objetivos   : Permitir manutencao pedidos p/embarcar
Autor       : Heder M Oliveira
Data/Hora   : 28/01/99 11:47
Revisao     : Cristiano A. Ferreira
Obs.        : 11/08/1999 13:42
*/
Static Function AE100DetMan(cPedido)

   Local lRet  :=.T., nOldArea:=Select()
   Local nOpcA := 0
   Local oDlg, oBtnProc

   Local cBOTITULO:=AVSX3("EE7_PEDIDO",AV_TITULO)
   //Local bMarca, bDesMarca // , bTiraMark // By JPP - 26/04/2006 - 17:45 - Passou de local para private.

   Local bCont := {|| if(!empty(WorkIP->WP_FLAG),SumTotal(),) }
   Local cFileBak1, cFileBak2, cFileBak3, cFileBak4, cFileBak5, cFileBak6
   Local aPos, lInverte := .f.

   Local bSelProc := {|| cPedido:=AE100SLPE(cPedido,oMark) }
   /*
   Local bSelAll  := {|| MsAguarde({||MsProcTxt(STR0071),AE100markit(bTiraMark)},STR0017),oMark:oBrowse:Refresh(),;
                         If(Empty(WorkIP->WP_FLAG),If(!Empty(cItens),;
                            If(MsgYesNo(STR0105,STR0063),; //"Deseja visualizar problema(s) na seleção de item(ns) ?"###"Aviso"
                            AE100ShowIt(),),Nil),Nil)}
   */
   Local bSelAll := {|| MsAguarde({|| If(Type("oText") == "O",MsProcTxt(STR0071),.T.),Ae100SelAll()},STR0017) }
      
          
   
   Local cOldFilter := WorkIP->(dbFilter())
   Local bOldFilter := &("{|| "+if(Empty(cOldFilter),".t.",cOldFilter)+" }")
   
   Local lOk                            
   
   Local aCapDelete := aClone(aCInvDeletados)
   Local aDetDelete := aClone(aDInvDeletados)

   Local c2OldFilter, b2OldFilter
   Local oPanel1, oPanel2
  
   Private aButtons := {{"NOTE" /*"EDITABLE"*/,bSelProc,cBoTitulo},;
                      {"LBTIK",bSelAll ,STR0026,STR0189}};
  //                    {"FILTRO",FilterX3Brw(cAlias, oDlg, oMsSelect:oBrowse:Refresh()}} //"Marca/Desmarca Todos" , "Marc./Des."
 
   Private lChamada := .t. //JPM
   Private oGetPsLiq, oGetPsBru, oGetPreco, oGetItens, oGetPrecoI
   Private aTela[0][0],aGets[0],nUsado:=0

   //Private bOk     := {|| nOpcA:=1, oDlg:End()}
   Private bOk     := {|| If (AE108VldItDe(),(nOpcA:=1, oDlg:End()),) }
   
   Private bCancel := {|| oDlg:End()}

   Private oMark
   
   Private bMarca, bDesMarca
   
   Private oGet_X, cGet_X := ""

   If lConsolida 
      c2OldFilter := WorkGrp->(dbFilter())
      b2OldFilter := &("{|| "+if(Empty(c2OldFilter),".t.",c2OldFilter)+" }")
   EndIf
   
   Begin Sequence
      
      //AOM - 28/04/2011 - Inicializa procedimento de transação das Operações especiais
      If AvFlags("OPERACAO_ESPECIAL")
         oOperacao:InitTrans()
      EndIf
   
      CursorWait()
      
      If lIntDraw .and. lOkEE9_ATO
         aAdd(aButtons,{"AUTOM",{||MsAguarde({||AE100Apuracao(If(Inclui,"I","A"))},STR0082),oMark:oBrowse:Refresh()},STR0072/*,STR0190*/}) //"Apuração do Ato Concessorio" , "Ato Conces."
      EndIf
      
      ///////////////////////////////////////////////////////////////////////////
      //ER - 13/11/2008                                                        //
      //Botão que executa a rotina de preenchimento de Notas Fiscais de Entrada//
      //refrentes a mercadorias adquiridas com o fim especifico de Exportação. //
      ///////////////////////////////////////////////////////////////////////////
//      If lNfRemessa
      If Type("lNFRemessa") == "L" .And. lNfRemessa
         aAdd(aButtons,{"PEDIDO",{|| AE110VincNfEnt()},STR0220/*, STR0221*/}) // STR0220	"Vincular NFs de Entrada" //STR0221	"NFs Entr."
 
      EndIf
      
      //TDF - 15/03/2011
      aAdd(aButtons,{"FILTRO"  ,{|| FilterX3Brw("WorkIP", oDlg, cPedido), oMsSelect:oBrowse:Refresh() }, STR0222, STR0223}) //STR0222	"Filtrar registros" //STR0223	"Filtrar"
            
      IF Empty(cPedido)
         WorkIP->(dbGoTop())
         cPedido := WorkIP->EE9_PEDIDO
      Endif

      // ** By JBJ - 07/01/04  - 10:41 (Limpa o filtro p/ não gerar erro no 'copy to').
      WorkIp->(DbClearFilter())

      cFileBak1 := CriaTrab(,.f.)
      dbSelectArea("WorkIP")
      DbGoTop() // JPM - 17/03/06 - Dar DbGoTop antes dos 'Copy To' para não gerar erro em CTree.
      copy to (cFileBak1+GetdbExtension())

      // ** By JBJ - 07/01/04  - 10:43 (Restaura o filtro).
      If !Empty(cOldFilter)
         WorkIp->(DbClearFilter())
         WorkIP->(DbSetFilter(bOldFilter,cOldFilter))
         WorkIP->(dbGoTop())
      Endif   
      
      cFileBak2 := CriaTrab(,.f.)
      dbSelectArea("WorkEm")
      DbGoTop() // JPM - 17/03/06 - Dar DbGoTop antes dos 'Copy To' para não gerar erro em CTree.
      copy to (cFileBak2+GetdbExtension()) 

      If EECFlags("INVOICE") //By OMJ - 22/06/2005 15:35 - Tratamento de Invoice

         cFileBak3 := CriaTrab(,.f.)
         dbSelectArea("WorkInv")
         DbGoTop() // JPM - 17/03/06 - Dar DbGoTop antes dos 'Copy To' para não gerar erro em CTree.
         copy to (cFileBak3+GetdbExtension()) 

         cFileBak4 := CriaTrab(,.f.)
         dbSelectArea("WorkDetInv")
         DbGoTop() // JPM - 17/03/06 - Dar DbGoTop antes dos 'Copy To' para não gerar erro em CTree.
         copy to (cFileBak4+GetdbExtension()) 

      EndIf
      // ** JPM - 21/10/05 - Controle de quantidades entre filiais Br e Ex      
      If lConsolida
         WorkGrp->(DbClearFilter())

         cFileBak5 := CriaTrab(,.f.)
         dbSelectArea("WorkGrp")
         copy to (cFileBak5+GetdbExtension()) 
         
         If !Empty(c2OldFilter)
            WorkGrp->(DbSetFilter(b2OldFilter,c2OldFilter))
            WorkGrp->(dbGoTop())
         Endif
         
         cFileBak6 := CriaTrab(,.f.)
         dbSelectArea("WorkOpos")
         copy to (cFileBak6+GetdbExtension()) 

      EndIf
      // **
      
      // ** AAF 02/08/05 - Guarda as apropriações já realizadas.
      If lIntDraw
         aOldAprop := aClone(aApropria)
      Endif
      // **
      CursorArrow()

      /*
      Alterado o code block bMarca para permitir marcação dos itens individualmente, quando o MV_AVG0067 = .T..
      Autor: Alexsander Martins dos Santos
      Data e Hora: 04/08/2004 às 15:51

      bMarca := {|| lOk := AE100DETIP(),;
                   IF(AE100GPV(lOK),AE100MarkNF(.T.),),;
                   oMark:oBrowse:Refresh() }
      */
      /* JPM - 24/10/05 - Criada função para facilitar a edição do bloco
      bMarca := {|| If(AE100GPV(AE100DETIP()) .And. !Empty(WorkIP->EE9_NF), AE100MarkNF(.T.),), oMark:oBrowse:Refresh()}
      */
      bMarca := {|| Ae100Marca() }

      // CAF 16/06/2000 Integracao Faturamento
/*    bTiraMark := {|| WorkIP->WP_FLAG:="",;          // By JPP - 26/04/2006 - 17:45 - Passou de local para private.
                       WorkIP->WP_SLDATU += WorkIP->EE9_SLDINI,;
                       WORKIP->WP_OLDINI := WorkIP->EE9_SLDINI,;
                       WorkIP->EE9_SLDINI := 0,;
                       SubTotal(),;
                       WorkIP->EE9_PRCTOT := 0,;
                       WorkIP->EE9_PRCINC := 0,;
                       If(!lLibPes,WorkIP->EE9_PSLQTO := 0,),; // JPM - !lLibPes - 23/02/06 - Não zerar os pesos quando for digitação manual.
                       If(!lLibPes,WorkIP->EE9_PSBRTO := 0,),;
                       WorkIP->EE9_QTDEM1 := 0,;
                       AEAntMarca(2) }
*/
      /*
      Alterado o code block bDesMarca para permitir desmarcar itens individualmente, quando o MV_AVG0067 = .T..
      Autor: Alexsander Martins dos Santos
      Data e Hora: 04/08/2004 às 15:51

      bDesMarca := {|| Eval(bTiraMark),;
                       IF(AE100GPV(.T.),AE100MarkNF(.F.,bTiraMark),),;
                       oMark:oBrowse:Refresh(),;
                       SysRefresh() }
      */ 

      /* by CAF 16/02/2005
      bDesMarca := {|| Eval(bTiraMark),;
                       If(lIntegra .and. !lSelNotFat, AE100MarkNF(.F., bTiraMark),),;
                       oMark:oBrowse:Refresh()}
      */
      bDesMarca := {|| Eval(bTiraMark),;
                       AE100PrecoI(),;
                       If((lIntegra .Or. AvFlags("EEC_LOGIX")) .and. !Empty(WorkIP->EE9_NF), AE100MarkNF(.F., bTiraMark),),;
                       oMark:oBrowse:Refresh()}

      IF ! Empty(M->EEC_PEDREF)
         cPedido := M->EEC_PEDREF
      Endif

      // Não mostra nenhum registro na primeira vez, força o usuário digitar o processo.
      If lConsolida
         WorkGrp->(DbClearFilter())
         WorkGrp->(DbSetFilter({||.f.},".f."))
      Else
         WorkIP->(DbClearFilter())
         WorkIP->(DbSetFilter({||EE9_PEDIDO==" "},"EE9_PEDIDO==' '"))
      EndIf

      /*
      AMS - 24/06/2005. Criação do ponto de entrada para customizar a rotina de marca/desmarca de itens.
      */
      If ExistBlock("EECAE100")
         ExecBlock("EECAE100", .F., .F., {"PE_MARK_OK"})
      EndIf

      DEFINE MSDIALOG oDlg TITLE STR0027+cPEDIDO FROM DLG_LIN_INI,DLG_COL_INI TO DLG_LIN_FIM,DLG_COL_FIM OF oMainWnd PIXEL //"Seleção de Itens do Proc. Exportação "

         //wfs - Separação da tela em dois paineis
         oPanel1:= TPanel():New(0, 0, "",oDlg, , .F., .F.,,, (oDlg:nRight-oDlg:nLeft), (oDlg:nBottom-oDlg:nTop)*0.15, , )
         oPanel2:= TPanel():New(0, 0, "",oDlg, , .F., .F.,,, (oDlg:nRight-oDlg:nLeft), (oDlg:nBottom-oDlg:nTop)*0.75, , )
       
         @ 18,04 SAY  STR0028 PIXEL of oPanel1//"No. Proc.Exp.: "
         @ 18,48 MSGET cPEDIDO SIZE 60,7 WHEN .F. PIXEL of oPanel1

         @ 32,04 SAY STR0029 PIXEL of oPanel1//"Dt.Processo  : "
         @ 32,48 MSGET EE7->EE7_DTPROC SIZE 40,7 WHEN .F. PIXEL of oPanel1

         //Direcionar o foco para esta get quando a função AE100SLPE for chamada para evitar erro na msselect
         @200,200 MsGet oGet_x Var cGet_x Of oDlg

         aPos := PosDlg(oDlg)
         aPos[1] := 48
         aPos[3] -= 5
         If lConsolida
            //oMark := MsSelect():New("WorkGrp","WP_FLAG",,aGrpBrowse,@lInverte,@cMarca,aPos,,,oPanel2)
            oMark := MsSelect():New("WorkGrp","WP_FLAG",,aGrpBrowse,@lInverte,@cMarca,,,,oPanel2)
            oMark:bAval := {|| If(WorkGrp->WP_FLAG="N",Eval(bMarca),If(AEAntVal(),Ae100Desmarca(),))  } 
            oMark:oBrowse:aColumns[1]:lBitmap := .t.
            oMark:oBrowse:aColumns[1]:lNoLite := .T.
            oMark:oBrowse:aColumns[1]:bData := {|| If(WorkGrp->WP_FLAG = "N","LBNO",If(WorkGrp->WP_FLAG = "P","AVGOIC1"/*"AVGLBPAR1"*/,"LBOK")) }//RMD - 18/05/07 - Atualização da imagem utilizada
         Else
            //oMark := MsSelect():New("WorkIP","WP_FLAG",,aCampoPIT,@lInverte,@cMarca,aPos,,,oPanel2)
            oMark := MsSelect():New("WorkIP","WP_FLAG",,aCampoPIT,@lInverte,@cMarca,,,,oPanel2)
            oMark:bAval := {|| if(Empty(WorkIP->WP_FLAG),Eval(bMarca),If(AEAntVal(),Ae100Desmarca(),))  }
         EndIf
         
         //wfs - alinhamento de tela
         oDlg:lMaximized := .T.
         oMark:oBrowse:Align:= CONTROL_ALIGN_ALLCLIENT
         oPanel1:Align:= CONTROL_ALIGN_TOP
         oPanel2:Align:= CONTROL_ALIGN_ALLCLIENT
      
      ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,bOk,bCancel,,aButtons),Eval(bSelProc))

      WorkIP->(DBCLEARFILTER())
      If lConsolida
         WorkGrp->(DbClearFilter())
      EndIf
      
      AE100VlrSCob()  // GFP - 12/11/2012

      IF nOpcA != 1 // Cancel
         CursorWait()              
         M->EEC_PESLIQ:=M->EEC_PESBRU:=M->EEC_TOTITE:=M->EEC_TOTPED:=0
         dbSelectArea("WorkIP")
         zap
         append from (cFileBak1)
         dbGoTop()
         dbEval(bCont)
                                               
         dbSelectArea("WorkEm")
         zap
         append from (cFileBak2)
         
         If EECFlags("INVOICE") //By OMJ - 22/06/2005 15:35 - Tratamento de Invoice

            dbSelectArea("WorkInv")
            zap
            append from (cFileBak3)

            dbSelectArea("WorkDetInv")
            zap
            append from (cFileBak4)

            aCInvDeletados := aClone(aCapDelete)
            aDInvDeletados := aClone(aDetDelete)                                      
         
         EndIf
         
         // ** JPM - 21/10/05 - Controle de quantidades entre filiais Br e Ex
         If lConsolida
            dbSelectArea("WorkGrp")
            zap
            append from (cFileBak5)

            dbSelectArea("WorkOpos")
            zap
            append from (cFileBak6)
         EndIf
         // ** 

         CursorArrow()
         
         // ** AAF 02/08/05 - Guarda as apropriações já realizadas.
         If lIntDraw
            aApropria := {}
            aApropria := aOldAprop
            
            //WFS 05/09/11
            //Se a gravação da seleção de itens for cancelada, a apropriação também deve ser desfeita.
            //Para os processos que já possuem ato concessório vinculado, o controle do que já está gravado é realizado pelo array aApropria,
            //e, neste caso, a work não chega a ser recriada.
            If Select("WorkAnt") > 0
               WorkAnt->(DBCloseArea())
            EndIf
            
         Endif
         // **
         
         IF(AvFlags("OPERACAO_ESPECIAL"),oOperacao:EndTrans(.F.),) /*AOM - Encerra o processo de transição*/
         WorkIP->(dbGoTop())
         WorkEm->(dbGoTop())
      Else

         If lBackTo .and. Len(aColsBtb) > 0
            AP106VlInv(OC_EM)
         EndIf         
         
         If EECFlags("COMISSAO")
            EECTotCom(OC_EM,, .T.)
         EndIf
         If EECFlags("INVOICE") //By OMJ - 22/06/2005 15:35 - Tratamento de Invoice
            Ae108ApDesp(.T.)                     
         EndIf

         IF(AvFlags("OPERACAO_ESPECIAL"),oOperacao:EndTrans(.T.),) /*AOM - Encerra o processo de transição*/
         /*
         AMS - 20/12/2004 às 10:54. Na alteração dos itens à embarcar, a flag lNFCompara recebe o valor .F.
                                    para que a qtde dos itens do embarque seja comparado com a qtde dos itens
                                    da NF.
         */
         //lNFCompara := .F. nopado por WFS em 31/05/2010 - o campo quantidade é bloqueado para alteração.
         
         If EEC->(FieldPos("EEC_INFGER")) # 0  // GFP - 28/05/2014
            M->EEC_VMINGE := GeraInfGerais()
         EndIf
         
      Endif
      
      If EEC->(FieldPos("EEC_VLRIE")) # 0 .AND. WorkIP->(FieldPos("EE9_VLRIE")) > 0 // GFP - 17/12/2015 - LRS - 21/01/2016
         M->EEC_VVLIE := AE100VLRIE(1)
      EndIf
      
      FErase(cFileBak1+GetDBExtension())
      FErase(cFileBak2+GetDBExtension())

      If EECFlags("INVOICE") //By OMJ - 22/06/2005 15:35 - Tratamento de Invoice
         FErase(cFileBak3+GetDBExtension())
         FErase(cFileBak4+GetDBExtension())
      EndIf

      IF !Empty(cOldFilter)
         WorkIP->(dbSetFilter(bOldFilter,cOldFilter))
         WorkIP->(dbGoTop())
         If ValType(oMsSelect:oBrowse) = "O"
            oMsSelect:oBrowse:Refresh()
         EndIf
      Endif

      If !Empty(c2OldFilter)
         WorkGrp->(DbSetFilter(b2OldFilter,c2OldFilter))
         WorkGrp->(dbGoTop())
         If ValType(oMsSelect:oBrowse) = "O"
            oMsSelect:oBrowse:Refresh()
         EndIf
      Endif

      // FJH 08/02/06
      If GetMV("MV_AVG0119",,.F.) .and. EE9->(FieldPos("EE9_DESCON")) > 0
         EECCALCDESC("Q")
      Endif
      Ae100PrecoI()
   End Sequence
   If(lConsolida,WorkOpos->(DbClearFilter()),)
   dbSelectArea(nOldArea)
   
   If GetMv("MV_EEC0037",,.F.)  // GFP - 07/01/2014
      nTotPesBru := M->EEC_PESBRU
   EndIf
   
Return lRet

/*
Funcao      : AE100SelAll()
Parametros  : 
Retorno     : Nil
Objetivos   : Marcar/Desmarcar todos (simplificar bSelAll)
Autor       : João Pedro Macimiano Trabbold
Data/Hora   : 21/10/05
Obs.        :
*/
*--------------------*
Function Ae100SelAll()
*--------------------*

Begin Sequence
   
   AE100MarkIt(bTiraMark)
   oMark:oBrowse:Refresh()
   
   If !Empty(cItens)
      If MsgYesNo(STR0105,STR0063) //"Deseja visualizar problema(s) na seleção de item(ns) ?"###"Aviso"
         AE100ShowIt()
      EndIf
   EndIf
   
   If lConsolida
      Ap104LoadGrp()  // Atualiza os agrupamentos de itens
   EndIf
   
End Sequence

Return Nil

/*
Funcao      : AE100Marca()
Parametros  : 
Retorno     : Nil
Objetivos   : Marcar Item ou Consolidação de Itens (Simplificar edição do bMarca)
Autor       : João Pedro Macimiano Trabbold
Data        : 21/10/05
Obs.        :
*/
*-------------------*
Function Ae100Marca()
*-------------------*
Local aFilter, nRec, aItens := {}, i, lRetIp := .F., lGpv

Begin Sequence                       
   If lConsolida
      nRec := WorkGrp->(RecNo())
      aFilter := Ae104GrpFilter() // seta o filtro na WorkIp, baseado na WorkGrp
      WorkIp->(DbGoTop())
      While WorkIp->(!EoF())
         WorkIp->(AAdd(aItens,{RecNo(),WP_FLAG}))
         WorkIp->(DbSkip())
      EndDo
      WorkIp->(DbGoTop())
   EndIf
   
   lRetIp := Ae100DetIp()
   
   If lConsolida 
      EECRestFilter(aFilter[1]) // restaura filtro anterior
   EndIf
   
   If lRetIp
      lGpv := Ae100GPV()
      If lConsolida
         For i := 1 To Len(aItens)
            WorkIp->(DbGoTo(aItens[i][1]))
            If Empty(aItens[i][2]) .And. !Empty(WorkIP->WP_FLAG) // se o item foi marcado
               AE108VlMark(.T.)
               If lGpv .And. !Empty(WorkIP->EE9_NF)
                  cFiltroAtu := WorkIp->(DbFilter())
                  WorkIp->(DbClearFilter())
                  WorkIp->(DbSetFilter((&("{||" + cFiltroAtu + "}")), cFiltroAtu))
                  AE100MarkNF(.T.)
               EndIf
            ElseIf !Empty(aItens[i][2]) .And. Empty(WorkIP->WP_FLAG) // se o item foi desmarcado
               Eval(bDesmarca)
            EndIf
         Next
      Else
         If lGpv
            If !Empty(WorkIP->EE9_NF)
               AE100MarkNF(.T.)
            EndIF
         EndIf
      EndIf
   EndIf

   If lConsolida
      If lRetIp
         If !lGpv
            Ae104GrpFilter() // só os itens do grupo. Atualizará apenas um registro da WorkGrp.
         EndIf
         Ap104LoadGrp() // atualiza os grupos
         If !lGpv
            EECRestFilter(aFilter[1])
         EndIf
      EndIf
      WorkGrp->(DbGoTo(nRec))
   EndIf


End Sequence                          

If Type("aFilter") == "A"
   EECRestFilter(aFilter[1]) // restaura filtro anterior
EndIf

oMark:oBrowse:Refresh()

Return Nil

/*
Funcao      : AE100Desmarca()
Parametros  : Nenhum
Retorno     : Nil
Objetivos   : Desmarcar Item ou Consolidação de Itens (Simplificar edição do bDesMarca)
Autor       : João Pedro Macimiano Trabbold
Data        : 24/10/05
Obs.        :
*/
*----------------------*
Function Ae100Desmarca()
*----------------------*
Local aFilter, nRec, nRecIp

Begin Sequence

   If lConsolida
      nRec := WorkGrp->(RecNo())
      aFilter := Ae104GrpFilter() // seta o filtro na WorkIp, baseado na WorkGrp
      WorkIp->(DbGoTop())
      While WorkIp->(!EoF())
         If !Empty(WorkIp->WP_FLAG)
            nRecIp := WorkIp->(RecNo())
            EECRestFilter(aFilter[1]) // restaura filtro somente por pedido
            WorkIp->(DbGoTo(nRecIp))
            Eval(bDesmarca)
            EECRestFilter(aFilter[2]) // restaura filtro por agrupamentos
            WorkIp->(DbGoTo(nRecIp))
         EndIf
         WorkIp->(DbSkip())
      EndDo
      Ap104LoadGrp()
      EECRestFilter(aFilter[1])
      
      WorkGrp->(DbGoTo(nRec))
      
      If lConsolOffShore
         aFilter := Ae104GrpFilter(,"WorkOpos") // seta o filtro na WorkOpos, baseado na WorkGrp
         WorkOpos->(DbGoTop())
         While WorkOpos->(!EoF())
            If !Empty(WorkOpos->WP_FLAG)
               WorkOpos->WP_FLAG := "  "
               WorkOpos->WP_SLDATU  += WorkOpos->EE9_SLDINI
               WorkOpos->WP_OLDINI  := WorkOpos->EE9_SLDINI
               WorkOpos->EE9_SLDINI := 0
            EndIf
            WorkOpos->(DbSkip())
         EndDo
         EECRestFilter(aFilter[1])
         WorkGrp->(DbGoTo(nRec))
      EndIf
   Else
      If VldOpeAE100("DESMARC_IT")//AOM - 28/04/2011 - Operacao especial              
         Eval(bDesmarca)
      EndIf
   EndIf
   
End Sequence

If Type("aFilter") == "A"
   EECRestFilter(aFilter[1]) // restaura filtro anterior
EndIf

oMark:oBrowse:Refresh()

Return Nil

/*
Funcao      : AE100SLPE()
Parametros  : Nenhum
Retorno     : Processo exportacao
Objetivos   : Selecionar processos de exportacao
Autor       : Heder M Oliveira
Data/Hora   : 27/01/99 13:46
Revisao     :
Obs.        :
*/
Static Function AE100SLPE(cPedido,oMark)
   Local cRet := cPedido, cTITULO:=AVSX3("EE7_PEDIDO",AV_TITULO)
   Local cARQF3 := "EE7", oDlg, nOLDAREA:=SELECT()
   Local bValid := {||AEPEDCRIT(cPedido)}, nOpcA:=0, lITPED:=.T.
   Local oPanel
   
   Begin Sequence
   
       IF EXISTBLOCK("AE100SLPE",.F.,.F.)
           cBlock := EXECBLOCK("AE100SLPE",.F.,.F.)
           If ValType(cBlock)=="C"
              Return cBlock
           EndIf
       End If
   
      While .T.
         nOpcA:=0
         
         DEFINE MSDIALOG oDlg TITLE STR0030+cTITULO From 9,0 To 22,50 OF oMAINWND //"Seleção de "
            
            oPanel:= TPanel():New(0, 0, "", oDlg,, .F., .F.,,, (oDlg:nRight-oDlg:nLeft), (oDlg:nBottom-oDlg:nTop))
            
            @ 0.4,0.8 TO 3.4,24.3 LABEL cTITULO+STR0031 of oPanel            
            
            @ 1.4,1.2 MSGET cPedido SIZE 80,8 F3 cArqF3 VALID (NaoVazio(cPEDIDO)) PICTURE AVSX3("EE7_PEDIDO",AV_PICTURE) of oPanel
            
            //wfs - alinhamento de tela
            oPanel:Align:= CONTROL_ALIGN_ALLCLIENT         
         
         ACTIVATE MSDIALOG oDlg ON INIT ;
            EnchoiceBar(oDlg,{||nOpcA:=1,If(Eval(bValid),oDlg:End(),nOpcA:=0)},;
                   {||nOpcA:=0,oDlg:End()}) CENTERED

         IF nOpcA == 1
            WorkIP->(DBCLEARFILTER())
            WorkIP->(dbGoTop()) 

            If lConsolida
               WorkOpos->(DbClearFilter())
               WorkOpos->(DbGoTop()) 
               WorkGrp->(DbClearFilter())
               WorkGrp->(DbGoTop()) 
            EndIf
            //NCF - 11/03/2015
            If AvFlags('EEC_LOGIX')
               aOpcPedFat := {}
               Do While WorkIP->(!Eof())
                  If ( nPosWkIP := aScan(aOpcPedFat, {|x| AvKey(x[1],'EE9_PEDIDO') == WorkIP->EE9_PEDIDO   } ) ) == 0
                     aAdd( aOpcPedFat , { WorkIP->EE9_PEDIDO, If( Empty(WorkIP->EE9_NF),.T.,.F.)  }  )   
                  Else
                     aOpcPedFat[nPosWkIP][2] := If( Empty(WorkIP->EE9_NF),.T.,.F.)
                  EndIf
                  WorkIP->(DbSkip())
               EndDo
               WorkIP->(dbGoTop())
            EndIf

            PROCESSA({||lITPED:=EECPME01(cPEDIDO)},STR0032+cTitulo,STR0033) //"Gravando informa‡äes do "###"Preparação de Embarque"

            IF !(lITPED)
               Help(" ",1,"AVG0000625") // MsgStop("Não existem itens disponíveis para este Processo!","Aviso")
               Loop
            Endif

            cRET:=cPEDIDO
            //WorkIP->(DBSETFILTER({||EE9_PEDIDO==cPEDIDO},"EE9_PEDIDO=='"+cPEDIDO+"'"))
            //TDF 30/03/2011
            WorkIP->(DBSETFILTER({||EE9_PEDIDO==cPEDIDO},"EE9_PEDIDO=='"+cPEDIDO+"'" + If(Empty(cUserFiltroEE9), "", ".And. " + cUserFiltroEE9)))
            WorkIP->(dbGoTop())
            
            If lConsolida
               WorkOpos->(DbSetFilter({||WorkOpos->EE9_PEDIDO==cPedido},"WorkOpos->EE9_PEDIDO=='"+cPedido+"'"))
               WorkOpos->(dbGoTop())
               WorkGrp->(DbSetFilter({||WorkGrp->EE9_PEDIDO==cPedido},"WorkGrp->EE9_PEDIDO=='"+cPedido+"'"))
               WorkGrp->(DbGoTop())
            EndIf

            oMark:oBrowse:ResetLen()
            oMark:oBrowse:Refresh()
            //Para evitar erro de perda de referência do objeto da MsSelect
            oGet_X:SetFocus()
         Endif

         Exit
      Enddo
      
   End Sequence
   
   dbSelectArea(nOldArea)
    
Return cRet

/*
Funcao      : AEPEDCRIT(cPEDIDO)
Parametros  : cPEDIDO
Retorno     : .t. /.f.
Objetivos   : Validar processo exportacao escolhido
Autor       : Heder M Oliveira
Data/Hora   : 05/02/99 14:23
Revisao     :
Obs.        :
*/
Function AEPEDCRIT(cPEDIDO)
    Local lRet:=.T.,cOldArea:=select(), lRetPe
    
    Private lB2BFat := IsProcNotFat()
  
    Begin Sequence
        EE7->(dbSetOrder(1))
        EE7->(dbSeek(XFILIAL("EE7")+cPEDIDO))

        //Do Case
           //Case lConsign
           // PLB 12/09/06 - Permitir a validacao dos outros itens mesmo com lConsign = True
           If lConsign
              If (cTipoProc == PC_VR .Or. cTipoProc == PC_VB)
                 If EE7->EE7_TIPO <> PC_VC
                    MsgStop(STR0157, STR0035)//"O pedido informado não pode ser utilizado pois é de tipo diferente do Embarque."###"Atenção"
                    lRet := .F.
                    Break
                 EndIf
              ElseIf cTipoProc <> EE7->EE7_TIPO
                 MsgStop(STR0157, STR0035)//"O pedido informado não pode ser utilizado pois é de tipo diferente do Embarque."###"Atenção"
                 lRet := .F.
                 Break
              EndIf
           EndIf
              
        Do Case
           Case EE7->EE7_STATUS == ST_RV
               MsgStop(STR0129, STR0035) //"O pedido selecionado não pode ser integrado ao embarque, por ser um pedido especial, gerado para R.V. sem vinculação."
               lRet := .F.
               Break

           Case EE7->EE7_IMPORT+EE7->EE7_IMLOJA # M->EEC_IMPORT+M->EEC_IMLOJA
                HELP(" ",1,"AVG0000626") // MsgStop("O importador do pedido é diferente do importador do processo atual !","Atenção")
                lRet:= .f.

           Case lIntegra .AND.;
                (EE7->(FIELDPOS("EE7_GPV")) = 0 .OR. EE7->EE7_GPV $ cSIM)
                *
                // Integrado com sigafat nao verifica status
                Break

           // AMS - 16/03/2004 às 16:42. Case EE7->EE7_STATUS $ ST_PC+ST_SC+ST_LC+"Z"//Z-Customizacao Esmaltec
           Case EE7->EE7_STATUS $ ST_PC+ST_SC+ST_LC
                MSGSTOP(STR0034+Tabela("YC",EE7->EE7_STATUS),STR0035) //"Processo "###"Atenção"
                lRet:=.F.
                Break
                
           // ** AAF 14/09/04 - Valida pedido para Back to Back
           Case lBACKTO .AND. !AP106Valid("EM_VAL_PEDIDO")
                //Verifica se o Pedido é o mesmo do primeiro item inserido em Caso de Back to Back
                lRet := .F.
                Break
           // **
        End Case

        /* by jbj - 11/04/05 - Neste ponto o sistema irá  validar se o  pedido poderá  ser selecionado  para
                               embarque na  filial do  exterior, visto  que, para  processos com off-shore o
                               embarque deverá ser realizado no brasil e criado automaticamente pelo sistema
                               na filial de off-shore. */

        If lIntermed // .And.  SM0->M0_CODFIL == cFilEx  // PLB 12/09/06 - Validacao na funcao AE108VldSelPel
           If !Ae108VldSelPed(cPedido)
              lRet:=.f.
              Break
           EndIf
        EndIf

        // ** By JBJ - 09/01/04 - Pto de Entrada para validacao da selecao de pedidos.
        If ExistBlock("EECAE100")
           lRetPE := ExecBlock("EECAE100",.f.,.f.,{"PE_VLDSELPED",cPedido})

           IF ValType(lRetPE) == "L" .And. !lRetPe
              lRet:=.f.
           Endif
        Endif

    End Sequence
    
    dbSelectArea(cOldArea)
Return lRet

/*
Funcao      : AE100TTELA()
Parametros  : lTela:= .T. desenha tela
                      .F. refresh gets
              aPos := {Y inicial, X inicial, Y final, X final}
Retorno     : Nenhum
Objetivos   : Apresentar detalhe com totais
Autor       : Heder M Oliveira
Data/Hora   : 27/01/9917:51 
Revisao     :
Obs.        :
*/
Function AE100TTELA(lTela, aPos, oPanel2)

   Local cUm_Peso := "Kg"
   //Local nTotVlrSCob := 0   // GFP - 31/10/2012
   Local nRecnoIP
   Local nTOTPEDCOM
   Private oRodape
   Private nL1,nL2,nC1,nC2,nC3,nC4 

   //WFS 22/04/09 - Para verificar se houve alteração na unidade de medida da capa do processo
   Static cOldUn:= ""
   
   If !INCLUI .AND. !lTela
      cOldUn:= EEC->EEC_UNIDAD
   Endif    
   
   // SVG - 01/07/2010 -
   If Type ("lDrawSC") == "L" .and. lDrawSC .And. EE9->(FieldPos("EE9_VLSCOB")) > 0
      //DFS - Tratamento para não dar loop infinito ao desmarcar um item e cacelar a operação no Embarque
      If !lConsolida
         nRecnoIp := WorkIp->(Recno())
         WorkIp->(dbGoTop())
         /*  Nopado por GFP - 12/11/2012
         While WorkIp->(!EOF())
            nTotVlrSCob += WorkIp->EE9_VLSCOB 
            WorkIp->(dbSkip())
         EndDo
         */
         If lTela  // GFP - 12/11/2012
            AE100VlrSCob()  
         EndIf
         WorkIp->(DbGoTo(nRecnoIp))    
      EndIf
   EndIf
   Begin Sequence

      // *** CAF 17/04/2001 Unidade de Medida do Peso ...
      IF Type("M->EEC_UNIDAD") <> "U" 
         // nopado por AOM - 26/03/2010
         /*EE2->(dbSetOrder(1))    
         IF EE2->(dbSeek(xFilial()+MC_TUNM+TM_GER+M->EEC_IDIOMA+M->EEC_UNIDAD))
            IF !Empty(EE2->EE2_DESCMA)
               cUm_Peso := AllTrim(EE2->EE2_DESCMA)
            Endif
         Elseif !Empty(M->EEC_UNIDAD)
            cUm_Peso := M->EEC_UNIDAD
         Endif*/
         
         If !Empty(M->EEC_UNIDAD)  //AOM - 21/05/2010
            cUm_Peso := M->EEC_UNIDAD
         Endif
      Endif
      // *** CAF 17/04/2001 Unidade de Medida do Peso ...
      
      //WFS - 22/04/09 ---
      /*Atualização dos pesos na capa do embarque de exportação sempre que houver alteração da unidade
        na capa do processo.*/
      If lTela .And. !Empty(M->EEC_UNIDAD)
         cOldUn:= cUm_Peso
      EndIf
      
      If !lTela .And. Upper(cOldUn) <> Upper(cUm_Peso)
         If AvTransUnid(Upper(cOldUn), Upper(cUm_Peso), , M->EEC_PESBRU, .T.) == Nil
            MsgInfo(STR0224 + AllTrim(cOldUn) + STR0225 + AllTrim(cUm_Peso) + STR0226 + ENTER +; //STR0224	"A conversão de " //STR0225	" para " //STR0226	" não está cadastrada."
                    STR0227, STR0035) //Atenção //STR0227	"Acesse Atualizações/ Tabelas Siscomex para realizar o cadastro."
            M->EEC_UNIDAD:= cOldUn
            Break
         Else
            M->EEC_PESBRU:= AvTransUnid(Upper(cOldUn), Upper(cUm_Peso), , M->EEC_PESBRU, .F.)
            M->EEC_PESLIQ:= AvTransUnid(Upper(cOldUn), Upper(cUm_Peso), , M->EEC_PESLIQ, .F.)
            cOldUn:= cUm_Peso
         EndIf
      EndIf
      //--- 
      
      IF lTela
         nL1:= 4//aPos[1]+6 /* 126 */
         nL2:= nL1+9 /* 135*/
         nL3:= nL2+9
         
         nTamCol := (aPos[4]-aPos[2])/6
   
         nC1:=aPos[2]+1 /* 02 */
         nC2:=nC1+nTamCol /* 50 */
         nC3:=nC2+nTamCol /* 120 */
         nC4:=nC3+nTamCol /* 162 */
         nC5:=nC4+nTamCol  // GFP - 11/04/2014
         nC6:=nC5+nTamCol  // GFP - 11/04/2014
   
         //@ 120,01 TO 143,310 PIXEL
         @ aPos[1],aPos[2] TO aPos[3]+10,aPos[4] PIXEL OF oPanel2//oRodape  // SVG - 01/07/2010 -
         
         //ER - 31/05/2007
         If ExistBlock("EECAP100")
            ExecBlock("EECAP100",.F.,.F.,{"ROD_CAPA_EMB",aPos})
         EndIf         
                 
         @ nL1,nC1 SAY STR0036 PIXEL SIZE 50,7 OF oPanel2//"Total Itens"
         @ nL1,nC5 SAY oSayPesLiq VAR STR0037+cUm_Peso PIXEL SIZE 50,7 OF oPanel2//oRodape //"Peso Liquido "
         @ nL2,nC1 SAY STR0038+M->EEC_MOEDA PIXEL SIZE 50,7 OF oPanel2//oRodape //"Total Embarque "
         @ nL2,nC5 SAY oSayPesBru VAR STR0039+cUm_Peso PIXEL SIZE 50,7 OF oPanel2//oRodape //"Peso Bruto "
         // SVG - 01/07/2010 -
         If Type ("lDrawSC") == "L" .and. lDrawSC .And. EE9->(FieldPos("EE9_VLSCOB")) > 0
            @ nL3,nC1 SAY oSayVlrSCob VAR STR0197 PIXEL SIZE 50,7 OF oPanel2//oRodape // "Vlr Tot S/ Cob"
            @ nL3,nC2 MSGET oVlrTotSCob   VAR nTotVlrSCob   PICTURE cITEPIC WHEN .F. SIZE 65,6 RIGHT PIXEL OF oPanel2//oRodape        
         EndIf

         @ nL1,nC2 MSGET oItens   VAR M->EEC_TOTITE   PICTURE cITEPIC WHEN .F. SIZE 65,6 RIGHT PIXEL OF oPanel2//oRodape
         @ nL1,nC6 MSGET oLiquido VAR M->EEC_PESLIQ   PICTURE cPLIPIC WHEN .F. SIZE 65,6 RIGHT PIXEL OF oPanel2//oRodape
         
         If AvFlags("EEC_LOGIX")
         	//RMD - 09/12/13 - Quando integrado ao Logix, considerar o valor da comissão a deduzir no total do processo. 
         	nTOTPEDCOM := M->EEC_TOTPED+EECVlDeduz()
            @ nL2,nC2 MSGET oPedido  VAR nTOTPEDCOM      PICTURE cTPEPIC WHEN .F. SIZE 65,6 RIGHT PIXEL OF oPanel2//oRodape
         Else
         	@ nL2,nC2 MSGET oPedido  VAR M->EEC_TOTPED   PICTURE cTPEPIC WHEN .F. SIZE 65,6 RIGHT PIXEL OF oPanel2//oRodape
         EndIf
         
         @ nL2,nC6 MSGET oBruto   VAR M->EEC_PESBRU   PICTURE cPBRPIC WHEN .F. SIZE 65,6 RIGHT PIXEL OF oPanel2//oRodape  
         
         If lTotRodape  // GFP - 11/04/2014
            @ nL1,nC3 SAY oSayTotFOB VAR STR0239+M->EEC_MOEDA PIXEL SIZE 53,7 OF oPanel2  //"Total FOB "
            @ nL2,nC3 SAY oSayTotCom VAR STR0240+M->EEC_MOEDA PIXEL SIZE 53,7 OF oPanel2  //"Total Comissão "
            @ nL3,nC3 SAY oSayTotLiq VAR STR0241+M->EEC_MOEDA PIXEL SIZE 53,7 OF oPanel2  //"Total Liquido " 
            
            @ nL1,nC4 MSGET oTotFOB  VAR M->EEC_TOTFOB   PICTURE cTPEPIC WHEN .F. SIZE 65,6 RIGHT PIXEL OF oPanel2
            @ nL2,nC4 MSGET oTotCom  VAR M->EEC_VALCOM   PICTURE cTPEPIC WHEN .F. SIZE 65,6 RIGHT PIXEL OF oPanel2
            @ nL3,nC4 MSGET oTotLiq  VAR M->EEC_TOTLIQ   PICTURE cTPEPIC WHEN .F. SIZE 65,6 RIGHT PIXEL OF oPanel2
         EndIf

      Else

         /*
         AMS - 10/11/2005. Imposta condição para não executar o metodo "Refresh" nos objetos de totais da capa do processo,
                           quando a chamada da função for da marcação/desmarcação de todos os itens no embarque.
         */
         If Type("lMarkall") = "L" .and. lMarkall
            Break
         EndIf

         If Type("oSayPesLiq") == "O"
            oSayPesLiq:SetText(STR0037+cUm_Peso)
            oSayPesBru:SetText(STR0039+cUm_Peso)
            oSayPesLiq:Refresh()
            oSayPesBru:Refresh()
         Endif         

         IF Type("oItens") == "O"
            oItens:Refresh()
            oLiquido:Refresh()
            oPedido:Refresh()
            oBruto:Refresh()
         Endif

      EndIf

   End Sequence

Return NIL

/*
    Funcao   : AE100W(cCAMPOWHEN)                                         
    Autor    : Heder M Oliveira    
    Data     : 23/07/99 14:57
    Revisao  : 23/07/99 14:57
    Uso      : Regras para When
    Recebe   :
    Retorna  :

*/
FUNCTION AE100W(cCAMPOWHEN)
   
   Local lRET:=.T.,cNRAVSGANO,nNRAVSG,aBloqCmp
   Local cWhenRE := AllTrim(Substr(ReadVar(),4))
   
   cCAMPOWHEN := Alltrim(cCAMPOWHEN)
   
   DO CASE
      // *** Executa antes da edicao do campo ...
      CASE cWhenRE == "EEC_ORIGEM" //  cCAMPOWHEN="EEC_ORIGEM"
          cWHENOD:="O"
          cVIA:=M->EEC_VIA
      CASE cWhenRE == "EEC_DEST" //  cCAMPOWHEN="EEC_DEST"
          cWHENOD:="D"
          cVIA:=M->EEC_VIA
      CASE cWhenRE == "EEC_IMPORT" // cCAMPOWHEN="EEC_IMPORT"
          cWHENSA1:="EEC_IMPORT"
      CASE cWhenRE == "EEC_CLIENT"
          cWHENSA1:="EEC_CLIENT"
      CASE cWhenRE == "EEC_CONSIG"
          cWHENSA1:="EEC_CONSIG"
      CASE cWhenRE == "EEC_FORN"
          cWHENSA2:="EEC_FORN"
      CASE cWhenRE == "EEC_EXPORT"
          cWHENSA2:="EEC_EXPORT"
      CASE cWhenRE == "EEC_BENEF"
          cWHENSA2:="EEC_BENEF"
      CASE cWhenRE $ "EEC_PARCEL/EEC_ANTECI"
         IF (M->EEC_PARCEL==0 .AND. M->EEC_NPARC#0 .AND. M->EEC_TOTPED#0)
            IF M->EEC_DIASPA = -1
               M->EEC_PARCEL := 0
            ELSE
               M->EEC_PARCEL := (AE100VLPROC()-M->EEC_ANTECI)/M->EEC_NPARC
            ENDIF
         ENDIF
      CASE cWhenRE == "EEC_VLMNSC"
         IF (M->EEC_VLMNSC==0 .AND. M->EEC_MRGNSC#0)
            M->EEC_VLMNSC:=M->EEC_TOTPED*(M->EEC_MRGNSC/100)
         ENDIF
      CASE cWhenRE == "EEC_NRAVSG"
         IF EMPTY(M->EEC_NRAVSG)
            nNRAVSG   := VAL(LEFT(GETMV("MV_NRAVSG"),AT("/",GETMV("MV_NRAVSG"))-1))+1
            cNRAVSGANO:= SUBS(GETMV("MV_NRAVSG"),AT("/",GETMV("MV_NRAVSG"))+1)
            /*
            M->EEC_NRAVSG:=STRZERO(nNRAVSG,LEN(LEFT(GETMV("MV_NRAVSG"),AT("/",GETMV("MV_NRAVSG"))-1)),0)+"/"+cNRAVSGANO
            SETMV("MV_NRAVSG",M->EEC_NRAVSG)
            */
         ENDIF

      // *** Execute sempre que troca de campo ...
      CASE cCAMPOWHEN $ "EEC_ORIGEM/EEC_DEST/EEC_IMPORT/EEC_CLIENT/"+;
                        "EEC_CONSIG/EEC_FORN/EEC_EXPORT/EEC_BENEF/"
         IF ! lALTERA
            lRET:=.F.
         Endif
      CASE cCAMPOWHEN $ "EEC_PARCEL/EEC_ANTECI"
         IF ( lALTERA .AND. M->EEC_PARCEL==0 .AND. M->EEC_NPARC#0 .AND. M->EEC_TOTPED#0)
            IF M->EEC_DIASPA = -1
               M->EEC_PARCEL := 0
            ELSE
               M->EEC_PARCEL := (AE100VLPROC()-M->EEC_ANTECI)/M->EEC_NPARC
            ENDIF
         ELSEIF !LALTERA
            lRET:=.F.
         ENDIF
      CASE cCAMPOWHEN="EEC_VLMNSC"
         IF (lALTERA .AND. M->EEC_VLMNSC==0 .AND. M->EEC_MRGNSC#0)
            M->EEC_VLMNSC:=M->EEC_TOTPED*(M->EEC_MRGNSC/100)
         ELSEIF !LALTERA
            lRET:=.F.
         ENDIF
      CASE cCAMPOWHEN="EEC_NRAVSG"
         IF ( lALTERA .AND. EMPTY(M->EEC_NRAVSG) )
            nNRAVSG   := VAL(LEFT(GETMV("MV_NRAVSG"),AT("/",GETMV("MV_NRAVSG"))-1))+1
            cNRAVSGANO:= SUBS(GETMV("MV_NRAVSG"),AT("/",GETMV("MV_NRAVSG"))+1)
            /*
            M->EEC_NRAVSG:=STRZERO(nNRAVSG,LEN(LEFT(GETMV("MV_NRAVSG"),AT("/",GETMV("MV_NRAVSG"))-1)),0)+"/"+cNRAVSGANO
            SETMV("MV_NRAVSG",M->EEC_NRAVSG)
            */
         ELSEIF !LALTERA
            lRET:=.F.
         ENDIF
      CASE cCAMPOWHEN="EEC_PEDREF"
         IF ( lALTERA )
            IF !INCLUI
               lRET:=.F.
               //MSGSTOP("Pode ser usado apenas na Inclusão","Atenção")
            endif
         ELSE
            lRET:=.F.
         ENDIF
      CASE cCAMPOWHEN="EEC_RESPON"
         IF (lALTERA .AND. EMPTY(M->EEC_FORN))
            //MSGSTOP("Necessário informar Fornecedor","Atenção")
            lRET:=.F.
         ELSEIF !LALTERA
            lRET:=.F.
         ENDIF
      CASE cCAMPOWHEN="EEC_TIPTRA"
         IF ( lALTERA )
            IF Empty(M->EEC_VIA)
               //MsgStop("Necessário informar a VIA !","Aviso")
               lRet:=.F.
            Else
               IF EMPTY(M->EEC_ORIGEM)
                  //MsgStop("Necessário informar a Origem !","Aviso")
                  lRet:=.F.
               Else
                  IF EMPTY(M->EEC_DEST)
                     //MsgStop("Necessário informar o Destino !","Aviso")
                     lRet:=.F.
                  Endif
               Endif
            Endif
         ELSEIF !LALTERA
            lRET:=.F.
         Endif
      // CASE cCAMPOWHEN="EEC_DTEMBA"
      //      lRET:=.T.
      CASE cCampoWhen=="EEC_SEGPRE"
         If Empty(M->EEC_PEDDES)     // By JPP - 07/07/2005 - 15:40
            lRet:= (lAltera .Or. lAltValPosEmb) .And. Empty(M->EEC_SEGURO)
         Else
            lRet:= .F.
         EndIf   
      CASE cCampoWhen=="EEC_VALCOM"  // ** By JBJ - 02/04/02 - 13:28      
         lRet:= .f. // lRet:=If(M->EEC_TIPCVL="3",.f.,.t.)
      CASE cCAMPOWHEN = "EE9_DTRE"  /// LCS - 08/05/2002
           IF ! lALTERA
              lRET := .F.
           ELSE
              lRET := IF(EMPTY(M->EE9_RE),.F.,.T.)
           ENDIF

     Case cCampoWhen $ "EE9_PERCOM/EE9_VLCOM" //LRS - 27/11/2014 - colocado na validação o campo EE8_VLCOM
        If EECFlags("COMISSAO")
           If !Empty(M->EE9_CODAGE)
              //If WorkAg->(DbSeek(M->EE9_CODAGE+CD_AGC)) - JPM - 01/06/05 - Tipo de Comissão por Item
              If WorkAg->(DbSeek(M->EE9_CODAGE+AvKey(CD_AGC+"-"+Tabela("YE",CD_AGC,.f.),"EEB_TIPOAG")+;
                                 If(EE9->(FieldPos("EE9_TIPCOM")) > 0,M->EE9_TIPCOM,"")))
                 If WorkAg->EEB_TIPCVL = "1" // Percentual.
                    lRet := .f.
                 ElseIf WorkAg->EEB_TIPCVL = "2" // Valor Fixo.
                    lRet := .f.
                 EndIf
              EndIf
           Else
              lRet:=.f.
           EndIf
           lRet := (lRet .And. If(Type("lDtEmba") == "L", !lDtEmba, Empty(M->EEC_DTEMBA)))
        Else
           lRet:= M->EEC_TIPCVL == "3"
        EndIf
     Case cCampoWhen=="EE9_CODAGE"
        lRet := Ap100W("EE8_CODAGE")//é o mesmo tratamento

     Case cCampoWhen $ "EE9_SLDINI/EE9_EMBAL1/EE9_QTDEM1/EE9_QE"

          If lIntermed .And. SM0->M0_CODFIL == cFilEx
             aOrd:=SaveOrd({"EEC"})
             EEC->(DbSetOrder(1))
             If EEC->(DbSeek(cFilBr+M->EEC_PREEMB))
                lRet:=.f.
             EndIf
             RestOrd(aOrd,.t.)

          ElseIf lIntermed .And. SM0->M0_CODFIL == cFilBr
 
             aOrd:=SaveOrd({"EEC"})
             EEC->(DbSetOrder(1))
             If EEC->(DbSeek(cFilEx+M->EEC_PREEMB))
                If !Empty(EEC->EEC_DTEMBA)
                   lRet:=.f.
                EndIf
             EndIf
             RestOrd(aOrd,.t.)
          EndIf
          
          If EECFlags("ESTUFAGEM")
             If Type("lItEstufado") == "L" .And. lItEstufado
                lRet := .F.
             EndIf
          EndIf

      Case cCampoWhen = "EE9_SEQ_LC"
 
         If Empty(M->EE9_LC_NUM)
            lRet := .f.
         ElseIf Posicione("EEL",1,xFilial("EEC")+M->EE9_LC_NUM,"EEL_CTPROD") $ cNao //Se não controla produto
            lRet := .f.
         EndIf
             
         If !lRet
            M->EE9_SEQ_LC := CriaVar("EE8_SEQ_LC")
         EndIf
 
      //LBL - 01/11/13
      Case cCampoWhen = "EE9_NRSD"
         If Type("M->EXL_DSE") == "C"
         	lRet := Empty(M->EXL_DSE)
         EndIf
     
   END CASE

   /*
   AMS - 24/06/2005. Tratamento para bloquear campos quando o parametro MV_AVG0094 estiver habilitado e
                     o campo "EE7_INTEGR"(origem do pedido) estiver igual "S".
   */
   If GetMv("MV_AVG0094",, .F.) .and. EE7->(FieldPos("EE7_INTEGR") > 0 .and. EE7_INTEGR = "S")

      aBloqCmp := { "EEC_IMPORT",;
                    "EEC_IMLOJA",;
                    "EEC_FORN",; 
                    "EEC_FOLOJA" }

      If aScan(aBloqCmp, cCampoWhen) > 0         
         lRet := .F.
      EndIf

   EndIf
   
   //AAF 30/08/04
   IF ExistBlock("EECAE100")      
      uRET := ExecBlock("EECAE100",.F.,.F.,{"AE100WHEN",cCAMPOWHEN,cWhenRE,lRET})
      if ValType(uRET) == "L"
         lRET:= uRET
      endif
   Endif
   
RETURN lRET

/*
Funcao      : AE100DETIP(lAuto)
Parametros  : lAuto := Marca o item automaticamente
              lMarca := define se a função é chamada do 'Marca Todos' - By JPM - 05/08/05
              lP_MSG := se .t. mostra a msg de liquidacao de saldo
              lP_ATULSD := se .t., liquida o saldo automaticamente quando o lP_MSG 
                           for .t.. Este parametro so é valido quando lP_MSG := .T.
              lVis  := Modo de visualização - JPM 24/10/05
Retorno     : .T. 
Objetivos   : Permitir manutencao de outras descricoes da moeda
Autor       : Heder M Oliveira
Data/Hora   : 25/11/98 11:47
Revisao     :
Obs.        :
*/


*-----------------------------------------------------*
Function AE100DetIP(lAuto,lMarca,lP_MSG,lP_ATUSLD,lVis)
*-----------------------------------------------------*
   Local lRet:=.T.,cOldArea:=Select(),oDlg,nInc, i, cNewtit,cSEQEMB
   Local nRecno, nOpcA := 0
   Local bOk_Det:={||nOpcA:=1,If(AE100VALDET(ALT_DET,nRECNO,aALTERA,oDLG),,nOpcA:=0)}//RMD 21/05/09 - Somente valida se lVis for falso.

   Local lIncDet := .f.
   Local aOrd := SaveOrd({"EE8","EE7","SX3","EE9","SB1","SYD","SX3"})
   Local nQtdeOld := IF(EMPTY(WorkIP->WP_OLDINI),WorkIP->WP_SLDATU,WorkIP->WP_OLDINI)
   
   Local nPos, nEmbarcado := 0
   Local cFILTRO := WORKIP->(DBFILTER())
   Local bFILTRO := &("{|| "+cFILTRO+" }")
   Local aBloqCmp := {}
   Local aFilterBk, aButtons := {}
   Local aBackupItem := AClone(aItemEnchoice)
   Local lTipoItem := ChkFile("ED7") .And. ED7->(FieldPos("ED7_TPITEM")) > 0 .And. ED7->(FieldPos("ED7_PD")) > 0  //PLB 23/11/06
   Local nRecCont
   Local nSum  
   Local cBack2EDG := CriaTrab(,.F.)
   
   Default lAuto     := .f.
   Default lMarca := .f. // By JPM - 05/08/05
   DEFAULT lP_MSG    := .T.
   DEFAULT lP_ATUSLD := .F.
   Default lVis  := .f.
   Private cIt := ""  //PLB 23/11/06
   Private lOldConsol := lConsolida, lOldOffShore := lConsolOffShore
   Private aPos, aAltera := aClone(aItemEnchoice) //AAF - 16/09/04 - Declarado como private para uso no Back to Back
   Private aTela[0][0],aGets[0], nQtdAux, lAtuAc:=.F.
   Private nSldOld := WorkIP->WP_SLDATU+WorkIP->EE9_SLDINI
   /* JPM - 25/10/05 - Variáveis da rotina de controle de quantidades entre filiais Brasil e Off-Shore */
   // Browse com itens da filial logada
   Private aCposDifAtu, aCposGDAtu, aHeaderAtu, aColsAtu, aHeadAdicAtu, aColsAdicAtu
   Private aAllCpos, aDifValid, aTotaliza
   
   // Browse com itens da filial Oposta (geralmente a off-shore)
   Private aCposDifOpos, aCposGDOpos, aHeaderOpos, aColsOpos, aHeadAdicOpos, aColsAdicOpos
   
   Private cTituloAtu, cTituloOpos
   Private lGDFilAtu := Nil
   Private aObjs := {}, oMsmGet
   Private aNotEditGetDados := {}
   Private lVisual := lVis, nOpcFolder := 1// grava última folder acessada
   Private oFolder, n, lArtificial := .f.
   /* JPM - 25/10/05 - Fim */

   Private lCalc := GetMV("MV_AVG0059",, .T.) //RMD - 26/04/07 - Quando esta variável era Static, causava erro na chamada da função MenuDef

   Private lAutom := lAuto
   Private aItButtons := {} // By JPP 14/11/2007 - 14:00 

   lConsolida := lConsolida .And. !lAuto
   lConsolOffShore := lConsolOffShore .And. lConsolida
   
   If lConsolida .And. (lVis .Or. Type("lChamada") <> "L") // visualização ou alteração
      aFilterBk := Ae104GrpFilter() //seta filtro na WorkIp
   EndIf
   
   Begin Sequence
      If lItFabric // By JPP 14/11/2007 - 14:00
         aAdd(aItButtons,{"AVG_FABRIC",{|| AE109FabrIt(oDlg)},STR0191,STR0192}) // "Fabricantes Itens" ### "Fabric It"
      EndIf
      //TRP - 16/02/2009
      If Select("WorkEDG") > 0 .And. Type ("lDrawSC") == "L" .and. lDrawSC .And. !Empty(WorkIP->EE9_ATOCON)
         aAdd(aItButtons,{"CTBREPLA",{|| AE100Insumos(oDlg, 4)},STR0228,STR0228}) //STR0228	"Insumos"
      Endif
      //ER - 24/11/2006 - Caso o item não possua quebra de linha, não será tratado como consolidação.
      If lConsolida

         WorkIp->(DbGoTop())
         nRecCont := 0

         While WorkIp->(!EOF())
            nRecCont ++ 
            WorkIp->(DbSkip())
         EndDo
       
         If nRecCont <= 1
            lConsolida := .F.
            lConsolOffShore := .F.
         EndIf    
      
         WorkIp->(DbGoTop())
      EndIf
      
      If lConsolida //JPM - 25/10/05
         Ae104LoadArrays(cFilAtu,@aCposDifAtu,@aCposGDAtu,@aHeaderAtu)     // cria Arrays para MsGetDados - Itens Filial Atual
         If lConsolOffShore
            Ae104LoadArrays(cFilOpos,@aCposDifOpos,@aCposGDOpos,@aHeaderOpos) // cria Arrays para MsGetDados - Itens Filial Oposta
         EndIf
         Ae104CpoAdic() // trata campos adicionais que não são armazenados no aCols / aHeader
         Ae104LoadCols() // Carrega os itens no aCols e aCols adicional de cada filial
         M->EE9_TOTAL := 0 // Inicializa variável para GetDados
         M->REC_NO := 0 // Inicializa variável para GetDados
      Else
         AE108VlMark(.T.)
      EndIf
      For nInc := 1 TO WorkIP->(FCount())
          M->&(WorkIP->(FieldName(nInc))) := WorkIP->(FieldGet(nInc))
      Next nInc
      
      //AOM - 20/05/2011
      If AvFlags("OPERACAO_ESPECIAL")
         M->EE9_DESOPE := Posicione('EJ0',1,xFilial('EJ0') + M->EE9_CODOPE ,'EJ0_DESC')
      EndIf
      
      /* RMD - 22/12/15 - Não carrega os gatilhos para não sobrescrever o valor já calculado.
      If EE9->(FieldPos("EE9_PERIE")) > 0 .AND. EE9->(FieldPos("EE9_BASIE")) > 0 .AND. EE9->(FieldPos("EE9_VLRIE")) > 0   // GFP - 17/12/2015
         cNCM := Posicione('SB1',1,xFilial('SB1') + M->EE9_COD_I ,'B1_POSIPI')
         M->EE9_PERIE := Posicione('SYD',1,xFilial('SYD') + AvKey(cNCM,"YD_TEC") ,'YD_PER_IE')
         If Posicione("SX3",2,"EE9_PERIE","X3_TRIGGER") == "S"
            RunTrigger(1)
         EndIf
      EndIf
      */
      
      If EE9->(FieldPos("EE9_PERIE")) > 0 .AND. Inclui  // 23/12/2015
         M->EE9_PERIE := Posicione('SYD',1,xFilial('SYD') + M->EE9_POSIPI ,'YD_PER_IE')
      EndIf

      
      /* JPM - tratamentos para bloqueios de campos e validação de seleção de item - passados para função,
               para serem usados pela MsGetDados também, no caso de Consolidação de itens */
      
      If !lVis
         If !lConsolida .And. !Ae100VldSel() // todos os tratamentos para bloqueio de seleção de itens devem ser feitos nessa função, considerando variáveis de memória
            lRet := .f.
            Break
         EndIf

         If !lAuto
            aBloqCmp := Ae100BloqIt() // todos os tratamentos para bloqueio de campos devem ser feitos nessa função, considerando variáveis de memória
      
            For i := 1 To Len(aBloqCmp)
               If (nPos := AScan(aAltera,AllTrim(aBloqCmp[i]))) > 0
                  ADel(aAltera,nPos)
                  ASize(aAltera,Len(aAltera)-1)
               EndIf
            Next
         EndIf
      EndIf
      // **

      If ExistBlock("EECAE100")
         lRet := ExecBlock("EECAE100",.F.,.F.,{"PE_MARK"})

         If ValType(lRet) = "L"
            If !lRet
               Break
            EndIf
         Else
            lRet:=.t.
         EndIf
      EndIf

      i := 0
      While .t.
         If lConsolida
            i++
            Ae104AuxIt(2,cFilAtu,.f.,i)
         EndIf
         
         If !lVis
            //lcs - 21/05/2001
            IF Empty(WorkIP->EE9_SEQEMB)
               lIncDet := .t.
               nRecNo  := WorkIP->(RecNo())
               WorkIp->(DbClearFilter(),DbGoTop())
               WorkIp->(DbSetOrder(2))
               WorkIp->(DbGoBottom())
               cSeqEmb := Str(Val(WorkIP->EE9_SEQEMB)+1,AvSx3("EE9_SEQEMB",AV_TAMANHO))
               If !Empty(cFiltro)                                                          //NCF - 08/12/2015
                  WorkIp->(DbSetFilter(bFiltro,cFiltro))
               EndIf               
               WorkIp->(DbSetOrder(1))
               WorkIp->(DbGoTo(nRecNo))
               WorkIp->EE9_SEQEMB := cSeqEmb
               M->EE9_SEQEMB:=cSeqEmb
               AE100WkEmb(M->EEC_PREEMB,WorkIP->EE9_SEQEMB,WorkIP->EE9_EMBAL1,WorkIP->EE9_PEDIDO,WorkIP->EE9_SEQUEN,.T.)
            Endif

            If Empty(WorkIP->WP_FLAG)
               
               //If !lOldConsol .Or. !lOldOffShore
               If !lConsolida
                  //RMD - 05/05/08 - Se o bMarca já tiver definido o WorkIp->EE9_SLDINI, que carrega o M->EE9_SLDINI, respeita esse valor
                  If M->EE9_SLDINI == 0
                     M->EE9_SLDINI := IF(EMPTY(WorkIP->WP_OLDINI),WorkIP->WP_SLDATU,WorkIP->WP_OLDINI)
                  EndIf
               
                  IF lIncDet .And. AtualizaPesos() //(!lPesLib .Or. lPesLib .And.   // CAF 06/06/2000 WorkIP->WP_SLDATU != WorkIP->EE9_SLDINI .AND. nQtdeOld==0	         
                  
                     SX3->(DbSetOrder(2))
                     SX3->(DbSeek("EE9_SLDINI"))
                     If SX3->X3_TRIGGER == "S"
                        RunTrigger(1)
                     Endif
                     __readvar := "EE9_SLDINI"
                     Eval(AVSX3("EE9_SLDINI",7)) // Valid
                     __readvar := space(10)
                  Endif
               EndIf

            ElseIf Type("lChamada") <> "L"
      
               If !lAuto .or. lCalc
                  SubTotal()
               EndIf
      
            Endif
      
            //DFS - 26/09/12 - Retirado tratamento que calculava erroneamente a quantidade de embalagem do Embarque, quando copiado Pedido de Exportação.
            If M->EE9_SLDINI % M->EE9_QE == 0
               M->EE9_QTDEM1 := M->EE9_SLDINI/M->EE9_QE //FDR - 01/10/2012
            Else
               M->EE9_QTDEM1 := Int(M->EE9_SLDINI/M->EE9_QE)+1 //QUANT.DE EMBAL.
            EndIf

            If ExistBlock("EECAE100")
               ExecBlock("EECAE100", .F., .F., {"APOS_CALC_EMBALAGEM"})
            EndIf

            //Ap101CalcPsBr(OC_EM,.f.,.f.,.t.) //Nopado. AMS - 27/12/2005.
            AE100CALC("PESOS")

         EndIf
         
         M->EE9_FINALI:=IF(EMPTY(M->EE9_FINALI),LEFT(COMBOX3BOX("EE9_FINALI")[2],AVSX3("EE9_FINALI",AV_TAMANHO)),M->EE9_FINALI)
         If !lOldConsol
            M->WP_SLDATU := (WorkIP->WP_SLDATU+WorkIP->EE9_SLDINI)-M->EE9_SLDINI
         EndIf
       
         If lConsolida
            Ae104AuxIt(3,cFilAtu,.f.,i)
            If i = Len(aColsAtu)
               Exit
            EndIf
         Else
            Exit
         EndIf
      EndDo
      
      If lIntDraw .and. lOkEE9_ATO
         If !Empty(WorkIP->EE9_ATOCON) .and. (ED3->ED3_AC <> M->EE9_ATOCON .or. ED3->ED3_SEQSIS<>M->EE9_SEQED3)
            ED3->(dbSetOrder(2))
            ED3->(dbSeek(cFilED3+M->EE9_ATOCON+M->EE9_SEQED3))
            ED3->(dbSetOrder(1))
         EndIf
         // ** PLB 23/11/06 - Itens Alternativos para F3 'EI1'
         If lTipoItem
            cIt := M->EE9_COD_I+"///"+IG400BuscaItem("E",M->EE9_COD_I)
         EndIf
         // **
      EndIf

      IF !lAuto
         cNewTit := (STR0040+Transf(M->EEC_PREEMB,AVSX3("EE9_PREEMB",AV_PICTURE))) //"Definição de Produtos para o Embarque "

         //AAF - 14/09/04 - Adiciona campos do Back to Back caso o Pedido seja Back to Back
         If lBACKTO
            AP106ItemEnc(OC_EM,EE7->EE7_PEDIDO)
         Endif

         If lConsolida // JPM - 25/10/05
            Ae104TratEdit() // trata campos da enchoice 
         EndIf
         
         If lVis
            aAltera := {}
         EndIf
      
         If lConsolida .And. !(lVis .Or. Type("lChamada") <> "L")
            aButtons := { {"LBTIK",{|| Processa({|| Ae104MarkAll()}) } ,STR0026} }//"Marca/Desmarca Todos" //JPM - 09/11/05
         EndIf
         
         If Type("M->EE9_DINT") == "C" //LRS 12/11/2014
	         If EECFlags("INTTRA") .And. Empty(M->EE9_DINT) 
	            M->EE9_DINT := M->EE9_VM_DES
	         EndIf
         EndIF
         
         //TRP- 18/02/2009 - Guarda os dados da WorkEDG para caso seja acionada a opção cancelar
         If Type ("lDrawSC") == "L" .and. lDrawSC
            DbSelectArea("WorkEDG")
            COPY TO (cBack2EDG)
         Endif  
         
         //OAP -11/11/2010- Inclusão de campos que foram criados pelo usuário em aAltera, permitindo que os campos sejam alterados na Enchoice
         aAltera := AddCpoUser(aAltera,"EE9","1")
         
         //CRF - 23/02/2010
         If Type("oMacroDet") == "O"
            cValidBotao := "{|| oMacroDet:List()}"
            oMacroDet:AddButton(aItButtons, cValidBotao,"MPWIZARD")
         EndIf

         DEFINE MSDIALOG oDlg TITLE cNewTit FROM DLG_LIN_INI,DLG_COL_INI TO DLG_LIN_FIM,DLG_COL_FIM OF oMainWnd PIXEL

            aPos := PosDlg(oDlg)
            aPos[3] -= 28 // Rodape
            
            // - JPM - passado para MsMGet para retornar objeto
            If lConsolida // JPM - cria tela de itens consolidados
               oFolder := TFolder():New(aPos[1],aPos[2],{"&"+STR0090,(STR0088 + AllTrim(WorkGrp->EE9_PEDIDO) + STR0089 + " &" + AllTrim(WorkGrp->EE9_ORIGEM))},;//"Geral" # "Itens Pedido " ## ", Origem "
                                       {"PASTA","ITENS"},oDlg,,,,.T.,.F.,aPos[4],aPos[3]-14) 
               
               oMsmGet := MsMGet():New("EE9", , 3, , , , aItemEnchoice, PosDlg(oFolder:aDialogs[1]), aAltera, If(!lVisual,3,2),,,,oFolder:aDialogs[1])
               oMsmGet:oBox:Align := CONTROL_ALIGN_ALLCLIENT
               Ae104TelaIt(oDlg)
            Else
               //RMD - 17/08/12 - Recarrega o aRotina por conta de problemas em builds específicos
               aRotina := aClone(__BkpAROT)
               //FDR - 26/06/12
               oMsmGet := MsMGet():New("EE9", , 3, , , , aItemEnchoice, aPos, aAltera, 3, , , ,oDlg)
               oMsmGet:oBox:Align := CONTROL_ALIGN_TOP
               //EnChoice( "EE9", , 3, , , , aItemEnchoice, aPos, aAltera, 3 )
            EndIf

            aPos[1] := aPos[3]
            aPos[3] := aPos[1]+28
            
            //FDR - 26/06/12
            oPanel:= TPanel():New(aPos[1],aPos[2], "", oDlg,, .F., .F.,,, aPos[4], 40,,.T.)
            oPanel:Align:= CONTROL_ALIGN_ALLCLIENT

            AE100DetTela(.T.,aPos,ALT_DET,oPanel)

            // Puxar memo do work ...
            ///M->EE9_VM_DES := WorkIP->EE9_VM_DES
            /*
            AMS - 05/11/2003 às 13:00, Substituido a rotina abaixo, pq os campos do aMemoItens já 
                                       estão sendo carregados no aFieldVirtual e tendo o seu conteúdo 
                                       carregado pelo X3_RELACAO e gravado no WorkIP.
                                       Obs. Os campos de tipo "MEMO" devem ter o X3_RELACAO preenchido.

            FOR I := 1 TO LEN(aMEMOITEM)
                IF WORKIP->(FIELDPOS(aMEMOITEM[I,2])) > 0
                   M->&(aMEMOITEM[I,2]) := WORKIP->&(aMEMOITEM[I,2])
                ENDIF
            NEXT
            */

            oDlg:lMaximized := .T.
            
            If ExistBlock("EECAE100")
               ExecBlock("EECAE100", .F., .F., "DETIP_ACTIVATE_DLG")
            EndIf

         ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(lVis, (nOpca:=0, oDlg:End()),If(AE100ValAto("TELA"),Eval(bOk_Det),))},{||nOpcA:=0,oDlg:End()},,aItButtons)

         //TRP- 18/02/2009 - Caso acionado o botão cancelar voltar as informações guardadas da WorkEDG referente aos insumos de importação
         If Type ("lDrawSC") == "L" .and. lDrawSC
            If nOpca == 0 .And. !lVis 
      
               dbSelectArea("WorkEDG")
               Zap
               Append From (cBack2EDG)
               WorkEDG->(DbGoTop())  
            Endif
         Endif
      Else
         EE9->(dbSetOrder(3))
         EE9->(dbSeek(xFilial()+WorkIP->EE9_PREEMB+WorkIP->EE9_SEQEMB))
         If !lOldConsol
            EE8->(dbSetOrder(1))
            EE8->(DBSeek(XFILIAL()+WORKIP->(EE9_PEDIDO+EE9_SEQUEN)))
            EE9->(dbSetOrder(3))
            IF EE9->(dbSeek(xFilial()+WorkIP->EE9_PREEMB+WorkIP->EE9_SEQEMB))
               nEmbarcado := EE9->EE9_SLDINI
            Endif
   
            IF Empty(WorkIP->WP_FLAG) // Esta marcando ...
               M->WP_SLDATU := (EE8->EE8_SLDATU+nEmbarcado)-M->EE9_SLDINI
            Else
               M->WP_SLDATU := (EE8->EE8_SLDATU+nEmbarcado)
            Endif

            If !EECFlags("COMMODITY") .Or. Empty(M->EE9_RV) // JPM - 10/01/06 - se tiver r.v. não liquida saldo.
               // LCS - 23/11/2001
               IF lP_MSG
                  IF (lIntDraw .and. VerACParcial()) .or. (lIntegra .Or. AvFlags("EEC_LOGIX")).And. !Empty(M->EE9_NF) .OR.;
                     (!lMsgZeraSaldo .And. M->WP_SLDATU > 0 .AND. MSGNOYES(STR0041   +WORKIP->EE9_PEDIDO+CRLF+; //"Pedido: " // ** By JPP - 14/03/2007 - lMsgZeraSaldo - Desabilita/Habilita mensagem(opção) para eliminar saldo de pedidos embarcados parcialmente.
                                                      STR0042+WORKIP->EE9_SEQUEN+CRLF+; //"Sequencia: "
                                                      STR0043     +WORKIP->EE9_COD_I+CRLF+; //"Item: "
                                                      STR0044    +TRANSFORM(M->WP_SLDATU,AVSX3("EE8_SLDATU",AV_PICTURE))+CRLF+; //"Saldo: "
                                                      STR0045,STR0046)) //"Deseja Liquidar O Saldo ?"###"Embarque Parcial"
                     M->WP_SLDATU := 0
                  ENDIF
               ELSEIF lP_ATUSLD
                      M->WP_SLDATU := 0
               ENDIF
            EndIf
         EndIf
         nOpcA := 1
      Endif

      IF nOpcA == 1 .And. !lVis // Ok
         AE100CALC("EMBALA")
         AE100CALC("PESOS")

         For i := 1 To If(lConsolida,Len(aColsAtu),1)
         
            //AOM - 27/04/2011 - Operacao especial
            If !VldOpeAE100("MARC_ITS_EMB")
               Return .F.
            EndIf
            
            //GFP - 31/10/2012 - Quando Cond. Pagamento for "Sem Cobertura Cambial", sistema deve carregar o campo EE9_VLSCOB com o valor do item.
            If !lIntDraw .AND. M->EEC_MPGEXP == '006' .AND. EE9->(FieldPos("EE9_VLSCOB")) <> 0 // Sem Cobertura Cambial
               M->EE9_VLSCOB := M->EE9_SLDINI * M->EE9_PRECOI //TRANSF(M->EE9_SLDINI * M->EE9_PRECOI,AVSX3("EE9_SLDINI",6)) 
            EndIf
            
            If lConsolida
               Ae104AuxIt(2,,.f.,i,,) // simula variáveis de memória de acordo com o aCols da GetDados
               If Empty(M->WP_FLAG)
                  M->WP_RECNO := WorkIp->WP_RECNO
                  AvReplace("M","WorkIP")
                  If !Empty(WorkIP->WP_FLAG)
                     WorkIP->WP_FLAG := "  "
                     SumTotal()
                  EndIf
                  Ae104AuxIt(3,,.f.,i,.t.,)
                  Loop
               EndIf
            EndIf

            If lIntDraw .and. lOkEE9_ATO
               AE100AtuAC(.T.)   //Atualiza dados do Ato Concessório
            EndIf
            
            If EECFlags("LC_ITENS") // A capa só tem a L/C preenchida quando todos os itens do embarque têm Nros. de L/C iguais.
               If M->EE9_LC_NUM <> M->EEC_LC_NUM
                 M->EEC_LC_NUM := CriaVar("EEC_LC_NUM")
               EndIf
            EndIf

            M->WP_RECNO := WorkIp->WP_RECNO
            AVREPLACE("M","WorkIP")
            WorkIP->WP_FLAG   := cMARCA
            //WORKIP->WP_SLDATU := M->WP_SLDATU

            //Esta função já será chamada no ok final da tela de marcação.
            //If EECFlags("INVOICE") //By OMJ - Apura os valores da Invoices se o Preco for alterado.
               //Ae108ApDesp(.F.)
            //EndIf
   
            If !Empty(WorkIP->WP_FLAG)
               SumTotal()
            EndIf

            If Type("lMarkAll") <> "L" .Or. Eval( {|| WorkIp->(DbSkip(),lEoF := EoF(),DbSkip(-1),lEof ) } ) //By JPM - 31/10/05
               AE100PrecoI()
               // ** By JBJ - 10/06/03 - 10:33 - Calcular o total da comissão para os agentes.
               If EECFlags("COMISSAO")
                  EECTotCom(OC_EM)
               EndIf
            EndIf
   
            If lIntDraw .and. lOkEE9_ATO .and. lAtuAc
               AE100AtuAC(.F.)   //Atualiza dados do Ato Concessório
            EndIf
            
            If lConsolida
               Ae104AuxIt(3,,.f.,i,.t.,) // restaura variáveis de memória
            EndIf
            
         Next
         
         If lConsolOffShore  //Grava itens da filial oposta do aCols para a Work.
            For i := 1 To Len(aColsOpos)
               Ae104AuxIt(2,cFilOpos,.f.,i,,)
               WorkOpos->(DbGoTo(GdFieldGet("REC_NO", i , .f. , aHeadAdicOpos , aColsAdicOpos )))
               M->WP_RECNO := WorkOpos->WP_RECNO
               AvReplace("M","WorkOpos")
               If !Empty(WorkOpos->WP_FLAG)
                  WorkOpos->WP_FLAG := cMarca
               EndIf
               Ae104AuxIt(3,cFilOpos,.f.,i,.t.,)
            Next

         ///////////////////////////////////////////////////////////////////////////////////
         //ER - 17/02/2009                                                                //
         //No caso de o processo não for consolidado, porém a rotina estiver habilitada no//
         //ambiente, a WorkOpos é gravada com base na WorkIp(apenas na inclusão de item). //
         ///////////////////////////////////////////////////////////////////////////////////
         ElseIf lOldOffShore .and. !lConsolOffShore
            If lFilBr //Realizado apenas na filia Brasil.
               If WorkOpos->(DbSeek(WorkIp->(EE9_PEDIDO+EE9_SEQUEN)))
                  If !Empty(WorkIp->WP_FLAG)
                        
                     AvReplace("WorkIp","WorkOpos")
                     
                     ////////////////////////////////////////////////////////////////////
                     //Atualiza o preço unitário com o preço negociado da Filial Brasil//
                     ////////////////////////////////////////////////////////////////////
                     If WorkIp->WP_RECNO == 0 //Inclusão
                        EE8->(DbSetOrder(1))
                        If EE8->(DBSeek(cFilBr+WorkIp->(EE9_PEDIDO+EE9_SEQUEN)))
                           WorkOpos->EE9_PRECO := EE8->EE8_PRENEG
                        EndIf 
                     Else  //Alteração
                        EE9->(DbSetOrder(1))
                        If EE9->(DbSeek(cFilEx+WorkIp->EE9_PEDIDO+WorkIp->EE9_SEQUEN))
                           WorkOpos->WP_RECNO := EE9->(RecNo())
                        EndIf
                     EndIf   
                     WorkOpos->WP_FLAG := cMarca 
                     
                  EndIf
               EndIf
            EndIf
         EndIf
         
         If lItFabric // By JPP 14/11/2007 - 14:00 - Inclusão da função AE109QBRIT().
            AE109QBRIT()
         EndIf
         
      ElseIf !lVis // Cancel - não visualizar...
         If !lConsolida
            If !Empty(WorkIp->WP_FLAG)
               SumTotal()
            EndIf
         EndIf

         /*
         AMS - 09/11/2005. Imposta a chamada das funções AE100PrecoI e EECTotCom no cancelamento da MSDialog do item para
                           que os valores sejam recalculados, caso os mesmos tenham sidos alterados, decorrentes
                           a valores informados no item.
         */
         If (Type("lMarkall") = "L" .and. !lMarkall) .or. !lAuto

            AE100PrecoI()

            If EECFlags("COMISSAO")
               EECTotCom(OC_EM)
            EndIf

         EndIf

         lRET:=.F.
      Endif
 
   End Sequence

   If lConsolida .And. lVis
      EECRestFilter(aFilterBk[1]) //Restaura filtro anterior 
   EndIf
   
   RestOrd(aOrd)
   dbSelectArea(cOldArea)
   lConsolida := lOldConsol
   lConsolOffShore := lOldOffShore
   aItemEnchoice := AClone(aBackupItem)
   
Return lRet   

/*
Função      : Ae100BloqIt
Objetivos   : Bloquear edição de itens
Parâmetros  : lArray - se .t.-> retorna array de campos a serem bloqueados
                       se .f.-> retorna .t. ou .f., se o campo cVar poderá ser editado.
              cVar - campo para validar o When (no caso da MsGetDados)
Retorno     : de acordo com os parâmetros acima
Autor       : João Pedro Macimiano Trabbold
Data e Hora : 26/10/05 - 10:45
*/
*-------------------------------*
Function Ae100BloqIt(lArray,cVar)
*-------------------------------*
   Local xRet, /*aBloq := {},*/ aBloqCmp, nInc, i
   
   Default lArray := .t.
   Default cVar := SubStr(ReadVar(),4)
   Private aBloq := {}
   
   If Type("aCposDifAtu") <> "A" .Or. !lConsolida
      aCposDifAtu := {}
   EndIf
   
   Begin Sequence
   
      // BAK - Bloquear o campo de quantidade embarcada, caso esteja tambem integrado com Logix - 19/10/2012
      IF (lIntegra .Or. AvFlags("EEC_LOGIX")) .and. !Empty(M->EE9_NF) // by CAF 16/02/2005 - !lSelNotFat
         EE7->(DbSetOrder(1))
         EE7->(DbSeek(xFilial("EE7")+M->EE9_PEDIDO))
         IF EE7->(FIELDPOS("EE7_GPV") = 0 .OR. EE7->EE7_GPV $ cSIM)
            If AScan(aBloq,"EE9_SLDINI") = 0
               AAdd(aBloq,"EE9_SLDINI")
            EndIf
         EndIf
      EndIf

      If lCommodity
         /* Tratamentos para as situações abaixo:
            Sit.1 : Caso o item não tenha preço em fase de pedido,
                    não permite alteração no preço na fase de embarque.

            Sit.2 : Caso o item possua fixação de preço em fase de pedido,
                    não permite alteração no preço na fase de embarque. */

         EE8->(DbSetOrder(1))
         If EE8->(DbSeek(xFilial("EE8")+M->EE9_PEDIDO+M->EE9_SEQUEN))
            If Empty(EE8->EE8_PRECO) .Or. !Empty(EE8->EE8_DTFIX)
               If AScan(aBloq,"EE9_PRECO ") = 0
                  AAdd(aBloq,"EE9_PRECO ")
               EndIf
            EndIf
         EndIf
      EndIf
      
      /*
      AMS - 24/06/2005. Tratamento para bloquear campos, quando o item for de um pedido originário da integração e
                        o parametro MV_AVG0094 estiver habilitado.
      */
      If GetMv("MV_AVG0094",, .F.) .and. EE7->(FieldPos("EE7_INTEGR")) > 0

         EE7->(dbSetOrder(1),;
               dbSeek(xFilial()+M->EE9_PEDIDO))

         If EE7->EE7_INTEGR = "S"

            aBloqCmp := { "EE9_COD_I ",;
                          "EE9_PRECO ",;
                          "EE9_SLDINI"}

            For nInc := 1 To Len(aBloqCmp)
               If AScan(aBloq, aBloqCmp[nInc]) = 0
                  AAdd(aBloq,aBloqCmp[nInc])
               EndIf
            Next

         EndIf

      EndIf

      If lDtEmba //RMD - 24/05/06
         aAdd(aBloq, "EE9_PRECO")
         aAdd(aBloq, "EE9_SLDINI") 
         aAdd(aBloq, "EE9_FORN")  
         aAdd(aBloq, "EE9_FOLOJA") 
         aAdd(aBloq, "EE9_FABR") 
         aAdd(aBloq, "EE9_FALOJA") 
         aAdd(aBloq, "EE9_PART_N") 
         aAdd(aBloq, "EE9_EMBAL1") 
         aAdd(aBloq, "EE9_QE") 
         aAdd(aBloq, "EE9_PSLQUN") 
         aAdd(aBloq, "EE9_PSBRUN")
         aAdd(aBloq, "EE9_UNIDAD")          
         aAdd(aBloq, "EE9_FPCOD") 
         aAdd(aBloq, "EE9_GPCOD") 
         aAdd(aBloq, "EE9_DPCOD")          
         aAdd(aBloq, "EE9_POSIPI")          
         aAdd(aBloq, "EE9_TIPCOM")          
//ASK 14/06/07 - Campos bloqueados quando Data de embaque estiver preenchida.   
      EndIf

      ////////////////////////////////////////////////////////////////////////////
      //ER - 04/09/2009.                                                        //
      //Bloqueio de campos, para itens que já possuem ato concessório vinculado.//
      ////////////////////////////////////////////////////////////////////////////
      If lIntDraw .and. lOkEE9_ATO .and. !Empty(M->EE9_ATOCON)
         aAdd(aBloq, "EE9_PRECO")
         aAdd(aBloq, "EE9_SLDINI") 
         aAdd(aBloq, "EE9_FORN")  
         aAdd(aBloq, "EE9_FOLOJA") 
         aAdd(aBloq, "EE9_FABR") 
         aAdd(aBloq, "EE9_FALOJA") 
         aAdd(aBloq, "EE9_PART_N") 
         aAdd(aBloq, "EE9_EMBAL1") 
         aAdd(aBloq, "EE9_QE") 
         aAdd(aBloq, "EE9_PSLQUN") 
         aAdd(aBloq, "EE9_PSBRUN")
         aAdd(aBloq, "EE9_UNIDAD")          
         aAdd(aBloq, "EE9_FPCOD") 
         aAdd(aBloq, "EE9_GPCOD") 
         aAdd(aBloq, "EE9_DPCOD")          
         aAdd(aBloq, "EE9_POSIPI")          
         aAdd(aBloq, "EE9_TIPCOM")          
      EndIf 
      
   // TDF-16/03/2011
      If lIntegra
         If EE9->(FieldPos("EE9_TES")) <> 0 .and.  EE9->(FieldPos("EE9_CF")) <> 0
            aAdd(aBloq,"EE9_TES")
            aAdd(aBloq,"EE9_CF")
         EndIf
      EndIf
      
      If ExistBlock("EECAE100")
         ExecBlock("EECAE100",.F.,.F.,{"BLOQIT_CAMPOS"})
      Endif

      If lArray
         i := 1
         While i <= Len(aBloq)
            If AScan(aCposDifAtu,aBloq[i]) > 0
               ADel(aBloq,i)
               ASize(aBloq,Len(aBloq)-1)
            Else
               i++
            EndIf
         EndDo
         xRet := aBloq
      Else
         xRet := (AScan(aBloq,cVar) = 0)
      EndIf
      
   End Sequence
   
Return xRet

/*
Função      : Ae100VldSel
Objetivos   : Validar se o item pode ser selecionado
Parâmetros  : filial que está sendo validada
Retorno     : .t./.f.
Autor       : João Pedro Macimiano Trabbold
Data e Hora : 26/10/05 - 11:13
*/
*--------------------------*
Function Ae100VldSel(cAlias)
*--------------------------*
   Local lRet := .t.
   Local cFil := If(Type("lGdFilAtu") = "L",If(lGDFilAtu,cFilAtu,cFilOpos),cFilAtu)
   Local aAux
   
   Default cAlias := "M"
   
   If cAlias = "WorkOpos"
      cFil := cFilOpos
   EndIf
      
   Begin Sequence
      
      If &(cAlias+"->EE9_PRECO") = 0
         If !lIntermed .Or. (lIntermed .And. cFil == cFilBr)
            lRet := .f.

            If ExistBlock("EECAE100")      
               uRet := ExecBlock("EECAE100",.F.,.F.,{"VLDSEL_PRCFIX",lRet})
               If ValType(uRet) == "L"
                  lRet := uRet
               EndIf
            EndIf
            
            If !lRet
               If !lAutom
                  MsgStop(STR0106+ENTER+; //"Item sem definição de preço, selecione para o embarque "
                          STR0107,STR0035)   //"apenas item(ns) com preço(s) definido(s)."###"Atenção"
               Else
                  If cFil = cFilAtu
                     cItens+= IncSpace(&(cAlias+"->EE9_COD_I"),AVSX3("EE9_COD_I",AV_TAMANHO),.f.)+Space(2)+&(cAlias+"->EE9_PEDIDO")+ENTER
                  EndIf
               EndIf
               Break
            EndIf
         EndIf
      EndIf
      
   End Sequence

   If !lRet .And. Type("aSelAtu") = "A"// se não conseguiu selecionar, adiciona no array para tratamentos entre filiais Brasil e Off-Shore
      aAux := If(cFil = cFilAtu,aSelAtu,aSelOpos)
      AAdd(aAux,AClone(&(cAlias+"->({Ap104SeqIt(),EE9_SLDINI+WP_SLDATU})" )))
   EndIf
      
Return lRet

/*
    Funcao   : AE100CAMBIO()
    Autor    : Heder M Oliveira    
    Data     : 02/08/99 11:20
    Revisao  : 02/08/99 11:20
    Uso      : Manutencao campos de cambio
    Recebe   :
    Retorna  :
    Obs      : Função Substituída pela rotina de Câmbio. (EECAF200).
    Data     : 05/01/04 - 16:46.
*/
/*
FUNCTION AE100CAMBIO(cALIAS,nREG,nOPC,lManutCambio)
   Local lRET:=.T.,oDLG,nOpc1:=0
   Local aPos, nTamCol,nOUTROS
   
   Local nFobValue, nComis, nTotLiq, nFrete
   Local nFobValueRS, nComisRS, nTotLiqRS, nFreteRS, nSegRS, nTotalRS, nOutrosRS
       
   Private aTELA[0][0],aGets[0],nUsado:=0
   
   Default lManutCambio := .f.
   
   Begin Sequence
      M->EEC_CBBCNO := BUSCAINST(M->EEC_PREEMB,OC_EM,BC_COC)
      M->EEC_CBCRNO := BUSCAEMPRESA(M->EEC_PREEMB,OC_EM,CD_COC)
      IF TYPE("cAF110BANC") # "UI" .AND. TYPE("cAF110BANC") # "U"
         M->EEC_CBBANC := cAF110BANC
         M->EEC_CBAGEN := cAF110AGEN
         M->EEC_CBNCON := cAF110CONT
         M->EEC_CBBCNO := cAF110NOBC
      ELSEIF !EMPTY(M->EEC_CBBCNO)
             M->EEC_CBBANC := EEJ->EEJ_CODIGO
             M->EEC_CBAGEN := EEJ->EEJ_AGENCI
             M->EEC_CBNCON := EEJ->EEJ_NUMCON
      ELSE      
         M->EEC_CBBANC := SPACE(AVSX3("EEJ_CODIGO",AV_TAMANHO))
         M->EEC_CBAGEN := SPACE(AVSX3("EEJ_AGENCI",AV_TAMANHO))
         M->EEC_CBNCON := SPACE(AVSX3("EEJ_NUMCON",AV_TAMANHO))
         M->EEC_CBBCNO := SPACE(AVSX3("EEJ_NOME",AV_TAMANHO))
      ENDIF
      IF TYPE("cAF110CORR") # "UI" .AND. TYPE("cAF110CORR") # "U"
         M->EEC_CBCORR := cAF110CORR
         M->EEC_CBCRNO := cAF110NOCO
      ELSEIF ! EMPTY(M->EEC_CBCRNO)
             M->EEC_CBCORR := EEB->EEB_CODAGE
      ELSE
         M->EEC_CBCORR := SPACE(AVSX3("EEB_CODAGE",AV_TAMANHO))
         M->EEC_CBCRNO := SPACE(AVSX3("EEB_NOME",AV_TAMANHO))
      ENDIF
   
      DEFINE MSDIALOG oDlg TITLE STR0047+M->EEC_PREEMB FROM DLG_LIN_INI,DLG_COL_INI TO DLG_LIN_FIM,DLG_COL_FIM OF oMainWnd PIXEL //"Câmbio do Embarque "
         
         aPos := PosDlg(oDlg)
         
         IF lManutCambio
            aPos[3] -= 37+34 // Rodape
         Endif
      
         EnChoice( cAlias, nReg, nOpc, , , ,aITEMCAMBIO,aPos)
         
         IF lManutCambio
            aPos[1] := aPos[3]
            aPos[3] := aPos[1]+37
            
            nTamCol := (aPos[4]-aPos[2])/6
            
            // *** Rodape com os Totais ...
            @ aPos[1],aPos[2] TO aPos[3],aPos[4] PIXEL
            
            // Na Moeda do Processo
            @ aPos[1]+06,aPos[2]+1 SAY STR0048+M->EEC_MOEDA PIXEL SIZE 50,7 //"Total Incoterm "
            @ aPos[1]+15,aPos[2]+1 SAY STR0049+M->EEC_MOEDA PIXEL SIZE 50,7 //"Total FOB "
            @ aPos[1]+24,aPos[2]+1 SAY STR0050+M->EEC_MOEDA PIXEL SIZE 50,7 //"Total Liquido "
            
            nFobValue := (M->EEC_TOTPED+M->EEC_DESCON)-(M->EEC_FRPREV+M->EEC_FRPCOM+M->EEC_SEGPRE+M->EEC_DESPIN+AvGetCpo("M->EEC_DESP1")+AvGetCpo("M->EEC_DESP2"))
            nComis    := If(EEC->EEC_TIPCVL == "1",((M->EEC_TOTPED*M->EEC_VALCOM)/100),M->EEC_VALCOM)
			nTotLiq   := M->EEC_TOTPED-nCOMIS
            
            @ aPos[1]+06,(aPos[2]+1)+nTamCol MSGET M->EEC_TOTPED WHEN .F. SIZE 50,6 RIGHT PIXEL PICTURE AVSX3("EEC_TOTPED",AV_PICTURE)
            @ aPos[1]+15,(aPos[2]+1)+nTamCol MSGET nFobValue     WHEN .F. SIZE 50,6 RIGHT PIXEL PICTURE AVSX3("EEC_TOTPED",AV_PICTURE)
            @ aPos[1]+24,(aPos[2]+1)+nTamCol MSGET nTotLiq       WHEN .F. SIZE 50,6 RIGHT PIXEL PICTURE AVSX3("EEC_TOTPED",AV_PICTURE)
            
            @ aPos[1]+06,(aPos[2]+1)+2*nTamCol SAY STR0051  PIXEL SIZE 50,7 //"Frete"
            @ aPos[1]+15,(aPos[2]+1)+2*nTamCol SAY STR0052 PIXEL SIZE 50,7 //"Seguro"
            
            nFrete := M->EEC_FRPREV+M->EEC_FRPCOM
            @ aPos[1]+06,(aPos[2]+1)+3*nTamCol MSGET nFrete        WHEN .F. SIZE 50,6 RIGHT PIXEL PICTURE AVSX3("EEC_FRPREV",AV_PICTURE)
            @ aPos[1]+15,(aPos[2]+1)+3*nTamCol MSGET M->EEC_SEGPRE WHEN .F. SIZE 50,6 RIGHT PIXEL PICTURE AVSX3("EEC_SEGPRE",AV_PICTURE)
            
            @ aPos[1]+06,(aPos[2]+1)+4*nTamCol SAY STR0053   PIXEL SIZE 50,7 //"Outros"
            @ aPos[1]+15,(aPos[2]+1)+4*nTamCol SAY STR0054 PIXEL SIZE 50,7 //"Comissao"

            nOUTROS := M->EEC_DESPIN+AvGetCpo("M->EEC_DESP1")+AvGetCpo("M->EEC_DESP2")
            @ aPos[1]+06,(aPos[2]+1)+5*nTamCol MSGET nOUTROS WHEN .F. SIZE 50,6 RIGHT PIXEL PICTURE AVSX3("EEC_DESPIN",AV_PICTURE)
            @ aPos[1]+15,(aPos[2]+1)+5*nTamCol MSGET nComis WHEN .F. SIZE 50,6 RIGHT PIXEL PICTURE AVSX3("EEC_VALCOM",AV_PICTURE)
            
            // Em Reais
            aPos[1] := aPos[3]
            aPos[3] := aPos[1]+34
            
            @ aPos[1]+06,aPos[2]+1 SAY STR0055 PIXEL SIZE 50,7 //"Total Incoterm R$"
            @ aPos[1]+15,aPos[2]+1 SAY STR0056 PIXEL SIZE 50,7 //"Total FOB R$"
            @ aPos[1]+24,aPos[2]+1 SAY STR0057 PIXEL SIZE 50,7 //"Total Liquido R$"
            
            nFobValueRS := nFobValue*M->EEC_CBTX
            nComisRS    := nComis*M->EEC_CBTX
			nTotLiqRS   := nTotLiq*M->EEC_CBTX
            nTotalRS    := M->EEC_TOTPED*M->EEC_CBTX
            
            @ aPos[1]+06,(aPos[2]+1)+nTamCol MSGET nTotalRS       WHEN .F. SIZE 50,6 RIGHT PIXEL PICTURE AVSX3("EEC_TOTPED",AV_PICTURE)
            @ aPos[1]+15,(aPos[2]+1)+nTamCol MSGET nFobValueRS    WHEN .F. SIZE 50,6 RIGHT PIXEL PICTURE AVSX3("EEC_TOTPED",AV_PICTURE)
            @ aPos[1]+24,(aPos[2]+1)+nTamCol MSGET nTotLiqRS      WHEN .F. SIZE 50,6 RIGHT PIXEL PICTURE AVSX3("EEC_TOTPED",AV_PICTURE)
            
            @ aPos[1]+06,(aPos[2]+1)+2*nTamCol SAY STR0051  PIXEL SIZE 50,7 //"Frete"
            @ aPos[1]+15,(aPos[2]+1)+2*nTamCol SAY STR0052 PIXEL SIZE 50,7 //"Seguro"
            
            nFreteRS := nFrete*M->EEC_CBTX
            nSegRS   := M->EEC_SEGPRE*M->EEC_CBTX
            
            @ aPos[1]+06,(aPos[2]+1)+3*nTamCol MSGET nFreteRS  WHEN .F. SIZE 50,6 RIGHT PIXEL PICTURE AVSX3("EEC_FRPREV",AV_PICTURE)
            @ aPos[1]+15,(aPos[2]+1)+3*nTamCol MSGET nSegRS    WHEN .F. SIZE 50,6 RIGHT PIXEL PICTURE AVSX3("EEC_SEGPRE",AV_PICTURE)
            
            @ aPos[1]+06,(aPos[2]+1)+4*nTamCol SAY STR0053   PIXEL SIZE 50,7 //"Outros"
            @ aPos[1]+15,(aPos[2]+1)+4*nTamCol SAY STR0054 PIXEL SIZE 50,7 //"Comissao"
            
            nOutrosRS := (M->EEC_DESPIN+AvGetCpo("M->EEC_DESP1")+AvGetCpo("M->EEC_DESP2"))*M->EEC_CBTX
            
            @ aPos[1]+06,(aPos[2]+1)+5*nTamCol MSGET nOutrosRS WHEN .F. SIZE 50,6 RIGHT PIXEL PICTURE AVSX3("EEC_DESPIN",AV_PICTURE)
            @ aPos[1]+15,(aPos[2]+1)+5*nTamCol MSGET nComisRS  WHEN .F. SIZE 50,6 RIGHT PIXEL PICTURE AVSX3("EEC_VALCOM",AV_PICTURE)
         Endif
         
      ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||nOpc1:=1,IF(Obrigatorio(aGets,aTela),oDlg:End(),nOpc1:=0)},{||oDlg:End()}))
      
      IF nOpc1 == 1
         IF ExistBlock("EECPFN02")
            ExecBlock("EECPFN02",.F.,.F.)
         Endif
      Endif
      
   END Sequence

RETURN lRET
*/

/*
    Funcao   : AE100REGDOC(cALIAS,nREG,nOPC)
    Autor    : Heder M Oliveira    
    Data     : 04/08/99 18:06
    Revisao  : 
    Uso      : Manutencao campos de registro de documentos
    Recebe   :
    Retorna  :

*/
FUNCTION AE100REGDOC(cALIAS,nREG,nOPC)

IF EMPTY(M->EEC_NRINVO)
   M->EEC_NRINVO:=M->EEC_PREEMB
Endif

lRET:=AE101DetEEM(cALIAS,nREG,nOPC,STR0058+M->EEC_PREEMB,; //"Registro dos Documentos do Embarque "
                  aITEMREGDOC,EEM_IN)

//   Nopado por AWR Sexta Feira 13/08/1999

*  LOCAL lRET:=.T.,oDLG,nOpc1:=0
*  Private aTela[0][0],aGets[0],nUsado:=0
*  Begin Sequence
*     DEFINE MSDIALOG oDlg TITLE STR0058+M->EEC_PREEMB FROM 9,0 TO 28,80 OF oMAINWND //"Registro dos Documentos do Embarque "
*        EnChoice( cAlias, nReg, nOpc, , , ,aITEMREGDOC,{ 15, 1, 140, 315})
*     ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||nOpc1:=1,IF(Obrigatorio(aGets,aTela),oDlg:End(),nOpc1:=0)},{||oDlg:End()}))
*  END Sequence

RETURN lRET

/*
    Funcao   : AE100TRANSITO(cALIAS,nREG,nOPC)
    Autor    : Heder M Oliveira    
    Data     : 04/08/99 20:04
    Revisao  : 
    Uso      : Manutencao campos de transito
    Recebe   :
    Retorna  :

*/
FUNCTION AE100TRANSITO(cALIAS,nREG,nOPC)
   LOCAL lRET:=.T.,oDLG,nOpc1:=0
   Private aTela[0][0],aGets[0],nUsado:=0

   Begin Sequence
   
      DEFINE MSDIALOG oDlg TITLE STR0059+M->EEC_PREEMB FROM DLG_LIN_INI,DLG_COL_INI TO DLG_LIN_FIM,DLG_COL_FIM OF oMainWnd PIXEL //"Trânsito do Embarque "
      
         EnChoice( cAlias, nReg, nOpc, , , ,aITEMTRANSITO,PosDlg(oDlg))
         
      ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||nOpc1:=1,IF(Obrigatorio(aGets,aTela),oDlg:End(),nOpc1:=0)},{||oDlg:End()}))
      
   END Sequence
RETURN lRET

/*
    Funcao   : AE100FATURA(cALIAS,nREG,nOPC)
    Autor    : Heder M Oliveira    
    Data     : 04/08/99 20:04
    Revisao  : 
    Uso      : Manutencao campos de faturamento
    Recebe   :
    Retorna  :
*/

FUNCTION AE100FATURA(cALIAS,nREG,nOPC)

IF !AVFLAGS("EEC_LOGIX")
   lRET:=AE101DetEEM(cALIAS,nREG,nOPC,STR0060+M->EEC_PREEMB,; //"Faturamento do Embarque "
                  aITEMFATURA,EEM_NF)

//   Nopado por AWR Sexta Feira 13/08/1999

*  LOCAL lRET:=.T.,oDLG,nOpc1:=0
*  Private aTela[0][0],aGets[0],nUsado:=0
*  Begin Sequence
*     DEFINE MSDIALOG oDlg TITLE STR0060+M->EEC_PREEMB FROM 9,0 TO 28,80 OF oMAINWND //"Faturamento do Embarque "
*        EnChoice( cAlias, nReg, nOpc, , , ,aITEMFATURA,{ 15, 1, 70, 315})
*     ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||nOpc1:=1,IF(Obrigatorio(aGets,aTela),oDlg:End(),nOpc1:=0)},{||oDlg:End()}))
*  END Sequence
ELSE
   MsgStop('Ambiente integrado a ERP Externo! Verifique o faturamento na rotina "Notas Fiscais de Saída" no menu! ') //NCF - 02/06/2016
   lRET := .F.
ENDIF 

RETURN lRET  


/*
Funcao      : AE100DetTela
Parametros  : lTela:= .T. desenha tela
                      .F. refresh gets
Retorno     : .T.
Objetivos   : Apresentar detalhe com totais
Autor       : Cristiano A. Ferreira
Data/Hora   : 28/07/99 11:43
Revisao     : HEDER M OLIVEIRA 06/08/99
Obs.        :
*/
Function AE100DetTela(lTela,aPos,nTipo,oPanel)

   Local lRet := .T.
   Local nPRCTOI:= 0,nPRCINC := 0, cUm_Peso := "Kg"
   
   Private oRodape   
   Private nL1,nL2,nTamCol,C1,nC2,nC3,nC4

   Begin Sequence
   
      IF M->EE9_PRCINC == 0
         nPRCTOI := M->EE9_PRECO*AvTransUnid(M->EE9_UNIDAD, M->EE9_UNPRC, M->EE9_COD_I,M->EE9_SLDINI,.F.) //LRS
      Else
         nPRCTOI := M->EE9_PRCINC     
      EndIF
      
      IF M->EE9_PRCTOT == 0
         nPRCINC :=  (M->EE9_SLDINI * M->EE9_PRECO) //LRS
      Else
         nPRCINC := M->EE9_PRCTOT
      EndIF

      IF ! GetNewPar("MV_AVG0009",.F.)
         lLibPes := Type("SB1->B1_REPOSIC") <> "U" .And. Posicione("SB1",1,cFilSB1Aux+M->EE9_COD_I,"B1_REPOSIC") $ cSim
      Endif

      If lConvUnid
         EE2->(dbSetOrder(1))
         IF EE2->(dbSeek(xFilial()+MC_TUNM+TM_GER+M->EEC_IDIOMA+M->EE9_UNPES)) .And.;
              !Empty(EE2->EE2_DESCMA)

            cUm_Peso := AllTrim(EE2->EE2_DESCMA)
         Elseif !Empty(M->EE9_UNPES)
            cUm_Peso := M->EE9_UNPES
         EndIf
      Else
         // *** CAF 17/04/2001 Unidade de Medida do Peso ...
         IF Type("M->EEC_UNIDAD") <> "U"
            EE2->(dbSetOrder(1))
            IF EE2->(dbSeek(xFilial()+MC_TUNM+TM_GER+M->EEC_IDIOMA+M->EEC_UNIDAD))
               IF !Empty(EE2->EE2_DESCMA)
                  cUm_Peso := AllTrim(EE2->EE2_DESCMA)
               Elseif !Empty(M->EEC_UNIDAD)
                  cUm_Peso := M->EEC_UNIDAD
               Endif
            Endif
         Endif
      EndIf

      If ExistBlock("EECAE100")  //Ponto de entrada para digitação manual de pesos
         ExecBlock("EECAE100", .F., .F.,"DIG_PESOS")         
      Endif

      IF lTela
         nL1:= 4//aPos[1]+6 /* 126 */
         nL2:= nL1+9 /* 135*/

         nTamCol := (aPos[4]-aPos[2])/4

         nC1:=aPos[2]+1 /* 02 */
         nC2:=nC1+nTamCol /* 50 */
         nC3:=nC2+nTamCol /* 120 */
         nC4:=nC3+nTamCol /* 162 */

         //@ 120,01 TO 143,310 PIXEL
         @ aPos[1],aPos[2] TO aPos[3],aPos[4] PIXEL OF oPanel//oRodape
         
         //ER - 31/05/2007
         If ExistBlock("EECAP100")
            ExecBlock("EECAP100",.F.,.F.,{"ROD_ITENS_EMB",aPos})
         EndIf         
 
         @ nL1,nC1 SAY STR0049+M->EEC_MOEDA PIXEL SIZE 50,7 OF oPanel//oRodape//"Total FOB "
         @ nL1,nC3 SAY oSayPesLiq VAR STR0037+cUm_Peso PIXEL SIZE 50,7 OF oPanel//oRodape//"Peso Liquido "
         @ nL2,nC1 SAY STR0048+M->EEC_MOEDA PIXEL SIZE 50,7 OF oPanel//oRodape//"Total Incoterm "
         @ nL2,nC3 SAY oSayPesBru VAR STR0039+cUm_Peso PIXEL SIZE 50,7 OF oPanel//oRodape//"Peso Bruto "

//       @ nL1,nC2 MSGET oGetPrecoI VAR nPRCTOI       PICTURE AVSX3("EE9_PRCTOT",6) WHEN .F. SIZE 55,6 RIGHT PIXEL
         @ nL1,nC2 MSGET oGetPrecoI VAR nPRCTOI       PICTURE EECPreco("EE9_PRCINC", AV_PICTURE) WHEN .F. SIZE 65,6 RIGHT PIXEL OF oPanel//oRodape
         @ nL1,nC4 MSGET oGetPsLiq  VAR M->EE9_PSLQTO PICTURE AVSX3("EE9_PSLQTO",6) WHEN (nTipo == ALT_DET .Or. nTipo == INC_DET) .And. lLibPes SIZE 65,6 RIGHT PIXEL VALID (Positivo() .And. AllwaysTrue(AvExecGat("EE9_PSLQTO"))) OF oPanel//oRodape
//       @ nL2,nC2 MSGET oGetPreco  VAR M->EE9_PRCTOT PICTURE AVSX3("EE9_PRCTOT",6) WHEN .F. SIZE 55,6 RIGHT PIXEL
         @ nL2,nC2 MSGET oGetPreco  VAR nPRCINC       PICTURE EECPreco("EE9_PRCTOT", AV_PICTURE) WHEN .F. SIZE 65,6 RIGHT PIXEL OF oPanel//oRodape
         @ nL2,nC4 MSGET oGetPsBru  VAR M->EE9_PSBRTO PICTURE AVSX3("EE9_PSBRTO",6) WHEN (nTipo == ALT_DET .Or. nTipo == INC_DET) .And. lLibPes SIZE 65,6 RIGHT PIXEL VALID (Positivo() .And. AllwaysTrue(AvExecGat("EE9_PSBRTO"))) OF oPanel//oRodape

      Else
        If Type("oSayPesLiq") == "O"      
            oSayPesLiq:SetText(STR0037+cUm_Peso)
            oSayPesBru:SetText(STR0039+cUm_Peso)
            oSayPesLiq:Refresh()
            oSayPesBru:Refresh()
        Endif
        If Type("oGetPrecoI") == "O"
            oGetPrecoI:Refresh()
            oGetPsLiq:Refresh()
            oGetPreco:Refresh()
            oGetPsBru:Refresh()
        Endif

      Endif
   End Sequence
    
Return lRet

/*
Funcao      : AE100VALDET(nTipo,nRecno,aP_ALTERA)
Parametros  : nTipo 
              nRecno:= n.registro.
              aP_ALTERA := CAMPOS QUE PODEM SER ALTERADOS NA ENCHOICE
Retorno     : .T. / .F.
Objetivos   : validar/aceitar exclusao
Autor       : Heder M Oliveira
Data/Hora   : 25/11/98 11:51
Revisao     :
Obs.        :
*/
Function AE100VALDET(nTipo,nRecno,aP_ALTERA,oDLG)

Local lRet:=.T.,cOldArea:=select(), j, i
Local aOrd := SaveOrd({"EE8","EE9"})
Local nEmbarcado := 0
Local lRestaurou := .t.
Private lRetorno := .t.  // By JPP - 10/05/05 09:50

Begin Sequence

   If nTipo == INC_DET .OR. nTipo = ALT_DET
      
      // JPM - validações específicas para controle de qtdes entre Brasil e Off-Shore
      lGDFilAtu := .T.
      If lConsolida
         Ae104AuxIt(7) // recalcula totais.
         If !Ae104AuxIt(4)
            lRet := .f.
            Break
         EndIf
      EndIf
      For i := 1 To If(lConsolida,Len(aColsAtu),1)
            
         If lConsolida
            Ae104AuxIt(2,,.f.,i,,) // simula variáveis de memória de acordo com o aCols da GetDados
            lRestaurou := .f.
         EndIf

         If !lConsolida .Or. !Empty(M->WP_FLAG)
         
            If EECFlags("COMISSAO")
               
               // JPM - 03/08/05 - validação da Carta de Crédito
               If EECFlags("ITENS_LC")
                  If !Ae107VldProd(OC_EM)
                     lRet := .f.
                     Break
                  EndIf
               EndIf
            
               // JPM - 31/05/05 - Campo novo: tipo de comissão no item
               If EE9->(FieldPos("EE9_TIPCOM")) > 0 .And. !Empty(M->EE9_CODAGE) .And. Empty(M->EE9_TIPCOM)
                  MsgInfo(STR0149 + "'" + AllTrim(AvSx3("EE9_TIPCOM",AV_TITULO)) + "'",STR0063)//"Preencha o campo " ## "Aviso"
                  lRet := .f.
                  Break
               EndIf
      
               // JPM - Para o tipo 'Percentual por Item' o percentual de comissao deve ser informado.
               /* AAF 09/01/2014 - Permitir itens sem comissão.
               If !Empty(M->EE9_CODAGE) .And. M->EE9_PERCOM = 0
                  If WorkAg->(DbSeek(M->EE9_CODAGE+AvKey(CD_AGC+"-"+Tabela("YE",CD_AGC,.f.),"EEB_TIPOAG")+;
                                      If(EE9->(FieldPos("EE9_TIPCOM")) > 0,M->EE9_TIPCOM,"")))
                     If WorkAg->EEB_TIPCVL = "3" // Percentual por Item.
                        MsgInfo(STR0163,STR0063)//"O percentual de comissão deve ser informado, pois a comissão é do tipo 'percentual por item'","Aviso"
                        lRet := .f.
                        Break
                     EndIf
                  EndIf
               EndIf
               */
            EndIf
           
            IF TYPE("SB1->B1_REPOSIC") <> "U"
               IF Posicione("SB1",1,cFilSB1Aux+   m->EE9_COD_I,"B1_REPOSIC") $cSim
                  lAltQtd := !EMPTY(m->EE9_SLDINI)
                  lAltFor := !EMPTY(m->EE9_FORN)
                  lAltLoj := !EMPTY(m->EE9_FOLOJA)
                  lAltEmb := !EMPTY(m->EE9_EMBAL1)
                  lAltQE  := !EMPTY(m->EE9_QE)
                  lAltQem := !EMPTY(m->EE9_QTDEM1)
                  lAltNcm := !EMPTY(m->EE9_POSIPI)
                  HELP(" ",1,"AVG0000629") //MSGINFO("Este é um produto para reposição, os valores serão zerados","Aviso")
                  m->EE9_SLDINI := IF(laltQtd,m->EE9_SLDINI,1)
                  m->EE9_FORN   := IF(laltFor,m->EE9_FORN,".")
                  m->EE9_FOLOJA := IF(laltLoj,m->EE9_FOLOJA,".")
                  m->EE9_EMBAL1 := IF(laltEmb,m->EE9_EMBAL1,".")
                  m->EE9_QE     := IF(laltQE,m->EE9_QE,1)
                  m->EE9_QTDEM1 := IF(laltQem,m->EE9_QTDEM1,1)
                  m->EE9_POSIPI := IF(laltNcm,m->EE9_POSIPI,".")
                  m->EE9_PSLQUN := 1
                  m->EE9_PSBRUN := 1
                  m->EE9_PRECO  := 1
                  m->EE9_PRECOI := 1
                  m->EE9_PRCTOT := 1
                  m->EE9_PRCINC := 1
               ENDIF
            ENDIF
      
            If EECFlags("INVOICE") //By OMJ - 22/06/2005 15:35 - Tratamento de Invoice
               If !Ae108AltItem("EE9_SLDINI",If(Empty(WorkIP->WP_FLAG) ,;
                                                IF(EMPTY(WorkIP->WP_OLDINI),WorkIP->WP_SLDATU,WorkIP->WP_OLDINI) ,;
                                                WorkIP->EE9_SLDINI) ,;
                                                M->EE9_SLDINI)
                  lRet := .F.
                  Break                         
               EndIf
            EndIf                           
            
            If lCommodity .And. lIntermed .And.;
                                (xFilial("EEC") == cFilEx) //AvKey(GetMv("MV_AVG0024"),"EEC_FILIAL"))
      
               // ** Caso o item tenha fixação de preço na fase de pedido, o sistema não permite o embarque sem preço.
               If Empty(M->EE9_PRECO)
                  If !Empty(WorkIp->EE9_PRECO)
                     MsgStop(STR0131+ENTER+; //"Este item possue fixação de preço na fase de pedido, o preço "
                             STR0132,STR0035) //"deve ser informado."###"Atenção"
                     lRet:=.f.
                     Break
                  EndIf
               EndIf
      
               nTmpPreco := M->EE9_PRECO
               M->EE9_PRECO := 1
               lRet:=Obrigatorio(aGets,aTela)
               M->EE9_PRECO:=nTmpPreco
            Else
               lRet:=Obrigatorio(aGets,aTela)
            EndIf
            If !lRet
               Break
            EndIf
      
            IF TYPE("SB1->B1_REPOSIC") <> "U"
               IF Posicione("SB1",1,cFilSB1Aux+m->EE9_COD_I,"B1_REPOSIC") $cSim
                  m->EE9_SLDINI := IF(laltQtd,m->EE9_SLDINI,0)
                  m->EE9_FORN   := IF(laltFor,m->EE9_FORN,"")
                  m->EE9_FOLOJA := IF(laltLoj,m->EE9_FOLOJA,"")
                  m->EE9_EMBAL1 := IF(laltEmb,m->EE9_EMBAL1,"")
                  m->EE9_QE     := IF(laltQE,m->EE9_QE,0)
                  m->EE9_QTDEM1 := IF(laltQem,m->EE9_QTDEM1,0)
                  m->EE9_POSIPI := IF(laltNcm,m->EE9_POSIPI,"")
                  m->EE9_PSLQUN := 0
                  m->EE9_PSBRUN := 0
                  m->EE9_PRECO  := 0
                  m->EE9_PRECOI := 0
                  m->EE9_PRCTOT := 0
                  m->EE9_PRCINC := 0
               ENDIF
            ENDIF
      
         EndIf
         
         EE8->(dbSetOrder(1))
         EE8->(DBSeek(XFILIAL()+WORKIP->(EE9_PEDIDO+EE9_SEQUEN+EE9_COD_I)))
         EE9->(dbSetOrder(3))
         IF EE9->(dbSeek(xFilial()+WorkIP->EE9_PREEMB+WorkIP->EE9_SEQEMB))
            nEmbarcado := EE9->EE9_SLDINI
         Endif
   
         /*
         Rotina alterada p/ atualizar o saldo quando for alterar um embarque efetivado.
         Autor      : Alexsander Martins dos Santos
         Data e Hora: 14/06/2004 às 14:08.
   
         IF Empty(WorkIP->WP_FLAG) // Esta marcando ...
            M->WP_SLDATU := (EE8->EE8_SLDATU+nEmbarcado)-M->EE9_SLDINI
         Else
            M->WP_SLDATU := (EE8->EE8_SLDATU+nEmbarcado)
         Endif
         */
         
         /* Nopado po ER - 29/06/2007 - A variável correta é a lConsolida, já que lOldConsol é refente a Rotina
         de Consolidação e lConsolida verifica se haverá consolidação nos itens desse processo.
         
         If !lOldConsol // no tratamento de controle de qtdes já trata na hora da digitação.
         */
         If !lConsolida  
            If (nSelecao == ALTERAR .and. !Empty(EEC->EEC_DTEMBA) .Or.;
               (lIntermed .And. nSelecao == ALTERAR .And. cFilEx == SM0->M0_CODFIL))

               M->WP_SLDATU := (EE8->EE8_SLDATU+nEmbarcado)-M->EE9_SLDINI
            Else
               IF Empty(WorkIP->WP_FLAG) // Esta marcando ...
                  M->WP_SLDATU := (EE8->EE8_SLDATU+nEmbarcado)-M->EE9_SLDINI
               Else
                  //M->WP_SLDATU := (EE8->EE8_SLDATU+nEmbarcado) 
                  M->WP_SLDATU := EE8->EE8_SLDATU+(WorkIp->EE9_SLDINI-M->EE9_SLDINI)
               Endif
            EndIf
         EndIf
      
         // ** AAF 27/09/04 - Valida o Item para Back to Back
         If lBACKTO .AND. lRet .AND. !Empty(M->EE9_INVPAG)
            lRet := AP106Valid("EE9_VLPAG")
         Endif
         // **
         
         If !EECFlags("COMMODITY") .Or. Empty(M->EE9_RV) // JPM - 10/01/06 - se tiver r.v. não liquida saldo.
            If ((lIntegra .Or. AvFlags("EEC_LOGIX")) .And. !Empty(M->EE9_NF)) .And. !lOldConsol
               IF (lIntDraw .and. VerACParcial()) .or. ((lIntegra .Or. AvFlags("EEC_LOGIX")) .And. !Empty(M->EE9_NF)) .OR.;
                  (!lMsgZeraSaldo .And. M->WP_SLDATU > 0 .AND. MSGNOYES(STR0041   +WORKIP->EE9_PEDIDO+CRLF+; //"Pedido: " // ** By JPP - 14/03/2007 - lMsgZeraSaldo - Desabilita/Habilita mensagem(opção) para eliminar saldo de pedidos embarcados parcialmente.
                                                  STR0042+WORKIP->EE9_SEQUEN+CRLF+; //"Sequencia: "
                                                  STR0043     +WORKIP->EE9_COD_I+CRLF+; //"Item: "
                                                  STR0044    +TRANSFORM(M->WP_SLDATU,AVSX3("EE8_SLDATU",AV_PICTURE))+CRLF+; //"Saldo: "
                                                  STR0045,STR0046)) //"Deseja Liquidar o Saldo ?"###"Embarque Parcial"
                  
                  If lConsolOffShore //JPM - 07/11/05 - também liquida saldo da outra filial
                     For j := 1 To Len(aObjs[3]:aCols)
                        If M->WP_SLDATU >= GdFieldGet("WP_SLDATU", j,, aHeaderOpos, @aObjs[3]:aCols) //M->WP_SLDATU
                           M->WP_SLDATU -= GdFieldGet("WP_SLDATU", j,, aHeaderOpos, @aObjs[3]:aCols)
                           GdFieldPut("WP_SLDATU", 0, j, aHeaderOpos, @aObjs[3]:aCols)
                        Else
                           GdFieldPut("WP_SLDATU", (M->WP_SLDATU - M->WP_SLDATU), j, aHeaderOpos, @aObjs[3]:aCols)
                           M->WP_SLDATU := 0
                        EndIf
                        If M->WP_SLDATU == 0
                           Exit
                        EndIf
                     Next
                     aColsOpos := aClone(aObjs[3]:aCols)
                  EndIf
                  M->WP_SLDATU := 0
               EndIf
            EndIf
         EndIf
         // essa deve ser a última validação.
         
         If lConsolida
            Ae104AuxIt(3,,.f.,i,.t.,) // restaura variáveis de memória
            lRestaurou := .t.
         EndIf

      Next
      
      // LCS - 27/09/2002 - INCLUI A CHAMADA DO PONTO DE ENTRADA
      IF (EXISTBLOCK("EECPEM48"))
         EXECBLOCK("EECPEM48",.F.,.F.)
      ENDIF
   
      //TRP - 14/12/2011 - Padronização do Ponto de Entrada EECAE100.
      If ExistBlock("EECAE100")
         ExecBlock("EECAE100",.F.,.F.,{"VALIDA_ITEM"})
      Endif 
   
      If ! lRetorno     // By JPP - 10/05/05 09:50 - A variável lretorno pode ser alterada pelo ponto de entrada.
         lRet := lRetorno
      EndIf
   Endif

   //DFS - Inclusão de tratamento para que, os dados sejam preenchidos corretamente.
   If (Empty(M->EE9_NRSD) .And. Empty(M->EE9_DTDDE) .And. !Empty(M->EE9_DTAVRB)) .OR. (Empty(M->EE9_NRSD) .And. !Empty(M->EE9_DTDDE))  .Or. (!Empty(M->EE9_NRSD) .And. Empty(M->EE9_DTDDE)) 
       MsgStop(STR0234,STR0213) //"Dados incompletos para o S.D. Revise os campos 'Nro S.D.' e 'Data S.D.'."###"Atenção"
       lRet:= .F.  
       Break
   EndIf
   
   // O metodo :End() faz validação dos dados da Enchoice atraves dos valids do SX3, quando existem
   // informações inconsistentes o mesmo não fecha a janela.
   If !oDlg:End()      
   //IF oDlg:nResult == 2
      // Não fechou a janela
      lRET := .F.
   Endif
   
   If lRet .And. EECFlags("INTTRA")
      M->EE9_DINT   := Ae110ChgTags(M->EE9_DINT)
      M->EE9_VM_DES := Ae110ChgTags(M->EE9_VM_DES)
   EndIf
   
End Sequence

If !lRestaurou
   Ae104AuxIt(3,,.f.,i,.t.,) // restaura variáveis de memória
EndIf

RestOrd(aOrd)
dbSelectArea(cOldArea)
   
Return lRet

/*
Funcao      : AE100Volume
Parametros  : nenhum
Retorno     : nenhum
Objetivos   : Apresentar os volumes do pedido
Autor       : Cristiano A. Ferreira
Data/Hora   : 20/07/99 10:10
Revisao     :
Obs.        :
*/
Static Function AE100Volume(lGravar)

Local nRecIP  := WorkIP->(RecNo())

Local cSequen, i
Local oDlg, oLbx, oMsBtn, oFont

Local aEmb    := {}
Local aLista  := {}

Local aOrd:= SaveOrd("EEK",2) // Salva a Ordem do EEK, e seta a ordem 2
Local nQtde, cEmbalagem, nPenultimo
Local nQtd_Vol, nVolume

Local lITCubagem := SuperGetMV("MV_AVG0010", .F., .F., xFilial("EE7"))

Default lGravar := .f.

If ValType(lITCubagem) <> "L"
   lITCubagem := .F.
EndIf

Begin Sequence          
   //JVR - 17/12/09
   If EECFLAGS("INTTRA")
      Break
   EndIf 

   If !lITCubagem // AMS - 16/07/2004 às 17:22.

      If !GetMv("MV_AVG0008",,.f.) // se .T., permite gravar embarque sem itens.
         While .T.
            WorkIp->(DbGoTop())
            lExit := .f.
            While WorkIp->(!EoF())
               If !Empty(WorkIp->WP_FLAG) // JPM - se achar item marcado, não dá mensagem.
                  lExit := .t.
                  Exit
               EndIf
               WorkIp->(DbSkip())
            EndDo
            If lExit
               Exit
            EndIf
            EECHelp(" ",1,"AVG0000630")
            BREAK
         EndDo
      EndIf


      IF ! Empty(M->EEC_EMBAFI) 
         IF M->EEC_CALCEM == "1"
            // Calculo por Volume
            IF Empty(M->EEC_CUBAGE)
               IF ! EE5->(dbSeek(xFilial()+M->EEC_EMBAFI))
                  EECMsg(STR0061+M->EEC_EMBAFI+STR0062,STR0063) //"Volume "###" não foi encotrado no Cadastro de Embalagens !"###"Aviso"
                  Break
               Endif
                      
               IF Empty(EE5->EE5_HALT*EE5->EE5_LLARG*EE5->EE5_CCOM)
                  EECHelp(" ",1,"AVG0000631") //MsgInfo("Cubagem do Volume não foi preenchido !","Aviso")
                  Break
               Endif
            
               M->EEC_CUBAGE := EE5->EE5_HALT*EE5->EE5_LLARG*EE5->EE5_CCOM
            Endif
         Endif
         //DFS - 06/06/13 - Retirado tratamento que força o calculo ser por quantidade, quando nao houver embalagem preenchida, visto que, o certo é forçar o preenchimento do campo volume
         /*Else
             M->EEC_CALCEM := "2" // Calculo por Qtde.
         */
      Endif

   EndIf
  

   WorkIP->(dbGoTop())

   While ! WorkIP->(Eof())

      IF Empty(WorkIP->WP_FLAG)
         WorkIP->(dbSkip())
         Loop
      Endif
      
      cSequen := WorkIP->EE9_SEQEMB
      
      // *** Posiciona o Work de Embalagens no ultimo item de uma 
      // *** determinada sequencia do pedido atual.
      // caf 21/01/2000 11:24 IF WorkEm->(dbSeek(M->EEC_PREEMB+cSequen,,.T.))
      IF WorkEm->(AVSeekLast(M->EEC_PREEMB+cSequen))
         IF M->EEC_CALCEM == "2"
            IF !Empty(M->EEC_EMBAFI)
               // *** Calculo por Quantidade
               IF WorkEm->EEK_EMB != M->EEC_EMBAFI
                  IF (Type("lSched") == "L" .And. lSched) .Or. ! EECGetVol(StrZero(Val(WorkEm->EEK_SEQ)+1,2),WorkIP->EE9_COD_I,M->EEC_EMBAFI,WorkEm->EEK_QTDE,M->EEC_PREEMB,WorkIP->EE9_SEQUEN,WorkIP->EE9_EMBAL1,OC_EM)
                     Break
                  Endif
               Endif
            Endif
            
            nVolume := WorkEm->EEK_QTDE
              
            WorkEm->(dbSkip(-1))
            IF ! WorkEm->(Bof()) .And. WorkEm->EEK_SEQUEN == cSequen
               cEmbalagem := WorkEm->EEK_EMB
               nQtde      := WorkEm->EEK_QTDE
            Else
               cEmbalagem := WorkIP->EE9_EMBAL1
               nQtde      := WorkIP->EE9_QTDEM1
            Endif
            
            nVolume := nQtde/nVolume
         ELSE
            // *** Calculo por Volume
            IF WorkEm->EEK_EMB == M->EEC_EMBAFI
               WorkEm->(dbSkip(-1))
            Endif
            
            IF ! WorkEm->(Bof()) .And. WorkEm->EEK_SEQUEN == cSequen
               cEmbalagem := WorkEm->EEK_EMB
               nQtde      := WorkEm->EEK_QTDE
            Else
               cEmbalagem := WorkIP->EE9_EMBAL1
               nQtde      := WorkIP->EE9_QTDEM1
            ENDIF
         ENDIF
      Else
         // A embalagem digitado no item ja e a embalagem final
         cEmbalagem := WorkIP->EE9_EMBAL1
         nQtde      := WorkIP->EE9_QTDEM1
               
         IF M->EEC_CALCEM == "2" // Calculo por Quantidade
            IF !Empty(M->EEC_EMBAFI)
               IF (Type("lSched") == "L" .And. lSched) .Or. ! EECGetVol(StrZero(Val(WorkEm->EEK_SEQ)+1,2),WorkIP->EE9_COD_I,M->EEC_EMBAFI,WorkEm->EEK_QTDE,M->EEC_PREEMB,WorkIP->EE9_SEQUEN,WorkIP->EE9_EMBAL1,OC_EM)
                  Break
               Endif
               
               nVolume := nQtde/WorkEm->EEK_QTDE
            Else
               nVolume := WorkIP->EE9_QE
            Endif
         Endif
      Endif
      
      IF ! EE5->(dbSeek(xFilial()+cEmbalagem))
         EECMsg(STR0064+cEmbalagem+STR0065,STR0035) //"Erro de integridade, embalagem "###" não encontrada no cadastro de embalagens !"###"Atenção"
         WorkIP->(dbSkip())
         Loop
      Endif
      
      IF M->EEC_CALCEM == "2"
         // Calculo por Quantidade
         nQtd_Vol := nVolume
      Else 
         // Calculo por Volume
         nQtd_Vol := EE5->(EE5_HALT*EE5_LLARG*EE5_CCOM)
      Endif
         
      aAdd(aEmb,{EE5->EE5_CODEMB,AllTrim(EE5->EE5_DESC),nQtde,EE5->EE5_PESO,nQtd_Vol,WorkIP->EE9_SEQEMB,WorkIP->EE9_SLDINI,WorkIP->EE9_COD_I})
         
      WorkIP->(dbSkip())
   Enddo
   
   IF Empty(aEmb)
      Break
   Endif
   
   // *** Gera aLista, baseado em aEmb ...
   EECBuildList(aLista,aEmb,M->EEC_EMBAFI,M->EEC_CALCEM,M->EEC_PREEMB,OC_EM,lGravar,M->EEC_CUBAGE)
   
   IF (Type("lSched") == "L" .And. lSched) .Or. lGravar 
      Break
   Endif
   
   If Len(aLista) > 0
   
      DEFINE FONT oFont NAME "Courier New" SIZE 0,-12

      DEFINE MSDIALOG oDlg TITLE STR0006 FROM 7,3 TO 20,75 OF oMainWnd //"Volumes"

         @ 0.5,0.6 LISTBOX oLbx ITEMS aLista SIZE 275,70 OF oDlg FONT oFont

         DEFINE SBUTTON oMsBtn FROM 80,253 TYPE 1 ACTION (oDlg:End()) ENABLE OF oDlg

         // *** Disabilita o Cancel (x) da Dialog ...
         oDlg:nStyle := nOR( DS_MODALFRAME, WS_POPUP, WS_CAPTION, WS_VISIBLE )
         // ***

         oDlg:bStart := {|| oMsBtn:SetFocus() }

      ACTIVATE MSDIALOG oDlg CENTERED

      WorkIP->(dbGoTo(nRecIP))

      oFont:End() 
   EndIf
End Sequence

RestOrd(aOrd) // Restaura ordem dos alias ...

Return NIL

/*
Funcao      : AE100Embalagens
Parametros  : nOpc := 2 - Visualizacao
                      3 - Inclusao
                      4 - Alteracao
                      5 - Exclusao
Retorno     : nenhum
Objetivos   :
Autor       : Cristiano A. Ferreira
Data/Hora   : 16/07/99 15:41
Revisao     :
Obs.        :
*/
/*
FUNCTION AE100Embalagens( nOpc )

LOCAL oDlg, oMark
LOCAL aEmbCpos 
LOCAL bOk, bCancel
LOCAL nSelect := Select()
local oGetPedido, oGetEmb

Private nOpcB := 0

// Gera campos para a MSSELECT ...
aEmbCpos := ArrayBrowse("EEK","WorkEm")

WorkEm->(dbSeek(M->EEC_PREEMB+M->EE9_SEQUEN))

dbSelectArea("WorkEm")

SET FILTER TO (EEK_PEDIDO+EEK_SEQUEN == M->EEC_PREEMB+M->EE9_SEQEMB)

dbGoTop()

While .T.
   nOpcB := 0

   DEFINE MSDIALOG oDlg TITLE "Embalagens do Processo "+M->EEC_PREEMB ;
          FROM 9,0 TO 28,70 OF oMainWnd

   @ 1.4, .8 SAY "Pedido Export."
   @ 1.4, 08 MSGET oGetPedido VAR M->EEC_PREEMB SIZE 50,8 OF oDlg WHEN .F.
   
   @ 2.2, .8 SAY "Emabalagem"
   @ 2.2, 08 MSGET oGetEmb VAR M->EE9_EMBAL1 SIZE 50, 8 OF oDlg WHEN .F.
   
   oGetEmb:Disable()
   oGetPedido:Disable()
   
   oMark:= MSSELECT():New("WorkEm",,,aEmbCpos,,,{40,4,140,261})
   oMark:bAval := {|| nOpcB := 2, oDlg:End() }
                  
   bOk     := {|| nOpcB := 1, oDlg:End() }
   bCancel := {|| nOpcB := 0, oDlg:End() }
   
   ACTIVATE MSDIALOG oDlg ON INIT AP102Bar(nOpc,oDlg,bOk,bCancel)
   
   IF nOpcB == 2
      AE100EmbQtde(nOpc)
      Loop
   Endif
   
   Exit
Enddo

dbSelectArea("WorkEm")
SET FILTER TO 
dbGoTop()

Select(nSelect)

Return NIL   
*/
/*
Funcao      : AE100EmbQtde
Parametros  : 
Retorno     : nenhum
Objetivos   :
Autor       : Cristiano A. Ferreira
Data/Hora   : 16/07/99 15:41
Revisao     :
Obs.        :
*/
/*
FUNCTION AE100EmbQtde(nOpc)

   Local oDlg,nInc,nOpcao:=0
   Local cNewTit := "Embalagens do Processo "+ALLTRIM(M->EEC_PREEMB)+" da Embalagem "+M->EE9_EMBAL1
   Local cField, bField
   
   Private aTela[0][0],aGets[0]

   Begin Sequence
      
      IF WorkEm->(Bof() .And. Eof())
         MsgInfo("Não existem registros para a alteração !","Atenção")
         Break
      Elseif WorkEm->(Bof() .Or. Eof())
         MsgInfo("Não há registro selecionado para a alteração !","Atenção")
         IF WorkEm->(Bof())
            WorkEm->(dbGoTop())
         Else
            WorkEm->(dbGoBottom())
         Endif
         
         Break
      Endif

      For nInc := 1 TO WorkEm->(FCount())
         M->&(WorkEm->(FIELDNAME(nInc))) := WorkEm->(FIELDGET(nInc))
      Next nInc
         
      DEFINE MSDIALOG oDlg TITLE cNewTit FROM DLG_LIN_INI,DLG_COL_INI TO DLG_LIN_FIM,DLG_COL_FIM OF oMainWnd PIXEL

      EnChoice("EEK", , 3, , , , , aPos2,IF(STR(nOpc,1)$'2,5',{},{"EEK_QTDE"}) , 3)
      
      ACTIVATE MSDIALOG oDlg;
         ON INIT (EnchoiceBar(oDlg,{||nOpcao:=1,IF(Obrigatorio(aGets,aTela),oDlg:End(),nOpcao:=0)},{||oDlg:End()}))
      
      IF nOpcao == 1
         For nInc := 1 To WorkEm->(FCount())
            
            cField := WorkEm->(FieldName(nInc))
            bField := MemVarBlock(cField)
            
            IF ValType(bField) == "B"
               WorkEm->(FieldPut(nInc,Eval(bField)))
            Endif
         Next
      Endif
                               
   End Sequence
      
   
Return NIL
*/
/*
Funcao      : AE100Saldo
Parametros  : cPedido := Nro do Pedido no EE8
              cSequen := Nro da Sequencia pedido
              nSaldo  := Saldo do item
Retorno     : nenhum
Objetivos   : Atualizar saldo do processo
Autor       : Cristiano A. Ferreira
Data/Hora   : 11/08/99 09:41
Revisao     : WFS 08/03/2010 - Revisão dos tratamentos de atualização dos itens da grade.
Obs.        :
*///-----------------------------------------------------------------
FUNCTION AE100Saldo(cPedido,cSequen,nSaldo,lSoma, lElimResFat, cProduto)
Local aOrd := SaveOrd({"EE7","EE8","EE9","SC6"}),;
      lExistEmbarq := .f.


If !GetMV("MV_AVG0067",, .F.) .And. lElimResFat
   aOrd := SaveOrd({"EE7","EE8","EE9","SC6"})
Else
   aOrd := SaveOrd({"EE7","EE8","EE9"})
EndIf

Default lSoma := .f.
Default cProduto := ""

Begin Sequence
      
      If !Empty(cProduto)
         If !AvFlags("GRADE")
            cProduto := ""
         EndIf
      EndIf
   
      EE9->(dbSetOrder(1))
      EE8->(dbSetOrder(1))
      IF ! EE8->(dbSeek(XFILIAL("EE8")+cPedido+cSequen+cProduto))
         EECMsg(STR0066+CRLF+;                //"Erro de integridade na função AE100Saldo:"
                 STR0067+cPedido+CRLF+;       //"Processo: "
                 STR0068+cSequen+CRLF+CRLF+;  //"Sequência: "
                 STR0069, STR0063, "MsgStop") //"Não encontrado no EE8 !"###"Aviso"
         Break
      Endif
      EE9->(dbSeek(xFilial()+cPedido+cSequen))
      DO While EE9->(!Eof() .And. EE9_FILIAL == xFilial("EE9")) .And. EE9->(EE9_PEDIDO+EE9_SEQUEN) == cPedido+cSequen
         IF EE9->EE9_STATUS <> ST_PC
            lExistEmbarq := .t.
            Exit
         Endif
         EE9->(dbSkip())
      Enddo
      
      EE8->(RecLock("EE8",.F.))

      /*
      AMS - 07/11/2005. Implementada condição para não executar a função "MARESDOFAT" quando o parametro MV_AVG0067 for .T.
      */
      //RMD - 15/01/08 - Só elimina o resíduo caso o usuário tenha confirmado
      If !GetMV("MV_AVG0067",, .F.) .And. lElimResFat
         IF lIntegra .And. lExistEmbarq .And. ! lSoma .And. nSaldo == 0
            EE7->(DBSETORDER(1))
            EE7->(DBSEEK(XFILIAL("EE7")+EE8->EE8_PEDIDO))
            IF EE7->(FIELDPOS("EE7_GPV")) = 0 .OR. EE7->EE7_GPV $ cSIM
               SC6->(dbSetOrder(1))
               IF SC6->(dbSeek(xFilial()+AvKey(EE7->(POSICIONE("EE7",1,xFilial()+EE8->EE8_PEDIDO,"EE7_PEDFAT")),"C6_NUM")+AvKey(EE8->EE8_FATIT,"C6_ITEM")))
                  MARESDOFAT(SC6->(RecNo()), .F.,.T.)
               Endif
            ENDIF
         ENDIF      
      EndIf

      IF ! lExistEmbarq
         EE8->EE8_SLDATU := If(EE8->EE8_SLDINI > 0, EE8->EE8_SLDINI, 0)
      Else
         IF lSoma
            EE8->EE8_SLDATU += nSaldo
         Else
            /* by JBJ - 15/06/04 - Caso o SigaEEC esteja integrado com o SigaFat() o controle de saldo
                                   é realizado com base apenas no campo de quantidade (EE9_SLDINI).
                                   Visando atender as situações de embarques parciais com um único item
                                   em mais de uma nota no SigaFat. */
            If !(lIntegra .Or. AvFlags("EEC_LOGIX")) .Or. Empty(WorkIP->EE9_NF)
               EE8->EE8_SLDATU := nSaldo
            Else
               EE8->EE8_SLDATU -= WorkIp->EE9_SLDINI
            EndIf
         Endif
         If EE8->EE8_SLDATU < 0 // nSaLdo < 0
            EE8->EE8_SLDATU := 0
         EndIf
      Endif
      EE8->(MSUnlock())
      
End Sequence
RestOrd(aOrd,.t.)
Return NIL

/*
Funcao      : AE100GrvEmb
Parametros  : nenhum
Retorno     : NIL
Objetivos   : Grava informacoes do Work de embalagens no EEK
Autor       : Cristiano A. Ferreira
Data/Hora   : 11/08/99 10:30
Revisao     :
Obs.        :
*/
FUNCTION AE100GrvEmb

Begin Sequence

   IF WorkEm->(LastRec()) == 0
      Break
   Endif
   
   WorkEm->(dbSeek(M->EEC_PREEMB+EE9->EE9_SEQEMB))

   While ! WorkEm->(Eof()) .And. WorkEm->(EEK_PEDIDO+EEK_SEQUEN) == ;
                                 M->EEC_PREEMB+EE9->EE9_SEQEMB

      EEK->(RecLock("EEK",.T.))
      
      AVReplace("WorkEm","EEK")
      
      EEK->EEK_TIPO   := OC_EM
      EEK->EEK_PEDIDO := M->EEC_PREEMB
      EEK->EEK_SEQUEN := EE9->EE9_SEQEMB
      EEK->EEK_FILIAL := xFilial("EEK")  // By JPP - 12/04/2006 - 11:00
      
      EEK->(MSUNLOCK())
       
      WorkEm->(dbSkip())
   Enddo
   
End Sequence

Return NIL


/*
Funcao      : AE100VIEWIT()
Parametros  :
Retorno     : NIL
Objetivos   : Permitir manutencao de outras descricoes da moeda
Autor       : Heder M Oliveira
Data/Hora   : 25/11/98 11:47
Revisao     : Cristiano A.Ferreira
              20/01/2000 15:18
Obs.        :
*/
STATIC Function AE100VIEWIT()
    
    Local oDlg,nInc,cNewtit,aPos
    Local nSelect := Select()
    
    Local bOk := {|| nOpc1 := 1, oDlg:End() }
    Local bCancel := {|| oDlg:End() },nOpc1:=0
    
    Private aTela[0][0],aGets[0]
    Private aItButtons := {}// By JPP 14/11/2007 - 14:00  
    Private oEnch //FDR - 26/06/12
       
    Begin Sequence
       If lItFabric // By JPP 14/11/2007 - 14:00
          aAdd(aItButtons,{"AVG_FABRIC",{|| AE109FabrIt() },STR0191,STR0192}) // "Fabricantes Itens" ### "Fabric It"
       EndIf

      //TRP- 20/02/2009
      If Select("WorkEDG") > 0 .and. !IsVazio("WorkEDG") .and. Type ("lDrawSC") == "L" .and. lDrawSC
         aAdd(aItButtons,{"CTBREPLA",{|| AE100Insumos(oDlg, 1)},STR0228,STR0228}) //STR0228	"Insumos"
      Endif
       For nInc := 1 TO WorkIP->(FCount())
          M->&(WorkIP->(FIELDNAME(nInc))) := WorkIP->(FIELDGET(nInc))
       Next nInc
       
       cNewTit:=(STR0040+M->EE9_PREEMB+" - "+ STR0002) //"Definição de Produtos para o Embarque "
       
       DEFINE MSDIALOG oDlg TITLE cNewTit FROM DLG_LIN_INI,DLG_COL_INI TO DLG_LIN_FIM,DLG_COL_FIM OF oMainWnd PIXEL
          
          aPos := PosDlg(oDlg)  
          aPos[3] -= 28 // Rodape
          
          If lAbriuExp
             //"Definição do Arotina para a Visualização do Drawback"
             Private aRotina:= {{"","",0,0},{"","",0,0},{"","",0,3}}
          Endif          
          
          //EnChoice( "EE9", ,3, , , ,aItemEnchoice,aPos,{},3,,,,oDlg)
          //FDR - 26/06/12
          oEnch := MsMGet():New("EE9", , /*2*/3, , , ,aItemEnchoice,aPos,,3,,,,oDlg)  // GFP - 11/01/2013
          oEnch:oBox:Align := CONTROL_ALIGN_TOP
          
          aPos[1] := aPos[3]
          aPos[3] := aPos[1]+28
          
          //FDR - 26/06/12 - Criado oPanel para o rodapé
          oPanel:=	TPanel():New(aPos[1],aPos[2], "", oDlg,, .F., .F.,,, aPos[4], 40,,.T.)
          oPanel:Align:= CONTROL_ALIGN_ALLCLIENT
          
          AE100DetTela(.T.,aPos,VIS_DET,oPanel)
                                             
          // Puxar memo do work ...
          ///M->EE9_VM_DES := WorkIP->EE9_VM_DES
          /*
          AMS - 05/11/2003 às 13:00, Substituido a rotina abaixo, pq os campos do aMemoItens já 
                                     estão sendo carregados no aFieldVirtual e tendo o seu conteúdo 
                                     carregado pelo X3_RELACAO e gravado no WorkIP.
                                     Obs. Os campos de tipo "MEMO" devem ter o X3_RELACAO preenchido.

          FOR I := 1 TO LEN(aMEMOITEM)
              IF WORKIP->(FIELDPOS(aMEMOITEM[I,2])) > 0
                 M->&(aMEMOITEM[I,2]) := WORKIP->&(aMEMOITEM[I,2])
              ENDIF
          NEXT
          */

          oDlg:lMaximized := .T.

       ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,bOk,bCancel,,aItButtons)
       
    End Sequence

    // Porque a Enchoice muda a area corrente para o EE9, e o double-click
    // na tela anterior nao funcionava.
    Select(nSelect)
    
Return NIL
/*
    Funcao   : AE100VLPROC()
    Autor    : Heder M Oliveira    
    Data     : 23/02/00 14:50
    Revisao  : 23/02/00 14:50
    Uso      : Calcular Valor do Processo com todos os custos
    Recebe   :
    Retorna  : Valor do Processo

*/
FUNCTION AE100VLPROC()
LOCAL nRET:=0
nRET := M->EEC_TOTPED    
RETURN(nRET)
*--------------------------------------------------------------------
/*
Funcao      : AE100DelEEM(aNFApaga)
Parametros  : aNFApaga: Tabela com Nota e Serie para delecao
Retorno     : nenhum
Objetivos   : 
Autor       : Cristiano A. Ferreira
Data/Hora   : 07/06/2000 11:20
Revisao     : Alex Wallauer (AWR) - 30/09/2005
Obs.        :
*/
Static Function AE100DelEEM(aNFApaga)

/*
Local aOrd := SaveOrd("EEM"), cFilEES

Local bExec := {|| EEM->(RecLock("EEM",.F.)),;
                   EEM->(dbDelete()),;
                   EEM->(MsUnlock()) }

Local bFor  := {|| EEM->EEM_TIPONF==EEM_SD .AND. ASCAN(aNFApaga,EEM->EEM_NRNF+EEM->EEC_SERIE) # 0 }

Local bWhile:= {|| EEM->EEM_FILIAL==xFilial("EEM") .And.;
                   EEM->EEM_PREEMB==EEC->EEC_PREEMB .And.;
                   EEM->EEM_TIPOCA==EEM_NF }
*/

/*
AMS - 04/11/2005. Definida variavel lExistEES para tratar utilização da tabela EES quando existir.
*/
Local lExistEES := Select("EES") > 0
Local aOrd

If lExistEES
   aOrd := SaveOrd({"EEM","EES"})
   EEM->(dbSetOrder(1))
   EES->(dbSetOrder(1))
Else
   aOrd := SaveOrd("EEM")
   EEM->(dbSetOrder(1))
EndIf

IF LEN(aNFApaga) = 0 //AWR - 30/09/2005
   RETURN
ENDIF

/*
AMS - 04/11/2005. Correção da rotina de exclusão de NF.
                  Deve-se excluir os registros no EEM(capa) e depois EES(detalhes).
*/
If EEM->(dbSeek(xFilial()+EEC->EEC_PREEMB))

   While EEM->(!Eof() .and. EEM_FILIAL == xFilial() .and. EEM_PREEMB == EEC->EEC_PREEMB)

      If aScan(aNFApaga, EEM->(EEM_NRNF+EEM_SERIE+Ap101FilNf())) > 0 // JPM - Ap101FilNf() - 27/12/05 - Geração de Notas Fiscais em Várias Filiais.

         // ** AAF 09/01/08 - Estorna a Nota Fiscal no Contábil
         If lIntCont
            AE100EstCon("ESTORNA_NF")
         EndIf
         // **
         
         If lExistEES .and. EES->(dbSeek(xFilial()+EEM->EEM_PREEMB))

            While EES->(!Eof() .and. EES_FILIAL == xFilial() .and. EES_PREEMB == EEM->EEM_PREEMB)

               If aScan(aNFApaga, EES->(EES_NRNF+EES_SERIE+Ap101FilNf())) > 0  // JPM - Ap101FilNf() - 27/12/05 - Geração de Notas Fiscais em Várias Filiais.

                  EES->(RecLock("EES", .F.),;
                        dbDelete(),;
                        MsUnlock())

               EndIf

               EES->(dbSkip())

            End

         EndIf      

         EEM->(RecLock("EEM", .F.),;
               dbDelete(),;
               MsUnlock())      

      EndIf
      
      EEM->(dbSkip())

   End

EndIf

/*
EEM->(dbSetOrder(1)) // FILIAL+PREEMB+TIPOCA+NRNF+TIPONF
EEM->(dbSeek(xFilial()+EEC->EEC_PREEMB+EEM_NF))
EEM->(dbEval(bExec,bFor,bWhile))

If lExistEES   
   //AWR - 30/09/2005
   bExec := {|| EES->(RecLock("EES",.F.)),;
                EES->(dbDelete()),;
                EES->(MsUnlock()) }

   bFor  := {|| ASCAN(aNFApaga,EES->EES_NRNF+EES->EES_SERIE) # 0 }

   bWhile:= {|| EES->EES_FILIAL==cFilEES .And.;
                EES->EES_PREEMB==EES->EES_PREEMB }                

   cFilEES:=xFilial("EES")
   
   EES->(dbSetOrder(1))//EES_FILIAL+EES_PREEMB+EES_NRNF
   EES->(dbSeek(cFilEES+EEM->EEM_PREEMB))
   EES->(dbEval(bExec,bFor,bWhile))
   //AWR - 30/09/2005
EndIf
*/

RestOrd(aOrd)

Return NIL

/*
Funcao      : AE100GrvEEM(cPedido,cSequen,cNota,cSerie)
Parametros  : 
Retorno     : nenhum
Objetivos   : 
Autor       : Cristiano A. Ferreira
Data/Hora   : 07/06/2000 11:20
Revisao     : Alexsander Martins dos Santos
Data/Hora   : 21/02/2006 14:45
Obs.        :
*/
//Static Function AE100GrvEEM(cPedido,cSequen,cNota,cSerie,cFilNf)
Function AE100GrvEEM(cPedido,cSequen,cNota,cSerie,cFilNf, nSD1Quant, nSD1Total)

Local aOrd := SaveOrd({"SF2","SD2","EEM"})
Local lFound:=.f., nRecnoEEM:=1
Local cChaveFat := ""                //NCF - 07/12/2015
Local cPedFat, cItPedFat
Private  nTaxa := 0
Default cFilNf := xFilial("SD2")
Begin Sequence

   cNota := AvKey(cNota , "EEM_NRNF")
   cSerie:= AvKey(cSerie, "EEM_SERIE")
   cFilNf:= AvKey(cFilNf, "EEM_FILIAL")
   
   EEM->(dbSetOrder(1)) // FILIAL + PREEMB + TIPOCA + NRNF + TIPONF
   IF EEM->(dbSeek(xFilial()+EEC->EEC_PREEMB+EEM_NF+cNota+EEM_SD))
      DO While EEM->(!Eof() .And. EEM_FILIAL == xFilial("EEM")) .And.;
               EEM->EEM_PREEMB == EEC->EEC_PREEMB .And.;
               EEM->EEM_TIPOCA == EEM_NF .And.;
               EEM->EEM_NRNF   == cNota
   
         IF EEM->EEM_SERIE == cSerie .And. EEM->(Ap101FilNf()) == cFilNf
            lFound   := .T.
            nRecnoEEM:= EEM->(RECNO())
            Exit
         Endif
      
         EEM->(dbSkip())
      Enddo
   ENDIF
   
   //IF !lFound
      SF2->(dbSetOrder(1))
      SF2->(dbSeek(xFilial("SF2")+AvKey(cNota,"F2_DOC")+AvKey(cSerie,"F2_SERIE")))  // GFP - 14/11/2014
      
      If !lFound
         EEM->(RecLock("EEM",.T.))
      Else
         EEM->(RecLock("EEM",.F.))
      EndIf
      
      EEM->EEM_FILIAL:= xFilial("EEM")
      EEM->EEM_PREEMB:= EEC->EEC_PREEMB
      EEM->EEM_TIPOCA:= EEM_NF //Nota Fiscal
      EEM->EEM_NRNF  := cNota
      EEM->EEM_SERIE := cSerie
      
      //RMD - 24/02/15 - Projeto Chave NF
      SerieNfId("EEM",1,"EEM_SERIE",,,,EEM->EEM_SERIE)
      
      EEM->EEM_DTNF  := SF2->F2_EMISSAO
      EEM->EEM_TIPONF:= EEM_SD // Saida
      EEM->EEM_VLNF  := SF2->F2_VALBRUT
      EEM->EEM_VLMERC:= SF2->F2_VALMERC
      EEM->EEM_VLFRET:= SF2->F2_FRETE
      EEM->EEM_VLSEGU:= SF2->F2_SEGURO
      EEM->EEM_OUTROS:= SF2->F2_DESPESA
      EEM->EEM_MODNF := AModNot(SF2->F2_ESPECIE)
      IF EECFlags("FATFILIAL") // JPM - 26/12/05
         EEM->EEM_FIL_NF := cFilNf
      ENDIF
      If EEM->(FieldPos("EEM_CHVNFE")) > 0 //LGS-16/06/2015 - Campo para DE-WEB
         EEM->EEM_CHVNFE := SF2->F2_CHVNFE
      EndIf
      nRecnoEEM := EEM->(RECNO())
   //ENDIF

   If SX2->(dbSetOrder(1), dbSeek("EES")) .and. Select("EES") = 0
      dbSelectArea("EES")
   EndIf

   If Select("EES") = 0
      Break
   EndIf

   lFound := .F.

   //WFS 16/07/2009 ---
   //Tratamento para as notas fiscais de devolução quando usado o fluxo alternativo
   //de integração entre o SigaEEC e o SigaFat.
   //As tabelas EEC e EE9 são posicionadas no programa EECFAT3.
   If (EECFlags("INTEMB") .Or. (EEC->(FieldPos("EEC_PEDFAT")) > 0 .And. !Empty(EEC->EEC_PEDFAT))) .And. cModulo = "COM"
      cPedFat:= cPedido
      cItPedFat:= cSequen

      //A tabela EE9 é posicionada no programa EECFAT3.
      cPedido:= EE9->EE9_PEDIDO
      cSequen:= EE9->EE9_SEQUEN
   ElseIf (EECFlags("INTEMB") .Or. (EEC->(FieldPos("EEC_PEDFAT")) > 0 .And. !Empty(EEC->EEC_PEDFAT))) .and. (ChkFile("EXD") .and. Select("EXD") > 0) 

      //Verifica se a nota fiscal já foi devolvida alguma vez.
      //Neste caso, o número e o item do pedido de vendas será outro.
      EXD->(DBSetOrder(1)) //EXD_FILIAL + EXD_PREEMB + EXD_SEQEMB + EXD_ITEM + EXD_PEDFAT + EXD_ITEMPV
      If EXD->(AvSeekLast(xFilial() + AvKey(WorkIp->EE9_PREEMB, "EXD_PREEMB") + AvKey(WorkIp->EE9_SEQEMB, "EXD_SEQEMB")))
         cPedFat:= AvKey(EXD->EXD_PEDFAT, "D2_PEDIDO")
         cItPedFat:= AvKey(EXD->EXD_ITEMPV, "D2_ITEMPV")
      Else
         cPedFat:= Posicione("EEC", 1, EEC->(xFilial()) + WorkIp->EE9_PREEMB, "EEC_PEDFAT")
         cItPedFat:= Posicione("EE9", 1, EE9->(xFilial()) + cPedido + cSequen, "EE9_FATIT")      
      EndIf
   
   Else
      cPedFat   := Posicione("EE7", 1, xFilial("EE7")+cPedido, "EE7_PEDFAT")
      cItPedFat := Posicione("EE8", 1, xFilial("EE8")+cPedido+cSequen, "EE8_FATIT")
   EndIf
   // ---
      
   //If !lFound
      
      /* nopado por WFS em 16/07/2009
      cPedFat   := Posicione("EE7", 1, xFilial("EE7")+cPedido, "EE7_PEDFAT")
      cItPedFat := Posicione("EE8", 1, xFilial("EE8")+cPedido+cSequen, "EE8_FATIT") */

      cNota     := AvKey(cNota,  "D2_DOC")
      cSerie    := AvKey(cSerie, "D2_SERIE")

      SD2->(dbSetOrder(3),;
            dbSeek(cFilNf+cNota+cSerie))

      While SD2->(!Eof() .and. D2_FILIAL == cFilNf .and. D2_DOC == cNota .and. D2_SERIE == cSerie)
	     
		  EES->(dbSetOrder(1))//EES_FILIAL+EES_PREEMB+EES_NRNF
		  cFilEES:= xFilial("EES")		  
		  cChaveFat := cFilEES + EEM->EEM_PREEMB + EEM->EEM_NRNF + AvKey(cSerie, "EES_SERIE") + AvKey(cPedido,"EES_PEDIDO") + AvKey(cSequen,"EES_SEQUEN")
		  cChaveFat += If( "EES_FATSEQ" $ EES->(IndexKey()) , AvKey(SD2->D2_ITEM,"EES_FATSEQ") , "")
		  IF EES->(dbSeek(cChaveFat/*cFilEES+EEM->EEM_PREEMB+EEM->EEM_NRNF*/))
		      /*
		      Do While !EES->(Eof()) .And.; 
		                EES->EES_FILIAL == cFilEES         .And.;
		                EES->EES_PREEMB == EEM->EEM_PREEMB .And.;
		                EES->EES_NRNF   == EEM->EEM_NRNF
		          
		          IF EES->EES_SERIE  == AvKey(cSerie, "EES_SERIE")	.AND.;
		             EES->EES_PEDIDO == AvKey(cPedido,"EES_PEDIDO")	.AND.;
		             EES->EES_SEQUEN == AvKey(cSequen,"EES_SEQUEN")	.And.;
		             EES->(Ap101FilNf()) == cFilNf					.And.;
		             EES->EES_FATSEQ == AvKey(SD2->D2_ITEM,"EES_FATSEQ") // LGS - 12/08/15-Deve pesquisar se existe na EES se possui o registro no Loop da SD2. 
		             lFound := .t.
		             Exit
		          ENDIF*/
		      //NCF - 07/12/2015 - Melhoria na comparação para evitar perda de performance na função AvKey()
		      Do While EES->( !Eof() .And. Left(&(IndexKey()),Len(cChaveFat)) == cChaveFat ) 
		         If EES->(Ap101FilNf()) == cFilNf .And. If( "EES_FATSEQ" $ EES->(IndexKey()) , .T. , EES->EES_FATSEQ == AvKey(SD2->D2_ITEM,"EES_FATSEQ") )
		            lFound := .T.
		            Exit   
		         EndIf
		         EES->(dbSkip())
		      Enddo
		  EndIf
		  
         If SD2->(D2_PEDIDO == cPedFat .and.;
                  D2_ITEMPV == cItPedFat)
            
            If !lFound
               EES->(RecLock("EES", .T.))
            Else
               EES->(RecLock("EES", .F.))
            EndIF

            EES->EES_FILIAL := xFilial("EES")
            EES->EES_PREEMB := EEC->EEC_PREEMB
            EES->EES_NRNF   := cNota
            EES->EES_SERIE  := cSerie
            
            //RMD - 24/02/15 - Projeto Chave NF
            SerieNfId("EES",1,"EES_SERIE",,,,EES->EES_SERIE)
            
            EES->EES_DTNF   := SD2->D2_EMISSAO
            EES->EES_VLNF   := SD2->D2_VALBRUT
            EES->EES_VLMERC := SD2->D2_TOTAL
            EES->EES_VLFRET := SD2->D2_VALFRE
            EES->EES_VLSEGU := SD2->D2_SEGURO
            EES->EES_COD_I  := SD2->D2_COD
            EES->EES_PEDIDO := cPedido
            EES->EES_SEQUEN := cSequen
            EES->EES_QTDE   := SD2->D2_QUANT
            If EES->(FieldPos("EES_FATSEQ")) > 0   // By JPP - 27/06/2006 - Novo campo criado para correção no X2_UNICO, utilizado apenas na integração Microsiga.
               EES->EES_FATSEQ := SD2->D2_ITEM
            EndIf

            If EECFlags("FATFILIAL") //JPM - 26/12/05
               EES->EES_FIL_NF := cFilNf
            EndIf

            If EES->(FieldPos("EES_VLOUTR") > 0 .and. FieldPos("EES_VLNFM")  > 0 .and.;
                     FieldPos("EES_VLMERM") > 0 .and. FieldPos("EES_VLFREM") > 0 .and.;
                     FieldPos("EES_VLSEGM") > 0 .and. FieldPos("EES_VLOUTM") > 0)

               SYF->(dbSetOrder(1),;
                     dbSeek(xFilial()+EEC->EEC_MOEDA))

               If EECFLAGS("CAFE")
               
                  /////////////////////////////////////////////////////////////////////////////////////
                  //ER - 02/12/2008.                                                                 //
                  //A taxa de câmbio é digitada no final do dia, por isso quando as Notas Fiscais são//
                  //geradas, a taxa ainda não foi cadastrada e por isso elas são geradas com a taxa  //
                  //do dia anterior.                                                                 //
                  /////////////////////////////////////////////////////////////////////////////////////
                  nTaxa := RecMoeda(EEM->EEM_DTNF-1, SYF->YF_MOEFAT)
               Else
                  nTaxa := RecMoeda(EEM->EEM_DTNF, SYF->YF_MOEFAT)               
               EndIf
               
               If ExistBlock("EECAE100")
                  ExecBlock("EECAE100",.F.,.F.,{"ALT_TAXA"})
               Endif 

               EES->EES_VLOUTR := SD2->D2_DESPESA
               EES->EES_VLNFM  := Round((EES->EES_VLNF/nTaxa),   AvSX3("EES_VLNFM",  AV_DECIMAL))
               EES->EES_VLMERM := Round((EES->EES_VLMERC/nTaxa), AvSX3("EES_VLMERM", AV_DECIMAL))
               EES->EES_VLFREM := Round((EES->EES_VLFRET/nTaxa), AvSX3("EES_VLFREM", AV_DECIMAL))
               EES->EES_VLSEGM := Round((EES->EES_VLSEGU/nTaxa), AvSX3("EES_VLSEGM", AV_DECIMAL))
               EES->EES_VLOUTM := Round((EES->EES_VLOUTR/nTaxa), AvSX3("EES_VLOUTM", AV_DECIMAL))
               
               //ER - 28/02/2007 - Tratamento para Notas Fiscais de Devolução
               /* nopado por WFS em 17/07/2009
               If EES->(FieldPos("EES_QTDDEV")) > 0 .and. EES->(FieldPos("EES_VALDEV")) > 0
                  EES->EES_QTDDEV := SD2->D2_QTDEDEV
                  EES->EES_VALDEV := SD2->D2_VALDEV
               EndIf */
                       
               //WFS 17/07/2009 ---
               //Tratamento para as notas fiscais de devolução quando usado o fluxo alternativo
               //de integração entre o SigaEEC e o SigaFat.
               If EES->(FieldPos("EES_QTDDEV")) > 0 .and. EES->(FieldPos("EES_VALDEV")) > 0
                  If (EECFlags("INTEMB") .Or. (EEC->(FieldPos("EEC_PEDFAT")) > 0 .And. !Empty(EEC->EEC_PEDFAT))) .And. cModulo = "COM"
                     EES->EES_QTDDEV := nSD1Quant
                     EES->EES_VALDEV := nSD1Total
                  Else
                     //ER - 28/02/2007 - Tratamento para Notas Fiscais de Devolução
                     EES->EES_QTDDEV := SD2->D2_QTDEDEV
                     EES->EES_VALDEV := SD2->D2_VALDEV
                  EndIf
               EndIf
      
               If EEM->(FieldPos("EEM_TXTB")) > 0
                  EEM->(RecLock("EEM", .F.)) 
                  EEM->EEM_TXTB   := nTaxa
                  EEM->(MSUnlock())
               EndIF
               
               If EEM->(FieldPos("EEM_TXFRET")) > 0
                  EEM->(RecLock("EEM", .F.))
                  EEM->EEM_TXFRET := nTaxa
                  EEM->(MSUnlock())
               EndIF 
                        
               If EEM->(FieldPos("EEM_TXSEGU")) > 0
                  EEM->(RecLock("EEM", .F.))
                  EEM->EEM_TXSEGU := nTaxa
                  EEM->(MSUnlock())
               EndIF
               
               IF EEM->(FieldPos("EEM_TXOUDE")) > 0
                  EEM->(RecLock("EEM", .F.))
                  EEM->EEM_TXOUDE := nTaxa
                  EEM->(MSUnlock())
               EndIF
                     
               IF EEM->(FieldPos("EEM_VLNFM"))  > 0
                  EEM->(RecLock("EEM", .F.))
                  EEM->EEM_VLNFM  += EES->EES_VLNFM
                  EEM->(MSUnlock())
               EndIF
               
               IF EEM->(FieldPos("EEM_VLMERM")) > 0
                  EEM->(RecLock("EEM", .F.))
                  EEM->EEM_VLMERM += EES->EES_VLMERM
                  EEM->(MSUnlock())
               EndIF
               
               IF EEM->(FieldPos("EEM_VLFREM")) > 0
                  EEM->(RecLock("EEM", .F.))
                  EEM->EEM_VLFREM += EES->EES_VLFREM
                  EEM->(MSUnlock())
               EndIF 
               
               IF EEM->(FieldPos("EEM_VLSEGM")) > 0
                  EEM->(RecLock("EEM", .F.))
                  EEM->EEM_VLSEGM += EES->EES_VLSEGM
                  EEM->(MSUnlock())
               EndIF
               
               IF EEM->(FieldPos("EEM_OUTROM")) > 0
                  EEM->(RecLock("EEM", .F.))
                  EEM->EEM_OUTROM += EES->EES_VLOUTM
                  EEM->(MSUnlock())
               ENdIF

            EndIf

            EES->(MsUnLock())

            If EEM->(FieldPos("EEM_CF") > 0 .and. Empty(EEM_CF))
               EEM->(RecLock("EEM", .F.))
               EEM->EEM_CF := SD2->D2_CF
               EEM->(MSUnlock())
            EndIf

         EndIf

         SD2->(dbSkip())

      End

   //EndIf

End Sequence

RestOrd(aOrd)

Return NIL

/*
Funcao      : AE100MarkNF
Parametros  : lMarca
Retorno     : nenhum
Objetivos   : 
Autor       : Cristiano A. Ferreira
Data/Hora   : 16/06/2000 11:20
Revisao     :
Obs.        :
*/
Static Function AE100MarkNF(lMarca,bTiraMark)

Local nRecOld := WorkIP->(RecNo())
Local cNF     := WorkIP->EE9_NF
Local cSerie  := WorkIP->EE9_SERIE
Local cFilNf  := WorkIp->(Ap101FilNf()) // JPM - 26/12/05 - geração de notas fiscais em várias filiais.
                  
Local bForDet := {|| WorkIP->(EE9_NF+EE9_SERIE+Ap101FilNf()) == cNF+cSerie+cFilNf }
Local bMarca, bDesMarca
Local aDif, nDif, nPos
   
Begin Sequence
   
   WorkIp->(dbGoTop())

   If lConsolida
      aDif := {}
      While WorkIp->(!EoF())
         If Eval(bForDet) // se for a mesma NF
            nDif := 0
            If lMarca
               If !Empty(WorkIp->WP_FLAG) // armazena qtde utilizada anteriormente
                  nDif -= WorkIp->EE9_SLDINI
               EndIf
               WorkIp->(EE9_SLDINI += WP_SLDATU, WP_SLDATU := 0) // sempre marca total SVG ch. 076097
               //WorkIp->(EE9_SLDINI := WP_SLDATU, WP_SLDATU := 0) // sempre marca total SVG ch. 076097 substituido pelo acima             
               AE100DETIP(.T.) // marca
               If Empty(WorkIp->WP_FLAG) // se não pode marcar, volta a quantidade utilizada
                  WorkIp->(WP_SLDATU += EE9_SLDINI, EE9_SLDINI := 0)
               EndIf
               nDif += WorkIp->EE9_SLDINI // soma a quantidade que foi usada, para saber a diferença
            Else
               If !Empty(WorkIp->WP_FLAG)
                  nDif -= WorkIp->EE9_SLDINI // quando desmarca, a diferença é sempre negativa
                  Eval(bTiraMark)
               EndIf
            EndIf
            If nDif <> 0 // se houve diferença na quantidade, armazena em um array, para que possa ser replicado na work da filial oposta
               If (nPos := AScan(aDif,{|x| x[1] == WorkIp->(Ap104SeqIt()) })) = 0
                  AAdd(aDif,{WorkIp->(Ap104SeqIt()),0})
                  nPos := Len(aDif)
               EndIf
               aDif[nPos][2] += nDif
            EndIf
         EndIf
         WorkIp->(DbSkip())
      EndDo

      If lConsolOffShore .And. Len(aDif) > 0
         WorkOpos->(DbGoTop())
         While WorkOpos->(!EoF())
            If (nPos := AScan(aDif,{|x| x[1] == WorkOpos->(Ap104SeqIt()) })) > 0 // procura no array se há diferença para esta sequência de origem.
               If aDif[nPos][2] = 0 .Or.; // se não há diferença
                  (aDif[nPos][2] > 0 .And. WorkOpos->WP_SLDATU = 0) //ou não há saldo para acrescentar...
                  WorkOpos->(DbSkip()) // desconsidera
                  Loop
               EndIf
               If aDif[nPos][2] > 0 // se é para aumentar
                  If aDif[nPos][2] > WorkOpos->WP_SLDATU
                     WorkOpos->(EE9_SLDINI += WP_SLDATU)
                     aDif[nPos][2] -= WorkOpos->WP_SLDATU
                     WorkOpos->WP_SLDATU := 0
                  Else
                     WorkOpos->EE9_SLDINI += aDif[nPos][2]
                     WorkOpos->WP_SLDATU  -= aDif[nPos][2]
                     aDif[nPos][2] := 0
                  EndIf
               Else // diminuir
                  If -aDif[nPos][2] > WorkOpos->EE9_SLDINI
                     WorkOpos->(WP_SLDATU += EE9_SLDINI)
                     aDif[nPos][2] += WorkOpos->EE9_SLDINI
                     WorkOpos->EE9_SLDINI := 0
                  Else
                     WorkOpos->EE9_SLDINI += aDif[nPos][2]
                     WorkOpos->WP_SLDATU  -= aDif[nPos][2]
                     aDif[nPos][2] := 0
                  EndIf
               EndIf
               If WorkOpos->EE9_SLDINI = 0
                  WorkOpos->WP_FLAG := ""
               Else
                  WorkOpos->WP_FLAG := cMarca
               EndIf
               If !Empty(WorkOpos->WP_FLAG)
                  Ap101CalcPsBr(OC_EM,.T.,,.F.,"WorkOpos") // recalcula pesos liquido e bruto.
               EndIf
            EndIf
            WorkOpos->(DbSkip())
         EndDo
         
      EndIf
   Else
      bMarca    := {|| IF(Empty(WorkIP->WP_FLAG),AE100DETIP(.T.),) }
      bDesMarca := {|| IF(!Empty(WorkIP->WP_FLAG),Eval(bTiraMark),) }
      WorkIP->(dbEval(IF(lMarca,bMarca,bDesMarca),bForDet))
   EndIf

End Sequence

If lConsolida
   Ap104LoadGrp() //atualiza os agrupamentos de itens
EndIf

WorkIP->(dbGoTo(nRecOld))

Return NIL

/*
Funcao      : AE100MarkIt
Parametros  : lMarca
Retorno     : nenhum
Objetivos   : 
Autor       : Cristiane C. Figueiredo
Data/Hora   : 15/08/2000 10:00
Revisao     :
Obs.        :
*/
Static Function AE100MarkIt(bTiraMark)

Local nRecOld := WorkIP->(RecNo())
Local bMarca   := {|| AE100DETIP(.T.,.t.) }
Local bDesMarca:= {|| VldOpeAE100("DESMARC_IT") .And. Eval(bTiraMark) } 
Local cBackFilter
Local i, j, aAux, aOldFilter, cWork        

Private  bForMarca := {|| Empty(WorkIP->WP_FLAG) }  //igor chiba 02/02/2010 passado para private para alterar no ponto de entrada
Private  bForDesMarca := {|| ! Empty(WorkIP->WP_FLAG) }//igor chiba 02/02/2010 passado para private para alterar no ponto de entrada
Private  lMarkall := .t., lAutom := .t.
If lConsolOffShore
   Private aSelAtu := {}
   Private aSelOpos := {}
EndIf

Begin Sequence
   If lConsolida
      lMarca := (WorkGrp->WP_FLAG == "N ")
      bMarca    := {|| WorkIp->(EE9_SLDINI += WP_SLDATU, WP_SLDATU := 0),AE100DETIP(.T.),If(Empty(WorkIp->WP_FLAG),WorkIp->(WP_SLDATU += EE9_SLDINI , EE9_SLDINI := 0),) }
      //bForMarca := {|| If(Empty(WorkIP->WP_FLAG),bDesMarca,), .t. }
      bForMarca := {||.t.} //sempre marca total qdo marca todos.
   Else
      lMarca := Empty(WorkIP->WP_FLAG)
   EndIf
   
   //RMD - Como a rotina de consolidação altera várias vezes o filtro da Workit, algumas vezes o sistema travava ao dar DbGoTop na WorkIt
   //      por isso, o filtro é limpo e aplicado novamente
   
   If ExistBlock("EECAE100")   
      ExecBlock("EECAE100", .F., .F.,"ALTMARCA")  //igor chiba 02/02/2010 ponto de entrada para alterar bformarca e bfordesmarca
   EndIf
   
   cBackFilter := WorkIp->(DbFilter())
   WorkIp->(DbClearFilter())
   If !Empty(cBackFilter)                                               //NCF - 08/12/2015
      WorkIp->(DbSetFilter(&("{|| " + cBackFilter + " }"),cBackFilter))
   Endif
   WorkIP->(dbGoTop())
   cItens:=""
   IF lMarca //.and. AEAntMarca(1) NOPADO POR AOM - 04/07/2011 //GFC
      WorkIP->(dbEval(bMarca,bForMarca))
   ElseIf AEAntVal()              //GFC
      WorkIP->(dbEval(bDesMarca,bForDesMarca))
   Endif 

   If lConsolOffShore
      WorkOpos->(DbGoTop())
      While WorkOpos->(!EoF())
         If lMarca 
            If Ae100VldSel("WorkOpos")
               WorkOpos->(WP_FLAG := cMarca, EE9_SLDINI += WP_SLDATU, WP_SLDATU := 0)
            EndIf
         Else
            If !Empty(WorkOpos->WP_FLAG)
               WorkOpos->WP_FLAG   := "  "
               WorkOpos->(WP_SLDATU += EE9_SLDINI)
               WorkOpos->EE9_SLDINI := 0
            EndIf
         EndIf
         WorkOpos->(DbSkip())
      EndDo
      // trata as quantidades que não puderam ser selecionadas
      // cancela as quantidades de cada filial...
      j := Len(aSelOpos)
      For i := Len(aSelAtu) To 1 Step -1 //
         If j <= 0
            Exit
         EndIf
         If aSelAtu[i][2] > aSelOpos[j][2]
            aSelAtu[i][2] -= aSelOpos[j][2]
            aSelOpos[j][2] := 0
         ElseIf aSelAtu[i][2] < aSelOpos[j][2]
            aSelOpos[j][2] -= aSelAtu[i][2]
            aSelAtu[i][2] := 0
         Else
            aSelOpos[j][2] := 0
            aSelAtu[i][2] := 0
         EndIf
         If aSelOpos[j][2] == 0
            j--
         EndIf
         If aSelAtu[i][2] <> 0
            i++
         EndIf
      Next
      //tira as qtds zeradas
      i := 1
      While i <= Len(aSelAtu)
         If aSelAtu[i][2] = 0
            ADel(aSelAtu[i][2])
            ASize(aSelAtu,Len(aSelAtu)-1)
         Else
            i++
         EndIf
      EndDo
      i := 1
      While i <= Len(aSelOpos)
         If aSelOpos[i][2] = 0
            ADel(aSelOpos[i][2])
            ASize(aSelOpos,Len(aSelOpos)-1)
         Else
            i++  
         EndIf
      EndDo
      // balanceia as seleções..
      If Len(aSelAtu) > 0
         aAux := aSelAtu
         cWork := "WorkOpos"
      ElseIf Len(aSelOpos) > 0 
         aAux := aSelOpos
         cWork := "WorkIp"
      Else
         Break
      EndIf
      ASort(aAux,,, {|x, y| x[1] < y[1] })
      
      WorkGrp->(DbSeek(aAux[i][1]))
      aOld := Ae104GrpFilter(,cWork) //seta filtros
      
      For i := 1 To Len(aAux)
         If aAux[i][1] <> WorkGrp->(EE9_PEDIDO+EE9_ORIGEM)
            WorkGrp->(DbSeek(aAux[i][1]))
            Ae104GrpFilter(,cWork)
            (cWork)->(DbGoBottom())
         EndIf
         While (cWork)->(!BoF())
            If (cWork)->EE9_SLDINI > aAux[i][2]
               (cWork)->EE9_SLDINI -= aAux[i][2]
               (cWork)->WP_SLDATU += aAux[i][2]
               aAux[i][2] := 0
            ElseIf (cWork)->EE9_SLDINI < aAux[i][2]
               aAux[i][2] -= (cWork)->EE9_SLDINI
               (cWork)->WP_SLDATU := (cWork)->EE9_SLDINI
               (cWork)->EE9_SLDINI := 0
            Else
               aAux[i][2] := 0
               (cWork)->WP_SLDATU += (cWork)->EE9_SLDINI
               (cWork)->EE9_SLDINI := 0
            EndIf
            If (cWork)->EE9_SLDINI == 0
               (cWork)->WP_FLAG := "  "
               (cWork)->(DbSkip(-1))
            Else
               (cWork)->WP_FLAG := cMarca
            EndIf
            If !Empty((cWork)->WP_FLAG)
               Ap101CalcPsBr(OC_EM,.T.,,.F.,cWork) // recalcula pesos liquido e bruto.
            EndIf
            If aAux[i][2] == 0
               Exit
            EndIf
         EndDo
      Next
   EndIf

End Sequence

/*
AMS - 09/11/2005. Imposta a chamada das funções AE100PrecoI, EECTotCom e AE100TTela, para que o valores sejam atualizados uma unica vez
                  no final da marcação/desmarcação.
*/
AE100PrecoI(.T.)

If EECFlags("COMISSAO")
   EECTotCom(OC_EM,, .T.)
EndIf

lMarkall := .F.
AE100TTela(.F.)
If Type("aOld") = "A"
   EECRestFilter(aOld[1])
EndIf

If lConsolida
   Ap104LoadGrp() // atualiza os agrupamentos de itens
EndIf

Workip->(dbgoto(nRecOld))

Return NIL

/*
Funcao      : AE100STATUS
Parametros  : cProcesso = Nro. Processo
              cPedFat = Número do Pedido do Faturamento
Retorno     : .F.
Objetivos   : Atualizar Status do Processo (EE7->EE7_STATUS)
Autor       : Jeferson Barros Jr.
Data/Hora   : 17/09/2000 15:22
Revisao     :
Obs.        :
*/
*-------------------------------------*
Function AE100Status(cProcesso,cPedFat)
*-------------------------------------*
Local lRet := .F., aOrd := SaveOrd({"EE7","EE8","EE9","SD2"}),nSaldo:=0,lTEMSALDO,;
      lEECFAT := IsIntFat() // ** By JBJ 29/05/02
      //lEECFAT  := GetMV("MV_EECFAT")
Local i
Local lTemSaldoAF:= .F. // ** Tem saldo aguardando faturamento ...
Local lTemNFAE   := .F. // ** Tem nota fiscal aguardando embarque ...
Local lTemNf     := .T.

Local cFase    := OC_PE

Local aFiliais := {} // JPM - 27/12/05 - Geração de notas fiscais em várias filiais.
Local lFilNf   := EECFlags("FATFILIAL")

Private lIntEmb  := EECFlags("INTEMB")
Private cStatus
// ** JPM - 26/07/06
If Type("lLibCredAuto") <> "L"
   Private lLibCredAuto := AvFlags("LIBERACAO_CREDITO_AUTO") //GetMV("MV_AVG0057",,.F.)
EndIf

Default cPedFat := ""

cStatus := ST_PE  // ** Lançado na fase de embarque

EE7->(DbSetOrder(1))
EE8->(DbSetOrder(1))
EE9->(DbSetOrder(1))
SD2->(DbSetOrder(8))
EEC->(DbSetOrder(1))

Begin Sequence
   
   /////////////////////////////////////////////////////////////////////////////////////////////////
   //Se a nova rotina de integração entre SigaEEC e SigaFAT estiver habilitada e o Pedido de Venda//
   //estiver relacionado ao Embarque, a função não será executada.                                //
   /////////////////////////////////////////////////////////////////////////////////////////////////
   If lIntEmb  .Or. (EEC->(FieldPos("EEC_PEDFAT")) > 0 .And. !Empty(EEC->EEC_PEDFAT))
      If !Empty(cPedFat)
         cFase := FatFasePV(cPedFat)
         
         If cFase == OC_EM
            lRet := .T.
            Break
         EndIf
         
      EndIf
   EndIf
   
   If !EE7->(dbSeek(xFilial("EE7")+cProcesso ))
      Break
   Endif           

   If lEECFAT .And. (Type("cTipoProc") <> "C" .Or. !(cTipoProc $ PC_BN+PC_BC+PC_RC))// Integrado  ...               

      aFiliais := Ap101RetFil() // JPM - 27/12/05 - Filiais em que se deve buscar a nota.
      
      If !lFilNf
         lTemNf := !Empty(EE7->EE7_PEDFAT) .And. (SD2->(DbSeek(xFilial("SD2")+EE7->EE7_PEDFAT))) // ** Se existir Nota Fiscal ...  // RMD - 01/09/2014
      EndIf

      If lTemNf

         lTemNf := .f.
         nSaldo := 0  // LCS - 23/11/2001

         EE8->(DbSeek(xFilial("EE8")+cProcesso)) // ** Verifica os itens ...                 
                                 
         Do While EE8->(!EOF()) .And. (xFilial("EE8")+cProcesso == EE8->EE8_FILIAL+EE8->EE8_PEDIDO) .And. ! (lTemSaldoAF .And. lTemNFAE)
            
            nSaldo := nSaldo + EE8->EE8_SLDATU  // ** Busca o Saldo ... LCS - 23/11/2001
            
            For i := 1 To Len(aFiliais) // JPM - 27/12/05 - Geração de Notas Fiscais em Várias Filiais.
            
               SD2->(DbSeek(aFiliais[i]+EE7->EE7_PEDFAT+EE8->EE8_FATIT))
            
               Do While SD2->(!Eof()) .And. SD2->D2_FILIAL == aFiliais[i] .And. EE7->EE7_PEDFAT == SD2->D2_PEDIDO;
                       .And. SD2->D2_ITEMPV == EE8->EE8_FATIT .And. ! (lTemSaldoAF .And. lTemNFAE)

                  If !lTemNf
                     lTemNf := .t.
                  EndIf

                  // *** by CAF 04/10/2001 IF ! lTemSaldoAF // Não tem saldo Aguardando Faturamento
                  IF Empty(SD2->D2_PREEMB) .Or. !Empty(Posicione("EE9", 3, xFilial("EE9")+SD2->D2_PREEMB, "EE9_NF"))// Tem NF sem processo vinculado (NF Aguardando Emb.)  // GFP - 24/10/2014
                     lTemNFAE    := .t.
                     lTemSaldoAF := .f.
                     
                     If nSaldo <> 0 //DFS - 12/06/12 - Inclusão de tratamento para que o saldo não fique negativo e o status do pedido não fique como "Faturado Parcialmente"
                        nSaldo -= SD2->D2_QUANT
                     EndIf
                  Endif
                  // *** by CAF 04/10/2001 Endif

                  SD2->(DbSkip())
               EndDo
            
            Next
            
            IF ! lTemSaldoAF // Não tem saldo Aguardando Faturamento
               IF nSaldo <> 0
                  lTemSaldoAF := .t.
               Endif
            Endif
            
            EE8->(DbSkip())
         EndDo
         
      EndIf

      If lTemNf
         IF lTemSaldoAF
            IF lTemNFAE
               cStatus := ST_FP // Faturado Parcialmente
            Else
               cStatus := ST_LP // Lanc.Parcialmente na fase de embarque
            Endif
         ElseIF lTemNFAE
            cStatus := ST_FA // Faturado
         Endif
         
      Else // ** Se nao existir Nota Fiscal ...                                             
         cStatus := ST_AF // ** Aguardando Faturamento ...                                             
      EndIf 
   
   Else // Nao Integrado ...
           
      If (EE9->(DbSeek(xFilial("EE9")+cProcesso ))) // ** Se existir embarque ...                   
         lTEMSALDO := .F.
         If (EE8->(DbSeek(xFilial("EE8")+cProcesso )))
            While  EE8->(!Eof()) .And. (xFilial("EE8")+cProcesso == EE8->EE8_FILIAL+EE8->EE8_PEDIDO)
               If (EE8->EE8_SLDATU#0)
                  lTemSaldo:=.T.
                  Exit
               EndIf       
               EE8->(DbSkip())
            EndDo
         EndIf

         If (lTemSaldo,cStatus := ST_LP,"")  // ** Lanc. Parcial na fase de embarque ..
          
      Else // ** Se nao existir embarque ...
      
         If Empty(EE7->EE7_DTAPCR);
            .And. !lLibCredAuto // JPM - 26/07/06 - qdo libera crédito automático, não pode voltar para "aguardando solicitação" ou "liberação"
            If Empty(EE7->EE7_DTSLCR)                        
               cStatus:= ST_SC  // ** Aguardando Solicitação de Crétido ...     
            Else
               cStatus:= ST_LC  // ** Aguardando Liberação de Credito ...
            EndIf         
         Else
             cStatus:= ST_CL     // ** Credito Liberado ...   
         EndIf
      EndIf
   EndIf
      
   If ExistBlock("EECAE100")   
      ExecBlock("EECAE100", .F., .F.,{"STATUS"})
   EndIf
   If EE7->EE7_STATUS <> cStatus           
      EE7->(RecLock("EE7",.F.))

      //Gravação da data do termino, quando não existir saldo no pedido.
      If lEECFAT
         If !lTemSaldoAF
            EE7->EE7_FIM_PE := dDataBase
         EndIf
      Else
         If !lTemSaldo 
            EE7->EE7_FIM_PE := dDataBase
         EndIf
      EndIf

      EE7->EE7_STATUS := cStatus
      DSCSITEE7(.T.,OC_PE)    // ** Grava descricao do status
      EE7->(MSUnlock())
   EndIf
   
End Sequence
RestOrd(aOrd,.T.)
Return lRet

*------------------------------------------*
Function BuscaCGCFor(cCodFor,cLoja,lInteiro)
*------------------------------------------*
Local cCNPJ, nOldSA2Ord:=SA2->(IndexOrd())
Local cOldArea:=Select()
lInteiro:=If(lInteiro<>NIL,lInteiro,.F.)

SA2->(dbSetOrder(1))
SA2->(dbSeek(xFilial("SA2")+cCodFor+cLoja))
If lInteiro
   cCNPJ := SA2->A2_CGC
Else
   cCNPJ := Left(SA2->A2_CGC,8)
EndIf
SA2->(dbSetOrder(nOldSA2Ord))

dbSelectArea(cOldArea)

Return cCNPJ

/*
Função          : Conjunto de funções para Drawback
Objetivo        : Apropriação de Ato Concessório
Data/Hora       : 
Obs.            : 
*/

*----------------------------------------*
Static Function MontaProd(nOldRec,cSequen)
*----------------------------------------*
Local nSldIni:=0

Do While !WorkIP->(EOF()) .and. cSequen == WorkIP->EE9_SEQUEN
   nSldIni += WorkIP->EE9_SLDINI + WorkIP->WP_SLDATU
   WorkIP->(RecLock("WorkIP",.F.,.T.))
   WorkIP->(dbDelete())
   WorkIP->(msUnlock())
   WorkIP->(dbSkip())
EndDo

WorkIP->(dbGoTo(nOldRec))
WorkIP->(RecLock("WorkIP",.F.))
WorkIP->EE9_SLDINI += nSldIni
WorkIP->EE9_PRCTOT := WorkIP->EE9_PRECO*WorkIP->EE9_SLDINI
WorkIP->EE9_PRCINC := WorkIP->EE9_PRCTOT
WorkIP->EE9_PSLQTO := WorkIP->EE9_PSLQUN*WorkIP->EE9_SLDINI
WorkIP->EE9_PSBRTO := WorkIP->EE9_SLDINI*WorkIP->EE9_PSBRUN
IF !EMPTY(WorkIP->EE9_QE)
   IF (M->EE9_SLDINI%M->EE9_QE)==0
      WorkIP->EE9_QTDEM1:=Int(WorkIP->EE9_SLDINI/WorkIP->EE9_QE) //QUANT.DE EMBAL.
   Else
      WorkIP->EE9_QTDEM1:=Int(WorkIP->EE9_SLDINI/WorkIP->EE9_QE)+1 //QUANT.DE EMBAL.
   EndIf
EndIf
WorkIP->(msUnlock())
AE100PrecoI()

Return .T.

*----------------------------*
Static Function VerACParcial()
*----------------------------*
Local lYes := .F., nRecAtu, nSomaSld:=0
Local lMatriz:=.F., cSequen:="", lDif, nOldIPRec

If M->WP_SLDATU > 0

   If AvFlags("GRADE")
      If !Empty(WorkIp->Wk_ITEMGR)
         Return lYes
      EndIf
   EndIf

   nOldIPRec := WorkIP->(RecNo())
   cSequen   := WorkIP->EE9_SEQUEN
   lDif      := WorkIP->EE9_ATOCON <> M->EE9_ATOCON
   WorkIP->(dbSkip())
   If(cSequen==WorkIP->EE9_SEQUEN , lMatriz:=.T. ,)
   If lMatriz .and. lDif
      MontaProd(nOldIPRec,cSequen)
   Else
      WorkIP->(dbSeek(M->EE9_PEDIDO+M->EE9_SEQUEN))
      Do While !WorkIP->(EOF()) .and. WorkIP->EE9_SEQUEN == cSequen
         nRecAtu := WorkIP->(RecNo())
         If nOldIPRec <> nRecAtu
            nSomaSld += WorkIP->EE9_SLDINI + WorkIP->WP_SLDATU
         ElseIf Empty(WorkIP->WP_FLAG)
            nSomaSld += M->EE9_SLDINI
         EndIf
         WorkIP->(dbSkip())
      EndDo
      WorkIP->(dbGoTo(nOldIPRec))
      If nSomaSld > M->EE9_SLDINI
         IF Empty(WorkIP->WP_FLAG) // Esta marcando ...
            M->WP_SLDATU := WorkIP->WP_SLDATU - M->EE9_SLDINI
            If lMatriz .and. M->WP_SLDATU > 0
               WorkIP->(dbGoTo(nRecAtu))
               WorkIP->(RecLock("WorkIP",.F.))
               WorkIP->WP_SLDATU += M->WP_SLDATU
               WorkIP->(msUnlock())
               WorkIP->(dbGoTo(nOldIPRec))
               M->WP_SLDATU := 0
            EndIf
            If(M->WP_SLDATU = 0 , lYes:=.T. ,)
         Else
            M->WP_SLDATU := (EE8->EE8_SLDATU+nEmbarcado) - nSomaSld
         Endif
      EndIf
   EndIf 
EndIf
   
Return lYes

/*
Funcao      : AE100GerEmb()
Parametros  : lNewPed  => .t. Inclusao (Default).
                          .f. Alteracao.
Retorno     : .T.
Objetivos   : Gerar novo embarque para filial exterior.
Autor       : Jeferson Barros Jr.
Data/Hora   : 27/05/2002 16:58.
Revisao     :
Obs.        :
*/
*----------------------------------*
Static Function AE100GerEmb(lNewPed)
*----------------------------------*
Local lRet:=.t.,aOrd:=SaveOrd({"EEC","EE9","EE8","EE7"}),nX:=0,nRec:=0,cAlias:="",nRecEEC:=0
Local aPedidos:={},cPedido:="",nPos:=0,nSldItem:=0,nSld:=0
Local cField, bGetSetEE8, cFieldEE9, bGetSetEE9,cPedRef,cEmb,i
Local nSeqEmb := 1, lErro := .t., lIsOffShore := .f., z:=0, j:=0
Local cFilOd, cProc, cOldProc, x, cAux
Local aDespesasInt:={}, aNotCopy := {}, cId, aCapaNotCopy:={}
Local lConsolida := EECFlags("INTERMED")  // EECFlags("CONTROL_QTD")  // By JPP - 21/09/2006 - 09:00 - A rotina controle de quantidade passou a ser padrão para Off-Shore
Local lConsolOffShore := ((EEC->EEC_INTERM $ cSim) .And. lConsolida)
Default lNewPed:=.t. // Inclusao

If Type("lConsolida") <> "L"
   lConsolida := .f.
EndIf

Begin Sequence

   cPedRef := EEC->EEC_PEDREF
   nRecEEC := EEC->(Recno())
   cEmb    := EEC->EEC_PREEMB

   If Empty(cFilBr) .Or. Empty(cFilEx)
      Break
   EndIf

   /* Caso a filial ativa for a filial de off-shore, não gera o pedido na filial do brasil. */
   If SM0->M0_CODFIL  == cFilEx
      // ** JPM - 01/11/05
      If lConsolOffShore
         Ae104AtuFil(cFilBr) //Atualiza filial oposta com os registros da WorkOpos
      EndIf
      // **
      Break
   EndIf

   // ** Verifica a flag de OffShore do processo na filial Brasil.
   lIsOffShore := (EEC->EEC_INTERM $ cSim)

   EEC->(dBSetOrder(1))
   If EEC->(DbSeek(cFilEx+EEC->EEC_PREEMB))
      // ** Caso o processo já esteja embarcado, nenhuma alteração é realizada.
      If !Empty(EEC->EEC_DTEMBA)
         EEC->(dbGoTo(nRecEEC))
         lErro := .f. 
         Break
      Else
         If lIsOffShore .And. !lRecriaPed
            EEC->(dbGoTo(nRecEEC)) //WFS 15/01/2009
            // ** JPM - 01/11/05
            If lConsolOffShore
               Ae104AtuFil(cFilEx) //Atualiza filial oposta com os registros da WorkOpos
            EndIf
            // **/
            lErro := .f. 
            //Break
         Else
            If !lIsOffShore
               // Para alteração passando de offshore para processo normal na filial brasil.
               EEC->(DbGoTo(nRecEEC))
               Ae100DelEmb(.f.,.f.)
               lErro := .f. 
               Break
            EndIf
         EndIf
      EndIf
   Else
      If lIsOffShore
         lNewPed := .t. // Set da flag p/ processamento de inclusão.
      EndIf
   Endif
  
   EEC->(dbGoTo(nRecEEC))
   If !lIsOffShore
      Break
   EndIf

   // ** Verificacao da conformidade dos pedidos da filial Brasil com os da filial do exterior...
   EE9->(dbSetorder(2))
   If EE9->(DbSeek(xFilial("EE9")+EEC->EEC_PREEMB))
      While !EE9->(EOF()) .AND. xFilial("EE9")+EEC->EEC_PREEMB==EE9->EE9_FILIAL+EE9->EE9_PREEMB
         nPos := aScan(aPedidos,{|x| x[1]==EE9->EE9_PEDIDO .and. x[2]== EE9->EE9_SEQUEN } )

         If nPos > 0
            aPedidos[nPos][3] += EE9->EE9_SLDINI
         Else
            aAdd(aPedidos,{EE9->EE9_PEDIDO,EE9->EE9_SEQUEN,EE9->EE9_SLDINI})
         EndIf
     
         EE9->(DbSkip())
      EndDo
   EndIf
   EE9->(dbSeek(cFilBr+AvKey(M->EEC_PREEMB,"EE9_PREEMB")))

   If lNewPed .And. !lConsolida// Novo embarque na filial do exterior ...
      EE8->(DbSetOrder(1))
      For i:=1 To Len(aPedidos)
         nSld:=aPedidos[i][3]

         If EE8->(DbSeek(cFilEx+aPedidos[i][1]+aPedidos[i][2]))
            // Faz a verificacao do saldo ...
            nSld-=EE8->EE8_SLDATU

            // ** Para processos com commodity verifica se o preço foi fixado.
            If lCommodity .And. EE8->EE8_PRECO == 0 .And. !lConsolida
               EECMsg(STR0098+AllTrim(Transf(aPedidos[i][1],AvSx3("EE7_PEDIDO",AV_PICTURE)))+STR0123,STR0063) //"Problema: Este embarque não podera ser gerado na filial do exterior, o pedido "###       //" não tem preço definido"
               
               // ** Grava na filial brasil a flag de intermediação = não.
               EEC->(DbGoTo(nRecEEC))
               If EEC->(RecLock("EEC",.f.))
                  EEC->EEC_INTERM := "2"
                  EEC->(MsUnLock())
               EndIf
               Break                          
            Endif

         Else // ** Pedido nao encontrado na filial exterior ...
            EECMsg(STR0098+AllTrim(Transf(aPedidos[i][1],AvSx3("EE7_PEDIDO",AV_PICTURE)))+STR0102,STR0063) //"o pedido "###" não exite."###"Aviso"

            // ** Grava na filial brasil a flag de intermediação = não.
            EEC->(DbGoTo(nRecEEC))
            If EEC->(RecLock("EEC",.f.))
               EEC->EEC_INTERM := "2"
               EEC->(MsUnLock())
            EndIf
            Break
         EndIf

         // ** Quantidade à ser embarcada maior que a qtde disponível para embarque ...
         If nSld > 0
            EECMsg(STR0098+AllTrim(Transf(aPedidos[i][1],AvSx3("EE7_PEDIDO",AV_PICTURE)))+;
                    STR0117,STR0063) //"o pedido "###" "###"Aviso" //" não possue disponível a quantidade à ser embarcada."

            // ** Grava na filial brasil a flag de intermediação = não.
            EEC->(DbGoTo(nRecEEC))
            If EEC->(RecLock("EEC",.f.))
               EEC->EEC_INTERM := "2"
               EEC->(MsUnLock())
            EndIf
            Break
         EndIf
      Next

   ElseIf lNewPed .And. lConsolida
      For i := 1 To Len(aPedidos)
         If !EE8->(DbSeek(cFilEx+aPedidos[i][1]))
            EECMsg(STR0098+AllTrim(Transf(aPedidos[i][1],AvSx3("EE7_PEDIDO",AV_PICTURE)))+STR0102,STR0063) //"o pedido "###" não exite."###"Aviso"
            Break
         EndIf
      Next
      
   Else // Alteracao ...

      EEC->(dBSetOrder(1))

      If EEC->(DbSeek(cFilEx+EEC->EEC_PREEMB))
         EE7->(DbSetOrder(1))
         For nX:=1 To Len(aPedidos)
            If EE7->(DbSeek(cFilEx+aPedidos[nX][1]))
               If EE7->EE7_STATUS == ST_PC
                  EECMsg(STR0098+AllTrim(Transf(aPedidos[nX][1],AvSx3("EE7_PEDIDO",AV_PICTURE)))+STR0101,STR0063) //"o pedido "###" está cancelado."###"Aviso"
                  Break
               EndIf
            Else
               EECMsg(STR0098+AllTrim(Transf(aPedidos[nX][1],AvSx3("EE7_PEDIDO",AV_PICTURE)))+STR0102,STR0063) //"o pedido "###" não exite."###"Aviso"
               Break
            EndIf
         Next
      Else
         Break
      EndIf

      // ** By JBJ - 27/08/03 - 15:26 ...
      EEC->(DbGoTo(nRecEEC))
      If !(lRet := Ae100DelEmb(.f.,.f.))
         Break
      EndIf
   EndIf

   // ** Flag para indicar se o processo foi gerado/alterado na filial de OffShore.
   lErro := .f.

   EEC->(DbGoTo(nRecEEC))
   For nX := 1 TO EEC->(FCount())
       M->&(EEC->(FIELDNAME(nX))):=EEC->(FieldGet(nX))
   Next
   
   If lNewPed
      M->EEC_LC_NUM := Space(Avsx3("EEC_LC_NUM",AV_TAMANHO))//"" // Número de LC não é gerado na filial de off-shore.
   Else
      // ** Mantém o valor que já existe na filial de off-shore.
      If EEC->(DbSeek(cFilEx+EEC->EEC_PREEMB))
         M->EEC_LC_NUM := EEC->EEC_LC_NUM
      EndIf
      EEC->(DbGoTo(nRecEEC))
   EndIf

   /* by jbj - 07/03/05. 15:25.
      Para os ambientes em que a tabela de complemento de  dados do embarque esteja habilitada, o 
      sistema deverá replicar na filial de off-shore os dados do EXL. 
      Obs: a) Os dados das despesas internacionais, não  serão  replicadas na filial de off-shore;
           b) Os dados dos tratamentos de pré-cálculo não serão replicados na filial de off-shore. */

   If EECFlags("COMPLE_EMB")

      // Array de controle dos campos do EXL, que não serão copiados para a filial de Off-shore.
      aNotCopy := {}

      If EECFlags("FRESEGCOM")

         /* Realiza o levantamento dos campos utilizados nos tratamentos de despesas internacionais.
            Obs: O sistema irá considerar também as despesas customizadas de acordo com as regras de
                 criação de 'pacotes' de campos para cada despesa. (Moeda, Cond.Pagto, etc.). */

         aDespesasInt := X3DIReturn()
         For j:=1 To Len(aDespesasInt)
            cId := aDespesasInt[j][1]

            aAdd(aNotCopy,"EXL_MD" +cId)  // Moeda.
            aAdd(aNotCopy,"EXL_VD" +cId)  // Valor na moeda da despesa.
            aAdd(aNotCopy,aDespesasInt[j][2]) // Valor da Despesa na moeda do processo.
            aAdd(aNotCopy,"EXL_PA" +cId)  // Paridade.
            aAdd(aNotCopy,"EXL_EM" +cId)  // Empresa.
            aAdd(aNotCopy,"EXL_DE" +cId)  // Nome da Empresa.
            aAdd(aNotCopy,"EXL_FO" +cId)  // Fornecedor.
            aAdd(aNotCopy,"EXL_LF" +cId)  // Loja do Fornecedor.
            aAdd(aNotCopy,"EXL_CP" +cId)  // Condição de Pagamento.
            aAdd(aNotCopy,"EXL_DP" +cId)  // Dias de Pagamento.
            aAdd(aNotCopy,"EXL_DC" +cId)  // Descrição da Condição de Pagamento.
            aAdd(aNotCopy,"EXL_DT" +cId)  // Data Base.
         Next
      EndIf

      If EECFlags("HIST_PRECALC")
         aAdd(aNotCopy,"EXL_TABPRE")
      EndIf

      EXL->(DbSetOrder(1))
      If EXL->(DbSeek(xFilial("EXL")+EEC->EEC_PREEMB))

        For j := 1 TO EXL->(FCount())
           cAux := AllTrim(EXL->(FieldName(j)))
           M->&(cAux) := If(aScan(aNotCopy,cAux) = 0,;
                                  EXL->(FieldGet(j)),;
                                  CriaVar(EXL->(FieldName(j))))
        Next

        M->EXL_FILIAL := cFilEx
        M->EXL_PREEMB := EEC->EEC_PREEMB
      EndIf
   EndIf

   M->EEC_FILIAL := cFilEx
   M->EEC_OBS    := EEC->(MSMM(EEC_CODMEM,TAMSX3("EEC_OBS")[1]   ,,,LERMEMO))
   M->EEC_MARCAC := EEC->(MSMM(EEC_CODMAR,TAMSX3("EEC_MARCAC")[1],,,LERMEMO))
   M->EEC_OBSPED := EEC->(MSMM(EEC_CODOBP,TAMSX3("EEC_OBSPED")[1],,,LERMEMO))
   M->EEC_GENERI := EEC->(MSMM(EEC_DSCGEN,TAMSX3("EEC_GENERI")[1],,,LERMEMO))
   If EEC->(FieldPos("EEC_INFGER")) # 0  // GFP - 28/05/2014   
      M->EEC_VMINGE := EEC->(MSMM(EEC_INFGER,TAMSX3("EEC_VMINGE")[1],,,LERMEMO))
   EndIf
   If EEC->(FieldPos("EEC_INFCOF")) # 0 //LGS-30/10/2015
      M->EEC_VMDCOF := EEC->(MSMM(EEC_INFCOF,TAMSX3("EEC_VMDCOF")[1],,,LERMEMO))
   EndIf
   
   /* Grava as informações da pasta intermediação a partir do embarque da filial Brasil.
      Tratamentos para os campos específicos para intermediação. */

   M->EEC_IMPORT := M->EEC_CLIENT
   M->EEC_IMLOJA := M->EEC_CLLOJA
   M->EEC_IMPODE := Posicione("SA1",1,xFilial("SA1")+M->EEC_CLIENT,"A1_NOME")
   M->EEC_ENDIMP := EECMEND("SA1",1,M->EEC_IMPORT+M->EEC_IMLOJA,.T.,,1)
   M->EEC_END2IM := EECMEND("SA1",1,M->EEC_IMPORT+M->EEC_IMLOJA,.T.,,2)
   M->EEC_FORN   := If(!Empty(M->EEC_EXPORT),M->EEC_EXPORT,M->EEC_FORN)
   M->EEC_FOLOJA := If(!Empty(M->EEC_EXLOJA),M->EEC_EXLOJA,M->EEC_FOLOJA)
   M->EEC_CONDPA := EEC->EEC_CONDPA
   M->EEC_DIASPA := EEC->EEC_DIASPA
   M->EEC_INCOTE := EEC->EEC_INCOTE
   M->EEC_INTERM := "2"

// If !Empty(M->EEC_COND2) .And. !Empty(M->EEC_DIAS2) - AMS - 03/11/2005.
   If !Empty(M->EEC_COND2)

      /* by jbj - Neste ponto, caso a condição de pagamento da filial do exterior seja diferente
                  da filial brasil, o sistem irá carregar os dados da modalidade de pagamento de
                  acordo com o código da condição de pagamento. */

      SY6->(DBSETORDER(1))
      SY6->(DBSEEK(XFILIAL("SY6")+M->EEC_COND2+STR(M->EEC_DIAS2,3,0)))
      M->EEC_CONDPA := M->EEC_COND2
      M->EEC_DIASPA := M->EEC_DIAS2
      M->EEC_MPGEXP := SY6->Y6_MDPGEXP
      M->EEC_COND2  := ""
      M->EEC_DIAS2  := 0
   EndIf

   If !Empty(M->EEC_INCO2)
      M->EEC_INCOTE := M->EEC_INCO2
      M->EEC_INCO2  := ""
   EndIf

   M->EEC_PERC := 0

   If ExistBlock("EECAE100")
      ExecBlock("EECAE100",.F.,.F.,{"PE_OFFSHORE_GERA_CAPA"})
   Endif 

   /* by jbj - Após o carregamento das informações a partir do embarque da filial brasil, o  sistema irá  efetuar
               tratamento específico para os campos que devem  ser  carregados a  partir do  pedido da  filial de
               off-shore, além de  tratamentos para  os campos que deverão  ser carregados a partir dos campos de
               intermediação do embarque na filial brasil. */

   aCapaNotCopy:={"EEC_IMPORT","EEC_IMLOJA","EEC_IMPODE","EEC_ENDIMP","EEC_END2IM",;
                  "EEC_FORN"  ,"EEC_FOLOJA","EEC_CONDPA","EEC_DIASPA","EEC_INCOTE",;
                  "EEC_INTERM","EEC_MPGEXP","EEC_COND2" ,"EEC_DIAS2" ,"EEC_INCOTE",;
                  "EEC_PERC"  ,"EEC_STATUS"}

   // Carrega os campos a partir do pedido da filial exterior. (EEC/EXL).
   EE7->(DbSetOrder(1))
   If EE7->(DbSeek(cFilEx+M->EEC_PEDREF))
      For i:=1 To EE7->(FCount())
          cField := EE7->(FieldName(i))
          cVar := SubStr(AllTrim(cField),4)

          nPos:= aScan(aCapaNotCopy,"EEC"+cVar)
          If nPos = 0
             Do Case
                Case EEC->(FieldPos("EEC"+cVar)) > 0
                     cVar := "EEC"+cVar
                Case Select("EXL") > 0 .and. EXL->(FieldPos("EXL"+cVar)) > 0
                     cVar := "EXL"+cVar
                Otherwise
                     Loop
             End Case

             bVar := MemVarBlock(cVar)
             If Type(cVar) = "U"
                Loop
             Endif
             Eval(bVar, EE7->(FieldGet(i)))
          EndIf
      Next
   EndIf
   If ExistBlock("EECAE100")  // By LCS - 26/08/2005
      ExecBlock("EECAE100",.F.,.F.,{"PE_OFFSHORE_DEPOIS_EE7"})
   Endif 
   
   //DFS - 25/10/12 - Troca de DbZap para AvZap devido ao error.log 'Zap function is not supported in DBF'   
   AvZap("WorkIP")
   
   //WFS 13/01/09 
   //If lConsolOffShore // JPM - 01/11/05 - grava dados da WorkOpos
   If lConsolOffShore .And. !lCommodity
      WorkOpos->(DbClearFilter())
      WorkOpos->(DbGoTop())
      EE8->(DbSetOrder(1))
      nSeq := 0
      While WorkOpos->(!EoF())
         // ** Atualiza o saldo do item no pedido
         EE8->(DbSeek(cFilOpos+WorkOpos->(EE9_PEDIDO+EE9_SEQUEN)))
         EE8->(RecLock("EE8",.f.))
         EE8->EE8_SLDATU := WorkOpos->WP_SLDATU
         EE8->(MsUnlock())
         
         If Empty(WorkOpos->WP_FLAG)
            WorkOpos->(DbSkip())
            Loop
         EndIf
         nSeq++
         WorkIp->(DbAppend())
         AvReplace("WorkOpos","WorkIp")
         WorkIp->WP_FLAG    := cMarca
         WorkIp->EE9_SEQEMB := Str(nSeq,AvSx3("EE9_SEQEMB",AV_TAMANHO))
         WorkIp->EE9_PREEMB := cEmb
         WorkIp->TRB_ALI_WT := "EE9"
         WorkIp->TRB_REC_WT := EE9->(Recno())
         WorkOpos->(DbSkip())
      EndDo
      
   ElseIf lCommodity
      EE8->(dbSetOrder(1)) // Filial + Pedido + Sequencia.
      EE9->(dbSetOrder(1))

      For i:= 1 To Len(aPedidos)
         If EE8->(dbSeek(cFilEx + aPedidos[i][1] + aPedidos[i][2]))

            nSld:=aPedidos[i][3]

            WorkIP->( dbAppend() )

            For z:=1 To EE8->(FCount())
               cField     := EE8->(FieldName(z))
               bGetSetEE8 := FIELDWBLOCK(cFIELD,SELECT("EE8"))
               cFieldEE9  := "EE9"+SubStr(AllTrim(cField),4)
               bGetSetEE9 := FieldWBlock(cFieldEE9,Select("WorkIP"))
        
               If (WorkIP->(FieldPos(cFieldEE9))#0)
                  Eval(bGetSetEE9,Eval(bGetSetEE8))
               Endif
            Next     
            WorkIp->TRB_ALI_WT:= "EE8"
            WorkIp->TRB_REC_WT:= EE8->(Recno())
            
            If nSld > EE8->EE8_SLDATU
               WorkIP->EE9_SLDINI:=EE8->EE8_SLDATU
  
               EE8->(Reclock("EE8",.F.))
               EE8->EE8_SLDATU:=0
               EE8->(MsUnlock())
 
               nSld -=WorkIP->EE9_SLDINI
            Else
               WorkIP->EE9_SLDINI:=nSld

               Ap101CalcPsBr(OC_EM)    // By JPP - 29/04/05 - 17:15 - O sistema deverá recalcular o peso bruto total.             

               EE8->(Reclock("EE8",.F.))
               EE8->EE8_SLDATU -= WorkIP->EE9_SLDINI
               EE8->(MsUnlock())

               nSld:=0
            EndIf

            For x:=1 To Len(aMemoItem)
               If WorkIp->(FieldPos(aMemoItem[x][2])) > 0 .And. EE8->(FieldPos("EE8_"+SubStr(AllTrim(aMemoItem[x][1]), 5))) > 0
                  WorkIp->&(aMemoItem[x][2]) := MSMM(EE8->&("EE8_"+SubStr(AllTrim(aMemoItem[x][1]),5)),TAMSX3(aMemoItem[x][2])[1],,,LERMEMO)
               EndIf
            Next

            WorkIp->WP_FLAG    := cMarca
            WorkIp->EE9_QTDEM1 := WorkIp->EE9_SLDINI/WorkIp->EE9_QE
            WorkIp->EE9_PREEMB := cEmb
            WorkIp->EE9_SEQEMB := EE8->EE8_SEQUEN
         EndIf
      Next
   Else
      EE9->(dbSetorder(2))
      EE9->(dbSeek(cFilBr+M->EEC_PREEMB))
      M->EEC_PESLIQ := M->EEC_PESBRU := 0
     
      While EE9->(!Eof())  .AND. EE9->EE9_FILIAL == cFilBr  .AND. EE9->EE9_PREEMB == M->EEC_PREEMB
          nRec := EE9->(RecNo())

          For nX := 1 TO EE9->(FCount())
             M->&(EE9->(FIELDNAME(nX))) := EE9->(FieldGet(nX))
          Next 
          
          //AOM - 20/05/2011
          If AvFlags("OPERACAO_ESPECIAL")
             M->EE9_DESOPE := Posicione('EJ0',1,xFilial('EJ0') + M->EE9_CODOPE ,'EJ0_DESC')
          EndIf

          For i:=1 To Len(aMemoItem)
             If EE9->(FieldPos(aMemoItem[i][1])) > 0
                M->&(aMemoItem[i][2]) := MSMM(EE9->&(aMemoItem[i][1]),TAMSX3(aMemoItem[i][2])[1],,,LERMEMO)
             EndIf
          Next

          WorkIP->(Reclock("WorkIP",.T.))
          AvReplace("M","WorkIP")
          WorkIP->EE9_PRECO  := Posicione("EE8",1,cFilEx+EE9->(EE9_PEDIDO+EE9_SEQUEN),"EE8_PRECO")
          /* ** JPM - Esses valores são recalculados na Ae100PrecoI()
          WorkIp->EE9_PRCTOT := EE8->EE8_PRCTOT
          Workip->EE9_PRECOI := EE8->EE8_PRECOI
          Workip->EE9_PRCINC := EE8->EE8_PRCINC
          */
          WorkIp->WP_FLAG    := cMarca

          For i:=1 To Len(aMemoItem)
             If WorkIp->(FieldPos(aMemoItem[i][2])) > 0
                WorkIp->&(aMemoItem[i][2]) := MSMM(M->&(aMemoItem[i][1]),TAMSX3(aMemoItem[i][2])[1],,,LERMEMO)
             EndIf
          Next
          WorkIP->(MsUnlock()) //WFS 15/01/09
          // Recalcula os totais de peso da capa.
          M->EEC_PESLIQ += If(lConvUnid,AvTransUnid(WorkIp->EE9_UNPES,If(!Empty(M->EEC_UNIDAD),M->EEC_UNIDAD,"KG"),WorkIp->EE9_COD_I,;
                                                WorkIp->EE9_PSLQTO,.F.),WorkIp->EE9_PSLQTO)
          M->EEC_PESBRU += If(lConvUnid,AvTransUnid(WorkIp->EE9_UNPES,If(!Empty(M->EEC_UNIDAD),M->EEC_UNIDAD,"KG"),WorkIp->EE9_COD_I,;
                                                WorkIp->EE9_PSBRTO,.F.),WorkIp->EE9_PSBRTO)      
          
          // ** Abate o valor lancado do saldo do pedido ...
          EE8->( RecLock("EE8", .F.) )
          //EE8->EE8_SLDATU := If((EE8->EE8_SLDINI - EE9->EE9_SLDINI) > 0,(EE8->EE8_SLDINI - EE9->EE9_SLDINI),0)

          EE8->EE8_SLDATU -= EE9->EE9_SLDINI          
          If EE8->EE8_SLDATU < 0
             EE8->EE8_SLDATU := 0
          EndIf
          
          EE8->(msunlock())

          EE9->(DbGoTo(nRec))
          EE9->(DbSkip())
      Enddo
      If EECFlags("ITENS_LC")  // By JPP - 12/09/2005 - 10:25 - Copiar os Dados da LC dos Itens dos Itens do processo da filial Exterior.
         WORKIP->(DbGoTop())
         Do While WORKIP->(!Eof())
            EE8->(dbSetOrder(1)) // Filial + Pedido + Sequencia.
            If EE8->(dbSeek(cFilEx + WORKIP->EE9_PEDIDO + WORKIP->EE9_SEQUEN))
               WORKIP->EE9_LC_NUM := EE8->EE8_LC_NUM 
               WORKIP->EE9_SEQ_LC := EE8->EE8_SEQ_LC
            EndIf
            WORKIP->(DbSkip())
         EndDo
      EndIf
   EndIf

   AE100DadosEmb("EET",cFilEx)         // Grava as despesas ...
   AE100DadosEmb("EEB",cFilEx)         // Grava as empresas ...
   AE100DadosEmb("EEJ",cFilEx,lNewPed) // Grava os bancos   ...
   AE100DadosEmb("EEN",cFilEx)         // Grava notifys     ...

   WorkIP->(dbSetFilter({|| EE9_PRECO <> 0 },"EE9_PRECO <> 0"))

   AE100PRECOI(.t.)  // Recalcula Precos

   Workip->(dbclearfilter())
   
   Workip->(DbGoTop())

   // ** Grava os itens do embarque ...
   While !WorkIp->(Eof())
      EE9->(Reclock("EE9", .t.))
      AVReplace("WorkIp", "EE9")
      EE9->EE9_FILIAL := cFilEx

      For i:=1 To Len(aMemoItem)
         If EE9->(FieldPos(aMemoItem[i][1])) > 0
            MSMM(,AvSX3(aMemoItem[i][2],AV_TAMANHO),,WorkIp->&(aMemoItem[i][2]),INCMEMO,,,"EE9",aMemoItem[i][1])
         EndIf
      Next
      
      //RMD - 24/02/14 - Projeto Chave NF
      SerieNfId("EE9",1,"EE9_SERIE",,,,EE9->EE9_SERIE)

      EE9->(MsUnlock())
      WorkIp->(dbSkip())
   EndDo

   // ** Grava o embarque ...
   EEC->(RecLock("EEC", .T.))
   AVREPLACE("M","EEC")
   EEC->EEC_FILIAL := cFilEx
   MSMM(,TAMSX3("EEC_OBS")[1],,M->EEC_OBS,INCMEMO,,,"EEC","EEC_CODMEM")
   MSMM(,TAMSX3("EEC_MARCAC")[1],,M->EEC_MARCAC,INCMEMO,,,"EEC","EEC_CODMAR")
   MSMM(,TAMSX3("EEC_OBSPED")[1],,M->EEC_OBSPED,INCMEMO,,,"EEC","EEC_CODOBP")
   MSMM(,TAMSX3("EEC_GENERI")[1],,M->EEC_GENERI,INCMEMO,,,"EEC","EEC_DSCGEN")
   If EEC->(FieldPos("EEC_INFGER")) # 0  // GFP - 28/05/2014
      MSMM(,TAMSX3("EEC_VMINGE")[1],,M->EEC_VMINGE,INCMEMO,,,"EEC","EEC_INFGER")
   EndIf
   If EEC->(FieldPos("EEC_INFCOF")) # 0 //LGS-30/10/2015
      MSMM(,TAMSX3("EEC_VMDCOF")[1],,M->EEC_VMDCOF,INCMEMO,,,"EEC","EEC_EEC_INFCOF")
   EndIf
   EEC->(RecLock("EEC",.F.))   // By JPP - 24/05/2006 10:30 - Deve-se bloquear a tabela EEC para a função DSCSITEE7() funcionar.
   DSCSITEE7(.t.,OC_EM)
   EEC->(MsUnLock())

   /* by jbj - Controles para atualização do status do(s) pedido(s) na filial de intermediação.
               a variavel cFilAnt, é configurada de acordo com a filial de intermediação, após a 
               execução a variavel cFilAnt é reconfigurada de acordo com a filial logada. */

   If Len(aPedidos) > 0
      cFilOld  := SM0->M0_CODFIL
      cFilAnt  := cFilEx

      EE7->(DbSetOrder(1))
      For i:=1 To Len(aPedidos)
         cProc := AvKey(aPedidos[i][1],"EE7_PEDIDO")

         If cProc <> cOldProc
            If EE7->(DbSeek(xFilial("EE7")+cProc))
               Ae100Status(cProc)
            EndIf
            cOldProc := cProc
         EndIf
      Next

      cFilAnt := cFilOld
   EndIf

   /* by jbj - Para os ambiente com a tabela de complemento de embarque habilitada,
               o sitema irá gerar os dados do EXL, na filial de off-shore. */

   If EECFlags("COMPLE_EMB")
      If EXL->(RecLock("EXL", .t.))
         AvReplace("M","EXL")
         EXL->EXL_FILIAL := cFilEx
         EXL->(MsUnLock())
      EndIf
   EndIf

   If lNewPed .and. !Empty(M->EEC_LC_NUM)

      EEL->(dbSetOrder(1),;
            dbSeek(cFilEx+M->EEC_LC_NUM))

      nDecVl := AvSX3("EEL_LCVL", AV_DECIMAL)
      nTaxa  := EECCalcTaxa(M->EEC_MOEDA, EEL->EEL_MOEDA)

      EEL->(RecLock("EEL", .F.))
      EEL->EEL_SLDVNC -= Round(M->EEC_TOTPED*nTaxa, nDecVl)
      If !Empty(M->EEC_DTEMBA)
         EEL->EEL_SLDEMB -= Round(M->EEC_TOTPED*nTaxa, nDecVl)
      EndIf
      EEL->(MsUnLock())

   EndIf

   /*
   AMS - 05/02/2005 às 17:12. Geração de parcelas de cambio para filial da Off-Shore.
   */
   bLastHandler := ErrorBlock({||.T.})
   //Begin Sequence
      If !(lRet := AF200GParc(cFilEx))
         Break
      EndIf
   //End Sequence
   ErrorBlock(bLastHandler)

End Sequence

EEC->(DbGoTo(nRecEEC))

RestOrd(aOrd)

Return lRet

User Function AE100CanEmb(cFil,cProc)
Return AE100CanEmb(cFil,cProc)

/*
Funcao      : AE100CanEmb().
Parametros  : cFil -> Filial para cancelamento do processo.
Retorno     : .t./.f.
Objetivos   : Cancelar embarque na filial do exterior.
Autor       : Jeferson Barros Jr.
Data/Hora   : 28/05/2002 17:26.
Revisao     :
Obs.        :
*/
*-------------------------------------*
Function AE100CanEmb(cFil,cProc)
*-------------------------------------*
Local lRet:=.t., aOrd:=SaveOrd({"EEC","EE9"})
Local cFilOld  // By JPP - 29/08/2005 - 11:55 -   
Default cProc := EEC->EEC_PREEMB
Default cFil  := cFilBr

Begin Sequence

   EEC->(dBSetOrder(1))
   If EEC->(DbSeek(cFil+cProc))
      If EEC->(Reclock("EEC",.f.))
         EE9->(dbSetOrder(2))

         If EE9->(dbSeek(cFil+cProc))
            While !EE9->(EOF()) .And. cFil+cProc == EE9->EE9_FILIAL+EE9->EE9_PREEMB
               If EE9->(RecLock("EE9",.F.))
                  EE9->EE9_STATUS := ST_PC
                  EE9->(MsUnlock())
               EndIf
               EE9->(DbSkip())
            Enddo
         EndIf

         If lNRotinaLC .And. !Empty(EEC->EEC_LC_NUM) // By JPP - 29/08/2005 - 11:55 - Estornar o saldo da L/C para Embarques cancelados.
            cFilOld := cFilAnt
            cFilAnt := cFil 
            AE107DelLC()   
            cFilAnt := cFilOld
         Endif         

         //cancelar embarque...
         EEC->EEC_FIM_PE := dDataBase
         EEC->EEC_STATUS := ST_PC

         //atualizar descricao de status...
         DSCSITEE7(.T.,OC_EM)
         EEC->(MsUnlock())
      EndIf
   EndIf

End Sequence

RestOrd(aOrd,.t.)

Return lRet

/*
Funcao      : AE100DelEmb().
Parametros  : lIsFilBr  = .t. - Filial Brasil (Default).
                          .f. - Filial Exterior.
              lShowMsg  = .t. - Exibe Mensagens (Default).
                          .f. - Não exibe mensagens.           
              xAtuPed   = .t. - Atualiza o saldo do EE8.
                          .f. - Não atualiza o saldo do EE8.
              lEliminar = .t. - Chamada na rotina de eliminação de processos.
                          .f. - Outras chamadas (Default).
Retorno     : .t.
Objetivos   : Deletar Processo de Embarque - (Tabelas Utilizadas na Manutenção de Embarque).
Autor       : Jeferson Barros Jr.
Data/Hora   : 27/08/2003 14:40.
Revisao     :
Obs.        :
*/
*-------------------------------------------------------*
Function AE100DelEmb(lIsFilBr,lShowMsg,xAtuPed,lEliminar)
*-------------------------------------------------------*
Local aAlias := {}, aProcs:={}, aOrd:=SaveOrd({"EEC","EE9","EE7","EE8"})
Local lRet := .t., lMv_0043, lMv_0044
Local bDel, bDelFat, bDelED3
Local nRecEEC:= 0, nX:=0, j:=0, nRecEE7:=0
Local cFilAux, cProc, cFilOld
Local cFilBr1 := cFilBr, i 
Local cFilcpy    // By JPP - 29/08/2005 - 13:45
Local lRecNoAtu

//RMD - 15/01/08 - Define se serão eliminados os resíduos do pedido de venda no faturamento
Local lElimResFat := .F.
Local lChkResFat  := .F.

Default lIsFilBr  := .t.
Default lShowMsg  := .t.
Default xAtuPed   := .t.
Default lEliminar := .f.

//AMS - 15/10/2003 às 10:40.
If Val( cFilBr1 ) = 0
   cFilBr1 := xFilial("EEC")
EndIf

Begin Sequence
   If Type("lItFabric") == "U"  // By JPP - 14/11/2007 - 14:00
      lItFabric := GetMv("MV_AVG0138",,.F.)
   EndIf
   lRecNoAtu := (ValType(xAtuPed) = "A")

   cFilAux := If(lIsFilBr,cFilBr1,cFilEx)

   aAlias:={}
   aAdd(aAlias,{"EE9",2,cFilAux +EEC->EEC_PREEMB, {||cFilAux==EE9->EE9_FILIAL.AND.EEC->EEC_PREEMB==EE9->EE9_PREEMB }})
   
   If !lIntegra .AND. AvFlags("EEC_LOGIX")
      //Para logix, não há exclusão da Nota fiscal e nem dos itens, apenas a desassociação do embarque.
	  //Necessário seekar para repocionar, pois o preemb está no indice.
      aAdd(aAlias,{"EES",1,cFilAux +EEC->EEC_PREEMB, {|| EES->(dbSeek(cFilAux+EEC->EEC_PREEMB)) }})
   Else
      aAdd(aAlias,{"EES",1,cFilAux +EEC->EEC_PREEMB, {|| cFilAux==EES->EES_FILIAL .And. EES->EES_PREEMB == EEC->EEC_PREEMB }})
   EndIf
   
   aAdd(aAlias,{"EEM",1,cFilAux +EEC->EEC_PREEMB, {||cFilAux==EEM->EEM_FILIAL.AND.EEC->EEC_PREEMB==EEM->EEM_PREEMB }})
   aAdd(aAlias,{"EEB",1,cFilAux +EEC->EEC_PREEMB+OC_EM, {||cFilAux==EEB->EEB_FILIAL.AND.EEC->EEC_PREEMB==EEB->EEB_PEDIDO.AND.EEB->EEB_OCORRE==OC_EM }})
   aAdd(aAlias,{"EEJ",1,cFilAux +EEC->EEC_PREEMB+OC_EM, {||cFilAux==EEJ->EEJ_FILIAL.AND.EEC->EEC_PREEMB==EEJ->EEJ_PEDIDO.AND.EEJ->EEJ_OCORRE==OC_EM }})
   aAdd(aAlias,{"EEK",2,cFilAux +OC_EM+EEC->EEC_PREEMB, {||cFilAux==EEK->EEK_FILIAL.AND.EEC->EEC_PREEMB==EEK->EEK_PEDIDO.AND.EEK->EEK_TIPO  ==OC_EM }})
   aAdd(aAlias,{"EET",1,cFilAux +AvKey(EEC->EEC_PREEMB,"EET_PEDIDO")+OC_EM, {||cFilAux==EET->EET_FILIAL .AND. AvKey(EEC->EEC_PREEMB,"EET_PEDIDO")==EET->EET_PEDIDO .AND. EET->EET_OCORRE==OC_EM }})
   aAdd(aAlias,{"EEN",1,cFilAux +EEC->EEC_PREEMB+OC_EM, {||cFilAux==EEN->EEN_FILIAL .AND.EEC->EEC_PREEMB==EEN->EEN_PROCES .AND.EEN->EEN_OCORRE==OC_EM }})
   aAdd(aAlias,{"EEO",1,cFilAux +EEC->EEC_PREEMB, {|| cFilAux==EEO->EEO_FILIAL .And. EEO->EEO_PREEMB == EEC->EEC_PREEMB }})
   aAdd(aAlias,{"EEZ",1,cFilAux +EEC->EEC_PREEMB, {|| cFilAux==EEZ->EEZ_FILIAL .And. EEZ->EEZ_PREEMB == EEC->EEC_PREEMB }})
   aAdd(aAlias,{"EEX",1,cFilAux +EEC->EEC_PREEMB, {|| cFilAux==EEX->EEX_FILIAL .And. EEX->EEX_PREEMB == EEC->EEC_PREEMB }})
   aAdd(aAlias,{"EX1",1,cFilAux +EEC->EEC_PREEMB, {|| cFilAux==EX1->EX1_FILIAL .And. EX1->EX1_PREEMB == EEC->EEC_PREEMB }})
   aAdd(aAlias,{"EX0",1,cFilAux +EEC->EEC_PREEMB, {|| cFilAux==EX0->EX0_FILIAL .And. EX0->EX0_PREEMB == EEC->EEC_PREEMB }})
   aAdd(aAlias,{"EX2",1,cFilAux +EEC->EEC_PREEMB, {|| cFilAux==EX2->EX2_FILIAL .And. EX2->EX2_PREEMB == EEC->EEC_PREEMB }})
   aAdd(aAlias,{"EXA",1,cFilAux +EEC->EEC_PREEMB, {|| cFilAux==EXA->EXA_FILIAL .And. EXA->EXA_PREEMB == EEC->EEC_PREEMB }})
   aAdd(aAlias,{"EX9",1,cFilAux +EEC->EEC_PREEMB, {|| cFilAux==EX9->EX9_FILIAL .And. EX9->EX9_PREEMB == EEC->EEC_PREEMB }})
   aAdd(aAlias,{"EXB",1,cFilAux +EEC->EEC_PREEMB+Space(AVSX3("EE7_PEDIDO",AV_TAMANHO)), {|| cFilAux==EXB->EXB_FILIAL .And. EXB->EXB_PREEMB == EEC->EEC_PREEMB .And. Empty(EXB->EXB_PEDIDO) }})
   aAdd(aAlias,{"EER",2,cFilAux +EEC->EEC_PREEMB, {|| cFilAux==EER->EER_FILIAL .And. EER->EER_PREEMB == EEC->EEC_PREEMB }})
   aAdd(aAlias,{"EEU",1,cFilAux +EEC->EEC_PREEMB, {|| cFilAux==EEU->EEU_FILIAL .And. EEU->EEU_PREEMB == EEC->EEC_PREEMB }})
   aAdd(aAlias,{"EXI",1,cFilAux +EEC->EEC_PREEMB, {|| cFilAux==EXI->EXI_FILIAL .And. EXI->EXI_PREEMB == EEC->EEC_PREEMB }})
   aAdd(aAlias,{"EXG",1,cFilAux +EEC->EEC_PREEMB, {|| cFilAux==EXG->EXG_FILIAL .And. EXG->EXG_PREEMB == EEC->EEC_PREEMB }})
   aAdd(aAlias,{"EEQ",1,cFilAux +EEC->EEC_PREEMB, {|| cFilAux==EEQ->EEQ_FILIAL .And. EEQ->EEQ_PREEMB == EEC->EEC_PREEMB }})

   If EECFlags("COMPLE_EMB")
      aAdd(aAlias,{"EXL",1,cFilAux+EEC->EEC_PREEMB, {|| cFilAux==EXL->EXL_FILIAL .And. EXL->EXL_PREEMB == EEC->EEC_PREEMB}})
   EndIf

   If EECFlags("HIST_PRECALC")
      aAdd(aAlias,{"EXM",1,cFilAux+EEC->EEC_PREEMB, {|| cFilAux==EXM->EXM_FILIAL .And. EXM->EXM_PREEMB == EEC->EEC_PREEMB}})
   EndIf

   // ** AAF 10/09/04 - Exclusão do Back To Back
   if lBACKTO
      aAdd(aAlias,{"EXK",1,cFilAux + OC_EM + EEC->EEC_PREEMB,{||cFilAux==EXK->EXK_FILIAL .AND. EXK->EXK_TIPO == OC_EM .AND. EXK->EXK_PROC==EEC->EEC_PREEMB}})
   endif
   // ** 
 
   If EECFlags("INVOICE") //By OMJ - 22/06/2005 15:35 - Tratamento de Invoice
      aAdd(aAlias,{"EXP",1,cFilAux+EEC->EEC_PREEMB, {|| cFilAux==EXP->EXP_FILIAL .And. EXP->EXP_PREEMB == EEC->EEC_PREEMB}})
      aAdd(aAlias,{"EXR",1,cFilAux+EEC->EEC_PREEMB, {|| cFilAux==EXR->EXR_FILIAL .And. EXR->EXR_PREEMB == EEC->EEC_PREEMB}})
   EndIf

   If EECFlags("CAFE")// RMD - Manutenção de OIC´s - 16/11/05
      aAdd(aAlias,{"EXZ",1,cFilAux+EEC->EEC_PREEMB,{|| cFilAux==EXZ->EXZ_FILIAL .And. EEC->EEC_PREEMB == EXZ->EXZ_PREEMB}})
      aAdd(aAlias,{"EY2",1,cFilAux+EEC->EEC_PREEMB,{|| cFilAux==EY2->EY2_FILIAL .And. EEC->EEC_PREEMB == EY2->EY2_PREEMB}})
      // ** JPM - 09/12/05 - Exclusão dos registros de armazém
      aAdd(aAlias,{"EY9",1,cFilAux+EEC->EEC_PREEMB,{|| cFilAux==EY9->EY9_FILIAL .And. EEC->EEC_PREEMB == EY9->EY9_PREEMB}})
      // ** 
   EndIf

   If lItFabric // By JPP - 14/11/2007 - 14:00
      aAdd(aAlias,{"EYU",1,cFilAux+EEC->EEC_PREEMB,{|| cFilAux==EYU->EYU_FILIAL .And. EEC->EEC_PREEMB == EYU->EYU_PREEMB}})
   EndIf
   
   If EECFlags("ESTUFAGEM")
      aAdd(aAlias,{"EYH",1,cFilAux+"N"+EEC->EEC_PREEMB,{|| cFilAux+"N"+EEC->EEC_PREEMB == EYH->(EYH_FILIAL+EYH_ESTUF+EYH_PREEMB) }})
      aAdd(aAlias,{"EYH",1,cFilAux+"S"+EEC->EEC_PREEMB,{|| cFilAux+"S"+EEC->EEC_PREEMB == EYH->(EYH_FILIAL+EYH_ESTUF+EYH_PREEMB) }})
   EndIf
   
   //ER - 27/02/2008
   ChkFile("EYW")
   If Select("EYW") > 0
      aAdd(aAlias,{"EYW",1,cFilAux+EEC->EEC_PREEMB,{|| cFilAux==EYW->EYW_FILIAL .And. EEC->EEC_PREEMB == EYW->EYW_PREEMB}})
   EndIf
//   If lNfRemessa
   If Type("lNFRemessa") == "L" .And. lNfRemessa
      aAdd(aAlias,{"EYY",1,cFilAux+EEC->EEC_PREEMB,{|| cFilAux+EEC->EEC_PREEMB == EYY->(EYY_FILIAL+EYY_PREEMB) }})
   EndIf

   //TRP- 02/03/2009
   If Type ("lDrawSC") == "L" .and. lDrawSC
      aAdd(aAlias,{"EDG",1,cFilAux+EEC->EEC_PREEMB,{|| cFilAux+EEC->EEC_PREEMB == EDG->(EDG_FILIAL+EDG_PREEMB) }})
   EndIf
   IF lIntegra
      bDel:={|| Eval(bDelFat),If(lIntDraw,Eval(bDelED3),nil), RECLOCK(Alias(),.F.),DBDELETE()}
   ElseIf AvFlags("EEC_LOGIX")
      bDel:={|| RecLock(Alias(),.F.), if(Alias() $ "EEM/EES", &(Alias()+"_PREEMB") := "" , DbDelete())  ,MsUnLock()}
   Else
      bDel:={||RecLock(Alias(),.F.),DbDelete(),MsUnLock()}
   Endif

   bDelFat := {|| IF(Alias()=="EE9",AE100GrvItSD2(EE9->EE9_PEDIDO,EE9->EE9_SEQUEN," ",EE9->EE9_NF,EE9->EE9_SERIE,EE9->(Ap101FilNf())),) }
   bDelED3 := {|| If(Alias()=="EE9",VoltaSaldoED3("E"),) }          

   If lOkYS_PREEMB
      AE100CCGRV(.F.)
   EndIf

   If(lIntDraw .and. lOkEE9_ATO, ED3->(dbSetOrder(2)),nil)  

   bDelMemo := {|| MSMM(EEC->EEC_CODMAR,,,,EXCMEMO),;
                   MSMM(EEC->EEC_CODOBP,,,,EXCMEMO),;
                   MSMM(EEC->EEC_CODMEM,,,,EXCMEMO),;
                   MSMM(EEC->EEC_DSCGEN,,,,EXCMEMO)}

   If lIsFilBr // **  Filial Brasil.

      If lIntermed
         If (SM0->M0_CODFIL == cFilEx)
            cFilOld := cFilAnt
            cFilAnt := cFilBr1
         EndIf
      EndIf

      Begin Transaction

         If IsIntEnable("001")
            // Excluir os titulos provisorios
            If !(lRet := AE100DespPr(.T.))
               Break
            EndIf

            // Excluir as despesas nacionais 
            If !(lRet := AE100DespNac())
               Break
            EndIf
         EndIf
         
         // ** Deleta os campos memo da capa do processo de embarque.
         Eval(bDelMemo)

         EE9->(DbSetOrder(2))
         EE9->(DbSeek(cFilBr1+EEC->EEC_PREEMB))
         Do While EE9->(!Eof()) .And. EE9->EE9_FILIAL == cFilBr1 .And. EE9->EE9_PREEMB == EEC->EEC_PREEMB

            If If(lRecNoAtu,AScan(xAtuPed,EE9->(RecNo())) > 0,xAtuPed)
               If lIntegra .And. EE9->EE9_SLDINI == 0 .And. !lChkResFat
                  If AEFatSaldo(EE9->EE9_PEDIDO,EE9->EE9_SEQUEN)// TLM 31/01/2008 Verifica se a quantidade embarcada do item é igual a liberada pelo faturamento 
                     If lShowMsg
                        Do Case// SVG 26/08/08 1 exibe a mensagem , 2 Não exibe e elimina , 3 Não exibe e não elimina
                           Case GetMv("MV_AVG0169") == "1"
                              lElimResFat := MsgYesNo(STR0193, STR0035)//"Deseja eliminar os resíduos de todos os pedidos de venda associados ao embarque?"###"Atenção"
                           Case GetMv("MV_AVG0169") == "2"
                              lElimResFat := .T.
                           Case GetMv("MV_AVG0169") == "3" 
                              lElimResFat := .F.
                        EndCase
                      //lElimResFat := MsgYesNo(STR0193, STR0035)//"Deseja eliminar os resíduos de todos os pedidos de venda associados ao embarque?"###"Atenção"
                        lChkResFat  := .T.
                     Else
                        lElimResFat := .T.
                        lChkResFat  := .T.
                     EndIf
                  EndIf
               EndIF   
               // ** Atualiza o saldo dos itens dos pedidos.
               Ae100Saldo(EE9->EE9_PEDIDO,EE9->EE9_SEQUEN,EE9->EE9_SLDINI,.t., lElimResFat)
            EndIf

            If aScan(aProcs,{|x| x == EE9->EE9_PEDIDO}) == 0
               aAdd(aProcs,EE9->EE9_PEDIDO)
            Endif

            // ** Exclui os campos memo dos itens.
            For i:=1 To Len(aMemoItem)
               If EE9->(FieldPos(aMemoItem[i][1])) > 0
                  MSMM(EE9->&(aMemoItem[i][1]),,,,EXCMEMO)
               EndIf
            Next

            EE9->(DbSkip())
         EndDo

         EEC->(RecLock("EEC",.F.)) 
         If lNRotinaLC .And. !Empty(EEC->EEC_LC_NUM) // By JPP - 29/08/2005 - 13:45 - Estornar o saldo da L/C para Embarques cancelados.
            cFilcpy := cFilAnt      
            cFilAnt := cFilBr1     
            AE107DelLC()  
            cFilAnt := cFilcpy
         Endif         

         Processa({||ProcRegua(Len(aAlias)),;
                     AeVal(aAlias,{|aArq| If(Select(aArq[1])>0, AP100Del(aArq,bDel),nil)})},STR0025) //"Processando Estorno..."

         //EEC->(RecLock("EEC",.F.)) 
         
         EEC->(DbDelete())
         EEC->(MsUnLock())

         nRecEE7 := EE7->(RecNo())
         EE7->(DbSetOrder(1))

         For j:=1 To Len(aProcs)
            AE100Status(aProcs[j])

            // ** Neste ponto a data de finalização do pedido será eliminada.
            If EE7->(DbSeek(xFilial("EE7")+aProcs[j]))
               If EE7->(RecLock("EE7",.F.))
                  EE7->EE7_FIM_PE := AvCToD("")
               EndIf
            EndIf
         Next

         EE7->(DbGoTo(nRecEE7))

         If lIntermed .And. !lMultiOffShore
            If (EEC->EEC_INTERM $ cSim .And. SM0->M0_CODFIL == cFilBr1) // Testa a filial pq a rotina tb é chamada da filial de off-shore.
               AE100DelEmb(.f.,nil,nil,lEliminar)  // ** Deleta o processo na filial de off-shore.

            ElseIf (SM0->M0_CODFIL == cFilEx)
               cFilAnt := cFilOld
            EndIf
         EndIf

      End Transaction
      
      If !lRet .And. !AvFlags("EEC_LOGIX") //DFS - 16/05/12 - Mensagem impeditiva, a variavel logica for .T.
         ELinkClearID()
      EndIf

   Else // ** Filial Exterior.

      lMv_0043 := GetMv("MV_AVG0043",,.f.)
      lMv_0044 := GetMv("MV_AVG0044",,.f.)
      nRecEEC := EEC->(Recno())

      If SM0->M0_CODFIL == cFilBr1
         EEC->(dBSetOrder(1))
         If !EEC->(DbSeek(cFilEx+EEC->EEC_PREEMB))
            EEC->(DbGoTo(nRecEEC))
            lRet:=.f.
            Break         
         EndIf
      EndIf

      Begin Transaction

         If IsIntEnable("001")
            // Excluir os titulos provisorios
            If !(lRet := AE100DespPr(.T.))
               Break
            EndIf

            // Excluir as despesas nacionais 
            If !(lRet := AE100DespNac())
               Break
            EndIf
         EndIf
         
         EE8->(DbSetOrder(1))
         EE9->(DbSetOrder(2))
         If EE9->(DbSeek(cFilEx+EEC->EEC_PREEMB))
            While !EE9->(EOF()) .AND. cFilEx+EEC->EEC_PREEMB==EE9->EE9_FILIAL+EE9->EE9_PREEMB
               If aScan(aProcs,{|x| x == EE9->EE9_PEDIDO}) == 0
                  aAdd(aProcs,EE9->EE9_PEDIDO)
               EndIf

               If If(lRecNoAtu,AScan(xAtuPed,EE9->(RecNo())) > 0,xAtuPed)
                  // ** Atualizar o saldo no pedido ...
                  If EE8->(DbSeek(cFilEx+EE9->EE9_PEDIDO+EE9->EE9_SEQUEN))
                     EE8->(RecLock("EE8"),.F.)
                     EE8->EE8_SLDATU := If((EE8->EE8_SLDATU + EE9->EE9_SLDINI) > 0,;
                                           (EE8->EE8_SLDATU + EE9->EE9_SLDINI),0)
                     EE8->(MsUnlock())
                  EndIf
               EndIf
               
               EE9->(DbSkip())
            EndDo
         EndIf
             
         // ** Deleta os campos memo da capa do processo de embarque.
         Eval(bDelMemo)

         // ** Deleta os campos memo do(s) item(ns) do processo de embarque.
         EE9->(DbSetOrder(2))
         EE9->(DbSeek(cFilEx+EEC->EEC_PREEMB))
         Do While EE9->(!Eof()) .And. EE9->EE9_FILIAL == cFilEx .And. EE9->EE9_PREEMB == EEC->EEC_PREEMB
            For i:=1 To Len(aMemoItem)
               If EE9->(FieldPos(aMemoItem[i][1])) > 0
                  MSMM(EE9->&(aMemoItem[i][1]),,,,EXCMEMO)
               EndIf
            Next
            EE9->(DbSkip())
         EndDo
         
         EEC->(RecLock("EEC",.F.))
         If lNRotinaLC .And. !Empty(EEC->EEC_LC_NUM) // By JPP - 29/08/2005 - 13:45 - Estornar o saldo da L/C para Embarques cancelados.
            cFilcpy := cFilAnt      
            cFilAnt := cFilEx     
            AE107DelLC()             
            cFilAnt := cFilcpy
         Endif         

         Processa({||ProcRegua(Len(aAlias)),;
                     AeVal(aAlias,{|aArq| If(Select(aArq[1])>0, AP100Del(aArq,bDel),nil)})},STR0025) //"Processando Estorno..."

         cProc := EEC->EEC_PREEMB

         // EEC->(RecLock("EEC",.F.)) 
         
         EEC->(DbDelete())
         EEC->(MsUnLock())

         // ** Atualiza o status dos pedidos na filial exterior ...
         EE7->(DbSetOrder(1))
         For nX:=1 To Len(aProcs)
            If EE7->(DbSeek(cFilEx+aProcs[nX]))
               EE7->(RecLock("EE7",.F.))
               EE7->EE7_STATUS := ST_CL
               DSCSITEE7(.T.,OC_PE)

               If ExistBlock("EECAE100")
                  ExecBlock("EECAE100", .F., .F., "DELEMB_ATUPEDIDO_OFFSHORE")
               EndIf

               EE7->(MsUnLock())
            EndIf
         Next

         If lEliminar
            /* Elimina o embarque na filial do brasil. */
            If EEC->(DbSeek(cFilBr1+cProc))
               lRet := AE100DelEmb()
            EndIf
         EndIf

      End Transaction

      If !lRet .And. !AvFlags("EEC_LOGIX") //DFS - 16/05/12 - Mensagem impeditiva, a variavel logica for .T.
         ELinkClearID()
      EndIf

      EEC->(DbGoto(nRecEEC))
   EndIf

End Sequence

RestOrd(aOrd,.t.)

Return lRet

/*
Funcao      : AE100DadosEmb()
Parametros  : cAlias => Alias do arquivo a ser pesquisado
              cFilEx => Filial do exterior                    
Retorno     : .T.
Objetivos   : Gravar Despesas, Bancos, Notifys e empresas.
Autor       : Jeferson Barros Jr.
Data/Hora   : 28/05/2002 14:31
Revisao     :
Obs.        :
*/
*--------------------------------------------------*
Static Function AE100DadosEmb(cAlias,cFilEx,lNewPed)
*--------------------------------------------------*
Local lRet:=.t., nRecNo:=0, nX:=0,nOldArea:=Select()
Local lRepDespNac := GetMv("MV_AVG0173",.F.,.T.)

Default lNewPed := .f.

Begin Sequence

   (cAlias)->(DbSeek(cFilBr+M->EEC_PREEMB))
   
   ///////////////////////////////////////////////////////////////////////////////////
   //ER - 04/11/2008                                                                //
   //Através do parametro MV_AVG0173, define se as informações de despesas nacionais//
   //serão ou não replicadas para a Filial Off-Shore.                               //
   ///////////////////////////////////////////////////////////////////////////////////
   If !lRepDespNac
      If cAlias == "EET"
         lRet := .F.
         Break
      EndIf
   EndIf

   While (cAlias)->(!Eof()) .And. Eval(fieldwblock(cAlias+If(cAlias # "EEN","_PEDIDO","_PROCES"),Select(cAlias))) == M->EEC_PREEMB .And.;
         Eval(fieldwblock(cAlias+"_FILIAL",Select(cAlias))) == cFilBr

      /* Neste ponto o sistema irá desconsiderar os bancos cadastrados com o tipo
         banco do importador. */
      If cAlias == "EEJ"
         If Left(AllTrim(EEJ->EEJ_TIPOBC),1) == BC_DIM
            EEJ->(DbSkip())
            Loop
         EndIf
      EndIf

      If Eval(fieldwblock(cAlias+"_OCORRE",Select(cAlias))) == "P"
         (cAlias)->(dbskip())
         Loop
      EndIf
      
      ///////////////////////////////////////////////////////////////
      //ER - 04/11/2008                                            //
      //Apenas as empresas que não são do tipo "Agente de Comissão"// 
      //serão gravadas na Filial Off-Shore.                        //
      ///////////////////////////////////////////////////////////////
      If !lRepDespNac
         If cAlias == "EEB"
            If Left(EEB->EEB_TIPOAG,1) <> "3"
               (cAlias)->(Dbskip())
               Loop
            EndIf
         EndIf
      EndIf

      nRecNo := (cAlias)->(recno())     
      For nX := 1 TO (cAlias)->(FCount())
          M->&((cAlias)->(FIELDNAME(nX))) := (cAlias)->(FieldGet(nX))
      Next 

      If (cAlias)->(Reclock(cAlias,.T.))
         AvReplace("M",cAlias)                       
         (cAlias)->&(AllTrim(cAlias)+"_FILIAL") := cFilEx 
         (cAlias)->(MsUnlock())
      Endif
      (cAlias)->(Dbgoto(nRecno))
      (cAlias)->(Dbskip())
   EndDo

   If lNewPed .And. cAlias == "EEJ"
      If EEJ->(DbSeek(cFilEx+M->EEC_PEDREF+OC_PE))
         Do While EEJ->(!Eof()) .And. EEJ->EEJ_FILIAL == cFilEx .And. EEJ->EEJ_PEDIDO == M->EEC_PEDREF .And.;
                                      EEJ->EEJ_OCORRE == OC_PE

            If Left(AllTrim(EEJ->EEJ_TIPOBC),1) == BC_DIM
               nRecNo := (cAlias)->(recno())

               For nX := 1 TO EEJ->(FCount())
                   M->&(EEJ->(FIELDNAME(nX))) := EEJ->(FieldGet(nX))
               Next

               If EEJ->(Reclock("EEJ",.t.))
                  AvReplace("M","EEJ")
                  EEJ->EEJ_FILIAL := cFilEx
                  EEJ->EEJ_PEDIDO := M->EEC_PREEMB
                  EEJ->EEJ_OCORRE := OC_EM
                  EEJ->(MsUnlock())
               Endif
            EndIf

            EEJ->(DbSkip())
         EndDo
      EndIf
   EndIf

End Sequence

DbSelectArea(nOldArea)

Return lRet                                                                    

/*
Funcao      : AE100ShowIt
Parametros  : Nenhum.
Retorno     : .T.
Objetivos   : Apresenta tela com todos os detalhes da selecao de itens efetuada.
              Alem de informativo, disponibiliza a opção de edição das informações pelo NotePad.
Autor       : Jeferson Barros Jr.
Data/Hora   : 07/06/02 - 10:58
Revisao     : 
Obs.        :
*/
*----------------------------*
Static Function AE100ShowIt()
*----------------------------*
Local lRet := .t.
Local oDlg,oMemo, oFont := TFont():New("Courier New",09,15)
Local bOk := {|| oDlg:End(),AE100NoteIt(.t.)}, bCancel := {||oDlg:End(),AE100NoteIt(.t.)}
Local cTitulo:=STR0108+AllTrim(M->EEC_PREEMB)+STR0109 //"Embarque: "###" - Seleção de itens."
Local aButtons := {{"NOTE" ,{||AE100NoteIt()},STR0110}}  //"NotePad"

Private cMemo:=""

Begin Sequence

   cMemo:=STR0111+AllTrim(M->EEC_PREEMB)+Replic(ENTER,2) //"Seleção de itens - Embarque: "
   cMemo+=STR0112+Replic(ENTER,2) //"São selecionados para embarque apenas itens com preço definido."
   cMemo+=STR0113+Replic(ENTER,2) //"Abaixo segue(m) o(s) item(ns) sem definição de preço."
   cMemo+=IncSpace(STR0114,aVSX3("EE9_COD_I",AV_TAMANHO),.f.)+Space(2)+STR0115+Replic(ENTER,2) //"Cod.Item"###"Nro. Pedido de Venda"
   
   cMemo+=AllTrim(cItens)
   
   DEFINE MSDIALOG oDlg TITLE cTitulo FROM 9,0 TO 35,85 of oDlg

      @ 15,05 To 190,330 Label STR0116  PIXEL OF oDlg //"Detalhes da seleção de itens"
      @ 25,10 GET oMemo VAR cMemo MEMO HSCROLL FONT oFont SIZE 315,160 READONLY OF oDlg  PIXEL

      oMemo:lWordWrap := .F.

      oMemo:EnableVScroll(.t.)
      oMemo:EnableHScroll(.t.)
   
   ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,bOk,bCancel,,aButtons) CENTERED
   
End Sequence

Return lRet

/*
Funcao      : AE100ViewIt()
Parametros  : Nenhum
Retorno     : .T.
Objetivos   : Auxiliar a função AE100ShowIt. Abre o NotePad com todos os detalhes da seleção
              efetuada, a fim de proporcionar ao usuário imprimir ou salvar em arquivo para 
              futura conferência.
Autor       : Jeferson Barros Jr.
Data/Hora   : 07/06/2002 11:08
Revisao     :
Obs.        :
*/
*---------------------------------*
Static Function AE100NoteIt(lApaga)
*---------------------------------*
Local lRet:=.t., cDir:= GetTempPath()/*GetWinDir()+"\TEMP\"*/,hFile  //ER - 31/08/05. Função Alterada para funcionar em Linux.

Default lApaga:=.f. // Se .t. apaga arquivo temporário no windows ... 

Begin Sequence

   If !lApaga
   
      hFile := fCreate(cDir+"Itens.Txt")
    
      fWrite(hFile,cMemo,Len(cMemo))
   
      fClose(hFile)

      WinExec("NotePad "+cDir+"Itens.Txt")
   Else
      If File(cDir+"Itens.Txt")
         fErase(cDir+"Itens.Txt")
      EndIf   
   EndIf

End Sequence

Return lRet

*----------------------------------*
Static Function AE100CCGrv(lIncluir)
*----------------------------------*
Local wind := 0,i
Private aTpRateio := {'H'}
Private TotValor:=0 // Alcir Alves - 08-11-05 - valor do saldo inicial * preco
Private aArrayAux:={}, aArrayDesp:={}, aArrayAux2:={} //Alcir Alves - 08-11-05 - variaveis para mannipulação dos pontos de entrada GRAVA_OS_RATEIOS 
If(ExistBlock("EECAE100"),ExecBlock("EECAE100",.F.,.F.,"TIPO_DE_RATEIO"),) // MJA 23/05/05

If !lIncluir
   //Apaga  
   SYS->(DbSetOrder(2))//YS_FILIAL+YS_TPMODU+YS_TIPO+YS_PREEMB+YS_FORN+YS_MOEDA+YS_INVEXP+YS_CC
   For i:=1 to len(aTpRateio) // MJA 23/05/05 Para excluir todos os tipos de rateio do Processo
       SYS->(DbSeek(cFilSYS+IF(lYSTPMODU,"E","")+aTpRateio[i]+M->EEC_PREEMB))
       DO While !SYS->(EOF()) .AND. SYS->YS_FILIAL==cFilSYS .AND. SYS->YS_PREEMB==M->EEC_PREEMB .AND. SYS->YS_TIPO = aTpRateio[i]
          SYS->(RecLock("SYS",.F.,.T.))
          SYS->(DBDELETE())
          SYS->(MSUnlock())
          SYS->(DBSKIP())
       EndDo
   Next i    
   SYS->(dbSetOrder(1))
Else
   FOR Wind := 1 TO LEN(a_CC)
       SYS->(RecLock("SYS",.T.))
       SYS->YS_FILIAL  := cFilSYS
       IF lYSTPMODU
          SYS->YS_TPMODU  := "E"      //Modulo I=Importacao E=Exportacao(Campo Chave)
          SYS->YS_MOEDA   := a_CC[Wind,3]
       ENDIF
       SYS->YS_TIPO    := a_CC[Wind,5] //Alcir Alves - 08-11-05 //"H"
       SYS->YS_PREEMB  := M->EEC_PREEMB
       SYS->YS_CC      := a_CC[Wind,1]
       SYS->YS_FORN    := a_CC[Wind,2]
       TotValor:=a_CC[Wind,4]
       SYS->YS_PERC    := TotValor / nTotalR
       SYS->YS_INVEXP  := cInvoice
       SYS->(MSUnlock())
       If(ExistBlock("EECAE100"),ExecBlock("EECAE100",.F.,.F.,"ATUALIZA_OS_RATEIOS"),) //Alcir Alves - 08-11-05 
   NEXT Wind
   If(ExistBlock("EECAE100"),ExecBlock("EECAE100",.F.,.F.,"GRAVA_OS_RATEIOS"),) // MJA 23/05/05          
EndIf

*************************************************************

Return .T.
*--------------------------------------------------------------------
STATIC FUNCTION AE100EEQ()
LOCAL lRet := .T.
*
/*
lRET := .T.
IF lMV0039
   EEQ->(DBSETORDER(1))
   IF (EEQ->(DBSEEK(XFILIAL("EEQ")+AVKEY(EEC->EEC_PREEMB,"EEQ_PREEMB"))))
      lRET := .F.                  
   ENDIF
ENDIF
RETURN(lRET)
*/

If lMV0039
   EEQ->( dbSetOrder( 1 ) )
   If EEQ->( dbSeek( xFilial("EEQ") + AVKey( EEC->EEC_PREEMB, "EEQ_PREEMB" ) ) )
      While EEQ->( !Eof() .and. EEQ_FILIAL == xFilial( "EEQ" ) ) .and. EEQ->EEQ_PREEMB == AVKey( EEC->EEC_PREEMB, "EEQ_PREEMB" )
         If ( Empty( EEQ->EEQ_TIPO ) .and. !Empty( EEQ->EEQ_PGT ) ) .or. (EEQ->EEQ_TIPO = "A" .And. EEQ->EEQ_FASE == "E") //Alterado por ER - 11/08/05
            lRet := .F.
            Exit
         EndIf
         EEQ->( dbSkip() )
      End         
   EndIf
EndIf

Return( lRet )
*--------------------------------------------------------------------
STATIC FUNCTION AE100GPV(lP_MODO)
LOCAL lRET,aORD
*
aORD    := SAVEORD({"EE7"})
lRET    := .F.
lP_MODO := IF(lP_MODO=NIL,.T.,lP_MODO)
*

Begin Sequence

   IF lP_MODO .And. (lIntegra .Or. AvFlags("EEC_LOGIX"))
      *
      EE7->(DBSETORDER(1))
      EE7->(DBSEEK(XFILIAL("EE7")+WORKIP->EE9_PEDIDO))
      IF EE7->(FIELDPOS("EE7_GPV")) = 0 .OR. EE7->EE7_GPV $ cSIM
         lRET := .T.
     ENDIF
   ENDIF

End Sequence

RETURN(lRET)

/*
Autor: Alcir Alves
Data: 28-11-05
Funcao AE100VPROC
função de validação do numero do processo - EEC_PREEMB- Verifica se existe cambio no EEQ na 
diigtação de um novo Nº de processo 
*/
Function AE100VPROC()
Local lRet:=.t.
Local nLastInd:=EEQ->(indexord())
Local nLastrec:=EEQ->(Recno())
EEQ->(Dbsetorder(1))
if EEQ->(dbseek(M->EEC_FILIAL+M->EEC_PREEMB))
  lRet:=.f.
endif  
EEQ->(dbsetorder(nLastInd))       
EEQ->(dbgoto(nLastrec))
return lRet


/*
Funcao      : AE100VALATO
Parametros  : cCampo
Retorno     : 
Objetivos   : Função solicitada pela Microsiga (Alfredo), em 15/12/2003 para manter a função
              AE100VALATO no programa original de criação.
Autor       : Cristiano A. Ferreira
Data/Hora   : 15/12/2003 11:17
Revisao     : 
Obs.        :
*/
Function AE100ValAto(cCampo)
Return AE101ValAto(cCampo) // Estah no EECAE101 tiramos do EECAE100 por causa do CH

/*
Funcao      : AE100ESTAC
Parametros  : 
Retorno     : 
Objetivos   : Função solicitada pela Microsiga (Alfredo), em 15/12/2003 para manter a função
              AE100ESTAC no programa original de criação.
Autor       : Cristiano A. Ferreira
Data/Hora   : 15/12/2003 11:17
Revisao     : 
Obs.        :
*/
Function AE100ESTAC
Return AE101ESTAC() // Estah no EECAE101 tiramos do EECAE100 por causa do CH


/*
Funcao      : SumFobItEmb()
Parametros  : cCodAge - Código do Agente.
Retorno     : nTotFob - Total Fob.
Objetivos   : Apurar o valor Fob total dos itens em que o agente está vinculado.
Autor       : Jeferson Barros Jr.
Data/Hora   : 16/12/2004 14:42
Revisao     :
Obs.        : JPM - Tratamento de Tipo de Comissão por Item - parâmetro cTipCom
              Considera que está posicionado corretamente na work de agentes
*/
*------------------------------------------*
Static Function SumFobItEmb(cCodAge,cTipCom)
*------------------------------------------*
Local nTotFob:=0
Local aOrd:=SaveOrd({"WorkIp"})
Local lFobDescontado := GetMv("MV_AVG0086",,.f.)
Local lTipCom := EE9->(FieldPos("EE9_TIPCOM")) > 0
Default cTipCom := ""

Begin Sequence

   If Empty(cCodAge) .Or. (lTipCom .And. Empty(cTipCom))
      Break
   EndIf
   
   cCodAge := AvKey(cCodAge,"EEB_CODAGE")
   cTipCom := AvKey(cTipCom,"EEB_TIPCOM")
   
   If !lTratComis .Or.;         // faz o loop se não for o tratamento de comissão com mais de um agente por item
      WorkAg->EEB_TIPCVL = "3"  // e se for, só faz o loop se forem agentes de comissão percentual por item, 
                                // pois apenas agentes deste tipo são vinculados a itens neste tratamento
      WorkIp->(DbGoTop())
      Do While WorkIp->(!Eof())
         If !Empty(WorkIp->WP_FLAG)
            If (WorkIp->EE9_CODAGE == cCodAge) .And.;
               If(lTipCom,WorkIp->EE9_TIPCOM == cTipCom,.t.)
               
               nTotFob += WorkIp->EE9_PRCINC - If(lFobDescontado,WorkIp->EE9_VLDESC,0)
            EndIf
         EndIf
         
         WorkIp->(DbSkip())
      EndDo
   
   Else
      nTotFob := EECFob(OC_EM) - If(lFobDescontado,M->EEC_DESCON,0)
   EndIf

End Sequence

RestOrd(aOrd)

Return nTotFob

/*
Funcao      : LoadEmbOffShore()
Parametros  : cFil  - Filial atual. A mesma será utilizada para início da leitura dos processos.
              cProc - Nro do processo de embarque.
              lProcOrigem - .t. = Retorna o processo de origem tb, no caso cProc
                            .f. = Não retorna o processo de origem.
Retorno     : aRet  - Array com os números dos embarques que fazem parte dos tratamentos de off-shore de cProc,
                      o sistema irá considerar todos os níveis de off-shore.
Objetivos   : Retornar o número de todos os processos de embarque encontrados nos níveis de off-shore de cProc.
              Obs: Caso a função receba cfil = filial brasil, a função irá retornar tb o processo na filial de off-shore.
Autor       : Jeferson Barros Jr.
Data/Hora   : 15/04/05 - 11:00.
Obs.        : aRet por dimensão: aRet[1][1] - Filial.
                                     [1][2] - Nro do processo de embarque.
                                     [1][3] - Recno.
*/
*----------------------------------------------*
Function LoadEmbOffShore(cFil,cProc,lProcOrigem)
*----------------------------------------------*
Local aRet := {}, aOrd:=SaveOrd("EEC")
Local cKey

Default lProcOrigem := .f.

Begin Sequence

   // Validações iniciais.
   If !lIntermed .Or. Empty(cFil) .Or. Empty(cProc)
      Break
   EndIf

   If cFil == cFilEx .And. !lMultiOffShore
      Break
   EndIf

   If lProcOrigem
      aAdd(aRet,{EEC->EEC_FILIAL,EEC->EEC_PREEMB,EEC->(RecNo())})
   EndIf

   cFil  := AvKey(AllTrim(Upper(cFil)) ,"EEC_FILIAL")
   cProc := AvKey(AllTrim(Upper(cProc)),"EEC_PREEMB")

   If cFil == cFilBr
      EEC->(DbSetOrder(1))
      If EEC->(DbSeek(cFilEx+EEC->EEC_PREEMB))
         aAdd(aRet,{EEC->EEC_FILIAL,EEC->EEC_PREEMB,EEC->(RecNo())})
      Else
         //aRet:={}
         Break
      EndIf
   EndIf

   EEC->(DbSetOrder(14))
   cKey := cFilEx+cProc

   Do While EEC->(DbSeek(cKey))
      Do While EEC->(!Eof()) .And. EEC->EEC_FILIAL+EEC->EEC_PEDREF == cKey
         If !Empty(EEC->EEC_NIOFFS)
            aAdd(aRet,{EEC->EEC_FILIAL,EEC->EEC_PREEMB,EEC->(RecNo())})
            Exit
         EndIf
         EEC->(DbSkip())
      EndDo
      cKey := cFilEx+EEC->EEC_PREEMB
   EndDo

End Sequence

RestOrd(aOrd,.t.)

Return aRet

/*
Funcao      : AtualizaPesos()
Parametros  : Nenhum.
Retorno     : .t./.f.
Objetivos   : Verificar se os pesos totais da linha deverá ser calculado.
Autor       : Jeferson Barros Jr.
Data/Hora   : 29/04/05 - 20:15
Obs.        : 
*/
*-----------------------------*
Static Function AtualizaPesos()
*-----------------------------*
Local lRet:= .t.
Local aOrd:= SaveOrd({"EE8"})

Begin Sequence

   EE8->(DbSetOrder(1))
   If EE8->(DbSeek(xFilial("EE8")+WorkIp->EE9_PEDIDO+WorkIp->EE9_SEQUEN))   
      If EE8->EE8_SLDINI == EE8->EE8_SLDATU
         lRet := .f.
         Break
      EndIf   
   EndIf

End Sequence

RestOrd(aOrd,.t.)

Return lRet

/*
Funcao      : Ae100LogSaldo.
Parametros  : Nenhum.
Retorno     : .t./.f.
Objetivos   : Montagem de log para acerto de saldo.
Autor       : Jeferson Barros Jr.
Data/Hora   : 25/05/05 - 17:15.
Obs.        : 
*/
*------------------------------------*
Static Function Ae100LogSaldo(lInclui)
*------------------------------------*
Local lRet := .t., hFile
Local j:=0
Local cBuffer := "", cBody := ENTER, cFile :="saldo.log"

Begin Sequence

   If !File(cFile)
      hFile := fCreate(cFile)
      If ! (hFile > 0)
         EECMsg(STR0229+Replic(ENTER,2)+; //STR0229	"O arquivo de log dos tratamentos de acerto de saldo não pode ser gerado."
                 STR0230+ENTER+; //STR0230	"Detalhes:"
                 STR0231+cFile+".",STR0063) //STR0231	"Erro na criação do arquivo: " //STR0063	"Aviso"
         lRet:=.f.
         Break
      Endif
      fClose(hFile)
   EndIf

   cBody += "Arquivo de Log - Rotina de acerto de saldo de itens do pedido."+Replic(ENTER,2)
   cBody += "Data    : " + Transf(dDataBase,"  /   /  ")+ENTER
   cBody += "Hora    : " + Time()+ENTER
   cBody += "Item+Seq: " + WorkIp->EE9_PEDIDO+WorkIp->EE9_SEQUEN+Replic(ENTER,2)

   cBody += "Dados Adicionais Proc. Embarque: "+ENTER
   cBody += "Filial   : "+M->EEC_FILIAL+ENTER
   cBody += "Processo : "+M->EEC_PREEMB+ENTER
   cBody += "Ped.Ref. : "+M->EEC_PEDREF+Replic(ENTER,2)  

   cBody += "Variáveis : "+ENTER
   cBody += "MV_AVG0023: "+GetMv("MV_AVG0023")+ENTER
   cBody += "MV_AVG0024: "+GetMv("MV_AVG0024")+ENTER
   cBody += "lIntegra  : "+If(lIntegra,".t.",".f.") +ENTER
   cBody += "lIntermed : "+If(lIntermed,".t.",".f.")+ENTER   
   cBody += "xFilial   : "+xFilial()+ENTER
   cBody += "lInclui   : "+If(lInclui,".t.",".f.")+ENTER
   cBody += "Alias     : "+Alias()+Replic(ENTER,2)

   cBody += "Dados Adicionais do EE8: "+ENTER
   cBody += "Chave EE8: "+EE8->(IndexKey())+Replic(ENTER,2)

   cBody += "Campos SM0:"+ENTER
   For j:=1 To SM0->(FCount())
      cBody += IncSpace(SM0->(FieldName(j)),10,.f.)+" : "+Transf(SM0->(FieldGet(j)),"")+ENTER
   Next

   cBody += ENTER

   cBody += "Campos WorkIp - Registro ref. item em processamento:"+ENTER
   cBody += "Indice Atual (Key): "+WorkIp->(IndexKey())+Replic(ENTER,2)
   cBody += "Campos:"+ENTER

   For j:=1 To WorkIp->(FCount())
      cBody += IncSpace(WorkIp->(FieldName(j)),10,.f.)+" : "+Transf(WorkIp->(FieldGet(j)),"")+ENTER
   Next

   cBody += ENTER
   cBody += Replic("*",100)+ENTER

   cBuffer:=MemoRead(cFile)
   MemoWrite(cFile,cBuffer+ENTER+cBody)

End Sequence

Return lRet

/*
Funcao      : Ae100UnLock().
Parametros  : Nenhum.
Retorno     : .t.
Objetivos   : Disparar o MsUnLockAll() para todas as tabelas utilizadas na rotina de embarque.
Autor       : Jeferson Barros Jr.
Data/Hora   : 09/06/05 - 11:15.
Revisao     :
Obs.        :
*/
*---------------------------*
Static Function Ae100UnLock()
*---------------------------*
Local lRet:=.t.
Local j:=0
Local aAlias:={}
Local nOldArea := Select()

Begin Sequence

   aAlias := {"EE9","EEM","EEB","EEJ","EEK","EET","EEN","EEO","EEX","EEZ","EES",;
              "EX0","EX1","EX2","EX9","EXA","EXB","EER","EEU","EXI","EXG","EEQ","EE7","EE8","EXL","EXM","EXK"}

   For j:=1 To Len(aAlias)
      If Select(aAlias[j]) > 0
         (aAlias[j])->(MsUnLockAll())
      EndIf
   Next

End Sequence

DbSelectArea(nOldArea)

Return lRet


/*
Funcao      : Ae100AtuDic()
Parametros  : Nenhum.
Retorno     : Nil
Objetivos   : Atualizar dicionário via programa.
Autor       : João Pedro Macimiano Trabbold
Data/Hora   : 20/03/06 - 15:11.
*/
*---------------------------*
Static Function Ae100AtuDic()
*---------------------------*
Local aOrd := SaveOrd("SX3"), cUsado

Begin Sequence
   
   // ** JPM - 20/03/06 - Campo está como não usado no AtuSX.
   SX3->(DbSetOrder(2))
   If SX3->(DbSeek("EE9_AGRE  "))
      cUsado := SX3->X3_USADO
      If SX3->(DbSeek("EE9_AGSUFI") .And. !X3Uso(X3_USADO))
         SX3->(RecLock("SX3",.F.),;
               X3_USADO := cUsado,;
               MsUnlock())
      EndIf
   EndIf
   If SX3->(DbSeek("EYY_NROMEX"))  // GFP - 05/03/2014
      cValid := ""
      cValid += If(!Empty(SX3->X3_VALID), SX3->X3_VALID + " .AND. ","")
      cValid += "AE100CRIT('EYY_NROMEX')"
      If SX3->(RecLock("SX3",.F.))
         SX3->X3_VALID := AllTrim(cValid)
         SX3->(MsUnlock())
      EndIf   
   EndIf
   If SX3->(DbSeek("EYY_DTMEX"))  // GFP - 05/03/2014
      cValid := ""
      cValid += If(!Empty(SX3->X3_VALID), SX3->X3_VALID + " .AND. ","")
      cValid += "AE100CRIT('EYY_DTMEX')"
      If SX3->(RecLock("SX3",.F.))
         SX3->X3_VALID := AllTrim(cValid)
         SX3->(MsUnlock())
      EndIf   
   EndIf
End Sequence

RestOrd(aOrd,.T.)

Return Nil

/*
Funcao      : AE100EstCon()
Parametros  : cTipo = Tipo de estorno.
Retorno     : lRet = True se conseguir estornar todos os eventos
Objetivos   : Tratamento do estorno dos eventos contábeis na integração com SIGAECO.
Autor       : Alessandro Alves Ferreira
Data/Hora   : 09/01/08
Observação  : No Estorno de NF, assume que esteja posicionado o EEM.
*/
*--------------------------------*
Function AE100EstCon(cTipo,cProcesso)
*--------------------------------*
Local lTem101 := .F.
Local cFilECF := xFilial("ECF")
Local cEveUsuario := GetMv("MV_ECO0003",,"") //Eventos de Usuário para estorno contábil.

Private cEventos:= ""
Private lRet    := .T.
Private bCond

If ECF->(FieldPos("ECF_TPMODU")) > 0
   cTPMODU:='EXPORT'
   bTPMODUECF := {|| ECF->ECF_TPMODU = 'EXPORT' }
Else
   cTPMODU:="" 
   bTPMODUECF := {|| .T. }
EndIf

Default cProcesso := EEC->EEC_PREEMB

Begin Sequence

If cTipo == "ALTERA_DTEMBA"
   cEventos := "101/"+; //Parcela de Invoice a Receber
               "582/"+; //V.C. Invoice(Taxa Subiu)
               "583/"+; //V.C. Invoice(Taxa Desceu)
               "102/"+; //Frete Após o Embarque
               "103/"+; //Seguro após o Embarque
               "120/"+; //Comissão a Remeter após o Embarque
               "121/"+; //Comissão Conta Gráfica após o Embarque
               "122/"+; //Comissão a Deduzir da Fatura após o Embarque
               "127/"+; //Despesas Internas após o Embarque
               "129/"+; //Invoice a Pagar Back To Back
               "570/"+; //V.C. Frete (Taxa Subiu) após Embarque
               "571/"+; //V.C. Frete (Taxa Desceu) após Embarque
               "572/"+; //V.C. Seguro (Taxa Subiu) após Embarque
               "573/"+; //V.C. Seguro (Taxa Desceu) após Embarque
               "574/"+; //V.C. Comissão a Remeter (Taxa Subiu) após o Embarque
               "575/"+; //V.C. Comissão a Remeter (Taxa Desceu) após o Embarque
               "576/"+; //V.C. Comissão Conta Gráfica (Taxa Subiu) após o Embarque
               "577/"+; //V.C. Comissão Conta Gráfica (Taxa Desceu) após o Embarque
               "578/"+; //V.C. Comissão A Deduzir da Fatura (Taxa Subiu) após o Embarque
               "579/"+; //V.C. Comissão A Deduzir da Fatura (Taxa Desceu) após o Embarque
               "542/"+; //V.C. Outras Despesas (Taxa Subiu) após o Embarque
               "543"    //V.C. Outras Despesas (Taxa Desceu) após o Embarque
   
   bCond := {|| ECF->ECF_ID_CAM $ cEventos }
   
   ECF->(dbSetOrder(9))
   ECF->(dbSeek(cFilECF+cTPMODU+"EX"+cProcesso))
   Do While ECF->( !EoF() .AND. ECF_FILIAL == cFilECF .AND. ECF_ORIGEM == "EX" .AND.;
                    ECF_PREEMB == cProcesso .AND. Eval(bTPMODUECF) )
      
      If ECF->ECF_ID_CAM = '101'
         lTem101:=.T.
      EndIf
      
      ECF->(dbSkip())
   EndDo

   If lTem101 .and. MONTH(M->EEC_DTEMBA) == MONTH(EEC->EEC_DTEMBA) .AND. YEAR(M->EEC_DTEMBA) == YEAR(EEC->EEC_DTEMBA) 
      //Não temos tratamento para recalcular variação câmbial de processo com data de embarque alterada para o mesmo mês
      MsgInfo(STR0232) //STR0232	'Ajuste o sistema contábil em relação a este processo...'
      Break
   ElseIf lTem101
      ECG->(dbSetOrder(4))
      If ECG->(dbSeek(xFilial("ECG")+'EXPORT'+'EX'+cProcesso))
         ECG->(RecLock("ECG",.F.))
         ECG->(dbDelete())
         ECG->(MSUnlock())
      EndIf
   EndIf
                     
ElseIf cTipo == "ESTORNA_NF" .OR. cTipo == "ELIMINA_EMBARQUE"

   cEventos := "104/"+;  //Frete Após a NF
               "105/"+;  //Seguro após a NF
               "107/"+;  //NF
               "123/"+;  //Comissão A Remeter após a NF
               "124/"+;  //Comissão Conta Gráfica após a NF
               "125/"+;  //Comissão A Deduzir da Fatura após a NF
               "126/"+;  //Despesas Internas após NF
               "530/"+;  //V.C. Frete (Taxa Subiu) após a NF
               "531/"+;  //V.C. Frete (Taxa Desceu) após a NF
               "532/"+;  //V.C. Seguro (Taxa Subiu) após a NF
               "533/"+;  //V.C. Seguro (Taxa Desceu) após a NF
               "534/"+;  //V.C. Comissão A Remeter (Taxa Subiu) após a NF
               "535/"+;  //V.C. Comissão A Remeter (Taxa Desceu) após a NF
               "536/"+;  //V.C. Comissão Conta Gráfica (Taxa Subiu) após a NF
               "537/"+;  //V.C. Comissão Conta Gráfica (Taxa Desceu) após a NF
               "538/"+;  //V.C. Comissão A Deduzir da Fatura (Taxa Subiu) após a NF
               "539/"+;  //V.C. Comissão A Deduzir da Fatura  (Taxa Desceu) após a NF
               "540/"+;  //V.C. Outras Despesas (Taxa Subiu) após NF
               "541/"+;  //V.C. Outras Despesas (Taxa Desceu) após NF
               "580/"+;  //V.C. NF (Taxa Subiu)
               "581"     //V.C. NF (Taxa Desceu)
   
   If cTipo == "ESTORNA_NF"
      bCond := {|| ECF->ECF_NRNF == EEM->EEM_NRNF .AND. ECF->ECF_ID_CAM $ cEventos }
   Else
      bCond := {|| ECF->ECF_ID_CAM $ cEventos }   
   EndIf
EndIf

If !Empty(cEveUsuario)
   cEventos += "/" + cEveUsuario
EndIf

cEstornados := ""

If(ExistBlock("EECAE100"),ExecBlock("EECAE100",.F.,.F.,"ANTES_ESTORNOS_CONTABEIS"),)

//Code-block pra fazer o loop nos registros do contabil
bExec   := {|cOrigem| ECF->( dbSetOrder(9),;
                             dbSeek(cFilECF+cTPMODU+cOrigem+cProcesso),;
                             dbEval(bDo,bFor,bWhile) ) }

//Verifica existência de outros eventos no contábil
If cTipo == "ELIMINA_EMBARQUE"
   dbSelectArea("ECF")
   ECF->(dbSetOrder(9))
   
   //Adiciona na string os eventos que já possuem lançamentos de estorno
   bDo    := {|| cEstornados += ECF->ECF_LINK+"/" }
   bFor   := {|| ECF->ECF_ID_CAM == "999" .AND. !(ECF->ECF_ID_CAM $ cEstornados)}
   bWhile := {|| ECF->( !EoF() .AND. ECF_FILIAL == cFilECF .AND. ECF_PREEMB == cProcesso )}
   
   Eval(bExec,"EX")
   Eval(bExec,"CO")
   Eval(bExec,"  ")
   
   cRestante := ""
   
   //Adiciona na string os eventos que não estão sendo tratados no estorno
   bDo := {|| cRestante += STR0125+ECF->ECF_ID_CAM+Chr(13)+Chr(10) }
   bFor:= {|| ECF->(ECF_NR_CON != "9999" .AND. ECF_NR_CON != "0000" .AND. !Empty(ECF_NR_CON) .AND. Empty(ECF_CONTRA) .AND.;
                    !(ECF_ID_CAM $ cRestante+cEstornados+cEventos)) }
   
   Eval(bExec,"EX")
   Eval(bExec,"CO")
   Eval(bExec,"  ")
   
   If !Empty(cRestante)
      lRet:= MsgYesNo(STR0126+; //"Existem eventos contábeis que não possuem tratamento para estorno automático:"
                      Chr(13)+Chr(10)+;
                      Chr(13)+Chr(10)+;
                      cRestante+;
                      Chr(13)+Chr(10)+;
                      STR0127)  //"Deseja continuar com a operação de estorno do embarque (podem ficar pendências para estorno manual na contabilidade)?"
      If !lRet
         BREAK
      EndIf
   EndIf
   
EndIf

//Executa o estorno dos eventos
bDo    := {|| ECF->( AE100EstEvC() ) }
bFor   := bCond
bWhile := {|| ECF->( !EoF() .AND. ECF_FILIAL == cFilECF .AND. ECF_PREEMB == cProcesso )}

Eval(bExec,"EX")
Eval(bExec,"CO")
Eval(bExec,"  ")

End Sequence

Return lRet

/*
Funcao      : AE100EstEvC()
Parametros  : Nenhum
Retorno     : .T.
Objetivos   : Gravação do evento de estorno dos eventos contábeis na integração com SIGAECO.
Autor       : Alessandro Alves Ferreira
Data/Hora   : 09/01/08
*/
*-----------*
Static Function AE100EstEvC()
*-----------*

//Gravação do evento na tabela de estorno contabil
ECE->(RecLock("ECE",.T.))
ECE->ECE_FILIAL := ECF->ECF_FILIAL
ECE->ECE_HAWB   := ECF->ECF_HAWB
ECE->ECE_PREEMB := ECF->ECF_PREEMB
ECE->ECE_INVOIC := ECF->ECF_INVOIC
ECE->ECE_DI_NUM := ECF->ECF_DI_NUM
ECE->ECE_DT_LAN := ECF->ECF_DTCONT				  
ECE->ECE_CTA_DB := ECF->ECF_CTA_DB
ECE->ECE_CTA_CR := ECF->ECF_CTA_CR
ECE->ECE_VALOR  := ECF->ECF_VALOR
ECE->ECE_IDENTC := ECF->ECF_IDENTC
ECE->ECE_HOUSE  := ECF->ECF_HAWB
ECE->ECE_ID_CAM := "999"            // Grava evento contabil de estorno 999
ECE->ECE_LINK   := ECF->ECF_LINK

// ** AAF 27/04/07 - Gravação das contas de estorno
If EC6->( FieldPos("EC6_CDEST") > 0 .AND. FieldPos("EC6_CREST") > 0 ) 
   EC6->(dbSeek(xFilial("EC6")+ECF->ECF_TPMODU+ECF->ECF_ID_CAM+ECF->ECF_IDENTC))
   ECE->ECE_CDBEST := EC6->EC6_CDEST
   ECE->ECE_CCREST := EC6->EC6_CREST
EndIf
// ** 

/** AAF 27/04/07 - Evento de estorno ainda não foi contabilizado.
ECE->ECE_NR_CON := ECF->ECF_NR_CON 
**/

ECE->ECE_DT_EST := Date()
ECE->ECE_MOE_FO := ECF->ECF_MOEDA
ECE->ECE_FORN   := ECF->ECF_FORN
ECE->ECE_SEQ    := ECF->ECF_SEQ
ECE->ECE_TPMODU := ECF->ECF_TPMODU
ECE->ECE_TX_ANT := ECF->ECF_PARIDA
ECE->ECE_TX_ATU := ECF->ECF_FLUTUA
ECE->(MSUnlock())

//Exclusão do evento contábil
ECF->(RecLock("ECF",.F.))
ECF->(dbDelete())
ECF->(MSUnlock())

Return .T.
/*
Funcao      : AeFatSaldo()
Parametros  : cPedido,cSequencia 
Retorno     : Lógico .f. ou .t.
Objetivos   : Verifica se existe saldo do item no pedido de venda no faturamento
Autor       : Tiago Luiz Mendonça
Data/Hora   : 31/01/2008
Obs.        : 11:40
*/

Static Function AeFatSaldo(cPedido,cSequencia)

Local lRet:=.F.
Local aOrd:= SaveOrd({"EE7","EE8","SC6","SC9"})
Local nTotal:=0

EE7->(DBSETORDER(1))
EE7->(DBSEEK(XFILIAL("EE7")+cPedido))
IF EE7->(FIELDPOS("EE7_GPV")) == 0 .OR. EE7->EE7_GPV $ cSIM
   If EE8->(Dbseek(xFilial()+cPedido+cSequencia))
      SC6->(dbSetOrder(1))       
      IF SC6->(dbSeek(xFilial()+AvKey(EE7->EE7_PEDFAT,"C6_NUM")+AvKey(EE8->EE8_FATIT,"C6_ITEM")))  
         SC9->(dbSetOrder(1))
         IF SC9->(dbSeek(xFilial()+AvKey(SC6->C6_NUM,"C9_PEDIDO")+AvKey(SC6->C6_ITEM,"C9_ITEM")))
            Do While SC9->( !EOF() .And. SC9->C9_PEDIDO+SC9->C9_ITEM == SC6->C6_NUM+SC6->C6_ITEM )
               nTotal+= SC9->C9_QTDLIB
               SC9->(DbSkip())
            EndDo  
            If (nTotal < SC6->C6_QTDVEN) 
               lRet:=.T.
            EndIf  
         EndIF      
      EndIf        
   EndIf
EndIF

RestOrd(aOrd,.T.)

Return lRet
/*
Funcao      : Ae100Insumos()
Parametros  : Nenhum.
Retorno     : Nil
Objetivos   : Manutenção dos Insumos utilizados no Produto a Exportar.
Autor       : Thiago Rinaldi Pinto
Data/Hora   : 16/02/2009 
*/
*------------------------------------------*
Static Function AE100Insumos(oObjPai, nPos)
*------------------------------------------* 
Local cOldArea := Select()
Local oDlg, oGetEDG                                           
Local nOpcao := 0 
Local bOk  := {|| nOpcao := 1 , oDlg:End() } 
Local bCancel  := {|| nOpcao := 0 , oDlg:End() } 
Local nVlSCob := 0
Local i
Local aEnchEE9 := {"EE9_SEQEMB","EE9_COD_I","EE9_POSIPI","EE9_ATOCON","EE9_SEQED3"}
Local aAltWorkEDG 
Local cBack1EDG := CriaTrab(,.F.)

Private aTela[0][0],aGets[0],aHeader[0]

aHeader := {{"Insumo"                  ,  "EDG_ITEM"    , AVSX3("EDG_ITEM",6)   , AVSX3("EDG_ITEM",3)   ,0,nil,nil,"C",nil,nil},;
            {"NCM"                     ,  "EDG_NCM"     , AVSX3("EDG_NCM",6)    , AVSX3("EDG_NCM",3)    ,0,nil,nil,"C",nil,nil},;
            {"Unid. Medida"            ,  "EDG_UNID"    , AVSX3("EDG_UNID",6)   , AVSX3("EDG_UNID",3)   ,0,nil,nil,"C",nil,nil},;
            {"Qtde Insumo"             ,  "EDG_QTD"     , AVSX3("EDG_QTD",6)    , AVSX3("EDG_QTD",3)    ,AVSX3("EDG_QTD",4),'EVAL(AVSX3("EDG_QTD",7)   )',nil,"N",nil,nil},;
            {"Preço Unit US$"          ,  "EDG_PRCUNI"  , AVSX3("EDG_PRCUNI",6) , AVSX3("EDG_PRCUNI",3) ,AVSX3("EDG_PRCUNI",4),'EVAL(AVSX3("EDG_PRCUNI",7)   )',nil,"N",nil,nil},;
            {"Vlr Local Embarque US$"  ,  "EDG_VALEMB"  , AVSX3("EDG_VALEMB",6) , AVSX3("EDG_VALEMB",3) ,AVSX3("EDG_VALEMB",4),nil,nil,"N",nil,nil} }
              

If Empty(M->EEC_DTEMBA) //.and. Empty(M->EE9_RE) - nopado por WFS em 23/09/09
   aAltWorkEDG:= {"EDG_QTD","EDG_PRCUNI"}
   aAltWorkEDG:= AddCpoUser(aAltWorkEDG,"EDG","1")
Else
   aAltWorkEDG:= {}
Endif

Begin Sequence

 
   DbSelectArea("WorkEDG")
   COPY TO (cBack1EDG)
   
   WorkEDG->(dbGoTop())
   
   WorkEDG->(DbSetFilter({|| EDG_SEQEMB == WORKIP->EE9_SEQEMB },"EDG_SEQEMB =='"+WORKIP->EE9_SEQEMB+"'"))
   
   WorkEDG->(dbGoTop())

   nOpcao := 0
   
   // FDR - 15/10/10
   aHeader := AddCpoUser(aHeader,"EDG","4")
   
   Define MsDialog oDlg Title STR0233 From 9,0 TO 28,110  Of oObjPai //STR0233	"Manutenção de Insumos"

      aPos := PosDlgUp(oDlg)
      
      oench := Msmget():new("EE9",,3, , , ,aEnchEE9,PosDlgUp(oDlg),{},3,,,,,,,,,.T.)
      oench:obox:align := CONTROL_ALIGN_TOP
      
      aPos := PosDlgDown(oDlg)
      
      WorkEDG->(oGetEDG:=MsGetDb():New( aPos[1], aPos[2], aPos[3], aPos[4], nPos, , , ,.F., aAltWorkEDG, , .T.,,"WorkEDG") )
     
      oGetEDG:oBrowse:BADD := {||.F.}
      oDlg:lMaximized := .T.
      oGetEDG:oBrowse:Refresh()
      oGetEDG:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
   
   Activate MsDialog oDlg On Init EnchoiceBar(oDlg,bOk,bCancel)
   
   If nOpcao == 1
     
      WorkEDG->(DbGotop())
      
      While !WorkEDG->(EOF())
       
         WorkEDG->(RecLock("WorkEDG",.F.))
         WorkEDG->EDG_VALEMB:= (WorkEDG->EDG_QTD * WorkEDG->EDG_PRCUNI)
         WorkEDG->(MsUnlock())
         
         nVlSCob+= WorkEDG->EDG_VALEMB
   
         WorkEDG->(DbSkip())
   
      Enddo
   
     
      M->EE9_VLSCOB:= nVlSCob
     
      
      nVlSCob:= 0
   
   Elseif nOpcao == 0
                     
      dbSelectArea("WorkEDG")
      Zap
      Append From (cBack1EDG)
      WorkEDG->(DbGoTop())
   
   Endif 
   
   WorkEDG->(dbclearfilter())

End Sequence

dbselectarea(cOldArea)
 
SetDlg(oObjPai)  //Seta o foco na dialog dos itens.

Return nil

/*
Funcao      : Ae100GrvInsumos()
Parametros  : Nenhum.
Retorno     : Nil
Objetivos   : Gravação dos Insumos utilizados no Produto Exportado.
Autor       : Thiago Rinaldi Pinto
Data/Hora   : 17/02/2009 
*/
*---------------------------------*
Static Function AE100GrvInsumos()
*---------------------------------*
Local lRet:= .T.
Local i 
Local lSeek := .F. 

Begin Sequence

   If Select("WorkEDG") == 0
      Break
   EndIf
   
   For i := 1 To Len(aDelEDG)
      EDG->(dbGoTo(aDelEDG[i]))
      EDG->(RecLock("EDG",.F.))
      EDG->(dbDelete())
      EDG->(MsUnlock())
   Next
   
   WorkEDG->(DbGoTop())
   While WorkEDG->(!Eof())
      If WorkEDG->EDG_RECNO > 0
         EDG->(dbGoTo(WorkEDG->EDG_RECNO))
      Endif
      If WorkEDG->EDG_FLAG
         //AOM - 15/07/2010 - Adicionado o codigo do Item "WorkEDG->EDG_ITEM" no indice para que seja gravado todos os insumos
         lSeek := WorkEDG->EDG_RECNO == 0 .AND. !dbSeek(xFilial("EDG")+M->EEC_PREEMB+WorkEDG->EDG_SEQEMB+WorkEDG->EDG_ITEM) 
         If EDG->(RecLock("EDG", lSeek ))
            AvReplace("WorkEDG","EDG")
            EDG->EDG_FILIAL := xFilial("EDG")
            EDG->EDG_PREEMB := M->EEC_PREEMB
         EDG->(MsUnlock())
         EndIf
      Else
         WorkEDG->(DbSkip())
         Loop
      Endif
      
      WorkEDG->(DbSkip())
   EndDo
   
End Sequence

Return lRet   

/*
Função     : AE100LoadEDG
Parâmetros : Nenhum
Retorno    : lRet = .T. ou .F.
Objetivos  : Gravação da WorkEDG com os dados da tabela EDG
Autor      : Thiago Rinaldi Pinto 
Data/Hora  : 17/02/2009 
*/
*---------------------*
Function AE100LoadEDG()
*---------------------*
Local lRet := .T.

Begin Sequence

   If Select("WorkEDG") == 0
      Break
   EndIf
   
   aDelEdg := {}

   EDG->(DbSetOrder(1))
   If EDG->(DbSeek(xFilial("EDG")+M->EEC_PREEMB))
      While EDG->(!EOF()) .and. EDG->(EDG_FILIAL + EDG_PREEMB) == xFilial("EDG")+M->EEC_PREEMB
        
         WorkEDG->(DbAppend())
                               
         AvReplace("EDG", "WorkEDG")
         WorkEDG->EDG_RECNO := EDG->(RecNo())
         WorkEDG->EDG_FLAG  := .T.
            
         EDG->(DbSkip())
      
      EndDo
   Endif  
End Sequence

Return lRet  

/*
Função     : VldOpeAE100
Parâmetros : cParam - informa o trecho que será feito o tratamento de operação especial
Retorno    : lRet = .T. ou .F.
Objetivos  : Efetuar os tratamentos de operações especiais
Autor      : Allan Oliveira Monteiro 
Data/Hora  : 27/04/2011 
*/
*---------------------------*
Function VldOpeAE100(cParam)
*---------------------------*
Local lRet := .T. , lSeek := .F. 

Begin Sequence 

   If !AvFlags("OPERACAO_ESPECIAL")
      Break
   EndIf
        

   DO CASE
   
      CASE cParam == "EXC_EMB"
         
         EE9->(DbSetOrder(3))//EE9_FILIAL + EE9_SEQEMB
         WorkIp->(DbGoTop())
            
         DO WHILE WorkIp->(!EOF())
             
            lSeek := EE9->(DbSeek(xFilial("EE9") + WorkIp->EE9_PREEMB + WorkIp->EE9_SEQEMB ))
            If lSeek .And. !Empty(EE9->EE9_CODOPE)
               If !oOperacao:InitOperacao(EE9->EE9_CODOPE, "EE9", {{"EE9","EE9"},{"EEC","EEC"}},.F.,.T.,cParam)//Estorno
                  lRet:= .F.
                  Break
               EndIf
            EndIf
               
         WorkIp->(DbSkip())
         ENDDO
            
            
      CASE cParam == "DESMARC_IT"
      
         
         If !Empty(WorkIP->WP_FLAG) .And. !Empty(WorkIP->EE9_CODOPE)
            If !oOperacao:InitOperacao(WorkIP->EE9_CODOPE, "EE9", {{"EE9","WorkIP"},{"EEC","M"}},.F.,.T.,cParam)//Estorno
               lRet:= .F.
               Break
            EndIf
         EndIf
         
         
      CASE cParam == "MARC_ITS_EMB"
      
         If Empty(WorkIP->WP_FLAG) .And. !Empty(M->EE9_CODOPE)
            If !oOperacao:InitOperacao(M->EE9_CODOPE, "EE9", {{"EE9","M"},{"EEC","M"}},.T.,.T.,cParam)//Inclusão
               lRet:= .F.
               Break
            EndIf
         EndIf
         
   
   ENDCASE

End Sequence

Return lRet  

/*
Função      : FilterX3Brw(cAlias, oDlg, cFilter, lSetFilter)
Parametros  : cAlias - Work onde o filtro será aplicado.
              oDlg - Tela onde a interface será inserida.
              cFilter - Filtro atual.
              lSetFilter - Indica se o filtro será aplicado na tabela.
Retorno     : cFilter - Filtro montado pelo usuário.
Objetivos   : Exibir tela para montagem de filtro.
Autor       : Tamires Daglio Ferreira
Data/Hora   : 16/03/11
*/
Static Function FilterX3Brw(cAlias, oDlg, cPedido)
Local nInc, aCampos := {}, cCampo
Local cFiltroBase := 'EE9_PEDIDO == "' + cPedido + '" '
Local cExpFiltro := ""

   // *** Define os campos que serão exibidos no filtro
   For nInc := 1 To Len(aItemEnchoice)
      cCampo := aItemEnchoice[nInc]
      aAdd(aCampos, {cCampo, AvSx3(cCampo, AV_TITULO), .T., StrZero(nInc, 2), AvSx3(cCampo, AV_TAMANHO), "", AvSx3(cCampo, AV_TIPO), AvSx3(cCampo, AV_DECIMAL) })
   Next
   // ***

   // *** Exibe a tela de filtro
   (cAlias)->(DbClearFilter())
   cExpFiltro := BuildExpr(cAlias, oDlg, cUserFiltroEE9, , , , , , , ,aCampos)
   cUserFiltroEE9 := cExpFiltro
   // ***
   
   // *** Aplica o filtro
   (cAlias)->(DbClearFilter())
   cFiltro := cFiltroBase + If(Empty(cExpFiltro), "", ".And. " + cExpFiltro)
   (cAlias)->(DbSetFilter(&("{|| " + cFiltro + "}"), cFiltro))
   (cAlias)->(DbGoTop())
   // ***


Return cFiltro

Static Function EDadosEYG(o)
o:TableStruct('EYG',{'EYG_CODCON','EYG_DESCON','EYG_COMCON','EYG_ALTCON'},1)
o:TableData('EYG',{'22B0','20 Bulk                                                     ',              20,              8.5},,.F.)
o:TableData('EYG',{'22P3','20 Collapsible Flat Rack                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'22P1','20 Flat Rack                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'2510','20 HIGH CUBE                                                ',              20,              9.5},,.F.)
o:TableData('EYG',{'22UP','20 Hard Top                                                 ',              20,              8.5},,.F.)
o:TableData('EYG',{'25GP','20 High Cube                                                ',              20,              9.6},,.F.)
o:TableData('EYG',{'22H0','20 Insulated (Conair)                                       ',              20,              8.5},,.F.)
o:TableData('EYG',{'2551','20 OPEN TOP HIGHCUBE                                        ',              20,              9.5},,.F.)
o:TableData('EYG',{'22U1','20 Open Top                                                 ',              20,              8.5},,.F.)
o:TableData('EYG',{'29P0','20 Platform                                                 ',              20,              1},,.F.)
o:TableData('EYG',{'22R1','20 Reefer                                                   ',              20,              8.5},,.F.)
o:TableData('EYG',{'22G0','20 Standard Dry                                             ',              20,              8.5},,.F.)
o:TableData('EYG',{'22T0','20 Tank                                                     ',              20,              8.5},,.F.)
o:TableData('EYG',{'22VH','20 Ventilated                                               ',              20,              8.5},,.F.)
o:TableData('EYG',{'42P3','40 Collapsible Flat Rack                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42P1','40 Flat Rack                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'4563','40 Flat Rack                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'4205','40 General Purpose (Hanging Garments)                       ',              40,              8.5},,.F.)
o:TableData('EYG',{'4534','40 HIGHCUBE INTEGRATED REEFER                               ',              40,              9.5},,.F.)
o:TableData('EYG',{'45G0','40 High Cube                                                ',              40,              9.5},,.F.)
o:TableData('EYG',{'45GP','40 High Cube                                                ',              40,              9.5},,.F.)
o:TableData('EYG',{'45U6','40 High Cube Hard Top                                       ',              40,              9.5},,.F.)
o:TableData('EYG',{'45UP','40 High Cube Hard Top                                       ',              40,              9.5},,.F.)
o:TableData('EYG',{'42H0','40 Insulated (Conair)                                       ',              40,              8.5},,.F.)
o:TableData('EYG',{'45U0','40 OPENTOP HIGH CUBE                                        ',              40,              9.6},,.F.)
o:TableData('EYG',{'49P0','40 Platform                                                 ',              40,              4},,.F.)
o:TableData('EYG',{'42R1','40 Reefer                                                   ',              40,              8.5},,.F.)
o:TableData('EYG',{'45R1','40 Reefer High Cube                                         ',              40,              9.5},,.F.)
o:TableData('EYG',{'42G0','40 Standard Dry                                             ',              40,              8.5},,.F.)
o:TableData('EYG',{'42VH','40 Ventilated                                               ',              40,              8.5},,.F.)
o:TableData('EYG',{'L5G1','45 High Cube                                                ',              45,              9},,.F.)
o:TableData('EYG',{'L5R1','45 Reefer High Cube                                         ',              45,              9.5},,.F.)
o:TableData('EYG',{'2994','Air/Surface                                                 ',              20,              4},,.F.)
o:TableData('EYG',{'4599','Air/Surface                                                 ',              40,              9},,.F.)
o:TableData('EYG',{'4595','Air/Surface                                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'4699','Air/Surface                                                 ',              40,              4.25},,.F.)
o:TableData('EYG',{'8599','Air/Surface                                                 ',              35,              8.5},,.F.)
o:TableData('EYG',{'9998','Air/Surface                                                 ',              40,              4},,.F.)
o:TableData('EYG',{'4096','Air/Surface                                                 ',              40,              8},,.F.)
o:TableData('EYG',{'2299','Air/Surface                                                 ',              20,              8.5},,.F.)
o:TableData('EYG',{'9999','Air/Surface                                                 ',              40,              4},,.F.)
o:TableData('EYG',{'9995','Air/Surface                                                 ',              40,              4},,.F.)
o:TableData('EYG',{'4994','Air/Surface                                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'4326','Automobile Carrier                                          ',              40,              8.5},,.F.)
o:TableData('EYG',{'4426','Automobile Carrier                                          ',              40,              9},,.F.)
o:TableData('EYG',{'4226','Automobile Carrier                                          ',              40,              8.5},,.F.)
o:TableData('EYG',{'4026','Automobile Carrier                                          ',              40,              8},,.F.)
o:TableData('EYG',{'4126','Automobile Carrier                                          ',              40,              8},,.F.)
o:TableData('EYG',{'28U1','BIN HALF HEIGHT (OPEN TOP)                                  ',              20,              4.25},,.F.)
o:TableData('EYG',{'22V0','Closed Vented                                               ',              20,              8.5},,.F.)
o:TableData('EYG',{'22V2','Closed Vented                                               ',              20,              8.5},,.F.)
o:TableData('EYG',{'22V4','Closed Vented                                               ',              20,              8.5},,.F.)
o:TableData('EYG',{'20VH','Closed Vented                                               ',              20,              8},,.F.)
o:TableData('EYG',{'20V4','Closed Vented                                               ',              20,              8},,.F.)
o:TableData('EYG',{'20V2','Closed Vented                                               ',              20,              8},,.F.)
o:TableData('EYG',{'20V0','Closed Vented                                               ',              20,              8},,.F.)
o:TableData('EYG',{'2011','Closed Vented                                               ',              20,              8},,.F.)
o:TableData('EYG',{'2010','Closed Vented                                               ',              20,              8},,.F.)
o:TableData('EYG',{'4311','Closed Vented                                               ',              40,              8.5},,.F.)
o:TableData('EYG',{'42V4','Closed Vented                                               ',              40,              8.5},,.F.)
o:TableData('EYG',{'4211','Closed Vented                                               ',              40,              8.5},,.F.)
o:TableData('EYG',{'4210','Closed Vented                                               ',              40,              8.5},,.F.)
o:TableData('EYG',{'40VH','Closed Vented                                               ',              40,              8},,.F.)
o:TableData('EYG',{'40V4','Closed Vented                                               ',              40,              8},,.F.)
o:TableData('EYG',{'40V2','Closed Vented                                               ',              40,              8},,.F.)
o:TableData('EYG',{'40V0','Closed Vented                                               ',              40,              8},,.F.)
o:TableData('EYG',{'4011','Closed Vented                                               ',              40,              8},,.F.)
o:TableData('EYG',{'4010','Closed Vented                                               ',              40,              8},,.F.)
o:TableData('EYG',{'2211','Closed Vented                                               ',              20,              8.5},,.F.)
o:TableData('EYG',{'42V2','Closed Vented                                               ',              40,              8.5},,.F.)
o:TableData('EYG',{'42V0','Closed Vented                                               ',              40,              8.5},,.F.)
o:TableData('EYG',{'4315','Closed Ventilated                                           ',              40,              8.5},,.F.)
o:TableData('EYG',{'2013','Closed Ventilated                                           ',              20,              8},,.F.)
o:TableData('EYG',{'2215','Closed Ventilated                                           ',              20,              8.5},,.F.)
o:TableData('EYG',{'4215','Closed Ventilated                                           ',              40,              8.5},,.F.)
o:TableData('EYG',{'4015','Closed Ventilated                                           ',              40,              8},,.F.)
o:TableData('EYG',{'2217','Closed Ventilated                                           ',              20,              8.5},,.F.)
o:TableData('EYG',{'2216','Closed Ventilated                                           ',              20,              8.5},,.F.)
o:TableData('EYG',{'2117','Closed Ventilated                                           ',              20,              8},,.F.)
o:TableData('EYG',{'2113','Closed Ventilated                                           ',              20,              8},,.F.)
o:TableData('EYG',{'2017','Closed Ventilated                                           ',              20,              8},,.F.)
o:TableData('EYG',{'2015','Closed Ventilated                                           ',              20,              8},,.F.)
o:TableData('EYG',{'30G0','DRY CARGO/GENERAL PURPOSE                                   ',              30,              8},,.F.)
o:TableData('EYG',{'10G0','DRY CARGO/GENERAL PURPOSE                                   ',              10,              8},,.F.)
o:TableData('EYG',{'12G0','DRY CARGO/GENERAL PURPOSE                                   ',              10,              8.5},,.F.)
o:TableData('EYG',{'32G0','DRY CARGO/GENERAL PURPOSE                                   ',              30,              8.5},,.F.)
o:TableData('EYG',{'4319','DV Closed containers Ventilated, Spare                      ',              40,              8.5},,.F.)
o:TableData('EYG',{'2219','DV Closed containers Ventilated, Spare                      ',              20,              8.5},,.F.)
o:TableData('EYG',{'22B1','Dry Bulk                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'22B3','Dry Bulk                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'22B4','Dry Bulk                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'22B5','Dry Bulk                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'22B6','Dry Bulk                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'22BK','Dry Bulk                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'40B3','Dry Bulk                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40B1','Dry Bulk                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40B0','Dry Bulk                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4080','Dry Bulk                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'2281','Dry Bulk                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2280','Dry Bulk                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'20BU','Dry Bulk                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20BK','Dry Bulk                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20B6','Dry Bulk                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'42BU','Dry Bulk                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42BK','Dry Bulk                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42B6','Dry Bulk                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42B5','Dry Bulk                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42B4','Dry Bulk                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42B3','Dry Bulk                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42B1','Dry Bulk                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42B0','Dry Bulk                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'4280','Dry Bulk                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'40BU','Dry Bulk                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40BK','Dry Bulk                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40B6','Dry Bulk                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40B5','Dry Bulk                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40B4','Dry Bulk                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'22BU','Dry Bulk                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'20B5','Dry Bulk                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20B4','Dry Bulk                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20B3','Dry Bulk                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20B1','Dry Bulk                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20B0','Dry Bulk                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'2080','Dry Bulk                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'4886','Dry Bulk                                                    ',              40,              4.25},,.F.)
o:TableData('EYG',{'4380','Dry Bulk                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'45P3','FOLDING COMPLETE END STRUCTURE (PLATFORM)                   ',              40,              9.5},,.F.)
o:TableData('EYG',{'45PC','FOLDING COMPLETE END STRUCTURE (PLATFORM)                   ',              40,              9.5},,.F.)
o:TableData('EYG',{'4361','Flat                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'4363','Flat                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'2160','Flat                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2063','Flat                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2260','Flat                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'2263','Flat                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'4260','Flat                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'4360','Flat                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'4263','Flat                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'4060','Flat                                                        ',              40,              8},,.F.)
o:TableData('EYG',{'2261','Flat                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'4999','GOOSENECK CHASSIS                                           ',              40,             0},,.F.)
o:TableData('EYG',{'42G4','General Purose (Hanging Garments)                           ',              40,              8.5},,.F.)
o:TableData('EYG',{'4312','General Purpose (Hanging Garments)                          ',              40,              8.5},,.F.)
o:TableData('EYG',{'2212','General Purpose (Hanging Garments)                          ',              20,              8.5},,.F.)
o:TableData('EYG',{'48UI','HALF HEIGHT (OPEN TOP)                                      ',              40,              4.25},,.F.)
o:TableData('EYG',{'2870','HALF HEIGHT THERMAL TANK                                    ',              20,             0},,.F.)
o:TableData('EYG',{'4651','HALF HIGH                                                   ',              40,             0},,.F.)
o:TableData('EYG',{'2851','HALF OPEN TOP                                               ',              20,             0},,.F.)
o:TableData('EYG',{'2410','HIGH CUBE                                                   ',              20,              9.5},,.F.)
o:TableData('EYG',{'4410','HIGH CUBE                                                   ',              40,              9.5},,.F.)
o:TableData('EYG',{'4514','HIGH CUBE                                                   ',              40,              9.5},,.F.)
o:TableData('EYG',{'L0GP','HL: OPENING(S) AT ONE END OR BOTH ENDS                      ',              45,              8},,.F.)
o:TableData('EYG',{'2224','Insulated                                                   ',              20,              8.5},,.F.)
o:TableData('EYG',{'4224','Insulated                                                   ',              40,              8.5},,.F.)
o:TableData('EYG',{'4325','Livestock Carrier                                           ',              40,              8.5},,.F.)
o:TableData('EYG',{'4225','Livestock Carrier                                           ',              40,              8.5},,.F.)
o:TableData('EYG',{'4025','Livestock Carrier                                           ',              40,              8},,.F.)
o:TableData('EYG',{'2125','Livestock Carrier                                           ',              20,              8},,.F.)
o:TableData('EYG',{'2225','Livestock Carrier                                           ',              20,              8.5},,.F.)
o:TableData('EYG',{'2025','Livestock Carrier                                           ',              20,              8},,.F.)
o:TableData('EYG',{'4551','OPEN TOP HIGHCUBE                                           ',              40,              9.5},,.F.)
o:TableData('EYG',{'M2G0','OPENING(S) AT ONE END OR BOTH ENDS                          ',              48,              8.5},,.F.)
o:TableData('EYG',{'4CG0','OPENING(S) AT ONE OR BOTH ENDS                              ',              40,              8.5},,.F.)
o:TableData('EYG',{'4CGP','OPENING(S) AT ONE OR BOTH ENDS                              ',              40,              8.5},,.F.)
o:TableData('EYG',{'28U2','OPENING(S) AT ONE OR BOTH ENDS, PLUS REMV TOP MEMB          ',              20,              8.5},,.F.)
o:TableData('EYG',{'28UT','OPENING(S) AT ONE OR BOTH ENDS, PLUS REMV TOP MEMB          ',              20,              8.5},,.F.)
o:TableData('EYG',{'22U2','Open Top                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'22U3','Open Top                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'22U4','Open Top                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2053','Open Top                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'2052','Open Top                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'2051','Open Top                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'2050','Open Top                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'4750','Open Top                                                    ',              40,              4.25},,.F.)
o:TableData('EYG',{'4650','Open Top                                                    ',              40,              4.25},,.F.)
o:TableData('EYG',{'4351','Open Top                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'4350','Open Top                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42U5','Open Top                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42U4','Open Top                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42U3','Open Top                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42U2','Open Top                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'2650','Open Top                                                    ',             0,              4.25},,.F.)
o:TableData('EYG',{'2253','Open Top                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2252','Open Top                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2251','Open Top                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2250','Open Top                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2150','Open Top                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20UT','Open Top                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20U5','Open Top                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20U4','Open Top                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20U3','Open Top                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'40U2','Open Top                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40U1','Open Top                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40U0','Open Top                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4053','Open Top                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4052','Open Top                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4051','Open Top                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4050','Open Top                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'22U0','Open Top                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2259','Open Top                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'22UT','Open Top                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'42UT','Open Top                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42U0','Open Top                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42P6','Open Top                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'4253','Open Top                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'4252','Open Top                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'4251','Open Top                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'4250','Open Top                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'40UT','Open Top                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40U5','Open Top                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40U4','Open Top                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40U3','Open Top                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'20U2','Open Top                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20U1','Open Top                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20U0','Open Top                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'4751','Open Top                                                    ',              40,              4.25},,.F.)
o:TableData('EYG',{'2750','Open Top                                                    ',              20,              4.25},,.F.)
o:TableData('EYG',{'2651','Open Top                                                    ',              20,              4.25},,.F.)
o:TableData('EYG',{'22U5','Open Top                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'48U0','Open top                                                    ',              40,              4.25},,.F.)
o:TableData('EYG',{'8550','Open top                                                    ',              35,              8.5},,.F.)
o:TableData('EYG',{'48UT','Open top                                                    ',              40,              4.25},,.F.)
o:TableData('EYG',{'B2G1','PASSIVE VENTS AT UPPER PART OF CARGO SPACE                  ',              24,              8.5},,.F.)
o:TableData('EYG',{'4CG1','PASSIVE VENTS AT UPPER PART OF CARGO SPACE                  ',              40,              8.5},,.F.)
o:TableData('EYG',{'29P1','PLATFORM (CONTAINER)                                        ',              20,              4},,.F.)
o:TableData('EYG',{'29PL','PLATFORM (CONTAINER)                                        ',              20,              1},,.F.)
o:TableData('EYG',{'22P7','PLATFORM FIXED                                              ',              20,              8.5},,.F.)
o:TableData('EYG',{'22P2','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2361','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2363','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'4561','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'4560','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'4367','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42P4','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42P2','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'2761','Platform                                                    ',              20,              4.25},,.F.)
o:TableData('EYG',{'2661','Platform                                                    ',              20,              4.25},,.F.)
o:TableData('EYG',{'2367','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2366','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2365','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2364','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2362','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'40P0','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4067','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4066','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4065','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4064','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4063','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4062','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4061','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'2969','Platform                                                    ',              20,              4},,.F.)
o:TableData('EYG',{'42PF','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'49PL','Platform                                                    ',              40,              4},,.F.)
o:TableData('EYG',{'22PC','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'42PC','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'22PF','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'4960','Platform                                                    ',              40,              4},,.F.)
o:TableData('EYG',{'48P0','Platform                                                    ',              40,              4.25},,.F.)
o:TableData('EYG',{'45P8','Platform                                                    ',              40,              9.5},,.F.)
o:TableData('EYG',{'42P0','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'4267','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'4266','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'4265','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'4264','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'4262','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'4261','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'4167','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4166','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4165','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4164','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4163','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4162','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'4161','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40PS','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40PL','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40PF','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40PC','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40P5','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40P4','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40P3','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40P2','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'40P1','Platform                                                    ',              40,              8},,.F.)
o:TableData('EYG',{'2960','Platform                                                    ',              20,              4},,.F.)
o:TableData('EYG',{'2760','Platform                                                    ',              20,              4.25},,.F.)
o:TableData('EYG',{'22P0','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2267','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2266','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2265','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2264','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2262','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2167','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'2166','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'2165','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'2164','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'2163','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'2162','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'2161','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20P2','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20P1','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20P0','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'49PF','Platform                                                    ',              40,              4},,.F.)
o:TableData('EYG',{'49PC','Platform                                                    ',              40,              4},,.F.)
o:TableData('EYG',{'49P5','Platform                                                    ',              40,              4},,.F.)
o:TableData('EYG',{'49P3','Platform                                                    ',              40,              4},,.F.)
o:TableData('EYG',{'49P1','Platform                                                    ',              40,              4},,.F.)
o:TableData('EYG',{'4366','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'20PS','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20PL','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20PF','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20PC','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20P5','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20P4','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'20P3','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'4365','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'4364','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'4362','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42PS','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42PL','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42P9','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42P8','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'42P5','Platform                                                    ',              40,              8.5},,.F.)
o:TableData('EYG',{'2067','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'2066','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'2065','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'2064','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'2062','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'2061','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'2060','Platform                                                    ',              20,              8},,.F.)
o:TableData('EYG',{'48PL','Platform                                                    ',              40,              4.25},,.F.)
o:TableData('EYG',{'48PF','Platform                                                    ',              40,              4.25},,.F.)
o:TableData('EYG',{'48PC','Platform                                                    ',              40,              4.25},,.F.)
o:TableData('EYG',{'48P5','Platform                                                    ',              40,              4.25},,.F.)
o:TableData('EYG',{'48P3','Platform                                                    ',              40,              4.25},,.F.)
o:TableData('EYG',{'48P1','Platform                                                    ',              40,              4.25},,.F.)
o:TableData('EYG',{'4761','Platform                                                    ',              40,              4.25},,.F.)
o:TableData('EYG',{'4661','Platform                                                    ',              40,              4.25},,.F.)
o:TableData('EYG',{'22P4','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'22PL','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'22PS','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'22P9','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'22P8','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'22P5','Platform                                                    ',              20,              8.5},,.F.)
o:TableData('EYG',{'2999','SLIDER CHASSIS                                              ',              20,             0},,.F.)
o:TableData('EYG',{'7999','SLIDER CHASSIS                                              ',              20,             0},,.F.)
o:TableData('EYG',{'22G1','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'24GP','Standard Dry                                                ',              20,              9},,.F.)
o:TableData('EYG',{'24G3','Standard Dry                                                ',              20,              9},,.F.)
o:TableData('EYG',{'24G2','Standard Dry                                                ',              20,              9},,.F.)
o:TableData('EYG',{'24G1','Standard Dry                                                ',              20,              9},,.F.)
o:TableData('EYG',{'24G0','Standard Dry                                                ',              20,              9},,.F.)
o:TableData('EYG',{'2304','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'2303','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'2302','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'2301','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'2300','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'22V3','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'22U6','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'L2GP','Standard Dry                                                ',              45,              8.5},,.F.)
o:TableData('EYG',{'L2G9','Standard Dry                                                ',              45,              8.5},,.F.)
o:TableData('EYG',{'L2G3','Standard Dry                                                ',              45,              8.5},,.F.)
o:TableData('EYG',{'L2G2','Standard Dry                                                ',              45,              8.5},,.F.)
o:TableData('EYG',{'L2G1','Standard Dry                                                ',              45,              8.5},,.F.)
o:TableData('EYG',{'L2G0','Standard Dry                                                ',              45,              8.5},,.F.)
o:TableData('EYG',{'L0G9','Standard Dry                                                ',              45,              8},,.F.)
o:TableData('EYG',{'4511','Standard Dry                                                ',              40,              9.5},,.F.)
o:TableData('EYG',{'4510','Standard Dry                                                ',              40,              9.5},,.F.)
o:TableData('EYG',{'4505','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'4500','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'4400','Standard Dry                                                ',              40,              9},,.F.)
o:TableData('EYG',{'4204','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'4203','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'4202','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'4201','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'4200','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'4104','Standard Dry                                                ',              40,              8},,.F.)
o:TableData('EYG',{'4103','Standard Dry                                                ',              40,              8},,.F.)
o:TableData('EYG',{'4102','Standard Dry                                                ',              40,              8},,.F.)
o:TableData('EYG',{'4101','Standard Dry                                                ',              40,              8},,.F.)
o:TableData('EYG',{'40GP','Standard Dry                                                ',              40,              8},,.F.)
o:TableData('EYG',{'40G3','Standard Dry                                                ',              40,              8},,.F.)
o:TableData('EYG',{'40G2','Standard Dry                                                ',              40,              8},,.F.)
o:TableData('EYG',{'40G1','Standard Dry                                                ',              40,              8},,.F.)
o:TableData('EYG',{'40G0','Standard Dry                                                ',              40,              8},,.F.)
o:TableData('EYG',{'4004','Standard Dry                                                ',              40,              8},,.F.)
o:TableData('EYG',{'4003','Standard Dry                                                ',              40,              8},,.F.)
o:TableData('EYG',{'4002','Standard Dry                                                ',              40,              8},,.F.)
o:TableData('EYG',{'4001','Standard Dry                                                ',              40,              8},,.F.)
o:TableData('EYG',{'4000','Standard Dry                                                ',              40,              8},,.F.)
o:TableData('EYG',{'2213','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'2210','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'2205','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'2204','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'2203','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'2202','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'2201','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'2200','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'2104','Standard Dry                                                ',              20,              8},,.F.)
o:TableData('EYG',{'2103','Standard Dry                                                ',              20,              8},,.F.)
o:TableData('EYG',{'2102','Standard Dry                                                ',              20,              8},,.F.)
o:TableData('EYG',{'2101','Standard Dry                                                ',              20,              8},,.F.)
o:TableData('EYG',{'20GP','Standard Dry                                                ',              20,              8},,.F.)
o:TableData('EYG',{'20G3','Standard Dry                                                ',              20,              8},,.F.)
o:TableData('EYG',{'20G2','Standard Dry                                                ',              20,              8},,.F.)
o:TableData('EYG',{'20G1','Standard Dry                                                ',              20,              8},,.F.)
o:TableData('EYG',{'20G0','Standard Dry                                                ',              20,              8},,.F.)
o:TableData('EYG',{'2004','Standard Dry                                                ',              20,              8},,.F.)
o:TableData('EYG',{'2003','Standard Dry                                                ',              20,              8},,.F.)
o:TableData('EYG',{'2002','Standard Dry                                                ',              20,              8},,.F.)
o:TableData('EYG',{'2001','Standard Dry                                                ',              20,              8},,.F.)
o:TableData('EYG',{'2000','Standard Dry                                                ',              20,              8},,.F.)
o:TableData('EYG',{'1200','Standard Dry                                                ',              10,              8.5},,.F.)
o:TableData('EYG',{'1000','Standard Dry                                                ',              10,              8},,.F.)
o:TableData('EYG',{'L5G9','Standard Dry                                                ',              45,              9.5},,.F.)
o:TableData('EYG',{'L5G3','Standard Dry                                                ',              45,              9.5},,.F.)
o:TableData('EYG',{'L5G2','Standard Dry                                                ',              45,              9.5},,.F.)
o:TableData('EYG',{'9510','Standard Dry                                                ',              45,              9.5},,.F.)
o:TableData('EYG',{'9500','Standard Dry                                                ',              45,              9.5},,.F.)
o:TableData('EYG',{'9400','Standard Dry                                                ',              45,              9.5},,.F.)
o:TableData('EYG',{'9200','Standard Dry                                                ',              45,              8.5},,.F.)
o:TableData('EYG',{'8500','Standard Dry                                                ',              35,              8.5},,.F.)
o:TableData('EYG',{'45G3','Standard Dry                                                ',              40,              9.5},,.F.)
o:TableData('EYG',{'45G2','Standard Dry                                                ',              40,              9.5},,.F.)
o:TableData('EYG',{'45G1','Standard Dry                                                ',              40,              9.5},,.F.)
o:TableData('EYG',{'44GP','Standard Dry                                                ',              40,              9},,.F.)
o:TableData('EYG',{'44G3','Standard Dry                                                ',              40,              9},,.F.)
o:TableData('EYG',{'44G2','Standard Dry                                                ',              40,              9},,.F.)
o:TableData('EYG',{'44G1','Standard Dry                                                ',              40,              9},,.F.)
o:TableData('EYG',{'44G0','Standard Dry                                                ',              40,              9},,.F.)
o:TableData('EYG',{'4310','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'4305','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'4304','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'4303','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'4302','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'4301','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'4300','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'42U6','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'42G3','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'42G2','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'42G1','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'3200','Standard Dry                                                ',              30,              8.5},,.F.)
o:TableData('EYG',{'3000','Standard Dry                                                ',              30,              8},,.F.)
o:TableData('EYG',{'28G0','Standard Dry                                                ',              20,              4.25},,.F.)
o:TableData('EYG',{'26GP','Standard Dry                                                ',              20,              9.5},,.F.)
o:TableData('EYG',{'26G3','Standard Dry                                                ',              20,              9.5},,.F.)
o:TableData('EYG',{'26G2','Standard Dry                                                ',              20,              9.5},,.F.)
o:TableData('EYG',{'26G1','Standard Dry                                                ',              20,              9.5},,.F.)
o:TableData('EYG',{'26G0','Standard Dry                                                ',              20,              9.5},,.F.)
o:TableData('EYG',{'2600','Standard Dry                                                ',              20,              4.25},,.F.)
o:TableData('EYG',{'2500','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'22G2','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'L5GP','Standard Dry                                                ',              45,              9.5},,.F.)
o:TableData('EYG',{'42GP','Standard Dry                                                ',              40,              8.5},,.F.)
o:TableData('EYG',{'22GP','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'L5G0','Standard Dry                                                ',              45,              9},,.F.)
o:TableData('EYG',{'28GP','Standard Dry                                                ',              20,              4.25},,.F.)
o:TableData('EYG',{'22G3','Standard Dry                                                ',              20,              8.5},,.F.)
o:TableData('EYG',{'25G0','Standard Dry High Cube                                      ',              20,              9},,.F.)
o:TableData('EYG',{'2530','THERMAL CNTR,REFRIGERATED,EXPENDABLE REFRIGANT              ',              20,              8.5},,.F.)
o:TableData('EYG',{'3399','TRIAXLE CHASSIS                                             ',              23,             0},,.F.)
o:TableData('EYG',{'22T1','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'22T2','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'22T4','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'22T6','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'22T8','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'22TD','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'2072','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2071','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2070','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'8770','Tank                                                        ',              35,              4.25},,.F.)
o:TableData('EYG',{'42TG','Tank                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'42TD','Tank                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'42T9','Tank                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'42T8','Tank                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'42T7','Tank                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'20T1','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'20T0','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2079','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2078','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2077','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2076','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2075','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2074','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2073','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2275','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'2274','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'2273','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'2272','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'2271','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'2270','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'20TN','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'20TG','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'20TD','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'40TD','Tank                                                        ',              40,              8},,.F.)
o:TableData('EYG',{'40T9','Tank                                                        ',              40,              8},,.F.)
o:TableData('EYG',{'40T8','Tank                                                        ',              40,              8},,.F.)
o:TableData('EYG',{'40T7','Tank                                                        ',              40,              8},,.F.)
o:TableData('EYG',{'40T6','Tank                                                        ',              40,              8},,.F.)
o:TableData('EYG',{'40T5','Tank                                                        ',              40,              8},,.F.)
o:TableData('EYG',{'40T4','Tank                                                        ',              40,              8},,.F.)
o:TableData('EYG',{'40T3','Tank                                                        ',              40,              8},,.F.)
o:TableData('EYG',{'40T2','Tank                                                        ',              40,              8},,.F.)
o:TableData('EYG',{'42TN','Tank                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'22TN','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'4271','Tank                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'4270','Tank                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'4170','Tank                                                        ',              40,              8},,.F.)
o:TableData('EYG',{'40TN','Tank                                                        ',              40,              8},,.F.)
o:TableData('EYG',{'40TG','Tank                                                        ',              40,              8},,.F.)
o:TableData('EYG',{'40T1','Tank                                                        ',              40,              8},,.F.)
o:TableData('EYG',{'40T0','Tank                                                        ',              40,              8},,.F.)
o:TableData('EYG',{'4071','Tank                                                        ',              40,              8},,.F.)
o:TableData('EYG',{'4070','Tank                                                        ',              40,              8},,.F.)
o:TableData('EYG',{'2279','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'2278','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'2277','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'2276','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'20T9','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'20T8','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'20T7','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'20T6','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'20T5','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'20T4','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'20T3','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'20T2','Tank                                                        ',              20,              8},,.F.)
o:TableData('EYG',{'42T6','Tank                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'42T5','Tank                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'42T4','Tank                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'42T3','Tank                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'42T2','Tank                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'42T1','Tank                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'2771','Tank                                                        ',              20,              4.25},,.F.)
o:TableData('EYG',{'2770','Tank                                                        ',              20,              4.25},,.F.)
o:TableData('EYG',{'4370','Tank                                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'2671','Tank                                                        ',              20,              4.25},,.F.)
o:TableData('EYG',{'2670','Tank                                                        ',              20,              4.25},,.F.)
o:TableData('EYG',{'22TG','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'22T9','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'22T7','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'22T5','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'22T3','Tank                                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'22H5','Thermal Insulated                                           ',              20,              8.5},,.F.)
o:TableData('EYG',{'4420','Thermal Insulated                                           ',              40,              9},,.F.)
o:TableData('EYG',{'40H6','Thermal Insulated                                           ',              40,              8},,.F.)
o:TableData('EYG',{'40H5','Thermal Insulated                                           ',              40,              8},,.F.)
o:TableData('EYG',{'4020','Thermal Insulated                                           ',              40,              8},,.F.)
o:TableData('EYG',{'2220','Thermal Insulated                                           ',              20,              8.5},,.F.)
o:TableData('EYG',{'20H6','Thermal Insulated                                           ',              20,              8},,.F.)
o:TableData('EYG',{'20H5','Thermal Insulated                                           ',              20,              8},,.F.)
o:TableData('EYG',{'2020','Thermal Insulated                                           ',              20,              8},,.F.)
o:TableData('EYG',{'L5H6','Thermal Insulated                                           ',              45,              9.5},,.F.)
o:TableData('EYG',{'L5H5','Thermal Insulated                                           ',              45,              9.5},,.F.)
o:TableData('EYG',{'L2H6','Thermal Insulated                                           ',              45,              8.5},,.F.)
o:TableData('EYG',{'L2H5','Thermal Insulated                                           ',              45,              8.5},,.F.)
o:TableData('EYG',{'44H6','Thermal Insulated                                           ',              40,              9},,.F.)
o:TableData('EYG',{'44H5','Thermal Insulated                                           ',              40,              9},,.F.)
o:TableData('EYG',{'4320','Thermal Insulated                                           ',              40,              8.5},,.F.)
o:TableData('EYG',{'42H6','Thermal Insulated                                           ',              40,              8.5},,.F.)
o:TableData('EYG',{'42H5','Thermal Insulated                                           ',              40,              8.5},,.F.)
o:TableData('EYG',{'24H6','Thermal Insulated                                           ',              20,              9},,.F.)
o:TableData('EYG',{'22H6','Thermal Insulated                                           ',              20,              8.5},,.F.)
o:TableData('EYG',{'24H5','Thermal Insulated                                           ',              20,              9},,.F.)
o:TableData('EYG',{'8520','Thermal Insulated                                           ',              35,              8.5},,.F.)
o:TableData('EYG',{'45H6','Thermal Insulated                                           ',              45,              9.5},,.F.)
o:TableData('EYG',{'45H5','Thermal Insulated                                           ',              45,              9.5},,.F.)
o:TableData('EYG',{'22RE','Thermal Refrigerated                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'24RE','Thermal Refrigerated                                        ',              20,              9},,.F.)
o:TableData('EYG',{'2331','Thermal Refrigerated                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'2030','Thermal Refrigerated                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2040','Thermal Refrigerated                                        ',              20,              8},,.F.)
o:TableData('EYG',{'4231','Thermal Refrigerated                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'4230','Thermal Refrigerated                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'4131','Thermal Refrigerated                                        ',              40,              8},,.F.)
o:TableData('EYG',{'4130','Thermal Refrigerated                                        ',              40,              8},,.F.)
o:TableData('EYG',{'40RE','Thermal Refrigerated                                        ',              40,              8},,.F.)
o:TableData('EYG',{'4040','Thermal Refrigerated                                        ',              40,              8},,.F.)
o:TableData('EYG',{'4031','Thermal Refrigerated                                        ',              40,              8},,.F.)
o:TableData('EYG',{'4030','Thermal Refrigerated                                        ',              40,              8},,.F.)
o:TableData('EYG',{'2230','Thermal Refrigerated                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'4531','Thermal Refrigerated                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'4530','Thermal Refrigerated                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'L5R0','Thermal Refrigerated                                        ',              45,              9.5},,.F.)
o:TableData('EYG',{'L2RE','Thermal Refrigerated                                        ',              45,              8.5},,.F.)
o:TableData('EYG',{'L2R0','Thermal Refrigerated                                        ',              45,              8.5},,.F.)
o:TableData('EYG',{'45RE','Thermal Refrigerated                                        ',              45,              9.5},,.F.)
o:TableData('EYG',{'45R9','Thermal Refrigerated                                        ',              40,              9.5},,.F.)
o:TableData('EYG',{'4243','Thermal Refrigerated                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'4240','Thermal Refrigerated                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'2132','Thermal Refrigerated                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2131','Thermal Refrigerated                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2130','Thermal Refrigerated                                        ',              20,              8},,.F.)
o:TableData('EYG',{'20RE','Thermal Refrigerated                                        ',              20,              8},,.F.)
o:TableData('EYG',{'20R0','Thermal Refrigerated                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2043','Thermal Refrigerated                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2042','Thermal Refrigerated                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2041','Thermal Refrigerated                                        ',              20,              8},,.F.)
o:TableData('EYG',{'2242','Thermal Refrigerated                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'2240','Thermal Refrigerated                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'2231','Thermal Refrigerated                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'2031','Thermal Refrigerated                                        ',              20,              8},,.F.)
o:TableData('EYG',{'L5RE','Thermal Refrigerated                                        ',              45,              9.5},,.F.)
o:TableData('EYG',{'4330','Thermal Refrigerated                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'44RE','Thermal Refrigerated                                        ',              40,              9},,.F.)
o:TableData('EYG',{'4340','Thermal Refrigerated                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'42RE','Thermal Refrigerated                                        ',              40,              8.5},,.F.)
o:TableData('EYG',{'2330','Thermal Refrigerated                                        ',              20,              8.5},,.F.)
o:TableData('EYG',{'22H1','Thermal Refrigerated/Heated                                 ',              20,              8.5},,.F.)
o:TableData('EYG',{'44H1','Thermal Refrigerated/Heated                                 ',              40,              9},,.F.)
o:TableData('EYG',{'44H0','Thermal Refrigerated/Heated                                 ',              40,              9},,.F.)
o:TableData('EYG',{'4333','Thermal Refrigerated/Heated                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'4332','Thermal Refrigerated/Heated                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'24RT','Thermal Refrigerated/Heated                                 ',              20,              9},,.F.)
o:TableData('EYG',{'24RS','Thermal Refrigerated/Heated                                 ',              20,              9},,.F.)
o:TableData('EYG',{'24R3','Thermal Refrigerated/Heated                                 ',              20,              9},,.F.)
o:TableData('EYG',{'24R2','Thermal Refrigerated/Heated                                 ',              20,              9},,.F.)
o:TableData('EYG',{'24R1','Thermal Refrigerated/Heated                                 ',              20,              9},,.F.)
o:TableData('EYG',{'45H1','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'45H0','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'4432','Thermal Refrigerated/Heated                                 ',              40,              9},,.F.)
o:TableData('EYG',{'42R0','Thermal Refrigerated/Heated                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'42HR','Thermal Refrigerated/Heated                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'42HI','Thermal Refrigerated/Heated                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'42H2','Thermal Refrigerated/Heated                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'42H1','Thermal Refrigerated/Heated                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'4232','Thermal Refrigerated/Heated                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'42RT','Thermal Refrigerated/Heated                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'22RT','Thermal Refrigerated/Heated                                 ',              20,              8.5},,.F.)
o:TableData('EYG',{'22HR','Thermal Refrigerated/Heated                                 ',              20,              8.5},,.F.)
o:TableData('EYG',{'L5RT','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'45RT','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'45H2','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'4533','Thermal Refrigerated/Heated                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'4532','Thermal Refrigerated/Heated                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'L5HR','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'L5HI','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'L5H2','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'L5H1','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'L5H0','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'L2RT','Thermal Refrigerated/Heated                                 ',              45,              8.5},,.F.)
o:TableData('EYG',{'L2RS','Thermal Refrigerated/Heated                                 ',              45,              8.5},,.F.)
o:TableData('EYG',{'L2R3','Thermal Refrigerated/Heated                                 ',              45,              8.5},,.F.)
o:TableData('EYG',{'L2R2','Thermal Refrigerated/Heated                                 ',              45,              8.5},,.F.)
o:TableData('EYG',{'L2R1','Thermal Refrigerated/Heated                                 ',              45,              8.5},,.F.)
o:TableData('EYG',{'L2HR','Thermal Refrigerated/Heated                                 ',              45,              8.5},,.F.)
o:TableData('EYG',{'L2HI','Thermal Refrigerated/Heated                                 ',              45,              8.5},,.F.)
o:TableData('EYG',{'L2H2','Thermal Refrigerated/Heated                                 ',              45,              8.5},,.F.)
o:TableData('EYG',{'L2H1','Thermal Refrigerated/Heated                                 ',              45,              8.5},,.F.)
o:TableData('EYG',{'L2H0','Thermal Refrigerated/Heated                                 ',              45,              8.5},,.F.)
o:TableData('EYG',{'9532','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'45RS','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'45RC','Thermal Refrigerated/Heated                                 ',              40,              9.5},,.F.)
o:TableData('EYG',{'45R3','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'45R2','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'45R0','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'45HR','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'45HI','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'4132','Thermal Refrigerated/Heated                                 ',              40,              8},,.F.)
o:TableData('EYG',{'40RT','Thermal Refrigerated/Heated                                 ',              40,              8},,.F.)
o:TableData('EYG',{'40RS','Thermal Refrigerated/Heated                                 ',              40,              8},,.F.)
o:TableData('EYG',{'40R3','Thermal Refrigerated/Heated                                 ',              40,              8},,.F.)
o:TableData('EYG',{'40R2','Thermal Refrigerated/Heated                                 ',              40,              8},,.F.)
o:TableData('EYG',{'40R1','Thermal Refrigerated/Heated                                 ',              40,              8},,.F.)
o:TableData('EYG',{'40R0','Thermal Refrigerated/Heated                                 ',              40,              8},,.F.)
o:TableData('EYG',{'40HR','Thermal Refrigerated/Heated                                 ',              40,              8},,.F.)
o:TableData('EYG',{'40HI','Thermal Refrigerated/Heated                                 ',              40,              8},,.F.)
o:TableData('EYG',{'40H2','Thermal Refrigerated/Heated                                 ',              40,              8},,.F.)
o:TableData('EYG',{'40H1','Thermal Refrigerated/Heated                                 ',              40,              8},,.F.)
o:TableData('EYG',{'40H0','Thermal Refrigerated/Heated                                 ',              40,              8},,.F.)
o:TableData('EYG',{'4032','Thermal Refrigerated/Heated                                 ',              40,              8},,.F.)
o:TableData('EYG',{'22R0','Thermal Refrigerated/Heated                                 ',              20,              8.5},,.F.)
o:TableData('EYG',{'2232','Thermal Refrigerated/Heated                                 ',              20,              8.5},,.F.)
o:TableData('EYG',{'20R3','Thermal Refrigerated/Heated                                 ',              20,              8},,.F.)
o:TableData('EYG',{'20R2','Thermal Refrigerated/Heated                                 ',              20,              8},,.F.)
o:TableData('EYG',{'20R1','Thermal Refrigerated/Heated                                 ',              20,              8},,.F.)
o:TableData('EYG',{'20HR','Thermal Refrigerated/Heated                                 ',              20,              8},,.F.)
o:TableData('EYG',{'20HI','Thermal Refrigerated/Heated                                 ',              20,              8},,.F.)
o:TableData('EYG',{'20H2','Thermal Refrigerated/Heated                                 ',              20,              8},,.F.)
o:TableData('EYG',{'20H1','Thermal Refrigerated/Heated                                 ',              20,              8},,.F.)
o:TableData('EYG',{'20H0','Thermal Refrigerated/Heated                                 ',              20,              8},,.F.)
o:TableData('EYG',{'44RT','Thermal Refrigerated/Heated                                 ',              40,              9},,.F.)
o:TableData('EYG',{'20RT','Thermal Refrigerated/Heated                                 ',              20,              8},,.F.)
o:TableData('EYG',{'20RS','Thermal Refrigerated/Heated                                 ',              20,              8},,.F.)
o:TableData('EYG',{'44RS','Thermal Refrigerated/Heated                                 ',              40,              9},,.F.)
o:TableData('EYG',{'44R3','Thermal Refrigerated/Heated                                 ',              40,              9},,.F.)
o:TableData('EYG',{'44R2','Thermal Refrigerated/Heated                                 ',              40,              9},,.F.)
o:TableData('EYG',{'44R1','Thermal Refrigerated/Heated                                 ',              40,              9},,.F.)
o:TableData('EYG',{'44R0','Thermal Refrigerated/Heated                                 ',              40,              9},,.F.)
o:TableData('EYG',{'44HR','Thermal Refrigerated/Heated                                 ',              40,              9},,.F.)
o:TableData('EYG',{'44HI','Thermal Refrigerated/Heated                                 ',              40,              9},,.F.)
o:TableData('EYG',{'44H2','Thermal Refrigerated/Heated                                 ',              40,              9},,.F.)
o:TableData('EYG',{'2032','Thermal Refrigerated/Heated                                 ',              20,              8},,.F.)
o:TableData('EYG',{'L5RS','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'L5R3','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'L5R2','Thermal Refrigerated/Heated                                 ',              45,              9.5},,.F.)
o:TableData('EYG',{'8532','Thermal Refrigerated/Heated                                 ',              35,              8.5},,.F.)
o:TableData('EYG',{'24R0','Thermal Refrigerated/Heated                                 ',              20,              9},,.F.)
o:TableData('EYG',{'24HR','Thermal Refrigerated/Heated                                 ',              20,              9},,.F.)
o:TableData('EYG',{'24HI','Thermal Refrigerated/Heated                                 ',              20,              9},,.F.)
o:TableData('EYG',{'24H2','Thermal Refrigerated/Heated                                 ',              20,              9},,.F.)
o:TableData('EYG',{'24H1','Thermal Refrigerated/Heated                                 ',              20,              9},,.F.)
o:TableData('EYG',{'24H0','Thermal Refrigerated/Heated                                 ',              20,              9},,.F.)
o:TableData('EYG',{'2432','Thermal Refrigerated/Heated                                 ',              20,              9},,.F.)
o:TableData('EYG',{'2332','Thermal Refrigerated/Heated                                 ',              20,              8.5},,.F.)
o:TableData('EYG',{'42RS','Thermal Refrigerated/Heated                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'42RC','Thermal Refrigerated/Heated                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'42R9','Thermal Refrigerated/Heated                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'42R3','Thermal Refrigerated/Heated                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'42R2','Thermal Refrigerated/Heated                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'22RS','Thermal Refrigerated/Heated                                 ',              20,              8.5},,.F.)
o:TableData('EYG',{'22RC','Thermal Refrigerated/Heated                                 ',              20,              8.5},,.F.)
o:TableData('EYG',{'22R9','Thermal Refrigerated/Heated                                 ',              20,              8.5},,.F.)
o:TableData('EYG',{'22HI','Thermal Refrigerated/Heated                                 ',              20,              8.5},,.F.)
o:TableData('EYG',{'22R2','Thermal Refrigerated/Heated                                 ',              20,              8.5},,.F.)
o:TableData('EYG',{'22R3','Thermal Refrigerated/Heated                                 ',              20,              8.5},,.F.)
o:TableData('EYG',{'22H2','Thermal Refrigerated/Heated                                 ',              20,              8.5},,.F.)
o:TableData('EYG',{'2234','Thermal containers, Heated                                  ',              20,              8.5},,.F.)
o:TableData('EYG',{'4535','Thermal/Heated                                              ',              40,              8.5},,.F.)
o:TableData('EYG',{'8888','Uncontainerised                                             ',             0,             0},,.F.)
o:TableData('EYG',{'45G4','Unrecognized container type                                 ',             0,             0},,.F.)
o:TableData('EYG',{'4313','VENTILATED                                                  ',              40,             0},,.F.)
o:TableData('EYG',{'28VH','Vented                                                      ',              20,              4.75},,.F.)
o:TableData('EYG',{'28VO','Vented                                                      ',              20,              4.75},,.F.)
o:TableData('EYG',{'22G0','20 Standard Dry                                             ',              20,              8.5},,.F.)
o:TableData('EYG',{'42T0','40 Tank                                                     ',              40,              8.5},,.F.)
o:TableData('EYG',{'42U1','40 Open Top                                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'42UP','40 Hard Top                                                 ',              40,              8.5},,.F.)
o:TableData('EYG',{'L5R1','45 Reefer High Cube                                         ',              45,              9.5},,.F.)
o:TableData('EYG',{'42H0','40 Insulated (Conair)                                       ',              40,              8.5},,.F.)

Return Nil


/*
Funcao      : AE100EEMGrv(cPedido,cSequen,cNota,cSerie)
Parametros  : 
Retorno     : nenhum
Objetivos   : Efetuar a gravao do campo EEM_PREEMB e EES_PREEM em suas respectivas tabelas
Autor       : Felipe Sales Martinez
Data/Hora   : 17/01/2012 11:50
Revisao     : 
Data/Hora   : 
Obs.        :
*/
Static Function AE100EEMGrv(cPedido,cSequen,cNota,cSerie)
Local aOrd := SaveOrd({"EEM","EES"})

Begin Sequence

   EEM->(dbSetOrder(1)) // FILIAL + PREEMB + TIPOCA + NRNF + TIPONF
   If EEM->(dbSeek(xFilial()+AvKey("","EEM_PREEMB")+EEM_NF+AvKey(cNota , "EEM_NRNF")))
      If EEM->(RecLock("EEM",.F.))
         EEM->EEM_PREEMB:= EEC->EEC_PREEMB
         EEM->(MsUnlock())
      EndIf
   EndIf
   
   EES->(dbSetOrder(1))//EES_FILIAL+EES_PREEMB+EES_NRNF+EES_SERIE+EES_PEDIDO+EES_SEQUEN
   IF EES->(dbSeek(xFilial()+AvKey("","EES_PREEMB")+AvKey(cNota , "EES_NRNF")+AvKey(cSerie , "EES_SERIE")+AvKey(cPedido,"EES_PEDIDO")+AvKey(cSequen , "EES_SEQUEN")))

      If EES->(RecLock("EES", .F.))
         EES->EES_PREEMB := EEC->EEC_PREEMB
         EES->(MsUnlock())
      EndIf
   
   EndIf

End Sequence

RestOrd(aOrd)

Return NIL


Static Function AE100EstAdi()
Local lOk := .T.
Local aOrd := SaveOrd({"EEQ"}) 

   EEQ->(DbSetOrder(6))
   If EEQ->(DbSeek(xFilial("EEQ")+"E"+M->EEC_PREEMB))
      Do While EEQ->(!Eof()) .And. EEQ->EEQ_FILIAL == xFilial("EEQ") .And.;
                                   EEQ->EEQ_FASE   == "E" .And.;
                                   EEQ->EEQ_PREEMB == M->EEC_PREEMB .And. lOk
               
         ///////////////////////////
         //Parcela de Adiantamento//
         ///////////////////////////
         If EEQ->EEQ_TIPO == "A" .AND. !Empty(EEQ->EEQ_FINNUM)
           	// "078" - "Compensação do Adiantamento"
			// "079" - "Estorno da Compensação do Adiantamento"
			// Obs: a Compensação esta sendo realizado quando o campo EEQ_FINNUM esta sendo preenchido no adapter de recebimento do numero do financiamento
            lOk := AvStAction("079")
         EndIf

         EEQ->(DbSkip())
      EndDo
   EndIf

   RestOrd(aOrd,.T.)
Return lOk

Static Function AE100GerCom(lEstorno)
Local lOk := .T.
Local aOrd := SaveOrd({"EEQ"}) 
Default lEstorno := .F.

   EEQ->(DbSetOrder(6))
   If GetMV("MV_EEC0025",,.T.) .AND. EEQ->(DbSeek(xFilial("EEQ")+"E"+M->EEC_PREEMB))
      Do While EEQ->(!Eof()) .And. EEQ->EEQ_FILIAL == xFilial("EEQ") .And.;
                                   EEQ->EEQ_FASE   == "E" .And.;
                                   EEQ->EEQ_PREEMB == M->EEC_PREEMB .And. lOk
               
         ///////////////////////////////////////
         //Parcela de Comissao Deduz/C.Grafica//
         ///////////////////////////////////////
         If EEQ->EEQ_EVENT == "122"// .AND. (!lEstorno .AND. Empty(EEQ->EEQ_FINNUM) .OR. lEstorno .AND. !Empty(EEQ->EEQ_FINNUM))
            lOk := AvStAction(if(lEstorno,"086","087")) //Estorno de baixa, pois comissão a deduzir é automaticamente baixada na inclusao.
		 ElseIf EEQ->EEQ_EVENT == "121" //AAF 13/07/2015 - Tratamento para receita referente a parcela de comissão conta grafica.
		    lOk := AvStAction(if(lEstorno,'012'/*"088"*/,'010'/*"087"*/)) //Estorno de título, pois comissão conta grafica fica pendente de baixa pela usuário. // NCF - 15/06/2016 - Conta Gráfica controla como Contas a Pagar
         EndIf

         EEQ->(DbSkip())
      EndDo
   EndIf

   RestOrd(aOrd,.T.)
Return lOk

/*
Funcao      : AE100GetEmpr(cPreemb,cTipoEmpresa,cRetorno)
Parametros  : 
Retorno     : Genérico
Objetivos   : Retornar informações sobre empresas utilizadas no embarque de exportação.
Autor       : Alessandro Alves Ferreira
Data/Hora   : 01/08/2012 11:50
Revisao     : 
Data/Hora   : 
Obs.        : Caso não encontre a empresa, posiciona em fim de arquivo para que o retorno seja em branco.
*/

Function AE100GetEmpr(cPreemb,cTipoEmpresa,cRetorno)
Local uRet
Local aCodEmpr := {"EXL_EMFR","EXL_EMSE","EXL_EMFA","EXL_EMDI"}
Local i
Local lOk := .F.

EXL->(dbSetOrder(1))
SY5->(dbSetOrder(1))

If EXL->(dbSeek(xFilial("EXL")+cPreemb))
   For i := 1 To Len(aCodEmpr)
      If SY5->(dbSeek(xFilial("SY5")+EXL->(&(aCodEmpr[i]))) .AND. Left(Y5_TIPOAGE,1) == cTipoEmpresa)
	     lOk := .T.
		 EXIT
	  EndIf
   Next i
EndIf                  
If !lOk
   SY5->(dbGoBottom())
   SY5->(dbSkip())   
EndIf

uRet := SY5->( &(cRetorno) )

Return uRet

/*
Funcao      : AE100F11()
Parametros  : Nenhum
Retorno     : lRet -> .T./.F.
Objetivos   : Efetuar a gravao do campo EEM_PREEMB e EES_PREEM em suas respectivas tabelas
Autor       : Felipe Sales Martinez - FSM
Data/Hora   : 02/08/2012 17:00
*/
Function AE100F11()
Local lRet    := .F.
Local nLin    := 15, nCol := 12
Local bOk     := {|| lRet := .T., oDlg:End() }, bCancel := {|| oDlg:End() }
Local oDlg
Local cTitulo   := STR0235 //#"Configuração de Parâmetros do Embarque" 
Local cNatureza := GetMv("MV_AVG0178",,"EASY")

cNatureza += Space( AvSx3("A1_NATUREZ",AV_TAMANHO)-Len(cNatureza) )

   DEFINE MSDIALOG oDlg TITLE cTitulo FROM 320,400 TO 500,785 OF oMainWnd PIXEL

      @ nLin, 6 To 55, 189 Label STR0236 Of oDlg Pixel //#"Paramêtros"
      nLin += 10
    
      @ nLin,nCol Say STR0237 Size 250,08 PIXEL OF oDlg //#"Código da Natureza utilizada nos títulos de RA:"
      nLin += 10
    
      @ nLin,nCol MSGET cNatureza Size 55,08  F3 "SED" PIXEL OF oDlg

   ACTIVATE MSDIALOG oDlg On Init EnchoiceBar(oDlg,bOk,bCancel) CENTERED

   If lRet
      SetMv("MV_AVG0178", cNatureza )
   EndIf
   
Return lRet

Static Function AE100DespPr(lElimina)
Local aDespInt  := X3DIReturn()      
Local z         := 0
Local nInc      := 0
Local lGeraTit  := .F.
Local lGerouTit := .F.  
Local aCposInt  := {}
Local cCondPag  := ""
Local aParcDI   := {} 
Local lAltValPosEmb := GetMv("MV_AVG0081",,.f.)
Local lRet := .T.
Private cMoeda    := ""
Private cTitFin   := "" 
Private cFinNum   := "" 
Private cParcFin  := ""
Private cNatFin   := ""
Private cTipTit   := ""
Private cFinForn  := ""
Private cFinLoja  := ""
Private nMoeFin   := 0
Private nValorFin := 0
Private dDtEmis
Private dDtVenc
Private cUltParc := ""  // GFP - 21/01/2014
Default lElimina := .F.

Begin Sequence 

   ///////////////////////////////////////////////////////////////////////////////////////
   //Caso a data de embarque não tenha sido preenchida, irá gerar os títulos provisórios//
   //das despesas internacionais.                                                       //
   ///////////////////////////////////////////////////////////////////////////////////////
   If EXL->(FieldPos("EXL_TITFR")) > 0 .And. Empty(M->EEC_DTEMBA)
         
      For z := 1 To Len(aDespInt)
         If Type("M->EXL_TIT"+aDespInt[z][1]) <> "U"
            lGeraTit := .F.
            aCposInt := {"EXL_MD"+aDespInt[z][1],"EXL_VD"+aDespInt[z][1],"EXL_EM"+aDespInt[z][1],"EXL_CP"+aDespInt[z][1],"EXL_DT"+aDespInt[z][1],"EXL_NAT"+aDespInt[z][1]}
            cFinNum := M->&("EXL_TIT"+aDespInt[z][1])
            If !Empty(cFinNum)
               /////////////////////////////////////////////////////////////////////////////////////
               //Verifica se houve alterações significativas para que seja incluido um novo título//
               /////////////////////////////////////////////////////////////////////////////////////
               If AvGeraTit("M","EXL",aCposInt) .Or. lElimina
                  SE2->(DbSetOrder(1))
                  If SE2->(DbSeek(xFilial("SE2")+AvKey("EEC","E2_PREFIXO")+AvKey(cFinNum,"E2_NUM")))
                     While SE2->(!EOF()) .and. SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM) == xFilial("SE2")+AvKey("EEC","E2_PREFIXO")+AvKey(cFinNum,"E2_NUM")
                        If lRet := AvStAction("018") //Exclusão do título provisório de desp. internacional
                           lGeraTit := .T.
                        Else
                           Break
                        EndIf
                        ///////////////////////////////////////
                        //Zera o campo com o número do título//
                        ///////////////////////////////////////
                        M->&("EXL_TIT"+aDespInt[z][1]) := ""
                        SE2->(DbSkip())
                     EndDo
                  EndIf
               EndIf
            Else
               lGeraTit := .T.
            EndIf

            If !lElimina .And. lGeraTit
               If M->&("EXL_VD"+aDespInt[z][1]) > 0 .and. GetMV("MV"+SubStr(aDespInt[z][2], 4), .T.) //Verifica se existe valor e o parametro para Despesa.
                  cCondPag := M->&("EXL_CP"+aDespInt[z][1])+Str(M->&("EXL_DP"+aDespInt[z][1]), 3)
                  //////////////////////////////////////////////////////////////////////////////////////
                  //Gera as parcelas de cada despesa, de acordo com a condição de pagamento da despesa//
                  //////////////////////////////////////////////////////////////////////////////////////
                  aParcDI  := AF200GPCD( M->&("EXL_VD"+aDespInt[z][1]),;  //Valor.
                                         If(Empty(M->&("EXL_CP"+aDespInt[z][1])), M->(EEC_CONDPA+Str(EEC_DIASPA, 3)), cCondPag),; //Cond.Pagto.
                                         M->(Eval({|x| If(Empty(x), dDataBase, x)}, &("EXL_DT"+aDespInt[z][1]))),; //Data Base.
                                         GetMV("MV"+SubStr(aDespInt[z][2], 4)),; //Evento.
                                         M->&("EXL_FO"+aDespInt[z][1]),; //Fornecedor
                                         M->&("EXL_LF"+aDespInt[z][1]),; //Loja
                                         M->&("EXL_EM"+aDespInt[z][1])) //Empresa

                  cTitFin   := EECGetFinN()
                  //////////////////////////////////////////////////////////
                  //Gera os títulos provisórios de despesas internacionais//
                  //////////////////////////////////////////////////////////
                  lGerouTit := .F.

                  For nInc := 1 To Len(aParcDI)
                     cParcFin  := EasyGetParc(nInc)   // GFP - 21/01/2014  //AllTrim(Str(nInc))
                     cTipTit   := "PR"
                     cFinForn  := M->&("EXL_FO"+aDespInt[z][1])
                     cFinLoja  := M->&("EXL_LF"+aDespInt[z][1])
                     cNatFin   := M->&("EXL_NAT"+aDespInt[z][1])
                     dDtEmis   := M->(Eval({|x| If(Empty(x), dDataBase, x)}, &("EXL_DT"+aDespInt[z][1])))
                     dDtVenc   := aParcDi[nInc][2]
                     nValorFin := aParcDi[nInc][1]
                     cMoeda    := M->&("EXL_MD"+aDespInt[z][1])
                     
                     If BuscaMoeFin(M->&("EXL_MD"+aDespInt[z][1]),dDtEmis) .and. !Empty(SYE->YE_MOE_FIN)
                        nMoeFin := Val(SYE->YE_MOE_FIN)
                     EndIf

                     If GetMv("MV_AVG0081",, .F.)
                        If !Empty(cFinForn) .And. !Empty(cFinLoja) .And. !Empty(cNatFin) .And. !Empty(dDtEmis) .And. !Empty(dDtVenc) .And. !Empty(nValorFin) .And. !Empty(cMoeda)  
                           If GetMv("MV_EEC0008",, .T.)  // GFP - 16/01/2013
                              If lRet := AvStAction("017") //Inclusão do título provisório de desp. internacional
                                 lGerouTit := .T.
                              Else
                                 Break
                              EndIf
                           Else
                              Break
                           EndIf    // Fim GFP - 16/01/2013
                        EndIf
                     Else   
                        If GetMv("MV_EEC0008",, .T.)  // GFP - 16/01/2013
                           If lRet := AvStAction("017") //Inclusão do título provisório de desp. internacional
                              lGerouTit := .T.
                           Else
                              Break
                           EndIf
                        Else
                           Break   
                        EndIf    // Fim GFP - 16/01/2013
                     EndIf
                  Next
                  ///////////////////////////////////////////////
                  //Se gerou ao menos um título, grava o número//
                  ///////////////////////////////////////////////
                  If lGerouTit
                     M->&("EXL_TIT"+aDespInt[z][1]) := cTitFin
                  EndIf
               EndIf
            EndIf   
         EndIf
      Next
      
   ElseIf EXL->(FieldPos("EXL_TITFR")) > 0 
      ///////////////////////////////////////////////////////////////////////////////////////
      //Apaga os títulos provisórios de despesas internacionais para a geração dos efetivos//
      ///////////////////////////////////////////////////////////////////////////////////////
      For z := 1 To Len(aDespInt)
         If Type("M->EXL_TIT"+aDespInt[z][1]) <> "U"
            cFinNum := M->&("EXL_TIT"+aDespInt[z][1])
            If !Empty(cFinNum)
               SE2->(DbSetOrder(1))
               If SE2->(DbSeek(xFilial("SE2")+AvKey("EEC","E2_PREFIXO")+AvKey(cFinNum,"E2_NUM")))
                  While SE2->(!EOF()) .and. SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM) == xFilial("SE2")+AvKey("EEC","E2_PREFIXO")+AvKey(cFinNum,"E2_NUM")
                     If lRet := AvStAction("018") //Exclusão do título provisório de desp. internacional
                        lGeraTit := .T.
                     Else
                        Break
                     EndIf
                     SE2->(DbSkip())
                  EndDo
               EndIf
               ///////////////////////////////////////
               //Zera o campo com o número do título//
               ///////////////////////////////////////
               M->&("EXL_TIT"+aDespInt[z][1]) := Space(AvSX3("EXL_TIT"+aDespInt[z][1],AV_TAMANHO))
            EndIf
            If Empty(cFinNum) .And. lAltValPosEmb //DFS - 30/12/10 - Chamada de verificação da geração de titulos
               lGeraTit := .T.
            EndIf
         EndIf
      Next
   EndIf

End Sequence

Return lRet

Static Function AE100DespNac()
Local lRet := .T.
Local aOrd := SaveOrd("EET")
Private cTipoTit // LRS 18/11/2013 - Deletar embarque com despesas nacionais

EET->(DbSetOrder(1)) // EET_FILIAL+EET_PEDIDO+EET_OCORRE
If EET->(DbSeek(xFilial("EET")+AvKey(EEC->EEC_PREEMB,"EET_PEDIDO")+AvKey(OC_EM,"EET_OCORRE")))
   Do While !EET->(Eof()) .And. EET->(EET_FILIAL+EET_PEDIDO+EET_OCORRE) == xFilial("EET")+AvKey(EEC->EEC_PREEMB,"EET_PEDIDO")+AvKey(OC_EM,"EET_OCORRE")
      If EET->(FieldPos("EET_FINNUM")) > 0 .And. !Empty(EET->EET_FINNUM)
         SE2->(DbSetOrder(1)) //LRS 18/11/2013
         	If SE2->(DbSeek(xFilial("SE2")+AvKey("EEC","E2_PREFIXO")+AvKey(EET->EET_FINNUM,"E2_NUM")))
          		cTipoTit := SE2->E2_TIPO//LRS 18/11/2013
          		EET->(RecLock("EET", .F.))//LRS 18/11/2013
				If !(lRet := AvStAction("016"))
					EET->(MsUnlock())//LRS 18/11/2013
            		Exit
         		EndIf
         		EET->(MsUnlock())//LRS 18/11/2013
            EndIf
      EndIf   
      EET->(DbSkip())
   EndDo
EndIf

RestOrd(aOrd)

Return lRet

/*
Funcao      : AE100VlrSCob()
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 12/11/2012
*/
*------------------------*
Function AE100VlrSCob()
*------------------------*

If M->EEC_MPGEXP == "006"
   nTotVlrSCob := M->EEC_TOTPED
Else
   nTotVlrSCob := 0
EndIf

Return Nil

/*
Programa   : AE100ESS()
Objetivo   : Integrar o embarque ao módulo SIGAESS (Easy Siscoserv) para geração do processo de aquisição e da invoice relativo a cada despesa internacional do embarque
Parâmetros : cEmb - Embarque, nOpc - Operação a ser realizada
Autor      : Rafael Ramos Capuano
Data       : 09/08/2013 - 10:20
Revisão    : 13/12/2013 - 13:42
*/

Function AE100ESS(cEmb,nOpc)
Local aCab          := {}
Local aOrd          := SaveOrd({"EXL","EJW","SYB","EEC","EEQ"})
Local aItens        := {}
Local cCodDesp      := ""
Local cCodAux       := ""
Local cProc         := ""
Local lExistProc    := .F.
Local lAtuaProc     := .F.
Local nOpcAux       := nOpc
Local nRecEEC       := EEC->(Recno())
Local nRecEXL       := EXL->(Recno())
Local nRecEEQ       := EEQ->(Recno()) 
Local cEvComiss     := ""
Local cInvoice      := AvKey(EEC->EEC_NRINVO,"EEQ_NRINVO")
Local cPreemb       := AvKey(EEC->EEC_PREEMB,"EEQ_PREEMB")
Local aOrdEEQ       := {}
Default cEmb        := ""
Private lMsErroAuto := .F.
Private cCodPrdEC6  := ""
EEC->(DbSetOrder(1)) //EEC_FILIAL + EEC_PREEMB
EXL->(DbSetOrder(1)) //EXL_FILIAL + EXL_PREEMB
EJW->(DbSetOrder(1)) //EJW_FILIAL + EJW_TPPROC + EJW_PROCES
SYB->(DbSetOrder(1)) //YB_FILIAL  + YB_DESP
If SIX->(dbSeek("EEB2"))
   EEB->(DbSetOrder(2)) //EEB_FILIAL + EEB_PEDIDO + EEB_OCORRE + EEB_FORNEC + EEB_LOJAF + EEB_TIPOAG + EEB_TIPCOM 
EndIf
EC6->(DbSetOrder(1)) //EC6_FILIAL + EC6_TPMODU + EC6_ID_CAM + EC6_IDENTC

Begin Sequence
If Empty(cEmb) .Or. ValType(nOpc) <> "N" .Or. !(EXL->(FieldPos("EXL_NBSFR")) > 0 .And. EXL->(FieldPos("EXL_NBSSE")) > 0 .And. EXL->(FieldPos("EXL_NBSFA")) > 0) .Or. !EXL->(DbSeek(xFilial("EXL")+AvKey(cEmb,"EXL_PREEMB")))
   Break
EndIf
       
//RRC - 17/12/2013 - Verifica se existe algum processo de serviços cuja despesa já foi excluída do embarque
//A chave do Processo é composta pelo Processo do Embarque mais o caractere "/" e o código da despesa, logo verifica todos os processos que podem ter sido
//gerados por esse embarque, por isso o uso do AllTrim()
If EJW->(DbSeek(xFilial("EJW")+"A"+AllTrim(cEmb))) .And. AllTrim(EJW->EJW_ORIGEM) == "SIGAEEC"	
   Do While EJW->(!Eof()) .And. EJW->EJW_FILIAL == xFilial("EJW") .And. EJW->EJW_TPPROC == "A" .And. AllTrim(EJW->EJW_ORIGEM) == "SIGAEEC" .And. AllTrim(cEmb) == SubStr(EJW->EJW_PROCES,1,Len(AllTrim(cEmb)))
      cCodDesp := SubStr(EJW->EJW_PROCES,Len(AllTrim(cEmb))+2,AvSx3("YB_DESP",AV_TAMANHO))
      If !(cCodDesp $ "120/121/122")
         If !EXL->(DbSeek(xFilial("EXL")+AvKey(cEmb,"EXL_PREEMB")))
            cCodDesp := SubStr(EJW->EJW_PROCES,Len(AllTrim(cEmb))+2,AvSx3("YB_DESP",AV_TAMANHO))
            Do Case
               Case cCodDesp == "102"
                  cCodAux := "FR"
               Case cCodDesp == "103"
                  cCodAux := "SE"
               Case cCodDesp == "333"
                  cCodAux := "FA"
               Case cCodDesp == "411"
                  cCodAux := "DI"
            EndCase
            aCab   := MontaCapa(cCodAux,EXCLUIR,EJW->EJW_PROCES)
            aItens := MontaItens(cCodAux,EXCLUIR,cCodDesp,EJW->EJW_PROCES)
            If AeGerParc(cCodAux,EXCLUIR,EJW->EJW_PROCES) .And. AeGerInv(cCodAux,EXCLUIR,EJW->EJW_PROCES)
               MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,EXCLUIR) 
            EndIf
         EndIf
      Else
         /*NCF - 06/10/2015 - [P1] - Verificação de Agentes/Comissões exclusos do embarque */
         cCodAux := cCodDesp
         If !EEB->(DbSeek( xfilial("EEB") + AvKey(cEmb,"EEB_PEDIDO") + AvKey("Q","EEB_OCORRE") + AvKey(EJW->EJW_EXPORT,"EEB_FORNEC" ) + AvKey(EJW->EJW_LOJEXP,"EEB_LOJAF" ) + AvKey("3-AGENTE (RECEBEDOR COMIS","EEB_TIPOAG")  + AvKey(If(cCodDesp == '120','1', If(cCodDesp=='121','2','3') ),"EEB_TIPCOM")  )) 
            aCab   := MontaCapa(cCodAux,EXCLUIR,EJW->EJW_PROCES)
            aItens := MontaItens(cCodAux,EXCLUIR,cCodDesp,EJW->EJW_PROCES)
            If AeGerParc(cCodAux,EXCLUIR,EJW->EJW_PROCES) .And. AeGerInv(cCodAux,EXCLUIR,EJW->EJW_PROCES)
               MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,EXCLUIR) 
            EndIf      
         EndIf
      
      EndIf
      EJW->(DbSkip())
   EndDo
EndIf

//A integração somente ocorrerá caso hajam despesas internacionais
If !EEC->(DbSeek(xFilial("EEC")+cEmb)) .Or. Empty(EEC->EEC_DTEMBA) 
   nOpc := EXCLUIR
EndIf
   
//Despesa Internacional de Frete
If SYB->(DbSeek(xFilial("SYB")+"102")) //Pesquisa se existe a despesa de frete
   cCodDesp := AllTrim(SYB->YB_DESP)
Else
   cCodDesp := ""
EndIf
cProc := AllTrim(      If( Empty(EEC->EEC_PREEMB), M->EEC_PREEMB,  EEC->EEC_PREEMB    ))+"/"+cCodDesp  //NCF - 07/10/2015 - [Cod. Preventivo] - Verificar porque o EEC->EEC_PREEMB está vazio neste ponto.
   
If !Empty(cCodDesp) 
   lExistProc := EJW->(DbSeek(xFilial("EJW")+"A"+AvKey(cProc,"EJW_PROCES"))) .And. AllTrim(EJW->EJW_ORIGEM) == "SIGAEEC"
   lAltProc   := (nOpc == ALTERAR .And. !((Empty(EXL->EXL_VDFR) .Or. Empty(EXL->EXL_NBSFR) .Or. Empty(EXL->EXL_FOFR) .Or. Empty(EXL->EXL_LFFR) .Or. Empty(EXL->EXL_PAFR)) .And. !lExistProc))
    
   If (nOpc == INCLUIR .And. !Empty(EEC->EEC_DTEMBA) .And. !Empty(EXL->EXL_VDFR) .And. !Empty(EXL->EXL_NBSFR) .And. !Empty(EXL->EXL_FOFR) .And. !Empty(EXL->EXL_LFFR) .And. !Empty(EXL->EXL_PAFR)) .Or. lAltProc .Or. (nOpc == EXCLUIR .And. lExistProc)
      //Caso esteja alterando o embarque retirando o valor da despesa e o processo equivalente já tiver sido cadastrado no SIGAESS, será realizada a exclusão do mesmo
      //Se estiver alterando o embarque incluindo um valor da despesa, ou seja, processo ainda não gerado no SIGAESS, o sistema já entende que é uma inclusão      
      //Verifica campos obrigatórios para o Processo no SIGAESS
      If nOpc == ALTERAR .And. (Empty(EXL->EXL_VDFR) .Or. Empty(EXL->EXL_NBSFR) .Or. Empty(EXL->EXL_FOFR) .Or. Empty(EXL->EXL_LFFR) .Or. Empty(EXL->EXL_PAFR))
         nOpcAux := EXCLUIR
      Else
         nOpcAux := nOpc
      EndIf
      aCab    := MontaCapa("FR",nOpcAux,cProc)
      aItens  := MontaItens("FR",nOpcAux,cCodDesp,cProc)
      If nOpcAux <> EXCLUIR .And. !(nOpcAux == ALTERAR .And. lExistProc)
         MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux) 
         If !lMsErroAuto
            If AeGerInv("FR",nOpcAux,cProc)
               AeGerParc("FR",nOpcAux,cProc) 
            EndIf
            If EJX->EJX_VL_MOE <> M->EEC_FRPREV .and. !( AvFlags("INTEG_EEC_X_ESS_DESP_E_COMISS") .And. !Empty(EXL->EXL_MDFR) .And. !Empty(EXL->EXL_SMOEFR) .And. EXL->EXL_MDFR <>  EXL->EXL_SMOEFR )  //LRS - 28/07/2014 - Correção de Valores caso a moeda de despesa seja diferente da moeda do embarque
            	CorrSaldo(cProc,aItens[1][12][2]/aItens[1][13][2],aItens[1][12][2],aCab[3][2],aItens[1][2][2])                                                                                         //NCF - 15/10/2015 - Não corrigir saldo quando moeda da despesa for diferente da moeda do Fornecedor
            EndIF
         EndIf
         //Caso seja uma exclusão ou alteração de um processo já existente no SIGAESS deve atualizar a invoice primeiro.
         //É importante alterar a invoice primeiro porque o valor da despesa pode ser menor do que o atual, no SIGAESS, não pode alterar o valor do processo
         //caso na invoice o mesmo seja maior
      ElseIf nOpcAux == EXCLUIR .And. AeGerParc("FR",nOpcAux,cProc) .And. AeGerInv("FR",nOpcAux,cProc)
         MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux) 
      ElseIf nOpcAux <> EXCLUIR .And. AeGerInv("FR",nOpcAux,cProc) .And. AeGerParc("FR",nOpcAux,cProc)
         MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux)
      EndIf
      aCab    := {}
      aItens  := {}
   EndIf
EndIf      
   
//Despesa Internacional de Seguro
If SYB->(DbSeek(xFilial("SYB")+"103")) //Pesquisa se existe a despesa de seguro
   cCodDesp := AllTrim(SYB->YB_DESP)
Else
   cCodDesp := ""
EndIf
cProc := AllTrim(      If( Empty(EEC->EEC_PREEMB), M->EEC_PREEMB,  EEC->EEC_PREEMB    ))+"/"+cCodDesp  //NCF - 07/10/2015 - [Cod. Preventivo] - Verificar porque o EEC->EEC_PREEMB está vazio neste ponto.
   
If !Empty(cCodDesp)
   lExistProc := EJW->(DbSeek(xFilial("EJW")+"A"+AvKey(cProc,"EJW_PROCES"))) .And. AllTrim(EJW->EJW_ORIGEM) == "SIGAEEC"
   lAltProc   := (nOpc == ALTERAR .And. !((Empty(EXL->EXL_VDSE) .Or. Empty(EXL->EXL_NBSSE) .Or. Empty(EXL->EXL_FOSE) .Or. Empty(EXL->EXL_LFSE) .Or. Empty(EXL->EXL_PASE)) .And. !lExistProc))
         
   If (nOpc == INCLUIR .And. !Empty(EEC->EEC_DTEMBA) .And. !Empty(EXL->EXL_VDSE) .And. !Empty(EXL->EXL_NBSSE) .And. !Empty(EXL->EXL_FOSE) .And. !Empty(EXL->EXL_LFSE) .And. !Empty(EXL->EXL_PASE)) .Or. lAltProc .Or.  (nOpc == EXCLUIR .And. lExistProc)
      //Caso esteja alterando o embarque retirando o valor da despesa e o processo equivalente já tiver sido cadastrado no SIGAESS, será realizada a exclusão do mesmo
      //Se estiver alterando o embarque incluindo um valor da despesa, ou seja, processo ainda não gerado no SIGAESS, o sistema já entende que é uma inclusão      
      //Verifica campos obrigatórios para o Processo no SIGAESS
      If nOpc == ALTERAR .And. (Empty(EXL->EXL_VDSE) .Or. Empty(EXL->EXL_NBSSE) .Or. Empty(EXL->EXL_FOSE) .Or. Empty(EXL->EXL_LFSE) .Or. Empty(EXL->EXL_PASE))
         nOpcAux := EXCLUIR
      Else
         nOpcAux := nOpc
      EndIf
      aCab   := MontaCapa("SE",nOpcAux,cProc)
      aItens := MontaItens("SE",nOpcAux,cCodDesp,cProc)
      //Se estiver alterando o embarque incluindo um valor da despesa, ou seja, processo ainda não gerado no SIGAESS, o sistema já entende que é uma inclusão      
      If nOpcAux <> EXCLUIR .And. !(nOpcAux == ALTERAR .And. lExistProc)
         MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux) 
         If !lMsErroAuto
            If AeGerInv("SE",nOpcAux,cProc) 
               AeGerParc("SE",nOpcAux,cProc) 
            EndIf
            If EJX->EJX_VL_MOE <> M->EEC_SEGPRE .and. !( AvFlags("INTEG_EEC_X_ESS_DESP_e_COMISS") .And. !Empty(EXL->EXL_MDSE) .And. !Empty(EXL->EXL_SMOESE) .And. EXL->EXL_MDSE <>  EXL->EXL_SMOESE )  //LRS - 28/07/2014 - Correção de Valores caso a moeda de despesa seja diferente da moeda do embarque
            	CorrSaldo(cProc,aItens[1][12][2]/aItens[1][13][2],aItens[1][12][2],aCab[3][2],aItens[1][2][2])                                                                                         //NCF - 15/10/2015 - Não corrigir saldo quando moeda da despesa for diferente da moeda do Fornecedor
            EndIF          
         EndIf
      //Caso seja uma exclusão ou alteração de despesa que já possui um processo no SIGAESS, deve atualizar a invoice primeiro
      ElseIf nOpcAux == EXCLUIR .And. AeGerParc("SE",nOpcAux,cProc) .And. AeGerInv("SE",nOpcAux,cProc)
         MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux)
      ElseIf nOpcAux <> EXCLUIR .And. AeGerInv("SE",nOpcAux,cProc) .And. AeGerParc("SE",nOpcAux,cProc)
         MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux) 
      EndIf
      aCab    := {}
      aItens  := {}
   EndIf
EndIf      
   
//Despesa Internacional de Frete Adicional
If SYB->(DbSeek(xFilial("SYB")+"333")) //Pesquisa se existe a despesa de frete adicional
   cCodDesp := AllTrim(SYB->YB_DESP)
Else
   cCodDesp := ""
EndIf
cProc := AllTrim(      If( Empty(EEC->EEC_PREEMB), M->EEC_PREEMB,  EEC->EEC_PREEMB    ))+"/"+cCodDesp  //NCF - 07/10/2015 - [Cod. Preventivo] - Verificar porque o EEC->EEC_PREEMB está vazio neste ponto.
   
If !Empty(cCodDesp)
   lExistProc := EJW->(DbSeek(xFilial("EJW")+"A"+AvKey(cProc,"EJW_PROCES"))) .And. AllTrim(EJW->EJW_ORIGEM) == "SIGAEEC"
   lAltProc   := (nOpc == ALTERAR .And. !((Empty(EXL->EXL_VDFA) .Or. Empty(EXL->EXL_NBSFA) .Or. Empty(EXL->EXL_FOFA) .Or. Empty(EXL->EXL_LFFA) .Or. Empty(EXL->EXL_PAFA)) .And. !lExistProc))
   
   If (nOpc == INCLUIR .And. !Empty(EEC->EEC_DTEMBA) .And. !Empty(EXL->EXL_VDFA) .And. !Empty(EXL->EXL_NBSFA) .And. !Empty(EXL->EXL_FOFA) .And. !Empty(EXL->EXL_LFFA) .And. !Empty(EXL->EXL_PAFA)) .Or. lAltProc .Or. (nOpc == EXCLUIR .And. lExistProc)
      //Caso esteja alterando o embarque retirando o valor da despesa e o processo equivalente já tiver sido cadastrado no SIGAESS, será realizada a exclusão do mesmo
      //Se estiver alterando o embarque incluindo um valor da despesa, ou seja, processo ainda não gerado no SIGAESS, o sistema já entende que é uma inclusão      
      //Verifica campos obrigatórios para o Processo no SIGAESS
      If nOpc == ALTERAR .And. (Empty(EXL->EXL_VDFA) .Or. Empty(EXL->EXL_NBSFA) .Or. Empty(EXL->EXL_FOFA) .Or. Empty(EXL->EXL_LFFA) .Or. Empty(EXL->EXL_PAFA))
         nOpcAux := EXCLUIR
      Else
         nOpcAux := nOpc
      EndIf
      aCab   := MontaCapa("FA",nOpcAux,cProc)
      aItens := MontaItens("FA",nOpcAux,cCodDesp,cProc)
      //Se estiver alterando o embarque incluindo um valor da despesa, ou seja, processo ainda não gerado no SIGAESS, o sistema já entende que é uma inclusão      
      If nOpcAux <> EXCLUIR .And. !(nOpcAux == ALTERAR .And. lExistProc)
         MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux) 
         If !lMsErroAuto
            If AeGerInv("FA",nOpcAux,cProc) 
               AeGerParc("FA",nOpcAux,cProc)
            EndIf
            If EJX->EJX_VL_MOE <> M->EEC_FRPCOM .and. !( AvFlags("INTEG_EEC_X_ESS_DESP_e_COMISS") .And. !Empty(EXL->EXL_MDFA) .And. !Empty(EXL->EXL_SMOEFA) .And. EXL->EXL_MDFA <>  EXL->EXL_SMOEFA )  //LRS - 28/07/2014 - Correção de Valores caso a moeda de despesa seja diferente da moeda do embarque
            	CorrSaldo(cProc,aItens[1][12][2]/aItens[1][13][2],aItens[1][12][2],aCab[3][2],aItens[1][2][2])                                                                                         //NCF - 15/10/2015 - Não corrigir saldo quando moeda da despesa for diferente da moeda do Fornecedor
            EndIF	
         EndIf
      //Caso seja uma exclusão ou alteração de despesa que já possui um processo no SIGAESS, deve atualizar a invoice primeiro
      ElseIf nOpcAux == EXCLUIR .And. AeGerParc("FA",nOpcAux,cProc) .And. AeGerInv("FA",nOpcAux,cProc)
         MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux) 
      ElseIf nOpcAux <> EXCLUIR .And. AeGerInv("FA",nOpcAux,cProc) .And. AeGerParc("FA",nOpcAux,cProc)
         MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux) 
      EndIf
      aCab    := {}
      aItens  := {}
   EndIf   
EndIf
//NOPADO por RRC - 16/08/2013 - Não há o tratamento para este tipo de despesa com o SIGAESS
//Outras despesas internacionais
/*If SYB->(DbSeek(xFilial("SYB")+"411")) //Pesquisa se existe a despesa equivalente a "outras despesas"
   cCodDesp := AllTrim(SYB->YB_DESP)
Else
   cCodDesp := ""
EndIf
cProc := AllTrim(EEC->EEC_PREEMB)+"/"+cCodDesp
   
//RRC - 16/08/2013 - Não foi criado o campo EXL_NBSDI pois ainda não há o tratamento para este tipo de despesa com o SIGAESS
If !Empty(cCodDesp)
   lExistProc := EJW->(DbSeek(xFilial("EJW")+"A"+AvKey(cProc,"EJW_PROCES"))) .And. AllTrim(EJW->EJW_ORIGEM) == "SIGAEEC"
   lAltProc   := (nOpc == ALTERAR .And. !((Empty(EXL->EXL_VDDI) .Or. Empty(EXL->EXL_NBSDI) .Or. Empty(EXL->EXL_FODI) .Or. Empty(EXL->EXL_LFDI) .Or. Empty(EXL->EXL_PADI)) .And. !lExistProc))
  
   If (nOpc == INCLUIR .And. !Empty(EEC->EEC_DTEMBA) .And. !Empty(EXL->EXL_VDDI) .And. !Empty(EXL->EXL_NBSDI) .And. !Empty(EXL->EXL_FODI) .And. !Empty(EXL->EXL_LFDI) .And. !Empty(EXL->EXL_PADI)) .Or. lAltProc .Or. (nOpc == EXCLUIR .And. lExistProc)
      //Caso esteja alterando o embarque retirando o valor da despesa e o processo equivalente já tiver sido cadastrado no SIGAESS, será realizada a exclusão do mesmo
      //Se estiver alterando o embarque incluindo um valor da despesa, ou seja, processo ainda não gerado no SIGAESS, o sistema já entende que é uma inclusão      
      //Verifica campos obrigatórios para o Processo no SIGAESS
      If nOpc == ALTERAR .And. (Empty(EXL->EXL_VDDI) .Or. Empty(EXL->EXL_NBSDI) .Or. Empty(EXL->EXL_FODI) .Or. Empty(EXL->EXL_LFDI) .Or. Empty(EXL->EXL_PADI))
         nOpcAux := EXCLUIR
      Else
         nOpcAux := nOpc
      EndIf
      aCab    := MontaCapa("DI",nOpcAux,cProc)
      aItens  := MontaItens("DI",nOpcAux,cCodDesp,cProc)
      //Se estiver alterando o embarque incluindo um valor da despesa, ou seja, processo ainda não gerado no SIGAESS, o sistema já entende que é uma inclusão      
      If nOpcAux <> EXCLUIR .And. !(nOpcAux == ALTERAR .And. lExistProc)
         MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux) 
         If !lMsErroAuto
            If AeGerInv("DI",nOpcAux,cProc) 
               AeGerParc("DI",nOpcAux,cProc)
            EndIf
         EndIf
      //Caso seja uma exclusão ou alteração de despesa que já possui um processo no SIGAESS, deve atualizar a invoice primeiro
      ElseIf nOpcAux == EXCLUIR .And. AeGerParc("DI",nOpcAux,cProc) .And. AeGerInv("DI",nOpcAux,cProc)
         MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux) 
      ElseIf nOpcAux <> EXCLUIR .And. AeGerInv("DI",nOpcAux,cProc) .And. AeGerParc("DI",nOpcAux,cProc)
         MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux) 
      EndIf 
      aCab    := {}
      aItens  := {}
   EndIf
EndIf*/   
/*
//Despesa Internacional de Frete Adicional
If SYB->(DbSeek(xFilial("SYB")+"333")) //Pesquisa se existe a despesa de frete adicional
   cCodDesp := AllTrim(SYB->YB_DESP)
Else
   cCodDesp := ""
EndIf
cProc := AllTrim(EEC->EEC_PREEMB)+"/"+cCodDesp
   
If !Empty(cCodDesp)
   lExistProc := EJW->(DbSeek(xFilial("EJW")+"A"+AvKey(cProc,"EJW_PROCES"))) .And. AllTrim(EJW->EJW_ORIGEM) == "SIGAEEC"
   lAltProc   := (nOpc == ALTERAR .And. !((Empty(EXL->EXL_VDFA) .Or. Empty(EXL->EXL_NBSFA) .Or. Empty(EXL->EXL_FOFA) .Or. Empty(EXL->EXL_LFFA) .Or. Empty(EXL->EXL_PAFA)) .And. !lExistProc))
   
   If (nOpc == INCLUIR .And. !Empty(EEC->EEC_DTEMBA) .And. !Empty(EXL->EXL_VDFA) .And. !Empty(EXL->EXL_NBSFA) .And. !Empty(EXL->EXL_FOFA) .And. !Empty(EXL->EXL_LFFA) .And. !Empty(EXL->EXL_PAFA)) .Or. lAltProc .Or. (nOpc == EXCLUIR .And. lExistProc)
      //Caso esteja alterando o embarque retirando o valor da despesa e o processo equivalente já tiver sido cadastrado no SIGAESS, será realizada a exclusão do mesmo
      //Se estiver alterando o embarque incluindo um valor da despesa, ou seja, processo ainda não gerado no SIGAESS, o sistema já entende que é uma inclusão      
      //Verifica campos obrigatórios para o Processo no SIGAESS
      If nOpc == ALTERAR .And. (Empty(EXL->EXL_VDFA) .Or. Empty(EXL->EXL_NBSFA) .Or. Empty(EXL->EXL_FOFA) .Or. Empty(EXL->EXL_LFFA) .Or. Empty(EXL->EXL_PAFA))
         nOpcAux := EXCLUIR
      Else
         nOpcAux := nOpc
      EndIf
      aCab   := MontaCapa("FA",nOpcAux,cProc)
      aItens := MontaItens("FA",nOpcAux,cCodDesp,cProc)
      //Se estiver alterando o embarque incluindo um valor da despesa, ou seja, processo ainda não gerado no SIGAESS, o sistema já entende que é uma inclusão      
      If nOpcAux <> EXCLUIR .And. !(nOpcAux == ALTERAR .And. lExistProc)
         MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux) 
         If !lMsErroAuto
            If AeGerInv("FA",nOpcAux,cProc) 
               AeGerParc("FA",nOpcAux,cProc)
            EndIf
            If EJX->EJX_VL_MOE <> M->EEC_FRPCOM //LRS - 28/07/2014 - Correção de Valores caso a moeda de despesa seja diferente da moeda do embarque
            	CorrSaldo(cProc,aItens[1][12][2]/aItens[1][13][2],aItens[1][12][2],aCab[3][2],aItens[1][2][2])
            EndIF	
         EndIf
      //Caso seja uma exclusão ou alteração de despesa que já possui um processo no SIGAESS, deve atualizar a invoice primeiro
      ElseIf nOpcAux == EXCLUIR .And. AeGerParc("FA",nOpcAux,cProc) .And. AeGerInv("FA",nOpcAux,cProc)
         MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux) 
      ElseIf nOpcAux <> EXCLUIR .And. AeGerInv("FA",nOpcAux,cProc) .And. AeGerParc("FA",nOpcAux,cProc)
         MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux) 
      EndIf
      aCab    := {}
      aItens  := {}
   EndIf   
EndIf*/
///NCF - 06/10/2015 - [P2] - Verificação de Inclusão/Alteração de PAS de Comissões no SISCOSERV
//Comissões 
If Empty(cEmb) .Or. ValType(nOpc) <> "N" .Or. !(EC6->(FieldPos("EC6_PRDSIS")) > 0) .Or. !EEB->(DbSeek(xFilial("EEB")+AvKey(cEmb,"EEB_PEDIDO")))
   Break
EndIf 

Do While EEB->(!Eof()) .and. EEB->EEB_FILIAL == xFilial("EEB") .And. EEB->EEB_PEDIDO == AvKey(cEmb,"EEB_PEDIDO")

   Do Case
      Case EEB->EEB_TIPCOM == '1'
         cEvComiss := '120'
      Case EEB->EEB_TIPCOM == '2'
         cEvComiss := '121'      
      Case EEB->EEB_TIPCOM == '3'
         cEvComiss := '122'      
   End Case

   If EC6->(DbSeek(xFilial("EC6")+AvKey("EXPORT","EC6_TPMODU")+ AvKey(cEvComiss,"EC6_ID_CAM") )) //Pesquisa se existe a comissão
      cCodDesp := AllTrim(EC6->EC6_ID_CAM)
      cCodPrdEC6 := EC6->EC6_PRDSIS
   Else
      cCodDesp := ""
   EndIf
   cProc := AllTrim(      If( Empty(EEC->EEC_PREEMB), M->EEC_PREEMB,  EEC->EEC_PREEMB    ))+"/"+cCodDesp  //NCF - 07/10/2015 - [Cod. Preventivo] - Verificar porque o EEC->EEC_PREEMB está vazio neste ponto.
   
   If !Empty(cCodDesp) 
      lExistProc := EJW->(DbSeek(xFilial("EJW")+"A"+AvKey(cProc,"EJW_PROCES"))) .And. AllTrim(EJW->EJW_ORIGEM) == "SIGAEEC"
      lAltProc   := (nOpc == ALTERAR .And. !((Empty(EEB->EEB_TOTCOM) .Or. Empty(EC6->EC6_PRDSIS) .Or. Empty(EEB->EEB_FORNEC) .Or. Empty(EEB->EEB_LOJAF)) .And. !lExistProc))
    
      If (nOpc == INCLUIR .And. !Empty(EEC->EEC_DTEMBA) .And. !Empty(EEB->EEB_TOTCOM) .And. !Empty(EC6->EC6_PRDSIS) .And. !Empty(EEB->EEB_FORNEC) .And. !Empty(EEB->EEB_LOJAF)) .Or. lAltProc .Or. (nOpc == EXCLUIR .And. lExistProc)
         //Caso esteja alterando o embarque retirando o valor da despesa e o processo equivalente já tiver sido cadastrado no SIGAESS, será realizada a exclusão do mesmo
         //Se estiver alterando o embarque incluindo um valor da despesa, ou seja, processo ainda não gerado no SIGAESS, o sistema já entende que é uma inclusão      
         //Verifica campos obrigatórios para o Processo no SIGAESS
         If nOpc == ALTERAR .And. (Empty(EEB->EEB_TOTCOM) .Or. Empty(EC6->EC6_PRDSIS) .Or. Empty(EEB->EEB_FORNEC) .Or. Empty(EEB->EEB_LOJAF))
            nOpcAux := EXCLUIR
         Else
            nOpcAux := nOpc
         EndIf
         aCab    := MontaCapa(cEvComiss,nOpcAux,cProc)
         aItens  := MontaItens(cEvComiss,nOpcAux,cCodDesp,cProc)
         If nOpcAux <> EXCLUIR .And. !(nOpcAux == ALTERAR .And. lExistProc)
            MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux) 
            If !lMsErroAuto
               If AeGerInv(cEvComiss,nOpcAux,cProc)
                  //NCF - 07/10/2015 - [P6] - Caso seja Comissão a deduzir, acessar o câmbio do SIGAEEC e gravar dados da liquidação 
                  If cEvComiss == "122"
                     aOrdEEQ  := SaveOrd("EEQ")
                     cParc    := EEQ->EEQ_PARC
                     EEQ->(DbSetOrder(5)) //EEQ_FILIAL+EEQ_NRINVO+EEQ->EEQ_PREEMB+EEQ_PARC
                     If EEQ->(DbSeek(xFilial("EEQ")+AvKey(cInvoice,"EEQ_NRINVO")+AvKey(cEvcomiss,"EEQ_EVENT") ))
                        Do While !EEQ->(Eof()) .And. EEQ->(EEQ_FILIAL+EEQ_NRINVO+EEQ_EVENT) == xFilial("EEQ")+AvKey(cInvoice,"EEQ_NRINVO")+AvKey(cEvComiss,"EEQ_EVENT")
                           EEQ->(RecLock("EEQ",.F.))
                           EEQ->EEQ_PGT := EEC->EEC_DTEMBA
                           EEQ->EEQ_TX  := BuscaTaxa(EEC->EEC_MOEDA,EEC->EEC_DTEMBA,,.F.)
                           EEQ->EEQ_EQVL:= EEQ->EEQ_VL * EEQ->EEQ_TX
                           EEQ->(MsUnlock())
                           EEQ->(DbSkip())         
                        EndDo
                     EndIf
                     RestOrd(aOrdEEQ,.T.)
                  EndIf  
                  /**/
                  //NCF - 07/10/2015 - [P7] - Caso seja Comissão a deduzir, após liquidado o câmbio do SIGAEEC, preparar dados e integrar liquidação do câmbio de serviço 
                  /**/                 
                  AeGerParc(cEvComiss,nOpcAux,cProc)        
               EndIf
               /*If EJX->EJX_VL_MOE <> M->EEC_FRPREV  //LRS - 28/07/2014 - Correção de Valores caso a moeda de despesa seja diferente da moeda do embarque
                  CorrSaldo(cProc,aItens[1][12][2]/aItens[1][13][2],aItens[1][12][2],aCab[3][2],aItens[1][2][2])
               EndIF*/
            EndIf
            //Caso seja uma exclusão ou alteração de um processo já existente no SIGAESS deve atualizar a invoice primeiro.
            //É importante alterar a invoice primeiro porque o valor da despesa pode ser menor do que o atual, no SIGAESS, não pode alterar o valor do processo
            //caso na invoice o mesmo seja maior
         ElseIf nOpcAux == EXCLUIR .And. AeGerParc(cEvComiss,nOpcAux,cProc) .And. AeGerInv(cEvComiss,nOpcAux,cProc)
            //NCF - 07/10/2015 - [P8] - Caso seja Comissão a deduzir, realizar primeiro o estorno da liquidação do câmbio de serviço
            
            //NCF - 07/10/2015 - [P9] - Caso seja Comissão a deduzir, após realizado o estorno da liquidação do câmbio de serviço, gravar dados de est. liquidação na parcela do SIGAEEC.
            
            MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux) 
         ElseIf nOpcAux <> EXCLUIR .And. AeGerInv(cEvComiss,nOpcAux,cProc) .And. AeGerParc(cEvComiss,nOpcAux,cProc)
            MSExecAuto({|a,b,c,d| EICPS400(a,b,c,d)},aCab,aItens,,nOpcAux)
         EndIf
         aCab    := {}
         aItens  := {}
      EndIf
   EndIf
   
   EEB->(DbSkip()) 
EndDo    

      
End Sequence
EXL->(DbGoTo(nRecEXL))
EEC->(DbGoTo(nRecEEC))
EEQ->(DbGoTo(nRecEEQ))
RestOrd(aOrd,.T.)

Return Nil

/*
Programa   : MontaCapa()
Objetivo   : Montar dados da capa do embarque para integração com o módulo SIGAESS (Easy Siscoserv) para geração do processo de aquisição e da invoice 
Parâmetros : cDesp - Tipo de Despesa, nOpcAux - Tipo de Operação, cProc - Chave do Processo
Autor      : Rafael Ramos Capuano
Data       : 12/08/2013 - 11:20:00
*/

Static Function MontaCapa(cDesp,nOpcAux,cProc)
Local aCab   := {}
Local cPag := "" //LRS - 24/07/2014 - Variavel para Cod. Pag 

If GetMv("MV_EECFAT",,.F.)  //LRS - 24/07/2014 - verificação da integração com Protheus
	SY6->(DBSETORDER(1))  
	If !(cDesp $ "120/121/122")
	   SY6->(DBSEEK(XFILIAL("SY6")+&("EXL->EXL_CP"+cDesp)+STR(&("EXL->EXL_DP"+cDesp),3,0)))
	Else
	   SY6->(DbSeek(xFilial("SY6") + EEC->EEC_COND2 ))
	EndIf 
	cPag := SY6->Y6_SIGSE4    // RMD - 01/09/2014
EndIF	

If !Empty(cDesp)
   aAdd(aCab,{'EJW_FILIAL',xFilial("EJW")                             ,NIL})
   aAdd(aCab,{'EJW_PROCES',AvKey(cProc,"EJW_PROCES")                  ,NIL})
   aAdd(aCab,{'EJW_TPPROC',"A"                                        ,NIL})
   aAdd(aCab,{'EJW_ORIGEM',"SIGAEEC"                                  ,NIL})
   //Se for uma exclusão, não é necessário passar todos os campos da tabela 
   If nOpcAux <> EXCLUIR
      If !(cDesp $ "120/121/122")
         //RMD - ROADMAP: C1 - 25/05/15 - Considera os campos específicos para fornecedor internacional
         If EXL->(FieldPos("EXL_FINT"+cDesp) > 0 .And. FieldPos("EXL_FLOJ"+cDesp) > 0 .And. !Empty(&("EXL->EXL_FINT"+cDesp)) .And. !Empty(&("EXL->EXL_FLOJ"+cDesp)))
            aAdd(aCab,{'EJW_EXPORT',&("EXL->EXL_FINT"+cDesp)                  ,NIL})
            aAdd(aCab,{'EJW_LOJEXP',&("EXL->EXL_FLOJ"+cDesp)                  ,NIL})
         Else
            aAdd(aCab,{'EJW_EXPORT',&("EXL->EXL_FO"+cDesp)                  ,NIL})
            aAdd(aCab,{'EJW_LOJEXP',&("EXL->EXL_LF"+cDesp)                  ,NIL})
         EndIf
         //RMD - ROADMAP: C1 - 30/06/15 - Campos para informar a moeda do Pedido de Serviços
         If EXL->(FieldPos("EXL_SMOE"+cDesp) > 0 .And. FieldPos("EXL_SPAR"+cDesp) > 0 .And. FieldPos("EXL_SVAL"+cDesp) > 0) .And.;
            !Empty(&("EXL->EXL_SMOE"+cDesp)) .And. &("EXL->EXL_SPAR"+cDesp) > 0 .And. &("EXL->EXL_SVAL"+cDesp) > 0
            aAdd(aCab,{'EJW_MOEDA' ,&("EXL->EXL_SMOE"+cDesp)                 ,NIL})
         Else
	        aAdd(aCab,{'EJW_MOEDA' ,&("EXL->EXL_MD"+cDesp)                  ,NIL})   
	     EndIf
         //aAdd(aCab,{'EJW_DTPROC',                                      ,NIL}) 
         aAdd(aCab,{'EJW_CONDPG' ,cPag             					  ,NIL}) //LRS - 27/06/2014 - Colocando o Cod Pag no ESS de acordo com a despesa do EEC
         //aAdd(aCab,{'EJW_COMP' ,                                       ,NIL})
      Else
         //NCF - 06/10/2015 - [P3] - Monta a Capa para Inclusão/Alteração de PAS de Comissões no SISCOSERV
         aAdd(aCab,{'EJW_EXPORT', EEB->EEB_FORNEC                 ,NIL})
         aAdd(aCab,{'EJW_LOJEXP', EEB->EEB_LOJAF                  ,NIL})
	     aAdd(aCab,{'EJW_MOEDA' , EEC->EEC_MOEDA                  ,NIL})   
         aAdd(aCab,{'EJW_CONDPG' ,cPag             				  ,NIL})      
      EndIf
   EndIf
EndIf
Return aCab

/*
Programa   : MontaItens()
Objetivo   : Montar dados dos itens do embarque para integração com o módulo SIGAESS (Easy Siscoserv) para geração do processo de aquisição e da invoice 
Parâmetros : cDesp - Tipo de Despesa, nOpcAux - Tipo de Operação, cCodDesp - Código da despesa que compõe o campo do Processo de Aquisição no Serviço, cProc - Chave do Processo    
Autor      : Rafael Ramos Capuano
Data       : 12/08/2013 - 11:24:00
*/

Static Function MontaItens(cDesp, nOpcAux, cCodDesp, cProc)
Local aItens    := {}
Local aItensAux := {}  
Local aOrd      := SaveOrd({"SA2","SYB"})
Local cPrdsis   := ""
Local cNbsComis := ""

SA2->(DbSetOrder(1)) //A2_FILIAL+A2_COD+A2_LOJA
SYB->(DbSetOrder(1)) //YB_FILIAL+YB_DESP
SB1->(DbSetOrder(1)) //B1_FILIAL+B1_COD

If !Empty(cDesp)
   aAdd(aItensAux,{'EJX_FILIAL',xFilial("EJX")                                            ,NIL})
   aAdd(aItensAux,{'EJX_SEQPRC',StrZero(1,AvSx3("EJX_SEQPRC",AV_TAMANHO))                 ,NIL})
   aAdd(aItensAux,{'EJX_PROCES',AvKey(cProc,"EJX_PROCES")                                 ,NIL}) 
   aAdd(aItensAux,{'EJX_TPPROC',"A"                                                       ,NIL})
   //Se for uma exclusão, não é necessário passar todos os campos da tabela
   If nOpcAux <> EXCLUIR 
      If !(cDesp $ "120/121/122")
         //RMD - ROADMAP: C1 - 27/04/15 - Considera o Produto informado para a Via de Transporte
         If cDesp == "FR" .And. SYQ->(FieldPos("YQ_PRDSIS")) > 0 .And. !Empty(cPrdSis := Posicione("SYQ", 1, xFilial("SYQ")+M->EEC_VIA, "YQ_PRDSIS"))
            aAdd(aItensAux,{'EJX_ITEM'  ,cPrdSis ,NIL})
         Else
            aAdd(aItensAux,{'EJX_ITEM'  ,If(SYB->(DbSeek(xFilial("SYB")+cCodDesp)),SYB->YB_PRODUTO,""),NIL})
         EndIf
      
         aAdd(aItensAux,{'EJX_MODAQU',"1"                                                    ,NIL})
         aAdd(aItensAux,{'EJX_PAIS'  ,If(SA2->(DbSeek(xFilial("SA2")+AvKey(&("EXL->EXL_FO"+cDesp),"A2_COD")+AvKey(&("EXL->EXL_LF"+cDesp),"A2_LOJA"))),SA2->A2_PAIS,""),NIL}) //País do fornecedor
         aAdd(aItensAux,{'EJX_NBS'   ,&("EXL->EXL_NBS"+cDesp)                                ,NIL})
         aAdd(aItensAux,{'EJX_DTINI' ,EEC->EEC_DTEMBA                                        ,NIL})
         //aAdd(aItensAux,{'EJX_DTFIM',                                                      ,NIL})
         aAdd(aItensAux,{'EJX_QTDE'  ,1                                                      ,NIL})

         //RMD - ROADMAP: C1 - 30/06/15 - Campos para informar a moeda do Pedido de Serviços
         If EXL->(FieldPos("EXL_SMOE"+cDesp) > 0 .And. FieldPos("EXL_SPAR"+cDesp) > 0 .And. FieldPos("EXL_SVAL"+cDesp) > 0) .And.;
                           !Empty(&("EXL->EXL_SMOE"+cDesp)) .And. &("EXL->EXL_SPAR"+cDesp) > 0 .And. &("EXL->EXL_SVAL"+cDesp) > 0
            aAdd(aItensAux,{'EJX_PRCUN' ,&("EXL->EXL_SVAL"+cDesp)                                 ,NIL}) 
            aAdd(aItensAux,{'EJX_VL_MOE',&("EXL->EXL_SVAL"+cDesp)                                 ,NIL})
            aAdd(aItensAux,{'EJX_TX_MOE',BuscaTaxa(&("EXL->EXL_SMOE"+cDesp), EEC->EEC_DTEMBA,,.F.),NIL})
         Else
            aAdd(aItensAux,{'EJX_PRCUN' ,&("EXL->EXL_VD"+cDesp)                                 ,NIL}) 
            aAdd(aItensAux,{'EJX_VL_MOE',&("EXL->EXL_VD"+cDesp)                                 ,NIL})
            aAdd(aItensAux,{'EJX_TX_MOE',BuscaTaxa(&("EXL->EXL_MD"+cDesp), EEC->EEC_DTEMBA,,.F.)/*&("EXL->EXL_PA"+cDesp)*/,NIL})   // RMD - 01/09/2014
	     EndIf
         //aAdd(aItensAux,{'EJX_VL_REA',&("EXL->EXL_VD"+cDesp)*&("EXL->EXL_PA"+cDesp),NIL})
      Else
         //NCF - 06/10/2015 - [P4] - Monta os Itens para Inclusão/Alteração de PAS de Comissões no SISCOSERV
         If !Empty(cPrdSis := Posicione("SYQ", 1, xFilial("SYQ")+M->EEC_VIA, "YQ_PRDSIS"))
            aAdd(aItensAux,{'EJX_ITEM'  ,cPrdSis                                                                                                       ,NIL})
         Else
            cPrdSis := cCodPrdEC6
            aAdd(aItensAux,{'EJX_ITEM'  ,cPrdSis                                                                                                       ,NIL})
         EndIf
         aAdd(aItensAux,{'EJX_MODAQU',"1"                                                                                                              ,NIL})
         aAdd(aItensAux,{'EJX_PAIS'  ,If(SA2->(DbSeek(xFilial("SA2")+AvKey(EEB->EEB_FORNEC,"A2_COD")+AvKey(EEB->EEB_LOJAF,"A2_LOJA"))),SA2->A2_PAIS,""),NIL}) //País do fornecedor          
         aAdd(aItensAux,{'EJX_NBS'   ,Posicione("SB5", 1, xFilial("SB5")+AvKey(cPrdSis,"B5_COD"), "B5_NBS")                                            ,NIL})         
         aAdd(aItensAux,{'EJX_DTINI' ,EEC->EEC_DTEMBA                                                                                                  ,NIL})
         aAdd(aItensAux,{'EJX_QTDE'  ,1                                                                                                                ,NIL})
         aAdd(aItensAux,{'EJX_PRCUN' ,EEB->EEB_TOTCOM                                                                                                  ,NIL}) 
         aAdd(aItensAux,{'EJX_VL_MOE',EEB->EEB_TOTCOM                                                                                                  ,NIL})
         aAdd(aItensAux,{'EJX_TX_MOE',BuscaTaxa(EEC->EEC_MOEDA, EEC->EEC_DTEMBA,,.F.)                                                                  ,NIL})
                  
      EndIf
   EndIf
   aAdd(aItens,aClone(aItensAux)) 
EndIf

RestOrd(aOrd,.T.)
Return aItens

/*
Programa   : AeGerInv()
Objetivo   : Gerar a invoice a partir do embarque quando houver integração do SIGAEEC com o SIGAESS (Easy Siscoserv) para geração do processo de aquisição e da invoice 
Parâmetros : cDesp - Tipo de Despesa, nOpcAux - Operação a ser realizada, cProc - Chave do Processo
Autor      : Rafael Ramos Capuano
Data       : 09/08/2013 - 16:18:00
*/

Static Function AeGerInv(cDesp, nOpcAux, cProc)
Local aCab          := {}
Local aItens        := {}
Local aItensAux     := {}
Local aOrd          := SaveOrd({"ELA"})
Local cForn         := ""
Local cLoja         := ""
Local nPos          := 0
Local nI            := 0
Local cChave        := ""
Private lMsErroAuto := .F.
Default cProc := ""

If !Empty(cDesp)
   If nOpcAux == EXCLUIR 
      ELA->(DbSetOrder(4)) //ELA_FILIAL+ELA_TPPROC+ELA_PROCES+ELA_NRINVO
      If !ELA->(DbSeek(xFilial("ELA")+"A"+AvKey(cProc,"ELA_PROCES")+AvKey(cProc,"ELA_NRINVO")))
         Break
      EndIf
   EndIf 
      
   //Capa do Invoice 
   aAdd(aCab,{'ELA_FILIAL',xFilial("ELA")                             ,NIL})
   aAdd(aCab,{'ELA_NRINVO',AvKey(cProc,"ELA_NRINVO")        ,NIL}) 
   aAdd(aCab,{'ELA_PROCES',AvKey(cProc,"ELA_PROCES")                  ,NIL}) 
   aAdd(aCab,{'ELA_TPPROC',"A"                                        ,NIL})
   //Campos do fornecedor e loja fazem parte da chave das tabelas ELA e ELB da invoice no SIGAESS, por isso, caso o usuário faça essa alteração no Embarque, passa
   //o conteúdo antigo para poder buscar a invoice corretamente. Posteriormente, na chamada do MsExecAuto do EICPS400, haverá a atualização dos novos dados
   //tanto no Processo como na invoice e nas demais tabelas envolvidas   
   If nOpcAux <> INCLUIR
      cChave := xFilial("ELA")+"A"+AvKey(cProc,"ELA_PROCES")+AvKey(cProc,"ELA_NRINVO")
      ELA->(DbSetOrder(4)) //ELA_FILIAL+ELA_TPPROC+ELA_PROCES+ELA_NRINVO
      If ELA->(DbSeek(cChave))
         //Busca a invoice originada do embarque
         Do While !ELA->(Eof()) .And. ELA->(ELA_FILIAL+ELA_TPPROC+ELA_PROCES+ELA_NRINVO) == cChave .And. AllTrim(ELA->ELA_ORIGEM) <> "SIGAEEC"
            ELA->(DbSkip())
         EndDo
         If ELA->(ELA_FILIAL+ELA_TPPROC+ELA_PROCES+ELA_NRINVO) == cChave .And. AllTrim(ELA->ELA_ORIGEM) == "SIGAEEC"
            cForn := ELA->ELA_EXPORT
            cLoja := ELA->ELA_LOJEXP
         EndIf
      EndIf
   EndIf
   If !(cDesp $ "120/121/122")
      aAdd(aCab,{'ELA_EXPORT',If(!Empty(cForn),cForn, &("EXL->EXL_FO"+cDesp)) ,NIL})
      aAdd(aCab,{'ELA_LOJEXP',If(!Empty(cLoja),cLoja, &("EXL->EXL_LF"+cDesp)) ,NIL})
      aAdd(aCab,{'ELA_ORIGEM',"SIGAEEC"                                       ,NIL})
      aAdd(aCab,{'ELA_INT'   ,"S"                                             ,NIL})
      //Se for uma exclusão, não é necessário passar todos os campos da tabela
      If nOpcAux <> EXCLUIR
         aAdd(aCab,{'ELA_MOEDA' ,&("EXL->EXL_MD"+cDesp)                       ,NIL})
         aAdd(aCab,{'ELA_DTEMIS',EEC->EEC_DTEMBA                              ,NIL})
         aAdd(aCab,{'ELA_TX_MOE',BuscaTaxa(&("EXL->EXL_MD"+cDesp), EEC->EEC_DTEMBA,,.F.)/*&("EXL->EXL_PA"+cDesp)*/,NIL})    // RMD - 01/09/2014
         aAdd(aCab,{'ELA_TX_PED',&("EXL->EXL_STAX"+cDesp)                     ,NIL})
      EndIf
      //Item da Invoice
      aAdd(aItensAux,{'ELB_SEQPRC',StrZero(1,AvSx3("ELB_SEQPRC",AV_TAMANHO))  ,NIL})
      aAdd(aItensAux,{'ELB_VLCAMB',&("EXL->EXL_VD"+cDesp)                     ,NIL})
      aAdd(aItensAux,{'ELB_VLEXT' ,0                                          ,NIL})
   
      aAdd(aItens,aClone(aItensAux))
   Else
      //NCF - 06/10/2015 - [P5] - Monta a Invoice para Inclusão/Alteração de PAS de Comissões no SISCOSERV 
      aAdd(aCab,{'ELA_EXPORT',EEB->EEB_FORNEC                                 ,NIL})
      aAdd(aCab,{'ELA_LOJEXP',EEB->EEB_LOJAF                                  ,NIL})
      aAdd(aCab,{'ELA_ORIGEM',"SIGAEEC"                                       ,NIL})
      aAdd(aCab,{'ELA_INT'   ,"S"                                             ,NIL})
      //Se for uma exclusão, não é necessário passar todos os campos da tabela
      If nOpcAux <> EXCLUIR
         aAdd(aCab,{'ELA_MOEDA' ,EEC->EEC_MOEDA                               ,NIL})
         aAdd(aCab,{'ELA_DTEMIS',EEC->EEC_DTEMBA                              ,NIL})
         aAdd(aCab,{'ELA_TX_MOE',BuscaTaxa(EEC->EEC_MOEDA,EEC->EEC_DTEMBA,,.F.),NIL})
         aAdd(aCab,{'ELA_TX_PED',BuscaTaxa(EEC->EEC_MOEDA,EEC->EEC_DTEMBA,,.F.),NIL})
      EndIf
      //Item da Invoice
      aAdd(aItensAux,{'ELB_SEQPRC',StrZero(1,AvSx3("ELB_SEQPRC",AV_TAMANHO))  ,NIL})
      aAdd(aItensAux,{'ELB_VLCAMB',EEB->EEB_TOTCOM                            ,NIL})
      aAdd(aItensAux,{'ELB_VLEXT' ,0                                          ,NIL})
   
      aAdd(aItens,aClone(aItensAux))        
   EndIf
   //Último parâmetro possui conteúdo .F. para indicar que os títulos foram gerados inicialmente no SIGAFIN
   MsExecAuto({|a,b,c,d,e,f,g,h| ESSIS400("ELA",,,"A",aCab,aItens,nOpcAux,.F.)})
EndIf
RestOrd(aOrd,.T.)
Return !lMsErroAuto

/*
Programa   : AeGerParc()
Objetivo   : Gerar as parcelas de câmbio para o SIGAESS (EEQ) baseadas nas parcelas do Embarque (EEQ) de modo a criar um relacionamento com a invoice criada para a despesa no SIGAESS 
Parâmetros : cDesp - Tipo de Despesa, nOpcAux - Operação a ser realizada, cProc - Chave do Processo
Autor      : Rafael Ramos Capuano
Data       : 24/09/2013 - 11:23:00
*/

Static Function AeGerParc(cDesp,nOpcAux,cProc)
Local aCab          := {}
Local aOrd          := SaveOrd({"EEQ"})
Local cInvoice      := AvKey(EEC->EEC_NRINVO,"EEQ_NRINVO")
Local cPreemb       := AvKey(EEC->EEC_PREEMB,"EEQ_PREEMB")
Local cEvento       := ""
Local cParc         := ""
Local dPgtESS       := CTOD("  \  \  ")
Local lExisteParc   := .F.
Local lExisteCamb   := .F.
Local lCont         := .T.
Local lLiq          := .F. 
Local lFinan        := GetMV("MV_AVG0131",,.F.)
Local nRecParcESS   := 0 //Guarda o registro da EEQ correspondente ao ESS
Local nRecParcEEC   := 0 //Guarda o registro da EEQ correspondente ao EEC
Local nRecEEQ       := EEQ->(Recno())
Local nRecEEC       := EEC->(Recno()) // Guarda o registro posicionado na EEC pois após a chamada do MsExecAuto do EECAF500 estava despocionando a tabela
Local nValor        := 0  // GFP - 24/04/2014 
Local cCond         := ""
Private lMsErroAuto := .F.
Default cProc := ""       //NCF - 06/10/2015
//Atribui os eventos existentes na tabela de Eventos (EC6) para cada tipo de Despesa, excessão feita a despesa do tipo "DI"(Outras Despesas Internacionais)
Do Case
   Case cDesp == "FR"
       cEvento := "102"
   Case cDesp == "SE"
       cEvento := "103"
   Case cDesp == "FA"
       cEvento := "150"
   //Case cDesp == "DI"
   Case cDesp $ "120/121/122"
       cEvento := cDesp
   
EndCase

Begin Sequence

If !Empty(cEvento)
   //Primeiro realiza atualização para cenário em que existe câmbio no SIGAESS, mas não existe no SIGAEEC, além de efetuar a exclusão
   If !SIX->(dbSeek("EEQF"))    // GFP - 26/05/2015
      EEQ->(DbSetOrder(4)) //EEQ_FILIAL+EEQ_NRINVO+EEQ->EEQ_PREEMB+EEQ_PARC
      lExisteParc := EEQ->(DbSeek(xFilial("EEQ")+AvKey(cProc,"EEQ_NRINVO")+AvKey("A"+cProc,"EEQ_PREEMB")))
      cCond := 'EEQ->(EEQ_FILIAL+EEQ_NRINVO+EEQ_PREEMB) == xFilial("EEQ")+AvKey(cProc,"EEQ_NRINVO")+AvKey("A'+cProc+'","EEQ_PREEMB")'                                       //NCF - 06/10/2015
   Else
      EEQ->(DbSetOrder(15)) //EEQ_FILIAL+EEQ_TPPROC+EEQ_PROC+EEQ_NRINVO+EEQ_PARC  // GFP - 26/05/2015
      lExisteParc := EEQ->(DbSeek(xFilial("EEQ")+AvKey("A","EEQ_TPPROC")+AvKey(cProc,"EEQ_PROCES")+AvKey(cProc,"EEQ_NRINVO")))  // GFP - 26/05/2015
      cCond := 'EEQ->(EEQ_FILIAL+EEQ_TPPROC+EEQ_PROC+EEQ_NRINVO) == xFilial("EEQ")+AvKey("A","EEQ_TPPROC")+AvKey("'+cProc+'","EEQ_PROC")+AvKey("'+cProc+'","EEQ_NRINVO")'   //NCF - 06/10/2015
   EndIf

   Do While !EEQ->(Eof()) .And. &cCond  // GFP - 26/05/2015
      aCab := {}
      nRecParcESS := EEQ->(Recno())
      cParc       := EEQ->EEQ_PARC
      nValor      := 0  // GFP - 24/04/2014
      //Busca EEQ do EEC
      EEQ->(DbSetOrder(4)) //EEQ_FILIAL+EEQ_NRINVO+EEQ->EEQ_PREEMB+EEQ_PARC
      lExisteCamb := EEQ->(DbSeek(xFilial("EEQ")+AvKey(cInvoice,"EEQ_NRINVO")+AvKey(cPreemb,"EEQ_PREEMB")+EEQ->EEQ_PARC))
      If lExisteCamb
         Do While !EEQ->(Eof()) .And. EEQ->(EEQ_FILIAL+EEQ_NRINVO+EEQ_PREEMB+EEQ->EEQ_PARC) == xFilial("EEQ")+AvKey(cInvoice,"EEQ_NRINVO")+AvKey(cPreemb,"EEQ_PREEMB")+cParc
            If (lExisteCamb := (Alltrim(EEQ->EEQ_EVENT) == cEvento))
               nValor := EEQ->EEQ_VL  // GFP - 24/04/2014 - Armazenar valor da parcela de cambio do EEC.
               Exit
            EndIf
            EEQ->(DbSkip())         
         EndDo
      EndIf
      //Retorna para a EEQ do ESS
      EEQ->(DbGoTo(nRecParcESS))
      If nValor <> 0 .AND. EEQ->EEQ_VL <> nValor  // GFP - 24/04/2014 - Verificar se é necessário atualizar valor da parcela de cambio do ESS.
         If EEQ->(RecLock("EEQ",.F.))
            EEQ->EEQ_VL := nValor
            EEQ->(MsUnlock())
         EndIf
      EndIf
      //Caso seja exclusão, só passará os campos da chave única e o EEQ_PROCES para identificar que é chamada do SIGAESS
      If !lExisteCamb .Or. nOpcAux == EXCLUIR
         aAdd(aCab,{'EEQ_FILIAL',xFilial("EEQ")   ,NIL})
         aAdd(aCab,{'EEQ_PREEMB',AvKey("A"+cProc,"EEQ_PREEMB")        ,NIL})
         aAdd(aCab,{'EEQ_NRINVO',AvKey(cProc,"EEQ_NRINVO")            ,NIL})
         aAdd(aCab,{'EEQ_PARC'  ,EEQ->EEQ_PARC    ,NIL})
         aAdd(aCab,{'EEQ_PROCES',AvKey(cProc,"EEQ_PROCES")            ,NIL})
         aAdd(aCab,{'EEQ_FASE'  ,"4"              ,NIL})
         //Verifica caso em que a parcela deve ser excluída do SIGAESS porém o título está baixado, necessário fazer o estorno primeiro
         If !Empty(EEQ->EEQ_PGT)
            aAdd(aCab,{'EEQ_PGT'   ,CToD("  /  /  ") ,NIL})
            //lFinan indica se deve chamar a integração do SIGAESS com o SIGAFIN, caso o SIGAEEC já tenha gerado os títulos, será passado o valor .F.   
            MsExecAuto({|l,y,z,w,x,k,j| EECAF500(l,y,z,w,x,k,j)},"EEQ", , ,aCab,ALTERAR,"A",!lFinan)  
         EndIf
         If !lMsErroAuto
            MsExecAuto({|l,y,z,w,x,k,j| EECAF500(l,y,z,w,x,k,j)},"EEQ", , ,aCab,EXCLUIR,"A",!lFinan)  
            If lMsErroAuto
               lCont := .F.
            EndIf
         Else
            lCont := .F.
         EndIf
      EndIf
      EEQ->(DbSkip())        
   EndDo   
   
   If nOpcAux <> EXCLUIR .And. lCont 
      //Inicialmente verifica se existe algum câmbio para este processo no SIGAEEC
      EEQ->(DbSetOrder(4)) //EEQ_FILIAL+EEQ_NRINVO+EEQ->EEQ_PREEMB+EEQ_PARC
      EEQ->(DbSeek(xFilial("EEQ")+AvKey(cInvoice,"EEQ_NRINVO")+AvKey(cPreemb,"EEQ_PREEMB")))   
      Do While lCont
         aCab    := {}
         dPgtESS := CTOD("  \  \  ")
         //Verifica se o item do câmbio corresponde a despesa que corresponde a um Processo de Aquisição para o SIGAESS
         EEQ->(DbSetOrder(4)) //EEQ_FILIAL+EEQ_NRINVO+EEQ->EEQ_PREEMB+EEQ_PARC
         lExisteCamb := EEQ->(!Eof()) .And. EEQ->(xFilial("EEQ")+AvKey(cInvoice,"EEQ_NRINVO")+AvKey(cPreemb,"EEQ_PREEMB")) == EEQ->(EEQ_FILIAL+EEQ_NRINVO+EEQ->EEQ_PREEMB)          
         Do While !EEQ->(Eof()) .And. EEQ->(EEQ_FILIAL+EEQ_NRINVO+EEQ_PREEMB) == xFilial("EEQ")+AvKey(cInvoice,"EEQ_NRINVO")+AvKey(cPreemb,"EEQ_PREEMB")
            If (lExisteCamb := (Alltrim(EEQ->EEQ_EVENT) == cEvento))
               Exit
            EndIf
            EEQ->(DbSkip())         
         EndDo
         
         If !lExisteCamb
            lCont := .F.
            Loop
         EndIf
         //Guarda EEQ correspondente ao EEC
         nRecParcEEC := EEQ->(Recno())
         cParc       := EEQ->EEQ_PARC      
         //Verifica se a parcela já foi gravada para EEQ do ESS
         If (lExisteParc := EEQ->(DbSeek(xFilial("EEQ")+AvKey(cProc,"EEQ_NRINVO")+AvKey("A"+cProc,"EEQ_PREEMB")+cParc)))
            dPgtESS := EEQ->EEQ_PGT
         EndIf
         //Retorna a EEQ correspondente ao EEC
         EEQ->(DbGoTo(nRecParcEEC))
         
         aAdd(aCab,{'EEQ_FILIAL',xFilial("EEQ")   ,NIL})
         aAdd(aCab,{'EEQ_PREEMB',AvKey("A"+cProc,"EEQ_PREEMB")        ,NIL})
         aAdd(aCab,{'EEQ_NRINVO',AvKey(cProc,"EEQ_NRINVO")            ,NIL})
         aAdd(aCab,{'EEQ_PARC'  ,EEQ->EEQ_PARC    ,NIL})
         aAdd(aCab,{'EEQ_PARVIN',EEQ->EEQ_PARVIN  ,NIL})
         aAdd(aCab,{'EEQ_PROCES',AvKey(cProc,"EEQ_PROCES")            ,NIL})
         aAdd(aCab,{'EEQ_FASE'  ,"4"              ,NIL})
         aAdd(aCab,{'EEQ_EVENT' ,"001"            ,NIL})
         aAdd(aCab,{'EEQ_MOEDA' ,EEQ->EEQ_MOEDA   ,NIL})
         aAdd(aCab,{'EEQ_VCT'   ,EEQ->EEQ_VCT     ,NIL})
         aAdd(aCab,{'EEQ_PARI'  ,EEQ->EEQ_PARI    ,NIL})
         aAdd(aCab,{'EEQ_VL'    ,EEQ->EEQ_VL      ,NIL})
         aAdd(aCab,{'EEQ_VLSISC',EEQ->EEQ_VL      ,NIL})
         aAdd(aCab,{'EEQ_DECAM' ,if(Empty(EEQ->EEQ_DECAM),"1",EEQ->EEQ_DECAM)   ,NIL})   // RMD - 01/09/2014
         aAdd(aCab,{'EEQ_TIPO'  ,"P"              ,NIL})
         
         /*Fornecedor e loja podem ser alterados no processo, porém, primeiramente buscará pela chave antiga e depois com a atualização do Processo na chamada do EICPS400(), ocorrerá
         a atualização destas informações em todas as tabelas envolvidas, como a de parcela de câmbio*/
         
         aAdd(aCab,{'EEQ_FORN'  ,EEQ->EEQ_FORN    ,NIL})
         aAdd(aCab,{'EEQ_FOLOJA',EEQ->EEQ_FOLOJA  ,NIL})
         aAdd(aCab,{'EEQ_TPPROC',"A"              ,NIL})
         aAdd(aCab,{'EEQ_SOURCE',"SIGAEEC"        ,NIL})
         aAdd(aCab,{'EEQ_MODAL' ,"1"              ,NIL})
         aAdd(aCab,{'EEQ_TP_CON',"4"              ,NIL})
         
         If EEQ->(FieldPos("EEQ_EVTORI")) > 0
            aAdd(aCab,{'EEQ_EVTORI',EEQ->EEQ_EVENT,NIL})         
         EndIf
         //Verifica caso de inclusão de parcela com o câmbio já liquidado, neste caso, primeiro inclui a parcela
         If !Empty(EEQ->EEQ_PGT) .And. !lExisteParc
            //Guarda EEQ correspondente ao EEC
            nRecParcEEC := EEQ->(Recno())
            //lFinan indica se deve chamar a integração do SIGAESS com o SIGAFIN, caso o SIGAEEC já tenha gerado os títulos, será passado o valor .F.   
            MsExecAuto({|l,y,z,w,x,k,j| EECAF500(l,y,z,w,x,k,j)},"EEQ", , ,aCab,nOpcAux,"A",!lFinan)
            //Necessário retornar para EEQ do EEC
            EEQ->(DbGoTo(nRecParcEEC))
         EndIf
         
         If !lMsErroAuto
            //Carrega array para casos em o câmbio o próximo MsExecAuto terá como objetivo liquidar ou estornar a parcela no SIGAESS
            If !Empty(EEQ->EEQ_PGT) .Or. (lExisteParc .And. !Empty(dPgtESS))
               lLiq := !Empty(EEQ->EEQ_PGT)
               aAdd(aCab,{'EEQ_BANC'  ,If(!lLiq,"",EEQ->EEQ_BANC)  ,NIL})
               aAdd(aCab,{'EEQ_AGEN'  ,If(!lLiq,"",EEQ->EEQ_AGEN)  ,NIL})
               aAdd(aCab,{'EEQ_NCON'  ,If(!lLiq,"",EEQ->EEQ_NCON)  ,NIL})
               aAdd(aCab,{'EEQ_PGT'   ,If(!lLiq,CToD("  /  /  "),EEQ->EEQ_PGT)    ,NIL})
               aAdd(aCab,{'EEQ_NROP'  ,If(!lLiq,"",EEQ->EEQ_NROP) ,NIL})
               aAdd(aCab,{'EEQ_SOL'   ,EEQ->EEQ_SOL       ,NIL})
               aAdd(aCab,{'EEQ_DTCE'  ,EEQ->EEQ_DTCE      ,NIL})
               aAdd(aCab,{'EEQ_DTNEGO',EEQ->EEQ_DTNEGO    ,NIL})
               If lLiq .And. !Empty(EEQ->EEQ_TX)
                  aAdd(aCab,{'EEQ_TX' ,EEQ->EEQ_TX  ,NIL})
               EndIf
            EndIf
            //Guarda EEQ correspondente ao EEC
            nRecParcEEC := EEQ->(Recno())
            //lFinan indica se deve chamar a integração do SIGAESS com o SIGAFIN, caso o SIGAEEC já tenha gerado os títulos, será passado o valor .F.   
            MsExecAuto({|l,y,z,w,x,k,j| EECAF500(l,y,z,w,x,k,j)},"EEQ", , ,aCab,nOpcAux,"A",!lFinan)
            //Necessário retornar para EEQ do EEC
            EEQ->(DbGoTo(nRecParcEEC))
            If lMsErroAuto
               lCont := .F.
            EndIf
         Else
            lCont := .F.
         EndIf
         EEQ->(DbSkip())
      EndDo              
   EndIf
EndIf   
End Sequence
EEQ->(DbGoTo(nRecEEQ))
EEC->(DbGoTo(nRecEEC))

RestOrd(aOrd,.T.)            
           
Return !lMsErroAuto
/* //LRS - 25/06/2015 Nopado, P12 não utiliza AjustaSX..
Funcao     : AjustaSX7()
Parametros : Nenhum
Retorno    : Nenhum
Objetivos  : Ajuste de gatilhos do SX7
Autor      : Lucas Raminelli - LRS
Data/Hora  : 04/04/2014 - 15:00
Obs        : Correção do chamdo 357694

*----------------------------*
Static Function AjustaSX7()
*----------------------------*
Local aOrd := SaveOrd("SX7")

If SX7->(DbSeek("EC6_TPESDB"+"001"))
   If TRIM(SX7->X7_ALIAS) == "" .AND. TRIM(SX7->X7_CHAVE) == ""
	  Reclock("SX7",.F.)
      SX7->X7_ALIAS := "EC6"
      SX7->X7_CHAVE := "xFilial('ED6')+M->EET_EVENT"
      SX7->( MSUnlock() )
   EndIf
EndIf
 
If SX7->(DbSeek("EEC_CONSIG"+"001")) //LRS - 26/09/2014 - Correção gatilho do EEC_CONSIG
   IF SX7->X7_CONDIC <> ""
	  Reclock("SX7",.F.)
      SX7->X7_CONDIC := ""
      SX7->( MSUnlock() )
   ENDIF
EndIF

IF !SX7->(DbSeek("EEC_PRECOA"+"001"))
   Reclock("SX7",.T.)
   SX7->X7_CAMPO    := "EEC_PRECOA"
   SX7->X7_SEQUENC  := "001"
   SX7->X7_REGRA    := 'AE100GatPrAb("EEC")'
   SX7->X7_CDOMIN   := "EEC_TPDESC"
   SX7->X7_TIPO     := "P"
   SX7->X7_SEEK     := "N"
   SX7->X7_ALIAS    := ""
   SX7->X7_ORDEM    := 0
   SX7->X7_PROPRI   := "S"
   SX7->(MsUnlock())
EndIF

RestOrd(aOrd,.T.)
Return
*/
/*
Funcao      : AE100VlDeduz()
Autor       : Rodrigo Mendes Diaz
Data/Hora   : 09/12/13
Objetivos   : Retorna o valor total de comissão a deduzir
Parametros  : cPreemb - Código do Embarque. Se não for informado, assume que está na manutenção de embarque (valores na memória).
*/
Function EECVlDeduz(cPreemb, cFase)
Local nValor := 0
Local aOrd
Local cAlias
Default cFase := OC_EM

Begin Sequence

	If ValType(cPreemb) == "C"
		cAlias := "EEB"
		bCond := {|| !Eof() .And. EEB_FILIAL+EEB_PEDIDO+EEB_OCORRE == xFilial()+AvKey(cPreemb, "EEB_PEDIDO")+cFase }
		aOrd := SaveOrd("EEB")
		EEB->(DbSetOrder(1))
		//EEB_FILIAL+EEB_PEDIDO+EEB_OCORRE+EEB_CODAGE+EEB_TIPOAG+EEB_TIPCOM
		If !EEB->(DbSeek(xFilial()+AvKey(cPreemb, "EEB_PEDIDO")+cFase))
			Break
		EndIf
	Else
		cPreemb := M->EEC_PREEMB
		aOrd := SaveOrd("WORKAG")
		WorkAg->(DbGoTop())
		cAlias := "WORKAG"
		bCond := {|| !Eof() }
	EndIf

	While (cAlias)->(Eval(bCond))
		If (cAlias)->EEB_TIPCOM = "3"/*Deduzir da fatura*/ .And. Left((cAlias)->EEB_TIPOAG,1) = CD_AGC//Ag. Rec. Comi.
			nValor += (cAlias)->EEB_TOTCOM
		EndIf
		(cAlias)->(DbSkip())
	EndDo

End Sequence

If ValType(aOrd) == "A"
	RestOrd(aOrd, .T.)
EndIf

Return nValor

/*
Funcao     : GeraInfGerais()
Parametros : Nenhum
Retorno    : cTexto
Objetivos  : Geração do texto para o campo EEC_VMINFGER
Autor      : Guilherme Fernandes Pilan - GFP
Data/Hora  : 0/05/2014 :: 09:52
Revisão    : 27/11/15 - NCF -  Função reescrita para otimar a apresentação das informações
*/
*--------------------------------*
Static Function GeraInfGerais()
*--------------------------------*
Local aRegs := {}  // SD, DDE, RE
Local cTexto := ""
Local i
Local nPosCh := 0   //NCF - 12/11/2014 - Evitar Repetições quando vários itens possuírem o mesmo código+data ou Ato+Seq
Local bSch_NrSD  := {|x| AvKey(Substr( x[1], 1, At( "-", x[1]  )-1 ) ,"EE9_NRSD")  ==  WorkIP->EE9_NRSD  }
Local bSch_DtAv  := {|x| CtoD( Substr( x[1], At( "-", x[1]  )+1, At( "|", x[1]  )-1 ))  ==  WorkIP->EE9_DTAVRB  }
Local bSch_DtDDE := {|x| CtoD(x[2]) ==  WorkIP->EE9_DTDDE }
Local bSch_NrRE  := {|x| AvKey(Substr( x[3], 1, At( "-", x[3]  )-1 ) ,"EE9_RE")  ==  WorkIP->EE9_RE  }
Local bSch_DtRE  := {|x| CtoD( Substr( x[3], At( "-", x[3]  )+1, At( "|", x[3]  )-1 )     )  ==  WorkIP->EE9_DTRE  }
Local bSch_NrAto := {|x| AvKey(Substr( x[4], 1, At( "-", x[4]  )-1 ),"EE9_ATOCON") == WorkIP->EE9_ATOCON }
Local bSch_SqAto := {|x| AvKey(StrTran( Substr( x[4], At( "-", x[4]  )+1, At( "|", x[4]  )-1 ) , "|",,,),"EE9_SEQED3")  ==  WorkIP->EE9_SEQED3 }
Local nRecWkIp:=0 //MCF - 13/06/2016

nRecWkIp := WorkIp->(RecNo()) //MCF - 13/06/2016

WorkIP->(DbGoTop())
Do While WorkIP->(!Eof())
   If !Empty(WorkIP->WP_FLAG)
/*      aAdd(aRegs,{AllTrim(WorkIP->EE9_NRSD) + "-" + DtoC(WorkIP->EE9_DTAVRB) + " | ",;
                  DtoC(WorkIP->EE9_DTDDE) + " | ",;
                  AllTrim(WorkIP->EE9_RE) + "-" + DtoC(WorkIP->EE9_DTRE) + " | ",;
                  AllTrim(WorkIP->EE9_ATOCON) + "-" + AllTrim(WorkIP->EE9_SEQED3) + " | "})    */
      aAdd(aRegs,{If( aScan(aRegs, bSch_NrSD  ) == 0 .Or. aScan(aRegs,bSch_DtAv) == 0 , AllTrim(WorkIP->EE9_NRSD) + "-" + DtoC(WorkIP->EE9_DTAVRB) + " | "      , ""),;                         
                  If( aScan(aRegs, bSch_DtDDE ) == 0                                  , DtoC(WorkIP->EE9_DTDDE) + " | "                                         , ""),;                                    
                  If( aScan(aRegs, bSch_NrRE  ) == 0 .Or. aScan(aRegs,bSch_DtRE) == 0 , AllTrim(WorkIP->EE9_RE) + "-" + DtoC(WorkIP->EE9_DTRE) + " | "          , ""),;                                            
                  If( aScan(aRegs, bSch_NrAto ) == 0 .Or. aScan(aRegs,bSch_SqAto)== 0 , AllTrim(WorkIP->EE9_ATOCON) + "-" + AllTrim(WorkIP->EE9_SEQED3) + " | " , "")})
   EndIf
   WorkIP->(DbSkip())
EndDo

cTexto += CHR(13)+CHR(10)//				+ ENTER  //"INFORMAÇÕES GERAIS DO PROCESSO"
cTexto += Replicate("-",50)	+ ENTER

cTexto += "SD's:  "     //"SD's:  "  
For i := 1 To Len(aRegs)
   cTexto += aRegs[i][1]
Next i

cTexto += ENTER
cTexto += "DDE's:  "     //"DDE's:  "
For i := 1 To Len(aRegs)
   cTexto += aRegs[i][2]
Next i

cTexto += ENTER
cTexto += "RE's:  "     //"RE's:  "
For i := 1 To Len(aRegs)
   cTexto += aRegs[i][3]
Next i

cTexto += ENTER
cTexto += "AC's:  "     //"AC's:  "
For i := 1 To Len(aRegs)
   cTexto += aRegs[i][4]
Next i

WorkIp->(DbGoTo(nRecWkIp))

Return cTexto 

/*
Funcao     : CorrSaldo()
Parametros : Nenhum
Retorno    : Nenhum
Objetivos  : Ajuste Valor real e valor Moeda
Autor      : Lucas Raminelli - LRS
Data/Hora  : 28/07/2014
Obs        : cProc - Processo, nVlMoe - Valor do processo/Unitario,nVlRea - Valor da moeda convertida,cTipo - tipo processo,cSeq - Seq item
*/
*-------------------*  
Function CorrSaldo(cProc,nVlMoe,nVlRea,cTipo,cSeq)
*-------------------* 

EJW->(DbSetOrder(2))
EJX->(DbSetOrder(1))

If EJW->(DbSeek(xFilial("EJW")+cProc)) 
	Reclock("EJW",.F.)
	EJW->EJW_VL_MOE :=nVlMoe
	EJW->EJW_VL_REA :=nVlRea  
	EJW->( MSUnlock() )
EndIF

If EJX->(DbSeek(xFilial("EJX") + AvKey(cTipo,"EJX_TPPROC") + aVKEY(cProc,"EJX_PROCES") + AvKey(cSeq,"EJX_SEQPRC")))
	Reclock("EJX",.F.)
	EJX->EJX_PRCUN  :=nVLMoe
	EJX->EJX_VL_MOE :=nVlMoe
	EJX->EJX_VL_REA :=nVlRea
	EJX->( MSUnlock() )
EndIF 

Return Nil

 /* //LRS - 25/06/2015 Nopado, P12 não utiliza AjustaSX..
Funcao      : AjustaSX3
Parametros  : Ajuste do dicionario SX3 para a rotina
Retorno     : NIL
Autor       : Lucas Raminelli - LRS
Data/Hora   : 23/09/2014

*----------------------------*
Static Function AjustaSX3()
*----------------------------*
Local aOrd := SaveOrd("SX3")
Local nPos := 0

SX3->(DbSetOrder(2))

If SX3->(DbSeek("EEC_FORN"))
nPos :=Val(SX3->X3_ORDEM)
EndIf

If SX3->(DbSeek("EEC_FOLOJA"))
   If SX3->X3_ORDEM <> cValToChar(nPos +1)
	   SX3->(RecLock("SX3",.F.))
	   SX3->X3_ORDEM := cValToChar(nPos+1)
	   nPos := Val(SX3->X3_ORDEM)
	   SX3->(MsUnlock())
   ENDIF
EndIf

If SX3->(DbSeek("EEC_FORNDE"))
   If SX3->X3_ORDEM <> cValToChar(nPos +1)
	   SX3->(RecLock("SX3",.F.))
	   SX3->X3_ORDEM := cValToChar(nPos+1)
	   nPos := Val(SX3->X3_ORDEM)
	   SX3->(MsUnlock())
   ENDIF
EndIf

If SX3->(DbSeek("EEC_CONSIG"))
nPos :=Val(SX3->X3_ORDEM)
EndIf

If SX3->(DbSeek("EEC_COLOJA"))
   If SX3->X3_ORDEM <> cValToChar(nPos+1)
	   SX3->(RecLock("SX3",.F.))
	   SX3->X3_ORDEM := cValToChar(nPos+1)
	   nPos := Val(SX3->X3_ORDEM)
	   SX3->(MsUnlock())
   ENDIF
   
If SX3->(DbSeek("EEC_CONSDE"))
   If SX3->X3_ORDEM <> cValToChar(nPos+1)
	   SX3->(RecLock("SX3",.F.))
	   SX3->X3_ORDEM := cValToChar(nPos+1)
	   SX3->(MsUnlock())
   ENDIF
EndIf  

 IF SX3->(DbSeek("EEC_TPDESC"))
 	 SX3->(RecLock("SX3",.F.))
	 SX3->X3_CBOX    := "1=Subtrai;2=Soma"
	 SX3->X3_CBOXENG := "1=Subtract;2=Add"
	 SX3->X3_CBOXSPA := "1=Resta;2=Suma"
	 SX3->X3_RELACAO := '"1"'        
	 SX3->X3_INIBRW  := ''
	 SX3->X3_WHEN    := 'M->EEC_PRECOA == "2"'
	 SX3->X3_VALID   := "AE100CRIT('EEC_TPDESC')"
	 SX3->X3_OBRIGAT := 'S'
	 SX3->(MsUnlock())
 EndIF
 
 IF SX3->(DbSeek("EEC_PRECOA"))
    SX3->(RecLock("SX3",.F.))
	SX3->X3_TRIGGER := "S"
	SX3->(MsUnlock())
 EndIf
 
EndIf

RestOrd(aOrd,.T.)
Return NIL
*/
 /*
Funcao      : PreAberto
Parametros  : Gatilho ajuste Tipo desconto de acordo com as opções selecionadas
Retorno     : NIL
Autor       : Lucas Raminelli - LRS
Data/Hora   : 27/10/2014
*/
Function AE100GatPrAb(cAlias)
Local lSubDesc := GETMV("MV_AVG0139",,.T.)

IF &("M->"+cAlias+"_PRECOA") == "1"
	&("M->"+cAlias+"_TPDESC") := "1"
ElseIf &("M->"+(cAlias)+"_PRECOA") == "2"
	IF lSubDesc
		&("M->"+cAlias+"_TPDESC") :="1"
	Else
		&("M->"+cAlias+"_TPDESC") :="2"
	EndIf
EndIF
//RMD - 28/10/14 - Recalcula os totais
If cAlias == "EE7"
	Ap100PrecoI(.T.)
Else
	Ae100PrecoI(.T.)
EndIf

Return &("M->"+cAlias+"_TPDESC")

/*  //LRS - 25/06/2015 - Nopado, P12 não utiliza AjustaSX..
Funcao     : AjustaSXB()
Parametros : Nenhum
Retorno    : Nenhum
Objetivos  : Altera o filtro no EI1
Autor      : Lucas Raminelli - LRS
Data/Hora  : 12/09/2014

*----------------------------*
Static Function AjustaSXB()
*----------------------------*
Local cContem :=  "ED3->((IF(type('cIt')=='C',ED3_PROD$cIt,ED3_PROD==M->EE9_COD_I)"+;
	".or.LEFT(ED3_NCM,8)==Left(M->EE9_POSIPI, 8)) .and.((ED3_SALDO>0.and.ED3_SALNCM>0)"+;
    ".and.ED3_DT_VAL>=DDATABASE).and.POSICIONE('ED0',2,xFilial('ED0')+ED3_AC,'ED0_MODAL')=='1')"
	
SXB->( DBSetOrder(1) )
If SXB->(dbSeek("EI1   "+"6"+"01"))
	IF Alltrim(SXB->XB_CONTEM) <> cContem
		RecLock("SXB",.T.)
		SXB->XB_CONTEM := cContem
		SXB->(MsUnlock())
	EndIF
EndIf
Return
*/

/*
Funcao     : AE100GatIE()
Parametros : cCampo,nTipo
Retorno    : nRet
Objetivos  : Tratamento de gatilho do campo Imposto de Exportação
Autor      : Guilherme Fernandes Pilan - GFP
Data/Hora  : 17/12/2015 :: 16:32
*/
*----------------------------------------*
Function AE100GatIE(cCampo,nTipo,cTabela)
*----------------------------------------*
Local nRet := 0, nTOTFOB := 0, nVLFOB := 0, nDESCONPRO := 0
Local lSubDesc := GETMV("MV_AVG0139",,.T.)
Local lMemoria := .T.,lEEC := .F.
Local cFlag, nSLD
Default cTabela := ""

Begin Sequence
   lMemoria := Empty(cTabela)
   lEEC := !lMemoria .AND. (cTabela == "EE9")
   If lMemoria
      If Empty(M->EE9_RE) .OR. Empty(M->EE9_DTRE)
         Break
      EndIf
   Else
      If Empty((cTabela)->EE9_RE) .OR. Empty((cTabela)->EE9_DTRE)
         Break
      EndIf
   EndIf

   Do Case
      Case nTipo == 1  // Preenche Base de Calculo

	     //AAF 22/12/2015 - Chama a precoi para calcular o valor fob quando o incoterm é CIF, CFR, etc...
	     cFlag := WorkIP->WP_FLAG
	     nSLD  := WorkIp->EE9_SLDINI
	     WorkIP->WP_FLAG := cMarca
	     WorkIP->EE9_SLDINI := M->EE9_SLDINI
		 Ae100PrecoI(.t., .f.)

         nTOTFOB := EEC->((EEC_TOTPED+EEC_DESCON)-(EEC_FRPREV+EEC_FRPCOM+EEC_SEGPRE+EEC_DESPIN+AvGetCpo("EEC->EEC_DESP1")+AvGetCpo("EEC->EEC_DESP2")))
         
         IF (!lEEC .AND. M->EEC_PRECOA $ cSim) .OR. (lEEC .AND. EEC->EEC_PRECOA $ cSim).Or. GetMv("MV_AVG0085",,.F.)
            nDESCONPRO := If(lMemoria,(M->EE9_PRCINC/nTOTFOB)*100,((cTabela)->EE9_PRCINC/nTOTFOB)*100)    // % FOB DO TOTAL
            nDESCONPRO := ROUND((If(!lEEC,M->EEC_DESCON,EEC->EEC_DESCON)*nDESCONPRO)/100,2) // VALOR DO DESCONTO P/ O %
         ENDIF
         
         If (EEC->(FieldPos("EEC_TPDESC")) > 0 .AND. ((!lEEC .AND. M->EEC_TPDESC $ CSIM) .OR. (lEEC .AND. EEC->EEC_TPDESC $ CSIM))) .OR. EEC->(FieldPos("EEC_TPDESC")) == 0 .AND. lSubDesc
            nVLFOB := If(lMemoria,Round(M->EE9_PRCINC,2),Round((cTabela)->EE9_PRCINC,2))-nDESCONPRO              // VALOR NO LOCAL DO EMBARQUE COM O DESCONTO
         Else
            nVLFOB := If(lMemoria,Round(M->EE9_PRCINC,2),Round((cTabela)->EE9_PRCINC,2))+nDESCONPRO
         EndIf
      
         // Nos incoterms EXW, FAS, FOB e FCA - Valor Condição Venda = Valor no Local de Embarque
         IF (!lEEC .AND. M->EEC_INCOTERM $ "EXW/FAS/FOB/FCA") .OR. (lEEC .AND. EEC->EEC_INCOTERM $ "EXW/FAS/FOB/FCA")
            nVlFob := If(lMemoria,Round((M->EE9_SLDINI * M->EE9_PRECO),2),Round((cTabela)->EE9_PRCTOT,2))
         Else
            // Verifica se o valor na Condicao de Venda eh menor que o valor no Local de Embarque
            IF lMemoria
               If Round(M->EE9_PRCTOT,2) < nVlFob
                  nVlFob := Round(M->EE9_PRCTOT,2)
               EndIf
            Else
               If Round(WorkIp->EE9_PRCTOT,2) < nVlFob
                  nVlFob := Round((cTabela)->EE9_PRCTOT,2)
               EndIf
            Endif
         EndIf
      
         // Verifica se existe o campo FOB por item
         IF EE9->(FieldPos("EE9_FOBPIT")) > 0
            IF lMemoria
               IF M->EE9_FOBPIT > 0
                  nVlFob := M->EE9_FOBPIT
               EndIf
            Else
               IF WorkIp->EE9_FOBPIT > 0
                  nVlFob := (cTabela)->EE9_FOBPIT
               EndIf
            EndIf
         Endif

         nRet := nVlFob * BuscaTaxa(EEC->EEC_MOEDA,If(lMemoria,M->EE9_DTRE,(cTabela)->EE9_DTRE),,.F.)
         WorkIP->WP_FLAG := cFlag
         WorkIP->EE9_SLDINI := nSld

      Case nTipo == 2  // Preenche Valor a Recolher
         If lMemoria
            nRet := M->EE9_BASIE * (M->EE9_PERIE/100)
         Else
            nRet := (cTabela)->EE9_BASIE * ((cTabela)->EE9_PERIE/100)
         EndIf

   End Case
End Sequence

Return nRet

/*
Funcao     : AE100VLRIE() 
Parametros : nTipo
Retorno    : cRet
Objetivos  : Tratamento de preenchimento do campo EEC_VVLIE, presente na capa do processo.
Autor      : Guilherme Fernandes Pilan - GFP
Data/Hora  : 18/12/2015 :: 07:20
*/
*--------------------------*
Function AE100VLRIE(nTipo)
*--------------------------*
Local xRet, nRecno := 0, nTotalIE := 0

Begin Sequence
   
   If nTipo == 1   // Gravação do campo virtual em tela
      xRet := STR0249 //"Aguardando RE's"
      If Select("WorkIp") == 0 .OR. WorkIp->(RecCount()) == 0
         Break
      EndIf

      nRecno := WorkIp->(Recno())
      WorkIp->(dbGoTop())
      Do While WorkIp->(!Eof())
         If Empty(WorkIp->WP_FLAG)
            WorkIp->(DbSkip())
            Loop
         EndIf
         If !Empty(WorkIp->EE9_VLRIE)
            nTotalIE += WorkIp->EE9_VLRIE
         Else
            Break
         EndIf
         WorkIp->(DbSkip())
      EndDo
      WorkIp->(DbGoTo(nRecno))
      xRet := AllTrim(Transform(nTotalIE,AVSX3("EEC_VLRIE",6)))
      
   ElseIf nTipo == 2  // Gravação do campo real na base
      xRet := M->EEC_VVLIE
      xRet := STRTRAN(xRet,".","")
      xRet := STRTRAN(xRet,",",".")
      xRet := Val(xRet)
   EndIf

End Sequence

Return xRet
*------------------------------------------------------------------------------*
* FIM DO PROGRAMA EECAE100.PRW                                                 *
*------------------------------------------------------------------------------*