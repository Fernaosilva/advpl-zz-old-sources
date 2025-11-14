// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 08     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#Include "PROTHEUS.CH"
#Include "VEIXX016.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ VEIXX016 º Autor ³ Rafael             º Data ³  20/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Prioridade de Venda                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ nOpcG (2-Visualizar/4-Alterar/3-Incluir)                   º±±
±±º          ³ cTipo   - Reserva/Desreserva/Cancela/Finaliza              º±±
±±º			 ³ cNumtra - Nro do Atendimento                               º±±
±±º			 ³ cChasin - Chaint                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Veiculos -> Novo Atendimento                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VEIXX016(nOpcG,cTipo,cNumtra,cChasin)
//variaveis controle de janela
Local aObjects  := {} , aPosObj := {} , aPosObjApon := {} , aInfo := {}
Local aSizeAut  := MsAdvSize(.f.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local nCntTam   := 0
Local cQueryVVA := "VVA"
Local cQAliasVVA:= "SQLVVA"

Local cUsuRes   := ""
Local cUsuDes   := ""
Local lResvalid := .t.
Local cAtendRes := ""
Local dDtRes    := dDataBase
Local cHorTmp   := ""

Local aFilAtu   := FWArrFilAtu()
Local aSM0      := FWAllFilial( aFilAtu[3] , aFilAtu[4] , aFilAtu[1] , .f. )
Local cBkpFilAnt:= cFilAnt
Local nCont     := 0

Local lVVA_HORVAL := ( VVA->(FieldPos("VVA_HORVAL")) <> 0 )

Local aArea     := {}

Private cVisual := "R"
Private aResTem	:= {}
Private cAtend	:= cNumtra
Private cChaint	:= cChasin
Private nOpc	:= nOpcG
Private cAteAtu := ""
Private cStaAtu := ""

//GUARDA ALIAS ATUAL.
If !Empty(Alias())
	aArea := sGetArea(aArea,Alias())
EndIf
aArea := sGetArea(aArea,"VV0")
aArea := sGetArea(aArea,"VVA")
aArea := sGetArea(aArea,"VV1")

//verificar se existe chaint se nao pegar pelo atendimento.
if Empty(cChaint)
	dbSelectArea("VV0")
	dbSetOrder(1)
	if dbSeek(xFilial("VV0")+cAtend)
		DbSelectArea("VVA")
		DbSetOrder(1)
		if dbSeek(xFilial("VVA")+VV0->VV0_NUMTRA)
			dbSelectArea("VV1")
			dbSetOrder(1)
			IF dbSeek(xFilial("VV1")+VVA->VVA_CHAINT)
				cChaint := VV1->VV1_CHAINT
			Else
				MsgStop(STR0002,STR0004) //Veiculo não encontrado! / Atencao
				Return(.t.)
			EndIF
		EndIf
	EndIF
else
	dbSelectArea("VV1")
	dbSetOrder(1)
	If !dbSeek(xFilial("VV1")+cChaint)
		MsgStop(STR0002,STR0004)//Veiculo não encontrado! / Atencao
		Return(.t.)
	EndIf
EndIF
//valida se existe reserva para o veiculo

For nCont := 1 to Len(aSM0)

	cFilAnt := aSM0[nCont]

	If lVVA_HORVAL
		cQueryVVA := "SELECT VVA.VVA_NUMTRA , VVA.VVA_DATVAL AS DATVAL , VVA.VVA_HORVAL AS HORVAL FROM "+RetSqlName("VVA")+" VVA "
		cQueryVVA += "WHERE VVA.VVA_FILIAL='"+xFilial("VVA")+"' AND VVA.VVA_CHAINT='"+VV1->VV1_CHAINT+"' AND VVA.VVA_RESERV IN ('1','3') AND VVA.D_E_L_E_T_=' '"
	Else
		cQueryVVA := "SELECT VVA.VVA_NUMTRA , VV0.VV0_DATVAL AS DATVAL , VV0.VV0_HORVAL AS HORVAL FROM "+RetSqlName("VVA")+" VVA , "+RetSqlName("VV0")+" VV0 "
		cQueryVVA += "WHERE VVA.VVA_FILIAL='"+xFilial("VVA")+"' AND VVA.VVA_CHAINT='"+VV1->VV1_CHAINT+"' AND VVA.VVA_RESERV IN ('1','3') AND VVA.D_E_L_E_T_=' ' AND "
		cQueryVVA += "VV0.VV0_FILIAL=VVA.VVA_FILIAL AND VV0.VV0_NUMTRA=VVA.VVA_NUMTRA AND VV0.D_E_L_E_T_=' '"
	EndIf	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQueryVVA ), cQAliasVVA, .F., .T. )
	Do While !( cQAliasVVA )->( Eof() )
		If stod(( cQAliasVVA )->( DATVAL )) > dDataBase // data da reserva for maior
			//existe uma reserva valida para o veiculo.
			cAtendRes := ( cQAliasVVA )->( VVA_NUMTRA )
			lResvalid := .f.
			exit
		ElseIf stod(( cQAliasVVA )->( DATVAL )) == dDataBase // igual a data de hoje
			If ( cQAliasVVA )->( HORVAL ) > SUBSTR(TIME(),1,2)+SUBSTR(TIME(),4,2)//se a hora for maior que a hora atual
				//existe uma reserva valida para o veiculo.
				cAtendRes := ( cQAliasVVA )->( VVA_NUMTRA )
				lResvalid := .f.
				exit
			EndIf
		EndIf
		(cQAliasVVA)->( DBSkip() )
	EndDo
	( cQAliasVVA )->( dbCloseArea() )
	If !lResvalid
		Exit
	EndIf	

Next
cFilAnt := cBkpFilAnt

//Levanta prioridade de venda
FS_LEVANTA()

If !lResvalid
	if cNumtra <> cAtendRes
		MsgStop(STR0003+": "+cAtendRes,STR0004)//Existe reserva valida para o veiculo no atendimento: ### Atencao
		cVisual := ""
	EndIf
EndIF

// Configura os tamanhos dos objetos
aObjects := {}
AAdd( aObjects, { 05, 14 , .T. , .F. } ) 	//Cabecalho
AAdd( aObjects, { 01, 10 , .T. , .T. } )  	//list box
// Fator de reducao de 0.8
for nCntTam := 1 to Len(aSizeAut)
	aSizeAut[nCntTam] := INT(aSizeAut[nCntTam] * 0.8)
next
aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
aPosObj := MsObjSize (aInfo, aObjects,.F.)

IF cTipo$"0/1"
	DEFINE MSDIALOG oResTemp TITLE STR0001 FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] OF oMainWnd PIXEL // Prioridade de Venda
	
	@ aPosObj[1,1]+005,aPosObj[1,2]+005 SAY oStatus VAR (STR0006+alltrim(VV1->VV1_CHASSI)+Iif(!Empty(cStaAtu),STR0007+Alltrim(X3CBOXDESC("VRE_STATUS",cStaAtu)),"")+" "+IIf(cStaAtu=="1","( "+STR0005 +cAteAtu+" )","")) SIZE 300,08 OF oResTemp PIXEL
	
	@ aPosObj[1,1]+005,aPosObj[1,4]-045 BUTTON oSair PROMPT (STR0008) OF oResTemp SIZE 40,10 PIXEL ACTION (oResTemp:End())//SAIR
	@ aPosObj[1,1]+005,aPosObj[1,4]-105 BUTTON oReserva PROMPT (STR0009) OF oResTemp SIZE 50,10 PIXEL ACTION (FS_RESVEI("1"))//Reserva
	@ aPosObj[1,1]+005,aPosObj[1,4]-105 BUTTON oDesres PROMPT (STR0010) OF oResTemp SIZE 50,10 PIXEL ACTION (FS_DESRESER(aResTem[len(aResTem),12 ],"1"),FS_LEVANTA(.t.))//Desreservav
	@ aPosObj[1,1]+005,aPosObj[1,4]-165 BUTTON oRenRes PROMPT (STR0011) OF oResTemp SIZE 50,10 PIXEL ACTION (FS_RESVEI("2"))//Renovar Reserva
	oReserva:lVisible := .f.
	oDesres:lVisible := .f.
	oRenRes:lVisible := .f.
	If "R"$cVisual .AND. Alltrim(Str(nOpc))$"3/4"//reserva.
		oReserva:lVisible := .t.
	EndIF
	If "D"$cVisual .AND. Alltrim(Str(nOpc))$"3/4" //desreserva.
		oDesres:lVisible := .t.
	EndIF
	If "S"$cVisual .AND. Alltrim(Str(nOpc))$"3/4" //Renovar Reserva
		oRenRes:lVisible := .t.
	EndIF
	
	@ aPosObj[2,1]+002,aPosObj[2,2]+001 LISTBOX oLbResTemp FIELDS HEADER (STR0012),; //Filial
								(STR0013),; //Status
								(STR0014),; //Tipo
								(STR0015),; //Usuario Reserva
								(STR0016),; //Data Reserva
								(STR0017),; //Hora Reserva
								(STR0018),; //Usuario Desreserva
								(STR0019),; //Data Desreserva
								(STR0020),; //Hora Desreserva
								(STR0021),; //Tipo Desreserva
								(STR0022);  //Qtde Renovacao
								COLSIZES 70,50,50,50,50,50,50,50,50,50,50;
								SIZE aPosObj[2,4]-2,aPosObj[2,3]-aPosObj[1,3]-4 OF oResTemp PIXEL
	
	oLbResTemp:SetArray(aResTem)
	oLbResTemp:bLine := { || { 	aResTem[oLbResTemp:nAt,1 ] ,;
								Iif(!Empty(aResTem[oLbResTemp:nAt,2 ]),X3CBOXDESC("VRE_STATUS",aResTem[oLbResTemp:nAt,2 ]),""),;
								Iif(!Empty(aResTem[oLbResTemp:nAt,3 ]),X3CBOXDESC("VRE_TIPO",aResTem[oLbResTemp:nAt,3 ]),"")  ,;
								aResTem[oLbResTemp:nAt,4 ] ,;
								stod(aResTem[oLbResTemp:nAt,5 ]) ,;
								Transform(aResTem[oLbResTemp:nAt,6 ],"@R 99:99" ) ,;
								aResTem[oLbResTemp:nAt,7 ] ,;
								stod(aResTem[oLbResTemp:nAt,8 ]) ,;
								Transform(aResTem[oLbResTemp:nAt,9 ],"@R 99:99" ) ,;
								Iif(!Empty(aResTem[oLbResTemp:nAt,10 ]),X3CBOXDESC("VRE_TIPDES",aResTem[oLbResTemp:nAt,10]),"") ,;
								aResTem[oLbResTemp:nAt,11]}}
	
	ACTIVATE MSDIALOG oResTemp CENTER
Else
	If aResTem[len(aResTem),2]=="1"
		FS_DESRESER(aResTem[len(aResTem),12 ],cTipo)
	EndIF
EndIF
// Volta posicoes originais dos Arquivos
DbSelectArea("VV1")
sRestArea(aArea)
Return

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Funcao    | FS_RESVEI  | Autor | Rafael Goncalves      | Data | 21/07/10 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descricao | Realiza gravacao da prioridade de venda do veiculo.          |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
##|Parametros| cTipo - 1 gravacao/2-renovacao                               |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_RESVEI(cTipo)
Local nQtdRes := 0 //quantidade de reserva para o usuario.
Local nQtdRen := 0 //quantidade de Renovacao.
Local dDtRes := dDataBase
Local nHorRes := val(SUBSTR(TIME(),1,2)+SUBSTR(TIME(),4,2))
Local nMinDesr:= GetNewPar("MV_RESERVT",60)//parametro minutos para desrreserva
Local cHorTmp := ""
Local cQuery  := ""
Local cQAlias := "SQLVRE"
cQuery := "SELECT VRE.VRE_USURES , VRE.VRE_STATUS , VRE.VRE_DATDES , VRE.VRE_HORDES , VRE.VRE_NUMATE , VRE.VRE_CHAINT , VRE.VRE_QTDREN , VRE.R_E_C_N_O_ "
cQuery += "FROM "+RetSqlName("VRE")+" VRE WHERE VRE.VRE_FILIAL='"+xFilial("VRE")+"' AND "
cQuery += "VRE.D_E_L_E_T_=' ' ORDER BY VRE.R_E_C_N_O_"
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlias, .F., .T. )
Do While !( cQAlias )->( Eof() )
	//armazenar quantidade de reservas validas para o usuario.
	If ( cQAlias )->( VRE_USURES ) == __CUSERID
		IF ( cQAlias )->( VRE_STATUS ) == "1"
			dDtRes	:= stod(( cQAlias )->( VRE_DATDES ))
			If dDtRes == dDataBase // data da reserva for igual a data de hoje
				cHorTmp	:= strzero(( cQAlias )->( VRE_HORDES ),4)
				If cHorTmp > SUBSTR(TIME(),1,2)+SUBSTR(TIME(),4,2)//se a hora for maior que a hora atual
					nQtdRes += 1
				EndIf
			ElseIf dDtRes > dDataBase // data da reserva for maior que a data de hoje
				nQtdRes += 1
			EndIf
		EndIF
	EndIF
	
	IF cTipo="2"
		//armazena a quantidade de renovacao para o chaint do veiculo do atendimento atual.
		If cAtend==(cQAlias)->(VRE_NUMATE)//reservado para o atendimento atual
			IF ( cQAlias )->( VRE_CHAINT ) == cChaint
				If ( cQAlias )->( VRE_USURES ) == __CUSERID
					nQtdRen	:= ( cQAlias )->( VRE_QTDREN )+1
					IF ( cQAlias )->( VRE_STATUS ) == "1"
						dDtRes	:= stod(( cQAlias )->( VRE_DATDES ))
						If dDtRes == dDataBase // data da reserva for igual a data de hoje
							cHorTmp	:= strzero(( cQAlias )->( VRE_HORDES ),4)
							If cHorTmp > SUBSTR(TIME(),1,2)+SUBSTR(TIME(),4,2)//se a hora for maior que a hora atual
								DbSelectArea("VAI")
								DbSetOrder(4)
								If DbSeek( xFilial("VAI") + __CUSERID )
									IF VAI->VAI_RESREN < nQtdRen
										MsgStop(STR0023,STR0004)//Excedeu limite de renovacao de reservas! ### /Andre
										( cQAlias )->( DbCloseArea() )
										Return
									Else
										//realiza o cancelamento da reserva
										FS_DESRESER(( cQAlias )->( R_E_C_N_O_ ),"1")
									EndIf
								EndIF
							EndIf
						ElseIf dDtRes > dDataBase // data da reserva for maior que a data de hoje
							DbSelectArea("VAI")
							DbSetOrder(4)
							If DbSeek( xFilial("VAI") + __CUSERID )
								IF VAI->VAI_RESREN < nQtdRen
									MsgStop(STR0023,STR0004)//Excedeu limite de renovacao de reservas! ### Andre
									( cQAlias )->( DbCloseArea() )
									Return
								Else
									//realiza o cancelamento da reserva
									FS_DESRESER(( cQAlias )->( R_E_C_N_O_ ),"1")
								EndIf
							EndIF
						EndIf
					EndIF
				Else
					nQtdRen := 0
				EndIf
			EndIF
		EndIF
	EndIf
	
	( cQAlias )->( DbSkip() )
EndDo
( cQAlias )->( DbCloseArea() )

DbSelectArea("VAI")
DbSetOrder(4)
If DbSeek( xFilial("VAI") + __CUSERID )
	if cTipo="2"
		IF VAI->VAI_RESREN < nQtdRen
			MsgStop(STR0023,STR0004)//Excedeu limite de renovacao de reservas! ### Atencao ### Andre
			Return
		EndIF
	Else
		IF VAI->VAI_RESQTD < nQtdRes
			MsgStop(STR0024,STR0004)//Excedeu limite de reservas simultanea! ### Atencao ### Andre
			Return
		EndIF
	EndIF
EndIF

dbSelectArea("VV0")
dbSetOrder(1)
dbSeek(xFilial("VV0")+cAtend)

nHorDesr := nHorRes

IF nMinDesr > 0
	//calcula dias adicionais
	nHorDesr := val(SUBSTR(strzero(nHorRes,4),1,2)+"00")
	nTotMin := ((nHorDesr/100)*60)+Val(SUBSTR(strzero(nHorRes,4),3,2))
	nTDes :=((nMinDesr+nTotMin)/60)/24
	nDiasDes := int(nTDes)
	dDatDesr := dDataBase+nDiasDes
	IF dDatDesr <> dDataBase
		nMinDesr := (((nTDes-nDiasDes)*24)*60)
	EndIF
	//calcula hora
	nM := ( Val(SUBSTR(strzero(nHorRes,4),3,2)) + nMinDesr )
	nX := ( nM / 60 )
	nH := Int(nX)
	nM := ( ( nX - nH ) * 60 )
	If dDatDesr <> dDataBase
		nHorDesr:=0
	EndIF
	nHorDesr := ( nHorDesr + ( nH * 100 ) ) + nM
EndIf

//grava prioridade de venda do veiculo.
DbSelectArea("VRE")
RecLock("VRE",.T.)
VRE->VRE_FILIAL := xFilial("VRE")
VRE->VRE_CHAINT := cChaint
VRE->VRE_STATUS := "1"//RESERVADO
VRE->VRE_TIPO   := "1"//RESERVA TEMPORARIA
VRE->VRE_FILATE := VV0->VV0_FILIAL
VRE->VRE_NUMATE := cAtend
VRE->VRE_USURES := __CUSERID
VRE->VRE_DATRES := dDataBase
VRE->VRE_HORRES := nHorRes
VRE->VRE_USUDES := __CUSERID
VRE->VRE_DATDES := dDatDesr
VRE->VRE_HORDES := nHorDesr
VRE->VRE_TIPDES := "0"//AUTOMATICA
VRE->VRE_QTDREN := nQtdRen
MsUnlock()

FS_LEVANTA(.t.)

Return

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Funcao    | VX016VALID | Autor | Andre Luis Almeida    | Data | 20/07/10 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descricao | Valida se o Veiculo pode ser selecionado/faturado, verifica  |##
##|          | se existe prioridade de venda -> reserva temporaria          |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX016VALID(cNumAte,cChaInt)
Local lRet    := .t.
Local dDtRes  := dDataBase
Local cHorTmp := ""
Local cMsg    := ""
Local cQuery  := ""
Local cQAlias := "SQLVRE"
If !Empty(cNumAte)
	cQuery := "SELECT VRE.R_E_C_N_O_ AS RECVRE FROM "+RetSqlName("VRE")+" VRE WHERE VRE.VRE_FILIAL='"+xFilial("VRE")+"' AND "
	cQuery += "VRE.VRE_CHAINT<>'"+cChaInt+"' AND VRE.VRE_STATUS='1' AND VRE.VRE_NUMATE='"+cNumAte+"' AND VRE.D_E_L_E_T_=' '"
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlias, .F., .T. )
	Do While !( cQAlias )->( Eof() )
		FS_DESRESER(( cQAlias )->( RECVRE ),"1") // Desreserva pelo Usuario ( Prioridade de Venda )
		( cQAlias )->( DbSkip() )
	EndDo
	( cQAlias )->( DbCloseArea() )
EndIf
If !Empty(cChaInt)
	cQuery := "SELECT VRE.R_E_C_N_O_ AS RECVRE , VRE.VRE_NUMATE , VRE.VRE_USURES , VRE.VRE_DATDES , VRE.VRE_HORDES FROM "+RetSqlName("VRE")+" VRE WHERE "
	cQuery += "VRE.VRE_FILIAL='"+xFilial("VRE")+"' AND VRE.VRE_CHAINT='"+cChaInt+"' AND VRE.VRE_STATUS='1' AND VRE.VRE_NUMATE<>'"+cNumAte+"' AND VRE.D_E_L_E_T_=' '"
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlias, .F., .T. )
	Do While !( cQAlias )->( Eof() )
		dDtRes	:= stod(( cQAlias )->( VRE_DATDES ))
		If dDtRes == dDataBase // data da reserva for igual a data de hoje
			cHorTmp	:= strzero(( cQAlias )->( VRE_HORDES ),4)
			If cHorTmp > SUBSTR(TIME(),1,2)+SUBSTR(TIME(),4,2)//se a hora da reserva for maior que a hora atual
				lRet := .f.
			EndIf
		ElseIf dDtRes > dDataBase // data da reserva for maior que a data de hoje
			lRet := .f.
		EndIf
		If !lRet
			VV1->(DbSetOrder(1))
			VV1->(DbSeek(xFilial("VV1")+cChaInt))
			VV2->(DbSetOrder(1))
			VV2->(DbSeek(xFilial("VV2")+VV1->VV1_CODMAR+VV1->VV1_MODVEI))
			cMsg := STR0025 +CHR(13)+CHR(10)+CHR(13)+CHR(10) //Veiculo com Prioridade de Venda! Impossivel continuar.
			cMsg += "  - "+ STR0026 +": "+Alltrim(VV1->VV1_CHASSI)+" - "+VV1->VV1_CODMAR+" "+Alltrim(VV1->VV1_MODVEI)+" - "+Alltrim(VV2->VV2_DESMOD)+CHR(13)+CHR(10)//Veiculo
			cMsg += "  - "+ STR0027 +": "+( cQAlias )->( VRE_NUMATE )+CHR(13)+CHR(10)//Atendimento
			cMsg += "  - "+ STR0028 +": "+( cQAlias )->( VRE_USURES )+" - "+UsrRetName(( cQAlias )->( VRE_USURES ))+CHR(13)+CHR(10)//Usuario
			cMsg += "  - "+ STR0029 +": "+Transform(stod(( cQAlias )->( VRE_DATDES )),"@D")+" "+Transform(( cQAlias )->( VRE_HORDES ),"@R 99:99")+STR0030 //Validade / hs
			MsgStop(cMsg,STR0004) // Atencao
			Exit
		Else
			FS_DESRESER(( cQAlias )->( RECVRE ),"0") // Desreserva Automatica ( Prioridade de Venda )
		EndIf
		( cQAlias )->( DbSkip() )
	EndDo
	( cQAlias )->( DbCloseArea() )
EndIf
Return(lRet)

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Funcao    | FS_DESRESER| Autor | Rafael Goncalves      | Data | 21/07/10 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descricao | Desreserva ( Prioridade de Venda )                           |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_DESRESER(nRecVRE,cTipDes)
DbSelectArea("VRE")
DbGoTo(nRecVRE)
RecLock("VRE",.f.)
VRE->VRE_STATUS := "0" // Desreserva
VRE->VRE_TIPDES := cTipDes
If cTipDes == "1" // Pelo Usuario
	VRE->VRE_USUDES := __cUserID
	VRE->VRE_DATDES := dDataBase
	VRE->VRE_HORDES := Val(Substr(Time(),1,2)+Substr(Time(),4,2))
EndIf
MsUnLock()
Return()

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Funcao    | FS_LEVANTA | Autor | Rafael Goncalves      | Data | 21/07/10 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descricao | Carrega Reservas Temporarias                                 |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_LEVANTA(lChama)
Local cQuery    := "SQL"
Local cSQLAlias := "SQLALIAS"
Local aFilAtu   := FWArrFilAtu()
Local aSM0      := FWAllFilial( aFilAtu[3] , aFilAtu[4] , aFilAtu[1] , .f. )
Local cBkpFilAnt:= cFilAnt
Local nCont     := 0
Local _ni       := 0
Local aFiliais  := {}
Default lChama  := .f.
aResTem := {}

For nCont := 1 to Len(aSM0)
	cFilAnt := aSM0[nCont]
	aAdd(aFiliais,{ xFilial("VV9") , FWFilialName() })
Next
cFilAnt := cBkpFilAnt

cQuery := "SELECT VRE.VRE_STATUS , VRE.VRE_NUMATE , VRE.VRE_USUDES , VRE.VRE_DATDES , VRE.VRE_HORDES , VRE.VRE_TIPDES , VRE.VRE_FILATE , VRE.VRE_TIPO , VRE.VRE_USURES , VRE.VRE_DATRES , VRE.VRE_HORRES , VRE.VRE_QTDREN , VRE.R_E_C_N_O_ FROM "+RetSqlName("VRE")+" VRE "
cQuery += "WHERE VRE.VRE_CHAINT='"+cChaint+"' AND VRE.VRE_FILIAL='"+xFilial("VRE")+"' AND VRE.D_E_L_E_T_=' ' ORDER BY VRE.R_E_C_N_O_"
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSQLAlias , .F., .T. )
While !( ( cSQLAlias )-> (eof() ) )
	//Verifica ultimo status do veiculo para exibir botoes corretos
	If (cSQLAlias)->(VRE_STATUS)=="1"
		If cAtend==(cSQLAlias)->(VRE_NUMATE)//reservado para o atendimento atual
			dDtRes	:= stod(( cSQLAlias )->( VRE_DATDES ))
			If dDtRes == dDataBase // data da reserva for igual a data de hoje
				cHorTmp	:= strzero(( cSQLAlias )->( VRE_HORDES ),4)
				If cHorTmp > SUBSTR(TIME(),1,2)+SUBSTR(TIME(),4,2)//se a hora for maior que a hora atual
					//habilita botao desreservar e o botao renovar reserva
					cVisual := "DS"
				Else
					FS_DESRESER(( cSQLAlias )->( R_E_C_N_O_ ),"0")
				EndIf
			ElseIf dDtRes > dDataBase // data da reserva for maior que a data de hoje
				//habilita botao desreservar e o botao renovar reserva
				cVisual := "DS"
			ElseIf dDtRes < dDataBase // data da reserva for menor que a data de hoje
				FS_DESRESER(( cSQLAlias )->( R_E_C_N_O_ ),"0")
			EndIf
		Else //reservado em outro atendimento permite somente visualizar
			cVisual := ""
		EndIF
	ElseIf( cSQLAlias)->(VRE_STATUS)<>"1" //habilita botao reservar
		cVisual := "R"
	EndIF
	cAteAtu:=(cSQLAlias)->(VRE_NUMATE) //grava ultimo atendimento para exibir na tela.
	cStaAtu:=(cSQLAlias)->(VRE_STATUS) //grava o ultimo status para exibir na tela.
	_ni := aScan(aFiliais,{|x| x[1] == (cSQLAlias)->(VRE_FILATE) })
	aAdd(aResTem, { IIf(_ni>0,(cSQLAlias)->(VRE_FILATE)+" - "+aFiliais[_ni,2],(cSQLAlias)->(VRE_FILATE)) , (cSQLAlias)->(VRE_STATUS) , (cSQLAlias)->(VRE_TIPO) ,(cSQLAlias)->(VRE_USURES)+" - "+UsrRetName((cSQLAlias)->(VRE_USURES)),(cSQLAlias)->(VRE_DATRES),(cSQLAlias)->(VRE_HORRES),(cSQLAlias)->(VRE_USUDES)+" - "+UsrRetName((cSQLAlias)->(VRE_USUDES)),(cSQLAlias)->(VRE_DATDES),(cSQLAlias)->(VRE_HORDES),(cSQLAlias)->(VRE_TIPDES),(cSQLAlias)->(VRE_QTDREN),(cSQLAlias)->(R_E_C_N_O_ ) })
	(cSQLAlias)->( DBSkip() )
enddo
( cSQLAlias )->( dbCloseArea() )

If Len(aResTem)<=0
	//12 - RECNO
	aAdd(aResTem, {"","","","","","","","","","",0,"" })
EndIF

If lChama
	oLbResTemp:SetArray(aResTem)
	oLbResTemp:bLine := { || { 	aResTem[oLbResTemp:nAt,1 ] ,;
								Iif(!Empty(aResTem[oLbResTemp:nAt,2 ]),X3CBOXDESC("VRE_STATUS",aResTem[oLbResTemp:nAt,2 ]),""),;
								Iif(!Empty(aResTem[oLbResTemp:nAt,3 ]),X3CBOXDESC("VRE_TIPO",aResTem[oLbResTemp:nAt,3 ]),"")  ,;
								aResTem[oLbResTemp:nAt,4 ] ,;
								stod(aResTem[oLbResTemp:nAt,5 ]) ,;
								Transform(aResTem[oLbResTemp:nAt,6 ],"@R 99:99" ) ,;
								aResTem[oLbResTemp:nAt,7 ] ,;
								stod(aResTem[oLbResTemp:nAt,8 ]) ,;
								Transform(aResTem[oLbResTemp:nAt,9 ],"@R 99:99" ) ,;
								Iif(!Empty(aResTem[oLbResTemp:nAt,10 ]),X3CBOXDESC("VRE_TIPDES",aResTem[oLbResTemp:nAt,10]),"") ,;
								aResTem[oLbResTemp:nAt,11]}}
	oReserva:lVisible := .f.
	oDesres:lVisible  := .f.
	oRenRes:lVisible  := .f.
	
	If "R"$cVisual .AND. Alltrim(Str(nOpc))$"3/4" //reserva.
		oReserva:lVisible := .t.
	EndIF
	If "D"$cVisual .AND. Alltrim(Str(nOpc))$"3/4" //desreserva.
		oDesres:lVisible := .t.
	EndIF
	If "S"$cVisual .AND. Alltrim(Str(nOpc))$"3/4" //Renovar Reserva
		oRenRes:lVisible := .t.
	EndIF
	
	oStatus:Refresh()
	oDesres:Refresh()
	oRenRes:Refresh()
	oResTemp:Refresh()
EndIf

Return