// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 02     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#Include "PROTHEUS.Ch"
#Include "OFIIA450.CH"

/*/
ANTIGO M_ARECSC
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OFIIA450 ³ Autor ³ Manoel Filho          ³ Data ³ 22/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Importacao da recompra Scania (ENVARP)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ FNC  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Rafael Gonc ³09/11/10³      ³ Passado para projeto                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Sugestoes  28/10/10

O caminho para pegar os arquivos deve ter mais uma pasta formada pela empresa e filial - OK rafael
Criar tabelas VI? que nao pode ser apagada, onde sempre vai gravando os arquivos que chegam verificando a
existencia. - OK Rafael
Z47->VL0
Z48->VL1
Criar VS1 e VS3 automatico (futuro)

/*/
Function OFIIA450()
Local aSM0 := FWArrFilAtu(cEmpAnt,cFilAnt) // Filial Origem (Filial logada)
Private cEmpFil := ALLTRIM(aSM0[1])+ALLTRIM(aSM0[2])

If !MsgYesNo(STR0001)
	Return
Endif

aFiles := {}
aSize := {}
aVetCampos:={}

FM_Direct("\INT\IMP\REC\"+cEmpFil+"\",.f.,.T.)

ADIR("\INT\IMP\REC\"+cEmpFil+"\*.*",aFiles,aSize)

cNomArq := "\INT\IMP\REC\"+cEmpFil+"\*.*"

if Len(aSize)== 0
	// nao tem arquivos para importar
	MsgStop(STR0002,STR0003)
	return
endif

///////////////////////////////////////////////////////////////////////////
//          C r i a     A r q u i v o    d e    T r a b a l h o          //
///////////////////////////////////////////////////////////////////////////
aadd(aVetCampos,{ "TRB_LINHA" , "C" , 256 , 0 })     //  Linha Texto  //
///////////////////////////////////////////////////////////////////////////

cArqTra := CriaTrab(aVetCampos, .T.)
DbUseArea( .T.,, cArqTra, "TRB", .F. , .F. )    // 5o.PARAM .F. -> exclusivo


// Vamos chamar uma nova funcao para utilizar a regua
Processa ({ || FS_GRAVA()})

return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M_GRAVA  ³ Autor ³ Manoel                ³ Data ³ 22/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava Arquivo Scania nas Tabelas VL0 e VL1                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_GRAVA()

DbSelectArea("TRB")
ZAP

IncProc(STR0004)

cFile :="\INT\IMP\REC\"+cEmpFil+"\"+aFiles[1]
Append From &cFile sdf

nTotIte := 0

DBSelectArea("TRB")

IncProc(STR0005)
Count to nTotIte for !EOF()

ProcRegua(nTotIte)
nCont := 0
cTotIte := Alltrim(Transform(nTotIte,"@E 999999999"))

DBGoTop()

while !eof()
	
	nCont ++
	
	if nCont % 100 == 0
		IncProc(STR0006+Alltrim(Transform(nCont,"@E 999999999"))+"/"+cTotIte)
	endif
	
	if Left(TRB->TRB_LINHA,3)== "EPB"
		cMesAno := Subs(TRB->TRB_LINHA,100,07)
		cPedido := Subs(TRB->TRB_LINHA,110,07)
		DbSelectArea("VL0")
		Dbseek(xfilial("VL0")+Subs(TRB->TRB_LINHA,100,07)+Subs(TRB->TRB_LINHA,110,07))
		reclock("VL0",!Found())
		VL0_FILIAL  := xFILIAL("VL0")
		VL0_DATGER	:= Subs(TRB->TRB_LINHA,007,10)
		VL0_HORGER	:= Subs(TRB->TRB_LINHA,020,08)
		VL0_MESANO	:= cMesAno
		VL0_PEDIDO  := cPedido
		msunlock()
	Endif
	
	if Left(TRB->TRB_LINHA,3)== "EPC"
		DbSelectArea("VL0")
		Dbseek(xfilial("VL0")+cMesAno+cPedido)
		reclock("VL0",!Found())
		VL0_CBESP1  := Subs(TRB->TRB_LINHA,007,16)
		VL0_CBESP2  := Subs(TRB->TRB_LINHA,026,56)
		VL0_CBESP3  := ""
		VL0_CBESP4  := Subs(TRB->TRB_LINHA,088,56)
		msunlock()
	endif
	
	if Left(TRB->TRB_LINHA,3)== "EPD"
		DbSelectArea("VL1")
		Dbseek(xfilial("VL1")+cMesAno+cPedido+Subs(TRB->TRB_LINHA,14,07))
		reclock("VL1",!Found())
		VL1_FILIAL  := xFILIAL("VL1")
		VL1_MESANO  := cMesAno
		VL1_PEDIDO  := cPedido
		VL1_SEQUEN  := Subs(TRB->TRB_LINHA,007,04)
		VL1_CODITE  := Subs(TRB->TRB_LINHA,014,07)
		VL1_DESCRI  := Subs(TRB->TRB_LINHA,024,15)
		VL1_PESOLQ  := Val(Subs(TRB->TRB_LINHA,042,07))
		VL1_CABESP  := Subs(TRB->TRB_LINHA,052,16)
		VL1_QUANTI  := Val(Subs(TRB->TRB_LINHA,071,05))
		VL1_PRECO   := Val(Subs(TRB->TRB_LINHA,079,11))/100
		VL1_PERICM  := Val(Right(Subs(TRB->TRB_LINHA,093,12),6))/100
		msunlock()
	endif
	
	if Left(TRB->TRB_LINHA,3)== "EPE"
		DbSelectArea("VL0")
		Dbseek(xfilial("VL0")+cMesAno+cPedido)
		reclock("VL0",!Found())
		VL0_VTOTAL  := Val(Subs(TRB->TRB_LINHA,035,13))/100
		VL0_PERICM  := Val(Subs(TRB->TRB_LINHA,079,06))
		msunlock()
	endif
	
	DBSelectArea("TRB")
	DBSkip()
	
enddo

MsgStop(STR0007)

DbSelectArea("TRB")
//TRB->(DbCloseArea("TRB"))
TRB->(DbCloseArea())
&& Apaga Arquivo de Trabalho
#IFNDEF TOP
	If File(cArqTra+".dbf")
		fErase(cArqTra+".dbf")
	Endif
#ENDIF

dele file(cFile)
DbSelectArea("VL0")
Return
