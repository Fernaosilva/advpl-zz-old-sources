#include "Protheus.Ch"
#include "SIGAWF.CH"
#include "wfa000.ch"

#DEFINE FO_PROCEDIMENTOS	 1
#DEFINE FO_PERIODICIDADE	 2
#DEFINE FO_DESTINATARIOS	 3
#DEFINE FO_PARAMETROS  	    4

#DEFINE FI_ROTINA	       1
#DEFINE FI_FREQUENCIA	 2
#DEFINE FI_DIAHORA		 3
#DEFINE FI_DIASEM			 4
#DEFINE FI_DIAMES			 5
#DEFINE FI_EMAIL			 6
#DEFINE FI_DEMANDA		 7
#DEFINE FI_NOEMAIL		 8
#DEFINE FI_DIAHORA2		 9
#DEFINE FI_INTERVALO		 10
#DEFINE FI_EMAIL2			 11
#DEFINE FI_ATIVO			 12


Function SchedWF()
*****************************************************
* Cadastro do Schedule do WF
****


Private aRotina :={	{ "Pesquisar",	"AxPesqui"	,1},; //"Pesquisar"
	   					{ "Visualizar",	"F_SchedWF(2)"	,2},; //"Visualizar"
							{ "Incluir",		"F_SchedWF(3)"	,3},; //"Incluir"
							{ "Alterar",		"F_SchedWF(4)"	,4},; //"Alterar"
							{ "Excluir",		"F_SchedWF(5)"	,5}} //"Excluir"

//FGrvXMUpd()

dbSelectArea("SXM")					
dbGoTop()
mBrowse("SXM","Agendamento de Workflow",aRotina,,,,,)

Return


Function F_SchedWF(nOpc)
***************************************************
*
*
***

Local   oDlg
Local   nFolder  := 1
Local   cCaption := "Agendamentos do WorkFlow"
Local   oOk 	  := LoadBitmap( GetResources(), "LBOK" )
Local   oNo 	  := LoadBitmap( GetResources(), "LBNO" )
Private aFolders := {}
Private aFields  := {}
Private oFolder
Private oBntPerg
Private cCodigo
Private lCarga   := .T.

FCarrFields(nOpc)

AAdd( aFolders, "Procedimentos" ) 
AAdd( aFolders, "Periodicidade" ) 
AAdd( aFolders, "Parâmetros" ) 

If nOpc == 3
	cCodigo := AllTrim(GetSX8Num("SXM","XM_CODIGO"))
Else
	cCodigo := Alltrim(SXM->XM_Codigo)
EndIf

DEFINE MSDIALOG oDlg FROM 92,69 TO 450,575 TITLE cCaption PIXEL
DEFINE FONT oFont NAME "Arial" SIZE 0, -14 BOLD

	oFolder := TFolder():New( 15, 05, aFolders, aFolders, oDlg, nFolder,,,.T., .T., 240, 150 )

	@   5, 10 GROUP oGroup TO 60,230 LABEL "Procedimento" PIXEL OF oFolder:aDialogs[ nFolder ]
	@  28, 15 SAY aFields[ FI_ROTINA,4 ] VAR aFields[ FI_ROTINA,5] COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  28, 55 COMBOBOX aFields[ FI_ROTINA,1 ] VAR aFields[ FI_ROTINA,2 ] ITEMS aFields[ FI_ROTINA,3 ] PIXEL SIZE 100, 10 OF oFolder:aDialogs[ nFolder ]
	@  48, 55 CHECKBOX aFields[ FI_ATIVO,1 ] VAR aFields[ FI_ATIVO,2 ] PROMPT aFields[ FI_ATIVO,3 ] PIXEL SIZE 52, 10 OF oFolder:aDialogs[ nFolder ]
	
   nFolder := FO_PERIODICIDADE
	@   5, 10 GROUP oGroup TO 130,230 LABEL "Periodicidade" PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  28, 15 SAY aFields[ FI_FREQUENCIA,4 ] VAR aFields[ FI_FREQUENCIA,5 ] COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  28, 60 COMBOBOX aFields[ FI_FREQUENCIA,1 ] VAR aFields[ FI_FREQUENCIA,2 ] ITEMS aFields[ FI_FREQUENCIA,3 ] PIXEL SIZE 75, 10 OF oFolder:aDialogs[ nFolder ]

	@  48, 15 SAY aFields[ FI_DIAHORA,4 ] VAR aFields[ FI_DIAHORA,5 ] COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  48, 60 MSGET    aFields[ FI_DIAHORA,1 ] VAR aFields[ FI_DIAHORA,2 ] PIXEL SIZE 10, 10 PICTURE "99:99" OF oFolder:aDialogs[ nFolder ]
	@  48,090 SAY aFields[ FI_DIAHORA2,4 ] VAR aFields[ FI_DIAHORA2,5 ] COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  48,100 MSGET    aFields[ FI_DIAHORA2,1 ] VAR aFields[ FI_DIAHORA2,2 ] PIXEL SIZE 10, 10 PICTURE "99:99" OF oFolder:aDialogs[ nFolder ]
	@  48,130 SAY aFields[ FI_INTERVALO,4 ] VAR aFields[ FI_INTERVALO,5 ] COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] 
	@  48,155 MSGET    aFields[ FI_INTERVALO,1 ] VAR aFields[ FI_INTERVALO,2 ] PIXEL SIZE 10, 10 PICTURE "99:99" OF oFolder:aDialogs[ nFolder ]
	@  48,185 CHECKBOX aFields[ FI_DEMANDA,1 ] VAR aFields[ FI_DEMANDA,2 ] PROMPT aFields[ FI_DEMANDA,3 ] PIXEL SIZE 42, 10 OF oFolder:aDialogs[ nFolder ]

	@  68, 15 SAY aFields[ FI_DIASEM,4 ] VAR aFields[ FI_DIASEM,5 ] COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ]
	@  68, 15 SAY aFields[ FI_DIAMES,4 ] VAR aFields[ FI_DIAMES,5 ] COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] 

   @ 68,80 LISTBOX aFields[ FI_DIASEM,1 ] FIELDS HEADER " ","Dia da Semana";  //"Dia da Semana"
   FIELDSIZES 14, 50 SIZE 70, 52 PIXEL OF oFolder:aDialogs[ nFolder ] 
   aFields[ FI_DIASEM,1 ]:SetArray(aFields[ FI_DIASEM,2 ])
   aFields[ FI_DIASEM,1 ]:bLine := {|| {IIF(aFields[ FI_DIASEM,2 ][aFields[ FI_DIASEM,1 ]:nAt,1],oOK,oNo),aFields[ FI_DIASEM,2 ][aFields[ FI_DIASEM,1 ]:nAt,2]} }
   aFields[ FI_DIASEM,1 ]:bLDblClick := { |nRowPix, nColPix, nKeyFlags| If(aFields[ FI_DIASEM,1 ]:nAtCol(nColPix)==1,(aFields[ FI_DIASEM,2 ][aFields[ FI_DIASEM,1 ]:nAt,1] := !aFields[ FI_DIASEM,2 ][aFields[ FI_DIASEM,1 ]:nAt,1],aFields[ FI_DIASEM,1 ]:DrawSelect()),)}  
   aFields[ FI_DIASEM,1 ]:SetDisable()

   @ 68,80 LISTBOX aFields[ FI_DIAMES,1 ] FIELDS HEADER " ","Dia do Mês";  //"Dia do Mês"
   FIELDSIZES 14, 50 SIZE 70, 52 PIXEL OF oFolder:aDialogs[ nFolder ] 
   aFields[ FI_DIAMES,1 ]:SetArray(aFields[ FI_DIAMES,2 ])
   aFields[ FI_DIAMES,1 ]:bLine := {|| {IIF(aFields[ FI_DIAMES,2 ][aFields[ FI_DIAMES,1 ]:nAt,1],oOK,oNo),aFields[ FI_DIAMES,2 ][aFields[ FI_DIAMES,1 ]:nAt,2]} }
   aFields[ FI_DIAMES,1 ]:bLDblClick := { |nRowPix, nColPix, nKeyFlags| If(aFields[ FI_DIAMES,1 ]:nAtCol(nColPix)==1,(aFields[ FI_DIAMES,2 ][aFields[ FI_DIAMES,1 ]:nAt,1] := !aFields[ FI_DIAMES,2 ][aFields[ FI_DIAMES,1 ]:nAt,1],aFields[ FI_DIAMES,1 ]:DrawSelect()),)}  
   aFields[ FI_DIAMES,1 ]:SetDisable()
   
   nFolder := FO_DESTINATARIOS
	@   5, 10 GROUP oGroup TO 60,230 LABEL " E-mail dos destinatários: " PIXEL OF oFolder:aDialogs[ nFolder ]
	@  28, 15 SAY aFields[ FI_EMAIL,4 ] VAR aFields[ FI_EMAIL,5 ] COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ]
	@  28, 55 MSGET    aFields[ FI_EMAIL,1 ] VAR aFields[ FI_EMAIL,2 ] PIXEL SIZE 170, 10 PICTURE "@S50" OF oFolder:aDialogs[ nFolder ]
	@  28, 15 SAY aFields[ FI_NOEMAIL,4 ] VAR aFields[ FI_NOEMAIL,5 ] COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ]
	@  45, 55 SAY aFields[ FI_EMAIL2,4 ] VAR aFields[ FI_EMAIL2,5 ] PIXEL OF oFolder:aDialogs[ nFolder ]
	DEFINE SBUTTON oBntPerg FROM 65,200 TYPE 5 ACTION FBntPerg(cCodigo) ENABLE OF oFolder:aDialogs[ nFolder ]

   aFields[ FI_FREQUENCIA,1 ]:bChange := {|| FSetVars(aFields,nOpc)}
   aFields[ FI_DEMANDA,1 ]:bChange    := {|| FSetHora(aFields)}
   aFields[ FI_ROTINA,1 ]:bChange     := {|| FSetDemanda(aFields,nOpc)}
   FSetHora(aFields)
   FSetDemanda(aFields,nOpc)
   FSetVars(aFields,nOpc)

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg, {|| FGravSXM(nOpc), oDlg:End() }, {|| FDelPerg(nOpc == 3), oDlg:End() } )

Return


Static Function RetPeriodo()
******************************************************
*
***
Local aPeriodo := {}  

aadd(aPeriodo,"Diária")
aadd(aPeriodo,"Semanal")
aadd(aPeriodo,"Mensal")

Return(aPeriodo)


Static Function RetDiaSem(nOpc)
******************************************************
*
***

Local aDiaSem := {}
Local nxI

aadd(aDiaSem,{.F.,"Segunda"})
aadd(aDiaSem,{.F.,"Terça"})
aadd(aDiaSem,{.F.,"Quarta"})
aadd(aDiaSem,{.F.,"Quinta"})
aadd(aDiaSem,{.F.,"Sexta"})
aadd(aDiaSem,{.F.,"Sábado"})
aadd(aDiaSem,{.F.,"Domingo"})

If nOpc <> 3
	For nxI := 1 To Len(aDiaSem)
		aDiaSem[nxI,1] := !Empty(Substr(SXM->XM_Semana,nxI,1))
	Next
EndIf

Return(aDiaSem)


Static Function RetDiaMes(nOpc)
******************************************************
*
***

Local aDiaMes := {}
Local nxI     := 1

For nxI := 1 To 31
	aadd(aDiaMes,{.F.,StrZero(nxI,2)})
Next

If nOpc <> 3
	For nxI := 1 To Len(aDiaMes)
		aDiaMes[nxI,1] := !Empty(Substr(SXM->XM_Mensal,nxI,1))
	Next
EndIf

Return(aDiaMes)


Static Function FSetVars(aFields,nOpc)
******************************************************
*
***

Local nxI
local nPosField := aScan(aFields[FI_FREQUENCIA,3],aFields[FI_FREQUENCIA,2])

Do Case
	Case nPosField == 1
		aFields[FI_DIAHORA,1]:lVisible := .T.
		aFields[FI_DIAHORA,4]:lVisible := .T.
		aFields[FI_DIAMES,1]:SetDisable()
		aFields[FI_DIASEM,1]:SetDisable()
		aFields[FI_DIASEM,1]:lVisible  := .F.
		aFields[FI_DIAMES,1]:lVisible  := .F.
		aFields[FI_DIASEM,4]:lVisible  := .F.
		aFields[FI_DIAMES,4]:lVisible  := .F.
	Case nPosField == 2

		aFields[FI_DIAMES,1]:SetDisable()
		aFields[FI_DIASEM,1]:SetEnable()
		aFields[FI_DIASEM,1]:lVisible  := .T.
		aFields[FI_DIAMES,1]:lVisible  := .F.
		aFields[FI_DIASEM,4]:lVisible  := .T.
		aFields[FI_DIAMES,4]:lVisible  := .F.

	Case nPosField == 3

		aFields[FI_DIASEM,1]:SetDisable()
		aFields[FI_DIAMES,1]:SetEnable()
		aFields[FI_DIASEM,1]:lVisible  := .F.
		aFields[FI_DIAMES,1]:lVisible  := .T.
		aFields[FI_DIASEM,4]:lVisible  := .F.
		aFields[FI_DIAMES,4]:lVisible  := .T.
EndCase

For nxI := 1 To Len(aFields)
	If Upper(ValType(aFields[nxI,1])) == "O"
		aFields[nxI,1]:lActive := (nOpc == 3 .Or. nOpc == 4)
	EndIf
Next

If aScan(RetAcoesWF(1),{ |x| AllTrim( x[2] ) == AllTrim(aFields[FI_ROTINA,2])  }) >= 5 
	oBntPerg:lActive := .F.
Else
	oBntPerg:lActive := (nOpc == 3 .Or. nOpc == 4)
EndIf	

If aScan(RetAcoesWF(1),{ |x| AllTrim( x[2] ) == AllTrim(aFields[FI_ROTINA,2])  }) == 1
	aFields[FI_DEMANDA,1]:SetDisable()
Endif
Return


Static Function FSetHora(aFields)
******************************************************
*
***

If aFields[FI_DEMANDA,2]
	aFields[FI_DIAHORA,1]:SetDisable()
	aFields[FI_DIAHORA2,1]:SetDisable()
	aFields[FI_INTERVALO,1]:SetDisable()
Else	
	aFields[FI_DIAHORA,1]:SetEnable()
	aFields[FI_DIAHORA2,1]:SetEnable()
	aFields[FI_INTERVALO,1]:SetEnable()
EndIf

Return


Static Function FSetDemanda(aFields)
******************************************************
*
***

If RetAcoesWF(1)[ aScan(RetAcoesWF(1),{ |x| AllTrim( x[2] ) == AllTrim(aFields[FI_ROTINA,2])  }) , 3]
	aFields[FI_DEMANDA,1]:SetEnable()
	If aFields[FI_DEMANDA,2]
		aFields[FI_DIAHORA,1]:SetDisable()
		aFields[FI_DIAHORA2,1]:SetDisable()
		aFields[FI_INTERVALO,1]:SetDisable()
	Else	
		aFields[FI_DIAHORA,1]:SetEnable()
		aFields[FI_DIAHORA2,1]:SetEnable()
		aFields[FI_INTERVALO,1]:SetEnable()
	EndIf
Else
	aFields[FI_DEMANDA,2] := .F.
	aFields[FI_DEMANDA,1]:SetDisable()
	aFields[FI_DIAHORA,1]:SetEnable()
	aFields[FI_DIAHORA2,1]:SetEnable()
	aFields[FI_INTERVALO,1]:SetEnable()
EndIf

If aScan(RetAcoesWF(1),{ |x| AllTrim( x[2] ) == AllTrim(aFields[FI_ROTINA,2])  }) == 1
	aFields[FI_NOEMAIL,4]:lVisible  := .T.
	aFields[FI_EMAIL,1]:lVisible  := .F.
	aFields[FI_EMAIL,4]:lVisible  := .F.
	aFields[FI_EMAIL2,4]:lVisible  := .F.
Else
	aFields[FI_NOEMAIL,4]:lVisible  := .F.
	aFields[FI_EMAIL,1]:lVisible  := .T.
	aFields[FI_EMAIL,4]:lVisible  := .T.
	aFields[FI_EMAIL2,4]:lVisible  := .T.
EndIf

If aScan(RetAcoesWF(1),{ |x| AllTrim( x[2] ) == AllTrim(aFields[FI_ROTINA,2])  }) >= 5 
	oBntPerg:lActive := .F.
Else
	oBntPerg:lActive := .T.
EndIf	

FDelPerg(!lCarga)

If lCarga
	lCarga := !lCarga
EndIf	

Return


Static Function FCarrFields(nOpc)
******************************************************
*
***

If nOpc == 3
	aadd(aFields,{,"",RetAcoesWF(2),,"Rotina"})
	aadd(aFields,{,"Diária",RetPeriodo(),,"Frequência" })
	aadd(aFields,{,"00:00",,,"Hora para Envio      "})
	aadd(aFields,{,RetDiaSem(),,,"Dia da Semana para Envio"  })
	aadd(aFields,{,RetDiaMes(),,,"Dia do Mês para Envio"  })
	aadd(aFields,{,Space(512),,,"Endereços"})
	aadd(aFields,{,.F.,"Por demanda",,})
	aadd(aFields,{,,,,"No WF de Aviso de Compromisso, o e-mail utilizado é o informado no cadastro de"+Chr(13)+Chr(10)+ "Participantes."})
	aadd(aFields,{,"23:59",,,"até"})
	aadd(aFields,{,"00:10",,,"Intervalo"})
	aadd(aFields,{,,,,"Separe os destinatários com ponto e vírgula ';'"})
	aadd(aFields,{,.T.,"Ativar Workflow",,})
Else
	aadd(aFields,{,RetAcoesWF(2)[aScan(RetAcoesWF(2),Alltrim(SXM->XM_Descr))],RetAcoesWF(2),,"Rotina"})
	aadd(aFields,{,RetPeriodo()[SXM->XM_Tipo],RetPeriodo(),,"Frequência" })
	aadd(aFields,{,SXM->XM_HrIni,,,"Hora para Envio      "})
	aadd(aFields,{,RetDiaSem(nOpc),,,"Dia Semana para Envio"    })
	aadd(aFields,{,RetDiaMes(nOPc),,,"Dia do Mês para Envio"    })
	aadd(aFields,{,SXM->XM_Destino,,,"Endereços"})
	aadd(aFields,{,SXM->XM_Demanda,"Por demanda",,})
	aadd(aFields,{,,,,"No WF de Aviso de Compromisso, o e-mail utilizado é o informado no cadastro de"+Chr(13)+Chr(10)+ "Participantes."})
	aadd(aFields,{,SXM->XM_HrFim,,,"até"})
	aadd(aFields,{,SXM->XM_Interv,,,"Intervalo"})
	aadd(aFields,{,,,,"Separe os destinatários com ponto e vírgula ';'"})
	aadd(aFields,{,(SXM->XM_Ativo == "T"),"Ativar Workflow",,})
EndIf      

Return


Static Function FGravSXM(nOpc)
******************************************************
*
***

Local nxI
Local nTipo 	:= aScan(RetPeriodo(),aFields[ FI_FREQUENCIA,2 ])
Local cSemanal := ""
Local cMensal  := ""
Local aDias    := aFields[ FI_DIASEM,2 ]
Local aMensal  := aFields[ FI_DIAMES,2 ]

If (nOpc == 3)
	ConfirmSX8()
EndIf

If nTipo == 2
	For nxI := 1 To 7 
		If aDias[nxI][1] == .T.
			cSemanal  := cSemanal + "X"
			lOKSemana := .T.
		Else                    
			cSemanal  := cSemanal + Space(1)
		EndIf
	Next   
Else
	cSemanal := Space(7)  
EndIf
     
If nTipo ==  3
	For nxI := 1 To 31 
		If aMensal[nxI][1] == .T.
			cMensal := cMensal + "X"
			lOKMes  := .T.
		Else
			cMensal := cMensal + Space(1)
		EndIf
	Next   
Else
	cMensal := Space(31)  
EndIf

dbSelectArea("SXM")
RecLock("SXM",nOpc == 3)
If nOpc <> 5 
	If nOpc <> 2
		If nOpc == 3
			Replace XM_Filial With xFilial("SXM")
			Replace XM_Codigo With cCodigo
			Replace XM_Nome   With RetAcoesWF(1)[ aScan(RetAcoesWF(1),{ |x| AllTrim( x[2] ) == AllTrim(aFields[FI_ROTINA,2])  }) , 1]
			Replace XM_Descr  With aFields[FI_ROTINA,2]
		EndIf
		Replace XM_Tipo      With nTipo
		Replace XM_DtIni     With dDataBase
		Replace XM_DtFim		With dDataBase+3650
		Replace XM_HrIni		With aFields[ FI_DIAHORA,2 ]
		Replace XM_HrFim		With aFields[ FI_DIAHORA2,2 ]
		Replace XM_Interv		With aFields[ FI_INTERVALO,2]
		Replace XM_Semana		With cSemanal
		Replace XM_Mensal		With cMensal
		Replace XM_Ambient	With GetEnvServer()
		Replace XM_Demanda	With aFields[ FI_DEMANDA,2 ]
		Replace XM_Destino	With aFields[ FI_EMAIL,2 ]
		Replace XM_Acao		With "ExecWF('"+RetAcoesWF(1)[ aScan(RetAcoesWF(1),{ |x| AllTrim( x[2] ) == AllTrim(aFields[FI_ROTINA,2])  }) , 1]+"','"+AllTrim(SXM->XM_CODIGO)+"')"
		Replace XM_Ativo		With IIf(aFields[ FI_ATIVO,2 ],"T","F")
		Replace XM_NumTent	With 1
		Replace XM_TentExe	With 1
		   /*
		Replace XM_DtProx		With
		Replace XM_HrProx		With
		Replace XM_ID			With
		Replace XM_TimeOut	With
		*/
	EndIf	
Else 
  dbDelete()
EndIf

MsUnLock()

dbSelectArea("SX1")
dbSetOrder(1)
If !(dbSeek(cCodigo))
	FBntPerg(cCodigo,.F.)
EndIf

Return

Function FBntPerg(cCodigo,lMostra)
******************************************************
*
***

Local cRotina 	 := RetAcoesWF(1)[ aScan(RetAcoesWF(1),{ |x| AllTrim( x[2] ) == AllTrim(aFields[FI_ROTINA,2])  }) , 1]
Local aPerg	  	 := RetPerg(cRotina,cCodigo)
Default lMostra := .T.

dbSelectArea("SX1")
If !dbSeek(AllTrim(cCodigo))
	CreateSX1(aPerg)
EndIf	

Pergunte(cCodigo,lMostra)

Return


Function FDelPerg(lDel)
******************************************************
*
***

If !lDel
	Return(.T.)
EndIf
	
dbSelectArea("SX1")
dbSeek(cCodigo)

While !Eof() .And. AllTrim(cCodigo) == AllTRim(SX1->X1_Grupo)
	RecLock("SX1",.F.)
	dbDelete()
	MsUnLock()
	dbSkip()
EndDo

Return(.T.)


Function FGrvXMUpd()
******************************************************
*
***

Local cCodigo := "000001"

dbSelectArea("SXM")
dbSeek(xFilial("SXM")+cCodigo)
If !Eof()
   Return
EndIf   

dbSelectArea("SXM")
RecLock("SXM",.T.)
Replace XM_Filial 	With xFilial("SXM")
Replace XM_Codigo 	With "000001"
Replace XM_Nome   	With "WF99999"
Replace XM_Descr  	With "Update Automático - TOTVS First"
Replace XM_Tipo      With 2
Replace XM_DtIni     With Date()
Replace XM_DtFim		With Date()+3650
Replace XM_HrIni		With "00:00"
Replace XM_HrFim		With "23:59"
Replace XM_Interv		With "02:00"
Replace XM_Semana		With "X"
Replace XM_Mensal		With ""
Replace XM_Ambient	With "FirstUpdate"
Replace XM_Demanda	With .F.
Replace XM_Destino	With ""
Replace XM_Acao		With "ExecWF('WF99999','"+Alltrim(SXM->XM_CODIGO)+"')"
Replace XM_Ativo		With "T"
Replace XM_NumTent	With 1
Replace XM_TentExe	With 1

MsUnLock()

Return



Function ExecWF(cRotina,cXM_Codigo)
******************************************************
*
***

If !FindFunction(cRotina)
	ConOut("Rotina: "+cRotina+"-"+cXM_Codigo+" - Nao encontrada no repositório")
	Return
EndIf
cRotina := cRotina+"('"+AllTrim(cXM_Codigo)+"')"

&(cRotina)

Return