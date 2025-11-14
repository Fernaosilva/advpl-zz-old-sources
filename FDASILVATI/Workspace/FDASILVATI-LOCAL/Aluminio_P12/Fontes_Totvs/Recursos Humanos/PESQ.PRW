#include "fivewin.ch"

#define LB_SETCURSEL 		  ( WM_USER +	7 )

Function PSAL( )
Local oFont
Local aFiles := Directory("sigw*.rmk")
Local lAdd := .T.

Local oTodos
Local lTodos := .F.
Local aTodos := {}

Local oNrmk
Local aNrmk := {}
Local nNrmk := 1

Local oRmk
Local aRmk := {}
Local nRmk := 0

Private oDlg
Private hFile
Private oMeter
Private aRetMod := Array(39, 2)
Private cPath   := "\"+CurDir()+"\"

Aeval(aFiles,{|x| Aadd(aNrmk,x[1])})
aTodos := AClone(aNrmk)

aRetMod [01][01] := "SIGWATF" ; aRetMod [01][02] := "SIGAATF - Ativo Fixo"
aRetMod [02][01] := "SIGWCOM" ; aRetMod [02][02] := "SIGACOM - Compras"
aRetMod [03][01] := "SIGWCON" ; aRetMod [03][02] := "SIGACON - Contabilidade"
aRetMod [04][01] := "SIGWEST" ; aRetMod [04][02] := "SIGAEST - Estoque/Custos"
aRetMod [05][01] := "SIGWFAT" ; aRetMod [05][02] := "SIGAFAT - Faturamento"
aRetMod [06][01] := "SIGWFIN" ; aRetMod [06][02] := "SIGAFIN - Financeiro"
aRetMod [07][01] := "SIGWGPE" ; aRetMod [07][02] := "SIGAGPE - Gestao de Pessoal"
aRetMod [08][01] := "SIGWFAS" ; aRetMod [08][02] := "SIGAFAS - Faturamento de Servico"
aRetMod [09][01] := "SIGWFIS" ; aRetMod [09][02] := "SIGAFIS - Livros Fiscais"
aRetMod [10][01] := "SIGWPCP" ; aRetMod [10][02] := "SIGAPCP - Planejamento e Controle de Producao"
aRetMod [11][01] := "SIGWVEI" ; aRetMod [11][02] := "SIGAVEI - Veiculos"
aRetMod [12][01] := "SIGWLOJA"; aRetMod [12][02] := "SIGALOJA - Controle de Lojas"
aRetMod [13][01] := "SIGWTMK" ; aRetMod [13][02] := "SIGATMK - Telemarketing"
aRetMod [14][01] := "SIGWOFI" ; aRetMod [14][02] := "SIGAOFI - Oficina"
aRetMod [15][01] := "SIGWRPM" ; aRetMod [15][02] := "SIGARPM - Gerador de Relatorios"
aRetMod [16][01] := "SIGWPON" ; aRetMod [16][02] := "SIGAPON - Ponto Eletronico"
aRetMod [17][01] := "SIGWEIC" ; aRetMod [17][02] := "SIGAEIC - Controle de Importacao"
aRetMod [18][01] := "SIGWGRH" ; aRetMod [18][02] := "SIGAGRH - Gestao de Recursos Humanos"
aRetMod [19][01] := "SIGWMNT" ; aRetMod [19][02] := "SIGAMNT - Manutencao Industrial"
aRetMod [20][01] := "SIGWRSP" ; aRetMod [20][02] := "SIGARSP - Recrutamento e Selecao Pessoal"
aRetMod [21][01] := "SIGWQIE" ; aRetMod [21][02] := "SIGAQIE - Qualidade e Inspecao de Entrega"
aRetMod [22][01] := "SIGWQMT" ; aRetMod [22][02] := "SIGAQMT - Metrologia"
aRetMod [23][01] := "SIGWFRT" ; aRetMod [23][02] := "SIGAFRT - Front Loja"
aRetMod [24][01] := "SIGWQDO" ; aRetMod [24][02] := "SIGAQDO - Controle de Documentos"
aRetMod [25][01] := "SIGWQIP" ; aRetMod [25][02] := "SIGAQIP - Inspecao de Processos"
aRetMod [26][01] := "SIGWTRM" ; aRetMod [26][02] := "SIGATRM - Treinamento"
aRetMod [27][01] := "SIGWEIF" ; aRetMod [27][02] := "SIGAEIF - Importacao - Financeiro"
aRetMod [28][01] := "SIGWTEC" ; aRetMod [28][02] := "SIGATEC - Assistencia Tecnica"
aRetMod [29][01] := "SIGWEEF" ; aRetMod [29][02] := "SIGAEEF - Easy Export Control"
aRetMod [30][01] := "SIGWEFF" ; aRetMod [30][02] := "SIGAEFF - Easy Financing"
aRetMod [31][01] := "SIGWECO" ; aRetMod [31][02] := "SIGAECO - Easy Accounting"
aRetMod [32][01] := "SIGWESP" ; aRetMod [32][02] := "SIGAESP - Especificos"
aRetMod [33][01] := "SIGWESP1"; aRetMod [33][02] := "SIGAESP1 - Especificos I"
aRetMod [34][01] := "SIGWCFG" ; aRetMod [34][02] := "SIGACFG - Configurador"
aRetMod [35][01] := "SIGWADV" ; aRetMod [35][02] := "SIGAADV - Siga Advanced Protheus"
aRetMod [36][01] := "SIGWTRY" ; aRetMod [36][02] := "SIGATRY - Trial Version"
aRetMod [37][01] := "SIGWSRV" ; aRetMod [37][02] := "SIGASRV - SigaFront - Atualizacao Servidor X Estacao"
aRetMod [38][01] := "SIGWTCF" ; aRetMod [38][02] := "SIGATCF - Terminal de Consulta do Funcionario"
aRetMod [39][01] := "SIGWTER" ; aRetMod [39][02] := "SIGATER - Terminal - Sigaloja"

SET DELETE ON
SET DATE BRITISH
SET AUTOPEN OFF
SetHandleCount(255)

DEFINE FONT oFont NAME "Ms Sans Serif" SIZE 0,-9
DEFINE DIALOG oDlg TITLE "Conversor de Arquivos RMK" FROM 0,0 TO 250,450 PIXEL FONT oFont

@01,05 SAY "Arquivos do diretorio:" PIXEL
@10,05 LISTBOX oNrmk VAR nNrmk ITEMS aNrmk PIXEL SIZE 80,80 WHEN !lTodos

oNrmk:bChange := {|| oRmk:SendMsg(LB_SETCURSEL,-1)}
oNrmk:bLostFocus := {|| lAdd := .T.}

@01,140 SAY "Arquivos a converter:" PIXEL
@10,140 LISTBOX oRmk VAR nRmk ITEMS aRmk SIZE 80,80 PIXEL WHEN !lTodos

oRmk:bChange := {|| oNrmk:SendMsg(LB_SETCURSEL,-1)}
oRmk:bLostFocus := {|| lAdd := .F.}

@10,95 BUTTON oBtn1 PROMPT "&Adicionar >>" SIZE 35,11 PIXEL;
WHEN (!Empty(aNrmk) .And. !lTodos);
ACTION If(lAdd,AddRmk(@oNrmk,@oRmk,@aNrmk,@aRmk,nNrmk,@lAdd),)

@31,95 BUTTON oBtn2 PROMPT "<< &Remover" SIZE 35,11 PIXEL;
WHEN (!Empty(aRmk) .And. !lTodos);
ACTION If(!lAdd,RemRmk(@oNrmk,@oRmk,@aNrmk,@aRmk,nRmk,@lAdd),)

@52,95 BUTTON oBtn3 PROMPT "&OK" SIZE 35,11 PIXEL DEFAULT WHEN If(lTodos,!Empty(aNrmk),!Empty(aRmk));
ACTION If(lTodos,AllRmk(aTodos),ConRmk(aRmk))

@73,95 BUTTON oBtn4 PROMPT "&Cancelar" SIZE 35,11 PIXEL ACTION oDlg:End()

@95,05 CHECKBOX oTodos VAR lTodos PROMPT "Converter &todos os arquivos" PIXEL FONT oFont SIZE 100,9;
ON CHANGE (SysRefresh())

@105,05 TO 120,220 PIXEL
@111,80 SAY "TESTE.RMK  ->  TESTE.TXT" PIXEL SIZE 100,9

ACTIVATE DIALOG oDlg CENTERED
oFont:End()

Return NIL

Function AddRmk(oNrmk,oRmk,aNrmk,aRmk,nNrmk,lAdd)

Aadd(aRmk,aNrmk[nNrmk])
ADel(aNrmk,nNrmk)
ASize(aNrmk,Len(aNrmk)-1)

If ( Empty(aNrmk) )
	lAdd := .F.
EndIf

oRmk:SetItems(aRmk)
oNrmk:SetItems(aNrmk)
SysRefresh()

Return NIL

Function RemRmk(oNrmk,oRmk,aNrmk,aRmk,nRmk,lAdd)

Aadd(aNrmk,aRmk[nRmk])
ADel(aRmk,nRmk)
ASize(aRmk,Len(aRmk)-1)

If ( Empty(aRmk) )
	lAdd := .T.
EndIf

oNrmk:SetItems(aNrmk)
oRmk:SetItems(aRmk)
SysRefresh()

Return NIL

Function AllRmk(aTodos)
Local ni, nPos, nAt
Local nFix := 0
Local oDlg1

Private aRmk := AClone(aTodos)

If ( File("AP5.TXT") )
    Ferase("AP5.TXT")
EndIf

hFile := Fcreate("AP5.TXT")
Fwrite(hFile,"#1Grupo de Projetos AP5"+Chr(13)+Chr(10))

DEFINE DIALOG oDlg1 FROM 00,00 TO 60,307 PIXEL TITLE "Aguarde..."

@10,03 METER oMeter VAR nFix SIZE 147,8 OF oDlg1 PIXEL TOTAL Len(aRmk);
BARCOLOR CLR_BLACK,CLR_WHITE COLOR CLR_WHITE,CLR_BLACK NOPERCENTAGE

ACTIVATE DIALOG oDlg1 CENTERED NOWAIT

For ni := 1 To Len(aRmk)
    nAt := At(".",aRmk[ni])
    nPos := Ascan(aRetMod,{|x| x[1] ==  Subs(aRmk[ni],1,nAt-1)})
	If nPos <> 0
		Fwrite(hFile,"#2"+aRetMod[nPos][2]+Chr(13)+Chr(10))
	Else
        Fwrite(hFile,"#2"+Subs(aRmk[ni],1,nAt-1)+Chr(13)+Chr(10))
	EndIf
	MakeGrp(aRmk[ni])

	nFix++
	oMeter:Set()
	SysRefresh()
Next

FClose(hFile)
hFile := NIL

MsgInfo("Arquivo AP5.TXT criado com sucesso.","Atencao")
oDlg1:End()

Return NIL

Function ConRmk(aTodos)
Local ni, nPos, nAt
Local nFix := 0
Local oDlg1

Private aRmk := AClone(aTodos)

If ( File("AP5.TXT") )
    Ferase("AP5.TXT")
EndIf

DEFINE DIALOG oDlg1 FROM 00,00 TO 60,307 PIXEL TITLE "Aguarde..."

@10,03 METER oMeter VAR nFix SIZE 147,8 OF oDlg1 PIXEL TOTAL Len(aRmk);
BARCOLOR CLR_BLACK,CLR_WHITE COLOR CLR_WHITE,CLR_BLACK NOPERCENTAGE

ACTIVATE DIALOG oDlg1 CENTERED NOWAIT

For ni := 1 To Len(aRmk)
    nAt := At(".",aRmk[ni])
    nPos := Ascan(aRetMod,{|x| x[1] ==  Subs(aRmk[ni],1,nAt-1)})
	
	hFile := Fcreate(Subs(aRmk[ni],1,nAt-1)+".TXT")
	Fwrite(hFile,"#1Grupo de Projetos AP5"+Chr(13)+Chr(10))
	
	If nPos <> 0
		Fwrite(hFile,"#2"+aRetMod[nPos][2]+Chr(13)+Chr(10))
	Else
        Fwrite(hFile,"#2"+Subs(aRmk[ni],1,nAt-1)+Chr(13)+Chr(10))
	EndIf
	MakeGrp(aRmk[ni])
	
	FClose(hFile)
	hFile := NIL

	nFix++
	oMeter:Set()
	SysRefresh()
Next

MsgInfo("Arquivos convertidos com sucesso.","Atencao")
oDlg1:End()

Return NIL

Function MakeGrp(cFile)
Local cLine
Local nRec
Local nAT

Fwrite(hFile,"#3Fontes"+Chr(13)+Chr(10))

FT_FUSE(cFile)
FT_FGOTOP()

While ( !FT_FEOF() )
	cLine := FT_FREADLN()
	nAt := At(".PRW$",Upper(cLine))
	If ( nAt == 0 )
		nAt := At(".PRX$",Upper(cLine))
	EndIf
	If ( nAt == 0 )
		nAt := At(".PRW.",Upper(cLine))
	EndIf
	If ( nAt == 0 )
		nAt := At(".PRX.",Upper(cLine))
	EndIf
	If ( nAt == 0 )
		nAt := At(".PRW",Upper(cLine))
		If ( nAt == 0 )
			nAt := At(".PRX",Upper(cLine))
		EndIf
		If ( nAt <> 0 ) .And. ( At("/N",Upper(cLine)) == 0 )
			cLine := Upper(Name(cLine,{32,9,92}))
			If ( At("JOI",Upper(cLine)) <> 0 )
				nRec := FT_FRECNO()
				FT_FUSE()
				MakeJoi(cLine)
				FT_FUSE(cFile)
				FT_FGOTO(nRec)
			ElseIf !( "MSPLAN" $ cLine ) .And. !( "SIGAPLAN" $ cLine )
				If ( !Empty(cLine) )
					Fwrite(hFile,"#4"+cPath+cLine+Chr(13)+Chr(10))
				EndIf
			EndIf
		EndIf
	EndIf
	FT_FSKIP()
End

FT_FUSE()
Return NIL

Function Name(cBuffer,aParam)//nPar1,nPar2,nPar3)
Local nI
Local nJ
Local nAsc
Local cReturn := ""
Local lOK	  := .T.
Local lFirst  := .F.

For nI := Len(cBuffer) To 1 Step -1
	nAsc := Asc(Subs(cBuffer,nI,1))
	For nJ := 1 To Len(aParam)
		If ( nAsc == aParam[nJ] .And. lFirst)
			lOK := .F.
			Exit
		Else
			lFirst := .T.
		EndIf
	Next
	If ( lOK )
		cReturn := Subs(cBuffer,nI,1)+cReturn
	Else
		Exit
	EndIf
Next
Return cReturn

Function MakeJoi(cBuffer)
Local cLine, nAt

If ( !File(cBuffer) )
	Return NIL
EndIf

FT_FUSE(cBuffer)
FT_FGOTOP()

While ( !FT_FEOF() )
	cLine := FT_FREADLN()
	nAt := At(".PRW",Upper(cLine))
	If ( nAt == 0 )
		nAt := At(".PRX",Upper(cLine))
	EndIf
	If ( nAt > 1 )
		cLine := Upper(Name(cLine,{32}))
        If !( "MSPLAN" $ cLine ) .And. !( "SIGAPLAN" $ cLine )
			If ( !Empty(cLine) ) 
				Fwrite(hFile,"#4"+cPath+cLine+Chr(13)+Chr(10))
			EndIf
		EndIf
	EndIf
	FT_FSKIP()
End
FT_FUSE()

Return NIL
