#INCLUDE "PROTHEUS.CH"

#DEFINE USD_USO                 "€€€€€€€€€€€€€€ "   //TORNA USADO POR TODOS OS MODULOS
#DEFINE X3_USADO_USADOKEY       "€€€€€€€€€€€€€€°"   //PERMITE ALTERAR SOMENTE O FORMATO E O BROWSE DO USO
#DEFINE X3_USADO_NAOUSADO       "€€€€€€€€€€€€€€€"   //TORNA NAO USADO PELOS MODULOS
#DEFINE X3_RES                  "€€"                //PERMITE ALTERAR OBRIGATORIO, BROWSE E FORMATO
#DEFINE X3_RESER                "þÀ"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS
#DEFINE X3_RESER_ALTERA_TAM     "–À"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO
#DEFINE X3_RESER_ALT_TAM_DEC    "Ü+"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO E DECIMAL
#DEFINE X3_RESER_NUMERICO       "øÇ"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO E DECIMAL
#DEFINE X3_RESERKEY             "ƒ€"                //PERMITE ALTERAR SOMENTE O BROWSE DO USO
#DEFINE X3_RESNAO               "›€"                //PERMITE ALTERAR SOMENTE O FORMATO E O BROWSE DO USO
#DEFINE X3_OBRIGATORIO          "Á€"                //TORNA OBRIGATORIO
#DEFINE X3_NAOOBRIGAT           "šÀ"                //TORNA NAO OBRIGATORIO
#DEFINE PIC13                   "@E 99,999,999,999.99"
#DEFINE PIC12                   "@E 9,999,999,999.99"


User Function UpdCat83(lWizard)
    Local   aEmpr       :=  {}
    Local   cTxtIntro   :=  ""
    Local   cLog        :=  ""
    Local   lOpen       :=  .F.
    Local   oDlgUpd     :=  Nil
    Local   oProcess    :=  Nil
    
    DEFAULT lWizard     := .F.
    
    Private nModulo     :=  44
    Private lMsFinalAuto:=  .F.
    
    Private cDescTitle  := 'Compatibilizador - Cat83'  
    
    Set Deleted On
    
    cTxtIntro += "<table width='100%' border=2 cellpadding='15' cellspacing='5'>"
    cTxtIntro += "<tr>"
    cTxtIntro += "<td colspan='5' align='center'><font face='Tahoma' size='+2'>"
    cTxtIntro += "<b>COMPATIBILIZADOR - LIVROS FISCAIS - CAT83</b>"
    cTxtIntro += "</font></td>"
    cTxtIntro += "</tr>"
    cTxtIntro += "<tr>"
    cTxtIntro += "<td colspan='5'><font face='Tahoma' color='#000099' size='+1'>"
    cTxtIntro += "<b>Este programa tem por objetivo compatibilizar o ambiente do cliente "
    cTxtIntro += "em relação as atualizações referentes a rotina Cat83.<br>"
    cTxtIntro += "Estas atualizações somente poderão ser realizadas em modo <b>exclusivo!</b><br>"
    cTxtIntro += "Faça um backup dos dicionários e da base de dados antes da atualização para eventuais falhas no processo.<br><br>"
    cTxtIntro += "Mais detalhes sobre o processo de atualização devem ser obtidos no boletim da Cat83.</b>"
    cTxtIntro += "<br><br><br><br><br><br><br><br><br><br>"
    cTxtIntro += "</font></td>"
    cTxtIntro += "</tr>"
    cTxtIntro += "</table>"
    
    If MyOpenSm0Ex(lOpen)
        SM0->( DbEval( {|| If(AScan(aEmpr, {|x| x[1] == FWGrpCompany()}) == 0, AAdd(aEmpr, {FWGrpCompany(),FWCodFil(),RecNo()}), .T.) },, {|| !SM0->(Eof())}) )
        
        IF !lWizard
            DEFINE MSDIALOG oDlgUpd TITLE cDescTitle FROM 00,00 TO 500,700 PIXEL
            
            TSay():New(005,005,{|| cTxtIntro },oDlgUpd,,,,,,.T.,,,340,200,,,,.T.,,.T.)
            TButton():New( 220,180, '&Processar...', oDlgUpd,{|| RpcClearEnv(), oProcess := MsNewProcess():New( {|| ProcCat83(aEmpr, oProcess) }, 'Aguarde...', 'Iniciando Processamento...', .F.), oProcess:Activate(), oDlgUpd:End()},075,015,,,,.T.,,,,,,)
            TButton():New( 220,270, '&Cancelar', oDlgUpd,{|| RpcClearEnv(), oDlgUpd:End()},075,015,,,,.T.,,,,,,)
            
            ACTIVATE MSDIALOG oDlgUpd CENTERED
        Else
            cLog    :=  FISProcUpd(aEmpr, oProcess,lWizard)
        EndIF
    EndIf
    RpcClearEnv()
Return (cLog)


Static Function ProcCat83(aEmpr, oProcess, lWizard)
    Local aArqUpd   :=  {}
    Local aResumo   :=  {}
    Local cMsg      :=  ''
    Local cMsgSPEDC := ''
    Local cDirFiles :=  ''
    Local cTxtIntro :=  ''
    Local lOk       :=  .F.
    Local nCount    :=  0
    Local oDlg      :=  Nil
    Local aSFV      :=  {}
    Local aSFW      :=  {}
    Local aStruct   :=  {}
    Local cDriver   :=  ""
    Local cTxt      := ""
    #IFNDEF TOP
        Local cDelInd   := ''
    #ENDIF
    
    DEFAULT lWizard := .F.
    
    Private lOpen     :=  .F.
    
    IF !lWizard
        oProcess:SetRegua1(Len(aEmpr))
    Else
        RpcClearEnv()
    EndIf
    
    For nCount := 1 To Len(aEmpr)
        If MyOpenSm0Ex(@lOpen)
            
            SM0->(DbGoTo(aEmpr[nCount,3]))
            RpcSetType(3)
            RpcSetEnv(aEmpr[nCount,1], aEmpr[nCount,2])
            IF !lWizard
                oProcess:SetRegua2(10)
                oProcess:IncRegua1('Processando Empresa: ' + SM0->(M0_CODIGO + ' - ' + AllTrim(M0_NOME)))
            EndIF
            
            If cPaisLoc == "BRA"
                AAdd( aResumo,  {   { SM0->(M0_CODIGO + ' - ' + AllTrim(M0_NOME))},;
                    {/*Atualizacoes SX1*/},;
                    {/*SX2*/},;
                    {/*SX3*/},;
                    {/*SIX*/},;
                    {/*SX5*/},;
                    {/*SX6*/},;
                    {/*SX7*/},;
                    {/*SXA*/},;
                    {/*SXB*/},;
                    {/*SXG*/},;
                    {/*Banco de dados*/ } } )
                
                Cat83Sx1(oProcess, lWizard, @aArqUpd, @aResumo)
                Cat83Sx2(oProcess, lWizard, @aArqUpd, @aResumo)
                Cat83Sx3(oProcess, lWizard, @aArqUpd, @aResumo)
                Cat83Sx5(oProcess, lWizard, @aResumo)
                Cat83SX6(oProcess, lWizard, @aResumo)
                Cat83SX7(oProcess, lWizard, @aResumo)
                Cat83SXB(oProcess, lWizard, @aResumo)
                Cat83SIX(oProcess, lWizard, @aArqUpd, @aResumo)
                lOk := Cat83Tab(oProcess, aArqUpd,lWizard,@aResumo)
                
                If !lOk
                    IF !lWizard
                        cTxtIntro += "<table width='100%' border=2 cellpadding='15' cellspacing='5'>"
                        cTxtIntro += "<tr>"
                        cTxtIntro += "<td colspan='5' align='center'><font face='Tahoma' size='+2'>"
                        cTxtIntro += "<b>FALHA NA ATUALIZACAO</b>"
                        cTxtIntro += "</font></td>"
                        cTxtIntro += "</tr>"
                        cTxtIntro += "<tr>"
                        cTxtIntro += "<td colspan='5'><font face='Tahoma' color='#FF0000' size='+1'>"
                        cTxtIntro += "<b>Ocorreu uma falha durante a atualização das tabelas envolvidas no "
                        cTxtIntro += "processo. Por favor, verifique a falha através do LOG de atualizações.<br>"
                        cTxtIntro += "Após a correção das falhas, retorne a cópia de segurança do dicionário (SX's) e<br>"
                        cTxtIntro += "banco de dados e execute novamente o compatibilizador.</b><br><br>"
                        cTxtIntro += "<br><br><br><br><br><br><br><br><br><br><br>"
                        cTxtIntro += "</font></td>"
                        cTxtIntro += "</tr>"
                        cTxtIntro += "</table>"
                        DEFINE MSDIALOG oDlg TITLE cDescTitle FROM 00,00 TO 500,700 PIXEL
                        TSay():New(005,005,{|| cTxtIntro },oDlg,,,,,,.T.,,,340,200,,,,.T.,,.T.)
                        TButton():New( 220,270, '&Ok', oDlg,{|| RpcClearEnv(), oDlg:End()},075,015,,,,.T.,,,,,,)
                        ACTIVATE MSDIALOG oDlg CENTERED
                        oProcess:IncRegua2( 'Restaurando ambiente...' )
                    Else
                        cTxt:= "Ocorreu uma falha durante a atualização das tabelas envolvidas no "
                        cTxt+= "processo. Por favor, verifique a falha através do LOG de atualizações. "
                        cTxt+= "Após a correção das falhas, retorne a cópia de segurança do dicionário (SX's) e "
                        cTxt+= "banco de dados e execute novamente o compatibilizador."
                        cTxt+= CHR(13) + CHR(10)
                        cTxt+= Replicate('=',40) + CHR(13) + CHR(10)
                        cTxt+= Replicate('=',40) + CHR(13) + CHR(10)
                    EndIF
                    EXIT
                EndIf
            Endif
        Endif
        
    Next nCount
    cTxt+=FISShowLog( oProcess, aResumo,lWizard )
RETURN

CLASS UPDCAT
    
    Data aSX3       As Array HIDDEN
    Data cTabela    As String HIDDEN
    Data cOrdem     As String HIDDEN
    Data cCampo     As String HIDDEN
    Data cTipo      As String HIDDEN
    Data nTamanho   As Integer HIDDEN
    Data nDecimal   As Integer HIDDEN
    Data cTitulo    As String HIDDEN
    Data cDescr     As String HIDDEN
    Data cPicture   As String HIDDEN
    Data cValid     As String HIDDEN
    Data cUsado     As String HIDDEN
    Data cRelac     As String HIDDEN
    Data cF3        As String HIDDEN
    Data nNivel     As Intger HIDDEN
    Data cReserv    As String HIDDEN
    Data cCheck     As String HIDDEN
    Data cTriger    As String HIDDEN
    Data cPropri    As String HIDDEN
    Data cBrowse    As String HIDDEN
    Data cVisual    As String HIDDEN
    Data cContext   As String HIDDEN
    Data cObrigat   As String HIDDEN
    Data cVldUser   As String HIDDEN
    Data cBox       As String HIDDEN
    Data cPictVar   As String HIDDEN
    Data cWhen      As String HIDDEN
    Data cIniBrw    As String HIDDEN
    Data cGrpSXG    As String HIDDEN
    Data cFolder    As String HIDDEN
    Data cPyme      As String HIDDEN
    
    
    Method New()
    Method Ini()
    Method Add()
    Method ASX3(Value)
    Method Tab(Value)
    Method Ord(Value)
    Method Cmp(Value)
    Method Tipo(Value)
    Method Tam(Value)
    Method Dec(Value)
    Method Tit(Value)
    Method Descr(Value)
    Method Pic(Value)
    Method Vld(Value)
    Method Usa(Value)
    Method Rlc(Value)
    Method F3(Value)
    Method Nvl(Value)
    Method Rsv(Value)
    Method Chk(Value)
    Method Trg(Value)
    Method Prop(Value)
    Method Brw(Value)
    Method Vsu(Value)
    Method Cntx(Value)
    Method Obr(Value)
    Method VlUser(Value)
    Method Box(Value)
    Method PicVar(Value)
    Method When(Value)
    Method IniBrw(Value)
    Method GRP(Value)
    Method Fld(Value)
    Method Pyme(Value)
    Method SX3(Value)
    Method Hlp(Value)
    
ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc}Método New da Classe


@author Erick G. /Dias
@since 18/02/2015
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD New() Class UPDCAT
    
    Self:Ini()
    
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} Ini()

Método que irá iniciar todas as propriedades da classe para uma nova inclusão.

@author Erick G. /Dias
@since 18/02/2015
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD Ini() Class UPDCAT
    
    Self:cTabela    := ''
    Self:cOrdem     := ''
    Self:cCampo     := ''
    Self:cTipo      := ''
    Self:nTamanho   := 0
    Self:nDecimal   := 0
    Self:cTitulo    := ''
    Self:cDescr     := ''
    Self:cPicture   := ''
    Self:cValid     := ''
    Self:cUsado     := ''
    Self:cRelac     := ''
    Self:cF3        := ''
    Self:nNivel     := 1
    Self:cReserv    := ''
    Self:cCheck     := ''
    Self:cTriger    := ''
    Self:cPropri    := 'S'
    Self:cBrowse    := 'S'
    Self:cVisual    := 'A'
    Self:cContext   := 'R'
    Self:cObrigat   := ''
    Self:cVldUser   := ''
    Self:cBox       := ''
    Self:cPictVar   := ''
    Self:cWhen      := ''
    Self:cIniBrw    := ''
    Self:cGrpSXG    := ''
    Self:cFolder    := ''
    Self:cPyme      := 'S'
    
Return

Method Tab(Value) Class UPDCAT
    Self:cTabela    := Value
Return

Method Ord(Value) Class UPDCAT
    Self:cOrdem     := Value
Return

Method Cmp(cTab,cCmp,cOrd) Class UPDCAT
    Self:cTabela    := cTab
    Self:cCampo     := cCmp
    Self:cOrdem     := cOrd
Return

Method Tipo(cTipo, nTam, nDec, cPic) Class UPDCAT
    Self:cTipo      := cTipo
    Self:nTamanho   := nTam
    Self:nDecimal   := nDec
    Self:cPicture   := cPic
Return

Method Tam(Value) Class UPDCAT
    Self:nTamanho   := Value
Return

Method Dec(Value) Class UPDCAT
    Self:nDecimal   := Value
Return

Method Tit(cTitulo, cDescr) Class UPDCAT
    Self:cTitulo    := cTitulo
    Self:cDescr     := cDescr
Return

Method Descr(Value) Class UPDCAT
    Self:cDescr     := Value
Return

Method Pic(Value) Class UPDCAT
    Self:cPicture   := Value
Return

Method Vld(Value) Class UPDCAT
    Self:cValid     := Value
Return

Method Usa(Value) Class UPDCAT
    Self:cUsado     := Value
Return

Method Rlc(Value) Class UPDCAT
    Self:cRelac     := Value
Return

Method F3(Value) Class UPDCAT
    Self:cF3        := Value
Return

Method Nvl(Value) Class UPDCAT
    Self:nNivel     := Value
Return

Method Rsv(Value) Class UPDCAT
    Self:cReserv    := Value
Return

Method Chk(Value) Class UPDCAT
    Self:cCheck     := Value
Return

Method Trg(Value) Class UPDCAT
    Self:cTriger    := Value
Return

Method Prop(Value) Class UPDCAT
    Self:cPropri    := Value
Return

Method Brw(Value) Class UPDCAT
    Self:cBrowse    := Value
Return

Method Vsu(Value) Class UPDCAT
    Self:cVisual    := Value
Return

Method Cntx(Value) Class UPDCAT
    Self:cContext   := Value
Return

Method Obr(Value) Class UPDCAT
    Self:cObrigat   := Value
Return

Method VlUser(Value) Class UPDCAT
    Self:cVldUser   := Value
Return

Method Box(Value) Class UPDCAT
    Self:cBox       := Value
Return

Method PicVar(Value) Class UPDCAT
    Self:cPictVar   := Value
Return

Method When(Value) Class UPDCAT
    Self:cWhen      := Value
Return

Method IniBrw(Value) Class UPDCAT
    Self:cIniBrw    := Value
Return

Method GRP(Value) Class UPDCAT
    Self:cGrpSXG    := Value
Return

Method Fld(Value) Class UPDCAT
    Self:cFolder    := Value
Return

Method Pyme(Value) Class UPDCAT
    Self:cPyme      := Value
Return

Method SX3(Value) Class UPDCAT
    Self:aSX3       := Value
Return

Method Hlp(Value) Class UPDCAT
    PutHelp('P'+Self:cCampo,Value,Value,Value,.T.)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Add()

Método que adiciona novo item no array da SX3.

@author 
@since 
@version 
/*/
//-------------------------------------------------------------------
METHOD Add() Class UPDCAT
    
    AADD(Self:aSX3,{Self:cTabela,;      //01-X3_ARQUIVO
    Self:cOrdem,;                       //02-X3_ORDEM
    Self:cCampo,;                       //03-X3_CAMPO
    Self:cTipo,;      //04-X3_TIPO
    Self:nTamanho,;   //05-X3_TAMANHO
    Self:nDecimal,;   //06-X3_DECIMAL
    Self:cTitulo,;    //07-X3_TITULO
    Self:cTitulo,;    //08-X3_TITSPA
    Self:cTitulo,;    //09-X3_TITENG
    Self:cDescr,;     //10-X3_DESCRIC
    Self:cDescr,;     //11-X3_DESCSPA
    Self:cDescr,;     //12-X3_DESCENG
    Self:cPicture,;   //13-X3_PICTURE
    Self:cValid,;     //14-X3_VALID
    Self:cUsado,;     //15-X3_USADO
    Self:cRelac,;     //16-X3_RELACAO
    Self:cF3,;        //17-X3_F3
    Self:nNivel,;     //18-X3_NIVEL
    Self:cReserv,;    //19-X3_RESERV
    Self:cCheck,;     //20-X3_CHECK
    Self:cTriger,;    //21-X3_TRIGGER
    Self:cPropri,;    //22-X3_PROPRI
    Self:cBrowse,;    //23-X3_BROWSE
    Self:cVisual,;    //24-X3_VISUAL
    Self:cContext,;   //25-X3_CONTEXT
    Self:cObrigat,;   //26-X3_OBRIGAT
    Self:cVldUser,;   //27-X3_VLDUSER
    Self:cBox,;       //28-X3_CBOX
    Self:cBox,;       //29-X3_CBOXSPA
    Self:cBox,;       //30-X3_CBOXENG
    Self:cPictVar,;   //31-X3_PICTVAR
    Self:cWhen,;      //32-X3_WHEN
    Self:cIniBrw,;    //33-X3_INIBRW
    Self:cGrpSXG,;    //34-X3_GRPSXG
    Self:cFolder,;    //35-X3_FOLDER
    Self:cPyme})      //36-X3_PYME
    Self:Ini()
    
Return

Static Function Cat83Sx3(oProcess, lWizard, aArqUpd, aResumo)
    Local   nTamDoc     :=  TAMSX3("F3_NFISCAL")[1]
    Local   nTamProd    :=  TAMSX3("B1_COD")[1]
    Local   nTamCli     :=  TAMSX3("A1_COD")[1]
    Local   nTamCnpj    :=  TAMSX3("A1_CGC")[1]
    Local   nTamLoja    :=  TAMSX3("A1_LOJA")[1]
    Local   j:= 0
    Local   i:= 0
    Local   aSX3 := {}
    Local   oX3
    
    //Estrutura para gravacao dos itens no SX3
    Local aEstrut:= {   "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,;
        "X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL",;
        "X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        "X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
        "X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,;
        "X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER",;
        "X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
        "X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG",;
        "X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,;
        "X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"}
    
    IF !lWizard
        oProcess:IncRegua2( 'Atualizando Dicionario de Dados (SX3)' )
    EndIF
    dbSelectArea("SX3")
    SX3->(dbSetOrder(2))
    
    //Início dos campos da CAT083
    oX3 := UPDCAT():New()
    oX3:SX3(@aSX3)
    
    //CCV - Enquadramento Legal (CAT83)
    oX3:Cmp('CCV','CCV_FILIAL','1')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Filial','Filial do Sistema')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Sistema'})
    oX3:Add()
    
    oX3:Cmp('CCV','CCV_CODLEG','2')
    ox3:Tipo('C',4,0,'')
    oX3:Tit('Cod.Legal','Cod.Legal')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Informe Código de ','Enquadramento Legal.'})
    oX3:Add()
    
    oX3:Cmp('CCV','CCV_CODDES','3')
    ox3:Tipo('C',2,0,'')
    oX3:Tit('Cod.Desc.','Cod.Descrição')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({"Código da descrição: ",;
            "01=Inc.I-Op.Interest.aliq.7%;",;
            "02=Inc.I-Op.Interest.aliq.12%;",;
            "03=Inc.I-Op.Internas aliq.7%;",;
            "04=Inc.I-Op.Internas;",;
            "05=Inc.I-Outras;",;
            "06=Inc.II-Red.Base.Calc.;",;
            "07=Inc.III-Saíd.s/pagto imp.-Exp.;",;
            "08=Inc.III-Saíd.s/pagto imp.-Ex.Ind.;",;
            "09=Inc.III-Saíd.s/pagto imp.-ZF Man.;",;
            "10=Inc.III-Saíd.s/pagto imp.-Difer.; ",;
            "11=Inc.III-Saíd.s/pagto imp.-Isenção;",;
            "12=Inc.III-Saíd.s/pagto imp.-ST;",;
            "13=Inc.III-Saíd.s/pagto imp.-Outras."})
    oX3:Add()
    
    oX3:Cmp('CCV','CCV_ANEXO','4')
    ox3:Tipo('C',6,0,'')
    oX3:Tit('Anexo','Anexo')
    oX3:Usa(USD_USO)
    oX3:Hlp({'Informe o Anexo.'})
    oX3:Add()
    
    If SX3->(dbSeek('CCV_ANEXO')) .And. (SX3->X3_OBRIGAT <> '' .Or. SX3->X3_RESERV <> '')
        RecLock("SX3",.F.)
        SX3->X3_OBRIGAT := ''
        SX3->X3_RESERV   := ''
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CCV")
    EndIF
         
    oX3:Cmp('CCV','CCV_ARTIG','5')
    ox3:Tipo('C',4,0,'')
    oX3:Tit('Artigo','Artigo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Informe o Artigo.'})
    oX3:Add()
    
    oX3:Cmp('CCV','CCV_INCIS','6')
    ox3:Tipo('C',6,0,'')
    oX3:Tit('Inciso','Inciso')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Informe o Inciso.'})
    oX3:Add()
    
    oX3:Cmp('CCV','CCV_ALIN','7')
    ox3:Tipo('C',2,0,'')
    oX3:Tit('Alínea','Alínea')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Informe a Alínea.'})
    oX3:Add()
    
    oX3:Cmp('CCV','CCV_PARAG','8')
    ox3:Tipo('C',3,0,'')
    oX3:Tit('Parágrafo','Parágrafo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Informe o Parágrafo.'})
    oX3:Add()
    
    oX3:Cmp('CCV','CCV_ITEM','9')
    ox3:Tipo('C',3,0,'')
    oX3:Tit('Item','Item')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Informe o Item.'})
    oX3:Add()
    
    
    oX3:Cmp('CCV','CCV_LETRA','10')
    ox3:Tipo('C',2,0,'')
    oX3:Tit('"Letra"','"Letra"')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Informe a Letra.'})
    oX3:Add()
    
    oX3:Cmp('CCV','CCV_OBSER','11')
    ox3:Tipo('C',100,0,'')
    oX3:Tit('Observação','Observação')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Informe a Observação.'})
    oX3:Add()
    
    //CAMPOS DA CLP - IDENTIFICAÇÃO DO PARTICIPANTE
    oX3:Cmp('CLP','CLP_FILIAL','1')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Filial','Filial do Sistema')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Sistema'})
    oX3:Add()
    
    oX3:Cmp('CLP','CLP_PERIOD','2')
    ox3:Tipo('D',8,0,'')
    oX3:Tit('Período','Período da Movimentação')
    oX3:Usa(USD_USO)
    oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Período da Movimentação'})
    oX3:Add()
    
    oX3:Cmp('CLP','CLP_IDPART','3')
    ox3:Tipo('C',6,0,'@!')
    oX3:Tit('Id Part.','Id Participante')
    oX3:Hlp({'Id do Participante'})
    oX3:Add()
    
    oX3:Cmp('CLP','CLP_FLPART','4')
    ox3:Tipo('C',TAMSX3("FT_FILIAL")[1],0,'@!')
    oX3:Tit('Filial Part','Filial do Participante')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Participante'})
    oX3:Add()
    
    oX3:Cmp('CLP','CLP_COD','5')
    ox3:Tipo('C',nTamCli,0,'@!')
    oX3:Tit('Cod Part','Código do participante')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Grp('001')
    oX3:Hlp({'Código do Participante'})
    oX3:Add()
    
    oX3:Cmp('CLP','CLP_LOJA','6')
    ox3:Tipo('C',nTamLoja,0,'@!')
    oX3:Tit('Loja Part','Loja do Participante')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Grp('002')
    oX3:Hlp({'Loja do Participante '})
    oX3:Add()
    
    oX3:Cmp('CLP','CLP_TPPART','7')
    ox3:Tipo('C',1,0,'@!')
    oX3:Tit('Tp Part.','Tipo Participante')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Box('1=Fornecedor;2=Cliente;3=Transportadora')
    oX3:Hlp({'Tipo do Participante '})
    oX3:Add()
    
    oX3:Cmp('CLP','CLP_CNPJ','8')
    ox3:Tipo('C',14,0,'@!')
    oX3:Tit('CNPJ','Cnpj Participante')
    oX3:Usa(USD_USO)
    oX3:Rsv(X3_RESER)
    oX3:Hlp({'Cnpj Participante'})
    oX3:Add()
    
    //CAMPOS DA CLQ - IDENTIFICAÇÃO DA NOTA CAT83
    oX3:Cmp('CLQ','CLQ_FILIAL','1')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Filial','Filial do Sistema')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Sistema'})
    oX3:Add()
    
    oX3:Cmp('CLQ','CLQ_IDNF','2')
    ox3:Tipo('C',6,0,'@!')
    oX3:Rlc("GetSXENum('CLQ','CLQ_IDNF')")
    oX3:Tit('Id Nf.','Id Nota Fiscal')
    oX3:Hlp({'Id da Nota Fiscal'})
    oX3:Add()
    
    oX3:Cmp('CLQ','CLQ_DATA','3')
    ox3:Tipo('D',8,0,'')
    oX3:Tit('Data','Data da Movimentação')
    oX3:Usa(USD_USO)
    oX3:Rsv(X3_RESER)
    oX3:Hlp({'Data da Movimentação'})
    oX3:Add()
    
    oX3:Cmp('CLQ','CLQ_TPDOC','4')
    ox3:Tipo('C',3,0,'@!')
    oX3:Tit('Tp Documento','Tipo do Documento')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Tipo do Documento'})
    oX3:Add()
    
    oX3:Cmp('CLQ','CLQ_CFOP','5')
    ox3:Tipo('C',4,0,'@!')
    oX3:Tit('CFOP','CFOP da Operação')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'CFOP da Operação'})
    oX3:Add()
    
    oX3:Cmp('CLQ','CLQ_TPMOV','6')
    ox3:Tipo('C',1,0,'')
    oX3:Tit('Tp Movimento','Tipo de Movimento')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Box('S=Saída;E=Entrada')
    oX3:Hlp({'Tipo da movimentação','S=Saída;E=Entrada'})
    oX3:Add()
    
    oX3:Cmp('CLQ','CLQ_TIPO','7')
    ox3:Tipo('C',1,0,'')
    oX3:Tit('Tipo da NF','Tipo da NF')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Tipo da NF'})
    oX3:Add()
    
    oX3:Cmp('CLQ','CLQ_SERIE','8')
    ox3:Tipo('C',3,0,'@!')
    oX3:Tit('Série','Série do Documento')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Série do Documento'})
    oX3:Add()
    
    oX3:Cmp('CLQ','CLQ_NRDOC','9')
    ox3:Tipo('C',nTamDoc,0,'@!')
    oX3:Tit('Num Docto.','Número do Documento')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Grp('018')
    oX3:Hlp({'Número do Documento'})
    oX3:Add()
    
    oX3:Cmp('CLQ','CLQ_ITEM','10')
    ox3:Tipo('C',4,0,'@!')
    oX3:Tit('Num. Item','Número do Item')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Número do item do ','Documento'})
    oX3:Add()
    
    oX3:Cmp('CLQ','CLQ_DTORI','11')
    ox3:Tipo('D',8,0,'')
    oX3:Tit('Data Ori.','Data Mov. Ori')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Data Mov. NF original'})
    oX3:Add()
    
    oX3:Cmp('CLQ','CLQ_TPDCOR','12')
    ox3:Tipo('C',1,0,'')
    oX3:Tit('Tp. NF Ori','Tp. NF Ori')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Tp. NF Original'})
    oX3:Add()
    
    oX3:Cmp('CLQ','CLQ_SERORI','13')
    ox3:Tipo('C',3,0,'@!')
    oX3:Tit('Série Ori','Série Doc Ori')
    oX3:Usa(USD_USO)
   // oX3:Rsv(X3_RESER)
    oX3:Hlp({'Série Doc Original'})
    oX3:Add()
    
    oX3:Cmp('CLQ','CLQ_DOCORI','14')
    ox3:Tipo('C',nTamDoc,0,'@!')
    oX3:Tit('Doc. Ori','Doc. Orig')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Grp('018')
    oX3:Hlp({'Número Doc Original'})
    oX3:Add()
    
    oX3:Cmp('CLQ','CLQ_ITEORI','15')
    ox3:Tipo('C',4,0,'@!')
    oX3:Tit('Item Orig.','Número do Item Original')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Número do item do ','Documento Original'})
    oX3:Add()
    

    //CAMPOS DA TABELA F01 - Rateios da Cat83
    oX3:Cmp('F01','F01_FILIAL','1')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Filial','Filial do Sistema')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Sistema'})
    oX3:Add()
    
    oX3:Cmp('F01','F01_PERIOD','2')
    ox3:Tipo('C',6,0,'')
    oX3:Tit('Período','Período da Movimentação')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Período de Processamento(MM/AAAA)'})
    oX3:Add()
    
    oX3:Cmp('F01','F01_PRODUT','3')
    ox3:Tipo('C',nTamProd,0,'@!')
    oX3:Tit('Produto','Produto')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:F3('SB1')
    oX3:Grp('030')
    oX3:Vld("existcpo('SB1')")
    oX3:Hlp({'Código do Produto'})
    oX3:Add()
    
    oX3:Cmp('F01','F01_PERRAT','4')
    ox3:Tipo('N',6,2,'@E 999.99')
    oX3:Tit('Perc. Rat.','Percentual Rateio')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Percentual de Rateio.'})
    oX3:Add()
    
    oX3:Cmp('F01','F01_PRCM','5')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('Prç. Médio','Prç. Médio')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Preço Médio'})
    oX3:Add()
    
    oX3:Cmp('F01','F01_FICHA','6')
    ox3:Tipo('C',1,0,'@!')
    oX3:Tit('Ficha','Ficha')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Box('1=4A;2=4B;3=4C')
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Indique a Ficha para qual a','informação deverá ser considerada:', '4A-Rateio Energia Elétrica', '4B-Apuração do Indice de', 'alocação de custo e ICMS', 'do insumo conjunto ao', 'Co-Produto ou Subproduto', 'Resultante', '4C-Rateio GGF.'})
    oX3:Add()
    
    /*oX3:Cmp('F01','F01_INSCON','7')
    ox3:Tipo('C',nTamProd,0,'@!')
    oX3:Tit('Ins.Conj','Código insumo conjunto')
    oX3:Usa(USD_USO)
    oX3:Rsv(X3_RESER)
    oX3:F3('SB1')
    oX3:Grp('030')
    oX3:Vld("existcpo('SB1')")
    oX3:Hlp({'Código do Insumo','em conjunto','Este produto somente deverá','ser informado quando se','tratar da ficha 4B','preço de venda.','Caso contrário deverá estar vazio'})
    oX3:Add()*/
    
     If DbSeek("F01_INSCON")
        RecLock("SX3")
        SX3->(DbDelete())
        SX3->(MsUnLock())
    EndIf
    
    //CAMPOS DA TABELA F04 - CABECALHO DAS FICHAS CAT083
    oX3:Cmp('F04','F04_FILIAL','1')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Filial','Filial do Sistema')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Sistema'})
    oX3:Add()
    
    oX3:Cmp('F04','F04_PERIOD','2')
    ox3:Tipo('D',8,0,'')
    oX3:Tit('Período','Período da Movimentação')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Período de Processamento'})
    oX3:Add()
    
    oX3:Cmp('F04','F04_PROD','3')
    ox3:Tipo('C',nTamProd,0,'@!')
    oX3:Tit('Prod. Ficha','Produto da Ficha')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:F3('SB1')
    oX3:Grp('030')
    oX3:Vld("existcpo('SB1')")
    oX3:Hlp({'Código do Produto'})
    oX3:Add()
    
    oX3:Cmp('F04','F04_FICHA','4')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Ficha','Identificação da Ficha')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Identificação do número da','Ficha na CAT83'})
    oX3:Add()
    
    oX3:Cmp('F04','F04_ID','5')
    ox3:Tipo('C',6,0,'')
    oX3:Tit('Id Cabec','Id do Cabeçalho')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Id do Cabeçalho da Ficha'})
    oX3:Add()
    
    oX3:Cmp('F04','F04_STATUS','6')
    ox3:Tipo('C',1,0,'@!')
    oX3:Tit('Status','Status')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Box('1=Concluído;2=Não Concluído')
    oX3:Hlp({'Status da Ficha'})
    oX3:Add()
    
    oX3:Cmp('F04','F04_PROC','7')
    ox3:Tipo('C',1,0,'@!')
    oX3:Tit('Processa','Controle Processamento')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Box('1=Sim;2=Não')
    oX3:Hlp({'Controle interno de ','Processamento da ficha'})
    oX3:Add()
    
    oX3:Cmp('F04','F04_FATORI','8')
    ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
    oX3:Tit('Fator ICMS','Fator cálculo ICMS')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Fator/Alíquota/MMPF','para cálculo do ICMS'})
    oX3:Add()
    
    oX3:Cmp('F04','F04_FATORC','9')
    ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
    oX3:Tit('Fator Custo','Fator cálculo Custo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Fator/Alíquota/MMPF','para cálculo do Custo'})
    oX3:Add()
    
    oX3:Cmp('F04','F04_OBSER','10')
    ox3:Tipo('C',60,0,'@!')
    oX3:Tit('Observação','Observação da Ficha')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Observação/detalhe da Ficha'})
    oX3:Add()
    
    oX3:Cmp('F04','F04_QTDE','11')
    ox3:Tipo('N',14,8,'@E 99,999.99999999')
    oX3:Tit('Quantidade','Quantidade')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Quantidade referente ao','produto do cabecalho'})
    oX3:Add()
    

    //CAMPOS DA TABELA F05 
    /*oX3:Cmp('F05','F05_FILIAL','1')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Filial','Filial do Sistema')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Sistema'})
    oX3:Add()*/
    
    If DbSeek("F05_FILIAL")
        RecLock("SX3")
        SX3->(DbDelete())
        SX3->(MsUnLock())
    EndIf
    
    /*oX3:Cmp('F05','F05_PROD','2')
    ox3:Tipo('C',nTamProd,0,'@!')
    oX3:Tit('Cod. Produto','Código do Produto')
    oX3:Usa(USD_USO)
    oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:F3('SB1')
    oX3:Grp('030')
    oX3:Vld("existcpo('SB1')")
    oX3:Hlp({'Código do Produto'})
    oX3:Add()*/
    
    If DbSeek("F05_PROD")
        RecLock("SX3")
        SX3->(DbDelete())
        SX3->(MsUnLock())
    EndIf
    
  /*  oX3:Cmp('F05','F05_DESC','3')
    ox3:Tipo('C',50,0,'@!')
    oX3:Tit('Descrição','Descrição do Produto')
    oX3:Rlc('If(!INCLUI,Posicione("SB1",1,xFilial("SB1")+F05->F05_PROD,"B1_DESC")," ")')
    oX3:IniBrw('Posicione("SB1",1,xFilial("SB1")+F05->F05_PROD,"B1_DESC")')
    oX3:Vsu('V')
    oX3:Cntx('V')
    oX3:Usa(USD_USO)
    oX3:Rsv(X3_RESER)
    oX3:Hlp({'Descrição do Produto'})
    oX3:Add()*/
    
    If DbSeek("F05_DESC")
        RecLock("SX3")
        SX3->(DbDelete())
        SX3->(MsUnLock())
    EndIf
    
    /*oX3:Cmp('F05','F05_TM','4')
    ox3:Tipo('C',3,0,'@9')
    oX3:Tit('TP Movimento','Tipo de movimento')
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Usa(USD_USO)
    oX3:Rsv(X3_RESER)
    oX3:Vld("ExistCpo('SF5')")
    oX3:F3('SF5')
    oX3:Hlp({'Tipo de Movimentação','Interna.'})
    oX3:Add()*/
    
    If DbSeek("F05_TM")
        RecLock("SX3")
        SX3->(DbDelete())
        SX3->(MsUnLock())
    EndIf
    
    /*oX3:Cmp('F05','F05_CF','5')
    ox3:Tipo('C',3,0,'@!')
    oX3:Tit('Tipo RE/DE','Tipo de Requisicao/devolu')
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Usa(USD_USO)
    oX3:Rsv(X3_RESER)
    oX3:Hlp({'Tipo de Requisição','e/ou Devolução.'})
    oX3:Add()*/
    
    If DbSeek("F05_TM")
        RecLock("SX3")
        SX3->(DbDelete())
        SX3->(MsUnLock())
    EndIf
    
    /*oX3:Cmp('F05','F05_CODLAN','6')
    ox3:Tipo('C',6,0,'@!')
    oX3:Tit('Cod. Lanc.','Código do Lançamento')
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Usa(USD_USO)
    oX3:Rsv(X3_RESER)
    oX3:Vld("ExistCpo('CDZ')")
    oX3:F3('CDZ')
    oX3:Hlp({'Código do Lançamento da ','CAT83'})
    oX3:Add()*/
    
    If DbSeek("F05_CODLAN")
        RecLock("SX3")
        SX3->(DbDelete())
        SX3->(MsUnLock())
    EndIf
    
    //CAMPOS DA TABELA F06 - Regras de Preenchimento do CodLan na Cat83
    oX3:Cmp('F06','F06_FILIAL','1')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Filial','Filial do Sistema')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Sistema'})
    oX3:Add()
    
    oX3:Cmp('F06','F06_REGRA','2')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Hipótese','Hipótese')
    oX3:Usa(USD_USO)
    oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:F3('XX')
    oX3:Vld("Vazio() .Or. ExistCpo('SX5','XX'+M->F06_REGRA)")
    oX3:Hlp({'Este campo define a regra', 'de movimentação'})
    oX3:Add()
    
     // Alterações de campos na tabela CLR
    If SX3->(dbSeek("F06_REGRA")) .AND. SX3->X3_F3 <> 'XX' //AQUI
        RecLock("SX3",.F.)
        SX3->X3_F3 := 'XX'
        SX3->(MsUnLock())
        aAdd(aArqUpd,"F06")
    EndIF
    
    oX3:Cmp('F06','F06_DREGRA','3')
    ox3:Tipo('C',60,0,'@!')
    oX3:Tit('Descr.Hip','Desc.Hipótese')
    oX3:IniBrw('Posicione("SX5",1,xFilial("SX5")+"ZZ"+F06->F06_REGRA,"X5DESCRI()")')
    oX3:Rlc('If(!INCLUI,Posicione("SX5",1,xFilial("SX5")+"ZZ"+F06->F06_REGRA,"X5DESCRI()"),"")')
    oX3:Vsu('V')
    oX3:Cntx('V')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Descrição do  ', 'código de Hipótese '})
    oX3:Add()
    
    oX3:Cmp('F06','F06_PRODEL','4')
    ox3:Tipo('C',nTamProd,0,'@!')
    oX3:Tit('Prd.Elaborado','Prd.Elaborado')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:F3('SB1')
    oX3:Grp('030')
    oX3:Vld("Vazio() .Or. ExistCpo('SB1',M->F06_PRODEL)")
    oX3:Hlp({'Neste campo deve ser informado', 'o produto que será elaborado.'})
    oX3:Add()
    
    oX3:Cmp('F06','F06_DPRDEL','5')
    ox3:Tipo('C',60,0,'@!')
    oX3:Tit('Desc.Prd.Elaborado','Desc.Prd.Elaborado')
    oX3:IniBrw('Posicione("SB1",1,xFilial("SB1")+F06->F06_PRODEL,"B1_DESC")')
    oX3:Rlc('If(!INCLUI,Posicione("SB1",1,xFilial("SB1")+F06->F06_PRODEL,"B1_DESC")," ")')
    oX3:Vsu('V')
    oX3:Cntx('V')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Neste caso será demonstrado ', 'a descrição do produto elaborado.'})
    oX3:Add()
    
    oX3:Cmp('F06','F06_CODINS','6')
    ox3:Tipo('C',nTamProd,0,'@!')
    oX3:Tit('Cód.Insumo','Cód.Insumo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:F3('SB1')
    oX3:Grp('030')
    oX3:Vld("Vazio() .Or. ExistCpo('SB1',M->F06_CODINS)")
    oX3:Hlp({'Neste campo será informado ', 'o código do Insumo.'})
    oX3:Add()
    
    oX3:Cmp('F06','F06_DINSUM','7')
    ox3:Tipo('C',60,0,'@!')
    oX3:Tit('Desc.Insumo','Desc.Insumo')
    oX3:IniBrw('Posicione("SB1",1,xFilial("SB1")+F06->F06_CODINS,"B1_DESC")')
    oX3:Rlc('If(!INCLUI,Posicione("SB1",1,xFilial("SB1")+F06->F06_CODINS,"B1_DESC")," ")')
    oX3:Vsu('V')
    oX3:Cntx('V')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Neste caso será demonstrado ', 'a descrição do Insumo.'})
    oX3:Add()
    
    oX3:Cmp('F06','F06_CODLAN','8')
    ox3:Tipo('C',6,0,'@!')
    oX3:Tit('Cod. Lanc.','Código do Lançamento')
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Vld("ExistCpo('CDZ')")
    oX3:F3('CDZ')
    oX3:Hlp({'Código do Lançamento da ','CAT83'})
    oX3:Add()
    
    oX3:Cmp('F06','F06_DCODL','9')
    ox3:Tipo('C',60,0,'@!')
    oX3:Tit('Desc.Cod.Lan','Desc.Código de Lançamento')
    oX3:IniBrw('Posicione("CDZ",1,xFilial("CDZ")+F06->F06_CODLAN,"CDZ_DESCR")')
    oX3:Rlc('If(!INCLUI,Posicione("CDZ",1,xFilial("CDZ")+F06->F06_CODLAN,"CDZ_DESCR")," ")')
    oX3:Vsu('V')
    oX3:Cntx('V')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Descrição código ', 'de lançamento da ','CAT83'})
    oX3:Add()
    
    //CAMPOS DA TABELA CLR - TABELA DE MOVIMENTAÇÕES DA CAT83
    oX3:Cmp('CLR','CLR_FILIAL','1')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Filial','Filial do Sistema')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Sistema'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_PERIOD','2')
    ox3:Tipo('D',8,0,'')
    oX3:Tit('Período','Período da Movimentação')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Período de Processamento'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_PROD','3')
    ox3:Tipo('C',nTamProd,0,'@!')
    oX3:Tit('Cod. Produto','Código do Produto')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:F3('SB1')
    oX3:Grp('030')
    oX3:Vld("existcpo('SB1')")
    oX3:Hlp({'Código do Produto'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_PRDMOV','4')
    ox3:Tipo('C',nTamProd,0,'@!')
    oX3:Tit('Prod. Mov.','Prod. Movimentado')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:F3('SB1')
    oX3:Grp('030')
    oX3:Vld("existcpo('SB1')")
    oX3:Hlp({'Prod. Movimentado'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_FICHA','5')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Ficha','Identificação da Ficha')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Identificação do número da','Ficha na CAT83'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_IDNF','6')
    ox3:Tipo('C',6,0,'')
    oX3:Tit('Id NF','Id da Nota Fiscal')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Id da Nota Fiscal'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_PART','7')
    ox3:Tipo('C',nTamCnpj,0,'')
    oX3:Tit('Cod Part.','Cod Participante/Tomador')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Código do Participante','ou do Tomador'})
    oX3:Add()
    
    If SX3->(dbSeek("CLR_PART")) .and. SX3->X3_TAMANHO <> nTamCnpj
        RecLock("SX3",.F.)
        SX3->X3_TAMANHO := nTamCnpj
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CLR")
    EndIf
    
    oX3:Cmp('CLR','CLR_CODREM','8')
    ox3:Tipo('C',nTamCli,0,'@!')
    oX3:Tit('Id Remetente','Id do Remetente')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Código do Remetente',})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_CODDST','9')
    ox3:Tipo('C',nTamCli,0,'@!')
    oX3:Tit('Id Dest','Id do Destinatário')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Código do Destinatário'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_IDDET','10')
    ox3:Tipo('C','6',0,'@!')
    oX3:Tit('Id Detal.','Id do Detalhamento')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Id do detalhamento dos','Valores da Ficha.'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_NRLAN','11')
    ox3:Tipo('N','9',0,'@!')
    oX3:Tit('Num. Lancto.','Número de Lançamento')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Número de lançamento'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_NRORD','12')
    ox3:Tipo('N','9',0,'@!')
    oX3:Tit('Num. Ordem','Número da Ordem')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Número da ordem, identificando','de forma unívoca a operação'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_HIST','13')
    ox3:Tipo('C',50,0,'@!')
    oX3:Tit('Histórico','Histórico da Movimentação')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Histórico da Movimentação'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_FILMOV','14')
    ox3:Tipo('C',TAMSX3("FT_FILIAL")[1],0,'@!')
    oX3:Tit('Filial Orig.','Filial de Origem')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial de Origem do','movimento'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_ARMAZ','15')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Armazém','Armazém')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:F3('NNR')
    oX3:Grp('024')
    oX3:Hlp({'Armazém'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_NUMSEQ','16')
    ox3:Tipo('C',6,0,'@!')
    oX3:Tit('Sequencial','Número Sequencial')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Número Sequencial para','Rastreabilidade na SD3'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_UFINI','17')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('UF Origem','UF de Origem')
    oX3:F3('12')
    oX3:GRP('010')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'UF de origem do serviço ','de transporte'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_UFDST','18')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('UF Destino','UF de Destino')
    oX3:F3('12')
    oX3:GRP('010')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'UF de destino da Mercadoria '})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_TPRD','19')
    ox3:Tipo('C',3,0,'@!')
    oX3:Tit('Tp. Requis.','Tipo de Requisição')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:F3('SF5')
    oX3:Hlp({'Tipo de Requisição para','Rastreabilidade na SD3'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_NRDI','20')
    ox3:Tipo('C',12,0,'@!')
    oX3:Tit('Número da DI','Número da DI')
    oX3:Usa(USD_USO)
    oX3:Rsv(X3_RESER)
    //oX3:Hlp({'Número da DI ','ou DSI'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_CODLAN','21')
    ox3:Tipo('C',6,0,'@!')
    oX3:Tit('Cod. Lanc.','Código do Lançamento')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Vld("Vazio() .Or. ExistCpo('CDZ')")
    oX3:F3('CDZ')
    oX3:Hlp({'Código do Lançamento da ','CAT83'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_TABMOV','22')
    ox3:Tipo('C',3,0,'@!')
    oX3:Tit('Tab. Origem','Tabela de Origem')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Tabela de Origem do Movimento'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_CODORI','23')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Cod. Origem','Código da Ficha de Origem')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Código da Ficha de Origem','Destino'})
    oX3:Add()
    
    // Alterações de campos na tabela CLR
    If SX3->(dbSeek("CLR_CODORI")) .AND. SX3->X3_TAMANHO <> 2
        RecLock("SX3",.F.)
        SX3->X3_TAMANHO := 2
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CLR")
    EndIF
    
    oX3:Cmp('CLR','CLR_UNID','24')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Unidade','Unidade')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Unidade'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_ENQLEG','25')
    ox3:Tipo('C',4,0,'@!')
    oX3:Tit('Enq. Legal','Enquad. Legal')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Código do Enquadramento',' Legal'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_DESPAC','26')
    ox3:Tipo('C',12,0,'@!')
    oX3:Tit('Nro. Desp.','Nro. Desp.')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Número do Despacho'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_COMOPE','27')
    ox3:Tipo('C',1,0,'@!')
    oX3:Tit('Comp. Oper.','Comprovação Operação')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Box('1=Sim;2=Não')
    oX3:Hlp({'Comprovação da operação'})
    oX3:Add()
    
      If SX3->(dbSeek("CLR_COMOPE")) .AND. (SX3->X3_TAMANHO <> 2)
        RecLock("SX3",.F.)
        SX3->X3_TAMANHO := 2
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CLR")
    EndIF
    
    oX3:Cmp('CLR','CLR_VEICUL','28')
    ox3:Tipo('C',nTamProd,0,'@!')
    oX3:Tit('Cod. Veic','Código Veículo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Código do Veículo'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_KM','29')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('KM Perc.','KM Percorrido')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'KM Percorrido'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_INDRAT','30')
    ox3:Tipo('N',18,8,'@E 99,999,999,999.999999')
    oX3:Tit('Índice Rat','Índice Rateio')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Índice Rateio'})
    oX3:Add()
    
    
    If SX3->(dbSeek("CLR_INDRAT")) .AND. (SX3->X3_DECIMAL <> 6 .OR. SX3->X3_TAMANHO <> 18 .OR. SX3->X3_PICTURE <> '@E 99,999,999,999.999999' )
        RecLock("SX3",.F.)
        SX3->X3_DECIMAL := 6
        SX3->X3_TAMANHO := 18
        SX3->X3_PICTURE := '@E 99,999,999,999.999999'
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CLR")
    EndIF
    
    
    oX3:Cmp('CLR','CLR_FOCORR','31')
    ox3:Tipo('C',02,0,'@!')
    oX3:Tit('Ficha Perda','Ficha de perda')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Ficha onde ocorreu a perda'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_TPDOC','32')
    ox3:Tipo('C',3,0,'@!')
    oX3:Tit('Tp Documento','Tipo do Documento')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Tipo do Documento'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_TPMOV','33')
    ox3:Tipo('C',1,0,'@!')
    oX3:Tit('Mov.entre Fichas','Mov.entre Fichas')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Box('S=Saida;E=Entrada;F=Dev.Compra;G=Dev.Venda;D=Estorno(Ent);H=Estorno(Sai);I=Dev.Prod(Ent);J=Dev.Prod(Sai);Z=Dev.Venda F.')
    oX3:Hlp({'Movimentação entre Fichas'})
    oX3:Add()
    
    If SX3->(dbSeek("CLR_TPMOV")) .AND. (SX3->X3_CBOX <> 'S=Saida;E=Entrada;F=Dev.Compra;G=Dev.Venda;D=Estorno(Ent);H=Estorno(Sai);I=Dev.Prod(Ent);J=Dev.Prod(Sai);Z=Dev.Venda F.') //.OR. SX3->X3_TAMANHO <> 1
        RecLock("SX3",.F.)
        SX3->X3_CBOX    := 'S=Saida;E=Entrada;F=Dev.Compra;G=Dev.Venda;D=Estorno(Ent);H=Estorno(Sai);I=Dev.Prod(Ent);J=Dev.Prod(Sai);Z=Dev.Venda F.'
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CLR")
    EndIF
    
    oX3:Cmp('CLR','CLR_IDCAB','34')
    ox3:Tipo('C',6,0,'@!')
    oX3:Tit('Id Cabec','Id do Cabeçalho')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Id do Cabeçalho da Ficha'})
    oX3:Add()
    
    
    oX3:Cmp('CLR','CLR_ICMS','35')
    ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
    oX3:Tit('Vl. ICMS','Valor do ICMS')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor do ICMS'})
    oX3:Add()
    
    If SX3->(dbSeek("CLR_ICMS")) .AND. (SX3->X3_DECIMAL <> 6 .OR. SX3->X3_TAMANHO <> 18 .OR.  SX3->X3_PICTURE <> '@E 99,999,999,999.999999')
        RecLock("SX3",.F.)
        SX3->X3_DECIMAL := 6
        SX3->X3_TAMANHO := 18
        SX3->X3_PICTURE := '@E 99,999,999,999.999999'
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CLR")
    EndIF
    
    oX3:Cmp('CLR','CLR_CUSTO','36')
    ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
    oX3:Tit('Vl. CUSTO','Valor do CUSTO')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor do CUSTO'})
    oX3:Add()
    
    If SX3->(dbSeek("CLR_CUSTO")) .AND. (SX3->X3_DECIMAL <> 6 .OR. SX3->X3_TAMANHO <> 18 .OR.  SX3->X3_PICTURE <> '@E 99,999,999,999.999999')
        RecLock("SX3",.F.)
        SX3->X3_DECIMAL := 6
        SX3->X3_TAMANHO := 18
        SX3->X3_PICTURE := '@E 99,999,999,999.999999'
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CLR")
    EndIF
    
    oX3:Cmp('CLR','CLR_UICMS','37')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Unit ICMS','Valor Unitário do ICMS')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor Unitário do ICMS'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_UCUSTO','38')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Unit CUSTO','Valor Unitário do CUSTO')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor Unitário do CUSTO'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_IPI','39')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Valor IPI','Valor de IPI')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor de IPI'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_OUTROS','40')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Vl Outros','Valor de Outros')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor de Outros Impostos'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_QTDE','41')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Quantidade','Quantidade')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Quantidade da movimentação'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_QTDECP','42')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Coo Prod.','Quantidade Coo Produto')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Quantidade Coo Produto'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_PERCCJ','43')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Perc. Custo','Percentual Custo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Percentual de Custo','conjunto'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_SAIDA','44')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Vl. Saída','Valor de Saída')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor de Saída'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_VCROUT','45')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Cred.Out.','Crédito Outorgado')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor do Crédito Outorgado'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_VCRDSP','46')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Cred Desp','Crédito Despesas')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor do Crédito Despesas','Operacionais'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_VCRCOM','47')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Cred Comun','Crédito Comunicação')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor do Crédito de','Serviço de Comunicação'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_ICMCMP','48')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('ICMS Comp','ICMS Comprovado')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor do ICMS Comprovado'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_ICMSDE','49')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('ICMS Devido','ICMS Devido')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor do ICMS Devido '})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_VPRENG','50')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Tot Oper NG','Total Operação Não Ger.')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Não Geradoras - Valor ','Total da Operação'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_ICMDEB','51')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('ICMS Debit','ICMS Debitado')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Não Geradoras - Valor ','ICMS Debitado p/ Prestador'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_VPREGE','52')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Tot Oper','Total da Operação')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Geradoras - Valor ','Total da Operação'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_ICMST','53')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('ICMS Subst','ICMS Devido como Subst.')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Geradoras - ICMS devido ','Contribuinte Substituto'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_VCROUT','54')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Cred.Out Prp','Crédito Outorgado Próprio')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor do Crédito Outorgado','Prestações Próprias'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_CROUST','55')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Cred.Out ST','Crédito Outorgado ST')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor do Crédito Outorgado','Prestações com ST'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_VALBC','56')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Base Cálc.','Base de Cálculo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor de Base de Cálculo','do Item'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_PCROUT','57')
    ox3:Tipo('N',5,2,'@E 99.99')
    oX3:Tit('Perc. Out.','Percentual Outorgado')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Percentual aplicável ao','Crédito Outorgado'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_TOTICM','58')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Tot. ICMS','Total do ICMS')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor total do ICMS'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_CREDAC','59')
    ox3:Tipo('N',14,6,'@E 9,999,999.999999')
    oX3:Tit('Cred. Acum.','Crédito Acumulado')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor do Crédito Acumulado','Gerado'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_ALIQ','60')
    ox3:Tipo('N',5,2,'@E 99.99')
    oX3:Tit('Alíquota','Alíquota')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Alíquota'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_PERRAT','61')
    ox3:Tipo('N',6,2,'@E 999.99')
    oX3:Tit('Perc. Rat.','Percentual Rateio')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Percentual de Rateio.'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_ORIDES','62')
    ox3:Tipo('C',1,0,'@!')
    oX3:Tit('Orig./Dest.','Origem/Destino')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Box('O=Origem;D=Destino')
    oX3:Hlp({'Indica se informações são','referente a origem ou','destino nas fichas','da CAT83.','O=Origem','D=Destino'})
    oX3:Add()
    
    oX3:Cmp('CLR','CLR_EXPIND','63')
    ox3:Tipo('C',3,0,'@!')
    oX3:Tit('Exp.Indireta','Exp.Indireta')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Indica se é uma ','Exportação Indireta'})
    oX3:Add()
    
    //CAMPOS DA TABELA CLT - Rateios CAT83
    oX3:Cmp('CLT','CLT_FILIAL','1')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Filial','Filial do Sistema')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Sistema'})
    oX3:Add()
    
    oX3:Cmp('CLT','CLT_PERIOD','2')
    ox3:Tipo('D',8,0,'')
    oX3:Tit('Período','Período da Movimentação')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Período de Processamento'})
    oX3:Add()
    
    oX3:Cmp('CLT','CLT_PRDDST','3')
    ox3:Tipo('C',nTamProd,0,'@!')
    oX3:Tit('Prod Dest','Produto Destino')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:F3('SB1')
    oX3:Grp('030')
    oX3:Vld("existcpo('SB1')")
    oX3:Hlp({'Código do Produto', 'de Destino'})
    oX3:Add()
    
    oX3:Cmp('CLT','CLT_FICHA','4')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Ficha','Identificação da Ficha')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Identificação do número da','Ficha na CAT83'})
    oX3:Add()
    
    oX3:Cmp('CLT','CLT_PERRAT','5')
    ox3:Tipo('N',6,2,'@E 999.99')
    oX3:Tit('Perc. Rat.','Percentual Rateio')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Percentual de Rateio.'})
    oX3:Add()
    
    oX3:Cmp('CLT','CLT_VALCUS','6')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('Vl. CUSTO','Valor do CUSTO')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor do CUSTO'})
    oX3:Add()
    
    oX3:Cmp('CLT','CLT_VALICM','7')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('Vl. ICMS','Valor do ICMS')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor do ICMS'})
    oX3:Add()
    
    oX3:Cmp('CLT','CLT_INSUMO','8')
    ox3:Tipo('C',nTamProd,0,'@!')
    oX3:Tit('Insumo','Código Insumo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:F3('SB1')
    oX3:Grp('030')
    oX3:Vld("existcpo('SB1')")
    oX3:Hlp({'Código do Insumo'})
    oX3:Add()
    
    oX3:Cmp('CLT','CLT_QTDE','9')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('Quantidade','Quantidade')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Quantidade da movimentação'})
    oX3:Add()
    
    oX3:Cmp('CLT','CLT_PRCUNI','10')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('Prec Med Uni','Preço Unitário Médio')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor do Preço Unitário','Médio'})
    oX3:Add()
    
    oX3:Cmp('CLT','CLT_VLPRJS','11')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('Vl Projetado','Valor Projetado')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor Projetado das Saídas'})
    oX3:Add()
    
    oX3:Cmp('CLT','CLT_PEATIC','12')
    ox3:Tipo('N',6,2,'@E 999.99')
    oX3:Tit('Perc. Insu.','Percentual Insumo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Percentual de Atribuição','do Insumo Conjunto'})
    oX3:Add()
    

    //CAMPOS DA TABELA CLU - FICHA 5A
    oX3:Cmp('CLU','CLU_FILIAL','1')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Filial','Filial do Sistema')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Sistema'})
    oX3:Add()
    
    oX3:Cmp('CLU','CLU_PERIOD','2')
    ox3:Tipo('D',8,0,'')
    oX3:Tit('Período','Período da Movimentação')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Período de Processamento'})
    oX3:Add()
    
    oX3:Cmp('CLU','CLU_PROD','3')
    ox3:Tipo('C',nTamProd,0,'@!')
    oX3:Tit('Prod Acabado','Produto Acabado')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:F3('SB1')
    oX3:Grp('030')
    oX3:Vld("existcpo('SB1')")
    oX3:Hlp({'Produto acabado'})
    oX3:Add()
    
    oX3:Cmp('CLU','CLU_PRDINS','4')
    ox3:Tipo('C',nTamProd,0,'@!')
    oX3:Tit('Prod Insumo','Produto Insumo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:F3('SB1')
    oX3:Grp('030')
    oX3:Vld("existcpo('SB1')")
    oX3:Hlp({'Produto Insumo'})
    oX3:Add()
    
    oX3:Cmp('CLU','CLU_UNID','5')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Unidade','Unidade')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Unidade'})
    oX3:Add()
    
    oX3:Cmp('CLU','CLU_QUANT','6')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('Qtde. Prod.','Qtde Produto Concluído')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Quantidade de Produto','Concluído no Período'})
    oX3:Add()
    
    oX3:Cmp('CLU','CLU_QTDINS','7')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('Qtde. Insumo','Qtde Insumo utilizado')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Quantidade de Insumo','utilizado no Período'})
    oX3:Add()
    
    oX3:Cmp('CLU','CLU_QTDUNT','8')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('Insumo Uni.','Qtde Insumo Unidade')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Quantidade de Insumo','utilizado por unidade','de Produto'})
    oX3:Add()
    
    oX3:Cmp('CLU','CLU_UNTCUS','9')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('Custo Unit','Custo Unitário')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor unitário do Custo'})
    oX3:Add()
    
    oX3:Cmp('CLU','CLU_VALCUS','10')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('Total Custo','Custo Total do Insumo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor do Custo Total do','Insumo por unidade','de Produto'})
    oX3:Add()
    
    oX3:Cmp('CLU','CLU_UNTICM','11')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('ICMS Unit','ICMS Unitário')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor Unitário do ICMS','do Insumo'})
    oX3:Add()
    
    oX3:Cmp('CLU','CLU_VALICM','12')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('Total ICMS','ICMS Total do Insumo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor Total do ICMS do','Insumo por unidade','de Produto'})
    oX3:Add()
    
    oX3:Cmp('CLU','CLU_PERDA','13')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('Perda','Perda Normal')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Perda Normal'})
    oX3:Add()
    
    oX3:Cmp('CLU','CLU_GANHO','14')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('Ganho','Ganho Normal')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Ganho Normal'})
    oX3:Add()
    
    oX3:Cmp('CLU','CLU_APPROD','7')
    ox3:Tipo('C',1,0,'@!')
    oX3:Tit('Ap.Produção','Apontamento de Produção')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Box('1=Sim;2=Não')
    oX3:Hlp({'Controle interno ','para identificar se houve','ou não apontamento','de produção','no período'})
    oX3:Add() 
    
    /*oX3:Cmp('CLU','CLU_OP','8')
    ox3:Tipo('C',15,0,'@!')
    oX3:Tit('OP','Ordem de Produção')
    oX3:Usa(USD_USO)
    oX3:Rsv(X3_RESER)
    oX3:Hlp({'Ordem de Produção'})
    oX3:Add() */
    
    //CAMPOS DA TABELA CLV - FICHA 5G
    oX3:Cmp('CLV','CLV_FILIAL','1')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Filial','Filial do Sistema')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Sistema'})
    oX3:Add()
    
    oX3:Cmp('CLV','CLV_PERIOD','2')
    ox3:Tipo('D',8,0,'')
    oX3:Tit('Período','Período da Movimentação')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Período de Processamento'})
    oX3:Add()
    
    oX3:Cmp('CLV','CLV_PROD','3')
    ox3:Tipo('C',nTamProd,0,'@!')
    oX3:Tit('Prod. Elab.','Produto em Elaboração')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:F3('SB1')
    oX3:Grp('030')
    oX3:Vld("existcpo('SB1')")
    oX3:Hlp({'Código do Produto em','Elaboração'})
    oX3:Add()
    
     If SX3->(dbSeek("CLV_PROD")) .AND. SX3->X3_F3 <> 'SB1'
        RecLock("SX3",.F.)
        SX3->X3_F3 := 'SB1'
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CLV")
    EndIF
    
    
    oX3:Cmp('CLV','CLV_PRDINS','4')
    ox3:Tipo('C',nTamProd,0,'@!')
    oX3:Tit('Cod. Insumo','Código do Insumo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:F3('SB1')
    oX3:Grp('030')
    oX3:Vld("existcpo('SB1')")
    oX3:Hlp({'Código do Insumo'})
    oX3:Add()
    
     If SX3->(dbSeek("CLV_PRDINS")) .AND. SX3->X3_F3 <> 'SB1'
        RecLock("SX3",.F.)
        SX3->X3_F3 := 'SB1'
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CLV")
    EndIF
    
    oX3:Cmp('CLV','CLV_QUANT','5')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('Qtd. Insumo','Quantidade de Insumo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Quantidade de Insumo'})
    oX3:Add()
    
    oX3:Cmp('CLV','CLV_VALCUS','6')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('Custo Insumo','Valor Custo do Insumo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor do Custo do Insumo'})
    oX3:Add()
    
    oX3:Cmp('CLV','CLV_VALICM','7')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('ICMS Insumo','Valor do ICMS do Insumo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor do ICMS do Insumo'})
    oX3:Add()
    
    //CAMPOS DA TABELA CLW - FICHA 5H
    oX3:Cmp('CLW','CLW_FILIAL','1')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Filial','Filial do Sistema')
    oX3:Usa(X3_USADO_NAOUSADO)
    //oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Sistema'})
    oX3:Add()
    
    oX3:Cmp('CLW','CLW_PERIOD','2')
    ox3:Tipo('D',8,0,'')
    oX3:Tit('Período','Período da Movimentação')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Período de Processamento'})
    oX3:Add()
    
    oX3:Cmp('CLW','CLW_PROD','3')
    ox3:Tipo('C',nTamProd,0,'@!')
    oX3:Tit('Cod. Produto','Código do Produto')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:F3('SB1')
    oX3:Grp('030')
    oX3:Vld("existcpo('SB1')")
    oX3:Hlp({'Código do Produto'})
    oX3:Add()
    
    oX3:Cmp('CLW','CLW_NRLAN','4')
    ox3:Tipo('N','9',0,'@!')
    oX3:Tit('Num. Lancto.','Número de Lançamento')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Número de lançamento'})
    oX3:Add()
    
    oX3:Cmp('CLW','CLW_NRDOC','5')
    ox3:Tipo('C',nTamDoc,0,'@!')
    oX3:Tit('Doc. Rem.','Documento de Remessa')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Grp('018')
    oX3:Hlp({'Número do documento de remessa'})
    oX3:Add()
    
    oX3:Cmp('CLW','CLW_SERIE','6')
    ox3:Tipo('C',3,0,'@!')
    oX3:Tit('Série','Série do Documento de Remessa')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Série do Documento de Remessa'})
    oX3:Add()
    
    oX3:Cmp('CLW','CLW_DTDCEX','7')
    ox3:Tipo('D',8,0,'')
    oX3:Tit('Dt Doc Exp','Data Doc Exportador')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Data do Documento Fiscal','do Exportador'})
    oX3:Add()
    
    oX3:Cmp('CLW','CLW_NRDCEX','8')
    ox3:Tipo('C',nTamDoc,0,'@!')
    oX3:Tit('Doc. Exp','Documento do Exportador')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Grp('018')
    oX3:Hlp({'Número do Documento ','do Exportador'})
    oX3:Add()
    
    oX3:Cmp('CLW','CLW_SRDCEX','9')
    ox3:Tipo('C',3,0,'@!')
    oX3:Tit('Série Exp','Série do Documento Exportador')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Série do Documento do','Exportador'})
    oX3:Add()
    
    oX3:Cmp('CLW','CLW_NRDESP','10')
    ox3:Tipo('C',12,0,'@!')
    oX3:Tit('Nro. Desp.','Nro. Desp.')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Número da Declaração para','Despacho de Exportação'})
    oX3:Add()
    
    //CAMPOS DA TABELA CLX - FICHA 5I
    oX3:Cmp('CLX','CLX_FILIAL','1')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Filial','Filial do Sistema')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Sistema'})
    oX3:Add()
    
    oX3:Cmp('CLX','CLX_PERIOD','2')
    ox3:Tipo('D',8,0,'')
    oX3:Tit('Período','Período da Movimentação')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Período de Processamento'})
    oX3:Add()
    
    oX3:Cmp('CLX','CLX_CODVCL','3')
    ox3:Tipo('C',nTamProd,0,'@!')
    oX3:Tit('Cod. Veic','Código Veículo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Código de Identificação','do Veículo Transportador'})
    oX3:Add()
    
    oX3:Cmp('CLX','CLX_PLACA','4')
    ox3:Tipo('C',6,0,'@!')
    oX3:Tit('Placa Veic.','Placa do Veículo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Placa do Veículo'})
    oX3:Add()
    
    oX3:Cmp('CLX','CLX_CNPJ','5')
    ox3:Tipo('C',14,0,'@R 99.999.999/9999-99')
    oX3:Tit('CNPJ/CPF','CNPJ/CPF do Proprietário')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'CNPJ/CPF do Proprietário'})
    oX3:Add()
    
    oX3:Cmp('CLX','CLX_UF','6')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('UF Veículo','UF do Veículo')
    oX3:F3('12')
    oX3:GRP('010')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Unidade de Federação de','Registro do Veículo'})
    oX3:Add()
    
    oX3:Cmp('CLX','CLX_MUN','7')
    ox3:Tipo('C',60,0,'@!')
    oX3:Tit('Município','Município')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Município do Veículo'})
    oX3:Add()
    
    oX3:Cmp('CLX','CLX_RENAV','8')
    ox3:Tipo('C',20,0,'@!')
    oX3:Tit('Renavam','Renavam')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Número do Renavam do Veículo'})
    oX3:Add()
    
    oX3:Cmp('CLX','CLX_MARCA','9')
    ox3:Tipo('C',30,0,'@!')
    oX3:Tit('Marca Veic','Marca do Veículo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Marca do Veículo'})
    oX3:Add()
    
    oX3:Cmp('CLX','CLX_MOD','10')
    ox3:Tipo('C',30,0,'@!')
    oX3:Tit('Modelo Veic','Modelo do Veículo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Modelo do Veículo'})
    oX3:Add()
    
    oX3:Cmp('CLX','CLX_ANO','11')
    ox3:Tipo('C',4,0,'@!')
    oX3:Tit('Ano Veic','Ano do Veículo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Ano do Veículo'})
    oX3:Add()
    
    oX3:Cmp('CLX','CLX_RCOMB','12')
    ox3:Tipo('N',14,2,'@E 99,999,999,999.99')
    oX3:Tit('Rend Combus','Rendimento Combustível')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Rendimento do Combustível'})
    oX3:Add()
    
    //CAMPOS DA TABELA CLZ - Identificação do documento
    oX3:Cmp('CLZ','CLZ_FILIAL','1')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Filial','Filial do Sistema')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Sistema'})
    oX3:Add()
    
    oX3:Cmp('CLZ','CLZ_CODIGO','2')
    ox3:Tipo('C',3,0,'@!')
    oX3:Tit('Código','Código Ident. Documento')
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Código de Identificação','de Documento referente','as movimentações internas'})
    oX3:Add()
    
    oX3:Cmp('CLZ','CLZ_DESC','3')
    ox3:Tipo('C',50,0,'@!')
    oX3:Tit('Descrição','Descrição do Código')
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Descrição do Código','de Identificação do','Documento'})
    oX3:Add()
    
    oX3:Cmp('CLZ','CLZ_TM','4')
    ox3:Tipo('C',3,0,'@!')
    oX3:Tit('TP Movimento','Tipo de movimento')
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:F3('SF5')
    oX3:Hlp({'Tipo de Movimentação','Interna.'})
    oX3:Add()
    
    oX3:Cmp('CLZ','CLZ_CF','5')
    ox3:Tipo('C',3,0,'@!')
    oX3:Tit('Tipo RE/DE','Tipo de Requisicao/devolu')
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Tipo de Requisição','e/ou Devolução.'})
    oX3:Add()
    
    //CAMPOS DA TABELA CDU - SALDOS CAT83
    oX3:Cmp('CDU','CDU_FILIAL','01')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Filial','Filial do Sistema')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Sistema'})
    oX3:Add()
    
    
    If SX3->(dbSeek("CDU_FILIAL")) .AND. SX3->X3_USADO <> X3_USADO_NAOUSADO
        RecLock("SX3",.F.)
        SX3->X3_USADO := X3_USADO_NAOUSADO
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDU")
    EndIF
    
    oX3:Cmp('CDU','CDU_PERIOD','02')
    ox3:Tipo('C',6,0,'@!')
    oX3:Tit('Per(AAAAMM)','Periodo de apuracao(AAAA)')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Informe o periodo de', 'apuracao no formato(AAAAMM)'})
    oX3:Add()
    
    oX3:Cmp('CDU','CDU_FICHA','03')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Ficha','Ficha Cat83')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:F3('SS')
    oX3:Chk('ExistCpo("SX5","SS"+M->CDU_FICHA)')
    oX3:Hlp({'Informe a ficha Cat83', 'que este saldo se refere'})
    oX3:Add()
    
    oX3:Cmp('CDU','CDU_PRODUT','04')
    ox3:Tipo('C',15,0,'@!')
    oX3:Tit('Produto','Produto')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:F3('SB1')
    oX3:Chk('existcpo("SB1")')
    oX3:Hlp({'Produto'})
    oX3:Add()
    
    oX3:Cmp('CDU','CDU_QTDINI','05')
    ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
    oX3:Tit('Sld. Qtd. Ini.','Saldo Inicial (Quantidade)')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Saldo (Quantidade) Inicial.'})
    oX3:Add()
    
    If SX3->(dbSeek('CDU_QTDINI')) .AND. SX3->X3_OBRIGAT <> ''
        RecLock("SX3",.F.)
        SX3->X3_OBRIGAT := ""
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDU")
    EndIF
    
    oX3:Cmp('CDU','CDU_CUSINI','06')
    ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
    oX3:Tit('Sld. Custo Ini.','Saldo Inicial de Custo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    //oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Saldo Inicial de Custo.'})
    oX3:Add()
    
    If SX3->(dbSeek('CDU_CUSINI')) .AND. SX3->X3_OBRIGAT <> ''
        RecLock("SX3",.F.)
        SX3->X3_OBRIGAT := ""
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDU")
    EndIF
    
    oX3:Cmp('CDU','CDU_ICMINI','07')
    ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
    oX3:Tit('Sld. ICMS Ini.','Saldo Inicial de ICMS')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    //oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Saldo Inicial de ICMS'})
    oX3:Add()
    
    If SX3->(dbSeek('CDU_ICMINI')) .AND. SX3->X3_OBRIGAT <> ''
        RecLock("SX3",.F.)
        SX3->X3_OBRIGAT := ""
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDU")
    EndIF
    
    oX3:Cmp('CDU','CDU_QTDFIM','08')
    ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
    oX3:Tit('Sld. Qtd. Fin.','Saldo Final (Quantidade)')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Saldo (Quantidade) Final.'})
    oX3:Add()
    
    If SX3->(dbSeek("CDU_QTDFIM")) .AND. (SX3->X3_DECIMAL <> 6 .OR. SX3->X3_TAMANHO <> 18 .OR.  SX3->X3_PICTURE <> '@E 99,999,999,999.999999' .OR. SX3->X3_OBRIGAT == X3_OBRIGATORIO)
        RecLock("SX3",.F.)
        SX3->X3_DECIMAL := 6
        SX3->X3_TAMANHO := 18
        SX3->X3_PICTURE := '@E 99,999,999,999.999999'
        SX3->X3_OBRIGAT := ""
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDU")
    EndIF
    
    oX3:Cmp('CDU','CDU_VALCUS','09')
    ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
    oX3:Tit('Sld Custo','Sld Custo')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Informe o saldo de Custo do produto'})
    oX3:Add()
    
    If SX3->(dbSeek("CDU_VALCUS")) .AND. (SX3->X3_DECIMAL <> 6 .OR. SX3->X3_TAMANHO <> 18 .OR.  SX3->X3_PICTURE <> '@E 99,999,999,999.999999' .OR. SX3->X3_OBRIGAT == X3_OBRIGATORIO)
        RecLock("SX3",.F.)
        SX3->X3_DECIMAL := 6
        SX3->X3_TAMANHO := 18
        SX3->X3_PICTURE := '@E 99,999,999,999.999999'
        SX3->X3_OBRIGAT := ""
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDU")
    EndIF
    
    
    oX3:Cmp('CDU','CDU_VALICM','10')
    ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
    oX3:Tit('Sld ICMS','Sld ICMS')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Hlp({'Informe o saldo de ICMS do produto'})
    oX3:Add()
    
    If SX3->(dbSeek("CDU_VALICM")) .AND. (SX3->X3_DECIMAL <> 6 .OR. SX3->X3_TAMANHO <> 18 .OR.  SX3->X3_PICTURE <> '@E 99,999,999,999.999999' .OR. SX3->X3_OBRIGAT == X3_OBRIGATORIO)
        RecLock("SX3",.F.)
        SX3->X3_DECIMAL := 6
        SX3->X3_TAMANHO := 18
        SX3->X3_PICTURE := '@E 99,999,999,999.999999'
        SX3->X3_OBRIGAT := ""
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDU")
    EndIF
    
    /*oX3:Cmp('CDU','CDU_QTDPER','11')
    ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
    oX3:Tit('Qtd. Período','Qtd. Conc/Transf. Período')
    oX3:Usa(USD_USO)
    oX3:Rsv(X3_RESER)
    oX3:Hlp({'Quantidade de Produto','Concluído e transferido','no período'})
    oX3:Add()*/
    
    /*If SX3->(dbSeek("CDU_QTDPER")) .AND. (SX3->X3_DECIMAL <> 6 .OR. SX3->X3_TAMANHO <> 18 .OR.  SX3->X3_PICTURE <> '@E 99,999,999,999.999999' .OR. SX3->X3_OBRIGAT == X3_OBRIGATORIO)
        RecLock("SX3",.F.)
        SX3->X3_DECIMAL := 6
        SX3->X3_TAMANHO := 18
        SX3->X3_PICTURE := '@E 99,999,999,999.999999'
        SX3->X3_OBRIGAT := ""
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDU")
    EndIF*/
    
    If SX3->(dbSeek("CDU_QTDPER")) .AND. SX3->X3_USADO <> X3_USADO_NAOUSADO
        RecLock("SX3",.F.)
        SX3->X3_USADO := X3_USADO_NAOUSADO
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDU")
    EndIF
    
    
   /* oX3:Cmp('CDU','CDU_CUSPER','12')
    ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
    oX3:Tit('Custo Unitário','Custo Unitário Período')
    oX3:Usa(USD_USO)
    oX3:Rsv(X3_RESER)
    oX3:Hlp({'Custo unitário do Produto','Concluído e transferido','no período'})
    oX3:Add()*/
    
    /*If SX3->(dbSeek("CDU_CUSPER")) .AND. (SX3->X3_DECIMAL <> 6 .OR. SX3->X3_TAMANHO <> 18 .OR.  SX3->X3_PICTURE <> '@E 99,999,999,999.999999' .OR. SX3->X3_OBRIGAT == X3_OBRIGATORIO)
        RecLock("SX3",.F.)
        SX3->X3_DECIMAL := 6
        SX3->X3_TAMANHO := 18
        SX3->X3_PICTURE := '@E 99,999,999,999.999999'
        SX3->X3_OBRIGAT := ""
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDU")
    EndIF*/
   
    If SX3->(dbSeek("CDU_CUSPER")) .AND. SX3->X3_USADO <> X3_USADO_NAOUSADO
        RecLock("SX3",.F.)
        SX3->X3_USADO := X3_USADO_NAOUSADO
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDU")
    EndIF
    
    /*oX3:Cmp('CDU','CDU_ICMPER','13')
    ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
    oX3:Tit('Val ICMS un.','Valor ICMS Unitário Período')
    oX3:Usa(USD_USO)
    oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor unitário de ICMS ','do Produto Concluído e ','transferido no período'})
    oX3:Add()
    
    
    If (SX3->(dbSeek("CDU_ICMPER"))) .AND. ((SX3->X3_DECIMAL == 6) .OR. SX3->X3_TAMANHO <> 18 .OR.  SX3->X3_PICTURE <> '@E 99,999,999,999.999999' .OR. SX3->X3_OBRIGAT == X3_OBRIGATORIO)
        RecLock("SX3",.F.)
        SX3->X3_DECIMAL := 6
        SX3->X3_TAMANHO := 18
        SX3->X3_PICTURE := '@E 99,999,999,999.999999'
        SX3->X3_OBRIGAT := ""
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDU")
    EndIF*/
    
    If SX3->(dbSeek("CDU_ICMPER")) .AND. SX3->X3_USADO <> X3_USADO_NAOUSADO
        RecLock("SX3",.F.)
        SX3->X3_USADO := X3_USADO_NAOUSADO
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDU")
    EndIF
    
    /*oX3:Cmp('CDU','CDU_MICMS','14')
    ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
    oX3:Tit('Média do ICMS','Valor da Média do ICMS')
    oX3:Usa(USD_USO)
    oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor da Média do ICMS'})
    oX3:Add()
    
    If SX3->(dbSeek("CDU_MICMS"))
        RecLock("SX3",.F.)
        IF SX3->X3_DECIMAL <> 6
            SX3->X3_DECIMAL := 6
        EndIf
        
        IF SX3->X3_TAMANHO <> 18
            SX3->X3_TAMANHO := 18
        EndIf
        
        IF SX3->X3_PICTURE <> '@E 99,999,999,999.999999'
            SX3->X3_PICTURE := '@E 99,999,999,999.999999'
        EndIf
        
        IF SX3->X3_OBRIGAT <> ' '
            SX3->X3_OBRIGAT := ""
        EndIf
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDU")
    EndIF*/
    
    If SX3->(dbSeek("CDU_MICMS")) .AND. SX3->X3_USADO <> X3_USADO_NAOUSADO
        RecLock("SX3",.F.)
        SX3->X3_USADO := X3_USADO_NAOUSADO
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDU")
    EndIF
    
   /* oX3:Cmp('CDU','CDU_MCUSTO','15')
    ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
    oX3:Tit('Média do Custo','Valor da Média do Custo')
    oX3:Usa(USD_USO)
    oX3:Rsv(X3_RESER)
    oX3:Hlp({'Valor da Média do Custo'})
    oX3:Add()
    
    If SX3->(dbSeek("CDU_MCUSTO"))
        RecLock("SX3",.F.)
        IF SX3->X3_DECIMAL <> 6
            SX3->X3_DECIMAL := 6
        EndIf
        
        If SX3->X3_TAMANHO <> 18
            SX3->X3_TAMANHO := 18
        EndIf
        
        If SX3->X3_PICTURE <> '@E 99,999,999,999.999999'
            SX3->X3_PICTURE := '@E 99,999,999,999.999999'
        EndIf
        
        If SX3->X3_OBRIGAT <> ' '
            SX3->X3_OBRIGAT := ""
        EndIf
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDU")
    EndIF*/
    
        
    If SX3->(dbSeek("CDU_MCUSTO")) .AND. SX3->X3_USADO <> X3_USADO_NAOUSADO
        RecLock("SX3",.F.)
        SX3->X3_USADO := X3_USADO_NAOUSADO
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDU")
    EndIF
    
    //CAMPOS DA TABELA CDZ - CODIGO DE LANÇAMENTO CAT83
    oX3:Cmp('CDZ','CDZ_FILIAL','01')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Filial','Filial do Sistema')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Sistema'})
    oX3:Add()
    
    oX3:Cmp('CDZ','CDZ_CODLAN','02')
    ox3:Tipo('C',6,0,'@!')
    oX3:Tit('Cod.Cat83','Cod. Lancamento Cat83')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Cod. Lancamento Cat83'})
    oX3:Add()
    
    oX3:Cmp('CDZ','CDZ_DESCR ','03')
    ox3:Tipo('C',100,0,'@!')
    oX3:Tit('Descrição','Descrição')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Obr(X3_OBRIGATORIO)
    oX3:Hlp({'Descrição Cod. Lancamento'})
    oX3:Add()
    
     
    If SX3->(dbSeek("CDZ_DESCR")) .And. SX3->X3_TAMANHO <> 100
        RecLock("SX3",.F.)
        SX3->X3_TAMANHO := 100
        SX3->(MsUnLock())
        aAdd(aArqUpd,"CDZ")
    EndIF    
    
    //Tabela de perdas do PCP, criado aqui, pois pode ser que o cliente não tenha executado o UPDPCP29
    oX3:Cmp('SBC','BC_CODLAN','28')
    ox3:Tipo('C',6,0,'@!')
    oX3:Tit('Cod.Cat83','Cod.Cat83')
    oX3:Usa(USD_USO)
    //oX3:Rsv(X3_RESER)
    oX3:Nvl('1')
    oX3:F3('CDZ')
    oX3:Vld("Vazio() .Or. ExistCpo('CDZ')")
    oX3:Hlp({'Cod.Lançamento', ' Cat83'})
    oX3:Add()
    
    
    //Tabela de Log, preenchimento da CDU
    oX3:Cmp('F0H','F0H_FILIAL','01')
    ox3:Tipo('C',2,0,'@!')
    oX3:Tit('Filial','Filial do Sistema')
    oX3:Usa(X3_USADO_NAOUSADO)
    oX3:Rsv(X3_RESER)
    oX3:Prop('S')
    oX3:Brw('N')
    oX3:Vsu('V')
    oX3:Cntx('R')
    oX3:GRP('033')
    oX3:Pyme('S')
    oX3:Hlp({'Filial do Sistema'})
    oX3:Add()
    
   oX3:Cmp('F0H','F0H_ID','02')
   ox3:Tipo('C',15,0,'@!')
   oX3:Tit('Chave','Chave')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Hlp({'Chave do Registro'})
   oX3:Add()
    
   oX3:Cmp('F0H','F0H_TABORI','03')
   ox3:Tipo('C',3,0,'@!')
   oX3:Tit('Tabela o Ori','Tabela Original')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Hlp({'Tabela que originou os dados'})
   oX3:Add()
   
   
   oX3:Cmp('F0H','F0H_RECTAB','04')
   ox3:Tipo('N',10,0,'')
   oX3:Tit('Recno Ori','Recno Ori')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Hlp({'Recno da tabela que originou os dados'})
   oX3:Add()
    
   oX3:Cmp('F0H','F0H_FICHA','05')
   ox3:Tipo('C',2,0,'@!')
   oX3:Tit('Ficha','Ficha')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Hlp({'Ficha'})
   oX3:Add()
   
   
   

   oX3:Cmp('F0H','F0H_NF','06')
   ox3:Tipo('C',nTamDoc,0,'@!')
   oX3:Tit('Num Docto.','Número do Documento')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Grp('018')
   oX3:Hlp({'Número do Documento'})
   oX3:Add()
    
   oX3:Cmp('F0H','F0H_SERIE','07')
   ox3:Tipo('C',3,0,'@!')
   oX3:Tit('Série','Série do Documento')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Hlp({'Série do Documento'})
   oX3:Add()
    
   oX3:Cmp('F0H','F0H_DATA','08')
   ox3:Tipo('C',20,0,'@!')
   oX3:Tit('Data','Data de Emissão')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Hlp({'Data de Emissão'})
   oX3:Add()
    
   oX3:Cmp('F0H','F0H_FORNECE','09')
   ox3:Tipo('C',30,0,'@!')
   oX3:Tit('Fornecedor','Fornecedor da NF')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Hlp({'Fornecedor da NF'})
   oX3:Add()
        
   oX3:Cmp('F0H','F0H_ITEM','10')
   ox3:Tipo('C',4,0,'@!')
   oX3:Tit('Num. Item','Número do Item')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Hlp({'Número do item do ','Documento'})
   oX3:Add()
    
   oX3:Cmp('F0H','F0H_PRODUT','11')
   ox3:Tipo('C',nTamProd,0,'@!')
   oX3:Tit('Produto','Produto')
   oX3:Usa(USD_USO)
  // oX3:Rsv(X3_RESER)
   oX3:Obr(X3_OBRIGATORIO)
   oX3:F3('SB1')
   oX3:Grp('030')
   oX3:Vld("existcpo('SB1')")
   oX3:Hlp({'Código do Produto'})
   oX3:Add()
    
   oX3:Cmp('F0H','F0H_QTD','12')
   ox3:Tipo('N',14,6,'@E 9,999,999.999999')
   oX3:Tit('Quantidade','Quantidade')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Hlp({'Quantidade encontrada na Busca'})
   oX3:Add()

   oX3:Cmp('F0H','F0H_ICMS','13')
   ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
   oX3:Tit('Vl. ICMS','Valor do ICMS')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Hlp({'Valor do ICMS encontrado'})
   oX3:Add()
    
   oX3:Cmp('F0H','F0H_CUSTO','14')
   ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
   oX3:Tit('Vl. CUSTO','Valor do CUSTO')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Hlp({'Valor do CUSTO encontrado'})
   oX3:Add()
    
   oX3:Cmp('F0H','F0H_CUSOLD','15')
   ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
   oX3:Tit('Custo Ant','Valor do CUSTO Ant.')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Hlp({'Valor do CUSTO Antes da alteração'})
   oX3:Add()
    
   oX3:Cmp('F0H','F0H_CUSNEW','16')
   ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
   oX3:Tit('Custo','Novo Vl. Custo')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Hlp({'Valor do CUSTO'})
   oX3:Add()
    
   oX3:Cmp('F0H','F0H_ICMOLD','17')
   ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
   oX3:Tit('ICMS Ant','Valor do ICMS Ant.')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Hlp({'Valor do ICMS Antes da alteração'})
   oX3:Add()    
    
   oX3:Cmp('F0H','F0H_ICMNEW','18')
   ox3:Tipo('N',18,6,'@E 99,999,999,999.999999')
   oX3:Tit('Vl. ICMS','Novo Vl. ICMS')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Hlp({'Valor do ICMS'})
   oX3:Add()
    
   oX3:Cmp('F0H','F0H_LGNOME','19')
   ox3:Tipo('C',20,0,'@!')
   oX3:Tit('Log Nome','Log Nome')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Hlp({'Log de Alteração - Nome'})
   oX3:Add()
    
   oX3:Cmp('F0H','F0H_LGDATA','20')
   ox3:Tipo('C',20,0,'@!')
   oX3:Tit('Log Data','Log Data')
   oX3:Usa(USD_USO)
   //oX3:Rsv(X3_RESER)
   oX3:Hlp({'Log de Alteração - Data'})
   oX3:Add()
    
    FreeObj(oX3)
    oX3 := Nil
    
    ProcRegua(Len(aSX3))
    
    dbSelectArea("SX3")
    dbSetOrder(2)
    
    
    For i:= 1 To Len(aSX3)
        If !Empty(aSX3[i][1])
            
            If !SX3->(dbSeek(PadR(aSX3[i,3],Len(SX3->X3_CAMPO))))
                RecLock("SX3",.T.)
                For j:=1 To Len(aSX3[i])
                    If FieldPos(aEstrut[j])>0
                        If aEstrut[j] $ "X3_NIVEL/X3_TAMANHO/X3_DECIMAL" .And. Valtype(aSX3[i,j]) == "C"
                            FieldPut(FieldPos(aEstrut[j]),Val(aSX3[i,j]))
                        ElseIf aEstrut[j] $ "X3_OBRIGAT" .And. Valtype(aSX3[i,j]) <> "C"
                            FieldPut(FieldPos(aEstrut[j]),"")
                        Else
                            FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
                        EndIf
                    EndIf
                Next j
                SX3->X3_PROPRI := "S"
                SX3->X3_PYME   := "S"
                dbCommit()
                SX3->(MsUnLock())
                AAdd( aResumo[Len(aResumo)][4], aSX3[i,1] + ' - ' + aSX3[i,3] )
                aAdd(aArqUpd,aSX3[i,1])
            Endif
        EndIf
    Next i
    
return

CLASS SX1CAT83
    
    Data aSX1       As Array HIDDEN
    Data cGrup      As String HIDDEN
    Data cOrdem     As String HIDDEN
    Data cPergunt   As String HIDDEN
    Data cPERSPA    As String HIDDEN
    Data cPERENG    As String HIDDEN
    Data cVARIAVL   As String HIDDEN
    Data cTIPO      As String HIDDEN
    Data nTAMANHO   As Integer HIDDEN
    Data nDECIMAL   As Integer HIDDEN
    Data nPRESEL    As Integer HIDDEN
    Data cGSC       As String HIDDEN
    Data cVALID     As String HIDDEN
    Data cVAR01     As String HIDDEN
    Data cDEF01     As String HIDDEN
    Data cDEFSPA1   As String HIDDEN
    Data cDEFENG1   As String HIDDEN
    Data cCNT01     As String HIDDEN
    Data cVAR02     As String HIDDEN
    Data cDEF02     As String HIDDEN
    Data cDEFSPA2   As String HIDDEN
    Data cDEFENG2   As String HIDDEN
    Data cCNT02     As String HIDDEN
    Data cVAR03     As String HIDDEN
    Data cDEF03     As String HIDDEN
    Data cDEFSPA3   As String HIDDEN
    Data cDEFENG3   As String HIDDEN
    Data cCNT03     As String HIDDEN
    Data cVAR04     As String HIDDEN
    Data cDEF04     As String HIDDEN
    Data cDEFSPA4   As String HIDDEN
    Data cDEFENG4   As String HIDDEN
    Data cCNT04     As String HIDDEN
    Data cVAR05     As String HIDDEN
    Data cDEF05     As String HIDDEN
    Data cDEFSPA5   As String HIDDEN
    Data cDEFENG5   As String HIDDEN
    Data cCNT05     As String HIDDEN
    Data cF3        As String HIDDEN
    Data cGRPSXG    As String HIDDEN
    Data cPYME      As String HIDDEN
    Data cPICTURE As String HIDDEN
    Data aHlpSX1  As Array HIDDEN
    
    
    Method  New()
    Method Ini()
    Method Add()
    Method SX1(Value)
    Method Descricao(Value)
    Method Combo(Value)
    Method Grup(Value)
    Method Ordem(Value)
    Method Pergunt(Value)
    Method PERSPA(Value)
    Method PERENG(Value)
    Method VARIAVL(Value)
    Method TIPO(Value)
    Method TAMANHO(Value)
    Method DECIMAL(Value)
    Method PRESEL(Value)
    Method GSC(Value)
    Method VALID(Value)
    Method VAR01(Value)
    Method DEF01(Value)
    Method DEFSPA1(Value)
    Method DEFENG1(Value)
    Method CNT01(Value)
    Method VAR02(Value)
    Method DEF02(Value)
    Method DEFSPA2(Value)
    Method DEFENG2(Value)
    Method CNT02(Value)
    Method VAR03(Value)
    Method DEF03(Value)
    Method DEFSPA3(Value)
    Method DEFENG3(Value)
    Method CNT03(Value)
    Method VAR04(Value)
    Method DEF04(Value)
    Method DEFSPA4(Value)
    Method DEFENG4(Value)
    Method CNT04(Value)
    Method VAR05(Value)
    Method DEF05(Value)
    Method DEFSPA5(Value)
    Method DEFENG5(Value)
    Method CNT05 (Value)
    Method F3(Value)
    Method GRPSXG(Value)
    Method PYME(Value)
    Method PICTURE(Value)
    Method HlpSX1(Value)
    
    
ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc}Método New da Classe


@author
@since
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD New() Class SX1CAT83
    
    Self:Ini()
    
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} Ini()

Método que irá iniciar todas as propriedades da classe para uma nova inclusão.

@author
@since
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD Ini() Class SX1CAT83
    
    
    Self:cGrup  := ''
    Self:cOrdem := ''
    Self:cPergunt   := ''
    Self:cPERSPA    := ''
    Self:cPERENG    := ''
    Self:cVARIAVL   := ''
    Self:cTIPO  := ''
    Self:nTAMANHO   := 0
    Self:nDECIMAL   := 0
    Self:nPRESEL    := 0
    Self:cGSC   := ''
    Self:cVALID := ''
    Self:cVAR01 := ''
    Self:cDEF01 := ''
    Self:cDEFSPA1   := ''
    Self:cDEFENG1   := ''
    Self:cCNT01 := ''
    Self:cVAR02 := ''
    Self:cDEF02 := ''
    Self:cDEFSPA2   := ''
    Self:cDEFENG2   := ''
    Self:cCNT02 := ''
    Self:cVAR03 := ''
    Self:cDEF03 := ''
    Self:cDEFSPA3  := ''
    Self:cDEFENG3   := ''
    Self:cCNT03 := ''
    Self:cVAR04 := ''
    Self:cDEF04 := ''
    Self:cDEFSPA4   := ''
    Self:cDEFENG4   := ''
    Self:cCNT04 := ''
    Self:cVAR05 := ''
    Self:cDEF05 := ''
    Self:cDEFSPA5   := ''
    Self:cDEFENG5   := ''
    Self:cCNT05     := ''
    Self:cF3    := ''
    Self:cGRPSXG    := ''
    Self:cPYME  := 'S'
    Self:cPICTURE   := ''
Return

Method SX1(Value) Class SX1CAT83
    Self:aSX1   := Value
Return
Method Grup(Value)   Class SX1CAT83
    Self:cGrup    := Value
Return

Method Ordem(Value)   Class SX1CAT83
    Self:cOrdem    := Value
Return
Method Descricao(cPergunt, cPERSPA, cPERENG) Class SX1CAT83
    Self:cPergunt    := cPergunt
    Self:cPERSPA    :=  cPERSPA
    Self:cPERENG    := cPERENG
Return

Method Pergunt(Value) Class SX1CAT83
    Self:cPergunt    := Value
Return

Method PERSPA(Value) Class SX1CAT83
    Self:cPERSPA    := Value
Return
Method PERENG(Value) Class SX1CAT83
    Self:cPERENG    := Value
Return
Method VARIAVL(Value)    Class SX1CAT83
    Self:cVARIAVL    := Value
Return
Method TIPO(Value)   Class SX1CAT83
    Self:cTIPO    := Value
Return
Method TAMANHO(Value)    Class SX1CAT83
    Self:nTAMANHO    := Value
Return
Method DECIMAL(Value)    Class SX1CAT83
    Self:nDECIMAL    := Value
Return
Method PRESEL(Value)Class SX1CAT83
    Self:nPRESEL    := Value
Return
Method GSC(Value)Class SX1CAT83
    Self:cGSC    := Value
Return
Method VALID(Value)Class SX1CAT83
    Self:cVALID    := Value
Return
Method VAR01(Value)Class SX1CAT83
    Self:cVAR01    := Value
Return

Method Combo(cDEF01, cDEFSPA1, cDEFENG1, cDEF02, cDEFSPA2, cDEFENG2, cDEF03, cDEFSPA3, cDEFENG3, cDEF04, cDEFSPA4, cDEFENG4, cDEF05, cDEFSPA5, cDEFENG5) Class SX1CAT83
    
    
    Default cDEF01 := ""
    Default cDEFSPA1 := ""
    Default cDEFENG1 := ""
    Default cDEF02 := ""
    Default cDEFSPA2 := ""
    Default cDEFENG2 := ""
    Default cDEF03 := ""
    Default cDEFSPA3 := ""
    Default cDEFENG3 := ""
    Default cDEF04 := ""
    Default cDEFSPA4 := ""
    Default cDEFENG4 := ""
    Default cDEF05 := ""
    Default cDEFSPA5 := ""
    Default cDEFENG5 := ""
    
    Self:cDEF01     := cDEF01
    Self:cDEFSPA1   := cDEFSPA1
    Self:cDEFENG1   := cDEFENG1
    Self:cDEF02     := cDEF02
    Self:cDEFSPA2   := cDEFSPA2
    Self:cDEFENG2   := cDEFENG2
    Self:cDEF03     := cDEF03
    Self:cDEFSPA3   := cDEFSPA3
    Self:cDEFENG3   := cDEFENG3
    Self:cDEF04     := cDEF04
    Self:cDEFSPA4   := cDEFSPA4
    Self:cDEFENG4   := cDEFENG4
    Self:cDEF05     := cDEF05
    Self:cDEFSPA5   := cDEFSPA5
    Self:cDEFENG5   := cDEFENG5
Return

Method DEF01(Value)Class SX1CAT83
    Self:cDEF01    := Value
Return
Method DEFSPA1(Value)    Class SX1CAT83
    Self:cDEFSPA1    := Value
Return
Method DEFENG1(Value)    Class SX1CAT83
    Self:cDEFENG1    := Value
Return
Method CNT01(Value)Class SX1CAT83
    Self:cCNT01    := Value
Return
Method VAR02(Value)  Class SX1CAT83
    Self:cVAR02    := Value
Return
Method DEF02(Value)  Class SX1CAT83
    Self:cDEF02    := Value
Return
Method DEFSPA2(Value)    Class SX1CAT83
    Self:cDEFSPA2    := Value
Return
Method DEFENG2(Value)Class SX1CAT83
    Self:cDEFENG2   := Value
Return
Method CNT02(Value)Class SX1CAT83
    Self:cCNT02    := Value
Return
Method VAR03(Value)Class SX1CAT83
    Self:cVAR03    := Value
Return
Method DEF03(Value)Class SX1CAT83
    Self:cDEF03    := Value
Return
Method DEFSPA3(Value)    Class SX1CAT83
    Self:cDEFSPA3    := Value
Return
Method DEFENG3(Value)Class SX1CAT83
    Self:cDEFENG3    := Value
Return
Method CNT03(Value)Class SX1CAT83
    Self:cCNT03    := Value
Return
Method VAR04(Value)Class SX1CAT83
    Self:cVAR04    := Value
Return
Method DEF04(Value)Class SX1CAT83
    Self:cDEF04    := Value
Return
Method DEFSPA4(Value)   Class SX1CAT83
    Self:cDEFSPA4    := Value
Return
Method DEFENG4(Value)Class SX1CAT83
    Self:cDEFENG4    := Value
Return
Method CNT04(Value)Class SX1CAT83
    Self:cCNT04    := Value
Return
Method VAR05(Value)Class SX1CAT83
    Self:cVAR05    := Value
Return
Method DEF05(Value)Class SX1CAT83
    Self:cDEF05    := Value
Return
Method DEFSPA5(Value)    Class SX1CAT83
    Self:cDEFSPA5    := Value
Return
Method DEFENG5(Value)    Class SX1CAT83
    Self:cDEFENG5    := Value
Return
Method CNT05(Value)  Class SX1CAT83
    Self:cCNT05    := Value
Return
Method F3(Value)     Class SX1CAT83
    Self:cF3    := Value
Return
Method GRPSXG(Value) Class SX1CAT83
    Self:cGRPSXG    := Value
Return
Method PYME(Value)Class SX1CAT83
    Self:cPYME    := Value
Return
Method PICTURE(Value)Class SX1CAT83
    Self:cPICTURE    := Value
Return
Method HlpSX1(Value) Class SX1CAT83
    PutSX1Help('P'+Self:cGrup+Self:cOrdem,Value,Value,Value,.T.)
Return



//-------------------------------------------------------------------
/*/{Protheus.doc} Add()

Método que adiciona novo item no array da SX1.

@author
@since
@version
/*/
//-------------------------------------------------------------------
METHOD Add() Class SX1CAT83
    
    AADD(Self:aSX1,{Self:cGrup  ,;		//X1_GRUPO
    Self:cOrdem ,;		//X1_ORDEM
    Self:cPergunt,;	//X1_PERGUNT
    Self:cPERSPA ,;	//X1_PERSPA
    Self:cPERENG ,; 	//X1_PERENG
    Self:cVARIAVL ,;	//X1_VARIAVL
    Self:cTIPO  ,;   	//X1_TIPO
    Self:nTAMANHO ,; 	//X1_TAMANHO
    Self:nDECIMAL ,; 	//X1_DECIMAL
    Self:nPRESEL  ,; 	//X1_PRESEL
    Self:cGSC ,;     	//X1_GSC
    Self:cVALID ,;   	//X1_VALID
    Self:cVAR01 ,;   	//X1_VAR01
    Self:cDEF01 ,;   	//X1_DEF01
    Self:cDEFSPA1,;  	//X1_DEFSPA1
    Self:cDEFENG1 ,; 	//X1_DEFENG1
    Self:cCNT01 ,;   	//X1_CNT01
    Self:cVAR02 ,;   	//X1_VAR02
    Self:cDEF02 ,;   	//X1_DEF02
    Self:cDEFSPA2 ,; 	//X1_DEFSPA2
    Self:cDEFENG2 ,; 	//X1_DEFENG2
    Self:cCNT02 ,;   	//X1_CNT02
    Self:cVAR03 ,;   	//X1_VAR03
    Self:cDEF03 ,;   	//X1_DEF03
    Self:cDEFSPA3 ,; 	//X1_DEFSPA3
    Self:cDEFENG3 ,; 	//X1_DEFENG3
    Self:cCNT03 ,;   	//X1_CNT03
    Self:cVAR04 ,;   	//X1_VAR04
    Self:cDEF04 ,;   	//X1_DEF04
    Self:cDEFSPA4,;	//X1_DEFSPA4
    Self:cDEFENG4,;	//X1_DEFENG4
    Self:cCNT04 ,;		//X1_CNT04
    Self:cVAR05 ,;		//X1_VAR05
    Self:cDEF05 ,;		//X1_DEF05
    Self:cDEFSPA5 ,;	//X1_DEFSPA5
    Self:cDEFENG5,; 	//X1_DEFENG5
    Self:cCNT05 ,;		//X1_CNT05
    Self:cF3    ,;		//X1_F3
    Self:cGRPSXG  ,;	//X1_GRPSXG
    Self:cPYME  ,; 	//X1_PYME
    Self:cPICTURE})  	//X1_PICTURE
    
    Self:Ini()
    
Return



Function Cat83Sx1(oProcess, lWizard, aArqUpd, aResumo)
    Local aSX1      := {}
    Local aEstrut   := {}
    Local nI        := 0
    Local nJ        := 0
    Local nTamSx1Grp:= Len(SX1->X1_GRUPO)
    Local oX1
    
    DEFAULT lWizard := .F.
    IF !lWizard
        oProcess:IncRegua2( 'Atualizando Grupo de Perguntas (SX1)' )
    EndIF
    
    aEstrut:= { "X1_GRUPO",     "X1_ORDEM",     "X1_PERGUNT",   "X1_PERSPA",    "X1_PERENG",    "X1_VARIAVL",   "X1_TIPO",      "X1_TAMANHO",;
        "X1_DECIMAL",   "X1_PRESEL",    "X1_GSC",       "X1_VALID",     "X1_VAR01",     "X1_DEF01",     "X1_DEFSPA1",   "X1_DEFENG1",;
        "X1_CNT01",     "X1_VAR02"  ,   "X1_DEF02",     "X1_DEFSPA2",   "X1_DEFENG2",   "X1_CNT02",     "X1_VAR03",     "X1_DEF03",;
        "X1_DEFSPA3",   "X1_DEFENG3",   "X1_CNT03",     "X1_VAR04",     "X1_DEF04",     "X1_DEFSPA4",   "X1_DEFENG4",   "X1_CNT04",;
        "X1_VAR05" ,    "X1_DEF05"  ,   "X1_DEFSPA5",   "X1_DEFENG5",   "X1_CNT05",     "X1_F3",        "X1_GRPSXG",    "X1_PYME",;
        "X1_PICTURE"}
    
    dbSelectArea("SX1")
    dbSetOrder(1)
    
    oX1 := SX1CAT83():New()
    oX1:SX1(@aSX1)
    
    
    //Perguntas da rotina de geração do arquivo
    
    oX1:Grup('FSA103')
    oX1:Ordem('01')
    oX1:Descricao('Data Inicial:','Data Inicial:','Data Inicial:')
    oX1:VARIAVL('mv_ch1')
    oX1:TIPO('D')
    oX1:TAMANHO(8)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par01')
    oX1:HlpSX1({'Informe a data Inicial para', 'Processamento da CAT83'} )
    oX1:Add()
    
    oX1:Grup('FSA103')
    oX1:Ordem('02')
    oX1:Descricao('Data Final:','Data Final:','Data Final:')
    oX1:VARIAVL('mv_ch2')
    oX1:TIPO('D')
    oX1:TAMANHO(8)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par02')
    oX1:HlpSX1({'Informe a data Final para', 'Processamento da CAT83'} )
    oX1:Add()
    
    oX1:Grup('FSA103')
    oX1:Ordem('03')
    oX1:Descricao('Versão:','Versão:','Versão:')
    oX1:VARIAVL('mv_ch3')
    oX1:TIPO('C')
    oX1:TAMANHO(2)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par03')
    oX1:HlpSX1({'Informe a Versão para', 'Processamento da CAT83'} )
    oX1:Add()
    
    oX1:Grup('FSA103')
    oX1:Ordem('04')
    oX1:Descricao('Finalidade:','Finalidade:','Finalidade:')
    oX1:VARIAVL('mv_ch4')
    oX1:TIPO('C')
    oX1:TAMANHO(1)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par04')
    oX1:Combo('00-Rem regular','00-Rem regular','00-Rem regular','01-Rem atend','01-Rem atend','01-Rem atend', '02-Rem intimaca', '02-Rem intimaca', '02-Rem intimaca', '03-Substituição','03-Substituição', '03-Substituição', '04-Complementares','04-Complementares', '04-Complementares')
    oX1:HlpSX1({'Informe a Finalidade conforme', 'tabela 3.2 da Cat83.'} )
    oX1:Add()
    
    oX1:Grup('FSA103')
    oX1:Ordem('05')
    oX1:Descricao('Diretório:','Diretório:','Diretório:')
    oX1:VARIAVL('mv_ch5')
    oX1:TIPO('C')
    oX1:TAMANHO(50)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par05')
    oX1:HlpSX1({'Informe aqui o caminho do diretótio', 'onde o arquivo será gerado.'} )
    oX1:Add()
    
    oX1:Grup('FSA103')
    oX1:Ordem('06')
    oX1:Descricao('Arquivo:','Arquivo:','Arquivo:')
    oX1:VARIAVL('mv_ch6')
    oX1:TIPO('C')
    oX1:TAMANHO(50)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par06')
    oX1:HlpSX1({'Informe aqui o nome do arquivo', 'texto a ser gerado.'} )
    oX1:Add()
    
    oX1:Grup('FSA103')
    oX1:Ordem('07')
    oX1:Descricao('Opcao Crd. Outorgado:','Opcao Crd. Outorgado:','Opcao Crd. Outorgado:')
    oX1:VARIAVL('mv_ch7')
    oX1:TIPO('C')
    oX1:TAMANHO(1)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par07')
    oX1:Combo('0-Nao optante','0-Nao optante','0-Nao optante','2-Optante','2-Optante','2-Optante')
    oX1:HlpSX1({'Informe se é Optante', 'do credito outorgado.'} )
    oX1:Add()
    
    oX1:Grup('FSA103')
    oX1:Ordem('08')
    oX1:Descricao('IE Gerador Crd.:','IE Gerador Crd.:','IE Gerador Crd.:')
    oX1:VARIAVL('mv_ch8')
    oX1:TIPO('C')
    oX1:TAMANHO(12)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par08')
    oX1:HlpSX1({'Inscrição Estadual Est.', 'Paulista Ger. Crédito'} )
    oX1:Add()
    
    oX1:Grup('FSA103')
    oX1:Ordem('09')
    oX1:Descricao('Seleciona Filial?','Seleciona Filial?','Seleciona Filial?')
    oX1:VARIAVL('mv_ch9')
    oX1:TIPO('C')
    oX1:TAMANHO(1)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par09')
    oX1:Combo('1-Sim','1-Sim','1-Sim','2-Não','2-Não','2-Não')
    oX1:HlpSX1({'Seleciona Filial?', 'Seleciona Filial?'} )
    oX1:Add()
    
    oX1:Grup('FSA103')
    oX1:Ordem('10')
    oX1:Descricao('Gera Inventário?','Gera Inventário?','Gera Inventário?')
    oX1:VARIAVL('mv_ch10')
    oX1:TIPO('C')
    oX1:TAMANHO(1)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par10')
    oX1:Combo('1-Sim','1-Sim','1-Sim','2-Não','2-Não','2-Não')
    oX1:HlpSX1({'Gera Inventário?', 'Gera Inventário?'} )
    oX1:Add()
    
    oX1:Grup('FSA103')
    oX1:Ordem('11')
    oX1:Descricao('Gera todos Produtos?','Gera todos Produtos?','Gera todos Produtos?')
    oX1:VARIAVL('mv_ch11')
    oX1:TIPO('C')
    oX1:TAMANHO(1)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par11')
    oX1:Combo('1-Sim','1-Sim','1-Sim','2-Não','2-Não','2-Não')
    oX1:HlpSX1({'Gera todos Produtos', 'ou Somente com ', 'movimentos no período?'} )
    oX1:Add()
    
    
    //Perguntas da Rotina de apuração
    oX1:Grup('FSA108')
    oX1:Ordem('01')
    oX1:Descricao('Data Inicial:','Data Inicial:','Data Inicial:')
    oX1:VARIAVL('mv_ch1')
    oX1:TIPO('D')
    oX1:TAMANHO(8)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par01')
    oX1:HlpSX1({'Informe a data Inicial para', 'Processamento da CAT83'} )
    oX1:Add()
    
    oX1:Grup('FSA108')
    oX1:Ordem('02')
    oX1:Descricao('Data Final:','Data Final:','Data Final:')
    oX1:VARIAVL('mv_ch2')
    oX1:TIPO('D')
    oX1:TAMANHO(8)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par02')
    oX1:HlpSX1({'Informe a data Final para', 'Processamento da CAT83.'} )
    oX1:Add()
    
    oX1:Grup('FSA108')
    oX1:Ordem('03')
    oX1:Descricao('Seleciona Filial?','Seleciona Filial?','Seleciona Filial?')
    oX1:VARIAVL('mv_ch3')
    oX1:TIPO('C')
    oX1:TAMANHO(1)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par03')
    oX1:Combo('1-Sim','1-Sim','1-Sim','2-Não','2-Não','2-Não')
    oX1:HlpSX1({'Seleciona Filial?', 'Seleciona Filial?'} )
    oX1:Add()
    
    
    oX1:Grup('FSA108')
    oX1:Ordem('04')
    oX1:Descricao('Gera Inventario?','Gera Inventario?','Gera Inventario?')
    oX1:VARIAVL('mv_ch4')
    oX1:TIPO('C')
    oX1:TAMANHO(1)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par04')
    oX1:Combo('1-Sim','1-Sim','1-Sim','2-Não','2-Não','2-Não')
    oX1:HlpSX1({'Informe se gera registros de', 'Inventario de produtos em' , 'elaboração por material componente.'} )
    oX1:Add()
    
    oX1:Grup('FSA108')
    oX1:Ordem('05')
    oX1:Descricao('Fichas 6G/6H','Fichas 6G/6H','Fichas 6G/6H')
    oX1:VARIAVL('mv_ch5')
    oX1:TIPO('C')
    oX1:TAMANHO(1)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par05')
    oX1:Combo('1-Não Gera 6G/6H','1-Não Gera 6G/6H','1-Não Gera 6G/6H','2-Processa 6G','2-Processa 6G','2-Processa 6G', '3-6H', '3-6H', '3-6H')
    oX1:HlpSX1({'Informe se gera registros de', 'Inventario de produtos em' , 'elaboração por material componente.'} )
    oX1:Add()
    
    
    //Perguntas do relatório
    
    oX1:Grup('FISR100')
    oX1:Ordem('01')
    oX1:Descricao('Data Inicial:','Data Inicial:','Data Inicial::')
    oX1:VARIAVL('mv_ch1')
    oX1:TIPO('D')
    oX1:TAMANHO(8)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par01')
    oX1:HlpSX1({'Informe a data Inicial para', 'Processamento do relatório.'} )
    oX1:Add()
    
    oX1:Grup('FISR100')
    oX1:Ordem('02')
    oX1:Descricao('Data Final:','Data Final:','Data Final::')
    oX1:VARIAVL('mv_ch2')
    oX1:TIPO('D')
    oX1:TAMANHO(8)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par02')
    oX1:HlpSX1({'Informe a data Final para', 'Processamento do relatório.'} )
    oX1:Add()
    
    oX1:Grup('FISR100')
    oX1:Ordem('03')
    oX1:Descricao('Tipo de Relatório:','Tipo de Relatório:','Tipo de Relatório:')
    oX1:VARIAVL('mv_ch3')
    oX1:TIPO('C')
    oX1:TAMANHO(1)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par03')
    oX1:Combo('Sintético','Sintético','Sintético','Analítico','Analítico','Analítico','Resumo','Resumo','Resumo','Fichas Compl.','Fichas Compl.','Fichas Compl.')
    oX1:HlpSX1({'Selecione o tipo de relatório:', 'Se deverá ser sintético, analítico,' , 'resumo do processamento ou fichas', 'complementares.'} )
    oX1:Add()
    
    //Facilitador - Tela de saldos - MATA016
    oX1:Grup('MTA016')
    oX1:Ordem('01')
    oX1:Descricao('Data Inicial:','Data Inicial:','Data Inicial:')
    oX1:VARIAVL('mv_ch1')
    oX1:TIPO('D')
    oX1:TAMANHO(8)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par01')
    oX1:HlpSX1({'Informe a data Inicial para', 'busca das Notas'} )
    oX1:Add()
    
    oX1:Grup('MTA016')
    oX1:Ordem('02')
    oX1:Descricao('Data Final:','Data Final:','Data Final:')
    oX1:VARIAVL('mv_ch2')
    oX1:TIPO('D')
    oX1:TAMANHO(8)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par02')
    oX1:HlpSX1({'Informe a data Final para', 'busca das Notas'} )
    oX1:Add()
    
    //Facilitador - Tela de Regas - FISA112
    oX1:Grup('FSA112')
    oX1:Ordem('01')
    oX1:Descricao('Tipo de Importação:','Tipo de Importação:','Tipo de Importação:')
    oX1:VARIAVL('mv_ch1')
    oX1:TIPO('C')
    oX1:TAMANHO(1)
    oX1:DECIMAL(0)
    oX1:PRESEL(0)
    oX1:GSC('C')
    oX1:VAR01('mv_par01')
    oX1:Combo('1-Estrutura','1-Estrutura','1-Estrutura','2-Transferência','2-Transferência','2-Transferência','3-Inventário','Inventário','Inventário')
    oX1:HlpSX1({'Selecione o tipo de importação:', 'Se deverá ser Estrutura de Produto,' , 'Transferência entre produtos', 'Inventário'} )
    oX1:Add()
    
    FreeObj(oX1)
    oX1 := Nil
    
    dbSelectArea("SX1")
    For nI:= 1 To Len(aSX1)
        If !Empty(aSX1[nI][1])
            If !dbSeek(PadR(aSX1[nI,1],nTamSx1Grp)+aSX1[nI,2])
                RecLock("SX1",.T.)
                For nJ:=1 To Len(aSX1[nI])
                    If !Empty(FieldName(FieldPos(aEstrut[nJ])))
                        FieldPut(FieldPos(aEstrut[nJ]),aSX1[nI,nJ])
                    EndIf
                Next nJ
                dbCommit()
                SX3->(MsUnLock())
                AAdd( aResumo[Len(aResumo)][2], aSX1[nI,1] + '/' + aSX1[nI,2] + ' - ' + aSX1[nI,3] )
            EndIf
        EndIf
    Next nI
    
Return

CLASS SX2CAT83

    Data aSX2       As Array HIDDEN
    Data cChave      As String HIDDEN
    Data cNome     As String HIDDEN
    Data cNomeSpa   As String HIDDEN
    Data cNomeEng    As String HIDDEN
    Data cModo    As String HIDDEN
    Data cRotina   As String HIDDEN
    Data cUnico      As String HIDDEN
    Data cModoUn   As String HIDDEN
    Data cModoEmp   As String HIDDEN
    Data cDisplay   As String HIDDEN
    
    Method New()
    Method Ini()
    Method Add()
    Method SX2(Value)
    Method Chave(Value)
    Method Descricao(Value)
    Method Nome(Value)
    Method NomeSpa(Value)
    Method NomeEng(Value)
    Method Modo(Value)
    Method Rotina(Value)
    Method Unico(Value)
    Method ModoUn(Value)
    Method ModoEmp(Value)
    Method Display(Value)
    
    
    
ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc}Método New da Classe


@author
@since
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD New() Class SX2CAT83
    
    Self:Ini()
    
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} Ini()

Método que irá iniciar todas as propriedades da classe para uma nova inclusão.

@author
@since
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD Ini() Class SX2CAT83
    
    
    Self:cChave     := ''
    Self:cNome      := ''
    Self:cNomeSpa    := ''
    Self:cNomeEng    := ''
    Self:cModo       := ''
    Self:cRotina     := ''
    Self:cUnico      := ''
    Self:cModoUn   := ''
    Self:cModoEmp    := ''
    Self:cDisplay := ''
    
Return


Method SX2(Value) Class SX2CAT83
    Self:aSX2   := Value
Return

Method Chave(Value) Class SX2CAT83
    Self:cChave   := Value
Return

Method Descricao(cNome, cNomeSpa, cNomeEng) Class SX2CAT83
    Self:cNome       := cNome
    Self:cNomeSpa    :=  cNomeSpa
    Self:cNomeEng    := cNomeEng
Return

Method Nome(Value) Class SX2CAT83
    Self:cNome   := Value
Return
Method NomeSpa(Value)   Class SX2CAT83
    Self:cNomeSpa   := Value
Return
Method NomeEng(Value)   Class SX2CAT83
    Self:cNomeEng   := Value
Return
Method Modo(Value)    Class SX2CAT83
    Self:cModo   := Value
Return
Method Rotina(Value)   Class SX2CAT83
    Self:cRotina   := Value
Return
Method Unico(Value)  Class SX2CAT83
    Self:cUnico   := Value
Return
Method ModoUn(Value) Class SX2CAT83
    Self:cModoUn   := Value
Return
Method ModoEmp(Value)   Class SX2CAT83
    Self:cModoEmp   := Value
Return
Method Display(Value)    Class SX2CAT83
    Self:cDisplay   := Value
Return


Return



//-------------------------------------------------------------------
/*/{Protheus.doc} Add()

Método que adiciona novo item no array da SX2.

@author
@since
@version
/*/
//-------------------------------------------------------------------
METHOD Add() Class SX2CAT83
    
    AADD(Self:aSX2,{Self:cChave,;
        Self:cNome,;
        Self:cNomeSpa,;
        Self:cNomeEng,;
        Self:cModo,;
        Self:cRotina,;
        Self:cUnico,;
        Self:cModoUn,;
        Self:cModoEmp,;
        Self:cDisplay})
    
    Self:Ini()
    
Return

Function Cat83Sx2(oProcess, lWizard, aArqUpd, aResumo)
    Local aSX2      :=  {}
    Local aEstrut   :=  {}
    Local cPath     :=  ""
    Local cNome     :=  ""
    Local nI        :=  0
    Local nJ        :=  0
    Local oX2
    DEFAULT lWizard := .F.
    
    aEstrut:={"X2_CHAVE" , "X2_NOME" , "X2_NOMESPA" , "X2_NOMEENG" , "X2_MODO" , "X2_ROTINA" , "X2_UNICO" , "X2_MODOUN" , "X2_MODOEMP","X2_DISPLAY"}
    
    dbSelectArea("SX2")
    dbSetOrder(1)
    
    oX2 := SX2CAT83():New()
    oX2:SX2(@aSX2)
    
    
    oX2:Chave('CDU')
    oX2:Descricao('Saldo Cat83','Saldo Cat83','Saldo Cat83')
    oX2:Modo('E')
    oX2:Unico('CDU_FILIAL+CDU_PERIOD+CDU_FICHA+CDU_PRODUT')
    oX2:ModoUn('E')
    oX2:ModoEmp('E')
    oX2:Add()
    
    oX2:Chave('CDZ')
    oX2:Descricao('Codigo de Lancamento CAT83','Codigo de Lancamento CAT83','Codigo de Lancamento CAT83')
    oX2:Modo('E')
    oX2:Unico('CDZ_FILIAL+CDZ_CODLAN')
    oX2:ModoUn('E')
    oX2:ModoEmp('E')
    oX2:Add()
    
    oX2:Chave('CLP')
    oX2:Descricao('Identificação do Participante CAT83','Identificação do Participante CAT83','Identificação do Participante CAT83')
    oX2:Modo('E')
    oX2:Unico('CLP_FILIAL+DTOS(CLP_PERIOD)+CLP_IDPART')
    oX2:ModoUn('E')
    oX2:ModoEmp('E')
    oX2:Add()
    
    oX2:Chave('CLQ')
    oX2:Descricao('Identificação da Nota CAT83','Identificação da Nota CAT83','Identificação da Nota CAT83')
    oX2:Modo('E')
    oX2:Unico('CLQ_FILIAL+DTOS(CLQ_DATA)+CLQ_IDNF+CLQ_TPMOV+CLQ_NRDOC+CLQ_SERIE+CLQ_ITEM')
    oX2:ModoUn('E')
    oX2:ModoEmp('E')
    oX2:Add()
    
    oX2:Chave('CLR')
    oX2:Descricao('Tabela de Movimentação da CAT83','Tabela de Movimentação da CAT83','Tabela de Movimentação da CAT83')
    oX2:Modo('E')
    oX2:Unico('CLR_FILIAL+CLR_FILMOV+DTOS(CLR_PERIOD)+CLR_FICHA+CLR_PROD+STR(CLR_NRLAN)+STR(CLR_NRORD)')
    oX2:ModoUn('E')
    oX2:ModoEmp('E')
    oX2:Add()
    
    If SX2->(dbSeek("CLR"))
        If Alltrim(X2_UNICO) <> "CLR_FILIAL+CLR_FILMOV+DTOS(CLR_PERIOD)+CLR_FICHA+CLR_PROD+STR(CLR_NRLAN)+STR(CLR_NRORD)"
            RecLock("SX2",.F.)
            X2_UNICO := "CLR_FILIAL+CLR_FILMOV+DTOS(CLR_PERIOD)+CLR_FICHA+CLR_PROD+STR(CLR_NRLAN)+STR(CLR_NRORD)"
            SX2->(MsUnLock())
            aAdd(aArqUpd,"CLR")
        EndIf
    Endif
    
    
    oX2:Chave('CLT')
    oX2:Descricao('Rateios CAT83','Rateios CAT83','Rateios CAT83')
    oX2:Modo('E')
    oX2:Unico('CLT_FILIAL+DTOS(CLT_PERIOD)+CLT_FICHA+CLT_PRDDST+CLT_INSUMO')
    oX2:ModoUn('E')
    oX2:ModoEmp('E')
    oX2:Add()
    
    oX2:Chave('CLU')
    oX2:Descricao('CAT83 Ficha 5A','CAT83 Ficha 5A','CAT83 Ficha 5A')
    oX2:Modo('E')
    oX2:Unico('CLU_FILIAL+DTOS(CLU_PERIOD)+CLU_PROD+CLU_PRDINS')
    oX2:ModoUn('E')
    oX2:ModoEmp('E')
    oX2:Add()
    
    /*If SX2->(dbSeek("CLU"))
        RecLock("SX2",.F.)
        //SX2->X2_UNICO := 'CLU_FILIAL+DTOS(CLU_PERIOD)+CLU_PROD+CLU_PRDINS+CLU_OP'
        //SX2->X2_DISPLAY := 'CLU_FILIAL+DTOS(CLU_PERIOD)+CLU_PROD+CLU_PRDINS+CLU_OP'
        SX2->X2_UNICO := 'CLU_FILIAL+DTOS(CLU_PERIOD)+CLU_PROD+CLU_PRDINS'
        SX2->X2_DISPLAY := 'CLU_FILIAL+DTOS(CLU_PERIOD)+CLU_PROD+CLU_PRDINS'
        MsUnLock()
        aAdd(aArqUpd,"CLU")
    EndIf*/
    
    oX2:Chave('CLV')
    oX2:Descricao('CAT83 Ficha 5G','CAT83 Ficha 5G','CAT83 Ficha 5G')
    oX2:Modo('E')
    oX2:Unico('CLV_FILIAL+DTOS(CLV_PERIOD)+CLV_PROD+CLV_PRDINS')
    oX2:ModoUn('E')
    oX2:ModoEmp('E')
    oX2:Add()
    
    oX2:Chave('CLW')
    oX2:Descricao('CAT83 Ficha 5H','CAT83 Ficha 5H','CAT83 Ficha 5H')
    oX2:Modo('E')
    oX2:Unico('CLW_FILIAL+DTOS(CLW_PERIOD)+CLW_PROD+CLW_NRDOC+CLW_SERIE+CLW_NRDCEX+CLW_SRDCEX')
    oX2:ModoUn('E')
    oX2:ModoEmp('E')
    oX2:Add()
    
    oX2:Chave('CLX')
    oX2:Descricao('CAT83 Ficha 5I','CAT83 Ficha 5I','CAT83 Ficha 5I')
    oX2:Modo('E')
    oX2:Unico('CLX_FILIAL+DTOS(CLX_PERIOD)+CLX_CODVCL+CLX_PLACA+CLX_CNPJ')
    oX2:ModoUn('E')
    oX2:ModoEmp('E')
    oX2:Add()
    
    oX2:Chave('CLZ')
    oX2:Descricao('Tipo de Documento Interno CAT83','Tipo de Documento Interno CAT83','Tipo de Documento Interno CAT83')
    oX2:Modo('E')
    oX2:Unico('CLZ_FILIAL+CLZ_TM+CLZ_CF+CLZ_CODIGO')
    oX2:ModoUn('E')
    oX2:ModoEmp('E')
    oX2:Add()
    
    If SX2->(dbSeek("CLZ"))
        If Alltrim(X2_UNICO) <> "CLZ_FILIAL+CLZ_TM+CLZ_CF+CLZ_CODIGO"
            RecLock("SX2",.F.)
            X2_UNICO := "CLZ_FILIAL+CLZ_TM+CLZ_CF+CLZ_CODIGO"
            
            SX2->(MsUnLock())
            aAdd(aArqUpd,"CLZ")
        EndIf
    Endif
    
    oX2:Chave('F01')
    oX2:Descricao('Rateios-Cat83','Rateios-Cat83','Rateios-Cat83')
    oX2:Modo('E')
    oX2:Unico('F01_FILIAL+DTOS(F01_PERIOD)+F01_PRODUT+F01_FICHA+F01_INSCON')
    oX2:ModoUn('E')
    oX2:ModoEmp('E')
    oX2:Add()
    
    If SX2->(dbSeek("F01"))
        If Alltrim(X2_UNICO) <> "F01_FILIAL+DTOS(F01_PERIOD)+F01_PRODUT+F01_FICHA+F01_INSCON"
            RecLock("SX2",.F.)
            X2_UNICO := "F01_FILIAL+DTOS(F01_PERIOD)+F01_PRODUT+F01_FICHA+F01_INSCON"
            
            SX2->(MsUnLock())
            aAdd(aArqUpd,"F01")
        EndIf
    Endif
    
    oX2:Chave('F04')
    oX2:Descricao('Cabeçalho Ficha CAT83','Cabeçalho Ficha CAT83','Cabeçalho Ficha CAT83')
    oX2:Modo('E')
    oX2:Unico('F04_FILIAL+DTOS(F04_PERIOD)+F04_PROD+F04_FICHA')
    oX2:ModoUn('E')
    oX2:ModoEmp('E')
    oX2:Add()
    
    /*oX2:Chave('F05')
    oX2:Descricao('OffLine CAT83','OffLine CAT83','OffLine CAT83')
    oX2:Modo('E')
    oX2:Unico('F05_FILIAL+F05_PROD+F05_TM+F05_CF')
    oX2:ModoUn('E')
    oX2:ModoEmp('E')
    oX2:Add()*/
    
    oX2:Chave('F06')
    oX2:Descricao('Regras CAT83','Regras CAT83','Regras CAT83')
    oX2:Modo('E')
    oX2:Unico('F06_FILIAL+F06_REGRA+F06_PRODEL+F06_CODINS')
    oX2:ModoUn('E')
    oX2:ModoEmp('E')
    oX2:Add()
    
    oX2:Chave('F0H')
    oX2:Descricao('Log Saldos','Log Saldos','Log Saldos')
    oX2:Unico('F0H_FILIAL+F0H_ID')
    oX2:Modo('E')
    oX2:ModoUn('E')
    oX2:ModoEmp('E')
    oX2:Add()
    
    
    SX2->(dbGoTop())
    //cPath := SX2->X2_PATH
    cNome := cEmpAnt+"0"
    For nI := 1 To Len(aSX2)
        If !Empty(aSX2[nI][1])
            If !SX2->(dbSeek(aSX2[nI,1]))
                RecLock("SX2",.T.)
                For nJ:=1 To Len(aSX2[nI])
                    If SX2->(FieldPos(aEstrut[nJ]))>0
                        SX2->(FieldPut(FieldPos(aEstrut[nJ]),aSX2[nI,nJ]))
                    EndIf
                Next nJ
                SX2->X2_PATH    :=  cPath
                SX2->X2_ARQUIVO :=  aSX2[nI,1]+cNome
                SX2->X2_DELET   :=  0
                SX2->X2_TTS     :=  ""
                SX2->X2_PYME    :=  "S"
                SX2->X2_MODULO  :=  9
                SX2->(dbCommit())
                SX2->(MsUnLock())
                
                AAdd( aResumo[Len(aResumo)][3], aSX2[nI,1] + ' - ' + aSX2[nI,4] ) //Atualiza informacoes para montagem-do log de processamento:
            EndIf
        EndIf
    Next nI
    
    
Return


CLASS SIXCAT83
    
    //aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
    
    
    Data aSIX       As Array HIDDEN
    Data cIndice    As String HIDDEN
    Data cOrdem     As String HIDDEN
    Data cChave     As String HIDDEN
    Data cDescricao As String HIDDEN
    Data cDescSps    As String HIDDEN
    Data cDescEng    As String HIDDEN
    Data cPropri     As String HIDDEN
    Data cF3         As String HIDDEN
    Data cNickName   As String HIDDEN
    Data cShowPesq   As String HIDDEN
    
    
    Method New()
    Method Ini()
    Method Add()
    Method SIX(Value)
    Method Indice(Value)
    Method Ordem(Value)
    Method Chave(Value)
    Method Descr(Value)
    Method Descricao(Value)
    Method DescSps(Value)
    Method DescEng(Value)
    Method Propri(Value)
    Method F3(Value)
    Method NickName(Value)
    Method ShowPesq(Value)
    
ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc}Método New da Classe


@author
@since
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD New() Class SIXCAT83
    
    Self:Ini()
    
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} Ini()

Método que irá iniciar todas as propriedades da classe para uma nova inclusão.

@author
@since
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD Ini() Class SIXCAT83
    
    Self:cIndice    := ''
    Self:cOrdem      := ''
    Self:cChave       := ''
    Self:cDescricao   := ''
    Self:cDescSps     := ''
    Self:cDescEng     := ''
    Self:cPropri     := ''
    Self:cF3        := ''
    Self:cNickName  := ''
    Self:cShowPesq  := ''
    
Return

Method Indice(Value)Class SIXCAT83
    Self:cIndice   := Value
Return

Method Ordem(Value)Class SIXCAT83
    Self:cOrdem   := Value
Return

Method Chave(Value)Class SIXCAT83
    Self:cChave   := Value
Return

Method Descr(cDescricao, cDescSps, cDescEng) Class SIXCAT83
    Self:cDescricao  := cDescricao
    Self:cDescSps   := cDescSps
    Self:cDescEng   := cDescEng
Return

Method Descricao(Value)   Class SIXCAT83
    Self:cDescricao   := Value
Return

Method DescSps(Value)   Class SIXCAT83
    Self:cDescSps   := Value
Return

Method DescEng(Value)    Class SIXCAT83
    Self:cDescEng   := Value
Return

Method Propri(Value)   Class SIXCAT83
    Self:cPropri   := Value
Return

Method F3(Value)    Class SIXCAT83
    Self:cF3   := Value
Return

Method NickName(Value)    Class SIXCAT83
    Self:cNickName   := Value
Return

Method ShowPesq(Value)  Class SIXCAT83
    Self:cShowPesq   := Value
Return

Method SIX(Value)Class SIXCAT83
    Self:aSIX   := Value
Return

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} Add()

Método que adiciona novo item no array da SIX.

@author
@since
@version
/*/
//-------------------------------------------------------------------
METHOD Add() Class SIXCAT83
    
    AADD(Self:aSIX,{Self:cIndice,Self:cOrdem,Self:cChave,Self:cDescricao,Self:cDescSps, Self:cDescEng, Self:cPropri ,Self:cF3,Self:cNickName, Self:cShowPesq} )
    
    Self:Ini()
    
Return

Static Function Cat83SIX(oProcess, lWizard, aArqUpd, aResumo)
    Local aSix      := {}
    Local aEstrut   := {}
    Local aOld      := {}
    Local lDelInd   := .F.
    Local nOld      := 0
    Local nI        := 0
    Local nJ        := 0
    Local oSIX
    
    #IFNDEF TOP
        Local cDelInd   := ''
    #ENDIF
    
    DEFAULT lWizard := .F.
    
    aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
    
    dbSelectArea("SIX")
    SIX->(dbSetOrder(1))
    
    oSIX := SIXCAT83():New()
    oSIX:SIX(@aSIX)
    
    //F01
    oSIX:Indice('F01')
    oSIX:Ordem('1')
    oSIX:Chave('F01_FILIAL+DTOS(F01_PERIOD)+F01_PRODUT+F01_FICHA')
    oSIX:Descr('Filial+Periodo+Produto','Filial+Periodo+Produto','Filial+Periodo+Produto')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    //F04
    oSIX:Indice('F04')
    oSIX:Ordem('1')
    oSIX:Chave('F04_FILIAL+DTOS(F04_PERIOD)+F04_PROD+F04_FICHA')
    oSIX:Descr('Período+Produto+Ficha','Período+Produto+Ficha','Período+Produto+Ficha')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    
    oSIX:Indice('F04')
    oSIX:Ordem('2')
    oSIX:Chave('F04_FILIAL+DTOS(F04_PERIOD)+F04_ID')
    oSIX:Descr('Período+ID','Período+ID','Período+ID')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    //F05
    oSIX:Indice('F05')
    oSIX:Ordem('1')
    oSIX:Chave('F05_FILIAL+F05_PROD+F05_TM+F05_CF')
    oSIX:Descr('Filial+Cod.Produto+Cod.TM+Cod.CF','Filial+Cod.Produto+Cod.TM+Cod.CF','Filial+Cod.Produto+Cod.TM+Cod.CF')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    //F06
    oSIX:Indice('F06')
    oSIX:Ordem('1')
    oSIX:Chave('F06_FILIAL+F06_REGRA+F06_PRODEL+F06_CODINS')
    oSIX:Descr('Filial+Regra+Prod.Elab+Insumo','Filial+Regra+Prod.Elab+Insumo','Filial+Regra+Prod.Elab+Insumo')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    //CLP
    oSIX:Indice('CLP')
    oSIX:Ordem('1')
    oSIX:Chave('CLP_FILIAL+DTOS(CLP_PERIOD)+CLP_IDPART')
    oSIX:Descr('Filial+Periodo+IdPart','Filial+Periodo+IdPart','Filial+Periodo+IdPart')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    oSIX:Indice('CLP')
    oSIX:Ordem('2')
    oSIX:Chave('CLP_FILIAL+DTOS(CLP_PERIOD)+CLP_COD+CLP_LOJA+CLP_TPPART')
    oSIX:Descr('Filial+Periodo+Código+Loja+Tipo','Filial+Periodo+Código+Loja+Tipo','Filial+Periodo+Código+Loja+Tipo')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    oSIX:Indice('CLP')
    oSIX:Ordem('3')
    oSIX:Chave('CLP_FILIAL+DTOS(CLP_PERIOD)+CLP_CNPJ')
    oSIX:Descr('Filial+Periodo+CNPJ','Filial+Periodo+CNPJ','Filial+Periodo+CNPJ')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    
    //CLQ
    oSIX:Indice('CLQ')
    oSIX:Ordem('1')
    oSIX:Chave('CLQ_FILIAL+DTOS(CLQ_DATA)+CLQ_IDNF')
    oSIX:Descr('Filial+Periodo+IdNf','Filial+Periodo+IdNf','Filial+Periodo+IdNf')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    oSIX:Indice('CLQ')
    oSIX:Ordem('2')
    oSIX:Chave('CLQ_FILIAL+DTOS(CLQ_DATA)+CLQ_TPMOV+CLQ_NRDOC+CLQ_SERIE+CLQ_ITEM')
    oSIX:Descr('Filial+Periodo+TipMov+Doc+Serie+Item','Filial+Periodo+TipMov+Doc+Serie+Item','Filial+Periodo+TipMov+Doc+Serie+Item')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    
    //CLR
    //1 OK
    oSIX:Indice('CLR')
    oSIX:Ordem('1')
    oSIX:Chave('CLR_FILIAL+CLR_FILMOV+DTOS(CLR_PERIOD)+CLR_FICHA+CLR_PROD')
    oSIX:Descr('CLR_FILIAL+CLR_FILMOV+DTOS(CLR_PERIOD)+CLR_FICHA+CLR_PROD','CLR_FILIAL+CLR_FILMOV+DTOS(CLR_PERIOD)+CLR_FICHA+CLR_PROD','CLR_FILIAL+CLR_FILMOV+DTOS(CLR_PERIOD)+CLR_FICHA+CLR_PROD')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
   /* EXCLUI
    oSIX:Indice('CLR') //REPETIDO COM O 1
    oSIX:Ordem('2')
    oSIX:Chave('CLR_FILIAL+CLR_FILMOV+DTOS(CLR_PERIOD)')
    oSIX:Descr('CLR_FILIAL+CLR_FILMOV+DTOS(CLR_PERIOD)','CLR_FILIAL+CLR_FILMOV+DTOS(CLR_PERIOD)','CLR_FILIAL+CLR_FILMOV+DTOS(CLR_PERIOD)')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()*/
    
    // DE 3 VIROU 2
    oSIX:Indice('CLR')
    oSIX:Ordem('2')
    oSIX:Chave('CLR_FILIAL+CLR_FILMOV+DTOS(CLR_PERIOD)+CLR_CODLAN')
    oSIX:Descr('CLR_FILIAL+CLR_FILMOV+DTOS(CLR_PERIOD)+CLR_CODLAN','CLR_FILIAL+CLR_FILMOV+DTOS(CLR_PERIOD)+CLR_CODLAN','CLR_FILIAL+CLR_FILMOV+DTOS(CLR_PERIOD)+CLR_CODLAN')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    //4 VIROU 3
    oSIX:Indice('CLR')
    oSIX:Ordem('3')
    oSIX:Chave('CLR_FILIAL+DTOS(CLR_PERIOD)+CLR_NRLAN+CLR_FICHA+CLR_ORIDES')
    oSIX:Descr('CLR_FILIAL+DTOS(CLR_PERIOD)+CLR_NRLAN+CLR_FICHA','CLR_FILIAL+DTOS(CLR_PERIOD)+CLR_NRLAN+CLR_FICHA','CLR_FILIAL+DTOS(CLR_PERIOD)+CLR_NRLAN+CLR_FICHA')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    //5 VIROU 4
    oSIX:Indice('CLR')
    oSIX:Ordem('4')
    oSIX:Chave('CLR_FILIAL+DTOS(CLR_PERIOD)+CLR_PROD+CLR_PRDMOV+CLR_CODLAN+CLR_TPMOV+CLR_FICHA')
    oSIX:Descr('CLR_FILIAL+DTOS(CLR_PERIOD)+CLR_PROD+CLR_PRDMOV+CLR_CODLAN+CLR_TPMOV+CLR_FICHA','CLR_FILIAL+DTOS(CLR_PERIOD)+CLR_PROD+CLR_PRDMOV+CLR_CODLAN+CLR_TPMOV+CLR_FICHA','CLR_FILIAL+DTOS(CLR_PERIOD)+CLR_PROD+CLR_PRDMOV+CLR_CODLAN+CLR_TPMOV+CLR_FICHA')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    //6 VIROU 5
    oSIX:Indice('CLR')
    oSIX:Ordem('5')
    oSIX:Chave('CLR_FILIAL+DTOS(CLR_PERIOD)+CLR_TPMOV+CLR_IDNF')
    oSIX:Descr('CLR_FILIAL+DTOS(CLR_PERIOD)+CLR_TPMOV+CLR_IDNF','CLR_FILIAL+DTOS(CLR_PERIOD)+CLR_TPMOV+CLR_IDNF','CLR_FILIAL+DTOS(CLR_PERIOD)+CLR_TPMOV+CLR_IDNF')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    
    //CLT
    oSIX:Indice('CLT')
    oSIX:Ordem('1')
    oSIX:Chave('CLT_FILIAL+DTOS(CLT_PERIOD)+CLT_FICHA+CLT_PRDDST+CLT_INSUMO')
    oSIX:Descr('FILIAL+DTOS(PERIODO)+FICHA+COD PRODUTO+COD INSUMO','FILIAL+DTOS(PERIODO)+FICHA+COD PRODUTO+COD INSUMO','FILIAL+DTOS(PERIODO)+FICHA+COD PRODUTO+COD INSUMO')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    //CLU
    oSIX:Indice('CLU')
    oSIX:Ordem('1')
    oSIX:Chave('CLU_FILIAL+ DTOS(CLU_PERIOD)+ CLU_PROD+ CLU_PRDINS')
    oSIX:Descr('FILIAL+DTOS(PERIODO)+PRODUTO ACABADO+PRODUTO INSUMO','FILIAL+DTOS(PERIODO)+PRODUTO ACABADO+PRODUTO INSUMO','FILIAL+DTOS(PERIODO)+PRODUTO ACABADO+PRODUTO INSUMO')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    
    //CLV
    oSIX:Indice('CLV')
    oSIX:Ordem('1')
    oSIX:Chave('CLV_FILIAL+DTOS(CLV_PERIOD)+CLV_PROD+CLV_PRDINS')
    oSIX:Descr('FILIAL+DTOS(PERIODO)+COD PRODUTO+COD INSUMO','FILIAL+DTOS(PERIODO)+COD PRODUTO+COD INSUMO','FILIAL+DTOS(PERIODO)+COD PRODUTO+COD INSUMO')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    
    //CLW
    oSIX:Indice('CLW')
    oSIX:Ordem('1')
    oSIX:Chave('CLW_FILIAL+DTOS(CLW_PERIOD)+CLW_PROD')
    oSIX:Descr('FILIAL+DTOS(PERIODO)+COD_PRODUTO','FILIAL+DTOS(PERIODO)+COD_PRODUTO','FILIAL+DTOS(PERIODO)+COD_PRODUTO')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    oSIX:Indice('CLW')
    oSIX:Ordem('2')
    oSIX:Chave('CLW_FILIAL+DTOS(CLW_PERIOD)+CLW_NRDOC+CLW_SERIE')
    oSIX:Descr('FILIAL+DTOS(PERIODO)+NUMERO DOCUMENTO+SERI','FILIAL+DTOS(PERIODO)+NUMERO DOCUMENTO+SERI','FILIAL+DTOS(PERIODO)+NUMERO DOCUMENTO+SERI')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    oSIX:Indice('CLW')
    oSIX:Ordem('3')
    oSIX:Chave('CLW_FILIAL+DTOS(CLW_PERIOD)+CLW_NRDCEX+CLW_SRDCEX')
    oSIX:Descr('FILIAL+DTOS(PERIODO)+DOCUMENTO EXP+SERIE EXP','FILIAL+DTOS(PERIODO)+DOCUMENTO EXP+SERIE EXP','FILIAL+DTOS(PERIODO)+DOCUMENTO EXP+SERIE EXP')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    //CLX
    oSIX:Indice('CLX')
    oSIX:Ordem('1')
    oSIX:Chave('CLX_FILIAL+DTOS(CLX_PERIOD)+CLX_CODVCL')
    oSIX:Descr('FILIAL+DTOS(PERIODO)+CODIGO TRANSPORTADOR','FILIAL+DTOS(PERIODO)+CODIGO TRANSPORTADOR','FILIAL+DTOS(PERIODO)+CODIGO TRANSPORTADOR')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    
    //CLZ
    oSIX:Indice('CLZ')
    oSIX:Ordem('1')
    oSIX:Chave('CLZ_FILIAL+CLZ_TM+CLZ_CF')
    oSIX:Descr('Filial+Cod.TM+Cod.CF','Filial+Cod.TM+Cod.CF','Filial+Cod.TM+Cod.CF')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    oSIX:Indice('CLZ')
    oSIX:Ordem('2')
    oSIX:Chave('CLZ_FILIAL+CLZ_CODIGO')
    oSIX:Descr('Filial+Codigo Id Doc','Filial+Codigo Id Doc','Filial+Codigo Id Doc')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    oSIX:Indice('F0H')
    oSIX:Ordem('1')
    //oSIX:Chave('F0H_FILIAL+F0H_NFISCAL+F0H_SERIE+F0H_PRODUT')
    //oSIX:Descr('Filial+Nf+Série+Prod','Filial+Nf+Série+Prod','Filial+Nf+Série+Prod')
    oSIX:Chave('F0H_FILIAL+F0H_PRODUT+F0H_FICHA')
    oSIX:Descr('Filial+Prod+Ficha','Filial+Prod+Ficha','Filial+Prod+Ficha')
    oSIX:Propri('S')
    oSIX:ShowPesq('S')
    oSIX:Add()
    
    For nI := 1 To Len(aSIX)
        If !Empty(aSIX[nI,1])
            If SIX->(MsSeek(aSIX[nI,1]+aSIX[nI,2]))
                If SIX->PROPRI<>"S"
                    aOld := {}
                    While !Eof() .And. SIX->INDICE==aSIX[nI,1]
                        aadd(aOld,SIX->(RecNo()))
                        dbSelectArea("SIX")
                        dbSkip()
                    EndDo
                    For nOld := 1 To Len(aOld)
                        SIX->(MsGoto(aOld[nOld]))
                        //Exclui sem precisar baixar o TOP
                        TcInternal(60,RetSqlName(aSix[nI,1]) + "|" + RetSqlName(aSix[nI,1]) + SIX->ORDEM)
                        RecLock("SIX")
                        SIX->(MsUnLock())
                    Next nOld
                EndIf
                lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
            Else
                lDelInd := .F.
            EndIf
            If !MsSeek(aSIX[nI,1]+aSIX[nI,2])
                RecLock("SIX",.T.)
            Else
                RecLock("SIX",.F.)
            EndIf
            If !(UPPER(AllTrim(CHAVE)) == UPPER(Alltrim(aSIX[nI,3])))
                aAdd(aArqUpd,aSIX[nI,1])
                For nJ:=1 To Len(aSIX[nI])
                    If FieldPos(aEstrut[nJ])>0
                        FieldPut(FieldPos(aEstrut[nJ]),aSIX[nI,nJ])
                        //AAdd( aResumo[Len(aResumo)][5], aSIX[nI,1] + ' - ' + aSIX[nI,2] + ' - ' + aSIX[nI,3] )
                    EndIf
                Next nJ
                dbCommit()
                SIX->(MsUnLock())
                If lDelInd
                    #IFDEF TOP
                        TcInternal(60,RetSqlName(aSix[nI,1]) + "|" + RetSqlName(aSix[nI,1]) + aSix[nI,2]) //Exclui sem precisar baixar o TOP
                    #ELSE
                        cDelInd += aSix[nI,1]+"/"
                    #ENDIF
                Endif
            EndIf
            AAdd( aResumo[Len(aResumo)][5], aSIX[nI,1] + ' - ' + aSIX[nI,2] + ' - ' + aSIX[nI,3] )
            
        EndIf
    Next nI
RETURN



CLASS SX6CAT83
    
    Data aSX6       As Array HIDDEN
    Data cFil       As String HIDDEN
    Data cVar       As String HIDDEN
    Data cTipo      As String HIDDEN
    Data cDescricao As String HIDDEN
    Data cDescSps   As String HIDDEN
    Data cDescEng   As String HIDDEN
    Data cDesc1     As String HIDDEN
    Data cDcspa1    As String HIDDEN
    Data cDcseng1   As String HIDDEN
    Data cDesc2     As String HIDDEN
    Data cDcspa2    As String HIDDEN
    Data cDcseng3   As String HIDDEN
    Data cConteudo  As String HIDDEN
    Data cContSpa   As String HIDDEN
    Data cContEng   As String HIDDEN
    Data cPropri    As String HIDDEN
    Data cPyme      As String HIDDEN
    
    Method New()
    Method Ini()
    Method Add()
    Method SX6(Value)
    Method Fil(Value)
    Method Var(Value)
    Method Tipo(Value)
    Method Descricao(Value)
    Method DescSps(Value)
    Method DescEng(Value)
    Method Desc1(Value)
    Method Dcspa1(Value)
    Method Dcseng1(Value)
    Method Desc2(Value)
    Method Dcspa2(Value)
    Method Dcseng3(Value)
    Method Conteudo(Value)
    Method ContSpa(Value)
    Method ContEng(Value)
    Method Propri(Value)
    Method Pyme(Value)
    
ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc}Método New da Classe


@author
@since
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD New() Class SX6CAT83
    
    Self:Ini()
    
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} Ini()

Método que irá iniciar todas as propriedades da classe para uma nova inclusão.

@author
@since
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD Ini() Class SX6CAT83

    Self:cFil       := ''
    Self:cVar       := ''
    Self:cTipo      := ''
    Self:cDescricao := ''
    Self:cDescSps   := ''
    Self:cDescEng   := ''
    Self:cDesc1     := ''
    Self:cDcspa1    := ''
    Self:cDcseng1   := ''
    Self:cDesc2     := ''
    Self:cDcspa2    := ''
    Self:cDcseng3   := ''
    Self:cConteudo  := ''
    Self:cContSpa   := ''
    Self:cContEng   := ''
    Self:cPropri    := ''
    Self:cPyme      := ''
    
Return




Method SX6(Value)  Class SX6CAT83
    Self:aSX6   := Value
Return

Method Fil(Value) Class SX6CAT83
    Self:cFil   := Value
Return
Method Var(Value)  Class SX6CAT83
    Self:cVar   := Value
Return
Method Tipo(Value)  Class SX6CAT83
    Self:cTipo   := Value
Return
Method Descricao(Value) Class SX6CAT83
    Self:cDescricao   := Value
Return
Method DescSps(Value)Class SX6CAT83
    Self:cDescSps   := Value
Return
Method DescEng(Value) Class SX6CAT83
    Self:cDescEng   := Value
Return
Method Desc1(Value)Class SX6CAT83
    Self:cDesc1   := Value
Return
Method Dcspa1(Value)  Class SX6CAT83
    Self:cDcspa1   := Value
Return
Method Dcseng1(Value) Class SX6CAT83
    Self:cDcseng1   := Value
Return
Method Desc2(Value)   Class SX6CAT83
    Self:cDesc2   := Value
Return
Method Dcspa2(Value)  Class SX6CAT83
    Self:CDcspa2   := Value
Return
Method Dcseng3(Value) Class SX6CAT83
    Self:cDcseng3   := Value
Return
Method Conteudo(Value) Class SX6CAT83
    Self:cConteudo   := Value
Return
Method ContSpa(Value)  Class SX6CAT83
    Self:cContSpa   := Value
Return
Method ContEng(Value) Class SX6CAT83
    Self:cContEng   := Value
Return
Method Propri(Value)  Class SX6CAT83
    Self:CPropri   := Value
Return
Method Pyme(Value)   Class SX6CAT83
    Self:cPyme   := Value
Return

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} Add()

Método que adiciona novo item no array da SX6.

@author
@since
@version
/*/
//-------------------------------------------------------------------
METHOD Add() Class SX6CAT83
    
    AADD(Self:aSX6,{Self:cFil,;
        Self:cVar,;
        Self:cTipo,;
        Self:cDescricao ,;
        Self:cDescSps,;
        Self:cDescEng ,;
        Self:cDesc1 ,;
        Self:cDcspa1 ,;
        Self:cDcseng1 ,;
        Self:cDesc2   ,;
        Self:cDcspa2  ,;
        Self:cDcseng3 ,;
        Self:cConteudo ,;
        Self:cContSpa  ,;
        Self:cContEng  ,;
        Self:cPropri  ,;
        Self:cPyme    })
    
    Self:Ini()
    
Return

Function Cat83SX6(oProcess, lWizard, aResumo)
    Local aSX6      := {}
    Local aEstrut   := {}
    
    Local nX        := 0
    Local nY        := 0
    
    DEFAULT lWizard := .F.
    
    IF !lWizard
        oProcess:IncRegua2( 'Atualizando Parametros (SX6)' )
    EndIF
    aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
        "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
    dbSelectArea("SX6")
    dbSetOrder(1)
    
    
    oSX6 := SX6CAT83():New()
    oSX6:SX6(@aSX6)
    
    
    oSX6:Fil('')
    oSX6:Var('MV_CAT8309')
    oSX6:Tipo('L')
    oSX6:Descricao('Utiliza portaria CAT83.')
    oSX6:DescSps('Utiliza portaria CAT83.')
    oSX6:DescEng('Utiliza portaria CAT83.')
    oSX6:Desc2('')
    oSX6:Dcspa2('')
    oSX6:Dcseng3('')
    oSX6:Conteudo('.F.')
    oSX6:ContSpa('.F.')
    oSX6:ContEng('.F.')
    oSX6:Propri('S')
    oSX6:Pyme('S')
    oSX6:Add()
    
    oSX6:Fil('')
    oSX6:Var('MV_GGFCT83')
    oSX6:Tipo('C')
    oSX6:Descricao('Código de produto genérico para processamento do')
    oSX6:DescSps('Código de produto genérico para processamento do')
    oSX6:DescEng('Código de produto genérico para processamento do')
    oSX6:Desc1('Gastos Gerais de Fabricação nas fichas da CAT083.')
    oSX6:Dcspa1('Gastos Gerais de Fabricação nas fichas da CAT083.')
    oSX6:Dcseng1('Gastos Gerais de Fabricação nas fichas da CAT083.')
    oSX6:Desc2('')
    oSX6:Dcspa2('')
    oSX6:Dcseng3('')
    oSX6:Conteudo('GGFCAT083')
    oSX6:ContSpa('GGFCAT083')
    oSX6:ContEng('GGFCAT083')
    oSX6:Propri('S')
    oSX6:Pyme('S')
    oSX6:Add()
    
    
    oSX6:Fil('')
    oSX6:Var('MV_CAT8301')
    oSX6:Tipo('C')
    oSX6:Descricao('Informe o código de movimentação e descrição')
    oSX6:DescSps('Informe o código de movimentação e descrição')
    oSX6:DescEng('Informe o código de movimentação e descrição')
    oSX6:Desc1('para operações automáticas da ficha 1E para 2D')
    oSX6:Dcspa1('para operações automáticas da ficha 1E para 2D')
    oSX6:Dcseng1('para operações automáticas da ficha 1E para 2D')
    oSX6:Desc2('Estas informações serão geradas no registro 0400')
    oSX6:Dcspa2('Estas informações serão geradas no registro 0400')
    oSX6:Dcseng3('Estas informações serão geradas no registro 0400')
    oSX6:Conteudo('')
    oSX6:ContSpa('')
    oSX6:ContEng('')
    oSX6:Propri('S')
    oSX6:Pyme('S')
    oSX6:Add()
    
    
    oSX6:Fil('')
    oSX6:Var('MV_CAT8302')
    oSX6:Tipo('C')
    oSX6:Descricao('Informe o código de movimentação e descrição')
    oSX6:DescSps('Informe o código de movimentação e descrição')
    oSX6:DescEng('Informe o código de movimentação e descrição')
    oSX6:Desc1('para operações automáticas da ficha 1C para 2D')
    oSX6:Dcspa1('para operações automáticas da ficha 1C para 2D')
    oSX6:Dcseng1('para operações automáticas da ficha 1C para 2D')
    oSX6:Desc2('Estas informações serão geradas no registro 0400')
    oSX6:Dcspa2('Estas informações serão geradas no registro 0400')
    oSX6:Dcseng3('Estas informações serão geradas no registro 0400')
    oSX6:Conteudo('')
    oSX6:ContSpa('')
    oSX6:ContEng('')
    oSX6:Propri('S')
    oSX6:Pyme('S')
    oSX6:Add()
    
    
    oSX6:Fil('')
    oSX6:Var('MV_CAT8303')
    oSX6:Tipo('C')
    oSX6:Descricao('Informe o código de movimentação e descrição')
    oSX6:DescSps('Informe o código de movimentação e descrição')
    oSX6:DescEng('Informe o código de movimentação e descrição')
    oSX6:Desc1('para operações automáticas da ficha 1C para 2E')
    oSX6:Dcspa1('para operações automáticas da ficha 1C para 2E')
    oSX6:Dcseng1('para operações automáticas da ficha 1C para 2E')
    oSX6:Desc2('Estas informações serão geradas no registro 0400')
    oSX6:Dcspa2('Estas informações serão geradas no registro 0400')
    oSX6:Dcseng3('Estas informações serão geradas no registro 0400')
    oSX6:Conteudo('')
    oSX6:ContSpa('')
    oSX6:ContEng('')
    oSX6:Propri('S')
    oSX6:Pyme('S')
    oSX6:Add()
    
    oSX6:Fil('')
    oSX6:Var('MV_CAT8304')
    oSX6:Tipo('C')
    oSX6:Descricao('Informe o código de movimentação e descrição')
    oSX6:DescSps('Informe o código de movimentação e descrição')
    oSX6:DescEng('Informe o código de movimentação e descrição')
    oSX6:Desc1('para saídas automáticas da ficha 2E.')
    oSX6:Dcspa1('para saídas automáticas da ficha 2E.')
    oSX6:Dcseng1('para saídas automáticas da ficha 2E.')
    oSX6:Desc2('Estas informações serão geradas no registro 0400')
    oSX6:Dcspa2('Estas informações serão geradas no registro 0400')
    oSX6:Dcseng3('Estas informações serão geradas no registro 0400')
    oSX6:Conteudo('')
    oSX6:ContSpa('')
    oSX6:ContEng('')
    oSX6:Propri('S')
    oSX6:Pyme('S')
    oSX6:Add()
    
    oSX6:Fil('')
    oSX6:Var('MV_CAT8305')
    oSX6:Tipo('C')
    oSX6:Descricao('Informe o código de movimentação e descrição')
    oSX6:DescSps('Informe o código de movimentação e descrição')
    oSX6:DescEng('Informe o código de movimentação e descrição')
    oSX6:Desc1('para entradas na Ficha 5B.')
    oSX6:Dcspa1('para entradas na Ficha 5B.')
    oSX6:Dcseng1('para entradas na Ficha 5B.')
    oSX6:Desc2('Estas informações serão geradas no registro 0400')
    oSX6:Dcspa2('Estas informações serão geradas no registro 0400')
    oSX6:Dcseng3('Estas informações serão geradas no registro 0400')
    oSX6:Conteudo('')
    oSX6:ContSpa('')
    oSX6:ContEng('')
    oSX6:Propri('S')
    oSX6:Pyme('S')
    oSX6:Add()
    
    oSX6:Fil('')
    oSX6:Var('MV_UTENC83')
    oSX6:Tipo('C')
    oSX6:Descricao('Utilização da Energia Elétrica no processamento')
    oSX6:DescSps('Utilização da Energia Elétrica no processamento')
    oSX6:DescEng('Utilização da Energia Elétrica no processamento')
    oSX6:Desc1('da CAT83. 1-Requisições realizadas, 2-GGF,')
    oSX6:Dcspa1('da CAT83. 1-Requisições realizadas, 2-GGF,')
    oSX6:Dcseng1('da CAT83. 1-Requisições realizadas, 2-GGF,')
    oSX6:Desc2('3-Transporte')
    oSX6:Dcspa2('3-Transporte')
    oSX6:Dcseng3('3-Transporte')
    oSX6:Conteudo('2')
    oSX6:ContSpa('2')
    oSX6:ContEng('2')
    oSX6:Propri('S')
    oSX6:Pyme('S')
    oSX6:Add()
    
    oSX6:Fil('')
    oSX6:Var('MV_ENECT83')
    oSX6:Tipo('C')
    oSX6:Descricao('Código de produto genérico para processamento de')
    oSX6:DescSps('Código de produto genérico para processamento de')
    oSX6:DescEng('Código de produto genérico para processamento de')
    oSX6:Desc1('Energia Elétrica nas fichas da CAT083.')
    oSX6:Dcspa1('Energia Elétrica nas fichas da CAT083.')
    oSX6:Dcseng1('Energia Elétrica nas fichas da CAT083.')
    oSX6:Desc2('')
    oSX6:Dcspa2('')
    oSX6:Dcseng3('')
    oSX6:Conteudo('ENECAT083')
    oSX6:ContSpa('ENECAT083')
    oSX6:ContEng('ENECAT083')
    oSX6:Propri('S')
    oSX6:Pyme('S')
    oSX6:Add()
    
    
    oSX6:Fil('')
    oSX6:Var('MV_COMCT83')
    oSX6:Tipo('C')
    oSX6:Descricao('Código de produto genérico para processamento do')
    oSX6:DescSps('Código de produto genérico para processamento do')
    oSX6:DescEng('Código de produto genérico para processamento do')
    oSX6:Desc1('Controle de Serviço de Comunicações da CAT83')
    oSX6:Dcspa1('Controle de Serviço de Comunicações da CAT83')
    oSX6:Dcseng1('Controle de Serviço de Comunicações da CAT83')
    oSX6:Desc2('')
    oSX6:Dcspa2('')
    oSX6:Dcseng3('')
    oSX6:Conteudo('COMCAT083')
    oSX6:ContSpa('COMCAT083')
    oSX6:ContEng('COMCAT083')
    oSX6:Propri('S')
    oSX6:Pyme('S')
    oSX6:Add()
    
    oSX6:Fil('')
    oSX6:Var('MV_2DCT83')
    oSX6:Tipo('C')
    oSX6:Descricao('Código de produto genérico para processamento da')
    oSX6:DescSps('Código de produto genérico para processamento da')
    oSX6:DescEng('Código de produto genérico para processamento da')
    oSX6:Desc1('ficha 2D da CAT83.')
    oSX6:Dcspa1('ficha 2D da CAT83.')
    oSX6:Dcseng1('ficha 2D da CAT83.')
    oSX6:Desc2('')
    oSX6:Dcspa2('')
    oSX6:Dcseng3('')
    oSX6:Conteudo('2DCAT083')
    oSX6:ContSpa('2DCAT083')
    oSX6:ContEng('2DCAT083')
    oSX6:Propri('S')
    oSX6:Pyme('S')
    oSX6:Add()
    
    oSX6:Fil('')
    oSX6:Var('MV_RTCAT83')
    oSX6:Tipo('L')
    oSX6:Descricao('Define se os rateios da Cat83 serão definidos')
    oSX6:DescSps('Define se os rateios da Cat83 serão definidos')
    oSX6:DescEng('Define se os rateios da Cat83 serão definidos')
    oSX6:Desc1('e gravados automáticamente ou se o usuário irá')
    oSX6:Dcspa1('e gravados automáticamente ou se o usuário irá')
    oSX6:Dcseng1('e gravados automáticamente ou se o usuário irá')
    oSX6:Desc2('definir manualmente.')
    oSX6:Dcspa2('definir manualmente.')
    oSX6:Dcseng3('definir manualmente.')
    oSX6:Conteudo('.F.')
    oSX6:ContSpa('.F.')
    oSX6:ContEng('.F.')
    oSX6:Propri('S')
    oSX6:Pyme('S')
    oSX6:Add()
    
    
    oSX6:Fil('')
    oSX6:Var('MV_DPCAT83')
    oSX6:Tipo('N')
    oSX6:Descricao('Define como será a descrição do produto')
    oSX6:DescSps('Define como será a descrição do produto')
    oSX6:DescEng('Define como será a descrição do produto')
    oSX6:Desc1('no registro 0200 da Cat83. Opções:')
    oSX6:Dcspa1('no registro 0200 da Cat83. Opções:')
    oSX6:Dcseng1('no registro 0200 da Cat83. Opções:')
    oSX6:Desc2('0-D1_DESC;1-B1_COD+B1_DESC;2-B1_DESC+B1_COD')
    oSX6:Dcspa2('0-D1_DESC;1-B1_COD+B1_DESC;2-B1_DESC+B1_COD')
    oSX6:Dcseng3('0-D1_DESC;1-B1_COD+B1_DESC;2-B1_DESC+B1_COD')
    oSX6:Conteudo('0')
    oSX6:ContSpa('0')
    oSX6:ContEng('0')
    oSX6:Propri('S')
    oSX6:Pyme('S')
    oSX6:Add()
    
    
    
    oSX6:Fil('')
    oSX6:Var('MV_LOGFAC')
    oSX6:Tipo('L')
    oSX6:Descricao('Define se grava os dados dos cadastros ')
    oSX6:DescSps('Define se grava os dados dos cadastros')
    oSX6:DescEng('Define se grava os dados dos cadastros')
    oSX6:Desc1('considerados para formar o valor sugerido pelo')
    oSX6:Dcspa1('considerados para formar o valor sugerido pelo')
    oSX6:Dcseng1('considerados para formar o valor sugerido pelo')
    oSX6:Desc2('facilitador,ref. as rotinas MATA016/FISA111.')
    oSX6:Dcspa2('facilitador,ref. as rotinas MATA016/FISA111.')
    oSX6:Dcseng3('facilitador,ref. as rotinas MATA016/FISA111.')
    oSX6:Conteudo('.F.')
    oSX6:ContSpa('.F.')
    oSX6:ContEng('.F.')
    oSX6:Propri('S')
    oSX6:Pyme('S')
    oSX6:Add()
    
    /*
    Atenção não citar que o cliente utilize este parâmetro, o mesmo foi criado em um 
    caso especifico e não aconselhamos que seja utilizado
    */
    oSX6:Fil('')
    oSX6:Var('MV_FORPROC')
    oSX6:Tipo('L')
    oSX6:Descricao('Força processamento da Cat83.')
    oSX6:DescSps('Força processamento da Cat83.')
    oSX6:DescEng('Força processamento da Cat83.')
    oSX6:Desc2('')
    oSX6:Dcspa2('')
    oSX6:Dcseng3('')
    oSX6:Conteudo('.F.')
    oSX6:ContSpa('.F.')
    oSX6:ContEng('.F.')
    oSX6:Propri('S')
    oSX6:Pyme('S')
    oSX6:Add()
    
    dbSelectArea("SX6")
    dbSetOrder(1)
    For nX:= 1 To Len(aSX6)
        If !Empty(aSX6[nX][2])
            
            If Empty(aSX6[nX,1])
                aSX6[nX,1]:=Space(FWGETTAMFILIAL) //Verifica o tamanho da Filial com 3 ou 7 digitos
            EndIf

            If !SX6->(dbSeek(aSX6[nX,1]+aSX6[nX,2]))
                RecLock("SX6",.T.)
                For nY:=1 To Len(aSX6[nX])
                    If !Empty(FieldName(FieldPos(aEstrut[nY])))
                        FieldPut(FieldPos(aEstrut[nY]),aSX6[nX,nY])
                    EndIf
                Next nY
                dbCommit()
                SX6->(MsUnLock())
                AAdd( aResumo[Len(aResumo)][7], aSX6[nX,2])  //Atualiza informacoes para montagem do log de processamento:
            EndIf

        EndIf
    Next nX
   
Return


CLASS SX7CAT83
    

    Data aSX7       As Array HIDDEN
    Data cCampo     As String HIDDEN
    Data cSequenc   As String HIDDEN
    Data cRegra     As String HIDDEN
    Data cCDomin    As String HIDDEN
    Data cTipo      As String HIDDEN
    Data cSeek      As String HIDDEN
    Data cAlia      As String HIDDEN
    Data nOrdem     As String HIDDEN
    Data cChave     As String HIDDEN
    Data cPropri    As String HIDDEN
    Data cCondic    As String HIDDEN
    
    Method New()
    Method Ini()
    Method Add()
    Method SX7(Value)
    Method Campo(Value)
    Method Sequenc(Value)
    Method Regra(Value)
    Method CDomin(Value)
    Method Tipo(Value)
    Method Seek(Value)
    Method Alia(Value)
    Method Ordem(Value)
    Method Chave(Value)
    Method Propri(Value)
    Method Condic(Value)
    
ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc}Método New da Classe


@author
@since
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD New() Class SX7CAT83
    
    Self:Ini()
    
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} Ini()

Método que irá iniciar todas as propriedades da classe para uma nova inclusão.

@author
@since
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD Ini() Class SX7CAT83
    
    Self:cCampo     := ''
    Self:cSequenc   := ''
    Self:cRegra     := ''
    Self:cCDomin    := ''
    Self:cTipo      := ''
    Self:cSeek      := ''
    Self:cAlia      := ''
    Self:nOrdem     := 0
    Self:cChave     := ''
    Self:cPropri    := ''
    Self:cCondic    := ''
    
Return

Method SX7(Value)Class SX7CAT83
    Self:aSX7   := Value
Return
Method Campo(Value)Class SX7CAT83
    Self:cCampo   := Value
Return

Method Sequenc(Value)  Class SX7CAT83
    Self:cSequenc   := Value
Return
Method Regra(Value) Class SX7CAT83
    Self:cRegra   := Value
Return
Method CDomin(Value) Class SX7CAT83
    Self:cCDomin   := Value
Return
Method Tipo(Value)Class SX7CAT83
    Self:cTipo   := Value
Return
Method Seek(Value) Class SX7CAT83
    Self:cSeek   := Value
Return
Method Alia(Value)Class SX7CAT83
    Self:cAlia   := Value
Return
Method Ordem(Value) Class SX7CAT83
    Self:nOrdem   := Value
Return
Method Chave(Value) Class SX7CAT83
    Self:cChave   := Value
Return
Method Propri(Value)  Class SX7CAT83
    Self:cPropri   := Value
Return
Method Condic(Value) Class SX7CAT83
    Self:cCondic   := Value
Return



//-------------------------------------------------------------------
/*/{Protheus.doc} Add()

Método que adiciona novo item no array da SX7.

@author
@since
@version
/*/
//-------------------------------------------------------------------
METHOD Add() Class SX7CAT83
    
    
    AADD(Self:aSX7,{Self:cCampo ,;
        Self:cSequenc  ,;
        Self:cRegra    ,;
        Self:cCDomin  ,;
        Self:cTipo    ,;
        Self:cSeek    ,;
        Self:cAlia   ,;
        Self:nOrdem    ,;
        Self:cChave    ,;
        Self:cPropri   ,;
        Self:cCondic })
    
    Self:Ini()
    
Return


Function Cat83SX7(oProcess, lWizard,aResumo)
    
    Local aSX7   := {}
    Local aEstrut:= {}
    Local aClient:= {}
    Local cCampo := ""
    Local nX     := 0
    Local nY     := 0
    Local nPos   := 0
    DEFAULT lWizard := .F.
    
    IF !lWizard
        oProcess:IncRegua2('Atualizando Gatilhos (SX7)' )
    EndIF
    
    aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
    dbSelectArea("SX7")
    SX7->(dbSetOrder(1))

    oSX7 := SX7CAT83():New()
    oSX7:SX7(@aSX7)

    oSX7:Campo('F06_PRODEL')
    oSX7:Sequenc('001')
    oSX7:Regra('SB1->B1_DESC')
    oSX7:CDomin('F06_DPRDEL')
    oSX7:Tipo('P')
    oSX7:Seek('S')
    oSX7:Alia('SB1')
    oSX7:Ordem(1)
    oSX7:Chave('xFilial("SB1")+M->F06_PRODEL')
    oSX7:Propri('S')
    oSX7:Condic('')
    oSX7:Add()
    
    oSX7:Campo('F06_CODINS')
    oSX7:Sequenc('002')
    oSX7:Regra('SB1->B1_DESC')
    oSX7:CDomin('F06_DINSUM')
    oSX7:Tipo('P')
    oSX7:Seek('S')
    oSX7:Alia('SB1')
    oSX7:Ordem(1)
    oSX7:Chave('xFilial("SB1")+M->F06_CODINS')
    oSX7:Propri('S')
    oSX7:Condic('')
    oSX7:Add()
    
    oSX7:Campo('F06_REGRA')
    oSX7:Sequenc('003')
    oSX7:Regra('X5DESCRI()')
    oSX7:CDomin('F06_DREGRA')
    oSX7:Tipo('P')
    oSX7:Seek('S')
    oSX7:Alia('SX5')
    oSX7:Ordem(1)
    oSX7:Chave('xFilial("SX5")+"ZZ"+M->F06_REGRA')
    oSX7:Propri('S')
    oSX7:Condic('')
    oSX7:Add()
    
    
    oSX7:Campo('F06_CODLAN')
    oSX7:Sequenc('004')
    oSX7:Regra('CDZ->CDZ_DESCR')
    oSX7:CDomin('F06_DCODL')
    oSX7:Tipo('P')
    oSX7:Seek('S')
    oSX7:Alia('CDZ')
    oSX7:Ordem(1)
    oSX7:Chave('xFilial("CDZ")+M->F06_CODLAN')
    oSX7:Propri('S')
    oSX7:Condic('')
    oSX7:Add()
    
    dbSelectArea("SX7")
    dbSetOrder(1)
    For nX:= 1 To Len(aSX7)
        If !Empty(aSX7[nX][1])
            If dbSeek(PADR(aSX7[nX,1],len(SX7->X7_CAMPO))+aSX7[nX,2]) .And. SX7->X7_PROPRI == "N"
                AADD(aClient,{SX7->X7_CAMPO,SX7->X7_SEQUENC,SX7->X7_REGRA,SX7->X7_CDOMIN,SX7->X7_TIPO,SX7->X7_SEEK,SX7->X7_ALIAS,SX7->X7_ORDEM,SX7->X7_CHAVE,SX7->X7_PROPRI,SX7->X7_CONDIC})
                RecLock("SX7",.F.)
                SX7->(dbDelete())
                SX7->(MsUnLock())
            EndIf
            If !dbSeek(PADR(aSX7[nX,1],len(SX7->X7_CAMPO))+aSX7[nX,2])
                RecLock("SX7",.T.)
                
                For nY:=1 To Len(aSX7[nX])
                    If !Empty(FieldName(FieldPos(aEstrut[nY])))
                        FieldPut(FieldPos(aEstrut[nY]),aSX7[nX,nY])
                    EndIf
                Next nY
                dbCommit()
                SX7->(MsUnLock())
                AAdd( aResumo[Len(aResumo)][8], aSX7[nX,1]+' - '+aSX7[nX,4])
                dbSelectArea("SX3")
                dbSetOrder(2)
                If MsSeek(aSX7[nX,1])
                    RecLock("SX3")
                    SX3->X3_TRIGGER := "S"
                    dbCommit()
                    SX7->(MsUnLock())
                EndIf
                dbSelectArea("SX3")
                dbSetOrder(1)
            EndIf
        EndIf
        dbSelectArea("SX7")
    Next nX
    If Len(aClient) > 0
        SX7->(dbGoTop())
        While !SX7->(Eof())
            cCampo := SX7->X7_CAMPO
            While SX7->X7_CAMPO == cCampo .And. !SX7->(Eof())
                nPos := Val(SX7->X7_SEQUENC)
                dbSkip()
            EndDo
            nPos++
            For nX := 1 To Len(aClient)
                If aClient[nX,1] == cCampo
                    aClient[nX,2] := StrZero(nPos,3)
                    nPos++
                EndIf
            Next nX
            nPos := 0
        EndDo
        For nX:= 1 To Len(aClient)
            RecLock("SX7",.T.)
            For nY:=1 To Len(aClient[nX])
                If !Empty(FieldName(FieldPos(aEstrut[nY])))
                    FieldPut(FieldPos(aEstrut[nY]),aClient[nX,nY])
                EndIf
            Next nY
            dbCommit()
            SX7->(MsUnLock())
            
            dbSelectArea("SX3")
            dbSetOrder(2)
            If MsSeek(aClient[nX,1])
                RecLock("SX3")
                SX3->X3_TRIGGER := "S"
                dbCommit()
                SX3->(MsUnLock())
            EndIf
            dbSelectArea("SX3")
            dbSetOrder(1)
            
            dbSelectArea("SX7")
            dbSetOrder(1)
            
        Next nX
    EndIf
    
Return


CLASS SXBCAT83

    Data aSXB       As Array HIDDEN
    Data cAlia      As String HIDDEN
    Data cTipo      As String HIDDEN
    Data cSeq       As String HIDDEN
    Data cColuna    As String HIDDEN
    Data cDescr     As String HIDDEN
    Data cDescrSpa  As String HIDDEN
    Data cDescriEng As String HIDDEN
    Data cContem    As String HIDDEN

    Method New()
    Method Ini()
    Method Add()
    Method SXB(Value)
    Method Alia(Value)
    Method Tipo(Value)
    Method Seq(Value)
    Method Coluna(Value)
    Method Descricao(Value)
    Method Descr(Value)
    Method DescrSpa(Value)
    Method DescriEng(Value)
    Method Contem(Value)

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc}Método New da Classe


@author
@since
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD New() Class SXBCAT83
    
    Self:Ini()
    
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} Ini()

Método que irá iniciar todas as propriedades da classe para uma nova inclusão.

@author
@since
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD Ini() Class SXBCAT83
    
    
    Self:cAlia      := ''
    Self:cTipo      := ''
    Self:cSeq       := ''
    Self:cColuna    := ''
    Self:cDescr     := ''
    Self:cDescrSpa  := ''
    Self:cDescriEng := ''
    Self:cContem    := ''
    
Return


Method SXB(Value) Class SXBCAT83
    Self:aSXB   := Value
Return

Method Alia(Value) Class SXBCAT83
    Self:cAlia   := Value
Return

Method Tipo(Value) Class SXBCAT83
    Self:cTipo   := Value
Return

Method Seq(Value) Class SXBCAT83
    Self:cSeq   := Value
Return

Method Coluna(Value) Class SXBCAT83
    Self:cColuna   := Value
Return

Method Descricao(cDescr, cDescrSpa, cDescriEng) Class SXBCAT83
    Self:cDescr       := cDescr
    Self:cDescrSpa    :=  cDescrSpa
    Self:cDescriEng    := cDescriEng
Return

Method Descr(Value) Class SXBCAT83
    Self:cDescr   := Value
Return
Method DescrSpa(Value)   Class SXBCAT83
    Self:cDescrSpa   := Value
Return
Method DescriEng(Value)   Class SXBCAT83
    Self:cDescriEng   := Value
Return
Method Contem(Value)    Class SXBCAT83
    Self:cContem   := Value
Return

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Add()

Método que adiciona novo item no array da SXB.

@author
@since
@version
/*/
//-------------------------------------------------------------------
METHOD Add() Class SXBCAT83
    
    AADD(Self:aSXB,{Self:cAlia      ,;
        Self:cTipo     ,;
        Self:cSeq   ,;
        Self:cColuna    ,;
        Self:cDescr    ,;
        Self:cDescrSpa   ,;
        Self:cDescriEng      ,;
        Self:cContem})
    
    Self:Ini()
    
Return

Function Cat83SXB(oProcess,lWizard, aResumo)
    Local aSXB      := {}
    Local aEstrut   := {}
    Local nX        := 0
    Local nY        := 0
    Local oSXB

    DEFAULT lWizard := .F.
    
    
    aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
    
    oSXB := SXBCAT83():New()
    oSXB:SXB(@aSXB)
    
    oSXB:Alia('CDZ')
    oSXB:Tipo('1')
    oSXB:Seq('01')
    oSXB:Coluna('DB')
    oSXB:Descricao('Cod.Lcto CAT83', 'Cod.Lcto CAT83', 'Cod.Lcto CAT83')
    oSXB:Contem('CDZ')
    oSXB:Add()
    
    oSXB:Alia('CDZ')
    oSXB:Tipo('2')
    oSXB:Seq('01')
    oSXB:Coluna('01')
    oSXB:Descricao('Codigo', 'Codigo', 'Codigo')
    oSXB:Add()
    
    oSXB:Alia('CDZ')
    oSXB:Tipo('3')
    oSXB:Seq('01')
    oSXB:Coluna('01')
    oSXB:Descricao('Cadastra Novo', 'Cadastra Novo', 'Cadastra Novo')
    oSXB:Contem('01')
    oSXB:Add()
    
    oSXB:Alia('CDZ')
    oSXB:Tipo('4')
    oSXB:Seq('01')
    oSXB:Coluna('01')
    oSXB:Descricao('Codigo', 'Codigo', 'Codigo')
    oSXB:Contem('CDZ_CODLAN')
    oSXB:Add()
    
    
    oSXB:Alia('CDZ')
    oSXB:Tipo('4')
    oSXB:Seq('01')
    oSXB:Coluna('02')
    oSXB:Descricao('Descricao', 'Descricao', 'Descricao')
    oSXB:Contem('CDZ_DESCR')
    oSXB:Add()
    
    
    oSXB:Alia('CDZ')
    oSXB:Tipo('4')
    oSXB:Seq('01')
    oSXB:Coluna('03')
    oSXB:Descricao('Descricao', 'Descricao', 'Descricao')
    oSXB:Contem('CDZ_DESCR')
    oSXB:Add()
    
    
    oSXB:Alia('CDZ')
    oSXB:Tipo('4')
    oSXB:Seq('02')
    oSXB:Coluna('03')
    oSXB:Descricao('Descricao', 'Descricao', 'Descricao')
    oSXB:Contem('CDZ_DESCR')
    oSXB:Add()
    
    oSXB:Alia('CDZ')
    oSXB:Tipo('4')
    oSXB:Seq('02')
    oSXB:Coluna('04')
    oSXB:Descricao('Codigo', 'Codigo', 'Codigo')
    oSXB:Contem('CDZ_DESCR')
    oSXB:Add()
    
    oSXB:Alia('CDZ')
    oSXB:Tipo('5')
    oSXB:Seq('01')
    oSXB:Contem('CDZ->CDZ_CODLAN')
    oSXB:Add()
    
    For nX := 1 To Len(aSXB)
        If !Empty(aSXB[nX][1])
            If !SXB->(dbSeek(PADR(aSXB[nX,1],Len(SXB->XB_ALIAS))+aSXB[nX,2]+aSXB[nX,3]+aSXB[nX,4]))
                RecLock("SXB",.T.)
                For nY :=1 To Len(aSXB[nX])
                    If !Empty(FieldName(FieldPos(aEstrut[nY])))
                        FieldPut(FieldPos(aEstrut[nY]),aSXB[nX,nY])
                    EndIf
                Next nY
                dbCommit()
                SXB->(MsUnLock())
                
                //      If aScan(aResumo[Len(aResumo)][10],aSXB[nX,1])==0
                //        aAdd( aResumo[Len(aResumo)][10], aSXB[nX,1]) //Atualiza informacoes para montagem do log de processamento:
                //  EndIf
            EndIf
        EndIf
    Next nX
Return(.T.)


CLASS SX5CAT83

    Data aSX5       As Array HIDDEN
    Data cFil       As String HIDDEN
    Data cTabela    As String HIDDEN
    Data cChave     As String HIDDEN
    Data cDescr     As String HIDDEN
    Data cDescrSpa  As String HIDDEN
    Data cDescriEng As String HIDDEN
    
    Method New()
    Method Ini()
    Method Add()
    Method SX5(Value)
    Method Fil(Value)
    Method Tabela(Value)
    Method Chave(Value)
    Method Descricao(Value)
    Method Descr(Value)
    Method DescrSpa(Value)
    Method DescriEng(Value)
    
ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc}Método New da Classe


@author
@since
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD New() Class SX5CAT83
    
    Self:Ini()
    
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} Ini()

Método que irá iniciar todas as propriedades da classe para uma nova inclusão.

@author
@since
@version 11.80
/*/
//-------------------------------------------------------------------
METHOD Ini() Class SX5CAT83
    
    Self:cFil       := ''
    Self:cTabela    := ''
    Self:cChave     := ''
    Self:cDescr     := ''
    Self:cDescrSpa  := ''
    Self:cDescriEng := ''
    
Return


Method SX5(Value) Class SX5CAT83
    Self:aSX5   := Value
Return

Method Fil(Value) Class SX5CAT83
    Self:cFil   := Value
Return

Method Tabela(Value) Class SX5CAT83
    Self:cTabela   := Value
Return

Method Chave(Value) Class SX5CAT83
    Self:cChave   := Value
Return

Method Descricao(cDescr, cDescrSpa, cDescriEng) Class SX5CAT83
    Self:cDescr       := cDescr
    Self:cDescrSpa    :=  cDescrSpa
    Self:cDescriEng   := cDescriEng
Return

Method Descr(Value) Class SX5CAT83
    Self:cDescr   := Value
Return
Method DescrSpa(Value)   Class SX5CAT83
    Self:cDescrSpa   := Value
Return
Method DescriEng(Value)   Class SX5CAT83
    Self:cDescriEng   := Value
Return

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Add()

Método que adiciona novo item no array da SX5.

@author
@since
@version
/*/
//-------------------------------------------------------------------
METHOD Add() Class SX5CAT83
    
    AADD(Self:aSX5,{Self:cFil      ,;
        Self:cTabela     ,;
        Self:cChave   ,;
        Self:cDescr    ,;
        Self:cDescrSpa   ,;
        Self:cDescriEng })
    
    Self:Ini()
    
Return

Function Cat83Sx5(oProcess,lWizard, aResumo)
    Local aSX5      := {}
    Local aEstrut   := {}
    Local cFilX5    := xFilial("SX5")
    Local nX        := 0
    Local nY        := 0
    Local oSX5
    DEFAULT lWizard := .F.
    
    aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
    dbSelectArea("SX5")
    dbSetOrder(1)
    
    oSX5 := SX5CAT83():New()
    oSX5:SX5(@aSX5)
    
    oSX5:Fil(cFilX5)
    oSX5:Tabela('ZZ')
    oSX5:Chave('01')
    oSX5:Descricao('Produção de produto acabado','Produção de produto acabado','Produção de produto acabado')
    oSX5:Add()
    
    oSX5:Fil(cFilX5)
    oSX5:Tabela('ZZ')
    oSX5:Chave('02')
    oSX5:Descricao('Produção de PI','Produção de PI','Produção de PI')
    oSX5:Add()
    
    oSX5:Fil(cFilX5)
    oSX5:Tabela('ZZ')
    oSX5:Chave('03')
    oSX5:Descricao('Requisição de insumo para produção','Requisição de insumo para produção','Requisição de insumo para produção')
    oSX5:Add()
    
    oSX5:Fil(cFilX5)
    oSX5:Tabela('ZZ')
    oSX5:Chave('04')
    oSX5:Descricao('Requisição de PI para produção','Requisição de PI para produção','Requisição de PI para produção')
    oSX5:Add()
    
    oSX5:Fil(cFilX5)
    oSX5:Tabela('ZZ')
    oSX5:Chave('05')
    oSX5:Descricao('Devolução de insumo para produção','Devolução de insumo para produção','Devolução de insumo para produção')
    oSX5:Add()
    
    oSX5:Fil(cFilX5)
    oSX5:Tabela('ZZ')
    oSX5:Chave('06')
    oSX5:Descricao('Devolução de PI para produção','Devolução de PI para produção','Devolução de PI para produção')
    oSX5:Add()
    
    oSX5:Fil(cFilX5)
    oSX5:Tabela('ZZ')
    oSX5:Chave('07')
    oSX5:Descricao('Requisições para Consumo Interno','Requisições para Consumo Interno','Requisições para Consumo Interno')
    oSX5:Add()
    
    oSX5:Fil(cFilX5)
    oSX5:Tabela('ZZ')
    oSX5:Chave('08')
    oSX5:Descricao('Transferência entre Produtos (Saída)','Transferência entre Produtos (Saída)','Transferência entre Produtos (Saída)')
    oSX5:Add()
    
    oSX5:Fil(cFilX5)
    oSX5:Tabela('ZZ')
    oSX5:Chave('09')
    oSX5:Descricao('Transferência entre Produtos (Entrada)','Transferência entre Produtos (Entrada)','Transferência entre Produtos (Entrada)')
    oSX5:Add()
    
    oSX5:Fil(cFilX5)
    oSX5:Tabela('ZZ')
    oSX5:Chave('10')
    oSX5:Descricao('Acerto Inventário(Para Mais)','Acerto Inventário(Para Mais)','Acerto Inventário(Para Mais)')
    oSX5:Add()
    
    oSX5:Fil(cFilX5)
    oSX5:Tabela('ZZ')
    oSX5:Chave('11')
    oSX5:Descricao('Acerto Inventário(Para Menos)','Acerto Inventário(Para Menos)','Acerto Inventário(Para Menos)')
    oSX5:Add()

    oSX5:Fil(cFilX5)
    oSX5:Tabela('00')
    oSX5:Chave('SS')
    oSX5:Descricao('Tabela de fichas Cat83','Tabela de fichas Cat83','Tabela de fichas Cat83')
    oSX5:Add()
    
    dbSelectArea("SX5")
    dbSetOrder(1)
    For nX := 1 To Len(aSX5)
        If !Empty(aSX5[nX][2])
            If !dbSeek(aSX5[nX,1]+aSX5[nX,2]+aSX5[nX,3])
                RecLock("SX5",.T.)
                For nY := 1 To Len(aSX5[nX])
                    If !Empty(FieldName(FieldPos(aEstrut[nY])))
                        FieldPut(FieldPos(aEstrut[nY]),aSX5[nX,nY])
                    EndIf
                Next nY
                dbCommit()
                SX5->(MsUnLock())
                AAdd( aResumo[Len(aResumo)][6], aSX5[nX,1])
            EndIf
        EndIf
    Next nX
Return(.T.)


Static Function Cat83Tab(oProcess, aArqUpd, lWizard, aResumo)
    
    Local lRet := .T.
    Local nX
    Local nPos
    
    DEFAULT lWizard := .F.
    
    IF !lWizard
        oProcess:IncRegua2('Compatibilizando Banco de Dados' )
    EndIF
    
    __SetX31Mode(.F.)
    For nX := 1 To Len(aArqUpd)
        If Select(aArqUpd[nx])>0
            dbSelecTArea(aArqUpd[nx])
            dbCloseArea()
        EndIf
        X31UpdTable(aArqUpd[nx])
        nPos := Len(aResumo)
        AAdd( aResumo[nPos][12], {aArqUpd[nx], '', ''})
        If __GetX31Error()
            aResumo[nPos][12][Len(aResumo[nPos][12])][2] := "Ocorreu um erro desconhecido durante a actualização da tabela : " + aArqUpd[nx] + "Verifique a integridade do dicionário e da tabela."
            aResumo[nPos][12][Len(aResumo[nPos][12])][3] := __GetX31Trace()
            Return( .F. )
        Else
            aResumo[nPos][12][Len(aResumo[nPos][12])][2] := "Tabela Atualizada com sucesso!"
        EndIf
    Next nX
    
    aArqUpd := {}
    
Return( lRet )


Static Function FISShowLog( oProcess, aResumo, lWizard )
    
    Local cTxt      := ''
    Local cFileLog  := ''
    Local cTxtIntro := ''
    Local cFile     := ''
    Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
    Local nX        := 0
    Local nY        := 0
    Local oDlgLog   := NIL
    Local oMemo     := NIL
    DEFAULT lWizard := .F.
    
    IF !lWizard
        oProcess:SetRegua1(Len(aResumo))
    EndIF
    
    For nX := 1 To Len(aResumo)
        IF !lWizard
            oProcess:IncRegua1( 'LOG -> Empresa: ' + aResumo[nX][1][1]  )
        EndIf
        cTxt += Replicate('=',40) + CHR(13) + CHR(10)
        cTxt += "Atualização: Empresa " + aResumo[nX][1][1] + CHR(13) + CHR(10)
        cTxt += Replicate('=',40) + CHR(13) + CHR(10)
        cTxt += CHR(13) + CHR(10)
        
        IF !lWizard
            oProcess:SetRegua2(Len(aResumo[nX]))
            oProcess:IncRegua2( 'Atualizações: Grupo de perguntas (SX1)' )
        EndIF
        
        cTxt += CHR(13) + CHR(10)
        cTxt += "Atualizações: Grupo de perguntas (SX1) - Novas Perguntas Criadas:" + CHR(13) + CHR(10)
        cTxt += Replicate('-',40) + CHR(13) + CHR(10)
        If Len(aResumo[nX][2]) > 0
            For nY := 1 To Len(aResumo[nX][2])
                cTxt += Iif(!Empty(aResumo[nX][2][nY]),AllTrim(aResumo[nX][2][nY]) + CHR(13) + CHR(10),"")
            Next
        Else
            cTxt += "NENHUMA ATUALIZAÇÃO REALIZADA" + CHR(13) + CHR(10)
        EndIf
        
        IF !lWizard
            oProcess:IncRegua2( 'Atualizações: Tabelas do Sistema (SX2)' )
        EndIF
        cTxt += CHR(13) + CHR(10)
        cTxt += "Atualizações: Tabelas do Sistema (SX2) - Novas Tabelas:" + CHR(13) + CHR(10)
        cTxt += Replicate('-',40) + CHR(13) + CHR(10)
        If Len(aResumo[nX][3]) > 0
            For nY := 1 To Len(aResumo[nX][3])
                cTxt += Iif(!Empty(aResumo[nX][3][nY]),AllTrim(aResumo[nX][3][nY]) + CHR(13) + CHR(10),"")
            Next
        Else
            cTxt += "NENHUMA ATUALIZAÇÃO REALIZADA" + CHR(13) + CHR(10)
        EndIf
        
        IF !lWizard
            oProcess:IncRegua2( 'Atualizações: Dicionário de Campos (SX3)' )
        EndIF
        cTxt += CHR(13) + CHR(10)
        cTxt += "Atualizações: Dicionário de Campos (SX3) - Campos Criados/Atualizados:" + CHR(13) + CHR(10)
        cTxt += Replicate('-',40) + CHR(13) + CHR(10)
        If Len(aResumo[nX][4]) > 0
            For nY := 1 To Len(aResumo[nX][4])
                cTxt += Iif(!Empty(aResumo[nX][4][nY]),AllTrim(aResumo[nX][4][nY]) + CHR(13) + CHR(10),"")
            Next
        Else
            cTxt += "NENHUMA ATUALIZAÇÃO REALIZADA" + CHR(13) + CHR(10)
        EndIf
        
        IF !lWizard
            oProcess:IncRegua2( 'Atualizações: Indíces do Sistema (SIX)' )
        EndIF
        cTxt += CHR(13) + CHR(10)
        cTxt += "Atualizações: Indíces do Sistema (SIX) - Novos Indíces Criados:" + CHR(13) + CHR(10)
        cTxt += Replicate('-',40) + CHR(13) + CHR(10)
        If Len(aResumo[nX][5]) > 0
            For nY := 1 To Len(aResumo[nX][5])
                cTxt += Iif(!Empty(aResumo[nX][5][nY]),AllTrim(aResumo[nX][5][nY]) + CHR(13) + CHR(10),"")
            Next
        Else
            cTxt += "NENHUMA ATUALIZAÇÃO REALIZADA" + CHR(13) + CHR(10)
        EndIf
        
        IF !lWizard
            oProcess:IncRegua2( 'Atualizações:  Tabelas Genéricas (SX5)' )
        EndIF
        cTxt += CHR(13) + CHR(10)
        cTxt += "Atualizações:  Tabelas Genéricas (SX5) - Novos Tabelas Criadas:" + CHR(13) + CHR(10)
        cTxt += Replicate('-',40) + CHR(13) + CHR(10)
        If Len(aResumo[nX][6]) > 0
            For nY := 1 To Len(aResumo[nX][6])
                cTxt += Iif(!Empty(aResumo[nX][6][nY]),AllTrim(aResumo[nX][6][nY]) + CHR(13) + CHR(10),"")
            Next
        Else
            cTxt += "NENHUMA ATUALIZAÇÃO REALIZADA" + CHR(13) + CHR(10)
        EndIf
        
        IF !lWizard
            oProcess:IncRegua2( 'Atualizações: Parâmetros (SX6)' )
        EndIF
        cTxt += CHR(13) + CHR(10)
        cTxt += "Atualizações: Parâmetros (SX6) - Novos Parâmetros Criados:" + CHR(13) + CHR(10)
        cTxt += Replicate('-',40) + CHR(13) + CHR(10)
        If Len(aResumo[nX][7]) > 0
            For nY := 1 To Len(aResumo[nX][7])
                cTxt += Iif(!Empty(aResumo[nX][7][nY]),AllTrim(aResumo[nX][7][nY]) + CHR(13) + CHR(10),"")
            Next
        Else
            cTxt += "NENHUMA ATUALIZAÇÃO REALIZADA" + CHR(13) + CHR(10)
        EndIf
        
        IF !lWizard
            oProcess:IncRegua2( 'Atualizações: Gatilhos (SX7)' )
        EndIF
        cTxt += CHR(13) + CHR(10)
        cTxt += "Atualizações: Gatilhos (SX7) - Novos Gatilhos Criados:" + CHR(13) + CHR(10)
        cTxt += Replicate('-',40) + CHR(13) + CHR(10)
        If Len(aResumo[nX][8]) > 0
            For nY := 1 To Len(aResumo[nX][8])
                cTxt += Iif(!Empty(aResumo[nX][8][nY]),AllTrim(aResumo[nX][8][nY]) + CHR(13) + CHR(10),"")
            Next
        Else
            cTxt += "NENHUMA ATUALIZAÇÃO REALIZADA" + CHR(13) + CHR(10)
        EndIf
        
        IF !lWizard
            oProcess:IncRegua2( 'Atualizações: Folders (Pastas) (SXA)' )
        EndIF
        cTxt += CHR(13) + CHR(10)
        cTxt += "Atualizações: Folders (Pastas) (SXA) - Novas Pastas Criadas:" + CHR(13) + CHR(10)
        cTxt += Replicate('-',40) + CHR(13) + CHR(10)
        If Len(aResumo[nX][9]) > 0
            For nY := 1 To Len(aResumo[nX][9])
                cTxt += Iif(!Empty(aResumo[nX][9][nY]),AllTrim(aResumo[nX][9][nY]) + CHR(13) + CHR(10),"")
            Next
        Else
            cTxt += "NENHUMA ATUALIZAÇÃO REALIZADA" + CHR(13) + CHR(10)
        EndIf
        
        IF !lWizard
            oProcess:IncRegua2( 'Atualizações: Consultas Padrões (SXB)' )
        EndIF
        cTxt += CHR(13) + CHR(10)
        cTxt += "Atualizações: Consultas Padrões (SXB) - Novas Consultas Criadas:" + CHR(13) + CHR(10)
        cTxt += Replicate('-',40) + CHR(13) + CHR(10)
        If Len(aResumo[nX][10]) > 0
            For nY := 1 To Len(aResumo[nX][10])
                cTxt += Iif(!Empty(aResumo[nX][10][nY]),AllTrim(aResumo[nX][10][nY]) + CHR(13) + CHR(10),"")
            Next
        Else
            cTxt += "NENHUMA ATUALIZAÇÃO REALIZADA" + CHR(13) + CHR(10)
        EndIf
        
        IF !lWizard
            oProcess:IncRegua2( 'Atualizações: Grupo de Campos (SXG)' )
        EndIF
        cTxt += CHR(13) + CHR(10)
        cTxt += "Atualizações: Grupo de Campos (SXG) - Novos Grupos Criados:" + CHR(13) + CHR(10)
        cTxt += Replicate('-',40) + CHR(13) + CHR(10)
        If Len(aResumo[nX][11]) > 0
            For nY := 1 To Len(aResumo[nX][11])
                cTxt += Iif(!Empty(aResumo[nX][11][nY]),AllTrim(aResumo[nX][11][nY]) + CHR(13) + CHR(10),"")
            Next
        Else
            cTxt += "NENHUMA ATUALIZAÇÃO REALIZADA" + CHR(13) + CHR(10)
        EndIf
        
        IF !lWizard
            oProcess:IncRegua2( 'Atualizações: Banco de Dados' )
        EndIF
        cTxt += CHR(13) + CHR(10)
        cTxt += "Atualizações: Banco de Dados" + CHR(13) + CHR(10)
        cTxt += Replicate('-',40) + CHR(13) + CHR(10)
        If Len(aResumo[nX][12]) > 0
            For nY := 1 To Len(aResumo[nX][12])
                cTxt += Iif(!Empty(aResumo[nX][12][nY][1]),AllTrim(aResumo[nX][12][nY][1]) + CHR(13) + CHR(10),"")
                cTxt += Iif(!Empty(aResumo[nX][12][nY][2]),AllTrim(aResumo[nX][12][nY][2]) + CHR(13) + CHR(10),"")
                cTxt += Iif(!Empty(aResumo[nX][12][nY][3]),AllTrim(aResumo[nX][12][nY][3]) + CHR(13) + CHR(10),"")
            Next
        Else
            cTxt += "NENHUMA ATUALIZAÇÃO REALIZADA" + CHR(13) + CHR(10)
        EndIf
        cTxt += CHR(13) + CHR(10)
        
        //mostrando o arquivo por empresa
        If !Empty(cTxt) .and. len(cTxt) >= 512000 //nao pode ser maior que um mega, alterado para 512000 para evitar chegar em  1024000
            cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTxt)
            
            IF !lWizard
                cTxtIntro += "<table width='100%' border=2 cellpadding='15' cellspacing='5'>"
                cTxtIntro += "<tr>"
                cTxtIntro += "<td align='center'>"
                cTxtIntro += "<font face='Tahoma' size='+2'><b>LOG DAS ATUALIZAÇÕES</b></font>"
                cTxtIntro += "</td>"
                cTxtIntro += "</tr>"
                cTxtIntro += "<tr>"
                cTxtIntro += "<td>teste"
                cTxtIntro += "<br><br><br><br><br><br><br><br><br>"
                cTxtIntro += "<br><br><br><br><br><br><br><br><br>"
                cTxtIntro += "</td>"
                cTxtIntro += "</tr>"
                cTxtIntro += "</table>"
                
                DEFINE MSDIALOG oDlgLog TITLE cDescTitle FROM 00,00 TO 500,700 PIXEL
                
                TSay():New(005,005,{|| cTxtIntro },oDlgLog,,,,,,.T.,,,340,200,,,,.T.,,.T.)
                @ 045,015 GET oMemo VAR cTxt MEMO SIZE 320,150 OF oDlgLog PIXEL READONLY
                TButton():New( 220,180, '&Salvar...', oDlgLog,{|| cFile := cGetFile(cMask,""), If(cFile="", .T., MemoWrite(cFile,cTxt)) },075,015,,,,.T.,,,,,,)
                TButton():New( 220,270, '&Ok', oDlgLog,{|| RpcClearEnv(), oDlgLog:End()},075,015,,,,.T.,,,,,,)
                
                ACTIVATE MSDIALOG oDlgLog CENTERED
            EndIF
            cTxt := ""
        EndIf
    Next nX
    
    //mostrando o arquivo por empresa
    If !Empty(cTxt)
        cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTxt)
        
        IF !lWizard
            cTxtIntro += "<table width='100%' border=2 cellpadding='15' cellspacing='5'>"
            cTxtIntro += "<tr>"
            cTxtIntro += "<td align='center'>"
            cTxtIntro += "<font face='Tahoma' size='+2'><b>LOG DAS ATUALIZAÇÕES</b></font>"
            cTxtIntro += "</td>"
            cTxtIntro += "</tr>"
            cTxtIntro += "<tr>"
            cTxtIntro += "<td>teste"
            cTxtIntro += "<br><br><br><br><br><br><br><br><br>"
            cTxtIntro += "<br><br><br><br><br><br><br><br><br>"
            cTxtIntro += "</td>"
            cTxtIntro += "</tr>"
            cTxtIntro += "</table>"
            
            DEFINE MSDIALOG oDlgLog TITLE cDescTitle FROM 00,00 TO 500,700 PIXEL
            
            TSay():New(005,005,{|| cTxtIntro },oDlgLog,,,,,,.T.,,,340,200,,,,.T.,,.T.)
            @ 045,015 GET oMemo VAR cTxt MEMO SIZE 320,150 OF oDlgLog PIXEL READONLY
            TButton():New( 220,180, '&Salvar...', oDlgLog,{|| cFile := cGetFile(cMask,""), If(cFile="", .T., MemoWrite(cFile,cTxt)) },075,015,,,,.T.,,,,,,)
            TButton():New( 220,270, '&Ok', oDlgLog,{|| RpcClearEnv(), oDlgLog:End()},075,015,,,,.T.,,,,,,)
            
            ACTIVATE MSDIALOG oDlgLog CENTERED
        EndIF
    EndIf
    
Return (cTxt)


/*
Efetua a abertura do SM0 exclusivo  
*/
Static Function MyOpenSM0Ex(lOpen)

Local nLoop := 0

For nLoop := 1 To 20
    If Empty( Select( "SM0" ) )
    	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. )
        lOpen := .T.
        dbSetIndex("SIGAMAT.IND")
        Exit
    EndIf
    
    Sleep( 500 )
Next nLoop

If !lOpen
    MsgStop("Nao foi possivel a abertura da tabela de empresas de forma exclusiva!","Atencao!")
EndIf
Return( lOpen )



