#include "TbiConn.ch"
#include "TbiCode.ch"
#include "rwmake.ch"
#include "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ EISTMK1  ³ Autor ³ Business Intelligence   ³ Data ³ Jun/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Analise EIS de Telemarketing                   - EISTMK1     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para clientes Microsiga                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function EISTMK1(ParWF)
Local bMsg, Alias

Private dDataIni, cHoraIni
Private dEmiDe, dEmiAte, cTipo
Private _cNomeArq	:= "EISTMK1"
Private _cArqEIS	:= "EISTMK1"


If Select("SX6") <> 0 //via menu do Protheus
	cTipo := "M"
	cPerg := _cNomeArq
	ValidPerg()
	If !Pergunte(cPerg,.T.)
		Return
	EndIf
	dEmiDe      := mv_par01
 	dEmiAte     := mv_par02
Else  //Via Schedule do Workflow
	cTipo := "A"
	Prepare Environment Empresa ParWF[1] Filial ParWF[2]
	dEmiDe      := ParWF[3]		// Emissao de                          
	dEmiAte     := ParWF[4]		// Emissao Ate
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dDataIni        := dDataBase
cHoraIni        := Time()

If cTipo == "M"
   bMsg := {|msg| MsProcTxt(msg)}
   MSAguarde({|| _aProc(bMsg)}, "Processando . . . ")
Else
	_aProc()
Endif

U_GeraLog(_cNomeArq  , "MV_EISTMK1", {Dtoc(dEmiDe), Dtoc(dEmiAte)} )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ _aPROC   ³ Autor ³ Business Intelligence   ³ Data ³ Jun/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Importacao de Dados                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _aPROC(bMsg)
Local _cQuery	:= ""
Local _cNomeView
Local lProcessa	:= .F.

Private cEmpresa	:= ""

DbSelectArea("SM0")
DbSetOrder(1)
DbGoTop()

_cNomeView  := Trim(_cNomeArq) + "_VIEW"
_cQuery := " If Exists(SELECT * FROM sysobjects where name ='" + _cNomeView + "' and type = 'V')"
_cQuery += " DROP VIEW " + _cNomeView
TcSQLExec(_cQuery)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VIEW                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cQuery := " CREATE VIEW dbo." + _cNomeView + " AS"
If cTipo == "M"
	Eval(bMsg, _cNomeArq + '_View () / Empresa : ' + SM0->M0_CODIGO )
Endif

While !SM0->(Eof())
	lProcessa	:= .T.
	cEmpresa	:= SM0->M0_CODIGO

	If Len(_cQuery) > 40
		_cQuery += " UNION"
	Endif
	_cQuery += " SELECT "
	_cQuery += " A1_NOME NOME,"
	_cQuery += " F2_FILIAL  FILIAL,"
	_cQuery += " F2_EMISSAO EMISSAO,"
	_cQuery += " B1_DESC DESCPROD,"
	_cQuery += " E4_DESCRI CONDPAG,"
	_cQuery += " A1_EST ESTADO,"
	_cQuery += " ISNULL((SELECT A3_NOME FROM " + GETTAB("SA3",0)
		_cQuery += " WHERE SF2.F2_VEND1 = A3_COD "
		If GETTAB("SA3",1) == "E"
			_cQuery += " AND A3_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		_cQuery += " AND SF2.D_E_L_E_T_ <> '*'"
		_cQuery += " AND " + GETTAB("SA3",0) + ".D_E_L_E_T_ <> '*'"
		_cQuery += " ),'Vazio') AS VENDEDOR,"

//	_cQuery += " F2_VALBRUT BRUTO,"
	_cQuery += " (D2_TOTAL + D2_DESCON) BRUTO,"
	_cQuery += " D2_QUANT LIQUIDO_V,"
	_cQuery += " ' ' AS D_E_L_E_T_"
	_cQuery += " FROM " + GETTAB("SA1",0) + " SA1, " + GETTAB("SA3",0) + " SA3,"
	_cQuery +=   GETTAB("SB1",0) + " SB1, " + GETTAB("SD2",0) + " SD2, " + GETTAB("SE4",0) + " SE4,"
	_cQuery +=   GETTAB("SF2",0) + " SF2"
	_cQuery += " WHERE 	F2_DOC = D2_DOC"
	_cQuery += " AND F2_SERIE = D2_SERIE"
	_cQuery += " AND F2_CLIENTE = A1_COD"
	_cQuery += " AND F2_LOJA = A1_LOJA"
	_cQuery += " AND D2_COD = B1_COD"
	_cQuery += " AND F2_COND = E4_CODIGO"
	_cQuery += " AND A3_COD = F2_VEND1"
	_cQuery += " AND F2_EMISSAO BETWEEN '" + Dtos(dEmiDe) + "' AND '" + Dtos(dEmiAte) + "'"
	If GETTAB("SA1",1) == "E"
		_cQuery += " AND A1_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf
	If GETTAB("SA3",1) == "E"
		_cQuery += " AND A3_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf
	If GETTAB("SB1",1) == "E"
		_cQuery += " AND B1_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf
	If GETTAB("SD2",1) == "E"
		_cQuery += " AND D2_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf
	If GETTAB("SE4",1) == "E"
		_cQuery += " AND E4_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf
	If GETTAB("SF2",1) == "E"
		_cQuery += " AND F2_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf
	_cQuery += " AND SA1.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SA3.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SB1.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SD2.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SE4.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SF2.D_E_L_E_T_ <> '*'"

	DbSelectArea("SM0")
	DbSkip()
End

If lProcessa
	TcSQLExec(_cQuery)
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GETTAB   ³ Autor ³ Business Intelligence ³ Data ³ Mai/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna o nome da tabela atraves do SX2.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GETTAB(cAlias,nTipo)

Local cIndexX2 := CriaTrab(nil,.f.)

DbUseArea(.T., "DBFCDX", "SX2" + cEmpresa + "0", "SX2TMP",.T.,.T.)
DbSelectArea("SX2TMP")
IndRegua("SX2TMP",cIndexX2,"X2_CHAVE",,,,.F.)

DbSeek(cAlias)
If nTipo == 0
	cRetorno	:= Alltrim(X2_ARQUIVO)
Else
	cRetorno	:= X2_MODO
Endif

DbCloseArea()

Return(cRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VALIDPERG ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica as perguntas incluindo-as caso n„o existam        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg
   Local cAlias  := Alias()
   cPerg   := PADR(cPerg,6)
   //------------ Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
   aRegs   := {}                                                       
   IF "5.0" $ cVersao
      AADD(aRegs,{cPerg,"01","Data De          ?","mv_ch1","D", 8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","",""})
      AADD(aRegs,{cPerg,"02","Data Ate         ?","mv_ch2","D", 8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","",""})
   ENDIF
   IF "6.09" $ cVersao
      AADD(aRegs,{cPerg,"01","Data De          ?","","","mv_ch1","D", 8, 0, 0, "G", "", "mv_par01", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
      AADD(aRegs,{cPerg,"02","Data Ate         ?","","","mv_ch2","D", 8, 0, 0, "G", "", "mv_par02", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
   ENDIF
   dbSelectArea("SX1")
   dbSetOrder(1)
   For i:=1 to Len(aRegs)
      If !dbSeek(cPerg+aRegs[i,2])
         RecLock("SX1",.T.)
         For j:=1 to FCount()
            FieldPut(j,aRegs[i,j])
         Next
         MsUnlock()
      Endif
   Next
   dbSelectArea(cAlias)
Return