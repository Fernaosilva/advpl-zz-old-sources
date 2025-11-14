#INCLUDE "sm2m090.ch"
#include "Protheus.ch"
#include "sdic.ch"
#include "FWMVCDEF.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2M090  ³ Autor ³ Daniel Matos          ³ Data ³ 22-09-2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacionamento Produto X Fornecedor                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ First                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM2M090(cNomArq,cNomArq1,cNomArq2,cTipo)

Local aCpoBrw :=	{{ "TRB_MARK"   ,, " "          ,  " " },;
					 { "TRB_CODIGO" ,, STR0001     , "@!" },; //"Código"
					 { "TRB_DESCRI" ,, STR0002  , "@!" } } //"Descrição"
Local aButton := {}					 
Local aIndBrw :=	{STR0001,STR0002} //"Descrição"

Local cCombo := ""
Local cPesquisa := Space(50)
Local nOpcA := 0
Local oDlg, oCombo
Local cRotBkp
Local oMainApp
Local aAreaSB1 := SB1->(GetArea())
Private cMarca := GetMark()

If cTipo=="F" .And. !M->A1_FORNEC == "S"
	Aviso(STR0003,STR0004,{STR0005}) //"Atenção"###"Pessoa deverá ser um Fornecedor!"###"OK"
	Return
EndIf

//Se vazio
If Select("TRB") == 0
	//Cria arquivo de trabalho se estiver vazio
	FCriaArq(cNomArq,cNomArq1,cNomArq2)
	//Insere dados no arquivo de trabalho
	If cTipo == "P"
		FGravArqP()
	Else
		FGravArqF()	
	EndIf
Else
	//Refaz Marcação
	RefazMarca(cMarca)
EndIf

Aadd(aButton,{ "PRODUTO",{||AltProdFor(cTipo)} ,STR0015}) //"Alterar Prod. X Fornec."

DEFINE MSDIALOG oDlg TITLE STR0006 FROM 030,15 TO 470,630 PIXEL //"Produto X Fornecedor"

@ 15, 05 SAY STR0007 Of oDlg PIXEL //"Pesquisa"
@ 25, 05 MSCOMBOBOX oCombo VAR cCombo ITEMS aIndBrw SIZE 76 ,50 OF oDlg PIXEL    
@ 25, 85 MSGET oPesquisa VAR cPesquisa Picture '@' Of oDlg PIXEL SIZE 120,9

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com os fornecedores                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMainApp := GetMainApp()
cRotBkp := oMainApp:cFunName
oMainApp:cFunName := "SM2M090"
oMark := MsSelect():New("TRB","TRB_MARK",,aCpoBrw,,cMarca,{ 40, 05, 200, 300 },,,)
oMainApp:cFunName := cRotBkp

oMark:oBrowse:Refresh()
oMark:bAval               := { || M2090Marca(cMarca,oMark) }
oMark:oBrowse:lhasMark    := .F.
oMark:oBrowse:lCanAllmark := .T.

oCombo:bLostFocus := { || FSeekMsSel(cCombo,cPesquisa,aIndBrw) }
oPesquisa:bLostFocus := { || FSeekMsSel(cCombo,cPesquisa,aIndBrw) }

oMark:oBrowse:Refresh(.T.)

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg, { || (nOpcA:=1,oDlg:End()) }, { || oDlg:End() },,aButton)

//Se houver arquivo de trabalho, apaga arquivo e índices referentes
If nOpcA == 0 .And. Select("TRB") > 0
	dbSelectArea("TRB")
	dbCloseArea()

	Ferase(cNomArq+GetDBExtension())
	Ferase(cNomArq1+OrdBagExt())
	Ferase(cNomArq2+OrdBagExt())
EndIf

RestArea(aAreaSB1)

Return



Static Function FCriaArq(cNomArq,cNomArq1,cNomArq2)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Função para criar arquivo de trabalho                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aStru := {}

Aadd( aStru,{ "TRB_MARK"   ,"C",   2,0})
Aadd( aStru,{ "TRB_CODIGO" ,"C",  15,0})
Aadd( aStru,{ "TRB_DESCRI" ,"C",  50,0})

cNomArq  := CriaTrab(aStru,.T.)
cNomArq1 := Subs(cNomArq,1,7)+"A"
cNomArq2 := Subs(cNomArq,1,7)+"B"

DbUseArea(.T.,,cNomArq,"TRB",.F.,.F.)
//Índice 1
IndRegua("TRB",cNomArq1,"TRB_CODIGO",,,OemToAnsi(STR0008)) //"Indexando Arquivo..." //"Indexando Arquivo..."
//Índice 2
IndRegua("TRB",cNomArq2,"TRB_DESCRI",,,OemToAnsi(STR0008)) //"Indexando Arquivo..." //"Indexando Arquivo..."
dbClearIndex()
dbSetIndex(cNomArq1+OrdBagExt())
dbSetIndex(cNomArq2+OrdBagExt())

Return Nil



Static Function FGravArqP()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Função para gravar arquivo de trabalho                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aAreAtu:=GetArea()
Local aAreSA1:={}
Local lMark:=.F.

dbSelectArea("SA1")
aAreSA1:=GetArea()
dbGoTop()


While !Eof()

	   	lMark:=.F.
				   
	    If !SA1->A1_FORNEC == "S"
			dbSelectArea("SA1")
			dbSkip()										    
			Loop
	    EndIf   
	    
	    If cEmpAnt <> Alltrim(SA1->A1_FILIAL)
	    	dbSelectArea("SA1")
			dbSkip()										    
			Loop
	    EndIf   
	    
	    dbSelectArea("SA5")
	    dbSetOrder(2)
	    If dbSeek(xFilial("SA5")+M->B1_CODPROD+SA1->A1_PESSOA)
	    	lMark:=.T.
	    EndIf
								   
		RecLock("TRB",.T.)
		TRB->TRB_MARK   := Iif(lMark,cMarca,"  ")
		TRB->TRB_CODIGO := SA1->A1_PESSOA
		TRB->TRB_DESCRI := SA1->A1_NOME
		MsUnlock()

	dbSelectArea("SA1")
	dbSkip()
EndDo
RestArea(aAreAtu)
RestArea(aAreSA1)

Return Nil



Static Function FGravArqF()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Função para gravar arquivo de trabalho                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aAreAtu:=GetArea()
Local aAreSB1:={}
Local lMark:=.F.

dbSelectArea("SB1")
aAreSB1:=GetArea()
dbGoTop()
	
While !Eof()

	   	lMark:=.F.
	    
	    dbSelectArea("SA5")
	    dbSetOrder(2)
	    If dbSeek(xFilial("SA5")+SB1->B1_CODPROD+M->A1_PESSOA)
	    	lMark:=.T.
	    EndIf

	    If cEmpAnt <> Alltrim(SB1->B1_FILIAL)
	    	dbSelectArea("SB1")
			dbSkip()
			Loop
	    EndIf

		RecLock("TRB",.T.)
		TRB->TRB_MARK   := Iif(lMark,cMarca,"  ")
		TRB->TRB_CODIGO := SB1->B1_CODPROD
		TRB->TRB_DESCRI := SB1->B1_DESCRI
		MsUnlock()

	dbSelectArea("SB1")
	dbSkip()
EndDo

RestArea(aAreAtu)
RestArea(aAreSB1)

Return Nil



Function M2A090Inc(cCodigo,cTipo)

dbSelectArea("TRB")
dbGoTop()
While ( !Eof() )

	If cTipo=="F" .And. !SA1->A1_FORNEC == "S"
		Exit	
	EndIf

	dbSelectArea("SA5")
	dbSetOrder(2)
	If dbSeek(xFilial("SA5")+Iif(cTipo=="P",cCodigo,TRB->TRB_CODIGO)+Iif(cTipo=="P",TRB->TRB_CODIGO,cCodigo))
		If Empty(TRB->TRB_MARK)
			Reclock("SA5",.F.)
			dbDelete()
			MsUnlock()
		EndIf
	Else
		If !Empty(TRB->TRB_MARK)
			Reclock("SA5",.T.)
			SA5->A5_FILIAL  := xFilial("SA5")
			SA5->A5_FORNECE := Iif(cTipo=="P",TRB->TRB_CODIGO,cCodigo)
			SA5->A5_PRODUTO := Iif(cTipo=="P",cCodigo,TRB->TRB_CODIGO)
			MsUnlock()
		EndIf
	EndIf

	dbSelectArea("TRB")
	dbSkip()
EndDo

Return Nil




Static Function M2090Marca(cMarca,oMark)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Função para marcar arquivo de trabalho e objeto           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local lMarca := Iif( TRB->TRB_MARK <> cMarca, .T., .F.)
Local nRecno := TRB->( Recno() )

If TRB->( ! EoF() )

	TRB->( dbGoTo(nRecno) )
	
	RecLock( "TRB", .F. )
	TRB->TRB_MARK := Iif( lMarca, cMarca, "  " )
	TRB->( MsUnlock() )
	
	oMark:oBrowse:Refresh()
	
EndIf

Return( .T. ) 




Static Function RefazMarca(cMarca)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Refaz marcação quando já existe o arquivo de trabalho     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("TRB")
dbGoTop()

While TRB->( ! EoF() )

	RecLock( "TRB", .F. )
	TRB->TRB_MARK := Iif( !Empty(TRB->TRB_MARK), cMarca, "  " )
	TRB->( MsUnlock() )
	
	TRB->(dbSkip())
	
EndDo

dbGoTop()

Return( .T. )



Static Function FSeekMsSel(cCombo,cPesquisa,aIndBrw)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Função para pesquisar no arquivo de trabalho              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local nSeek := aScan(aIndBrw,{|x|AllTrim(x)==cCombo})

dbSelectArea("TRB")
dbSetOrder(nSeek)
dbSeek(AllTrim(cPesquisa))

oMark:oBrowse:Refresh(.T.)

Return Nil



Function M2A090Vali(cCodPro,cCodFor)

Local aAreAtu:=GetArea()
Local aAreSA5:={}
Local lRet:=.T.

If GetMv("Mv_ProFor") == "S"
	dbSelectArea("SA5")
	aAreSA5:=GetArea()
	dbSetOrder(2)
	If !dbSeek(xFilial("SA5")+cCodPro+cCodFor)
		Aviso(STR0003,STR0009,{STR0005}) //"Atenção"###"Produto Inválido. Não existe a relação Produto X Fornecedor!"###"OK"
		lRet:=.F.
	EndIf
EndIf

RestArea(aAreAtu)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AltProdFor ºAutor  ³David Moraes       º Data ³  11/09/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Altera o cadastro do Produto X Fornecedor                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AltProdFor(cTipo)
Local oModel     := FWLoadModel("SM2A210")

If cTipo == "F" 
	SA5->(DbSetOrder(1))
	If SA5->(DbSeek(xFilial("SA5")+M->A1_PESSOA+TRB->TRB_CODIGO))
		
		oModel:SetOperation(MODEL_OPERATION_UPDATE)//Alterar
		oModel:Activate()		
		
		FWExecView(STR0016, "SM2A210",MODEL_OPERATION_UPDATE, , , , , , , , , oModel)
	Else
		Help(2,STR0010,STR0011,STR0012) //"Produto não cadastrado na rotina Produto X Fornecedor"#""Favor cadastrar o Produto para o fornecedor."
	EndIf
Else
	SA5->(DbSetOrder(1))
	If SA5->(DbSeek(xFilial("SA5")+SubStr(TRB->TRB_CODIGO,1,6)+M->B1_CODPROD))
		
		oModel:SetOperation(MODEL_OPERATION_UPDATE)//Alterar
		oModel:Activate()		

		FWExecView(STR0016, "SM2A210",MODEL_OPERATION_UPDATE, , , , , , , , , oModel)
	Else
		Help(2,STR0010,STR0013,STR0014) //"Fornecedor não cadastrado na rotina Produto X Fornecedor"#"Favor cadastrar o Fornecedor para o Produto."
	EndIf
EndIf

Return	