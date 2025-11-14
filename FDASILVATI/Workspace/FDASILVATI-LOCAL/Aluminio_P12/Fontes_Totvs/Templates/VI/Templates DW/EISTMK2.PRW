#include "TbiConn.ch"
//#include "rwmake.ch"
#include "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ EISTMK2  ³ Autor ³ Business Intelligence   ³ Data ³ Jun/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Analise EIS de Telemarketing - Atendimentos    - EISTMK2     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para clientes Microsiga                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function EISTMK2(ParWF)
Local bMsg, Alias

Private dDataIni, cHoraIni
Private dEmiDe, dEmiAte, cTipo
Private _cNomeArq	:= "EISTMK"
Private _cArqEIS	:= "EISTMK"

If Select("SX6") <> 0
	cTipo := "M"
	cPerg := _cNomeArq
	ValidPerg()
	If !Pergunte(cPerg,.T.)
		Return
	EndIf
	dEmiDe      := mv_par01
 	dEmiAte     := mv_par02
Else                       
//    ParWF:={"99","01","01/01/03","31/12/03"}
	cTipo := "A"
	Prepare Environment Empresa ParWF[1] Filial ParWF[2]
	dEmiDe      := CTOD(ParWF[3])		// Emissao de
	dEmiAte     := CTOD(ParWF[4])		// Emissao Ate
EndIf

ChkTemplate("VITMK")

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

ConOut(" Template TMK finalizado ")
U_GeraLog(_cNomeArq  , "MV_EISTMK2", {Dtoc(dEmiDe), Dtoc(dEmiAte)} )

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

Private cEmpresa := ""

DbSelectArea("SM0")
DbSetOrder(1)
//DbGoTop()

_cNomeView  := Trim(_cNomeArq) 
_cQuery := " If Exists(SELECT * FROM sysobjects where name ='" + _cNomeView
_cQuery += " DROP TABLE " + _cNomeView
TcSQLExec(_cQuery)

_cQuery :=""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VIEW                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//_cQuery := " CREATE TABLE dbo." + _cNomeView + " AS"
//If cTipo == "M"
//	Eval(bMsg, _cNomeArq + '_View () / Empresa : ' + SM0->M0_CODIGO )
//Endif

//While !SM0->(Eof())
	lProcessa := .T.
	cEmpresa  := SM0->M0_CODIGO

	If Len(_cQuery) > 40
		_cQuery += " UNION"
	Endif
	_cQuery += " SELECT DISTINCT"
	_cQuery += " CASE WHEN UC_ENTIDAD = 'SA1' THEN (SELECT A1_NOME FROM " + GETTAB("SA1",0) 
		_cQuery += " WHERE SUBSTRING(UC_CHAVE,1,6) = A1_COD AND SUBSTRING(UC_CHAVE,7,2) = A1_LOJA"
		If GETTAB("SA1",1) == "E"
			_cQuery += " AND A1_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		_cQuery += " AND " + GETTAB("SA1",0) + ".D_E_L_E_T_ <> '*' )"
	_cQuery	+= " WHEN UC_ENTIDAD = 'AC3' THEN (SELECT AC3_NOME FROM " + GETTAB("AC3",0)
		_cQuery += " WHERE SUBSTRING(UC_CHAVE,1,6) = AC3_CODCON"
		If GETTAB("AC3",1) == "E"
			_cQuery += " AND AC3_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		_cQuery += " AND " + GETTAB("AC3",0) + ".D_E_L_E_T_ <> '*' )"
	_cQuery	+= " WHEN UC_ENTIDAD = 'SA2' THEN (SELECT A2_NOME FROM " + GETTAB("SA2",0)
		_cQuery += " WHERE SUBSTRING(UC_CHAVE,1,6) = A2_COD AND SUBSTRING(UC_CHAVE,7,2) = A2_LOJA"
		If GETTAB("SA2",1) == "E"
			_cQuery += " AND A2_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		_cQuery += " AND " + GETTAB("SA2",0) + ".D_E_L_E_T_ <> '*' )"
	_cQuery	+= " WHEN UC_ENTIDAD = 'AC4' THEN (SELECT AC4_NOME FROM " + GETTAB("AC4",0)
		_cQuery += " WHERE SUBSTRING(UC_CHAVE,1,6) = AC4_PARTNE"
		If GETTAB("AC4",1) == "E"
			_cQuery += " AND AC4_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		_cQuery += " AND " + GETTAB("AC4",0) + ".D_E_L_E_T_ <> '*' )"
	_cQuery	+= " WHEN UC_ENTIDAD = 'SUS' THEN (SELECT US_NOME FROM " + GETTAB("SUS",0)
		_cQuery += " WHERE SUBSTRING(UC_CHAVE,1,6) = US_COD AND SUBSTRING(UC_CHAVE,7,2) = US_LOJA"
		If GETTAB("SUS",1) == "E"
			_cQuery += " AND US_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		_cQuery += " AND " + GETTAB("SUS",0) + ".D_E_L_E_T_ <> '*' )"
	_cQuery	+= " WHEN UC_ENTIDAD = 'ACH' THEN (SELECT ACH_RAZAO FROM " + GETTAB("ACH",0)
		_cQuery += " WHERE SUBSTRING(UC_CHAVE,1,6) = ACH_CODIGO AND SUBSTRING(UC_CHAVE,7,2) = ACH_LOJA"
		If GETTAB("ACH",1) == "E"
			_cQuery += " AND ACH_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		_cQuery += " AND " + GETTAB("ACH",0) + ".D_E_L_E_T_ <> '*' )"
	_cQuery	+= " WHEN UC_ENTIDAD = 'SA4' THEN (SELECT A4_NOME FROM " + GETTAB("SA4",0)
		_cQuery += " WHERE SUBSTRING(UC_CHAVE,1,6) = A4_COD"
		If GETTAB("SA4",1) == "E"
			_cQuery += " AND A4_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		_cQuery += " AND " + GETTAB("SA4",0) + ".D_E_L_E_T_ <> '*' )"
	_cQuery	+= " ELSE 'Vazio' END NOME,"


	_cQuery += " CASE WHEN UC_ENTIDAD = 'SA1' THEN (SELECT A1_EST FROM " + GETTAB("SA1",0) 
		_cQuery += " WHERE SUBSTRING(UC_CHAVE,1,6) = A1_COD AND SUBSTRING(UC_CHAVE,7,2) = A1_LOJA"
		If GETTAB("SA1",1) == "E"
			_cQuery += " AND A1_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		_cQuery += " AND " + GETTAB("SA1",0) + ".D_E_L_E_T_ <> '*' )"
	_cQuery	+= " WHEN UC_ENTIDAD = 'AC3' THEN (SELECT AC3_EST FROM " + GETTAB("AC3",0)
		_cQuery += " WHERE SUBSTRING(UC_CHAVE,1,6) = AC3_CODCON"
		If GETTAB("AC3",1) == "E"
			_cQuery += " AND AC3_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		_cQuery += " AND " + GETTAB("AC3",0) + ".D_E_L_E_T_ <> '*' )"
	_cQuery	+= " WHEN UC_ENTIDAD = 'SA2' THEN (SELECT A2_EST FROM " + GETTAB("SA2",0)
		_cQuery += " WHERE SUBSTRING(UC_CHAVE,1,6) = A2_COD AND SUBSTRING(UC_CHAVE,7,2) = A2_LOJA"
		If GETTAB("SA2",1) == "E"
			_cQuery += " AND A2_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		_cQuery += " AND " + GETTAB("SA2",0) + ".D_E_L_E_T_ <> '*' )"
	_cQuery	+= " WHEN UC_ENTIDAD = 'AC4' THEN (SELECT AC4_EST FROM " + GETTAB("AC4",0)
		_cQuery += " WHERE SUBSTRING(UC_CHAVE,1,6) = AC4_PARTNE"
		If GETTAB("AC4",1) == "E"
			_cQuery += " AND AC4_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		_cQuery += " AND " + GETTAB("AC4",0) + ".D_E_L_E_T_ <> '*' )"
	_cQuery	+= " WHEN UC_ENTIDAD = 'SUS' THEN (SELECT US_EST FROM " + GETTAB("SUS",0)
		_cQuery += " WHERE SUBSTRING(UC_CHAVE,1,6) = US_COD AND SUBSTRING(UC_CHAVE,7,2) = US_LOJA"
		If GETTAB("SUS",1) == "E"
			_cQuery += " AND US_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		_cQuery += " AND " + GETTAB("SUS",0) + ".D_E_L_E_T_ <> '*' )"
	_cQuery	+= " WHEN UC_ENTIDAD = 'ACH' THEN (SELECT ACH_EST FROM " + GETTAB("ACH",0)
		_cQuery += " WHERE SUBSTRING(UC_CHAVE,1,6) = ACH_CODIGO AND SUBSTRING(UC_CHAVE,7,2) = ACH_LOJA"
		If GETTAB("ACH",1) == "E"
			_cQuery += " AND ACH_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		_cQuery += " AND " + GETTAB("ACH",0) + ".D_E_L_E_T_ <> '*' )"
	_cQuery	+= " WHEN UC_ENTIDAD = 'SA4' THEN (SELECT A4_EST FROM " + GETTAB("SA4",0)
		_cQuery += " WHERE SUBSTRING(UC_CHAVE,1,6) = A4_COD"
		If GETTAB("SA4",1) == "E"
			_cQuery += " AND A4_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		_cQuery += " AND " + GETTAB("SA4",0) + ".D_E_L_E_T_ <> '*' )"
	_cQuery	+= " ELSE 'Vazio' END ESTADO,"

	_cQuery += " B1_DESC DESCPROD,"
	_cQuery += " CONVERT(DATETIME,UC_DATA) DATA,"
	_cQuery += " U7_NOME OPERADOR,"

	_cQuery += " CASE WHEN UC_STATUS = '1' THEN 'Planejada'
		_cQuery	+= " WHEN UC_STATUS = '2' THEN 'Pendente'
		_cQuery	+= " WHEN UC_STATUS = '3' THEN 'Encerrada'
		_cQuery	+= " ELSE 'Vazio' END STATUS,"

	_cQuery += " CASE WHEN UC_OPERACA = '1' THEN 'Receptivo'
		_cQuery	+= " WHEN UC_OPERACA = '2' THEN 'Ativo'
		_cQuery	+= " ELSE 'Vazio' END OPERACAO,"

	_cQuery += " X5_DESCRI ASSUNTO,"

	_cQuery += " 1 LIGACOES,"
	_cQuery += " ' ' AS D_E_L_E_T_"
	_cQuery += " INTO "+_cNomeArq 	
	_cQuery += " FROM " + GETTAB("SA1",0) + " SA1, " + GETTAB("SB1",0) + " SB1, "
	_cQuery +=   GETTAB("SU7",0) + " SU7, " + GETTAB("SUC",0) + " SUC,"
	_cQuery +=   GETTAB("SUD",0) + " SUD, " + GETTAB("SX5",0) + " SX5"
	_cQuery += " WHERE UC_CODIGO = UD_CODIGO"
	_cQuery	+= " AND UD_PRODUTO = B1_COD"
	_cQuery	+= " AND UD_ASSUNTO = X5_CHAVE"
	_cQuery	+= " AND U7_COD = UC_OPERADO" 
	_cQuery += " AND X5_TABELA = 'T1'"
	_cQuery += " AND UC_DATA BETWEEN '" + Dtos(dEmiDe) + "' AND '" + Dtos(dEmiAte) + "'"
	If GETTAB("SB1",1) == "E"
		_cQuery += " AND B1_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf
	If GETTAB("SU7",1) == "E"
		_cQuery += " AND U7_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf
	If GETTAB("SUC",1) == "E"
		_cQuery += " AND UC_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf
	If GETTAB("SUD",1) == "E"
		_cQuery += " AND UD_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf
	If GETTAB("SX5",1) == "E"
		_cQuery += " AND X5_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf
	_cQuery += " AND SB1.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SU7.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SUC.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SUD.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SX5.D_E_L_E_T_ <> '*'"

//	DbSelectArea("SM0")
//	DbSkip()
//End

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
Local i,j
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

User Function Tst_TMK()
   T_EISTMK2({"01","01","01/01/03","31/12/05"})
Return .T.