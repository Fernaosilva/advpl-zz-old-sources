#include 'protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AGRM003  º Autor ³ Ricardo Tomasi     º Data ³  18/11/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Efetiva movimentação de estoque dos produtos utilizados na º±±
±±º          ³ rotina de abastecimento ou manutenção.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Clientes Microsiga                                         º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AGRM003()
Private cPerg := 'AGRM03'

AjustaSX1()

If .Not. Pergunte(cPerg,.T.)
	Return()
EndIf

Processa({|| fProcessa() },'Gerando movimentação de estoque')

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funçào    ³fProcessa ³ Autor ³ Ricardo Tomasi        ³ Data ³ 09/12/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descriçào ³ Executa processamento da rotina...                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ AGRM003                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fProcessa()
Local aMata240 := Array(0,0)
Local cTMUtil  := ''
Local cFilNQD  := ''
Local nX       := 0
Local nZ       := 0

Private lMsErroAuto := .f.

dbSelectArea('NQD')
dbSetOrder(1)

cFilNQD := "DTOS(NQD_DATA) >= '"+DTOS(mv_par01)+"' .And. DTOS(NQD_DATA) <= '"+DTOS(mv_par02)+"' .And. "
cFilNQD += "NQD_LOCAL >= '"+mv_par04+"' .And. NQD_LOCAL <= '"+mv_par05+"' .And. "
cFilNQD += "NQD_TIPO $ '"+IIf(mv_par03=1,'A',IIf(mv_par03=2,'M','A#M'))+"' .And. "
cFilNQD += "AllTrim(NQD_CODPRO) <> '' .And. AllTrim(NQD_GEREST) <> 'S' .And. "
//Considera Filias
If mv_par06==1
	cFilNQD += "NQD_FILIAL >= '"+mv_par07+"' .And. NQD_FILIAL <= '"+mv_par08+"'"
Else
	cFilNQD += "NQD_FILIAL == '"+xFilial('NQD')+"'"
EndIf
dbSetFilter( {|| &cFilNQD }, cFilNQD )
ProcRegua(0)
dbGotop()

While .Not. Eof()

	nZ++
	aAdd(aMata240, {})

	//Posiciona Tabela de Produtos
	dbSelectArea('SB1')
	dbSetOrder(1)
	dbSeek(xFilial('SB1')+NQD->NQD_CODPRO)

	//Pega TM para movimentação
	dbSelectArea('SF5')
	dbSetOrder(1)
	If dbSeek(xFilial('SF5')+mv_par09)
		If SF5->F5_VAL=='S'
			aAdd(aMata240[nZ], {'D3_CUSTO1',NQD->NQD_CUSTO,Nil})
		EndIf
	Else
		Alert('TM para movimentação, não informada!')
		Return()
	EndIf

	aAdd(aMata240[nZ], {'D3_TM'     ,SF5->F5_CODIGO  ,Nil})
	aAdd(aMata240[nZ], {'D3_COD'    ,SB1->B1_COD     ,Nil})
	aAdd(aMata240[nZ], {'D3_UM'     ,SB1->B1_UM      ,Nil})
	aAdd(aMata240[nZ], {'D3_QUANT'  ,NQD->NQD_QTDPRO ,Nil})
	aAdd(aMata240[nZ], {'D3_LOCAL'  ,NQD->NQD_LOCAL  ,Nil})
	aAdd(aMata240[nZ], {'D3_EMISSAO',NQD->NQD_DATA   ,Nil})
	aAdd(aMata240[nZ], {'D3_DOC'    ,''              ,Nil})
	aAdd(aMata240[nZ], {'D3_CONTA'  ,NQD->NQD_CONTA ,Nil})
	aAdd(aMata240[nZ], {'D3_CC'     ,NQD->NQD_CC    ,Nil})
	aAdd(aMata240[nZ], {'D3_CLVL'   ,NQD->NQD_CLVL  ,Nil})
	aAdd(aMata240[nZ], {'D3_ITEMCTA',NQD->NQD_ITEMCT,Nil})

	dbSelectArea('NQD')
	If RecLock('NQD',.f.)
		NQD->NQD_GEREST := 'S'
		msUnLock()
	EndIf
	dbSkip()
	IncProc()
EndDo

For nX := 1 to Len(aMata240)

	MSExecAuto({|x,y| mata240(x,y)},aMata240[nX],3)

	If lMsErroAuto
		DisarmTransaction()
		Mostraerro()
		Return()
	EndIf

Next nX

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funçào    ³AjustaSX1 ³ Autor ³ Ricardo Tomasi        ³ Data ³ 09/12/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descriçào ³ Ajusta dicionario de perguntas.							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ AGRR257                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1()
Local sAlias    := Alias()
Local cPergunta := PADR(cPerg,6)
Local nTamSX1   := Len(SX1->X1_GRUPO)
Local aRegs:={}
Local i
Local j

dbSelectArea('SX1')
dbSetOrder(1)

Aadd( aRegs,{ cPergunta, '01',OemToAnsi(PadR('Data De',19)+'?')	        ,'','','mv_cha','D',08,0,0,'G','','mv_par01','','','','','','','','','','','','','','','','','','','','','','','','','',''})
Aadd( aRegs,{ cPergunta, '02',OemToAnsi(PadR('Data Ate',19)+'?')        ,'','','mv_chb','D',08,0,0,'G','','mv_par02','','','','','','','','','','','','','','','','','','','','','','','','','',''})
Aadd( aRegs,{ cPergunta, '03',OemToAnsi(PadR('Tipo',19)+'?')   	        ,'','','mv_chc','N',01,0,0,'C','','mv_par03','Abastecimento','','','','','Manutencao','','','','','Ambos','','','','','','','','','','','','','','',''})
Aadd( aRegs,{ cPergunta, '04',OemToAnsi(PadR('Armazem De',19)+'?')    	,'','','mv_chd','C',02,0,0,'G','','mv_par04','','','','','','','','','','','','','','','','','','','','','','','','','NNR',''})
Aadd( aRegs,{ cPergunta, '05',OemToAnsi(PadR('Armazem Ate',19)+'?')   	,'','','mv_che','C',02,0,0,'G','','mv_par05','','','','','','','','','','','','','','','','','','','','','','','','','NNR',''})
Aadd( aRegs,{ cPergunta, '06',OemToAnsi(PadR('Consid. Filiais',19)+'?') ,'','','mv_chf','N',01,0,0,'C','','mv_par06','Sim','','','','','Nao','','','','','','','','','','','','','','','','','','','',''})
Aadd( aRegs,{ cPergunta, '07',OemToAnsi(PadR('Filial De',19)+'?')   	,'','','mv_chg','C',02,0,0,'G','','mv_par07','','','','','','','','','','','','','','','','','','','','','','','','','',''})
Aadd( aRegs,{ cPergunta, '08',OemToAnsi(PadR('Filial Ate',19)+'?')   	,'','','mv_chh','C',02,0,0,'G','','mv_par08','','','','','','','','','','','','','','','','','','','','','','','','','',''})
Aadd( aRegs,{ cPergunta, '09',OemToAnsi(PadR('TM Padrao',19)+'?')   	,'','','mv_chi','C',03,0,0,'G','','mv_par09','','','','','','','','','','','','','','','','','','','','','','','','','SF5',''})

For i:=1 to Len(aRegs)
	If !dbSeek(PADR(cPerg,nTamSX1)+aRegs[i,2])
		RecLock('SX1',.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

dbSelectArea(sAlias)

Return()