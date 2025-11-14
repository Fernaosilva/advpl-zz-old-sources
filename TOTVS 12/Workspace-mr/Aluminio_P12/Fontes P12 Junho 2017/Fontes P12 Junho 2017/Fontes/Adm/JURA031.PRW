#INCLUDE "rwmake.ch"  
#INCLUDE "DBINFO.CH"
#INCLUDE "MSMGADD.CH"                  
#INCLUDE "TOPCONN.CH" 
#INCLUDE "JURA031.CH"   
/*/                                                         
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณณJURA031 	บ Autor ณ Totvs		         บ Data ณ  20/12/09  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Atualiza็ใo Financeiro - Dados Juridicos                   บฑฑ
ฑฑบ 			   - Sele็ao de Titulos a Pagar                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                                                                                        
                                        
Function JURA031    
Local lIntSJURI := SuperGetMv("MV_JURXFIN",.T.,.F.)

Private _cPerg   := "GPEVER"
Private _cMarca  := GetMark()
Private cCadastro:= STR0001
Private cDelFunc := ".T."
Private cString:="SRA"
Private _lFiltra:=.f.
Private _cOper
Private _lSair:=.f.                                       
Private cQueryCad := ""
Private aFields := {}
Private cArq    := ""
Private _nCount := 0
Private _cCampos  := "E2_FILIAL,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO,E2_FORNECE,E2_LOJA"
Private _aArqSel  := {'SE2'}
Private _cArqSel2 := RetSqlName("SE2")+"  "
Private _cOrdem   := ''
Private _cPesqPed := Space(9)
Private _cmesano:=Space(07)
Private _cFilial:=Space(02)                                                
Private _cmatric:=Space(6)                         
Private _csrdsn :="S"                                                      
_nTipo:=2                                                               
INCLUI := .F.  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se a Integra็ใo SIGAFIN x SIGAPFS estแ Habilitada ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !lIntSJURI 
	Help(" ",1,"F080JURI",, STR0002,1,0) // "Integracao SIGAFIN x SIGAPFS nใo habilitada"
	Return .F.
EndIf
     
 
MsAguarde( { || _rotconver() }, STR0003, STR0004, .T. )

Return


Static Function _rotconver
Local _nX

@ 100,005 TO 500,750 DIALOG oDlgPedL TITLE cCadastro
aCampos := {}
DbSelectArea('SX3')
DbSetOrder(1)
For _nX := 1 To Len(_aArqSel)
	DbSeek(_aArqSel[_nX])
	While !Eof() .And. X3_ARQUIVO = _aArqSel[_nX]
		If ALLTRIM(X3_CAMPO) $ _cCampos
			AADD(aCampos,{StrZero(AT(ALLTRIM(X3_CAMPO),_cCampos),3,0),Alltrim(X3_CAMPO),Alltrim(X3_TITULO),If(X3_TIPO='N',X3_PICTURE,'')})
		Endif
		DbSkip()
	EndDo
Next
ASort(aCampos,,,{|x,y|x[1]<y[1]})

aCampos2 := {}
For _nX := 1 To Len(aCampos)
	AADD(aCampos2,{aCampos[_nX,2],aCampos[_nX,3],aCampos[_nX,4]})
Next                                                                                        
aCampos := {}
aCampos := aCampos2
Cria_SE2T()
DbSelectArea('SE2T')
@ 006,005 TO 190,325 BROWSE "SE2T" /*MARK "'E2_PORTADO" */ FIELDS aCampos Object _oBrwPed
@ 006,330 BUTTON "_Confirma" SIZE 40,15 ACTION _FUNEXEC() 
@ 116,330 BUTTON "_Sair"   SIZE 40,15 ACTION Close(oDlgPedL)

Processa({|| Monta_SE2(_nTipo) } ,STR0005)

_oBrwPed:bMark := {|| Marcar()}

@ 193,005 SAY STR0006+Alltrim(Str(_nCount,6,0))+STR0007

ACTIVATE DIALOG oDlgPedL CENTERED

DbSelectArea("SE2T")
DbCloseArea()
FErase(cArq+OrdBagExt())

Return(.T.)


Static Function _FUNEXEC()
SE2->(DbSetOrder(1))
SE2->(Dbseek(Xfilial("SE2")+SE2T->E2_PREFIXO+SE2T->E2_NUM+SE2T->E2_PARCELA+SE2T->E2_TIPO+SE2T->E2_FORNECE+SE2T->E2_LOJA))
// Localizando NVR
DbSelectarea("NVR")
NVR->( dbSetorder(1) )
NVR->( dbSeek( xFilial("NVR") + SE2->E2_PREFIXO + SE2->E2_NUM + SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE + SE2->E2_LOJA ) )
// Localizando Natureza Tipo <06>
SED->(DbGotop())
While SED->(!Eof())
    If Val(Alltrim(SED->ED_GRPNAT))=6
       Exit
    EndIf
    SED->(DbSkip())
End-While
FA050Tel2( 0, 3, 4 )
Return


******************************************
Static Function Marcar()
DbSelectArea('SE2T')
RecLock('SE2T',.F.)
                                                
MsUnlock()
//SysRefresh()
Return(.T.)

******************************************

Static FUNCTION Cria_SE2T()
Local _nX

DbSelectArea('SX3')
DbSetOrder(1)

For _nX := 1 To Len(_aArqSel)
	DbSeek(_aArqSel[_nX])
	While !Eof() .And. X3_ARQUIVO = _aArqSel[_nX]
		If ALLTRIM(X3_CAMPO) $ _cCampos
			AADD(aFields,{X3_CAMPO,X3_TIPO,X3_TAMANHO,X3_DECIMAL})
		Endif
		DbSkip()
	EndDo
Next
If Len(aFields)>0
   AADD(aFields,{"E2_MARCAX","C",1,0})
EndIf
cArq:=Criatrab(aFields,.T.)
DBUSEAREA(.t.,,cArq,"SE2T")
Return

********************************************
Static Function Monta_SE2(_nTipoPar)
Local _nX
_nCount := 0
_nCount2:= 0
_nCount3:= 0
For _nX := 1 To 2
	If _nX = 1
		cQueryCad := "SELECT Count(*) AS TOTAL FROM "+_cArqSel2+" WHERE "
	Else
		cQueryCad := "SELECT "
		cQueryCad += _cCampos
		cQueryCad += " FROM "+_cArqSel2+" WHERE "
	Endif
	cQueryCad += RetSqlName("SE2")+".D_E_L_E_T_ <> '*' AND "
	cQueryCad += "E2_NATUREZ IN (SELECT ED_CODIGO FROM "+RetSqlName("SED")+" WHERE ED_GRPNAT<>'' AND "+RetSqlName("SED")+".D_E_L_E_T_ <> '*') "
	cQueryCad += " GROUP BY "+_cCampos+" "
	
	If _nX = 2
		cQueryCad += " ORDER BY E2_FILIAL,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO,E2_FORNECE,E2_LOJA"
	Endif                                                    

                                                                                                
	TCQUERY cQueryCad NEW ALIAS "CAD"
	If _nX = 1
		_nCount := CAD->TOTAL
		DbCloseArea()
	Endif
Next

Dbselectarea("CAD")

ProcRegua(_nCount)                                       

CAD->(dBGOTOP())
If CAD->(EOF())
   alert(STR0008)
EndIf

_nCount:=0

While CAD->(!EOF())
	IncProc()
	RecLock("SE2T",.T.)
	For _nX := 1 To Len(aFields)
		If aFields[_nX,1] <> 'E2_PORTADO' .And. aFields[_nX,1] <> 'E2_MARCAX'
			If aFields[_nX,2] = 'C'
				_cX := 'SE2T->'+aFields[_nX,1]+' := Alltrim(CAD->'+aFields[_nX,1]+')'
			Else
				_cX := 'SE2T->'+aFields[_nX,1]+' := CAD->'+aFields[_nX,1]
			Endif
			_cX := &_cX
		Endif
	Next
	_nCount++

	MsUnLock()
	CAD->(dBSkip())
EndDo
Dbselectarea("CAD")
DbCloseArea()
Dbselectarea("SE2T")
DbGoTop()
   
_cIndex:=Criatrab(Nil,.F.)
_cChave:="E2_FILIAL,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO,E2_FORNECE,E2_LOJA"
Indregua("SE2T",_cIndex,_cChave,,,STR0009)
DbSetIndex(_cIndex+ordbagext())
//SysRefresh()
Return
