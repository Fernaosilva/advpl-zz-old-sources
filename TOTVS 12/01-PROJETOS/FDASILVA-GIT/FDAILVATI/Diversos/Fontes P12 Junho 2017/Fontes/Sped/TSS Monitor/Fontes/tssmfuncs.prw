#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "TSSMFUNCS.CH"

#DEFINE	_nSEGxHOR	3600
#DEFINE	_nSEGxMIN	60

Function TSSMFunAvs(cCaption,cMensagem,aBotoes,nSize,cCaption2,lGet)
Local ny        := 0
Local nx        := 0
Local aSize  := {{227,450,35,210,65,185,99}} // Tamanho 3
Local nLinha    := 0
Local cMsgButton:= ""
Local oGet, oBt,oArialB11,oPopup 

Private oDlgAviso
Private nOpcAviso := 0

Default	lGet	:=	.F.

cCaption2 := Iif(cCaption2 == Nil, cCaption, cCaption2)

DEFINE FONT oArialB11 NAME "Arial" SIZE 0, -11 BOLD

DEFINE MSDIALOG oDlgAviso FROM 000,000 TO 380,390 TITLE cCaption PIXEL

@ 005 ,005 TO 080,190 LABEL STR0001 OF oDlgAviso PIXEL	//'Mensagem'
@ 085 ,005 TO 170,190 LABEL STR0002 OF oDlgAviso PIXEL	//'Solução'

@ 000,000 BITMAP oPopup RESNAME "popup.jpg" OF oDlgAviso SIZE 380,390 NOBORDER WHEN .F. PIXEL ADJUST .T.

@ 020,010  SAY cCaption2 Of oDlgAviso PIXEL SIZE 180,055 FONT oArialB11

If lGet
	@ 100 ,010  GET oGet VAR cMensagem Of oDlgAviso PIXEL SIZE 175,060 READONLY MEMO
Else
	@ 100,010  SAY cMensagem Of oDlgAviso PIXEL SIZE 180,060 FONT oArialB11
EndIf
 
ny := (390/2)-36
For nx:=1 to Len(aBotoes)
	cAction:="{||nOpcAviso:="+Str(Len(aBotoes)-nx+1)+",oDlgAviso:End()}"
	bAction:=&(cAction)
	cMsgButton:= OemToAnsi(AllTrim(aBotoes[Len(aBotoes)-nx+1]))
	cMsgButton:= IF( ( "&" $ SubStr( cMsgButton , 1 , 1 ) ) , cMsgButton , ( "&"+cMsgButton ) )
	oBt	:=	TButton():New(173,ny,cMsgButton, oDlgAviso,bAction,32,15,,oDlgAviso:oFont,.F.,.T.,.F.,,.F.,,,.F.)
	ny -= 35
	oBt:SETCSS( STYLE_BTN_COMFIRM )
Next nx

ACTIVATE MSDIALOG oDlgAviso CENTERED

Return (nOpcAviso)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSSONLine ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que verifica se o TSS indicado está ON-LINE          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TSSONLine(cURL,cRetError)
Local	oWs
Local	lRetorno	:=	.T.

oWs := WsSpedCfgNFe():New()
oWs:cUserToken := "TOTVS"
oWS:_URL := AllTrim(cURL)+"/SPEDCFGNFe.apw"
If oWs:CFGCONNECT()
	lRetorno := .T.
Else
	If cRetError==Nil
		TSSMFunAvs("TSSMonitor - Totvs Service Monitor",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3,STR0003)	//"Totvs Service SPED não está acessível."
	Else
		cRetError	+=	"ERRO - "+IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
	EndIf
	lRetorno := .F.
EndIf 

Return lRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSSCFG`   ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que verifica a entidade esta configurada corretamente³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TSSCFG(cURL,cIdEnt,cAviso,cAviso2)
Local	lRetorno	:= .T.
Local	oWs
Local   nX := 0

cAviso		:=	""
cAviso2		:=	""

oWs := WsSpedCfgNFe():New()
oWs:cUserToken 	:= "TOTVS"
oWs:cID_ENT    	:= cIdEnt
oWS:_URL 		:= AllTrim(cURL)+"/SPEDCFGNFe.apw"		
If oWs:CFGReady()
	lRetorno := .T.
	cAviso	+=	STR0004	//"As configurações da entidade no servidor TSS está correta e operando normalmente."
Else
	cAviso	+=	"ERRO - "+IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
	lRetorno := .F.
EndIf                                                                 

If lRetorno
	oWs:cUserToken 	:= "TOTVS"
	oWs:cID_ENT    	:= cIdEnt
	oWS:_URL 		:= AllTrim(cURL)+"/SPEDCFGNFe.apw"		
	If oWs:CFGStatusCertificate()
		If Len(oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE) > 0
			For nX := 1 To Len(oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE)
				If oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE[nx]:DVALIDTO-30 <= Date()
					cAviso2	+=	STR0005+Dtoc(oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE[nX]:DVALIDTO)	//"ERRO - Os serviços estão configurados e funcionando corretamente, porém o certificado digital irá vencer em: "
					lRetorno := .F.
			    EndIf
			Next nX
			If Empty(cAviso2)
				cAviso2	+=	STR0006	//"As configurações de certificado para esta entidade está correta e operando normalmente."
			EndIf
		Else
			cAviso2	+=	STR0007	//"ERRO - Os serviços NÃO estão funcionando corretamente devido ao certificado estar sem as informações importantes."
			lRetorno := .F.
		EndIf
	Else
		cAviso2	+=	STR0008	//"ERRO - Os serviços NÃO estão funcionando corretamente devido ao certificado estar ausente."
		lRetorno := .F.
	EndIf
Else
	cAviso2	+=	STR0009	//"ALERTA - Não é possível avaliar as configurações de certificado digital com a persistência do erro anterior."
EndIf

Return(lRetorno)

Function Date2StrBra(dData)
	Local	cData	:=	""

	If !Empty(dData)
		cData	:=	StrZero(Day(dData),2)+"/"+StrZero(Month(dData),2)+"/"+StrZero(Year(dData),4)
	EndIf
	
Return cData

Function TSSMFunTmp(cVarA,cVarB)
Local	cRetCalc	:=	""
Local	nX			:=	0
Local	dDataA		:=	CToD(SubStr(cVarA,1,10))
Local	dDataB		:=	CToD(SubStr(cVarB,1,10))
Local	nDiaA		:=	Val(SubStr(cVarA,1,2))
Local	nMesA		:=	Val(SubStr(cVarA,4,2))
Local	nAnoA		:=	Val(SubStr(cVarA,7,4))
Local	nDiaB		:=	Val(SubStr(cVarB,1,2))
Local	nMesB		:=	Val(SubStr(cVarB,4,2))
Local	nAnoB		:=	Val(SubStr(cVarB,7,4))
Local	nHorA		:=	Val(SubStr(cVarA,14,2))
Local	nMinA		:=	Val(SubStr(cVarA,17,2))
Local	nSegA		:=	Val(SubStr(cVarA,20,2))
Local	nHorB		:=	Val(SubStr(cVarB,14,2))
Local	nMinB		:=	Val(SubStr(cVarB,17,2))
Local	nSegB		:=	Val(SubStr(cVarB,20,2))
Local	nMinutos	:=	0
Local	nSegundos	:=	0
Local	nHoras		:=	0
Local	nDias		:=	0
Local	nMeses		:=	0
Local	nAnos		:=	0

If Len(AllTrim(cVarA))==21 .And. Len(AllTrim(cVarB))==21
	If nAnoA==nAnoB
		If nMesA==nMesB
			If nDiaA==nDiaB
				If nHorA==nHorB
					If nMinA==nMinB
						nSegundos	:=	nSegB-nSegA
					Else
						//Acerto dos segundos ateh dar 1 minuto
						If nSegA>0
							For nX := nSegA+1 To 60
								nSegundos++
							Next nX
							If nSegundos>0	//Se fui ateh o 60 sengundo, tenho que somar 1 minuto.
								nMinA++
							EndIf
						EndIf
				        
						//Acerto dos minutos - como estah na mesma hora, o maximo serah 60 minutos
						For nX := nMinA+1 To nMinB
							nMinutos++
						Next nX
						
						//Depois que cheguei na hora "B", acerto os segundos
						For nX := 1 To nSegB
							If nSegundos==60
								nMinutos++
								nSegundos	:=	0
							EndIf
							nSegundos++
						Next nX
					EndIf
				Else
					//Acerto dos segundos ateh dar 1 minuto
					If nSegA>0
						For nX := nSegA+1 To 60
							nSegundos++
						Next nX
						If nSegundos>0	//Se fui ateh o 60 sengundo, tenho que somar 1 minuto.
							nMinA++
						EndIf
					EndIf
					
					//Acerto dos minutos
					If nMinA>0
						For nX := nMinA+1 To 60
							nMinutos++
						Next nX
						If nMinutos>0	//se fui ateh 60 minutos, tenho que somar 1 hora
							nHorA++
						EndIf
					EndIf
					
					//Acerto das horas - como estah no mesmo dia, o maximo serah 24 horas
					For nX := nHorA+1 To nHorB	
						nHoras++
					Next nX
	                
					//Depois que cheguei na hora "B", acerto os segundos
					For nX := 1 To nSegB
						If nSegundos==60
							nMinutos++
							nSegundos	:=	0
						EndIf
						nSegundos++
					Next nX
		
	                //Agora certo os minutos
					For nX := 1 To nMinB
						If nMinutos==60
							nHoras++
							nMinutos	:=	0
					    EndIf
						nMinutos++
					Next nX
				EndIf
			Else
				//Acerto dos segundos ateh dar 1 minuto
				If nSegA>0
					For nX := nSegA+1 To 60
						nSegundos++
					Next nX
					If nSegundos>0	//Se fui ateh o 60 sengundo, tenho que somar 1 minuto.
						nMinA++
					EndIf
				EndIf
				
				//Acerto dos minutos
				If nMinA>0
					For nX := nMinA+1 To 60
						nMinutos++
					Next nX
					If nMinutos>0	//se fui ateh 60 minutos, tenho que somar 1 hora
						nHorA++
					EndIf
				EndIf
					
				//Acerto das horas
				If nHorA>0
					For nX := nHorA+1 To 24
						nHoras++
					Next nX
					If nMinutos>0	//se fui ateh 24 horas, tenho que somar 1 dia
						nDiaA++
					EndIf
				EndIf
				
				//Acerto dos dias - como estah no mesmo mes, o maximo eh 31 dias
				For nX := nDiaA+1 To nDiaB
					nDias++
				Next nX
				
				//Depois que cheguei no dia "B", acerto os segundos
				For nX := 1 To nSegB
					If nSegundos==60
						nMinutos++
						nSegundos	:=	0
					EndIf
					nSegundos++
				Next nX
	
				//Depois que cheguei no dia "B", acerto os minutos
				For nX := 1 To nMinB
					If nMinutos==60
						nHoras++
						nMinutos	:=	0
				    EndIf
					nMinutos++
				Next nX
	
			    //Depois que cheguei no dia "B", acerto as horas
				For nX := 1 To nHorB
					If nHoras==24
						nDias++
						nHoras	:=	0
				    EndIf
					nHoras++
				Next nX
				
				//transformo os dias em horas
				For nX := 1 To nDias
					nHoras	+=	nDias*24
				Next nX
				
			EndIf
		Else
			//Acerto dos segundos ateh dar 1 minuto
			If nSegA>0
				For nX := nSegA+1 To 60
					nSegundos++
				Next nX
				If nSegundos>0	//Se fui ateh o 60 sengundo, tenho que somar 1 minuto.
					nMinA++
				EndIf
			EndIf
			
			//Acerto dos minutos
			If nMinA>0
				For nX := nMinA+1 To 60
					nMinutos++
				Next nX
				If nMinutos>0	//se fui ateh 60 minutos, tenho que somar 1 hora
					nHorA++
				EndIf
			EndIf
			
			//Acerto das horas
			If nHorA>0
				For nX := nHorA+1 To 24
					nHoras++
				Next nX
				If nMinutos>0	//se fui ateh 24 horas, tenho que somar 1 dia
					nDiaA++
				EndIf
			EndIf
			
			//Acerto dos dias - como estah no mesmo mes, o maximo eh 31 dias
			For nX := nDiaA+1 To LastDay(dDataA)
				nDias++
			Next nX
			If nDias>0	//se fui ateh 24 horas, tenho que somar 1 dia
				nMesA++
			EndIf
			
			//Acerto os meses - como estah no mesmo anos, o maximo eh 12 meses	
			For nX := nMesA+1 To nMesB
				nMeses++
			Next nX
			
			//Depois que cheguei no mes "B", acerto os segundos
			For nX := 1 To nSegB
				If nSegundos==60
					nMinutos++
					nSegundos	:=	0
				EndIf
				nSegundos++
			Next nX
	
			//Depois que cheguei no mes "B", acerto os minutos
			For nX := 1 To nMinB
				If nMinutos==60
					nHoras++
					nMinutos	:=	0
			    EndIf
				nMinutos++
			Next nX
	
		    //Depois que cheguei no mes "B", acerto as horas
			For nX := 1 To nHorB
				If nHoras==24
					nDias++
					nHoras	:=	0
			    EndIf
				nHoras++
			Next nX
			
			//transformo os dias em horas
			For nX := 1 To nDias
				If nHoras>744	//744 Indica horas de um mes.
					Exit
				Else
					nHoras	+=	nDias*24
				EndIf
			Next nX
			
		    //transformando meses em horas		    
		    For nX := nMesA To nMesA+nMeses
				If nHoras>744	//744 Indica horas de um mes.
					Exit
				Else
				    If nX>12
					    nHoras	+=	LastDay(CToD("01/"+StrZero(nX-12,2)+"/"+StrZero(nAnoA+1,4)))*24
					Else
						nHoras	+=	LastDay(CToD("01/"+StrZero(nX,2)+"/"+StrZero(nAnoA,4)))*24
					EndIf
				EndIf
		    Next nX
		EndIf
	Else
		//Acerto dos segundos ateh dar 1 minuto
		If nSegA>0
			For nX := nSegA+1 To 60
				nSegundos++
			Next nX
			If nSegundos>0	//Se fui ateh o 60 sengundo, tenho que somar 1 minuto.
				nMinA++
			EndIf
		EndIf
		
		//Acerto dos minutos
		If nMinA>0
			For nX := nMinA+1 To 60
				nMinutos++
			Next nX
			If nMinutos>0	//se fui ateh 60 minutos, tenho que somar 1 hora
				nHorA++
			EndIf
		EndIf
			
		//Acerto das horas
		If nHorA>0
			For nX := nHorA+1 To 24
				nHoras++
			Next nX
			If nMinutos>0	//se fui ateh 24 horas, tenho que somar 1 dia
				nDiaA++
			EndIf
		EndIf
		
		//Acerto dos dias - como estamos em anos diferentes, o maximo eh 31 dias
		For nX := nDiaA+1 To LastDay(dDataA)
			nDias++
		Next nX
		If nDias>0	//se fui ateh 24 horas, tenho que somar 1 dia
			nMesA++
		EndIf
		
		//Acerto os meses - como estamos em anos diferentes, o maximo eh 12 meses	
		For nX := nMesA+1 To 12
			nMeses++
		Next nX
		If nMeses>0	//se fui ateh 24 horas, tenho que somar 1 dia
			nAnos++
		EndIf
	
		//Acerto os anos, como estamos em anos diferentes, somo mais 1	
		For nX := nAnoA+1 To nAnoB
			nAnos++
		Next nX
		
		//Depois que cheguei no mes "B", acerto os segundos
		For nX := 1 To nSegB
			If nSegundos==60
				nMinutos++
				nSegundos	:=	0
			EndIf
			nSegundos++
		Next nX
	
		//Depois que cheguei no mes "B", acerto os minutos
		For nX := 1 To nMinB
			If nMinutos==60
				nHoras++
				nMinutos	:=	0
		    EndIf
			nMinutos++
		Next nX
	
	    //Depois que cheguei no ano "B", acerto as horas
		For nX := 1 To nHorB
			If nHoras==24
				nDias++
				nHoras	:=	0
		    EndIf
			nHoras++
		Next nX
		
		//transformo os dias em horas
		For nX := 1 To nDias
			nHoras	+=	nDias*24
		Next nX
		
	    //transformando meses/anos em horas
	    For nX := 1 To nMeses*Iif(nAnos==0,1,nAnos)
	    	nHoras	+=	LastDay(CToD("01/"+StrZero(nMesA,2)+nX-Iif(nX>12,12,0)+"/"+StrZero(nAnoA+Iif(nX>12,1,0),4)))*24
	    Next nX
	EndIf
EndIf

cRetCalc	:=	StrZero(nHoras,2)+":"+StrZero(nMinutos,2)+":"+StrZero(nSegundos,2)

Return cRetCalc

Function TSSMSlvURL(cUrl)
Local	lRet	:=	.T.
Local	cArq	:=	"TSSMonURL.TSS"
Local	cTexto	:=	""
Local	lApaga	:=	.T.
Local	nHandle	:=	0

If !File(cArq)
	nHandle := FCreate(cArq)
 	If nHandle > 0
 		FWrite(nHandle,cURL+CHR(10)+CHR(13))
 		FClose(nHandle)
	EndIf
	FClose(cArq)
Else
	FT_FUse(cArq)
	FT_FGotop()
	While ( !FT_FEof() )
		cTexto += FT_FREADLN()
		If cUrl$cTexto
			lApaga	:=	.F.
			Exit
		EndIf
		FT_FSkip()
	EndDo
	cTexto += cURL+CHR(10)+CHR(13)
	FT_FUse()
	
	If lApaga
		Ferase(cArq)
		
		nHandle := FCreate(cArq)
	 	If nHandle > 0
	 		FWrite(nHandle,cTexto+CHR(10)+CHR(13))
	 		FClose(nHandle)
		EndIf
	EndIf
EndIf

If lApaga
	If nHandle==0
		TSSMFunAvs(STR0010,STR0011,{"Ok"},3,STR0012)	//"Atenção..."||"Não foi possível salvar esta URL nos históricos de acessos, pois não foi possível abrir/atualizar o arquivo de controle."||"Histórico de acessos..."
	Else
		TSSMFunAvs(STR0010,STR0013,{"Ok"},3,STR0014)	//"Atenção..."||"URL salva com sucesso no histórico de acessos."||"Histórico de acessos..."
	EndIf
Else
	TSSMFunAvs(STR0010,STR0015,{"Ok"},3,STR0014)	//"Atenção..."||"URL já existente nos históricos de acessos."||"Histórico de acessos..."
EndIf
Return lRet

Function TSSMUsarURL()
Local	lRet	:=	.T.
Local	cArq	:=	"TSSMonURL.TSS"
Local	cTexto	:=	""

If !File(cArq)
	TSSMFunAvs(STR0010,STR0016,{"Ok"},3,STR0014)	//"Atenção..."||"Não foi possível abrir o arquivo de históricos de acessos, o mesmo não existe."||"Histórico de acessos..."
Else
	FT_FUse(cArq)
	FT_FGotop()
	While ( !FT_FEof() )
		cTexto += FT_FREADLN()
		FT_FSkip()
	EndDo
	FT_FUse()
	
	TSSMFunAvs(STR0010,cTexto,{"Ok"},3,STR0017,.t.)	//"Atenção..."||"Utilizar a URL desejada. Copiar e Colar."
EndIf

Return lRet      

Function TSSMFunLtRet(cIdEnt,cURL, aLotes,dDtBase)
Local	lOk			:=	.T.
Local	oWSLote, oRetLote
Local	cAmbiente	:=	""
Local	cModalidade	:=	""
Local	nX			:=	0
Local   oOk			:= LoadBitmap( GetResources(), "ENABLE" )
Local	nCasasDec	:=	5

oWSLote:= WSTSSMonitor():New()
oWSLote:cUSERTOKEN    := "TOTVS"
oWSLote:cID_ENT       := cIdEnt 
oWSLote:_URL          := AllTrim(cURL)+"/TSSMonitor.apw"
oWSLote:dDtBase		  := dDtBase

If lOk := oWSLote:LogTransmissaoLote()
	oRetLote 	:= 	oWSLote:oWSLOGTRANSMISSAOLOTERESULT
	
	If Len(oRetLote:OWSLOGLOTESTRANSMITIDOS)>0
		aLotes	:=	{}
	EndIf
	For nX := 1 To Len(oRetLote:OWSLOGLOTESTRANSMITIDOS)
	
		cAmbiente	:=	Iif(oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:NAMBIENTE==1,STR0031,STR0032)	//"1-Produção"||"2-Homologação"
	
		Do Case
			Case oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:NMODELIDADE==1
				cModalidade := STR0018	//"1-Normal"
			Case oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:NMODELIDADE==2
				cModalidade := STR0019	//"2-Contingência off-line"
			Case oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:NMODELIDADE==3
				cModalidade := STR0020	//"3-Contingência SCAN"
			Case oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:NMODELIDADE==4
				cModalidade := STR0021	//"4-Ambiente Nacional"
			Case oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:NMODELIDADE==6
				cModalidade := STR0022	//"6-Sefaz Virtual"
			OtherWise
				cModalidade := STR0023	//"5-Contingência DPEC"
		EndCase	
	
		aAdd(aLotes,{oOk,;
			AllTrim(Str(oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:NLOTE)),;
			cAmbiente,;
			cModalidade,;
			oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:CSTATUSLOTE,;
			oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:CDETALHESTATUSLOTE,;
			oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:nBYTELOTE,;
			Date2StrBra(oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:DDATAGXMLCLI),;
			oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:CHORAGXMLCLI,;
			Date2StrBra(oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:DDATACLITSS),;			//10
			oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:CHORACLITSS,;
			Date2StrBra(oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:DDATATSSSEF),;
			oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:CHORATSSSEF,;
			Date2StrBra(oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:DDATARECSEF),;
			oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:CHORARECSEF,;
			Date2StrBra(oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:DDATAPROCSEF),;
			oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:CHORAPROCSEF,;
			Date2StrBra(oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:DDATASEFTSS),;		
			oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:CHORASEFTSS,;
			Date2StrBra(oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:DDATATSSCLI),;			//20
			oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:CHORATSSCLI,;
			oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:CNFESLOTE,;
			oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:NQTDNFESLOTE,;
			oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:NTMPMEDNFECLIENTE,;
			oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:NTMPMEDNFETSS,;
			oRetLote:OWSLOGLOTESTRANSMITIDOS[nX]:NTMPMEDNFESEFAZ})			
	Next nX
	
	For nX := 1 To Len(aLotes)
		If Len(aLotes[nX])==26
			If !Empty(aLotes[nX,24])
				aLotes[nX,24]	:=	Round(aLotes[nX,24],nCasasDec)
			EndIf
			
			If !Empty(aLotes[nX,25])
				aLotes[nX,25]	:=	Round(aLotes[nX,25],nCasasDec)
			EndIf
			
			If !Empty(aLotes[nX,26])
				aLotes[nX,26]	:=	Round(aLotes[nX,26],nCasasDec)
			EndIf
		EndIf
	Next nX
EndIf
Return lOk

Function TSSMFunNFEsRet(cIdEnt,cURL,cLote,aNFEsLote)
Local	lOk			:=	.T.
Local	oWSNFEsLote, oRetNFEsLote
Local	nX			:=	0
Local   oOk			:= LoadBitmap( GetResources(), "ENABLE" )
Local   oNo     	:= LoadBitmap( GetResources(), "DISABLE" )

oWSNFEsLote:= WSTSSMonitor():New()
oWSNFEsLote:cUSERTOKEN    := "TOTVS"
oWSNFEsLote:cID_ENT       := cIdEnt 
oWSNFEsLote:_URL          := AllTrim(cURL)+"/TSSMonitor.apw"
oWSNFEsLote:nLOTETRANSM   := Val(cLote)

If lOk := oWSNFEsLote:LogTransmissaoLoteNfe()
	oRetNFEsLote 	:= 	oWSNFEsLote:oWSLOGTRANSMISSAOLOTENFERESULT
	aNFEsLote		:=	{}
	
	For nX := 1 To Len(oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS)
	
		aAdd(aNFEsLote,{Iif(Empty(AllTrim(oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:CPROTOCOLO)),oNo,oOk),;
			AllTrim(oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:CNFEID),;
			AllTrim(oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:CNFECHV),;
			AllTrim(oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:CPROTOCOLO),;
			oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:CSTATUSNFE,;
			oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:CDETALHESTATUSNFE,;
			oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:nBYTENFE,;
			Date2StrBra(oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:DDATAGXMLCLI),;
			oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:CHORAGXMLCLI,;
			oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:CRESPGXMLCLI,;
			Date2StrBra(oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:DDATACLITSS),;
			oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:CHORACLITSS,;
			Date2StrBra(oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:DDATATSSSEF),;
			oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:CHORATSSSEF,;
			Date2StrBra(oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:DDATARECSEF),;
			oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:CHORARECSEF,;
			Date2StrBra(oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:DDATAPROCSEF),;
			oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:CHORAPROCSEF,;
			Date2StrBra(oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:DDATASEFTSS),;		
			oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:CHORASEFTSS,;
			Date2StrBra(oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:DDATATSSCLI),;
			oRetNFEsLote:OWSLOGNFELOTESTRANSMITIDOS[nX]:CHORATSSCLI})	
	Next nX
EndIf
Return lOk

Function TSSMFStSEFAZ(cURL,cIdEnt)
Local	oWS
Local	cMonitorSEF	:=	""
                                
oWS:= WSNFeSBRA():New()
oWS:cUSERTOKEN := "TOTVS"
oWS:cID_ENT    := cIdEnt
oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
If lOk:=oWS:MONITORSEFAZ()
	cMonitorSEF := oWS:cMonitorSefazResult
	cMonitorSEF	:=	Iif("999"$cMonitorSEF,"ERRO","OK")+" - "+cMonitorSEF
Else
	cMonitorSEF	:=	"ERRO - "+IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
EndIf

Return cMonitorSEF


Function TSSMFAdmID(cURL,cCNPJ,cCPF,cIE,cUF,cRetError)
Local	oWS
Local	cIdEnt		:=	""
Local	lOk			:=	.T.

Default	cRetError	:=	""

oWS:= WSSPEDADM():New()
oWS:cUSERTOKEN := "TOTVS"
oWS:cCNPJ    	:= 	cCNPJ
oWS:cCPF		:=	cCPF
oWS:cIE        	:=	cIE
oWS:cUF			:=	cUF
oWS:_URL       	:= 	AllTrim(cURL)+"/SPEDADM.apw"
If lOk:=oWS:GETADMEMPRESASID()
	cIdEnt	:=	oWS:cGETADMEMPRESASIDResult
Else
	cRetError	+=	"ERRO - "+AllTrim(IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))
EndIf

If lOk
	cRetError	+=	"ID:"+cIdEnt+STR0024	//" validado com sucesso."
EndIf

Return cIdEnt

Function TSSMF3Med(cIdEnt,cURL,aTmpMed2dd,aTmpMed1dd,aTmpMedHoj,dDtBase)
Local	lOk	  		:=	.T.
Local	aTmpMonit	:=	{}
Local	nX			:=	0
Local	nCasasDec	:=	0 

aTmpMed2dd	:=	{}
aTmpMed1dd	:=	{}
aTmpMedHoj	:=	{}
                                
oWS:= WSTSSMONITOR():New()
oWS:cUSERTOKEN 		:= "TOTVS"
oWS:_URL       		:= 	AllTrim(cURL)+"/TSSMonitor.apw"
oWS:cID_ENT 		:= cIdEnt
oWS:dDTMONITORAMENTO:= Date()
oWS:nTpData 		:= 3
oWS:dDtBase 		:= dDtBase
If (lOk:=oWS:RETTMPMEDIOTSS())
	aTmpMonit	:=	oWS:oWSRETTMPMEDIOTSSRESULT:OWSCALCTMPMEDIOTSS
EndIf

If lOk .And. Len(aTmpMonit)>0
	aAdd(aTmpMed2dd,{aTail(aTail(aTmpMonit):OWSTMPMED2DIA:OWSESTGENTMPMEDIO):DDTTMP,;
		{STR0025,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMED2DIA:OWSESTGENTMPMEDIO):NTMPCLITSS/aTail(aTail(aTmpMonit):OWSTMPMED2DIA:OWSESTGENTMPMEDIO):NQTDNFS)			},;	//"Cliente para o TSS"
		{STR0026,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMED2DIA:OWSESTGENTMPMEDIO):NTMPESPERATSS1/aTail(aTail(aTmpMonit):OWSTMPMED2DIA:OWSESTGENTMPMEDIO):NQTDNFS)		},;	//"Tmp do TSS"
		{STR0027,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMED2DIA:OWSESTGENTMPMEDIO):NTMPTSSSEFAZ/aTail(aTail(aTmpMonit):OWSTMPMED2DIA:OWSESTGENTMPMEDIO):NQTDNFS)		},;	//"TSS para SEFAZ"
		{STR0028,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMED2DIA:OWSESTGENTMPMEDIO):NTMPESPERASEFAZ/aTail(aTail(aTmpMonit):OWSTMPMED2DIA:OWSESTGENTMPMEDIO):NQTDNFS)	},;	//"Tmp da SEFAZ"
		{STR0029,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMED2DIA:OWSESTGENTMPMEDIO):NTMPSEFAZTSS/aTail(aTail(aTmpMonit):OWSTMPMED2DIA:OWSESTGENTMPMEDIO):NQTDNFS)		},;	//"SEFAZ para o TSS"
		{STR0030,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMED2DIA:OWSESTGENTMPMEDIO):NTMPESPERATSS2/aTail(aTail(aTmpMonit):OWSTMPMED2DIA:OWSESTGENTMPMEDIO):NQTDNFS)		}})	//"TSS para o Cliente"
		
	aAdd(aTmpMed1dd,{aTail(aTail(aTmpMonit):OWSTMPMED1DIA:OWSESTGENTMPMEDIO):DDTTMP,;
		{STR0025,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMED1DIA:OWSESTGENTMPMEDIO):NTMPCLITSS/aTail(aTail(aTmpMonit):OWSTMPMED1DIA:OWSESTGENTMPMEDIO):NQTDNFS)			},;
		{STR0026,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMED1DIA:OWSESTGENTMPMEDIO):NTMPESPERATSS1/aTail(aTail(aTmpMonit):OWSTMPMED1DIA:OWSESTGENTMPMEDIO):NQTDNFS)		},;
		{STR0027,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMED1DIA:OWSESTGENTMPMEDIO):NTMPTSSSEFAZ/aTail(aTail(aTmpMonit):OWSTMPMED1DIA:OWSESTGENTMPMEDIO):NQTDNFS)		},;
		{STR0028,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMED1DIA:OWSESTGENTMPMEDIO):NTMPESPERASEFAZ/aTail(aTail(aTmpMonit):OWSTMPMED1DIA:OWSESTGENTMPMEDIO):NQTDNFS)	},;
		{STR0029,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMED1DIA:OWSESTGENTMPMEDIO):NTMPSEFAZTSS/aTail(aTail(aTmpMonit):OWSTMPMED1DIA:OWSESTGENTMPMEDIO):NQTDNFS)		},;
		{STR0030,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMED1DIA:OWSESTGENTMPMEDIO):NTMPESPERATSS2/aTail(aTail(aTmpMonit):OWSTMPMED1DIA:OWSESTGENTMPMEDIO):NQTDNFS)		}})
		
	aAdd(aTmpMedHoj,{aTail(aTail(aTmpMonit):OWSTMPMEDHOJE:OWSESTGENTMPMEDIO):DDTTMP,;
		{STR0025,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMEDHOJE:OWSESTGENTMPMEDIO):NTMPCLITSS/aTail(aTail(aTmpMonit):OWSTMPMEDHOJE:OWSESTGENTMPMEDIO):NQTDNFS)			},;
		{STR0026,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMEDHOJE:OWSESTGENTMPMEDIO):NTMPESPERATSS1/aTail(aTail(aTmpMonit):OWSTMPMEDHOJE:OWSESTGENTMPMEDIO):NQTDNFS)		},;
		{STR0027,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMEDHOJE:OWSESTGENTMPMEDIO):NTMPTSSSEFAZ/aTail(aTail(aTmpMonit):OWSTMPMEDHOJE:OWSESTGENTMPMEDIO):NQTDNFS)		},;
		{STR0028,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMEDHOJE:OWSESTGENTMPMEDIO):NTMPESPERASEFAZ/aTail(aTail(aTmpMonit):OWSTMPMEDHOJE:OWSESTGENTMPMEDIO):NQTDNFS)	},;
		{STR0029,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMEDHOJE:OWSESTGENTMPMEDIO):NTMPSEFAZTSS/aTail(aTail(aTmpMonit):OWSTMPMEDHOJE:OWSESTGENTMPMEDIO):NQTDNFS)		},;
		{STR0030,	TSSMF_SxM(aTail(aTail(aTmpMonit):OWSTMPMEDHOJE:OWSESTGENTMPMEDIO):NTMPESPERATSS2/aTail(aTail(aTmpMonit):OWSTMPMEDHOJE:OWSESTGENTMPMEDIO):NQTDNFS)		}})
		
	For nX := 2 To Len(aTmpMed2dd[1])
		aTmpMed2dd[1,nX,2]	:=	Round(aTmpMed2dd[1,nX,2],nCasasDec)
		aTmpMed1dd[1,nX,2]	:=	Round(aTmpMed1dd[1,nX,2],nCasasDec)
		aTmpMedHoj[1,nX,2]	:=	Round(aTmpMedHoj[1,nX,2],nCasasDec)
	Next nX
EndIf

Return lOk

Function TSSMFConvSeg(cHour,nDivisor,cHourSom,nSeg)
Local	nHouras		:=	Val(SubStr(cHour,1,2))
Local	nMinutos	:=	Val(SubStr(cHour,4,2))
Local	nSegundos	:=	Val(SubStr(cHour,7,2))
Local	nSegAux		:=	0
Local	nMinAux		:=	0

Default	nDivisor	:=	1
Default	cHourSom	:=	""
Default	nSeg		:=	0

If !Empty(cHourSom)
	nSegundos	+=	TSSMFConvSeg(cHourSom,0)
EndIf

If nSeg<>0
	nSegundos	:=	nSeg
Else
	nSegundos	+=	nMinutos*_nSEGxMIN
	nSegundos	+=	nHouras*_nSEGxHOR
	
	If nDivisor==0
		Return nSegundos
	EndIf
	
	nSegundos	:=	nSegundos/nDivisor
EndIf

If nSegundos<60
	nHoras		:=	0
	nMinutos	:=	0
ElseIf nSegundos>=60 .And. nSegundos<3600
	nHoras		:=	0
	nMinutos	:=	NoRound(nSegundos/_nSEGxMIN,0,@nSegAux)
	nSegundos	:=	Round(nSegAux*60,0)
ElseIf nSegundos>=3600
	nHoras 		:=	NoRound(nSegundos/_nSEGxHOR,0,@nMinAux)
	nMinutos	:=	NoRound(nMinAux*_nSEGxMIN,0,@nSegAux)
	nSegundos	:=	Round(nSegAux*60,0)	
EndIf

cRet	:=	StrZero(nHoras,2)+":"+StrZero(nMinutos,2)+":"+StrZero(nSegundos,2)

Return cRet

Function TSSMF_SxM(nSegundos)
nSegundos	:=	Iif(ValType(nSegundos)<>"N",0,nSegundos)
Return nSegundos/_nSEGxMIN
