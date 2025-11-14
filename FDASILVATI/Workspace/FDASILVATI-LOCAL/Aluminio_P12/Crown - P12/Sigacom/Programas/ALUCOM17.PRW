#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUCOM17 ³ Autor ³ Jose Francisco        ³ Data ³ 14/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica Contabilizacao da Nota Fiscal de Entrada          ³±±
±±³          ³ Libera Flag para contabilizar novamente com usuario        ³±±
±±³          ³ Autorizado                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                    

User Function ALUCOM17()                                                        

Local _aAreaa     := GetArea()

SetPrvt("cCADASTRO,aROTINA,_cSerie,_cDoc,_cFornec,_cLoja")

DbSelectArea("SF1")
DbGotop()

_cIndex	:= CriaTrab(nil,.f.)
_cChave	:= IndexKey()
_cFiltro := ''

_cFiltro := " F1_FILIAL = '" + XFilial("SF1") + "'"

IndRegua("SF1",_cIndex,_cChave,,_cFiltro,"Selecionando Registros...")

#IFNDEF TOP
   DbSetIndex(_cIndex+OrdBagExt())
#ENDIF

DbGoTop()

cCadastro := ""
aRotina := { {"Pesquisa"      , "AxPesqui"				,0, 1 } ,;
             {"Visualiza"     , "AxVisual"				,0, 2 } ,;
             {"Reativar Flag" , 'U_ALTNFEF'              ,0, 4 } ,;
             {"Legenda"   	  , 'U_Legen_FLAG'    		,0, 5 }}

_aCores := {	{"  Empty(SF1->F1_DTLANC) " , "BR_VERDE"	},;
		  	    {" !Empty(SF1->F1_DTLANC) " , "BR_AZUL" 	}}			 

mBrowse(6,1,22,75,"SF1",,,,,,_aCores)
DbSelectArea("SF1")
SF1->(DbGotop())		  	  

RetIndex("SF1")
FErase(_cIndex+OrdBagExt())

RestArea(_aAreaa) 

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Legen_FLAG   ³ Autor ³ Jose Francisco    ³ Data ³ 14/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a legenda referente ao status                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Legen_FLAG()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Legen_FLAG() 

BrwLegenda( "Legenda","Status",{{"BR_VERDE","Nota S/Contabilizacao" },{ "BR_AZUL","Nota C/Provavel Contabilizacao" }})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ALTNFEF      ³ Autor ³ Jose Francisco    ³ Data ³ 14/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para criticar e atualizar flag F1_DTLANC caso o     ³±±
±±³          ³ Usuario confirme a atualizacao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ALTNFEF()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALTNFEF()
 
Local _lRet := .T.
Local _aArea     := GetArea()
Local _cQuery    := ""
Local _cTMQRY    := ""
Local _cEnter    := Chr(13)

_cSerie  := SF1->F1_SERIE
_cDoc    := SF1->F1_DOC
_cFornec := SF1->F1_FORNECE
_cLoja   := SF1->F1_LOJA


If !Empty(SF1->F1_DTLANC)
	//  Verificar se nota existe lancamento no CT2
	
	_cQuery := " SELECT * FROM " + RetSQLName("CT2")+" CT2 " +_cEnter
	_cQuery += " WHERE CT2_ROTINA = 'CTBANFE' AND CT2.D_E_L_E_T_ = ' ' AND CT2_LP IN ('640','650','660') AND CT2_A_NF = '"
	_cQuery += _cSerie+_cDoc+_cFornec+_cLoja+"'"+_cEnter
	_cQuery += " AND CT2_FILIAL = '"+xfilial("CT2")+"' AND CT2_DATA = '"+DTOS(SF1->F1_DTLANC)+"' "+_cEnter

	//Memowrit(CurDir()+"Query\ALUCOM17"+cEmpAnt+xFilial("CT2")+".sql",_cQuery)  //monta query de sql
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, _cQuery ), "TMPX", .F., .T. )
	dbSelectArea("TMPX")
	If !EOF()
		_lRet := .F.
		MsgAlert("Existe lancamento relacionado a nota verifique"," Atencao ")
	EndIf
	
	If _lRet
		_lRet := MsgYesNo("Confirma a Liberacao da Nota P/Nova Contabilizacao"," MsgYesNo ")
		if _lRet
			if RecLock("SF1",.F.)
				SF1->F1_DTLANC := CTOD(" / / ")
				MsUnLock()
			Endif
		Endif
	Endif
	
	dbSelectArea("TMPX")
	dbCloseArea()
Else
	MsgAlert("Nota j  liberada para contabilizacao "," Atencao ")
EndIf


RestArea(_aArea) 

Return

