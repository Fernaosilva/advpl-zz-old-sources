#INCLUDE "rwmake.ch"
#include "topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUFAT15  ³AUTOR: ³Antonio Domingos       ³DATA: ³ 15/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Movimentação das linhas de produção						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ U_ALUFAT15										 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Onsite                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA              			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function ALUFAT15
LOCAL cString := "PB7"
LOCAL _cFiltro
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private cCadastro := "Movimentação das linhas de produção"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta um aRotina proprio                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private aRotina := { {"Pesquisar","AxPesqui",0,1} ,;
{"Visualizar","AxVisual",0,2} ,;
{"Incluir","AxInclui",0,3} ,;
{"Alterar","U_ALTPB7",0,4} ,;
{"Excluir","U_delpb7",0,5} ,;
{"Finalizar","U__CrwEFin()",0,6},;
{"Estornar","U__ESTPB7()",0,7},;    
{"Legenda",'U_LEGLINHA',0,8}}

Private _aCores := { {'PB7_STATUS = "A"', 'BR_VERDE' },;    // ABERTO
                     {'PB7_STATUS = "F"', 'BR_VERMELHO' }} // FECHADO


Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

DbSelectArea("PBA")
DbSetOrder(1)

dbSelectArea(cString)
dbSetOrder(1)

_cPerg   := "ALUFAT15"
AJUSTASX1()
If pergunte(_cPerg,.T.)

    If mv_par01 = 1 //Mostra todas as linhas 
		_cFiltro := 'PB7_FILIAL==xFilial("PB7") .AND. PBA->(DbSeek(xFilial("PBA")+PB7->PB7_CODONS+__cUserID)) '                                                                                                                                                                                                                                                 
    Elseif mv_par01 =2    //Mostra todas as linhas abertas
		_cFiltro := 'PB7_FILIAL==xFilial("PB7") .AND. PBA->(DbSeek(xFilial("PBA")+PB7->PB7_CODONS+__cUserID).AND.PB7->PB7_STATUS = "A") '                                                                                                                                                                                                                                                 
    Endif

	MsFilter(_cFiltro)

	mBrowse( 6,1,22,75,"PB7",,,,,, _aCores)

	MsFilter()
Endif

Return

User Function LEGLINHA()

BrwLegenda("STATUS LINHA","Legenda",{	{"BR_VERDE"		,"EM ABERTO"   },;
									    {"BR_VERMELHO"	,"FECHADO"}})

Return(.T.)


//Incluido por Alexandre - InnTecNet - 06/02/2008

//ROTINA DE ALTERACAO

User Function ALTPB7()
LOCAL cString := "PB7"
_nRecno:=Recno()                               

If PB7->PB7_STATUS # "A"
	Alert("Este item nao pode ser alterado, pois esta fechado")
Else

	dbSelectArea("PB6")
	dbSetOrder(4)
	dbSeek(xFilial("PB6")+PB7->PB7_NUMPRC)

	If !Eof()
		Alert("Existe processo em andamento, nao pode ser alterado")
	Else
		AxAltera(cString,_nRecno,4)
	EndIf
EndIf

Return

//ROTINA DE EXCLUSAO

User Function delpb7()
LOCAL cString := Alias()
_nRecno:=Recno()

If PB7->PB7_STATUS # "A"
	Alert("Este item nao pode ser excluido, pois esta fechado")
Else
	dbSelectArea("PB6")
	dbSetOrder(4)
	dbSeek(xFilial("PB6")+PB7->PB7_NUMPRC)

	If !Eof()
		Alert("Existe processo em andamento, nao pode ser excluido")
	Else
		dbSelectArea(cString)
		nOpca:=0
		nOpca:=AxDeleta(cString,_nRecno,5)
	EndIf
EndIf

Return

//Termino da inclusao do Alexandre - InnTecNet

//ROTINA DE FINALIZAR

User function _CrwEFin()

Local _aPB7GetArea := PB7->(GetArea())
Local _aPB6GetArea := PB6->(GetArea())
Local _cNumPRC:=PB7->PB7_NUMPRC
Local _nQtdEnv:=CriaVar("PB6_QUANT")
If PB7->PB7_STATUS='F'
   Alert("Este Item já foi finalizado!!")
   Return
Endif
      IF !MsgBox('Continua com o fechamento do processo ' +PB7->PB7_NUMPRC+'?',"","YESNO")
      Return
      Endif
Begin Transaction

//AMARRANDO O MOVIMENTO WIP AO PROCESSO DA LINHA DE PRODUÇÃO
PB6->(dbSetOrder(4))
If PB6->(dbSeek(xFilial("PB6")+_cNumPRC))
	While !PB6->(Eof()) .And.PB6->PB6_NUMPRC=_cNumPRC .AND.;
		PB7->(PB7_FILIAL+PB7_CODONS+PB7_CODPRO+PB7_CODLIN) == PB6->(PB6_FILIAL+PB6_CODONS+PB6_CODPRO+PB6_CODLIN)
		If !Empty(PB6->PB6_QUANT)
			_nQtdEnv:=_nQtdEnv+(PB6->PB6_QUANT*IF(PB6->PB6_TIPOMV="REQ",1,-1))
		EndIf
		PB6->(DbSkip())
	EndDo
EndIf

If !Empty(_nQtdEnv)
	//FINALIZANDO O MOVIMENTO DA LINHA
	PB7->(RecLock("PB7",.F.))
	PB7->PB7_DATAFI := dDataBase
	PB7->PB7_HORAFI := Substr(time(),1,5)
	PB7->PB7_USUFIM := Subs(cUsuario,7,15)
	PB7->PB7_STATUS := "F"  // F-FECHADO
	PB7->(MsUnLock())
	
	//INCLUINDO O MOVIMENTO DE FECHAMENTO DAS LINHAS
	PB8->(RecLock("PB8",.T.))
	PB8->PB8_FILIAL := PB7->PB7_FILIAL
	PB8->PB8_CODONS := PB7->PB7_CODONS
	PB8->PB8_CODLIN := PB7->PB7_CODLIN
	PB8->PB8_CODPRO := PB7->PB7_CODPRO
	PB8->PB8_QTDENV := _nQtdEnv
	PB8->PB8_DTFECH := dDatabase
	PB8->PB8_HRFECH := Time()
	PB8->PB8_USUFEC := Substr(cUsuario,7,15)
	PB8->PB8_NUMPRC := _cNumPrc
	PB8->PB8_STATUS := "P" // Pendente
	PB8->(MsUnLock())
Else
    Alert("Não existe movimento!!")
EndIf

End Transaction

RestArea(_aPB6GetArea)
RestArea(_aPB7GetArea)

Return
****************************************************************************************
//Monta uma consulta para o produto no cadastro de amarracao linhaXproduto
****************************************************************************************
//Incluido por Alexandre - InnTecNet - 06/02/2008

User Function MontaF3(_cCodOns)
_aoldArea:=GetArea()
_cCodOns:= M->PB7_CODONS

If SELECT("TBF3") <> 0
	TBF3->(dbCloseArea())
EndIf

CQUERY := " SELECT MAX(PB5.PB5_CODPRO) AS CODPRO, SB1.B1_DESC FROM "+ CHR(13)+ CHR(10)
CQUERY += RETSQLNAME('PB5')+" PB5, "+RETSQLNAME('SB1')+" SB1"+ CHR(13)+ CHR(10)
CQUERY += " WHERE PB5.PB5_FILIAL =  '"+xFilial('PB5')+"' "+ CHR(13)+ CHR(10)
CQUERY += " AND PB5.PB5_CODONS   =  '"+_cCodOns+"' "+ CHR(13)+ CHR(10)
CQUERY += " AND PB5.PB5_STATUS   =  'E' "+ CHR(13)+ CHR(10)
CQUERY += " AND PB5.D_E_L_E_T_   <> '*' "+ CHR(13)+ CHR(10)
CQUERY += " AND PB5.PB5_CODPRO   =  SB1.B1_COD"+ CHR(13)+ CHR(10)
CQUERY += " AND SB1.B1_FILIAL =  '"+xFilial('SB1')+"' "+ CHR(13)+ CHR(10)
CQUERY += " AND SB1.D_E_L_E_T_   <> '*' "+ CHR(13)+ CHR(10)

CQUERY += " GROUP BY B1_DESC "+ CHR(13)+ CHR(10)

memowrite("F3.SQL",cQuery)

cQuery := CHANGEQUERY(cQuery)

TcQuery cQuery ALIAS TBF3 NEW

Cria_TMP2()

_aCampos:= {}

AADD(_aCampos,{"CODIGO",   "PRODUTO"})
AADD(_aCampos,{"DESCRICAO","DESCRICAO"})

PRIVATE oDlgPR,oSBtn1
oDlgPR := MSDIALOG():Create()
oDlgPR:cName := "oDlgPR"
oDlgPR:cCaption := "Cadastro de Produto"
oDlgPR:nLeft := 0
oDlgPR:nTop := 0
oDlgPR:nWidth := 487
oDlgPR:nHeight := 334
oDlgPR:lShowHint := .F.
oDlgPR:lCentered := .F.

oSBtn1 := SBUTTON():Create(oDlgPR)
oSBtn1:cName := "oSBtn1"
oSBtn1:cCaption := "Ok"
oSBtn1:nLeft := 413
oSBtn1:nTop := 277
oSBtn1:nWidth := 52
oSBtn1:nHeight := 22
oSBtn1:lShowHint := .F.
oSBtn1:lReadOnly := .F.
oSBtn1:Align := 0
oSBtn1:lVisibleControl := .T.
oSBtn1:nType := 1
oSBtn1:bAction := {|| Close(oDlgPR) }

obrw:=Iw_browse(001,005,137,385,'TMPGT2',,, _aCampos )

oDlgPR:Activate()

_cProduto:=TMPGT2->CODIGO

//M->PB7_CODPRO :=_cProduto
dbCloseArea("TMPGT2")
RestArea(_aoldArea)
Return(_cProduto)


**************************************************************************
Static Function Cria_TMP2()   
**************************************************************************
_aTMP:={}
AADD(_aTMP,{"CODIGO","C",15,0})
AADD(_aTMP,{"DESCRICAO","C",30,0})
_cTMP2:=CriaTrab(_aTMP,.t.)

DbUseArea(.T., ,_cTmp2,"TMPGT2",.F.,.F.)

DbSelectArea('TMPGT2')    

_cIndex:='CODIGO'

IndRegua('TMPGT2',_cTmp2,_cIndex,,,'Arquivo de Trabalho')

dbSelectArea("TBF3")

While !Eof()
	
	dbSelectArea("TMPGT2")
	RecLock("TMPGT2",.T.)
		TMPGT2->CODIGO := TBF3->CODPRO
		TMPGT2->DESCRICAO:= TBF3->B1_DESC
	MsUnLock()
	
	dbSelectArea("TBF3")
	dbSkip()
End

dbCloseArea("TBF3")

dbSelectArea("TMPGT2")
 
dbGoTOP()

Return


User Function VldLinha()
_aOldArea:=GetArea()
_cCodOns:= M->PB7_CODONS
_cCodLin:=M->PB7_CODLIN


dbSelectArea("PB7")    
DbSetOrder(1)
dbSeek(xFilial("PB7")+_cCodOns + _cCodLin)
While !Eof() .AND._cCodOns + _cCodLin=PB7->PB7_CODONS+PB7->PB7_CODLIN
	If PB7->PB7_STATUS # "F" 
		_cCodLin:= "   "
		Exit
	EndIf
	dbSkip()
End

If Empty(_cCodLin)
	Alert("Ja existe uma linha aberta para este Codigo On Site")
EndIf
RestARea(_aOldArea)
Return(_cCodLin)



***********************
User function _ESTPB7()
***********************

Local _aPB7GetArea := PB7->(GetArea())
Local _aPB6GetArea := PB6->(GetArea())
Local _cNumPRC:=PB7->PB7_NUMPRC
Local _nQtdEnv:=CriaVar("PB6_QUANT")
If PB7->PB7_STATUS<>'F'
   Alert("Este item nao foi finalizado!! Nao pode ser estornado!!")
   Return
Endif
IF !MsgBox('Continua com o estorno do processo ' +PB7->PB7_NUMPRC+'?',"","YESNO")
   Return
Endif

DbSelectArea("PB8")
DbSetOrder(1)
If DbSeek(xFilial("PB8") + PB7->PB7_CODONS + PB7->PB7_CODLIN + PB7->PB7_CODPRO + PB7->PB7_NUMPRC)
   If PB8->PB8_STATUS <> "P" 
      Alert("Movimento ja apurado. Nao pode ser estornado!!")
      Return
   Endif   
Endif

Begin Transaction

PB7->(RecLock("PB7",.F.))
PB7->PB7_DATAFI := Ctod("00/00/00")
PB7->PB7_HORAFI := ""
PB7->PB7_USUFIM := ""
PB7->PB7_STATUS := "A"  
PB7->(MsUnLock())
	
DbSelectArea("PB8")
DbSetOrder(1)
If DbSeek(xFilial("PB8") + PB7->PB7_CODONS + PB7->PB7_CODLIN + PB7->PB7_CODPRO + PB7->PB7_NUMPRC)
   Reclock("PB8",.f.)
   PB8->(DbDelete())
   PB8->(MsUnLock())
Else
   Alert("Nao existe movimento!!")
EndIf

End Transaction

RestArea(_aPB6GetArea)
RestArea(_aPB7GetArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Luis Alberto           ³ Data ³ 14/10/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1 ()

PutSx1(_cPerg,"01","Status da linha","","","mv_cha","N",01,0,0,"C","","   ","","","mv_par01","Todas","","","","Abertas","","","","","","","","","","","",{"",""},{},{})


Return (.t.)
