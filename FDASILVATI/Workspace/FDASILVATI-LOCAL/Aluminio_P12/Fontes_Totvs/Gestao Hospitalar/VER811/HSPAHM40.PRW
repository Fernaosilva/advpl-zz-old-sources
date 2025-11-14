#INCLUDE "HSPAHM40.ch"
#INCLUDE "PROTHEUS.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHM40  ºAutor  ³Alessandro Freire   º Data ³  21/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cadastro de recursos                                        º±±
±±º          ³Esta rotina atualiza as tabelas GF0/5/6/7                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HSPAHM40()
Private aRotina
Private cCadastro
Private aCores

aCores := {	{"GF0->GF0_STATUS == '1' .AND. Empty(GF0->GF0_NRFATU)"  , "BR_VERDE"   },; // EM RECURSO
            {"GF0->GF0_STATUS == '2' .AND. Empty(GF0->GF0_NRFATU)"  , "BR_AMARELO" },; // ASSOCIADO
            {"GF0->GF0_STATUS != '2' .AND. !Empty(GF0->GF0_NRFATU)" , "BR_VERMELHO"} } // ASSOCIADO COM TITULOS


aRotina :={	{OemtoAnsi(STR0001), "axPesqui"    , 0, 1}, ; // // //"Pesquisar"
{OemToAnsi(STR0002), "HS_AHM40(2)" , 0, 2}, ; // // //"Visualizar"
{OemToAnsi(STR0003), "HS_AHM40(3)" , 0, 3}, ; // // //"Incluir"
{OemToAnsi(STR0004), "HS_AHM40(4)" , 0, 4}, ; // // //"Alterar"
{OemToAnsi(STR0005), "HS_AHM40(5)" , 0, 5}, ; // // //"Excluir"
{OemToAnsi(STR0006), "HS_AHM40(6)" , 0, 4}, ; // //"Gerar Titulos"
{OemtoAnsi(STR0007), "HS_AHM40Leg" , 0, 3}} // // //"Legenda"


cCadastro := STR0008 //"Cadastro de Leitos" // //"Recursos"

dbSelectArea("GF0")
dbSetOrder(1)

mBrowse(06, 01, 22, 75, "GF0",,,,,,aCores)
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HS_AHM40  ºAutor  ³Alessandro Freire   º Data ³  21/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Demonstra o detalhe dos extratos selecionados para que     º±±
±±º          ³ seja montado o recurso a ser enviado para o convenio       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HS_AHM40(nOpc)

Local oDlg,oSayRec,oGetNumRec,oChkMarca,oFolder,oSBtnOk,oSBtnCancel

Local cGetNumRec	:= Space(6)
Local nOk			     := 0
Local nContFor		 := 1
Local lTemRec		  := .f.
Local lTemBaixa	 := .f.
Local cCodConv		 := Space(3)
Local nVlRecu		  := 0

Local aHGF5		    := {}
Local aCGF5		    := {}
Local nUdadGF5	  := 0

Local aHGF6		    := {}
Local aCGF6		    := {}
Local nUdadGF6	  := 0

Local aHGF7	   	:= {}
Local aCGF7		   := {}
Local nUdadGF7	 := 0

// Caso o usuario cancele a pergunta, a rotina volta para o browse sem fazer nada.
If nOpc == 3
	If Pergunte("HSPM40",.T.)
 	While EMPTY(MV_PAR03)
	  HS_MsgInf(STR0037,STR0021,STR0008) //###"Atencao",###"Recursos" //"Digite o Codigo do Convenio"
	  If ! Pergunte("HSPM40",.T.)
	  	Return(nil)
	  EndIf
	 End
	Else 
	 Return(nil)
	EndIf   
EndIf


If nOpc == 3
	cGetNumRec	:= GetSXENum("GF0", "GF0_NUMREC") // HS_VSxeNum("GF0", "GF0_NUMREC", 1, 1)
	dbSelectArea("GF0")
	dbSetOrder(1)
	While dbSeek(xFilial("GF0")+cGetNumRec)
		cGetNumRec	:= Soma1(cGetNumRec)
	Enddo
	cCodConv		:= mv_par03
	cChave		:= ""
Else

	// Recursos com título não podem mais ser alterados
	If nOpc != 6 .and. nOpc != 2 .and. ! Empty(GF0->GF0_NRFATU)
		HS_MsgInf(STR0035,STR0021,STR0008) //"Recursos com títulos não podem mais ser modificados",//###"Atencao",###"Recursos"
		Return(nil)
	EndIf
	
	cGetNumRec	:= GF0->GF0_NUMREC
	cCodConv		:= GF0->GF0_CODCON
	cChave		:= GF0->GF0_NUMREC + GF0->GF0_CODCON
EndIf

If nOpc == 3
	cCond	:= "GF5_CODCON = '" + mv_par03 + "' AND GF5_NREXTC BETWEEN '" + mv_par01 + "' and '" + mv_par02 + "' "
	cCond	+= " AND GF5_STATUS = '2' "
Else
	cCond := "GF5_CODCON = '" + GF0->GF0_CODCON + "' "
	cCond	+= "AND GF5_NUMREC = '" + GF0->GF0_NUMREC + "' "
	cCond	+= "AND GF5_STATUS = '3' "
EndIf


cMarca	:= "IIf(Empty(GF5->GF5_IMARCA), 'LBTIK', 'LBNO')"
set softseek on
nQtGF5 := HS_BDados("GF5", @aHGF5, @aCGF5, @nUDadGF5, 2, cChave, cCond,,,,,,, "GF5_IMARCA", cMarca, .T.)
set softseek off
nGF5_OK := aScan(aHGF5, {| aVet | Trim(aVet[2]) == "GF5_IMARCA"} )


If nOpc == 3
	cCond	:= "GF6_CODCON = '" + mv_par03 + "' AND GF6_NREXTC BETWEEN '" + mv_par01 + "' and '" + mv_par02 + "' "
	cCond	+= " AND GF6_STATUS = '2' "
Else
	cCond := "GF6_CODCON = '" + GF0->GF0_CODCON + "' "
	cCond	+= "AND GF6_NUMREC = '" + GF0->GF0_NUMREC + "' "
	cCond	+= "AND GF6_STATUS = '3' "
EndIf
cMarca	:= "IIf(Empty(GF6->GF6_IMARCA), 'LBTIK', 'LBNO')"
set softseek on
nQtGF6 := HS_BDados("GF6", @aHGF6, @aCGF6, @nUDadGF6,   2,cChave     ,cCond    ,,,,,,,"GF6_IMARCA",cMarca,.T.)
set softseek off
nGF6_OK := aScan(aHGF6, {| aVet | Trim(aVet[2]) == "GF6_IMARCA"} )

If nOpc == 3
	cCond	:= "GF7_CODCON = '" + mv_par03 + "' AND GF7_NREXTC BETWEEN '" + mv_par01 + "' and '" + mv_par02 + "' "
	cCond	+= " AND GF7_STATUS = '2' "
Else
	cCond := "GF7_CODCON = '" + GF0->GF0_CODCON + "' "
	cCond	+= "AND GF7_NUMREC = '" + GF0->GF0_NUMREC + "' "
	cCond	+= "AND GF7_STATUS = '3' "
EndIf
cMarca	:= "IIf(Empty(GF7->GF7_IMARCA), 'LBTIK', 'LBNO')"
set softseek on
nQtGF7 := HS_BDados("GF7", @aHGF7, @aCGF7, @nUDadGF7, 2, cChave, cCond,,,,,,, "GF7_IMARCA", cMarca, .T.)
set softseek off
nGF7_OK := aScan(aHGF7, {| aVet | Trim(aVet[2]) == "GF7_IMARCA"} )

If nQtGF5 + nQtGF6 + nQtGF7 <= 0
 HS_MsgInf(STR0009,STR0021,STR0008) // // //"Não há registros para selecionar. Verifique os parâmetros informados."//###"Atencao",###"Recursos"
	Return(nil)
EndIf

oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:cCaption := STR0008 // // //"Recursos"
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth := 640
oDlg:nHeight := 464
oDlg:lShowHint := .F.
oDlg:lCentered := .T.

oSayRec := TSAY():Create(oDlg)
oSayRec:cName := "oSayRec"
oSayRec:cCaption := STR0010 // // //"Recurso"
oSayRec:nLeft := 7
oSayRec:nTop := 9
oSayRec:nWidth := 42
oSayRec:nHeight := 17
oSayRec:lShowHint := .F.
oSayRec:lReadOnly := .F.
oSayRec:Align := 0
oSayRec:lVisibleControl := .T.
oSayRec:lWordWrap := .F.
oSayRec:lTransparent := .T.

@ 00,00 GET oGetNumRec VAR cGetNumRec Picture "999999" When .f.
oGetNumRec:nLeft := 54
oGetNumRec:nTop := 6
oGetNumRec:nWidth := 77
oGetNumRec:nHeight := 21

@ 05,80 SAY Posicione("GA9",1,xFilial("GA9")+cCodConv, "GA9_NOME" ) PIXEL

@ 000,000 FOLDER oFolder SIZE 618,371 OF oDlg PROMPTS STR0011,STR0012,STR0013 PIXEL //###### //###### //"Material Médico"###"Taxas Diárias"###"Procedimentos"
oFolder:nLeft := 8
oFolder:nTop := 34
oFolder:nWidth := 618
oFolder:nHeight := 371

If nQtGF5 == 0
	ofolder:aDialogs[1]:lActive := .f.
EndIf

If nQtGF6 == 0
	ofolder:aDialogs[2]:lActive := .f.
EndIf

If nQtGF7 == 0
	ofolder:aDialogs[3]:lActive := .f.
EndIf

// Material Medico
oGF5 := MsNewGetDados():New(000, 000, 173, 308, 0,,,,,,,,,, oFolder:aDialogs[1], aHGF5, aCGF5)
oGF5:oBrowse:BlDblClick := {|| FS_DblClk( oGF5, nGF5_OK ) }

// Taxas Diarias
oGF6 := MsNewGetDados():New(000, 000, 173, 308, 0,,,,,,,,,, oFolder:aDialogs[2], aHGF6, aCGF6)
oGF6:oBrowse:BlDblClick := {|| FS_DblClk( oGF6, nGF6_OK ) }

// Procedimentos
oGF7 := MsNewGetDados():New(000, 000, 173, 308, 0,,,,,,,,,, oFolder:aDialogs[3], aHGF7, aCGF7)
oGF7:oBrowse:BlDblClick := {|| FS_DblClk( oGF7, nGF7_OK ) }

oSBtnOk := SBUTTON():Create(oDlg)
oSBtnOk:cName := "oSBtnOk"
oSBtnOk:nLeft := 572
oSBtnOk:nTop := 410
oSBtnOk:nWidth := 52
oSBtnOk:nHeight := 22
oSBtnOk:lShowHint := .F.
oSBtnOk:lReadOnly := .F.
oSBtnOk:Align := 0
oSBtnOk:lVisibleControl := .T.
oSBtnOk:nType := 1
oSBtnOk:bAction := {|| nOk := 1, oDlg:End() }

oSBtnCancel := SBUTTON():Create(oDlg)
oSBtnCancel:cName := "oSBtnCancel"
oSBtnCancel:nLeft := 515
oSBtnCancel:nTop := 411
oSBtnCancel:nWidth := 52
oSBtnCancel:nHeight := 22
oSBtnCancel:lShowHint := .F.
oSBtnCancel:lReadOnly := .F.
oSBtnCancel:Align := 0
oSBtnCancel:lVisibleControl := .T.
oSBtnCancel:nType := 2
oSBtnCancel:bAction := {|| nOk := 0, oDlg:End() }

oDlg:Activate()

// Rollback da numeracao automatica.
If nOk == 0 .and. nOpc == 3
	While __lSX8
		RollBackSxe()
	Enddo
EndIf

// Gerar Titulos provisorios de recurso
If nOk == 1 .and. nOpc == 6
	HS_AHM40Fi()
	Return(nil)
EndIf

// Incluir
If nOk == 1 .and. nOpc > 2
	
	nGF5_IMARCA := aScan(oGF5:aHeader, {| aVet | aVet[2] == "GF5_IMARCA"} )
	nGF5_NREXTC := aScan(oGF5:aHeader, {| aVet | aVet[2] == "GF5_NREXTC"} )
	nGF5_SEQDES := aScan(oGF5:aHeader, {| aVet | aVet[2] == "GF5_SEQDES"} )
	
	nGF6_IMARCA := aScan(oGF6:aHeader, {| aVet | aVet[2] == "GF6_IMARCA"} )
	nGF6_NREXTC := aScan(oGF6:aHeader, {| aVet | aVet[2] == "GF6_NREXTC"} )
	nGF6_SEQDES := aScan(oGF6:aHeader, {| aVet | aVet[2] == "GF6_SEQDES"} )
	
	nGF7_IMARCA := aScan(oGF7:aHeader, {| aVet | aVet[2] == "GF7_IMARCA"} )
	nGF7_NREXTC := aScan(oGF7:aHeader, {| aVet | aVet[2] == "GF7_NREXTC"} )
	nGF7_SEQDES := aScan(oGF7:aHeader, {| aVet | aVet[2] == "GF7_SEQDES"} )
	
	dbselectarea("GF5")
	DBSetOrder(1)
	//Posiciona no Registro que esta na matriz
	For nContFor := 1 to len( oGF5:aCols )
		if DbSeek(xFilial("GF5")+oGF5:aCols[nContFor][nGF5_NREXTC]+oGF5:aCols[nContFor][nGF5_SEQDES]  )
			// So altero o STATUS se for 2-disp. para recurso ou 3-em recurso
			If GF5->GF5_STATUS $  "23"
				RecLock("GF5", .F.)
				if oGF5:aCols[nContFor][nGF5_IMARCA] == "LBTIK" .and. ( nOpc == 3 .or. nOpc == 4 )
					GF5->GF5_STATUS	:= "3" // EM RECURSO
					GF5->GF5_NUMREC	:= cGetNumRec
 				GF5->GF5_DATSTA	:= dDataBase
	 			GF5->GF5_HORSTA	:= Time()				
					nVlRecu         += GF5->GF5_VALGLO
					lTemRec			     	:= .t.
				elseif oGF5:aCols[nContFor][nGF5_IMARCA] == "LBNO" .or. nOpc == 5
					GF5->GF5_STATUS := "2" // DISPONIVEL PARA RECURSO
					GF5->GF5_NUMREC := ""
 				GF5->GF5_DATSTA	:= dDataBase
	 			GF5->GF5_HORSTA	:= Time()				
				endif
				MsUnlock()
			Else
				lTemBaixa	:= .t.
			endif
		EndIf
	next
	
	dbselectarea("GF6")
	DBSetOrder(1)
	//Posiciona no Registro que esta na matriz
	For nContFor := 1 to len( oGF6:aCols )
		if DbSeek(xFilial("GF6")+oGF6:aCols[nContFor][nGF6_NREXTC]+oGF6:aCols[nContFor][nGF6_SEQDES]  )
			If GF6->GF6_STATUS $ "23"
				RecLock("GF6", .F.)
				if oGF6:aCols[nContFor][nGF6_IMARCA] == "LBTIK" .and. ( nOpc == 3 .or. nOpc == 4 )
					GF6->GF6_STATUS	:= "3" // EM RECURSO
					GF6->GF6_NUMREC	:= cGetNumRec
	 			GF6->GF6_DATSTA	:= dDataBase					
 				GF6->GF6_HORSTA	:= Time()
					nVlRecu         += GF6->GF6_VALGLO
					lTemRec				:= .t.
 				GF6->GF6_HORSTA	:= Time()
	 			GF6->GF6_NUMREC	:= cGetNumRec
				elseif oGF6:aCols[nContFor][nGF6_IMARCA] == "LBNO" .or. nOpc == 5
					GF6->GF6_STATUS := "2" // DISPONIVEL PARA RECURSO
					GF6->GF6_NUMREC := ""
	 			GF6->GF6_DATSTA	:= dDataBase					
 				GF6->GF6_HORSTA	:= Time()
				endif
				MsUnlock()
			Else
				lTemBaixa	:= .t.
			endif
		EndIf
	next
	
	dbselectarea("GF7")
	DBSetOrder(1)
	//Posiciona no Registro que esta na matriz
	For nContFor := 1 to len( oGF7:aCols )
		if DbSeek(xFilial("GF7")+oGF7:aCols[nContFor][nGF7_NREXTC]+oGF7:aCols[nContFor][nGF7_SEQDES]  )
			If GF7->GF7_STATUS $ "23"
				RecLock("GF7", .F.)
				if oGF7:aCols[nContFor][nGF7_IMARCA] == "LBTIK" .and. ( nOpc == 3 .or. nOpc == 4 )
					GF7->GF7_STATUS	:= "3" // EM RECURSO
					GF7->GF7_NUMREC	:= cGetNumRec
 				GF7->GF7_DATSTA	:= dDataBase				
 				GF7->GF7_HORSTA	:= Time()
					lTemRec				:= .t.
					nVlRecu    += GF7->GF7_VALGLO
				elseif oGF7:aCols[nContFor][nGF7_IMARCA] == "LBNO" .or. nOpc == 5
					GF7->GF7_STATUS := "2" // DISPONIVEL PARA RECURSO
					GF7->GF7_NUMREC := ""
 				GF7->GF7_DATSTA	:= dDataBase				
 				GF7->GF7_HORSTA	:= Time()
				endif
				MsUnlock()
			Else
				lTemBaixa	:= .t.
			Endif
		EndIf
	next
EndIf

// Inclui ou altera o cabecalho de recursos
If lTemRec .and. nOk == 1
	RecLock( "GF0", nOpc == 3)
	GF0->GF0_FILIAL	:= xFilial("GF0")
	GF0->GF0_NUMREC	:= cGetNumRec
	GF0->GF0_CODCON	:= cCodConv
	GF0->GF0_QTDDES	:= nQtGF5 + nQtGF6 + nQtGF7
	GF0->GF0_DATREC	:= dDataBase
	GF0->GF0_LOGARQ	:= HS_LogArq()
	GF0->GF0_VLRECU := nVlRecu
	GF0->GF0_STATUS	:= "1" // EM RECURSO
	MsUnlock()
EndIf

// Excluir
// Lembre-se, para excluir um recurso, o STATUS das tabelas G5,6 e 7 devem retornar para "1" e nao pode
// haver nenhum item do recurso ja baixado.
If (nOpc == 5 .and. ! lTemBaixa) .or. ( ! lTemRec .and. nOpc > 3)
	If nOk == 1
		RecLock("GF0",.F.)
		dbDelete()
		MsUnlock()
	EndIf
EndIf

Return(nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Legenda da movimentacao                                                 ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function HS_AHM40Leg()
BrwLegenda(cCadastro,  STR0007, {	{"BR_VERDE"   , STR0017},; //"Legenda"###"Recurso em andamento"
                                  {"BR_AMARELO" , STR0018},;   //"Recurso Fechado"
                                  {"BR_VERMELHO", STR0036}} ) //"Recurso com títulos"
Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_DblClk º Autor ³Paulo jose          º Data ³  31/01/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Marca/Desmarca estrato                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_DblClk(oNewGetD, nCpoPosi)
Local lRet := .T.

If oNewGetD:aCols[oNewGetD:oBrowse:nAt,nCpoPosi] == "LBNO"
	oNewGetD:aCols[oNewGetD:oBrowse:nAt,nCpoPosi] := "LBTIK"
Else
	oNewGetD:aCols[oNewGetD:oBrowse:nAt,nCpoPosi] := "LBNO"
Endif

oNewGetD:oBrowse:Refresh()

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HS_AHM40FiºAutor  ³Alessandro Freire   º Data ³  13/04/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera os titulos Provisorios para o recurso                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION HS_AHM40Fi()

Local cPagHSP     := PadR( GetMV("MV_CPAGHSP"), TamSx3("E4_CODIGO")[1]	)
Local nI          := 0

Local aParcelas   := {}
Local cPrfTit     := ""
Local cNumTit			  := ""
Local cTipoTit		  := ""
Local cCliTit			  := ""
Local cLojaTit    := ""
Local cNatTit     := ""
Local cHisTit     := ""
Local cParcTit    := ""
Local nValTit     := 0, dVencTit := Ctod("")
Local cMsg								:= ""

cMsg := STR0019 // //"Esta rotina não poderá ser desfeita e o recurso ficará indisponível para outras atualizações."
cMsg += STR0020 // //" Confirma a operação?"
If ! MsgYesNo( cMsg, STR0021 ) // //"Atenção"
	Return(.f.)
EndIf

IF GF0->GF0_VLRECU <= 0
	HS_MsgInf(STR0038,STR0021,STR0008) //###"Atencao",###"Recursos" //"O valor do recurso está zerado. Erro de integridade"
	return(nil)
EndIf

DbSelectArea("GA9")
DbSetOrder(1)
DbSeek(xFilial("GA9") + GF0->GF0_CODCON)

If Empty(GA9->GA9_CODCLI)
	HS_MsgInf(STR0022 + AllTrim(GA9->GA9_CODCON) + "-" + AllTrim(GA9->GA9_NREDUZ) + STR0023, STR0021,STR0008) //###### //"Código do cliente "###" está em branco"//###"Atencao",###"Recursos"
	DbSelectArea("GF0")
	Return(.f.)
EndIf

DbSelectArea("SA1")
DbSetOrder(1)
If !DbSeek(xFilial("SA1") + PadR(AllTrim(GA9->GA9_CODCLI), Len(SA1->A1_COD)) + PadR(AllTrim(GA9->GA9_LOJA), Len(SA1->A1_LOJA)))
	HS_MsgInf(STR0024 + GA9->GA9_CODCLI + STR0025 + GA9->GA9_LOJA + STR0026, STR0021,STR0008) //######### //"Código do convênio como cliente:"###" Loja "###" não existe no cadastro de clientes."//###"Atencao",###"Recursos"
	DbSelectArea("GF0")
	Return(.F.)
EndIf

If Empty(SA1->A1_NATUREZ)
	HS_MsgInf(STR0027 + GA9->GA9_CODCLI + "-" + GA9->GA9_LOJA + STR0028,STR0021,STR0008) //###### //"Campo natureza do cliente "###" está vazio"//###"Atencao",###"Recursos"
	DbSelectArea("GF0")
	Return(.F.)
EndIf

aParcelas := Condicao(GF0->GF0_VLRECU, cPagHsp,0)
cPrfTit   := GetMv("MV_PRFRECU")
cNumTit			:= HS_E1Num(cPrfTit)
cTipoTit		:= "PR "
cCliTit			:= SA1->A1_COD
cLojaTit  := SA1->A1_LOJA
cNatTit   := SA1->A1_NATUREZ                             
cHisTit   := STR0029+GF0->GF0_NUMREC // //"Recurso "
cParcTit  := " "

For nI := 1 to Len( aParcelas )
	nValTit   := aParcelas[nI,2]
	dVencTit  := aParcelas[nI,1]		
	cParcTit  := Soma1( AllTrim(Str(nI-1)), 1 )
 // CRIA O TITULO NO CONTAS A RECEBER
	HS_MkTitCr( cPrfTit, cNumTit, cParcTit, cTipoTit, cNatTit, cCliTit, cLojaTit, nValTit, dVencTit, cHisTit, "HSPAHM40" )
Next nI

RecLock("GF0",.F.)
GF0->GF0_NRFATU := cNumTit
GF0->GF0_SERIE  := cPrfTit
MsUnlock()

HS_MsgInf( STR0030 + cPrfTit + STR0031 + cNumTit + STR0032,STR0021,STR0008 ) //###### //"Título: PREFIXO "###" NÚMERO criado com sucesso"//###"Atencao",###"Recursos"

Return(.t.)