#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFAT57 ³ Autor ³ Jose Francisco        ³ Data ³ 14/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica Contabilizacao da Nota Fiscal de Saida            ³±±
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

User Function ALUFAT57()                                                        

Local _aAreaa     := GetArea()

SetPrvt("cCADASTRO,aROTINA,_cSerie,_cDoc,_cCliente,_cLoja")

DbSelectArea("SF2")
DbGotop()

_cIndex	:= CriaTrab(nil,.f.)
_cChave	:= IndexKey()
_cFiltro := ''

_cFiltro := " F2_FILIAL = '" + XFilial("SF2") + "'"

IndRegua("SF2",_cIndex,_cChave,,_cFiltro,"Selecionando Registros...")

#IFNDEF TOP
   DbSetIndex(_cIndex+OrdBagExt())
#ENDIF

DbGoTop()

cCadastro := ""
aRotina := { {"Pesquisa"      , "AxPesqui"				,0, 1 } ,;
             {"Visualiza"     , "AxVisual"				,0, 2 } ,;
             {"Reativar Flag" , 'U_ALTNFEC'           ,0, 4 } ,;
             {"Legenda"   	  , 'U_Legen_FLAG'    		,0, 5 }}

_aCores := {	{"  Empty(SF2->F2_DTLANC) " , "BR_VERDE"	},;
		  	    {" !Empty(SF2->F2_DTLANC) " , "BR_AZUL" 	}}			 

mBrowse(6,1,22,75,"SF2",,,,,,_aCores)
DbSelectArea("SF2")
SF2->(DbGotop())		  	  

RetIndex("SF2")
FErase(_cIndex+OrdBagExt())

RestArea(_aAreaa) 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ALTNFEC      ³ Autor ³ Jose Francisco    ³ Data ³ 14/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para criticar e atualizar flag F2_DTLANC caso o     ³±±
±±³          ³ Usuario confirme a atualizacao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ALTNFEC()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALTNFEC()
 
Local _lRet := .T.
Local _aArea     := GetArea()
Local _cQuery    := ""
Local _cTMQRY    := ""
Local _cEnter    := Chr(13)
Local _cNome     := ""

_cSerie  := SF2->F2_SERIE
_cDoc    := SF2->F2_DOC
_cCliente:= SF2->F2_CLIENTE
_cLoja   := SF2->F2_LOJA
_cNome   := Alltrim(Posicione("SA1",1,xFilial("SA1")+_cCliente+_cLoja,"A1_NREDUZ"))

If !Empty(SF2->F2_DTLANC)
	//  Verificar se nota existe lancamento no CT2
	
	_cQuery := " SELECT * FROM " + RetSQLName("CT2")+" CT2 " +_cEnter
	_cQuery += " WHERE CT2_ROTINA = 'CTBANFS' AND CT2.D_E_L_E_T_ = ' ' AND CT2_LP IN ('610') AND (CT2_HIST LIKE '%"
	_cQuery += Alltrim(_cDoc)+"%' AND CT2_HIST LIKE '%"+_cNome+"%') AND CT2_DATA = '"+DTOS(SF2->F2_DTLANC)+"' "+_cEnter
	_cQuery += " AND CT2_FILIAL = '"+xfilial("CT2")+"'"+_cEnter
	
	//Memowrit(CurDir()+"Query\ALUFAT57"+cEmpAnt+xFilial("CT2")+".sql",_cQuery)  //monta query de sql
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, _cQuery ), "TMPX", .F., .T. )
	dbSelectArea("TMPX")
	If !EOF()
		_lRet := .F.
		MsgAlert("Existe lancamento relacionado a nota verifique"," Atencao ")
	EndIf
	
	If _lRet
		_lRet := MsgYesNo("Confirma a Liberacao da Nota P/Nova Contabilizacao"," MsgYesNo ")
		if _lRet
			if RecLock("SF2",.F.)
				SF2->F2_DTLANC := CTOD(" / / ")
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

