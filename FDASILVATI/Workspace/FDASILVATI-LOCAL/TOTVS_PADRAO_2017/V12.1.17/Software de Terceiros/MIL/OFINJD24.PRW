////////////////
// versao 004 //
////////////////

#include 'protheus.ch'
#include "OFINJD24.ch"

/*/{Protheus.doc} OFINJD24
    Tela para acompanhamento das rotinas do DPM

    @author Vinicius Gati
    @since  17/07/2015
/*/
Function OFINJD24()
    Private dlgPrinc, grpRotinas, grpLog, oSay1, oGet2, oSay3, oGet4, oCbxAno, oCbxMes
    Private lstRotinas, lstLogs
    Private oArHlp     := DMS_ArrayHelper():New()
    Private aAnos      := { '2014','2015','2016','2017','2018','2019','2020' }
    Private aMeses     := { '01', '02', '03', '04', '05', '06', '07', '08', '09', '10', '11', '12' }
    Private aLogs      := {}
    Private oDpm       := DMS_DPM():New()
    Private aRotinas   := oDpm:getRotinasProcesso()
    Private lDlgAtivo  := .F.
    Private oVerde     := LoadBitmap( GetResources() , "BR_VERDE"    )  // Operacao Normal
    Private oVerm      := LoadBitmap( GetResources() , "BR_VERMELHO" )  // Operacao com problema detectado
    Private oAmarel    := LoadBitmap( GetResources() , "BR_AMARELO"  )
    Private cAno       := STR(YEAR(dDataBase))
    Private cMes       := STRZERO(MONTH(dDataBase), 2)
    Private aCache     := {}
    Private cErrMsg    := ""

    dlgPrinc := MSDIALOG():Create()
    dlgPrinc:cName     := "dlgPrinc"
    dlgPrinc:cCaption  := STR0001 // "Status processamentos DPM"
    dlgPrinc:nLeft     := 0
    dlgPrinc:nTop      := 0
    dlgPrinc:nWidth    := 880
    dlgPrinc:nHeight   := 605
    dlgPrinc:lShowHint := .F.
    dlgPrinc:lCentered := .F.

    oSay1 := TSAY():Create(dlgPrinc)
    oSay1:cName        := "oSay1"
    oSay1:cCaption     := "Ano"
    oSay1:nLeft        := 20
    oSay1:nTop         := 20
    oSay1:nWidth       := 20
    oSay1:nHeight      := 17
    oSay1:lShowHint    := .F.
    oSay1:lReadOnly    := .F.
    oSay1:Align        := 0

    oSay3 := TSAY():Create(dlgPrinc)
    oSay3:cName        := "oSay3"
    oSay3:cCaption     := "Mes"
    oSay3:nLeft        := 120
    oSay3:nTop         := 20
    oSay3:nWidth       := 65
    oSay3:nHeight      := 17
    oSay3:lShowHint    := .F.
    oSay3:lReadOnly    := .F.
    oSay3:Align        := 0

    @ 9,30 MSCOMBOBOX oCbxAno VAR cAno SIZE 28,10 ITEMS aAnos  OF dlgPrinc ON CHANGE FS_DlgRefresh() PIXEL
    @ 9,75 MSCOMBOBOX oCbxMes VAR cMes SIZE 28,10 ITEMS aMeses OF dlgPrinc ON CHANGE FS_DlgRefresh() PIXEL

    grpRotinas := TGROUP():Create(dlgPrinc)
    grpRotinas:cName     := "grpRotinas"
    grpRotinas:cCaption  := STR0002 // "Rotinas"
    grpRotinas:nLeft     := 5
    grpRotinas:nTop      := 4
    grpRotinas:nWidth    := 337
    grpRotinas:nHeight   := 561
    grpRotinas:lShowHint := .F.
    grpRotinas:lReadOnly := .F.
    grpRotinas:Align     := 0
    grpRotinas:lVisibleControl := .T.

    grpLog := TGROUP():Create(dlgPrinc)
    grpLog:cName     := "GrpLog"
    grpLog:cCaption  := STR0003 // "Log"
    grpLog:nLeft     := 347
    grpLog:nTop      := 4
    grpLog:nWidth    := 512
    grpLog:nHeight   := 561
    grpLog:lShowHint := .F.
    grpLog:lReadOnly := .F.
    grpLog:Align     := 0
    grpLog:lVisibleControl := .T.

    lstRotinas := TWBrowse():New(20, 5, 165, 260,,,,dlgPrinc,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
    lstRotinas:AddColumn( TCColumn():New( STR0005 , { || aRotinas[lstRotinas:nAt]:GetValue('VQL_AGROUP') },,,,"LEFT", 50,.F.,.F.,,,,.F.,) ) //"Rotina"
    lstRotinas:AddColumn( TCColumn():New( ""      , { || ""                                              },,,,"LEFT", 20,.F.,.F.,,,,.F.,) ) //"Status"
    lstRotinas:bChange := { || FS_chgRotinas() }

    lstLogs := TWBrowse():New(10, 175, 245, 270,,,,dlgPrinc,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
    lstLogs:AddColumn( TCColumn():New( STR0007 , { || FS_StsDia( aLogs[lstLogs:nAt] )                           },,,,"LEFT",  40,.T.,.F.,,,,.F.,) ) //"Flag?"
    lstLogs:AddColumn( TCColumn():New( STR0006 , { || FS_SAFEDTOS(aLogs[lstLogs:nAt]:GetValue('VQL_DATAI', "")) },,,,"LEFT",  32,.F.,.F.,,,,.F.,) ) //"Horário Inicio"
    lstLogs:AddColumn( TCColumn():New( STR0009 , { || FS_SAFEDTOS(aLogs[lstLogs:nAt]:GetValue('VQL_DATAF', "")) },,,,"LEFT",  32,.F.,.F.,,,,.F.,) ) //"Data Final"
    lstLogs:AddColumn( TCColumn():New( STR0008 , { || aLogs[lstLogs:nAt]:GetValue('VQL_DADOS', "")              },,,,"LEFT", 150,.F.,.F.,,,,.F.,) ) //"Mensagem Término"
    
    lstRotinas:SetArray(aRotinas)
    lstRotinas:Refresh()
    lstLogs:SetArray({})
    lstLogs:Refresh()

    lDlgAtivo := .T.
    dlgPrinc:Activate()
Return


/*/{Protheus.doc} FS_DlgRefresh
    Reprocessa visual e dados dos browses (apos trocar mes e ano)

    @author Vinicius Gati
    @since  17/07/2015
/*/
Static Function FS_DlgRefresh()
    if lDlgAtivo
    	cMes := aMeses[oCbxMes:nAt]
    	cAno := aAnos[oCbxAno:nAt]

        aLogs :=  FS_GetStatus( aRotinas[lstRotinas:nAt] )
        lstLogs:SetArray(aLogs)
        lstRotinas:Refresh()
        lstLogs:Refresh()
    EndIf
Return

/*/{Protheus.doc} FS_chgRotinas
    Reprocessa visual e dados dos browses (rotina do browse)    
    @author Vinicius Gati
    @since  17/07/2015
/*/
Static Function FS_chgRotinas()
    if lDlgAtivo
        FS_DlgRefresh()
    EndIf
Return

/*/{Protheus.doc} FS_StsDia
    Retorna uma imagem representando se rodou ou não no dia X

    @author Vinicius Gati
    @since  17/07/2015
/*/
Static Function FS_StsDia(oDados)
    If !EMPTY(oDados) .AND. EMPTY(oDados:GetValue('VQL_DATAF'))
        Return oVerm
    EndIf
Return oVerde

/*/{Protheus.doc} FS_GetStatus
    pega os dados das geracoes da rotina (150 ultimas)
    @author Vinicius Gati
    @since  23/07/2015
/*/
Static Function FS_GetStatus(oRotina)
    if EMPTY(oRotina:GetValue('VQL_AGROUP'))
    	return {}
    EndIf
Return oDpm:getStatus({;
            {'rotina' , oRotina:GetValue('VQL_AGROUP') },;
            {'mes'    , cMes    },;
            {'ano'    , cAno    } ;
        })
        
/*/{Protheus.doc} FS_SAFEDTOS
    Mostra data em padrao BR e nao da erro se o conteudo for em branco
    @author Vinicius Gati
    @since  23/07/2015
/*/
Static Function FS_SAFEDTOS(dData)
if VALTYPE(dData) == "D"
	return DTOC(dData)
elseIf !Empty(ddata) .AND. VALTYPE(dData) == "C"
	return DTOC(STOD(dData))
EndIf
return dData

