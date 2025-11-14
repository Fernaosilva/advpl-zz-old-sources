#INCLUDE "TMSAW30.CH"
#INCLUDE "PROTHEUS.CH"
Static Function MenuDef()
Return StaticCall(MATXATU,MENUDEF)
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSAW30  ³ Autor ³Patricia A. Salomao    ³ Data ³ 13.07.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Regiao Capital/Interior                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW30()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW30()
Local	aButtons 	:= {}

Private aRegFInf	:= {}
Private aRegFGrv	:= {}
Private cRegIni	:= ""
     
//-- Ajusta o SX3
AjustaSX3()

AAdd(aButtons, {'AUTOM',{|| TMSAW30Pcl() }, STR0001 , STR0002 })  //"Regiões Coligadas"###"R.Coligada"

AxCadastro("DWM",STR0003,,'TMSAW30TOk()' ,,{|nOpc| TMSAW30Fil(nOpc)},{|nOpc| TMSW30GRV(nOpc) } ,,/*bNoTTS*/, ,,aButtons,/*aACS*/)  //'Regiao Capital/Interior'

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMSAW30Vld³ Autor ³Patricia A. Salomao    ³ Data ³ 13.07.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao de Campo                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW30()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW30Vld() 
Local lRet   := .T.
Local cCampo := ReadVar()                 

If cCampo == 'M->DWM_TIPREG' 
	If !Empty(M->DWM_TIPTRA)
		MsgAlert(STR0004,STR0005) //"Se o Tipo da Regiao for 'Capital', nao devera ser informado o campo 'Tipo de Transporte'"###"ATENCAO"
		lRet := .F.
	EndIf           
ElseIf cCampo == 'M->DWM_CODREG' 
	IF M->DWM_CODREG <> cRegIni
		cRegIni	:= M->DWM_CODREG
		aRegFInf	:= {}
		aRegFGrv	:= {}		
	EndIf	
EndIf

Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMSAW30TOk³ Autor ³Patricia A. Salomao    ³ Data ³ 05.12.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao geral da Tela                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW30()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW30TOk()
Local lRet      := .T.
Local cQuery    := ''
Local cAliasQry := GetNextAlias()
Local aArea		 := GetArea()

If Inclui //-- Inclusao
	If M->DWM_TIPREG <> StrZero(2,Len(DWM->DWM_TIPREG))    //-- Capital
		cQuery := "SELECT COUNT(*) NCOUNT "
		cQuery += " FROM " + RetSqlName("DWM") + " DWM " 
		cQuery += " WHERE DWM_FILIAL = '" + xFilial("DWM") + "'"
		cQuery += "   AND DWM_CODREG = '" + M->DWM_CODREG + "'"
		cQuery += "   AND DWM_TIPREG = '" + StrZero(1,Len(DWM->DWM_TIPREG)) + "'"
		cQuery += "   AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)
		If (cAliasQry)->NCOUNT > 0
			MsgAlert(STR0006 ,STR0005) //"Ja existe esta Regiao cadastrada para outro Estado ... "###"ATENCAO"
			lRet := .F.
		EndIf             
		dbCloseArea()
	Else // Interior 
		cQuery := "SELECT COUNT(*) NCOUNT "
		cQuery += " FROM " + RetSqlName("DWM") + " DWM " 
		cQuery += " WHERE DWM_FILIAL = '" + xFilial("DWM") + "'"
		cQuery += "   AND DWM_CODREG = '" + M->DWM_CODREG + "'"
		cQuery += "   AND DWM_TIPREG = '" + M->DWM_TIPREG+ "'"
		cQuery += "   AND DWM_TIPTRA = '" + M->DWM_TIPTRA+ "'"	
		cQuery += "   AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)
		If (cAliasQry)->NCOUNT > 0
			MsgAlert(STR0007 ,STR0005) //"Ja existe estes dados cadastrados ... "###"ATENCAO"
			lRet := .F.
		EndIf
		dbCloseArea()		
	EndIf
EndIf

RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaSX3     ³ Autor ³ Patricia A. Salomao  ³ Data ³05.12.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ajusta o X3_VALID                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaSX3()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±/*/
Static Function AjustaSX3()
Local aArea := GetArea()

DbSelectArea("SX3")
dbSetOrder(2) 
If MsSeek("DWM_EST") .And. X3_RESERV <> "ƒ€"
	RecLock('SX3', .F.) 
	Replace X3_USADO   With "€€€€€€€€€€€€€€°"
   Replace X3_RESERV  With "ƒ€"
	MsUnlock()
EndIf

If MsSeek("DWM_CODREG") 
	IF SX3->X3_RESERV <> "ƒ€"
		RecLock('SX3', .F.) 
		Replace X3_USADO   With "€€€€€€€€€€€€€€°"
   	Replace X3_RESERV  With "ƒ€"
		MsUnlock()
	EndIf
	If Alltrim(SX3->X3_VALID) <> 'ExistCpo("DUY",M->DWM_CODREG,1) .AND. TMSAW30Vld()'	
		RecLock('SX3', .F.) 
		SX3->X3_VALID := 'ExistCpo("DUY",M->DWM_CODREG,1) .AND. TMSAW30Vld()'
		MsUnlock()
	EndIf
EndIf

If MsSeek("DWM_TIPREG") .And. X3_RESERV <> "ƒ€"
	RecLock('SX3', .F.) 
	Replace X3_USADO   With "€€€€€€€€€€€€€€°"
   Replace X3_RESERV  With "ƒ€"
	MsUnlock()
EndIf

RestArea(aArea)

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSAW30PclºAutor  ³Telso Carneiro      º Data ³  28/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definicao de Regioes Coligadas para definicao de Preco de  º±±
±±º          ³ Frete na aprovacao da proposta                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMSAW30                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                      

Function TMSAW30Pcl()
Local oCdrDes    
Local cCdrDes		
Local oLbx
Local cLbx 
Local cHead1 		:= AllTrim(Posicione('SX3', 2, 'DUY_GRPVEN', 'X3Titulo()')) 
Local cHead2 		:= AllTrim(Posicione('SX3', 2, 'DUY_DESCRI', 'X3Titulo()')) 
Local oLbxGr
Local cLbxGr 
Local oBtn1	
Local oBtn2
Local oBtn3
Local oBtn4
Local oCombOrd
Local aCombOrd
Local nOldOrdU
Local cCombOrd
Local oCdrPes		
Local cCdrPes		:= Space(TAMSX3('DUY_DESCRI')[1])
Local nPos        := 0
Local aArea			:= GetArea()
Local cRegiao		:= ""
Local aRegInf 		:= {}
Local	aRegGrv 		:= {}
Local nOpcAx		:= 0
Local	aRegInt     := {}
Local cRegInt		:= ""
Local nCnt1			:= 0
Local cAliasTRB 	:= GetNextAlias()

DbSelectArea("DWV")
dbSetOrder(1) 

nOpcx:= Iif(INCLUI,3,IIF(ALTERA,4,2))

If nOpcx == 2 	
	RegToMemory("DWM",.F.)	
	TMSAW30Fil(nOpcx)
ElseIf nOpcx == 3
	cRegiao := M->DWM_CODREG
	If Empty(cRegiao) .OR. (cRegiao <> cRegIni) //--Garante a passada pelo valido do campo DWM_CODREG
		aRegFInf := {}
		aRegFGrv := {}	
		RestArea(aARea)
		Return(Nil)
	EndIf                      
	TMSAW30Fil(nOpcx,.T.)
EndIf                  
cRegiao 	:= M->DWM_CODREG	
aRegInf 	:= aClone(aRegFInf)
aRegGrv 	:= aClone(aRegFGrv)

cCdrDes	:= cRegiao

DEFINE MSDIALOG oDlgEsp TITLE STR0008 FROM 00,00 TO 350,600 PIXEL  //"Frete para Regioes Coligadas"

aCombOrd:= {cHead1,cHead2}
@ 016,002 SAY STR0009 OF oDlgEsp PIXEL //"Pesq."
@ 015,020 COMBOBOX oCombOrd VAR cCombOrd ITEMS aCombOrd SIZE 50,50 OF oDlgEsp PIXEL ;
		ON CHANGE Iif( nOldOrdU <> oCombOrd:nAt,;
		(nOldOrdU := oCombOrd:nAt,;
		Iif( oCombOrd:nAt == 1,	(Asort(aRegInf,,,{|x,y| x[1]<y[1]}),Asort(aRegGrv,,,{|x,y| x[1]<y[1]})) ,;
		(Asort(aRegInf,,,{|x,y| x[2]<y[2]}),Asort(aRegGrv,,,{|x,y| x[2]<y[2]}))) ,	oLbx:UpsTable(),oLbx:Refresh(),	oLbxGr:UpsTable(),oLbxGr:Refresh()  ) ,"")

@ 015,070 MsGet oCdrPes VAR cCdrPes PICTURE "@!" SIZE 70,9 OF oDlgEsp PIXEL
oCdrPes:lReadOnly := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pesquisar Regiao				   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 015,140 BUTTON oPesq PROMPT OemToAnsi(STR0010) ;  //"Buscar"
			  ACTION (nPos:=Ascan(aRegInf,{|x| Alltrim(x[oCombOrd:nAt])==Alltrim(cCdrPes)}),;
			  		Iif(nPos!=0,(oLbx:nAt:=nPos,oLbx:SetFocus()),oLbx:nAt:=1),;
			  		nPos:=Ascan(aRegGrv,{|x| Alltrim(x[oCombOrd:nAt])==Alltrim(cCdrPes)}),;
			  		Iif(nPos!=0,(oLbxGr:nAt:=nPos,oLbxGr:SetFocus()),oLbxGr:nAt:=1),TMSW30Arr(0,@aRegInf,@aRegGrv,@oLbx,@oLbxGr,oCombOrd)) ;
			  SIZE 030,012 OF oDlgEsp PIXEL 		  

@ 016,190 SAY STR0011 SIZE 35,9 OF oDlgEsp PIXEL //'Reg.Destino'
@ 015,225 MsGet oCdrDes VAR cCdrDes PICTURE "@!" SIZE 30,9 OF oDlgEsp PIXEL
oCdrDes:lReadOnly := .T.

@ 030, 010 SAY STR0012 SIZE 80,9 OF oDlgEsp PIXEL //'Regioes Coligadas'
@ 040, 005 LISTBOX oLbx VAR cLbx ;
FIELDS HEADER cHead1 ,cHead2 COLSIZES 40,42  SIZE	135,130 OF oDlgEsp  PIXEL
oLbx:SetArray( aRegInf )
oLbx:bLine	:= { || { aRegInf[ oLbx:nAT, 1 ], aRegInf[ oLbx:nAT, 2 ]}}

@ 060, 145 BUTTON oBtn1 Prompt ">" ACTION TMSW30Arr(1,@aRegInf,@aRegGrv,@oLbx,@oLbxGr,oCombOrd) WHEN (nOpcx <> 2) SIZE 10,10 OF oDlgEsp Pixel
@ 070, 145 BUTTON oBtn2 Prompt "<" ACTION TMSW30Arr(2,@aRegInf,@aRegGrv,@oLbx,@oLbxGr,oCombOrd) WHEN (nOpcx <> 2) SIZE 10,10 OF oDlgEsp Pixel
@ 080, 145 BUTTON oBtn3 Prompt ">>" ACTION TMSW30Arr(3,@aRegInf,@aRegGrv,@oLbx,@oLbxGr,oCombOrd) WHEN (nOpcx <> 2) SIZE 10,10 OF oDlgEsp Pixel
@ 090, 145 BUTTON oBtn4 Prompt "<<" ACTION TMSW30Arr(4,@aRegInf,@aRegGrv,@oLbx,@oLbxGr,oCombOrd) WHEN (nOpcx <> 2) SIZE 10,10 OF oDlgEsp Pixel

@ 030, 165 SAY STR0013 SIZE 100,9 OF oDlgEsp PIXEL //'Regioes Frete da Reg.Destino'
@ 040, 160 LISTBOX oLbxGr VAR cLbxGr ;
FIELDS HEADER cHead1 ,cHead2 COLSIZES 40,42 SIZE	135,130 ;
OF oDlgEsp  PIXEL
oLbxGr:SetArray( aRegGrv )
oLbxGr:bLine	:=  { || { aRegGrv[ oLbxGr:nAT, 1 ], aRegGrv[ oLbxGr:nAT, 2 ]}}

ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{|| nOpcAx:=1, oDlgEsp:End()},{|| nOpcAx:=0, oDlgEsp:End()}) CENTERED

If nOpcAx == 1 
	aRegFInf := aClone(aRegInf)
	aRegFGrv := Aclone(aRegGrv)
	cRegiaIni:= cRegiao
EndIf	

RestArea(aARea)

Return(Nil)   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSW30Arr ºAutor  ³Telso Carneiro      º Data ³  29/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Escolha da Regiao base Frete regiao destino                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function TMSW30Arr(nTipo,aRegInf,aRegGrv,oLbx,oLbxGr,oCombOrd)
Local i

Do Case
	Case nTipo == 1 //>
		If !Empty(aRegInf[1,1] )
			//Inclui
			If Len(aRegGrv) == 1 .And. Empty(aRegGrv[1,1] )
				aRegGrv[1]:= aRegInf[oLbx:nAt]
			Else
				Aadd(aRegGrv,aRegInf[oLbx:nAt])
			EndIf
			//Exclui
			If Len(aRegInf) == 1
				aRegInf := {{SPace(TAMSX3('DUY_GRPVEN')[1]),Space(TAMSX3('DUY_DESCRI')[1])}}
			Else
				ADel(aRegInf,oLbx:nAt)
				aSize(aRegInf , Len(aRegInf)-1 )
			EndIf
		EndIf
	Case nTipo == 2 //<
		If !Empty(aRegGrv[1,1] )
			//Inclui
			If Len(aRegInf) == 1 .And. Empty(aRegInf[1,1] )
				aRegInf[1]:= aRegGrv[oLbxGr:nAt]
			Else
				Aadd(aRegInf,aRegGrv[oLbxGr:nAt])
			EndIf
			//Exclui
			If Len(aRegGrv) == 1
				aRegGrv := {{SPace(TAMSX3('DUY_GRPVEN')[1]),Space(TAMSX3('DUY_DESCRI')[1])}}
			Else
				ADel(aRegGrv,oLbxGr:nAt)
				aSize(aRegGrv , Len(aRegGrv)-1 )				   
			EndIf
		EndIf
	Case nTipo == 3 //>>
		If !Empty(aRegInf[1,1] )
			For i:=1 To Len(aRegInf)
				If Len(aRegGrv) == 1 .And. Empty(aRegGrv[1,1] )
					aRegGrv[1]:= aRegInf[i]
				Else
					Aadd(aRegGrv,aRegInf[i])
				EndIf
			Next
			aRegInf := {{SPace(TAMSX3('DUY_GRPVEN')[1]),Space(TAMSX3('DUY_DESCRI')[1])}}
		EndIf
	Case nTipo == 4 //<<
		If !Empty(aRegGrv[1,1] )
			For i:=1 To Len(aRegGrv)
				If Len(aRegInf) == 1 .And. Empty(aRegInf[1,1] )
					aRegInf[1]:= aRegGrv[i]
				Else
					Aadd(aRegInf,aRegGrv[i])
				EndIf
			Next
			aRegGrv := {{SPace(TAMSX3('DUY_GRPVEN')[1]),Space(TAMSX3('DUY_DESCRI')[1])}}
		EndIf
EndCase
If oCombOrd:nAt == 1
	Asort(aRegInf,,,{|x,y| x[1]<y[1]})
	Asort(aRegGrv,,,{|x,y| x[1]<y[1]})
Else	
	Asort(aRegInf,,,{|x,y| x[2]<y[2]})
	Asort(aRegGrv,,,{|x,y| x[2]<y[2]})
EndIf

oLbxGr:aArray:=aRegGrv
If oLbxGr:nAt > Len(aRegGrv)
	oLbxGr:nAt := Len(aRegGrv)
EndIf
oLbxGr:UpStable()
IF nTipo == 3 
	oLbxGr:GoTop()
Endif
oLbxGr:Refresh()

oLbx:aArray:=aRegInf
If oLbx:nAt > Len(aRegInf)
	oLbx:nAt := Len(aRegInf)
EndIf
oLbx:UpStable()
If nTipo == 4 
	oLbx:GoTop()
Endif
oLbx:Refresh()

Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSW30GRV ºAutor  ³Telso Carneiro      º Data ³  02/01/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava as Regioes Frete Capital/Interior                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ axCadastro                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TMSW30GRV(nOpc)
Local nCnt1 := 0

If nOpc == 3 .OR. nOpC == 4
	//-- Grava Arrays com Regioes Frete Capital/Interior
	DbSelectArea("DWV")
	DWV->(DbSetOrder(1))
	Begin Transaction
		//--Inclusao das Regioes Escolhidas
		For nCnt1 := 1 To Len(aRegFGrv)
			If !Empty(aRegFGrv[nCnt1,1]) .AND. !DWV->(DBSeek(xFilial("DWV")+M->DWM_CODREG+aRegFGrv[nCnt1,1]))
				RecLock("DWV",.T.)
				DWV->DWV_FILIAL := xFilial("DWV")
				DWV->DWV_CODREG := M->DWM_CODREG
				DWV->DWV_CDRBAS := aRegFGrv[nCnt1,1]
				DWV->(MsUnlock())
			EndIf
		Next nCnt1
		//--Exclusao das Regioes retiradas do Array
		For nCnt1 := 1 To Len(aRegFInf)
			If !Empty(aRegFInf[nCnt1,1]) .AND. DWV->(DBSeek(xFilial("DWV")+M->DWM_CODREG+aRegFInf[nCnt1,1]))
				RecLock("DWV",.F.)
				DWV->(DbDelete())
				DWV->(MsUnlock())
			EndIf
		Next nCnt1
	End Transaction
ElseIF nOpc == 5   
	If DWV->(DBSeek(xFilial("DWV")+DWM->DWM_CODREG))
		Begin Transaction
			While DWV->(!Eof()) .AND.	DWV->DWV_CODREG ==	DWM->DWM_CODREG
				RecLock("DWV",.F.)
				DWV->(DbDelete())
				DWV->(MsUnlock())
				DWV->(DbSkip())
			EnDdo
		End Transaction
	EndIf	
EndIf

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSAW30FilºAutor  ³Telso Carneiro      º Data ³  03/01/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega os Dados das Regiao Frete Capital/Interior         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMSAW30                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function TMSAW30Fil(nOpc,lMonta)
Local cRegiao  	:= ""
Local aRegInt  	:= {}
Local cRegInt 		:= ""
Local aArea			:= GetArea()
Local cAliasTRB 	:= GetNextAlias()
Local nCnt1			:= 0  
Default lMonta		:= .F.

DbSelectArea("DWV")
DbSetOrder(1)      

If nOpc == 2 .OR. nOpc == 4 .OR. lMonta		
	
	aRegFInf:= {}
	aRegFGrv:= {}

	cRegiao	   := M->DWM_CODREG
	aRegInt   	:= TmsNivSup(cRegiao,,.T.)
	
	For nCnt1 := 1 To Len(aRegInt)
		If !Empty(cRegInt)
			cRegInt += "',"
		EndIf
		cRegInt += "'"+aRegInt[nCnt1]
	Next nCnt1
	If !Empty(cRegInt)
		cRegInt += "'"
	EndIf
	
	cQuery := "SELECT DUY_GRPVEN, DUY_DESCRI "
	cQuery += "  FROM " + RetSqlName("DUY") + " DUY "
	cQuery += "WHERE "
	cQuery += "  NOT EXISTS(SELECT * FROM " + RetSqlName("DWV") + " DWV "
	cQuery += "		WHERE DWV_FILIAL = '" + xFilial( "DWV" ) + "' AND "
	cQuery += "		DWV_CDRBAS       = DUY_GRPVEN AND "
	cQuery += "		DWV.D_E_L_E_T_   = ' ') AND "
	cQuery += "DUY_FILIAL='" + xFilial( "DUY" ) + "' AND "
	cQuery += "DUY_CDRCOL IN (" + cRegInt + ") AND "
	cQuery += "DUY_GRPVEN<>'" + cRegiao + "' AND "
	cQuery += "DUY.D_E_L_E_T_ =' '"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB, .F., .T.)
	
	While (cAliasTRB)->(!Eof())
		Aadd(aRegFInf,{(cAliasTRB)->DUY_GRPVEN,(cAliasTRB)->DUY_DESCRI})
		(cAliasTRB)->(DbSkip())
	EndDo
	(cAliasTRB)->(DbCloseArea())
	
	If Len(aRegFInf) == 0
		aRegFInf:= {{SPace(TAMSX3('DUY_GRPVEN')[1]),Space(TAMSX3('DUY_DESCRI')[1])}}
	EndIf
	
	cQuery := "SELECT DWV_CDRBAS,DUY_DESCRI "
	cQuery += "  FROM " + RetSqlName("DWV") + " DWV "
	cQuery += "  JOIN " + RetSqlName("DUY") + " DUY "
	cQuery += "    ON DUY.DUY_FILIAL = '"+xFilial("DUY")+"'"
	cQuery += "   AND DUY_GRPVEN     = DWV_CDRBAS "
	cQuery += "   AND DUY.D_E_L_E_T_ = ' ' "
	cQuery += "WHERE "
	cQuery += "DWV_FILIAL='" + xFilial( "DWV" ) + "' AND "
	cQuery += "DWV_CODREG = '" + cRegiao + "' AND "
	cQuery += "DWV.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB, .F., .T.)
	
	While (cAliasTRB)->(!Eof())
		Aadd(aRegFGrv,{(cAliasTRB)->DWV_CDRBAS,(cAliasTRB)->DUY_DESCRI})
		(cAliasTRB)->(DbSkip())
	EndDo
	(cAliasTRB)->(DbCloseArea())
	
	If Len(aRegFGrv) == 0
		aRegFGrv:= {{SPace(TAMSX3('DUY_GRPVEN')[1]),Space(TAMSX3('DUY_DESCRI')[1])}}
	EndIf            
EndIf

RestArea(aArea)

Return(Nil)
