#INCLUDE "PROTHEUS.CH"     
#INCLUDE "DLGA320.CH"

//----------------------------------------------------------
// Embarques
/*/{Protheus.doc}
Embarques para conferencia

@author  Alexsander Burigo Corrêa
@version P12
@Since   01/07/12
@version 1.0
@obs     Embarques para conferencia

/*/
//----------------------------------------------------------
Function DLGA320()
AjustaSX3()
AjustaSX1()
Return WMSA320()

//Ajusta o campo de descrição do produto dos Itens de Recebimento.
Static Function AjustaSX3()
Local aAreaSX3 := SX3->(GetArea())
	SX3->(DbSetOrder(2))
	If SX3->(MsSeek("DCY_DPROD"))
		RecLock("SX3",.F.)
		SX3->X3_RELACAO := "RetField('SB1',1,xFilial('SB1')+DCY->DCY_PROD,'SB1->B1_DESC')"
		SX3->X3_INIBRW  := "Posicione('SB1',1,xFilial('SB1')+DCY->DCY_PROD,'B1_DESC')"
		MsUnlock()
	EndIf
	If SX3->(MsSeek("DCW_SITEMB"))
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'Pertence("1234567")'
		SX3->X3_CBOX  := '1=Nao Iniciado;2=Vol.Andamento;3=Vol.Confer.;4=Vol.Confer.c/Diverg.;5=Prod.Andamento;6=Prod.Confer.;7=Prod.Confer.c/Diverg.'
		MsUnlock()
	EndIf
	RestArea(aAreaSX3)
Return Nil

Static Function AjustaSX1()
Local aAreaSX1 := SX1->(GetArea())
	SX1->(dbSetOrder(1))
	If !SX1->(dbSeek("WMSA320"))
		PutSx1('WMSA320','01','Embarque De?'        ,'','','MV_CH0','C',6,0,0,'G',''          ,'','','','MV_PAR01',''              ,'','',''        ,''               ,'','',''               ,'','',''           ,'','','','','',/*aHelpPor01*/,/*aHelpEng01*/,/*aHelpEsp01*/)
		PutSx1('WMSA320','02','Embarque Ate?'       ,'','','MV_CH0','C',6,0,0,'G','NaoVazio()','','','','MV_PAR02',''              ,'','','ZZZZZZ'  ,''               ,'','',''               ,'','',''           ,'','','','','',/*aHelpPor01*/,/*aHelpEng01*/,/*aHelpEsp01*/)
		PutSx1('WMSA320','03','Data De'             ,'','','MV_CH0','D',8,0,0,'G','NaoVazio()','','','','MV_PAR03',''              ,'','','20010101',''               ,'','',''               ,'','',''           ,'','','','','',/*aHelpPor01*/,/*aHelpEng01*/,/*aHelpEsp01*/)
		PutSx1('WMSA320','04','Data Ate'            ,'','','MV_CH0','D',8,0,0,'G','NaoVazio()','','','','MV_PAR04',''              ,'','','20490101',''               ,'','',''               ,'','',''           ,'','','','','',/*aHelpPor01*/,/*aHelpEng01*/,/*aHelpEsp01*/)
		PutSx1('WMSA320','05','Atualiza Autom. Tela','','','MV_CH0','N',1,0,1,'C',''          ,'','','','MV_PAR05','Refresh 1o Reg','','',''        ,'Refresh Ult.Reg','','','Refresh Mesmo R','','','Sem Refresh','','','','','',/*aHelpPor01*/,/*aHelpEng01*/,/*aHelpEsp01*/)
	EndIf
	RestArea(aAreaSX1)
Return Nil
	