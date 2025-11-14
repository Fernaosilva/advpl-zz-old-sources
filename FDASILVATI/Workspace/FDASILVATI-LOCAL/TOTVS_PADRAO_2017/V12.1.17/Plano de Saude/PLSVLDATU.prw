#include "protheus.ch"   
  
//---------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSVLDATU
Validação dos pacotes aplicados pelas squads Prestadores e Beneficiários do PLS

@author     Rodrigo Morgon
@since      29/08/2017
@version    P12
/*/
//---------------------------------------------------------------------------------------
function PLSVLDATU()
    
    //Recupera dados dos pacotes aplicados pelas squads de beneficiários e prestadores
    InfoVersao(plsAtuBenf(),plsAtuPrst())
	
return


//---------------------------------------------------------------------------------------
/*/{Protheus.doc} InfoVersao
Exibe tela contendo as informações dos pacotes aplicados gerados pelas squads beneficiários e prestadores

@author     Rodrigo Morgon
@since      29/08/2017
@version    P12
/*/
//---------------------------------------------------------------------------------------
static function InfoVersao(aRetBenf,aRetPrst)
    
    Local oBrw := Nil
    Local oBrw2 := Nil
    
    default aRetBenf := {}
    default aRetPrst := {}
    
    DEFINE MSDIALOG oDlg FROM 0,0 TO 370,660 PIXEL TITLE "PLS Valida Atualização"
    
    //------------- Browse Beneficiários ---------------------
    oBrw := TCBrowse():New( 035 , 01, 160,147 ,,;
                    {"Beneficiários","Aplicada"},{50,20},;
                    oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
    
    oBrw:SetArray(aRetBenf)
    oBrw:bLine := {||{ aRetBenf[oBrw:nAt][1],aRetBenf[oBrw:nAt][2] }}
    //--------------------------------------------------------
    
    //------------- Browse Prestadores -----------------------
    oBrw2 := TCBrowse():New( 035 , 170, 160,147 ,,;
                    {"Prestadores","Aplicada"},{50,20},;
                    oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
    
    oBrw2:SetArray(aRetPrst)
    oBrw2:bLine := {||{ aRetPrst[oBrw2:nAt][1],aRetPrst[oBrw2:nAt][2] }}
    
    //--------------------------------------------------------
    
    ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnChoiceBar(oDlg,{ || oDlg:End() },{ || oDlg:End() },.F.)

return