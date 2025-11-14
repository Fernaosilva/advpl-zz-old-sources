#INCLUDE "QDOA170.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³QDOA170   ³ Autor ³ Eduardo de Souza        ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ SigaQdo Viewer                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ QDOA170()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAQDO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³  Data  ³ BOPS ³ Programador ³Alteracao                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MenuDef()                


Private aRotina     := {{ OemToAnsi(STR0002),"QD170Pesq" ,0 ,1},; // "Pesquisar"
					 { OemToAnsi(STR0003),"QD170Visu" ,0 ,2},; // "Visualizar"
					 { OemToAnsi(STR0004),"QD170Baixa",0 ,7},; // "Baixar"
					 { OemToAnsi(STR0017),"QD170Filtr",0 ,7},; // "Filtro"
					 { OemToAnsi(STR0005),"QD170Legen",0 ,7,,.F.}}  // "Legenda"
					 
If ExistBlock("QDO170BROW")
	ExecBlock("QDO170BROW", .F., .F.)	
Endif

/*If nModulo == 52											//Eliminado pois chamava função GETNEWPASS não mais existente
	aAdd(aRotina, { OemToAnsi(STR0020),"QD170APSW",0 ,6})
Endif
*/
Return aRotina

Function QDOA170()

Local aUsrMat:= QA_USUARIO()

Private nOrd        :=  1
Private nOrdPesq    :=  1
Private lChk        := .F.
Private cArqTRB     := .F.
Private Inclui      := .F.
Private lSolicitacao:= .F.
Private lPendBai    := .F.
Private cCadastro   := OemToAnsi(STR0001)  //"Controle de Documentos - Viewer"
Private cMatFil     := aUsrMat[2]
Private cMatCod     := aUsrMat[3]
Private cMatDep     := aUsrMat[4]
Private aRotina     := MenuDef()
Private lTrat:= GetMv("MV_QDOQDG",.T.,.F.)

LjMsgRun(OemToAnsi(STR0010),OemToAnsi(STR0011),{|| QD170MBrow() }) // "Selecionando Documentos" ### "Aguarde..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o arquivo Temporario     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->(dbCloseArea())
fErase(cArqTRB+GetDBExtension())
fErase(cArqTRB+OrdBagExt())

DbSelectArea("QD1")
DbSetOrder(1)
Set Filter To

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³QD170MBrow³ Autor ³ Eduardo de Souza      ³ Data ³ 02/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria Browser                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QD170MBrow()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QDOA170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function QD170MBrow()

Local aSeek   	:= {}
Local aFields 	:= {}
Local aIndex  	:= {}

QD170CTRB()

Aadd(aFields,{OemToAnsi(STR0013),"TRB_DOCTO" ,TamSx3("QDH_DOCTO")[3] ,TamSx3("QDH_DOCTO")[1] ,TamSx3("QDH_DOCTO")[2] ,"@!"}) // "Documento"
Aadd(aFields,{OemToAnsi(STR0014),"TRB_RV"    ,TamSx3("QDH_RV")[3]    ,TamSx3("QDH_RV")[1]    ,TamSx3("QDH_RV")[2]    ,"@!"}) // "Revisao"
Aadd(aFields,{OemToAnsi(STR0015),"TRB_TITULO",TamSx3("QDH_TITULO")[3],TamSx3("QDH_TITULO")[1],TamSx3("QDH_TITULO")[2],"@!"}) // "Titulo"
Aadd(aFields,{OemToAnsi(STR0016),"TRB_CODTP" ,TamSx3("QDH_CODTP")[3] ,TamSx3("QDH_CODTP")[1] ,TamSx3("QDH_CODTP")[2] ,"@!"}) // "Tipo Docto"

DbSelectArea("QDH")
DbSetOrder(1)

DbSelectArea("TRB")
dbGoTop()

Aadd( aSeek, { STR0013+" + "+STR0014				, { {"","C",16,0,STR0013,,},{"","C",03,0,STR0014,,     					 }},1 } )
Aadd( aSeek, { STR0012+" + "+STR0013+" + "+STR0014	, { {"","C",01,0,STR0012,,},{"","C",16,0,STR0013,,},{"","C",03,0,STR0014,,}},2 } )
Aadd( aSeek, { STR0018								, { {"","C",06,0,STR0016,,   	   		            						 }},3 } )

Aadd( aIndex, "TRB_DOCTO+TRB_RV" )
Aadd( aIndex, "TRB_PENDEN+TRB_DOCTO+TRB_RV" )
Aadd( aIndex, "TRB_CODTP" )

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("TRB")
oBrowse:SetQueryIndex(aIndex)
oBrowse:SetTemporary(.T.)
oBrowse:SetSeek(,aSeek)
oBrowse:SetFields(aFields)

oBrowse:AddLegend( "TRB_PENDEN =='B'", "GREEN"	, STR0006 ) // "Leitura Baixada"
oBrowse:AddLegend( "TRB_PENDEN =='P'" ,"RED"	, STR0007 ) // "Leitura Pendente"

oBrowse:SetFilterDefault("Alltrim(TRB_CODTP) <> ' '")
oBrowse:aFilterDefault := {} // Remove os filtros padroes criados com base nas legendas

OBrowse:Activate()


Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³QD170CTRB ³ Autor ³ Eduardo de Souza      ³ Data ³ 02/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria a estrutura temporaria do arquivo de trabalho         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QD170CTRB()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QDOA170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function QD170CTRB(cFilAdc)

Local aTam    := {}
Local aCampos := {}
Local lFutura := QDH->(FieldPos("QDH_FUTURA")) > 0

#IFDEF TOP
	Local cQuery  := ""
#ELSE	
	Local cFiltro := ""
#ENDIF

Default cFilAdc := ""

If Select('TRB') > 0 
	TRB->(dbCloseArea())
Endif

aTam:= TamSX3("QDH_FILIAL")
Aadd(aCampos,{"TRB_FILIAL","C",aTam[1],aTam[2]})

aTam:= TamSX3("QDH_DOCTO")
Aadd(aCampos,{"TRB_DOCTO","C",aTam[1],aTam[2]})

aTam:= TamSX3("QDH_RV")
Aadd(aCampos,{"TRB_RV","C",aTam[1],aTam[2]})

aTam:= TamSX3("QDH_TITULO")
Aadd(aCampos,{"TRB_TITULO","C",aTam[1],aTam[2]})

aTam:= TamSX3("QDH_CODTP")
Aadd(aCampos,{"TRB_CODTP","C",aTam[1],aTam[2]})

aTam:= TamSX3("QD1_PENDEN")
Aadd(aCampos,{"TRB_PENDEN","C",aTam[1],aTam[2]})

cArqTRB := CriaTrab(aCampos,.T.)
DbUseArea(.T.,,cArqTRB,"TRB",.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criando indices para arquivo temporário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "TRB" )
IndRegua( "TRB", cArqTRB+"1", "TRB_DOCTO+TRB_RV",,,"Documento + Revisao" )
IndRegua( "TRB", cArqTRB+"2", "TRB_PENDEN+TRB_DOCTO+TRB_RV",,,"Status da Pendencia + Documento + Revisao" )	
IndRegua( "TRB", cArqTRB+"3", "TRB_CODTP",,,"Tipo de Documento" )	
dbClearIndex()
dbSetIndex( cArqTRB+"1" + OrdBagExt() ) 
dbSetIndex( cArqTRB+"2" + OrdBagExt() ) 
dbSetIndex( cArqTRB+"3" + OrdBagExt() )

                            

DbSetOrder(1)
DbGotop()

#IFDEF TOP

	If TcSrvType() != "AS/400"
		cQuery := "SELECT QDH.QDH_FILIAL,QDH.QDH_DOCTO,QDH.QDH_RV,QDH.QDH_TITULO,QDH.QDH_CODTP,QD1.QD1_PENDEN"
		cQuery += " FROM " + RetSqlName("QD1")+" QD1, "
		cQuery += RetSqlName("QDH") + " QDH "
		cQuery += "WHERE "   
		cQuery += "QD1.QD1_FILMAT = '"  +cMatFil+"' "
		cQuery += "AND QD1.QD1_MAT = '"     +cMatCod+"' "
		cQuery += "AND QD1.QD1_TPPEND = 'L  ' AND QD1.QD1_SIT <> 'I' "
		cQuery += "AND ( QD1.QD1_TPDIST = '1' OR QD1.QD1_TPDIST = '3' ) "
		cQuery += "AND QD1.D_E_L_E_T_ <> '*' " 
		If lFutura
			cQuery += "AND ((QDH.QDH_OBSOL <> 'S' AND QDH.QDH_DTVIG <= '"+Dtos(dDataBase)+"' AND QDH.QDH_FUTURA <> 'G') OR (QDH.QDH_OBSOL = 'S' AND QDH.QDH_DTLIM >= '"+Dtos(dDataBase)+"')) "
		Else
			cQuery += "AND ((QDH.QDH_OBSOL <> 'S' AND QDH.QDH_DTVIG <= '"+Dtos(dDataBase)+"') OR (QDH.QDH_OBSOL = 'S' AND QDH.QDH_DTLIM >= '"+Dtos(dDataBase)+"')) "
		EndIf
		cQuery += "AND (QDH.QDH_CANCEL <> 'S' OR (QDH.QDH_CANCEL = 'S' AND QDH.QDH_STATUS <> 'L  ')) "
		cQuery += "AND QDH.QDH_STATUS = 'L  ' "
		cQuery += "AND QDH.QDH_FILIAL = QD1.QD1_FILIAL "
		cQuery += "AND QDH.QDH_DOCTO = QD1.QD1_DOCTO "
		cQuery += "AND QDH.QDH_RV = QD1.QD1_RV "
		cQuery += "AND QDH.D_E_L_E_T_ <> '*' "
		
		If !Empty(cFilAdc)
			cQuery += "AND "+cFilAdc
		Endif
		
		cQuery += " ORDER BY " + SqlOrder("QD1_PENDEN+QDH_DOCTO+QDH_RV")
				
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'QDH_TRB', .F., .T.)

		DbSelectArea("QDH_TRB")
		DbGotop()
		While ("QDH_TRB")->(!Eof())
			RecLock("TRB",.T.)
			TRB->TRB_FILIAL:= ("QDH_TRB")->QDH_FILIAL
			TRB->TRB_DOCTO := ("QDH_TRB")->QDH_DOCTO
			TRB->TRB_RV    := ("QDH_TRB")->QDH_RV
			TRB->TRB_TITULO:= ("QDH_TRB")->QDH_TITULO
			TRB->TRB_CODTP := ("QDH_TRB")->QDH_CODTP
			TRB->TRB_PENDEN:= ("QDH_TRB")->QD1_PENDEN
			TRB->(MsUnLock())
			QDH_TRB->(DbSkip())
		EndDo
		QDH_TRB->(dbCloseArea())
	EndIf
#ELSE
	DbSelectArea("QDH")
	DbSetOrder(1)
	If lFutura
		cFiltro := '((QDH->QDH_OBSOL <> "S" .And. Dtos(QDH->QDH_DTVIG) <= "'+Dtos(dDataBase)+'" .And. QDH->QDH_FUTURA <> "G") .Or. (QDH->QDH_OBSOL == "S" .And. Dtos(QDH->QDH_DTLIM) >= "'+Dtos(dDataBase)+'")) .And. '
	Else
		cFiltro := '((QDH->QDH_OBSOL <> "S" .And. Dtos(QDH->QDH_DTVIG) <= "'+Dtos(dDataBase)+'") .Or. (QDH->QDH_OBSOL == "S" .And. Dtos(QDH->QDH_DTLIM) >= "'+Dtos(dDataBase)+'")) .And. '
	EndIf
	cFiltro += 'QDH->QDH_CANCEL <> "S" .Or. (QDH->QDH_CANCEL == "S" .And. QDH->QDH_STATUS <> "L  ") .And. ' 
	cFiltro += 'QDH->QDH_STATUS == "L  "'
	DBSetFilter({|| &(cFiltro)},cFiltro)

	DbSelectArea("QD1")
	DbSetOrder(1)
	cFiltro:= 'QD1->QD1_TPPEND == "L  " .And. QD1->QD1_SIT <> "I" .And.'                          
	cFiltro+= '( QD1->QD1_TPDIST == "1" .OR. QD1->QD1_TPDIST == "3" ) .And.'
	cFiltro+= 'QD1->QD1_FILMAT == "'+cMatFil+'" .And. '
	cFiltro+= 'QD1->QD1_MAT == "'+cMatCod+'"'
	DBSetFilter({|| &(cFiltro)},cFiltro)
	dbGoTop()
		
	While QD1->(!Eof())
		If QDH->(MSSeek(xFilial("QDH")+QD1->QD1_DOCTO+QD1->QD1_RV))
			RecLock("TRB",.T.)
			TRB->TRB_FILIAL:= QDH->QDH_FILIAL
			TRB->TRB_DOCTO := QDH->QDH_DOCTO
			TRB->TRB_RV    := QDH->QDH_RV
			TRB->TRB_TITULO:= QDH->QDH_TITULO
			TRB->TRB_CODTP := QDH->QDH_CODTP
			TRB->TRB_PENDEN:= QD1->QD1_PENDEN
			TRB->(MsUnLock())
		EndIf
		QD1->(DbSkip())
	EndDo
	DbSelectArea("QDH")
	DbClearFilter()
	DbSelectArea("QD1")
	
#ENDIF

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³QD170Pesq ³ Autor ³ Eduardo de Souza      ³ Data ³ 03/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pesquisa no arquivo temporario                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QD170Pesq()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QDOA170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function QD170Pesq()

Local oDlg
Local oBtn1
Local oBtn2
Local oOrd
Local cOrd    := " "
Local nOpcao  := 0
Local cTexto  := Space(20)
Local aOrd    := {OemToAnsi(STR0013)+" + "+OemToAnsi(STR0014),;// "Documento" ### Revisao"
						 OemToAnsi(STR0012)+" + "+OemToAnsi(STR0013)+" + "+OemToAnsi(STR0014),; // "Status da Pendencia" ### "Documento" ### "Revisao"
						 OemToAnsi(STR0018)}  // "Tipo de Documento"

DEFINE MSDIALOG oDlg FROM 000,000 TO 100,490 PIXEL TITLE OemToAnsi(STR0002) // "Pesquisar"

@ 005,005 COMBOBOX oOrd VAR cOrd ITEMS aOrd SIZE 206,36 PIXEL OF oDlg ;
				ON CHANGE (nOrdPesq:= oOrd:nAt)

@ 022,005 MSGET cTexto SIZE 206,010 OF oDlg PIXEL

DEFINE SBUTTON oBtn1 FROM 005,215 TYPE 1 PIXEL ENABLE OF oDlg ;
			ACTION ( nOpcao:=1,oDlg:End() )

DEFINE SBUTTON oBtn2 FROM 020,215 TYPE 2 PIXEL ENABLE OF oDlg ;
			ACTION oDlg:End()

oOrd:nAt:= nOrdPesq

ACTIVATE MSDIALOG oDlg CENTERED

If nOpcao == 1
	If TRB->(IndexOrd()) <> nOrdPesq
		TRB->(DbSetOrder(nOrdPesq))
	EndIf
	If !Empty(AllTrim(cTexto))
		TRB->(DbSeek(RTrim(cTexto)))
	EndIf
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ QD170Visu  ³ Autor ³ Eduardo de Souza   ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Visualizacao de Docto e Cadastro na opcao detalhes        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QD170Visu()                 				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QDOA170                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function QD170Visu()

If QDH->(MSSEEK(TRB->TRB_FILIAL+TRB->TRB_DOCTO+TRB->TRB_RV))
	QD050Telas("QDH",QDH->(Recno()),2)
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³QD170Baixa³ Autor ³ Eduardo de Souza        ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Baixa Pendencia de Leitura                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ QD170Baixa()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ QDOA170                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function QD170Baixa()

If TRB->TRB_PENDEN == "P"
	If QDH->(MSSEEK(TRB->TRB_FILIAL+TRB->TRB_DOCTO+TRB->TRB_RV))
		lPendBai:= .T.
		If QD050Telas( "QDH",QDH->(Recno()),2,lPendBai) == 1
			RecLock("TRB",.F.)
			TRB->TRB_PENDEN:= "B"
			MsUnlock()
		EndIf		
		lPendBai:= .F.
	EndIf
Else
	Help(" ",1,"QDOJABX") // "Documento ja baixado anteriormente"
	Return .F.
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	  ³ QD170Filtr ³ Autor ³ Eduardo de Souza   ³ Data ³ 04/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao  ³ Filtra Lancamentos                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	  ³ QD170Filtr()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		  ³ QDOA170                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function QD170Filtr()

Local oDlg
Local oBtn1
Local oBtn2
Local oQD2
Local oChk
Local nOrdAux  	:= nOrd
Local cQD2     	:= ""
Local aCbQD2   	:= {}
Local aCbOrdQD2	:= {}
Local nCnt     	:= 0
Local cFiltro  	:= ""
Local cFilAux  	:= TRB->(DbFilter())
Local lChkAux  	:= lChk
Local nOpcao	:= 0

DbSelectArea("TRB")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega array Tipo de Documento que eh utilizado no ComboBox³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QD2->(MSSEEK(xFilial("QD2")))
nCnt:= 2
Aadd(aCbQD2, {"Todos", " "})
Aadd(aCbOrdQD2, aCbQD2[1][1])
While QD2->(!Eof())
	Aadd(aCbQD2, {QD2->QD2_CODTP+" - "+QD2->QD2_DESCTP, QD2->QD2_CODTP})
	Aadd(aCbOrdQD2, aCbQD2[nCnt][1])
	nCnt++
	QD2->(DbSkip())
Enddo

DEFINE MSDIALOG oDlg FROM 000,000 TO 100,490 PIXEL TITLE OemToAnsi(STR0017) // "Filtro"

@ 005,003 TO 030,211 LABEL OemToAnsi(STR0018) OF oDlg PIXEL // "Tipo de Documentos"
@ 014,006 COMBOBOX oQD2 VAR cQD2 ITEMS aCbOrdQD2 SIZE 203,036 OF oDlg PIXEL

@ 038,005 CHECKBOX oChk VAR lChk PROMPT OemToAnsi(STR0019) SIZE 092,010 OF oDlg PIXEL // "Somente Lancamentos Pendentes"

DEFINE SBUTTON oBtn1 FROM 005,215 TYPE 1 PIXEL ENABLE OF oDlg ACTION ( nOpcao:=1,nOrd:= oQD2:nAt,oDlg:End() )
DEFINE SBUTTON oBtn2 FROM 020,215 TYPE 2 PIXEL ENABLE OF oDlg ACTION ( nOpcao:=2,oDlg:End() )

oQD2:nAt:= nOrd

ACTIVATE MSDIALOG oDlg CENTERED

If nOpcao == 1
	If lChk
		cFiltro:= "QD1.QD1_PENDEN = 'P'"
	EndIf
	If nOrd > 1
		If lChk
			cFiltro+= " AND "
		EndIf
		cFiltro+= "QDH.QDH_CODTP = '"+aCbQD2[nOrd][2]+"'"
	EndIf

	QD170CTRB(cFiltro)
	TRB->(DbGotop())
	
	If TRB->(Eof()) .And. TRB->(Bof())
		Help(" ",1,"QD170NFILT") // "Nao existem dados para o filtro selecionado."
		lChk:= lChkAux
		nOrd:= nOrdAux
		oBrowse:SetFilterDefault(cFilAux)
		QD170CTRB()
		TRB->(DbGotop())		
	EndIf

EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	  ³ QD170Legen ³ Autor ³ Eduardo de Souza   ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao  ³ Legenda do Browser                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	  ³ QD170Legen()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		  ³ QDOA170                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function QD170Legen()

Local aLegenda := { {"ENABLE" , OemtoAnsi(STR0006)},;	// "Leitura Baixa"
							{"DISABLE", OemtoAnsi(STR0007)}}	// "Leitura Pendente"

BrwLegenda(cCadastro,OemToAnsi(STR0005),aLegenda) // "Legenda"

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	  ³ QD170APSW  ³ Autor ³ Eduardo de Souza   ³ Data ³ 30/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao  ³ Alteracao de Senha                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	  ³ QD170APSW()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		  ³ QDOA170                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
/*Function QD170APSW() 					//eliminado pois a função getnewpass não existe mais.
Local cMestra

IF cMestra = "******"
	GetNewPass(.T.)            
Else
	GetNewPass(cUserName,.T.) 
Endif	

Return
*/