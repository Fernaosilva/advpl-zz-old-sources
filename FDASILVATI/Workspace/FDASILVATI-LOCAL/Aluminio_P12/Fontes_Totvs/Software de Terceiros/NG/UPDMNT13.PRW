#INCLUDE "Protheus.ch"
#INCLUDE "UPDNGCH.CH"

#DEFINE	_ENTER	Chr(13)+Chr(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUPDMNT13  บAutor  ณWagner S. de Lacerdaบ Data ณ  27/10/2010 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza o campo TRX_REPON (Responsavel da Multa), para    บฑฑ
ฑฑบ          ณ ser editavel, semelhante ao campo TSH_RESPON.              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบTabelas   ณ TRX -> Cadastro de Multas                                  บฑฑ
ฑฑบ          ณ TSH -> Cadastro Infracao de Transito                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAMNT (Melhoria - Nao Obrigatorio)                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UPDMNT13()

	Local cModulo := "MNT"
	Local bPrepar := {|| fMNT13INI()}
	Local nVersao := 01
	Local bFinish := {|| fMNT13FIM()}
	Local bVerEmp := {|| fMNT13PRE()}
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณfMNT13INI บAutor  ณWagner S. de Lacerdaบ Data ณ  27/10/2010 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza o campo TRX_REPON.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ UPDMNT13                                                   บฑฑ
ฑฑฬออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL            บฑฑ
ฑฑฬออออออออออออัออออออออออออัอออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบProgramador ณ   Data     ณ Descricao                                   บฑฑ
ฑฑฬออออออออออออุออออออออออออุอออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ            ณ xx/xx/xxxx ณ                                             บฑฑ
ฑฑศออออออออออออฯออออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fMNT13INI()

Local aPreenche

//ษออออออออออออออออออออออป
//บ Alteracao de SX2     บ
//ศออออออออออออออออออออออผ
aSX2 := {}
aAdd(aSX2,{"TRX"})

//ษออออออออออออออออออออออป
//บ Alteracao de SX3     บ
//ศออออออออออออออออออออออผ

//Busca os dados da TSH (TSH_REPON)
dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("TSH_RESPON")
	aPreenche := {}
	aAdd(aPreenche, SX3->X3_CBOX)
	aAdd(aPreenche, SX3->X3_CBOXSPA)
	aAdd(aPreenche, SX3->X3_CBOXENG)
	
	aSx3Alter := {}
	aAdd(aSx3Alter,{"TRX","TRX_REPON","X3_TAMANHO",1})
	aAdd(aSx3Alter,{"TRX","TRX_REPON","X3_VISUAL" ,"A"})
	aAdd(aSx3Alter,{"TRX","TRX_REPON","X3_CONTEXT","R"})
	aAdd(aSx3Alter,{"TRX","TRX_REPON","X3_RELACAO","If(INCLUI,' ',TRX->TRX_REPON)"})
	aAdd(aSx3Alter,{"TRX","TRX_REPON","X3_CBOX"   ,aPreenche[1]})
	aAdd(aSx3Alter,{"TRX","TRX_REPON","X3_CBOXSPA",aPreenche[2]})
	aAdd(aSx3Alter,{"TRX","TRX_REPON","X3_CBOXENG",aPreenche[3]})
EndIf
   
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณfMNT13FIM บAutor  ณWagner S. de Lacerdaบ Data ณ  27/10/2010 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Finaliza as atualizacoes da base de dados.                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ UPDMNT13                                                   บฑฑ
ฑฑฬออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL            บฑฑ
ฑฑฬออออออออออออัออออออออออออัอออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบProgramador ณ   Data     ณ Descricao                                   บฑฑ
ฑฑฬออออออออออออุออออออออออออุอออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ            ณ xx/xx/xxxx ณ                                             บฑฑ
ฑฑศออออออออออออฯออออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fMNT13FIM()

Local cFilAtu    //Filial atual da pesquisa
Local cEmpAtu    //Empresa atual da pesquisa
Local cInfrac    //Codigo da infracao
Local cRespon    //Responsavel pela infracao
Local lExModo    //Indica o compartilhamento da filial
Local lExModoUn  //Indica o compartilhamento da unidade
Local lExModoEmp //Indica o compartilhamento da empresa
Local nSet       //Incrementa a regua

dbSelectArea("TRX")
dbSetOrder(1)
dbGoTop()
NGTotalMeter(RecCount())
NGSetMeter(0)
nSet := 1

While !Eof()
	
	NGSetMeter(nSet)
	
	cEmpAtu    := cEmpAnt
	lExModo    := If( NGRETX2CP("TSH",cEmpAtu,"X2_MODO") == "E",.T.,.F. )
	lExModoUn  := If( NGRETX2CP("TSH",cEmpAtu,"X2_MODOUN") == "E",.T.,.F. )
	lExModoEmp := If( NGRETX2CP("TSH",cEmpAtu,"X2_MODOEMP") == "E",.T.,.F. )
	
	If lExModo
		cFilAtu := TRX->TRX_FILIAL
	Else
		If lExModoUn
			cFilAtu := SubStr(cNumEmp,3,6)
		Else
			If lExModoEmp
				cFilAtu := SubStr(cNumEmp,3,3)
			Else
				cFilAtu := Space(Len(TRX->TRX_FILIAL))
			EndIf
		EndIf
	EndIf
	cFilAtu += Space( Len(SM0->M0_CODFIL) - Len(cFilAtu) )
	cInfrac := TRX->TRX_CODINF
	cRespon := " "
	
	dbSelectArea("TSH")
	dbSetOrder(1)
	If dbSeek(cFilAtu+cInfrac)
		cRespon := TSH->TSH_RESPON
	EndIf
	
	If TRX->(FieldPos("TRX_REPON")) > 0
		If Empty(TRX->TRX_REPON)
			RecLock("TRX",.F.)
			TRX->TRX_REPON := cRespon
			MsUnlock("TRX")
		EndIf
	EndIf
	
	nSet++
	
	dbSelectArea("TRX")
	dbSkip()
End

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณfMNT13PRE ณ Autor ณ Felipe Nathan Welter  ณ Data ณ 01/02/11  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณValidacoes antes de executar o update                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณSIGAMNT                                                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fMNT13PRE()
	Local lRet := NGUPDGFR()
	
	If lRet .And. IsInCallStack("NGCRIAUPD")
		
		If !IsInCallStack("U_UPDMNT")
			lRet := MsgYesNo(STR0745+_ENTER+; //"Este UPDATE irแ ajustar a base de dados para preencher o campo"
						STR0746+_ENTER+_ENTER+; //"TRX_REPON com o responsแvel pela infra็ใo."
						STR0747,STR0748) //"Confirmar?"###"Aten็ใo"
			If !lRet
				NGUpdObserv("Processo cancelado pelo usuแrio.",.F.)
			EndIf
		EndIf
		
	EndIf
	
Return lRet

