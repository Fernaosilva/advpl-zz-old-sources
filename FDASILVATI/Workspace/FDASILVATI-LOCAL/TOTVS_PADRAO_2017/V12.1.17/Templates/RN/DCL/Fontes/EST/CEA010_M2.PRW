#include "Protheus.ch"

#DEFINE CANCEL		2

#DEFINE CONFIRMA 	1


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CEA010_M2 ºAutor  ³ Antonio Cordeiro   º Data ³  OUT/2013   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Interface auxiliar para distribuicao das quantidades entre º±±
±±º		     ³ os armazens.          	    							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Temple DCL.                                                º±±                                                                                                                               ol
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function CEA010_M2()

Local bBlock    := {||aDados:= AClone(oGetDados:aCols), nOpcao:=CONFIRMA ,oDlgFil:End()}
Local nOpcao    := 0
Local nCount 	:= 0
Local oDlgFil,oMark, oGetUF ,oPanel,oChecMark,oPanTPDem,oSButFilt,oGrpDemand,oCheckTRF
Local oBrowse,bPadrao
Local i:=0
Local oFontTit1:=TFont():New("Courier New",09,-18,,.T.,,,,.T.,.F.)     //Negrito//

Private aDados 	:= {}
Private oOK   		:= LoadBitmap(GetResources(),'LBOK')
Private oNO   		:= LoadBitmap(GetResources(),'LBNO')
Private lVisual     :=IIF(!Altera .AND. !inclui,.T.,.F.)

Private oQtSol
Private nQtSol     :=M->LBZ_QTDSOL
Private oQtRec
Private nQtRec     :=M->LBZ_QTDREC
Private oPerSobra
Private nPerSobra  :=M->LBZ_DIFER


Dbselectarea('LBZ')
aHeaderEX:={}
SX3->(DbSetOrder(2))

aAdd(aHeaderEx, {'Item','Item','@!'	         ,3 ,0             ,".T."        ,             ,"C"         ,""         ,               ,""," "})
IF SX3->(DBSEEK('LBZ_LOCA01'))
	// aAdd(aHeaderEx, {cNomeCpo           ,cNomeCpo     ,'@!'	         ,len(xCampo)     ,0             ,".T."        ,             ,"C"         ,"SA1P"         ,               ,""," "})
	aadd(aHeaderex,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,IIF(!lVisual,SX3->X3_VALID,.F.),SX3->X3_USADO,SX3->X3_TIPO,"LB6",SX3->X3_CONTEXT } )
ENDIF
IF SX3->(DBSEEK('LBZ_CONG01'))
	aadd(aHeaderex,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,IIF(!lVisual,SX3->X3_VALID,.F.),SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT } )
ENDIF
IF SX3->(DBSEEK('LBZ_QTLO01'))
	aadd(aHeaderex,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,IIF(!lVisual,SX3->X3_VALID,.F.),SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT } )
ENDIF


//IF SX3->(DBSEEK('LBZ_QTDSOL'))
//	aadd(aHeaderex,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT } )
//ENDIF


FOR I:=1 TO nTotCampos
	_aLinha:={}
	aadd(_aLinha,strzero(I,3))
	cLocal:="M->LBZ_LOCA"+STRZERO(I,2)
	nQTLOC:="M->LBZ_QTLO"+STRZERO(I,2)
	aadd(_aLinha,&(cLocal))
	LB6->(dbSetOrder(1))
	If  LB6->(dbSeek(xFilial('LB6')+&(cLocal)))
		aadd(_aLinha,LB6->LB6_NREDUZ)
	ELSE
		aadd(_aLinha,'')
	ENDIF
	aadd(_aLinha,&(nQtLoc))
	//aadd(_aLinha,M->LBZ_VO20GF)
	aadd(_aLinha,.f.)
	aadd(aDados, aClone(_aLinha))
NEXT

IF LEN(aDados)<=0
	MsgAlert(' Campos Cessionarias não localizados !! ')
	RETURN('01')
ENDIF

DEFINE MSDIALOG oDlgFil TITLE "Distribuicao Bombeios" FROM 000, 000 TO 550, 900 PIXEL
EnchoiceBar(oDlgFil,{ || nOpcao:=CONFIRMA ,oDlgFil:End()} , {|| nOpcao:=CANCEL ,oDlgFil:End() },,{})
@ 050, 000 MSPANEL oPanelUF SIZE 250, 018 OF oDlgFil COLORS 0, 16777215 RAISED
oPanelUF	:Align := CONTROL_ALIGN_TOP

@ 050,050 Say "Qtd.Solicitada: " Size 50,50   	PIXEL OF oDlgFil
@ 050,085 MsGet oQtSol Var nQtSol PICTURE "@E 99,999,999"  WHEN .F. 	Size 50,10   PIXEL OF oDlgFil

@ 050,150 Say "Vol.Rec.20 Graus: " Size 50,50   	PIXEL OF oDlgFil
@ 050,200 MsGet oQtRec Var nQtRec PICTURE "@E 99,999,999"	WHEN .F. 	Size 50,10   PIXEL OF oDlgFil

IF nPerSobra>0
	@ 050,265 Say 'Sobra' FONT oFontTit1 COLOR CLR_BLUE Size 50,50 PIXEL OF oDlgFil
ELSEIF nPerSobra<0
	@ 050,265 Say 'Perda' FONT oFontTit1 COLOR CLR_RED Size 50,50 PIXEL OF oDlgFil
ELSE
	@ 050,265 Say 'Sem diferença' FONT oFontTit1 COLOR CLR_WHITE Size 50,200 PIXEL OF oDlgFil
Endif
@ 050,310 MsGet oPerSobra Var nPerSobra PICTURE "@E 9,999,999"	WHEN .F. 	Size 50,10   PIXEL OF oDlgFil



//oGetDados:= MsNewGetDados():New(000, 000, 1000, 1000, GD_INSERT+GD_UPDATE , "AllwaysTrue", "AllwaysTrue", "", {"LBZ_LOCA01","LBZ_QTLO01"},, Len(aDados) ,"U_VALIDA1()", "", "U_VALIDA2()", oDlgFil, aHeaderEx, aDados)

//1º.Distancia Topo
//2º.Distancia Lateral Esquerda 1 Borda
//3º.Distancia Inferior em relação a distancia 1º.
//4º.Distancia Lateral em relação a ditancia 2ª.
oGetDados:= MsNewGetDados():New(080, 050, 250, 400,GD_INSERT+GD_UPDATE  , "U_CEA010LIN_OK()", "AllwaysTrue", "", {"LBZ_LOCA01","LBZ_QTLO01"},, Len(aDados) ,"U_CEA010CPO_OK()", "", "AllwaysTrue", oDlgFil, aHeaderEx, aDados)
//DEFINE MSDIALOG oDlgFil TITLE "Distribuicao Bombeios" FROM 000, 000 TO 650, 1200 PIXEL
//EnchoiceBar(oDlgFil,{ || nOpcao:=CONFIRMA ,oDlgFil:End()} , {|| nOpcao:=CANCEL ,oDlgFil:End() },,{})
//@ 059, 000 MSPANEL oPanelUF SIZE 250, 018 OF oDlgFil COLORS 0, 16777215 RAISED
//oPanelUF	:Align := CONTROL_ALIGN_TOP

//oGetDados:= MsNewGetDados():New(000, 000, 1000, 1000, GD_INSERT+GD_UPDATE , "AllwaysTrue", "AllwaysTrue", "", {"LBZ_LOCA01","LBZ_QTLO01"},, Len(aDados) ,"U_VALIDA1()", "", "U_VALIDA2()", oDlgFil, aHeaderEx, aDados)
//oGetDados:= MsNewGetDados():New(035, 001, 143, 315,GD_INSERT+GD_UPDATE  , "AllwaysTrue", "AllwaysTrue", "", {"LBZ_LOCA01","LBZ_QTLO01"},, Len(aDados) ,"U_VALIDA1()", "", "U_VALIDA2()", oDlgFil, aHeaderEx, aDados)

//oGetDados:oBrowse:Align 	:= CONTROL_ALIGN_ALLCLIENT
bPadrao  := oGetDados:oBrowse:bldblclick

ACTIVATE MSDIALOG oDlgFil CENTER

IF nOpcao == 1
	_nPosLoc  := ASCAN(aheaderex,{|x| ALLTRIM(x[2]) == "LBZ_LOCA01"})
	_nPosQt   := ASCAN(aheaderex,{|x| ALLTRIM(x[2]) == "LBZ_QTLO01"})
	_nPosCong := ASCAN(aheaderex,{|x| ALLTRIM(x[2]) == "LBZ_CONG01"})
	
	FOR I:= 1 TO LEN(aDados)
		oGetDados:aCols
		cLocal:="M->LBZ_LOCA"+STRZERO(I,2)
		nQTLOC:="M->LBZ_QTLO"+STRZERO(I,2)
		cCong :="M->LBZ_CONG"+STRZERO(I,2)
		&(cLocal):=oGetDados:aCols[I,_nPosLoc]
		&(nQtLoc):=oGetDados:aCols[I,_nPosQt]
		&(cCong) :=oGetDados:aCols[I,_nPosCong]
	NEXT
Endif

Return ('01')


User Function CEA010CPO_OK()

Local _lRet:=.T.
Local i:=0
Local nVolume := 0
Local J:=0
Local nQtd:=0
Local nVar1:=""

IF !lVisual
	
	IF ALLTRIM(READVAR())=='M->LBZ_LOCA01'
		FOR I:=1 TO LEN(aDados)
			IF I<>n
				IF oGetDados:aCols[I,2]==&(READVAR())
					MsgAlert('Cessionaria ja digitada na linha: '+strzero(i,3))
					_lRet:=.F.
				Endif
			ENDIF
		NEXT
		IF _lRet
			LB6->(dbSetOrder(1))
			IF  !LB6->(dbSeek(xFilial('LB6')+&(READVAR())))
				_lRet:=.F.
				MsgAlert('Cessionaria nao cadastrada')
			ELSE
				oGetDados:aCols[n,3]:=LB6->LB6_NREDUZ
			ENDIF
		ENDIF
	ELSEIF ALLTRIM(READVAR())=='M->LBZ_QTLO01'
		oGetDados:aCols[n,4]:=&(READVAR())
		FOR I:=1 TO LEN(aDados)
			IF I==N
				nQtd:=0
				FOR J:=1 TO LEN(aDados)
					IF I=LEN(aDados)
						IF J<>1
							nQtd +=oGetDados:aCols[j,4]
						ENDIF
					ELSE
						IF I+1<>J
							nQtd +=oGetDados:aCols[j,4]
						ENDIF
					ENDIF
				NEXT
				nVolume := nQtSol-nQtd
				IF nVolume > 0
					IF I<>len(aDados)
						oGetDados:aCols[I+1,4]:=nVolume
					ELSE
						oGetDados:aCols[1,4]:=nVolume
					ENDIF
				ELSEIF nVolume < 0
					nQtd:=0
					MsgAlert("Volume negativo Invalido")
					FOR J:=1 TO LEN(aDados)
						IF J<>I
							nQtd +=oGetDados:aCols[j,4]
						ENDIF
					NEXT
				ENDIF
				EXIT
			ENDIF
		NEXT
		
	Endif
ELSE
	MsgAlert('Em modo Visual Alteração não Permitida!! ')
	_lRet:=.F.
Endif
return(_lRet)


User Function CEA010LIN_OK()

Local _lRet:=.T.

return(_lRet)



