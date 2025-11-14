#INCLUDE "CALA01C.ch"
#include "rwmake.ch"

/*
CALA01C.PRW
Cadastramento da Ficha Tecnica dos produtos - Similaridade
Responsavel: SIGASUL/Roberto
*/

Template Function Cala01C()

cCodAtu := Left( Sb4->B4_Cod ,Tamp)
cCodSim := Space( Len(SB4->B4_Cod) )
cCOR    :="N"

CHKTEMPLATE("CAL")

@ 0,0 TO 200,500 DIALOG DCAL0011 TITLE STR0001 //"<< S I M I L A R >>"
@ 010,010 Say STR0002 //"Nova Referencia?"
@ 010,100 Get cCODSIM  Size 50,20 F3 "L42"
@ 020,010 Say STR0003 //"Copia Combinacao de Cores (S/N)?"
@ 020,100 Get cCOR     Size 30,10 Valid M->cCor$"SN"
@ 075,010 BUTTON STR0006        Size 100,20 ACTION FSimilar() //"_Confirma"
@ 075,130 BUTTON STR0007        Size 100,20 ACTION Close(DCAL0011) //"_Retornar"
ACTIVATE DIALOG DCAL0011 CENTERED
Return

Static Function FSimilar()

cCodSim := Left( cCodSim ,Tamp)
SB4->( DbSetOrder(1) )
If !Sb4->( Dbseek( xFilial('LAL') + cCodSim ) )
	MsgBox(SubStr( cUsuario,7,13) + STR0004) //", A Referencia nao foi cadastrada"
	Return
EndIf

LAL->( DbSetOrder(1) )
If LAL->( Dbseek( xFilial('LAL') + cCodSim ) )
	MsgBox(SubStr( cUsuario,7,13) + STR0005) //", A Referencia ja tem Ficha Tecnica"
	Return
EndIf

DbSelectArea("LAL")
DbSeek( xFilial( "LAL") + cCodAtu)
While !eof() .and. cCodAtu == Left(LAL_CodRef,Tamp)
	wCompon := LAL_Compon
	wCod    := LAL_Cod
	wCon1  := LAL_Con1
	wCon2  := LAL_Con2
	wCon3  := LAL_Con3
	wCon4  := LAL_Con4
	wCon5  := LAL_Con5
	wCon6  := LAL_Con6
	wCon7  := LAL_Con7
	wCon8  := LAL_Con8
	wCon9  := LAL_Con9
	wCon10 := LAL_Con10
	wCon11 := LAL_Con11
	wCon12 := LAL_Con12
	wVarCor := LAL_VarCor
	wVarTam := LAL_VarTam
	wGerTal := LAL_GerTal
	wLotPad := LAL_LotPad
	wComple := LAL_Comple
	nRec    := RecNo()
	
	RecLock("LAL",.t.)
	Replace   LAL_FILIAL  With  XFILIAL("LAL"),;
	LAL_CODREF  With CCodSim        ,;
	LAL_COMPON  With wCompon        ,;
	LAL_Cod     With wCod           ,;
	LAL_Con1    With wCon1       ,;
	LAL_Con2    With wCon2       ,;
	LAL_Con3    With wCon3      ,;
	LAL_Con4    With wCon4       ,;
	LAL_Con5   With wCon5       ,;
	LAL_Con6   With wCon6       ,;
	LAL_Con7   With wCon7      ,;
	LAL_Con8    With wCon8      ,;
	LAL_Con9    With wCon9       ,;
	LAL_Con10   With wCon10    ,;
	LAL_Con11   With wCon11    ,;
	LAL_Con12  With wCon12,;
	LAL_VarTam  With wVarTam        ,;
	LAL_VarCor  With wVarCor        ,;
	LAL_LotPad  With wLotPad        ,;
	LAL_Comple  With wComple        ,;
	LAL_GerTal  With wGerTal
	MsUnLock()
	DbGoto(nRec)
	DbSkip()
EndDo

If cCOR=="S"
	
	DbSelectArea( "LAK")
	DbSetOrder(1)
	DbSeek( xFilial("LAK") + cCodAtu )
	While !Eof() .And. LAK->LAK_Filial       ==xFilial("LAK") .And.;
		Left(LAK_CodRef,Tamp) == cCodAtu
		
		nRec    := RecNo()
		wCorCab := LAK->LAK_CorCab
		wCCoord := LAK->LAK_CCoord
		wCompon := LAK->LAK_Compon
		WMp     := LAK->LAK_Mp
		
		dbSelectArea("SB1")
		dbSetorder(1)
		dbSeek(xFilial("SB1")+cCodSim+Alltrim(wCorCab),.T.)
		If ! Eof() .And. SB1->B1_Filial==xFilial("SB1") .And.;
			SubStr(SB1->B1_Cod,1,10) ==cCodSim+Alltrim(wCorCab)
			
			RecLock("LAK",.t.)
			Replace LAK_Filial With xFilial("LAK"),;
			LAK_CodRef With cCodSim ,;
			LAK_CorCab With wCorCab ,;
			LAK_CCoord With wCCoord ,;
			LAK_Compon With wCompon,;
			LAK_MP     With wMp
			MsUnLock()
		Endif
		dbSelectArea("LAK")
		DbGoto(nRec)
		DbSkip()
	End
Endif


DbSelectArea("SB4")
Close(DCAL0011)
Return
