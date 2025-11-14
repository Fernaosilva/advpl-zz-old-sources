// ษออออออออหออออออออป
// บ Versao บ 20     บ
// ศออออออออสออออออออผ

#include "protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณORDBUSCA  บAutor  ณFabio               บ Data ณ  07/16/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime ordem de busca                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function ORDBUSCA()

Private aVO2NOSNUM := ParamIxb[01]  // aVO2NOSNUM - Todos os VO2_NOSNUM da Requisicao feita
Private nOrdbusTam := GetNewPar("MV_ORDBUST",80)

SetPrvt("cAlias , cNomRel , cGPerg , cTitulo , cDesc1 , cDesc2 , cDesc3 , aOrdem , lHabil , cTamanho , aReturn , ")
SetPrvt("titulo,cabec1,cabec2,nLastKey,wnrel,tamanho")

Private aVetCampos := {}

cAlias := "VO3"
cNomRel:= "ORDBUSCA"
cGPerg := ""
cTitulo:= "Ordem de Busca"
cDesc1 := "Ordem de Busca"
cDesc2 := cDesc3 := ""
aOrdem := {"Nosso Numero","Codigo do Item"}
lHabil := .f.
lServer := ( GetMv("MV_LSERVER") == "S" )

cTamanho:= "M"
nLastKey:=0

aDriver := LeDriver()
If Funname() <> "OFIOR700"
	cCompac := aDriver[1]
	cNormal := aDriver[2]
Else
	cCompac := ""
	cNormal := ""
EndIf

cDrive  := GetMv("MV_DRVORB")
cPorta  := GetMv("MV_PORORB")

cTamanho:= "M"
aReturn := {"Zebrado", 1,"Administra็ใo", 1, 2, 1, "", 1}
cNomRel := SetPrint("VO3",cNomRel,"",@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",.T.,cTamanho,,.F.)

If nlastkey == 27
	Return(Allwaystrue())
EndIf

SetDefault(aReturn,cAlias)

RptStatus({|lEnd| FS_IMPORDBUSC(@lEnd,"OFIM020",'VO3')},Titulo)

Set Printer to
Set device to Screen
If aReturn[5] == 1
	OurSpool( cNomRel )
EndIf
MS_FLUSH()

DbSelectArea("VO1")

Return(Allwaystrue())

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_IMPORDBบAutor  ณFabio               บ Data ณ  07/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime relatorio de ordem de busca para pecas requisitadas.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณOficina                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_IMPORDBUSC()

Local i        := 0
Local cQuery   := ""
Local cQAlias  := "SQLSDB"

SetPrvt("nLin , i , nTotal ")
SetPrvt("cbTxt , cbCont , cString , Li , m_Pag , wnRel , cTitulo , cabec1 , cabec2 , nomeprog , ctamanho , nCaracter ")

&& Cria Arquivo de Trabalho - LISTAGEM
aadd(aVetCampos,{ "TRB_TIPTEM" , "C" , 4 , 0 })  && TIPO DE TEMPO
aadd(aVetCampos,{ "TRB_CODITE" , "C" ,48 , 0 })  && GRUPO+CODITE+DESCR
aadd(aVetCampos,{ "TRB_LOCPAD" , "C" , 2 , 0 })  && LOCACAO
aadd(aVetCampos,{ "TRB_LOCALI" , "C" ,15 , 0 })  && LOCALIZACAO
aadd(aVetCampos,{ "TRB_QTDREQ" , "N" , 8 , 2 })  && REQUISITADA
aadd(aVetCampos,{ "TRB_VALPEC" , "N" ,12 , 2 })  && VALOR DE PECA
aadd(aVetCampos,{ "TRB_VALTOT" , "N" ,12 , 2 })  && VALOR TOTAL
aadd(aVetCampos,{ "TRB_PROREQ" , "C",  6 , 0 })  && REQUISITANTE
aadd(aVetCampos,{ "TRB_QTDDIS" , "N", 14 , 2 })  && QTD. DISPONIVEL
aadd(aVetCampos,{ "TRB_CHAINT" , "C",  6 , 0 })  && CHASSI INTERNO

cArqInd1 := CriaTrab(NIL, .F.)
If GETVERSAO(.F.) < "12"
	cArqTra := CriaTrab(aVetCampos, .T.)
	DbUseArea( .T.,, cArqTra, "TRB", Nil, .F. )
	DbSelectArea("TRB")
	cChave := "TRB->TRB_LOCALI+left(TRB->TRB_CODITE,32)"
	IndRegua("TRB",cArqInd1,cChave,,,OemToAnsi("Selecionando Registro") )
Else
	oTempTable := FWTemporaryTable():New( "TRB" )
	oTempTable:SetFields( aVetCampos )
	oTempTable:AddIndex(cArqInd1, {"TRB_LOCALI","TRB_CODITE"} )
	oTempTable:Create()
	DbSelectArea("TRB")
EndIf

nCaracter := 0
nLin := 1
nTotal := 0

If Funname() <> "OFIOR700"
	Set Printer to &cNomRel
	Set Printer On
	Set device to Printer
	ctamanho  := "M"
	limite   := 132
else
	ctamanho  := "M"
	limite   := 132
EndIf

cbTxt    := Space(10)
cbCont   := 0
cString  := "VO3"
Li       := 80
m_Pag    := 1
wnRel    := "OFIM020"
nomeprog := "ORDBUSCA"

nCaracter:= 15

nTotal   := 0

if Funname() <> "OFIOR700"
	
	cPlaca  := ""
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek( xFilial("SA1") + VO1->VO1_PROVEI+VO1->VO1_LOJPRO )
	DbSelectArea("VV1")
	DbSetOrder(2)
	If DbSeek( xFilial("VV1") + VO1->VO1_CHASSI )
		cPlaca := Transform(VV1->VV1_PLAVEI,"@R !!!-9999")
	EndIf
	If nOrdbusTam == 80
		cabec1 := "Cliente:"+VO1->VO1_PROVEI+"-"+left(SA1->A1_NOME,15)+Space(01)+"Chassi:"+left(VV1->VV1_CHASSI,20)+Space(1)+"Frota:"+VV1->VV1_CODFRO
		cabec2 := "Placa: "+cPlaca
		ccabx  := " Sq Tp   C๓digo                           Descri็ใo      Loca็ใo           Qt.Req Mecan. Tipo"
	Else
		cabec1 := left("Cliente:"+VO1->VO1_PROVEI+"-"+left(SA1->A1_NOME,20),48)
		cabec2 := "Placa: "+cPlaca
		ccabx  := "C๓digo                     TTpo  Qt.Req Loca็ใo"
	EndIf
	If Len(aVO2NOSNUM) > 1
		cTitulo:= "OS: "+VO1->VO1_NUMOSV
	EndIf
	
	For i:=1 to Len(aVO2NOSNUM)
	
		DbSelectArea("VO2")
		DbSetOrder(2)
		DbSeek( xFilial("VO2") + aVO2NOSNUM[i] )

		If Len(aVO2NOSNUM) == 1
			dbSelectArea("VAI")
			dbSetOrder(1)
			dbSeek(xFilial("VAI")+VO2->VO2_FUNREQ)
			If nOrdbusTam == 80
				cTitulo:= "OS:"+VO1->VO1_NUMOSV+" Rq:"+VO2->VO2_NOSNUM+" At:"+left(VAI->VAI_NOMTEC,10)
			Else
				cTitulo:= "OS:"+VO1->VO1_NUMOSV+" Rq:"+VO2->VO2_NOSNUM+" At:"+left(VAI->VAI_NOMTEC,10)+If(cReqDev=="1","  Requisic","  Devoluc")
			EndIf
		EndIf

		DbSelectArea("VO3")
		DbSetOrder(1)
		DbSeek( xFilial("VO3") + VO2->VO2_NOSNUM )
		
		Do While !Eof() .and. VO3->VO3_FILIAL == xFilial("VO3") .and. VO3->VO3_NOSNUM == VO2->VO2_NOSNUM

			DbSelectArea("SB1")
			DbSetOrder(7)
			DbSeek( xFilial("SB1") + VO3->VO3_GRUITE + VO3->VO3_CODITE )
			
			DbSelectArea("SB2")
			DbSetOrder(1)
			DbSeek( xFilial("SB2") + SB1->B1_COD + FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD") )

			If Localiza(SB1->B1_COD)
			
				If cReqDev=="1" // Requisicao
					cQuery := "SELECT SDB.DB_LOCAL, SDB.DB_LOCALIZ, SDB.DB_QUANT FROM "+RetSqlName("SDB")+" SDB WHERE SDB.DB_FILIAL = '"+xFilial("SDB")+"' AND "
					cQuery += "SDB.DB_PRODUTO = '"+SB1->B1_COD+"' AND SDB.DB_DOC = '"+VO3->VO3_NUMDOC+"' AND SDB.DB_QUANT > 0 AND SDB.DB_TM > '500' AND "
					cQuery += "SDB.D_E_L_E_T_ = ' ' ORDER BY SDB.R_E_C_N_O_"
				Else
					cQuery := "SELECT SDB.DB_LOCAL, SDB.DB_LOCALIZ, SDB.DB_QUANT FROM "+RetSqlName("SDB")+" SDB WHERE SDB.DB_FILIAL = '"+xFilial("SDB")+"' AND "
					cQuery += "SDB.DB_PRODUTO = '"+SB1->B1_COD+"' AND SDB.DB_DOC = '"+VO3->VO3_NUMDOC+"' AND SDB.DB_QUANT > 0 AND SDB.DB_TM < '500' AND "
					cQuery += "SDB.D_E_L_E_T_ = ' ' ORDER BY SDB.R_E_C_N_O_"
				Endif
				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlias, .F., .T. )
				
				If !( cQAlias )->( Eof() )
					
					Do While !( cQAlias )->( Eof() )
						
						RecLock("TRB",.t.)
						TRB->TRB_TIPTEM := VO3->VO3_TIPTEM
						TRB->TRB_CODITE := VO3->VO3_GRUITE+" "+VO3->VO3_CODITE+" "+Substr( SB1->B1_DESC,1,15) //55
						TRB->TRB_LOCPAD := ( cQAlias )->( DB_LOCAL )
						TRB->TRB_LOCALI := ( cQAlias )->( DB_LOCALIZ )
						TRB->TRB_QTDREQ := ( cQAlias )->( DB_QUANT )
						TRB->TRB_VALPEC := VO3->VO3_VALPEC
						TRB->TRB_VALTOT := ( ( cQAlias )->( DB_QUANT ) * VO3->VO3_VALPEC )
						TRB->TRB_PROREQ := VO3->VO3_PROREQ
						TRB->TRB_QTDDIS := SB2->B2_QATU
						TRB->TRB_CHAINT := VO1->VO1_CHAINT
						MsunLock()

						nTotal := nTotal + ( ( cQAlias )->( DB_QUANT ) * VO3->VO3_VALPEC )
						
						( cQAlias )->( DbSkip() )						
						
					Enddo
		
				Else

					DbSelectArea("SB5")
					DbSetOrder(1)
					DbSeek( xFilial("SB5") + SB1->B1_COD )
					
					RecLock("TRB",.t.)
					TRB->TRB_TIPTEM := VO3->VO3_TIPTEM
					TRB->TRB_CODITE := VO3->VO3_GRUITE+" "+VO3->VO3_CODITE+" "+Substr( SB1->B1_DESC,1,15) //55
					TRB->TRB_LOCPAD := FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD")
					If FunName() == "#M_AREQPEC"
						TRB->TRB_LOCALI := SB5->B5_LOC2
					Else
						TRB->TRB_LOCALI := FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2")
					Endif
					TRB->TRB_QTDREQ := VO3->VO3_QTDREQ
					TRB->TRB_VALPEC := VO3->VO3_VALPEC
					TRB->TRB_VALTOT := ( VO3->VO3_QTDREQ * VO3->VO3_VALPEC )
					TRB->TRB_PROREQ := VO3->VO3_PROREQ
					TRB->TRB_QTDDIS := SB2->B2_QATU
					TRB->TRB_CHAINT := VO1->VO1_CHAINT
					MsunLock()
					
					nTotal := nTotal + ( VO3->VO3_QTDREQ * VO3->VO3_VALPEC )
					
				Endif
				( cQAlias )->( DbCloseArea() )

			Else

				DbSelectArea("SB5")
				DbSetOrder(1)
				DbSeek( xFilial("SB5") + SB1->B1_COD )

				RecLock("TRB",.t.)
					TRB->TRB_TIPTEM := VO3->VO3_TIPTEM
					TRB->TRB_CODITE := VO3->VO3_GRUITE+" "+VO3->VO3_CODITE+" "+Substr( SB1->B1_DESC,1,15) //55
					TRB->TRB_LOCPAD := FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD")
					If FunName() == "#M_AREQPEC"
						TRB->TRB_LOCALI := SB5->B5_LOC2
					Else
						TRB->TRB_LOCALI := FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2")
					Endif
					TRB->TRB_QTDREQ := VO3->VO3_QTDREQ
					TRB->TRB_VALPEC := VO3->VO3_VALPEC
					TRB->TRB_VALTOT := ( VO3->VO3_QTDREQ * VO3->VO3_VALPEC )
					TRB->TRB_PROREQ := VO3->VO3_PROREQ
					TRB->TRB_QTDDIS := SB2->B2_QATU
					TRB->TRB_CHAINT := VO1->VO1_CHAINT
				MsunLock()
					
				nTotal := nTotal + ( VO3->VO3_QTDREQ * VO3->VO3_VALPEC )
					
			Endif
			
			dbSelectArea("VO3")
			dbSkip()
		EndDo
	Next
	
Else
	
	cPlaca  := ""
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek( xFilial("SA1") + VO1->VO1_PROVEI+VO1->VO1_LOJPRO )
	DbSelectArea("VV1")
	DbSetOrder(2)
	If DbSeek( xFilial("VV1") + VO1->VO1_CHASSI )
		cPlaca := Transform(VV1->VV1_PLAVEI,"@R !!!-9999")
	EndIf
	If nOrdbusTam == 80
		cabec1 := "Cliente:"+VO1->VO1_PROVEI+"-"+left(SA1->A1_NOME,15)+Space(01)+"Chassi:"+left(VV1->VV1_CHASSI,20)+Space(1)+"Frota:"+VV1->VV1_CODFRO
		cabec2 := "Placa: "+cPlaca
		ccabx  := " Sq Tp   C๓digo                           Descri็ใo      Loca็ใo           Qt.Req Mecan. Tipo"
	Else
		cabec1 := left("Cliente:"+VO1->VO1_PROVEI+"-"+left(SA1->A1_NOME,20),48)
		cabec2 := "Placa: "+cPlaca
		ccabx  := "C๓digo                     TTpo  Qt.Req Loca็ใo"
	EndIf
	If Len(aVO2NOSNUM) > 1
		cTitulo:= "OS: "+VO1->VO1_NUMOSV
	EndIf
	
	For i:=1 to Len(aVO2NOSNUM)
	
		DbSelectArea("VO2")
		DbSetOrder(2)
		DbSeek( xFilial("VO2") + aVO2NOSNUM[i] )

		If Len(aVO2NOSNUM) == 1
			dbSelectArea("VAI")
			dbSetOrder(1)
			dbSeek(xFilial("VAI")+VO2->VO2_FUNREQ)
			If nOrdbusTam == 80
				cTitulo:= "OS:"+VO1->VO1_NUMOSV+" Rq:"+VO2->VO2_NOSNUM+" At:"+left(VAI->VAI_NOMTEC,10)
			Else
				cTitulo:= "OS:"+VO1->VO1_NUMOSV+" Rq:"+VO2->VO2_NOSNUM+" At:"+left(VAI->VAI_NOMTEC,10)+If(cReqDev=="1","  Requisic","  Devoluc")
			EndIf
		EndIf

		dbSelectArea("VO3")
		dbSetOrder(1)
		dbSeek(xFilial("VO3")+VO2->VO2_NOSNUM)
		While !Eof() .and. xFilial("VO3") == VO3->VO3_FILIAL .and. VO2->VO2_NOSNUM == VO3->VO3_NOSNUM
			
			DbSelectArea("SB1")
			DbSetOrder(7)
			DbSeek( xFilial("SB1") + VO3->VO3_GRUITE + VO3->VO3_CODITE)
			
			DbSelectArea("SB2")
			DbSetOrder(1)
			DbSeek( xFilial("SB2") + SB1->B1_COD + FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD") )
			
			If Localiza(SB1->B1_COD)
			
				If cReqDev=="1" // Requisicao
					cQuery := "SELECT SDB.DB_LOCAL, SDB.DB_LOCALIZ, SDB.DB_QUANT FROM "+RetSqlName("SDB")+" SDB WHERE SDB.DB_FILIAL = '"+xFilial("SDB")+"' AND "
					cQuery += "SDB.DB_PRODUTO = '"+SB1->B1_COD+"' AND SDB.DB_DOC = '"+VO3->VO3_NUMDOC+"' AND SDB.DB_QUANT > 0 AND SDB.DB_TM > '500' AND "
					cQuery += "SDB.D_E_L_E_T_ = ' ' ORDER BY SDB.R_E_C_N_O_"
				Else
					cQuery := "SELECT SDB.DB_LOCAL, SDB.DB_LOCALIZ, SDB.DB_QUANT FROM "+RetSqlName("SDB")+" SDB WHERE SDB.DB_FILIAL = '"+xFilial("SDB")+"' AND "
					cQuery += "SDB.DB_PRODUTO = '"+SB1->B1_COD+"' AND SDB.DB_DOC = '"+VO3->VO3_NUMDOC+"' AND SDB.DB_QUANT > 0 AND SDB.DB_TM < '500' AND "
					cQuery += "SDB.D_E_L_E_T_ = ' ' ORDER BY SDB.R_E_C_N_O_"
				Endif
				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlias, .F., .T. )
				
				If !( cQAlias )->( Eof() )
					
					Do While !( cQAlias )->( Eof() )
						
						RecLock("TRB",.t.)
						TRB->TRB_TIPTEM := VO3->VO3_TIPTEM
						TRB->TRB_CODITE := VO3->VO3_GRUITE+" "+VO3->VO3_CODITE+" "+Substr( SB1->B1_DESC,1,15) //55
						TRB->TRB_LOCPAD := ( cQAlias )->( DB_LOCAL )
						TRB->TRB_LOCALI := ( cQAlias )->( DB_LOCALIZ )
						TRB->TRB_QTDREQ := ( cQAlias )->( DB_QUANT )
						TRB->TRB_VALPEC := VO3->VO3_VALPEC
						TRB->TRB_VALTOT := ( cQAlias )->( DB_QUANT )*VO3->VO3_VALPEC
						TRB->TRB_PROREQ := VO3->VO3_PROREQ
						TRB->TRB_QTDDIS := SB2->B2_QATU
						TRB->TRB_CHAINT := VO1->VO1_CHAINT
						MsunLock()
						
						nTotal := nTotal + (( cQAlias )->( DB_QUANT )*VO3->VO3_VALPEC)
						
						( cQAlias )->( DbSkip() )
						
					Enddo
		
				Else
					
					DbSelectArea("SB5")
					DbSetOrder(1)
					DbSeek( xFilial("SB5") + SB1->B1_COD )
					
					RecLock("TRB",.t.)
					TRB->TRB_TIPTEM := VO3->VO3_TIPTEM
					TRB->TRB_CODITE := VO3->VO3_GRUITE+" "+VO3->VO3_CODITE+" "+Substr( SB1->B1_DESC,1,15) //55
					TRB->TRB_LOCPAD := FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD")
					TRB->TRB_LOCALI := FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2")
					TRB->TRB_QTDREQ := VO3->VO3_QTDREQ
					TRB->TRB_VALPEC := VO3->VO3_VALPEC
					TRB->TRB_VALTOT := VO3->VO3_QTDREQ*VO3->VO3_VALPEC
					TRB->TRB_PROREQ := VO3->VO3_PROREQ
					TRB->TRB_QTDDIS := SB2->B2_QATU
					TRB->TRB_CHAINT := VO1->VO1_CHAINT
					MsunLock()
					
					nTotal := nTotal + (VO3->VO3_QTDREQ*VO3->VO3_VALPEC)
					
				Endif
				( cQAlias )->( DbCloseArea() )
				
			Else
	
				DbSelectArea("SB5")
				DbSetOrder(1)
				DbSeek( xFilial("SB5") + SB1->B1_COD )
					
				RecLock("TRB",.t.)
				TRB->TRB_TIPTEM := VO3->VO3_TIPTEM
				TRB->TRB_CODITE := VO3->VO3_GRUITE+" "+VO3->VO3_CODITE+" "+Substr( SB1->B1_DESC,1,15) //55
				TRB->TRB_LOCPAD := FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD")
				TRB->TRB_LOCALI := FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2")
				TRB->TRB_QTDREQ := VO3->VO3_QTDREQ
				TRB->TRB_VALPEC := VO3->VO3_VALPEC
				TRB->TRB_VALTOT := VO3->VO3_QTDREQ*VO3->VO3_VALPEC
				TRB->TRB_PROREQ := VO3->VO3_PROREQ
				TRB->TRB_QTDDIS := SB2->B2_QATU
				TRB->TRB_CHAINT := VO1->VO1_CHAINT
				MsunLock()
					
				nTotal := nTotal + (VO3->VO3_QTDREQ*VO3->VO3_VALPEC)
	
			Endif
				
			dbSelectArea("VO3")
			dbSkip()
			
		Enddo
	
	Next
	
Endif

dbselectarea("TRB")
dbgotop()
SetRegua(reccount())

setprc(0,0)
If nOrdbusTam == 80
	nLin := cabec(ctitulo,cabec1,cabec2,nomeprog,ctamanho,nCaracter) + 1
	i:= 0
	@ nLin++,0 PSAY  ccabx //+ cNormal
	do while !eof()
		if nLin > 54
			eject
			setprc(0,0)
			nLin := cabec(ctitulo,cabec1,cabec2,nomeprog,ctamanho,nCaracter) + 1
			@ nLin++,0 PSAY ccabx //+ cNormal
		endif
		i++
		If FS_GARANTIA( TRB->TRB_CHAINT , TRB->TRB_TIPTEM , substr(TRB->TRB_CODITE,1,4) , substr(TRB->TRB_CODITE,5,27) , dDataBase )
			@ nLin++,0 PSAY "*"+StrZero(i,2)+" "+TRB->TRB_TIPTEM+" "+Left(TRB->TRB_CODITE,48)+" "+TRB->TRB_LOCALIZ+Transform(TRB->TRB_QTDREQ,"@E 99999.99")+" "+TRB->TRB_PROREQ+If(cReqDev=="1"," Requisicao"," Devolucao")//+cNormal
		Else
			@ nLin++,0 PSAY " "+StrZero(i,2)+" "+TRB->TRB_TIPTEM+" "+Left(TRB->TRB_CODITE,48)+" "+TRB->TRB_LOCALIZ+Transform(TRB->TRB_QTDREQ,"@E 99999.99")+" "+TRB->TRB_PROREQ+If(cReqDev=="1"," Requisicao"," Devolucao")//+cNormal
		Endif
		IncRegua()
		dbselectarea("TRB")
		dbskip()
	enddo
	nLin++
	nLin++
	nLin++
	@ nLin++,0 PSAY  Repl("_",32)+Space(18)+Repl("_",32)//+ cNormal
	@ nLin++,0 PSAY "          Atendente             "+Space(18)+"          Mecanico   "//+ cNormal
Else
	nLin++
	@ nLin++,0 PSAY cTitulo
	@ nLin++,0 PSAY cabec1
	@ nLin++,0 PSAY cabec2
	nLin++
	@ nLin++,0 PSAY ccabx
	do while !eof()
		@ nLin++,0 PSAY left(TRB->TRB_CODITE,24)+Transform(TRB->TRB_QTDREQ,"@E 99999.99")+" "+TRB->TRB_LOCALIZ
		@ nLin++,2 PSAY substr(TRB->TRB_CODITE,33,15)+space(8)+TRB->TRB_TIPTEM
		dbselectarea("TRB")
		dbskip()
	enddo
	nLin++
	nLin++
	@ nLin++,0 PSAY "____________________        ____________________"
	@ nLin++,0 PSAY "     Atendente                    Mecanico      "
	nLin += val(substr(str(GetNewPar("MV_ORDBUST",4010),4),3,2))
	@ nLin++,0 PSAY " "
EndIf

TRB->(DBCLOSEAREA())
If GETVERSAO(.F.) < "12"
	#IFNDEF TOP
		If File(cArqTra+OrdBagExt())
			fErase(cArqTra+OrdBagExt())
		Endif
	#ENDIF
Else
	oTempTable:Delete()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGARANTIA  บAutor  ณFabio               บ Data ณ  03/29/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica garantia                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GARANTIA( cChaInt , cTipTem , cGruIte , cCodIte , dDataGar , nKmGar , lTela )

Local nVar := 0 , dDataPesq := Ctod("  /  /  ") , nKmReq := 0
Local aArea := {} , aVetGar := {} , lRetorno := .f. , cVerificacao := ""
Local bTitulo   := {|cCampo| If( SX3->( DbSeek( cCampo ) ) , X3Titulo() , "" )  }
Local bConteudo := {|x,cCampo| Ascan( aVetGar[x] , cCampo )  }
local lAchou := .f.
Default cGruIte := ""
Default cCodIte := ""
Default dDataGar := Ctod("  /  /  ")
Default nKmGar := 0
Default lTela := .t.

&& Salva posicoes do arquivo
aArea := sGetArea(aArea,Alias())
aArea := sGetArea(aArea,"VV1")
aArea := sGetArea(aArea,"VO5")
aArea := sGetArea(aArea,"VV2")
aArea := sGetArea(aArea,"VE4")
aArea := sGetArea(aArea,"VVL")
aArea := sGetArea(aArea,"VEC")
aArea := sGetArea(aArea,"SBM")
aArea := sGetArea(aArea,"VO1")
aArea := sGetArea(aArea,"VOI")
aArea := sGetArea(aArea,"VSC")
aArea := sGetArea(aArea,"VOU")
aArea := sGetArea(aArea,"VOP")

Aadd( aVetGar , {} )  && Cabecalho do veiculo
Aadd( aVetGar , {} )  && Conteudo do veiculo
Aadd( aVetGar , {} )  && Cabecalho do list box
Aadd( aVetGar , {} )  && Conteudo do list box

&& Verifica a garantia do veiculo

Aadd( aVetGar[2] , {} )

DbSelectArea("VV1")
DbSetOrder(1)
DbSeek( xFilial("VV1") + cChaInt )

For nVar := 1 to FCount()
	Aadd( aVetGar[1] , FieldName( nVar ) )
Next

For nVar := 1 to FCount()
	Aadd( aVetGar[2,Len(aVetGar[2])] , FieldGet(nVar) )
Next

DbSelectArea("VO5")
DbSetOrder(1)
DbSeek( xFilial("VO5") + cChaInt )

For nVar := 1 to FCount()
	Aadd( aVetGar[1] , FieldName( nVar ) )
Next

For nVar := 1 to FCount()
	Aadd( aVetGar[2,Len(aVetGar[2])] , FieldGet(nVar) )
Next

DbSelectArea("VV2")
DbSetOrder(1)
DbSeek( xFilial("VV2") + VV1->VV1_CODMAR + VV1->VV1_MODVEI + VV1->VV1_SEGMOD )

DbSelectArea("VE4")
DbSetOrder(1)
DbSeek( xFilial("VE4") + VV1->VV1_CODMAR )

If VE4->VE4_VDAREV == "1"   			&& 1 - Data da venda do veiculo
	
	dDataPesq := VO5->VO5_DATVEN
	
ElseIf VE4->VE4_VDAREV == "2"   	&& 2 - Data da primeira revisao do veiculo
	
	dDataPesq := VO5->VO5_PRIREV
	
Else			 						      && 3 - Data da entrega do veiculo
	
	dDataPesq := VO5->VO5_DATSAI
	
EndIf

DbSelectArea("VVL")
DbSetOrder(1)
If !DbSeek( xFilial("VVL") + VV1->VV1_CODMAR + VV1->VV1_MODVEI + VV1->VV1_SEGMOD + Dtos( dDataPesq ) , .t. ) ;
	.And. ( VVL->VVL_FILIAL+VVL->VVL_CODMAR+VVL->VVL_MODVEI+VVL->VVL_SEGMOD # xFilial("VVL") + VV1->VV1_CODMAR + VV1->VV1_MODVEI + VV1->VV1_SEGMOD .Or. VVL->VVL_DATGAR > dDataPesq )
	
	DbSkip(-1)
	
EndIf

&& Valida garantia por data
If VVL->VVL_FILIAL+VVL->VVL_CODMAR+VVL->VVL_MODVEI+VVL->VVL_SEGMOD == xFilial("VVL") + VV1->VV1_CODMAR + VV1->VV1_MODVEI + VV1->VV1_SEGMOD
	
	If !Empty( dDataGar )
		
		If ( dDataPesq + VVL->VVL_PERGAR ) >= dDataGar
			
			lRetorno := .t.
			
		EndIf
		
	EndIf
	
	&& Valida garantia por kilometro
	If !Empty( nKmGar )
		
		If VVL->VVL_KILGAR >= nKmGar
			
			lRetorno := .t.
			
		EndIf
		
	EndIf
	
EndIf

&& Verifica a garantia da peca ou da venda balcao

DbSelectArea("VEC")

For nVar := 1 to FCount()
	Aadd( aVetGar[3] , FieldName( nVar ) )
Next

Aadd( aVetGar[3] , "VSC_KILROD" )   && Armazenara o kilometro da aplicacao do item VSC

DbSelectArea("SBM")
DbSetOrder(1)
DbSeek( xFilial("SBM") + cGruIte )

DbSelectArea("VE4")
DbSetOrder(1)
DbSeek( xFilial("VE4") + SBM->BM_CODMAR )

DbSelectArea("VO1")
DbSetOrder(4)
DbSeek( xFilial("VO1") + cChaInt + "F" )

Do While !Eof() .And. VO1->VO1_CHAINT + VO1->VO1_STATUS == cChaInt + "F" .And. VO1->VO1_FILIAL == xFilial("VO1")
	
	&& Valida garantia por data
	If !Empty( dDataGar )
		
		DbSelectArea("VEC")
		DbSetOrder(5)
		DbSeek( xFilial("VEC") + VO1->VO1_NUMOSV )
		
		Do While !Eof() .And. VEC->VEC_NUMOSV == VO1->VO1_NUMOSV .And. VEC->VEC_FILIAL == xFilial("VEC")
			
			lCondicao := (Alltrim(VEC->VEC_GRUITE) == alltrim(cGruIte) .And. alltrim(VEC->VEC_CODITE) == alltrim(cCodIte))
			
			If lCondicao
				
				DbSelectArea("VOI")
				DbSetOrder(1)
				DbSeek( xFilial("VOI") + VEC->VEC_TIPTEM )
				
				If VEC->VEC_BALOFI == "O"  && Verifica garantia de peca
					
					If !Empty( dDataGar ) //renata
						If  VEC->VEC_DATVEN + VE4->VE4_PERPEC >= dDataGar
							dDataPesq := VEC->VEC_DATVEN
							aVetGar[4] := {}
							lAchou := .t.
						EndIf
					EndIf
					
					&& Valida garantia por kilometro
					DbSelectArea("VSC")
					DbSetOrder(1)
					If DbSeek( xFilial("VSC") + VO1->VO1_NUMOSV )
						nKmReq := VSC->VSC_KILROD
					EndIf
					
					&& Adiciona no vetor
					DbSelectArea("VEC")
					Aadd( aVetGar[4] , {} )
					For nVar := 1 to FCount()
						Aadd( aVetGar[4,Len(aVetGar[4])] , FieldGet(nVar) )
					Next
					
					Aadd( aVetGar[4,Len(aVetGar[4])] , VSC->VSC_KILROD )
					
				ElseIf VEC->VEC_BALOFI == "B"  && Verifica garantia de peca balcao
					
					&& Salva a data da aplicadacao da peca balcao nao garantia
					If VOI->VOI_SITTPO # "2" .Or. Empty(dDataPesq) .Or. ( dDataPesq + VE4->VE4_PERBAL ) < VEC->VEC_DATVEN
						
						dDataPesq := VEC->VEC_DATVEN
						aVetGar[4] := {}
						
					EndIf
					
					&& Adiciona no vetor
					DbSelectArea("VEC")
					
					Aadd( aVetGar[4] , {} )
					For nVar := 1 to FCount()
						Aadd( aVetGar[4,Len(aVetGar[4])] , FieldGet(nVar) )
					Next
					
					Aadd( aVetGar[4,Len(aVetGar[4])] , 0 )
					
				EndIf
				
				cVerificacao := VEC->VEC_BALOFI
				
			EndIf
			
			DbSelectArea("VEC")
			DbSkip()
			
		EndDo
		
	EndIf
	
	DbSelectArea("VO1")
	DbSkip()
	
EndDo

If cVerificacao == "O"  && Verifica garantia de peca
	
	&& Valida garantia por kilometro
	If !Empty( nKmGar )
		If ( nKmReq + VE4->VE4_KILPEC ) >= nKmGar
			lRetorno := .t.
		EndIf
	EndIf
	
ElseIf cVerificacao == "B"             && Verifica garantia de peca BALCAO
	
	&& Valida garantia por data
	If !Empty( dDataGar )
		
		If ( dDataPesq + VE4->VE4_PERBAL ) >= dDataGar
			
			lRetorno := .t.
			
		EndIf
		
	EndIf
	
EndIf

DbSelectArea("VOI")
DbSetOrder(1)
DbSeek( xFilial("VOI") + cTipTem )

If VOI->VOI_SITTPO # "2"	     && Se o tipo de tempo nao for de garantia e a peca esta na garantia mostra historico da peca
	
	If lTela .And. lRetorno
		
		If Len(aVetGar[4]) == 0
			
			Aadd( aVetGar[4] , {} )
			For nVar := 1 to Len( aVetGar[3] )
				Aadd( aVetGar[4,Len(aVetGar[4])] , CriaVar(aVetGar[3,nVar]) )
			Next
			
		EndIf
		
		lAchou := .t.
	EndIf
	
	lRetorno := .t.
	
Else
	
	&& Verifica campanha
	DbSelectArea("VOU")
	DbSetOrder(2)
	DbSeek( xFilial("VOU") + VV1->VV1_CHASSI )
	Do While !Eof() .And. VOU->VOU_FILIAL + VOU->VOU_CHASSI == xFilial("VOU")+VV1->VV1_CHASSI
		
		DbSelectArea("VOP")
		DbSetOrder(1)
		If DbSeek( xFilial("VOP") + VOU->VOU_NUMINT ) ;
			.And. ( Empty(VOP->VOP_DATCAM) .Or. dDataGar >= VOP->VOP_DATCAM ) ;
			.And. ( Empty(VOP->VOP_DATVEN) .Or. dDataGar <= VOP->VOP_DATVEN )
			
			lRetorno := .t.
			Exit
			
		EndIf
		
		DbSelectArea("VOU")
		DbSkip()
		
	EndDo
	
EndIf

If !VO1->( Found() ) .Or. !VEC->( Found() )
	
	lRetorno := .t.
	
EndIf

&& Volta posicoes originais
sRestArea(aArea)

If !lRetorno .And. lTela
	
	Help("   ",1,"VGARNEXIST" )
	
EndIf

Return( lAchou )
