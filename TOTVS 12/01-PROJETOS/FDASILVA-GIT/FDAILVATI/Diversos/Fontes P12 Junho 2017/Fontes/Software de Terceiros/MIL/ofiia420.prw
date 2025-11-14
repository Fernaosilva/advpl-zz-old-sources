// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 6      º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼
#include "PROTHEUS.CH"
#Include "OFIIA420.CH"
/*
ANTIGO M_CDPRERM
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ OFIIA420 ³ Autor ³ Renata G. F. Marteli  ³ Data ³ 04/11/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Layout nao vem pelo Cores - Grava o valor p/contrato R&M   ³±±
±±³Descri‡„o ³ Atualiza B5_PRV5/B5_PRV6/B5_CODCAI/B5_GRTPPC  e VSV        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OFIIA420                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Manoel      ³09/11/10³      ³ Passado para projeto                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Sugestoes  04/11/10
O caminho para pegar os arquivos deve ter mais uma pasta formada pela empresa e filial
Programa esta sem begin

Arquivo Novo
VSV  - compartilhado

Campos Novos:
SB5->B5_GRTPPC  C 3   real
SB5->B5_DESGTP  C 30  virtual

VSV->VSV_FILIAL
VSV->VSV_GRTPPC  C 3   real
VSV->VSV_DESGTP  C 30  real
*/
Function OFIIA420()

Local i
Local cS__LocalDriver := __LocalDriver   && Salva o drive

If !MsgYesNo(STR0001)
	Return
Endif

aFiles := {}
aSize  := {}
aVetCampos:={}

FM_Direct("\INT\IMP\PRI_RM\INTERFACE\PUBLIC\",.f.,.T.)

ADIR("\INT\IMP\PRI_RM\INTERFACE\PUBLIC\*.TXT",aFiles,aSize)

if Len(aSize)== 0
	MsgStop(STR0002,STR0003)
	return
endif

// o algoritmo abaixo acha o indice
// do arquivo com menor tamanho
nMenor :=1           //nao precisa dessa rotina, pois tem 1 arquivo somente
nValor := aSize[1]
for i = 2 to len(aSize)
	if aSize[i] < nValor
		nMenor := i
		nValor := aSize[i]
	endif
next

cFile :="\INT\IMP\PRI_RM\INTERFACE\PUBLIC\"+aFiles[nMenor]  //verificar

aadd(aVetCampos,{ "TRB_LINHA" , "C" , 308 , 0 })

__LocalDriver := GetNewPar("MV_DRVGLAS", __LocalDriver ) //"DBFCDXADS"   && Utiliza o drive DBF porque e mais rapido.

cArqTra := CriaTrab(aVetCampos, .T.)
DbUseArea( .T.,__LocalDriver, cArqTra, "TRB", .F. , .F. )

DbSelectArea("TRB")
Append From &cFile sdf

Processa ({ || FS_GRAVA()})

MsgStop(STR0004)

__LocalDriver := cS__LocalDriver  && Restaura drive padrao.

return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FS_GRAVA ³ Autor³ Renata G Ferrante Marteli ³ Data ³ 04/11/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava campos no SB5                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_GRAVA()

Local cQAlSB1    := "SQLSB1"
Local aEmp       := {}
Local nContFil   := 0
Local aFilAtu    := FWArrFilAtu() // carrega os dados da Filial logada ( Grupo de Empresa / Empresa / Filial ) 
Local aSM0       := FWAllFilial( aFilAtu[3] , aFilAtu[4] , aFilAtu[1] , .f. ) // Levanta todas as Filiais da Empresa logada (vetor utilizado no FOR das Filiais)
Local nCont      := 0
Local cBkpFilAnt := cFilAnt // salvar cFilAnt

For nCont := 1 to Len(aSM0)
    cFilAnt := aSM0[nCont]
    If aScan(aEmp, {|x| x[2] == xFilial("SB5") } ) <= 0
		Aadd( aEmp, { cFilAnt , xFilial("SB5") } )
	EndIf
Next
cFilAnt := cBkpFilAnt // voltar cFilAnt salvo anteriormente

Begin Transaction

&& Permite que o vetor com as empresa seja manipulado.
if ( ExistBlock("IA420EMP") )
	aEmp := ExecBlock("IA420EMP",.f.,.f., { aEmp } )
EndIf

DBSelectArea("SB5")
DBSetOrder(1) // B5_FILIAL+B5_COD

DBSelectArea("TRB")
nRec := RecCount()
ProcRegua(nRec)

nCont := 0
DBGoTop()

while !eof()
	
	nCont ++
	IncProc(STR0005+Alltrim(Transform(nCont,"@E 9999999"))+"/"+strzero(nRec,7))
	
	if !left(TRB->TRB_LINHA,1) $ "0.1.2.3.4.5.6.7.8.9"
		DBSelectArea("TRB")
		DBSkip()
		loop
	endif
	
	cCodite := subs(TRB->TRB_LINHA,1,7)
	
	cQuery := "SELECT SB1.B1_GRUPO , SB1.B1_CODITE , SB1.B1_DESC , SB1.B1_COD "
	cQuery += "FROM "+RetSqlName("SB1")+" SB1 WHERE SB1.B1_CODITE='"+cCodIte+"' AND "
	cQuery += "SB1.B1_GRUPO in ( select SBM.BM_GRUPO FROM "+RetSqlName( "SBM" ) + " SBM where SBM.BM_PROORI = '1') AND "
	cQuery += "SB1.D_E_L_E_T_=' '"
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlSB1, .F., .T. )
	
	do while !( cQAlSB1 )->( Eof() )
		
		&& Inclui os registro no SB5 para todas as filiais
		For nContFil := 1 to Len(aEmp)
			
			cFilAnt := aEmp[nContFil,1]
			
			DBSelectArea("SB5")
			
			if DBSeek( xFilial("SB5") +(cQAlSB1)->B1_COD )
				reclock("SB5",.f.)
				if empty(SB5->B5_CODCAI) .or. left(SB5->B5_CODCAI,2) == "00"
					SB5->B5_CODCAI := strzero(val(SUBS(TRB->TRB_LINHA,127,2)),2) + "000" //CODCAI Geral
				endif
				if empty(SB5->B5_CEME)
					SB5->B5_CEME := (cQAlSB1)->B1_DESC
				endif
				SB5->B5_PRV5   := val(SUBS(TRB->TRB_LINHA,263,17))  //PRECO BALCAO CONTRATO
				SB5->B5_PRV6   := val(SUBS(TRB->TRB_LINHA,217,17))	 //PRECO DEALER CONTRATO				
				If SB5->( FieldPos("B5_PRV9")) # 0
					SB5->B5_PRV9   := val(SUBS(TRB->TRB_LINHA,235,17))	 //PRECO DEALER NORMAL
				Endif	
				SB5->B5_GRTPPC := strzero(val(alltrim(SUBS(TRB->TRB_LINHA,68,3))),3)  //GRUPO DE TIPO DA PECA
				msunlock()
			else
				reclock("SB5",.t.)
				SB5->B5_FILIAL := xFilial("SB5")
				SB5->B5_COD    := (cQAlSB1)->B1_COD
				SB5->B5_CODFAB := (cQAlSB1)->B1_CODITE
				SB5->B5_CEME   := (cQAlSB1)->B1_DESC
				SB5->B5_CODCAI := strzero(val(SUBS(TRB->TRB_LINHA,127,2)),2) + "000" //CODCAI Geral
				SB5->B5_PRV5   := val(SUBS(TRB->TRB_LINHA,263,17))
				SB5->B5_PRV6   := val(SUBS(TRB->TRB_LINHA,217,17))				
				If SB5->( FieldPos("B5_PRV9")) # 0
					SB5->B5_PRV9   := val(SUBS(TRB->TRB_LINHA,235,17))	 //PRECO DEALER NORMAL
				Endif					
				SB5->B5_GRTPPC := strzero(val(alltrim(SUBS(TRB->TRB_LINHA,68,3))),3)
				msunlock()
			endif
			
			DBSelectArea("VSV")
			if !DBSeek(xFilial("VSV")+strzero(val(alltrim(SUBS(TRB->TRB_LINHA,68,3))),3))
				reclock("VSV",.t.)
				VSV->VSV_GRTPPC := strzero(val(alltrim(SUBS(TRB->TRB_LINHA,68,3))),3)
				VSV->VSV_DESGTP := SUBS(TRB->TRB_LINHA,74,30)
				VSV->VSV_MSFIL  := cFilAnt // CODFIL
				msunlock()
			endif
			
		Next

		cFilAnt := cBkpFilAnt // voltar cFilAnt salvo anteriormente
		
		( cQAlSB1 )->( dbSkip() )
		
	Enddo
	
	( cQAlSB1 )->( dbCloseArea() )

	DBSelectArea("TRB")
	DBSkip()
	
enddo

End Transaction

DbSelectArea("TRB")
TRB->(DbCloseArea())
&& Apaga Arquivo de Trabalho
#IFNDEF TOP
	If File(cArqTra+".dbf")
		fErase(cArqTra+".dbf")
	Endif
#ENDIF

Return
