#INCLUDE "PROTHEUS.CH"
#INCLUDE "DBTREE.CH"
#include "MSGRAPHI.CH"
#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#INCLUDE "TBICONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ALUFAT88  ³ Autor ³ Luis Alberto               ³ Data ³ 23/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para exclusao da nota fiscal recebida em contingencia  ³±±
±±³          ³ sem chave eletronica do Operador Logistico.Chamado 264820       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ALUFAT67()                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Crown                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto   ³02/10/13³280605 ³Nao permitir a exclusao da nota em contigencia. ³±±
±±³			 ³        ³       ³A nota devera ser excluida pelo depto fiscal.   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ALUFAT88()

Private _nOpca1	:= 0
Private _aOldArea :=GetArea()
Private nUsado	:= 0
Private aHeader	:= {}
Private aCols   := {}
Private _nItens:=0
Private _lInverte	:= .F.
Private _cMarca    := Getmark()
Private lMarca := .F.
Private aRotina := {{"","",0,1},{"","",0,2},{"","",0,3},{"","",0,4},{"","",0,5},{"","",0,6},{"","",0,7}}
Private aSize  	:= MsAdvSize(,.F.,400)
Private aObjects:= { { 50, 25, .T., .F. } , { 250, 900, .T., .T. }}
Private aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
Private aPosObj := MsObjSize( aInfo, aObjects, .T. )
Private _aButton := {}
Private _aCores := {{'PAH_A_OK = "  "', 'BR_AMARELO' }}

Private _cCodArm := space(8)

// Cria Arquivo de Trabalho
_cxCodArm := " "

cPerg := "ALUF88PERG"

VldPerg()
//Alberto - 02/10/13 - Nao permitir a exclusao da nota em contingencia
Alert("Solicitar a exclusao da nota em contingencia ao depto fiscal!")
Return

While .t.
	if !pergunte(cPerg,.T.)
		Return
	endif
	
	_ddatai   := MV_PAR01
	_ddataf   := MV_PAR02
	
	if alltrim(dtos(_ddataf))<>''
		exit
	else
		Alert("Favor Informar data para identificar movimentos")
	endif
	
end

define msDialog _oDlg title 'Exclusao nf contingencia sem chave(PIA)' from 00,00 to 480,980 pixel

// Criacao da tabela de Trabalho para mostrar os processos gerados
lQuery := .T.

_aCampos2 := {}

_cQuery := " SELECT DISTINCT PAH_A_OK,PAH_A_PRFT,PAH_A_NFCT,PAH_A_SRCT,PAH_A_DTCT,PAH_A_PROD,SUM(PAH_A_QTD) PAH_A_QTD "
_cQuery += "   FROM "+RETSQLNAME('PAH')
_cQuery += "  WHERE PAH_FILIAL='"+xFilial("PAH")+"' "
_cQuery += "    AND PAH_A_ST IN ('C') " 
_cQuery += "    AND PAH_A_NFRT = ' ' " 
_cQuery += "    AND PAH_A_NFFT = ' ' " 
_cQuery += "    AND PAH_A_DTCT BETWEEN '" + Dtos(_ddatai) + "' AND '" + Dtos(_ddataf) +"'"
_cQuery += "    AND  D_E_L_E_T_<>'*' "
_cQuery += " GROUP BY PAH_A_OK,PAH_A_PRFT,PAH_A_NFCT,PAH_A_SRCT,PAH_A_DTCT,PAH_A_PROD "
_cQuery += "  ORDER BY PAH_A_OK,PAH_A_PRFT "
memowrite("TABEXPAH.SQL",_cQuery)

If ( Select ( "TRBEXPAH" ) <> 0 )
	dbSelectArea ("TRBEXPAH")
	dbCloseArea ()
Endif

_aStru := PAH->(dbstruct())
_cArqTrab := Criatrab(_aStru,.T.)

dbUseArea(.T.,__LocalDriver,_cArqTrab,"TRBEXPAH",.T.,.F.)
Processa({||SqlToTrb(_cQuery, _aStru, "TRBEXPAH")}) // Cria arquivo temporario

TRBEXPAH->(dbgotop())

_aCpo := {"PAH_A_OK","PAH_A_PRFT","PAH_A_NFCT","PAH_A_SRCT","PAH_A_DTCT","PAH_A_PROD","PAH_A_QTD"}

For _ni:=1 to Len(_aCpo)
	SX3->(dbsetorder(2))
	IF SX3->(dbseek(_aCpo[_ni]))
		aadd(_aCampos2,{SX3->X3_CAMPO,,SX3->X3_TITULO,SX3->X3_PICTURE,""}) // Formatacao Browse
	endif
next

TRBEXPAH->(DbGotop())
_oMark:=MsSelect():New("TRBEXPAH","PAH_A_OK","",_aCampos2,_lInverte,@_cMarca,{010, 005, 240, 490},,,,,_aCores) //Alberto - 18/03/11 - Alteracao do tamanho da tela
_oMark:bMark:= {|| FECHMark(_cMarca)}
_oMark:oBrowse:bAllMark := {||RdMarkAll("TRBEXPAH", _oMark, _cMarca,"PAH_A_OK")}
_oMark:oBrowse:lhasMark = .T.
_oMark:oBrowse:lCanAllmark := .F.

_nOpca1    := 0

ACTIVATE MSDIALOG _oDlg ON INIT EnchoiceBar(_oDlg,{||iif(VldTela(),(_nOpca1:=1,_oDlg:End()),_oDlg:refresh())},{||(_nOpca1:=2, _oDlg:End())},,_aButton)

If _nOpca1 == 1 // Se confirmado o processamento
	Processa({|| ExclNF()},"Aguarde, Gerando dados!.")
Endif

If SELECT("TRBEXPAH")<>0
	TRBEXPAH->(dbclosearea())
EndIf
RestArea(_aOldArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ExclNF    ºAutor  ³Luiz Cesar          º Data ³  22/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclui NF                                                  º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ExclNF()

Begin Transaction

TRBEXPAH->(dbgotop())

While TRBEXPAH->(!eof())
	
	if !empty(TRBEXPAH->PAH_A_OK)
		
			//Alberto - 21/03/11 - Alteracao no momento da atualizacao da tabela PAH E PB5. Efetuar a atualizacao somente se nao ocorreu erro na exclusao da nota
			
			If ( Select ( "TRBX2" ) <> 0 )
				dbSelectArea ("TRBX2")
				dbCloseArea ()
			Endif
			
			_cQuery := " SELECT PAH_FILIAL,PAH_A_ETIQ "
			_cQuery += "   FROM " +RETSQLNAME('PAH')
			_cQuery += "  WHERE PAH_FILIAL='"+xfilial("PAH")+"'"
			_cQuery += "    AND PAH_A_PRFT='"+TRBEXPAH->PAH_A_PRFT+"'"
			_cQuery += "  AND D_E_L_E_T_<>'*' "
			
			DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBX2", .F., .F. )
			
			_nxQtd := 0
			TRBX2->(dbgotop())
			While !TRBX2->(eof())
				
				PAH->(dbsetorder(1))
				if PAH->(dbseek(TRBX2->PAH_FILIAL+TRBX2->PAH_A_ETIQ))
					if PAH->(Reclock("PAH",.F.))
						PAH->PAH_A_DTCT := ctod(' ')
						PAH->PAH_A_NFCT := ' '
						PAH->PAH_A_SRCT := ' '
						PAH->PAH_A_ST   := "E"
						PAH->PAH_A_CONT := ' '
						PAH->PAH_A_PRFT := ' '
						PAH->(msunlock())
					endif
				endif
				TRBX2->(dbskip())
			End

	endif
	
	TRBEXPAH->(dbskip())
End

End Transaction

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VldPerg    ³ Autor ³Luiz Cesar             ³ Data ³ 05/08/2010 ³±±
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
Static Function VldPerg()

_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,10)
aRegs := {}
//
AADD(aRegs,{cPerg,"01","Data de"             ,"","","mv_ch1","D",08,0,0,"G","","mv_par01",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Data ate"            ,"","","mv_ch2","D",08,0,0,"G","","mv_par02",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
dbSelectArea(_sAlias)

Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldTela   ºAutor  ³Antonio Domingos    º Data ³  01/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida a tela toda na Transferencia de FECHueta            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function VldTela()
local _lRet := .T.


If !(lMarca .or. _nItens>0)
	MsgStop("Não há itens marcados!!","ATENÇÃO!!!")
	_lRet:=.f.
EndIf
If _lRet
	If MsgYesNo("CONFIRMA ?","AVISO")
	ELSE
		_lRet:=.F.
	ENDIF
	
Endif
return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FECHMark  ºAutor  ³Antonio Domingos    º Data ³  01/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca ou desmarca as FECHuetas de selecao                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static Function FECHMark(_cMarca,_lInverte)


If IsMark("PAH_A_OK",_cMarca,_linverte)
	lMarca:=.T.
	_nItens++
Else
	_nItens--
Endif

_oMark:oBrowse:Refresh()

Return( .T. )



