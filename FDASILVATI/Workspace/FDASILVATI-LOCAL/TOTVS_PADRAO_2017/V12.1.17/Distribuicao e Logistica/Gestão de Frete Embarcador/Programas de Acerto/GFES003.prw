#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"


//-------------------------------------------------------------------
/*/{Protheus.doc} GFES003
Garação de arquivo .txt de ocorrencia para testes importação EDI


@author Ana Claudia da Silva
@since 07/10/13
@version 1.0
/*/
//-------------------------------------------------------------------
User Function GFES003()

    Local oBrowse

    Private cAliGWU

    oBrowse := FWMBrowse():New()
    oBrowse:SetAlias("GWD") // Alias da tabela utilizada
    oBrowse:SetMenuDef("GFES003") // Nome do fonte onde esta a função MenuDef
    oBrowse:SetDescription("Registrar Ocorrência") //"Registrar Ocorrência"

    oBrowse:AddLegend("GWD_SIT=='1'", "BLUE", "Pendente" ) //"Pendente"
    oBrowse:AddLegend("GWD_SIT=='2'", "GREEN" , "Aprovada" ) //"Aprovada"
    oBrowse:AddLegend("GWD_SIT=='3'", "RED"   , "Reprovada") //"Reprovada"

    oBrowse:Activate()

    If !Empty(Select(cAliGWU))
        GFEDelTab(cAliGWU)
    EndIf

Return Nil

//-------------------------------------------------------------------//
//-------------------------Funcao MenuDEF----------------------------//
//-------------------------------------------------------------------//
Static Function MenuDef()
    Local aRotina := {}

    ADD OPTION aRotina TITLE "Gerar .TXT" ACTION "GFES03TXT()"   OPERATION 11  ACCESS 0

Return aRotina

//-------------------------------------------------------------------//
//-------------------------Funcao ModelDEF---------------------------//
//-------------------------------------------------------------------//
Static Function ModelDef()

    Local oModel
    oModel := MPFormModel():New("GFES003", , , , )

Return oModel

//-------------------------------------------------------------------//
//-------------------------Funcao ViewDef----------------------------//
//-------------------------------------------------------------------//
Static Function ViewDef()

    GFEA032()

Return //oViewOco

//-------------------------------------------------------------------
/*/{Protheus.doc} GFES03TXT
Montagem de arquivo .txt com base nos parametros do fonte GFES003

GWD - Ocorrências
GWL - Doc Cargas X Ocorrências

@author Ana Claudia da Silva
@since 03/10/13
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFES03TXT()

Local nH
Local cNmRem
Local cNmDest
Local cCdTrp
Local cNmTrp
Local cDataD
Local cDataM
Local cDataA
Local cNrOco
Local cFile
Private cNomeArq

    If Pergunte("GFEA117",.T.)

        dbSelectArea("GWL")
        dbSetOrder(1)
        If dbSeek(xFilial("GWL")+GWD->GWD_NROCO)

            dbSelectArea("GWD")
            GWD->( dbSetOrder(1) )
            dbSeek(xFilial("GWD") + GWL->GWL_NROCO)


            dbSelectArea("GW1")
            dbSetOrder(1)
            If dbSeek(GWL->GWL_FILDC + GWL->GWL_TPDC + GWL->GWL_EMITDC + GWL->GWL_SERDC + GWL->GWL_NRDC)


                cNrOco    := GWD->GWD_NROCO
                cCdTrp    := POSICIONE("GU3",1,xFilial("GU3")+GWD ->GWD_CDTRP,"GU3_IDFED")
                cNmTrp    := POSICIONE("GU3",1,xFilial("GU3")+GWD ->GWD_CDTRP,"GU3_NMEMIT")
                cDsOcor   := POSICIONE("GU5",1,xFilial("GU5")+GWD ->GWD_CDTIPO,"GU5_DESC")
                cdata     := DTOC(GWD->GWD_DTOCOR)
                chrmn     := strtran(GWD->GWD_HROCOR, ":", "")
                cDataD    := SUBSTR(cdata,1,2)
                cDataM    := SUBSTR(cdata,4,2)
                cDataA    := SUBSTR(cdata,9,2)
                cDataA1   := SUBSTR(cdata,7,4)
                cTpOco1   := val(GWD->GWD_CDTIPO)
                cTpOco    := STRZERO(cTpOco1, 2, 0)
                cMtOco1   := val(GWD->GWD_CDMOT)
                cMtOco    := STRZERO(cMtOco1, 2, 0)

                cCdEmit   := POSICIONE("GU3",1,xFilial("GU3")+GWL->GWL_EMITDC,"GU3_IDFED")
                cNmEmit   := POSICIONE("GU3",1,xFilial("GU3")+GWL->GWL_EMITDC,"GU3_NMEMIT")
                cSrNf     := GWL->GWL_SERDC
                cNrNf     := GWL->GWL_NRDC

                cNmRem    := POSICIONE("GU3",1,xFilial("GU3")+GW1->GW1_CDREM ,"GU3_NMEMIT")
                cNmDest   := POSICIONE("GU3",1,xFilial("GU3")+GW1->GW1_CDDEST,"GU3_NMEMIT")

                cDiretorio  := AllTrim(MV_PAR04)
                cFile := cDiretorio + "\"+ "Ocor"+AllTrim(cNrOco)+".TXT"

                nH := fCreate(cFile)
                If nH == -1
                   MsgStop("Falha ao criar arquivo - erro "+str(ferror()))
                   Return
                Endif

                fWrite(nH,"000" + PADR( cNmRem, 35 )+ PADR( cNmDest, 35 )+ PADR( cDataD, 2 )+ PADR( cDataM, 2 )+ PADR( cDataA, 2 )+ PADR( chrmn, 4 ) + "OCO" + PADR( cDataD, 2 )+ PADR( cDataM, 2 )+ PADR( chrmn, 4 ) + "0" + CRLF)
                fWrite(nH,"340" + "OCORR" + PADR( cDataD, 2 )+ PADR( cDataM, 2 )+ PADR( chrmn, 4 )+ "0" + CRLF )
                fWrite(nH,"341" + PADR( cCdTrp, 14 )+ PADR( cNmTrp, 40 ) + CRLF )
                fWrite(nH,"342" + PADR( cCdEmit, 14 )+ PADR( cSrNf, 3 )+ PADR( cNrNf, 8 )+ PADR( cMtOco, 2 )+ PADR( cDataD, 2 )+ PADR( cDataM, 2 )+ PADR( cDataA1, 4 )+ PADR( chrmn, 4 )+ PADR( cMtOco, 2 ) + PADR( cDsOcor, 45 ))

                fClose(nH)

                Msginfo("Arquivo criado :" + cFile)
            EndIf
        EndIf
    Else
        Return .F.
    EndIf
Return