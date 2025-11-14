// ษออออออออหออออออออป
// บ Versao บ 11     บ
// ศออออออออสออออออออผ
#Include "PROTHEUS.Ch"
#Include "OFIIA250.CH"

/*
ANTIGO M_EXPCDB
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ OFIIA250 ณ Autor ณ Manoel Filho          ณ Data ณ 22/11/06 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Exporta CDB  - URGCDB (RMA/RMB/RMC/RMD/RMF/RMG/RMH/RMJ)    ณฑฑ
ฑฑณ          ณ RMA - DADOS BASICOS DO CLIENTE                             ณฑฑ
ฑฑณ          ณ RMB - VENDEDOR DO CLIENTE                                  ณฑฑ
ฑฑณ          ณ RMC - END. DO CLIENTE                                      ณฑฑ
ฑฑณ          ณ RMD - FROTA DO CLIENTE                                     ณฑฑ
ฑฑณ          ณ RMF - CONTATO DO CLIENTE                                   ณฑฑ
ฑฑณ          ณ RMG - PUBLICACOES DOS CONTATOS                             ณฑฑ
ฑฑณ          ณ RMH - VENDEDORES DO CONCESSIONARIO                         ณฑฑ
ฑฑณ          ณ RMJ - CONTATOS REALIZADO VENDEDOR                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ FNC  ณ  Motivo da Alteracao                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRafael Gonc ณ09/11/10ณ      ณ Passado para projeto                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
Sugestoes 28/10/10

Trocar a pergunte (que consta so o segmento) por uma tela que tem segmento e descricao (conforme documentei acima),
pois o usuario nao conhece layout, ou nao ter mais essa parte inicial, ja que na segunda tela para marcar aparece de novo
Antigamente usava o programa OFIIA250 para fazer esse envio (tem uma tela com bastante detalhe, nao trabalha com o CEV
tem arquivo intermediario, etc) acredito que pode desativar essa forma e usar o nome para o M_EXPCDB.  - Ok Rafael

O caminho para pegar os arquivos deve ter mais uma pasta formada pela empresa e filial - ok Rafael

Verificar a sugestao (obs1) no PRW M_ACMODSC para o VV2_CODFAB e VV2_3EIXO

#define STR0001

*/
Function OFIIA250()
Local cP := 1
Private cAlias    := "VCF"
Private aReturn := { STR0019, 1,STR0020, 1, 2, 1, "",1 }
Private cTamanho  := "M"          // P/M/G
Private Limite    := 132          // 80/132/220
Private cNomeProg := "M_EXPCDB"
Private cNomeRel  := "M_EXPCDB"
Private nLastKey  := 0
Private nCaracter := 15
Private cDesc1    := STR0021
Private cDesc2    := STR0022
Private cDesc3    := ""
//                   "        10        20        30        40        50        60        70        80"
//                   "12345678901234567890123456789012345678901234567890123456789012345678901234567890"
Private cabec1    := STR0023
Private cabec2    := ""
Private lAbortPrint := .f.
Private m_Pag     := 1
Private nLin      := 0
Private nQuebra   := 55
Private cPerg     := "EXPCDB"
Private cTitulo   := STR0024 // aprox 45 caracteres
Private aCGC := {}
Private cCPF := cClasse := cGrava := ""
Private lA1_IBGE := If(SA1->(FieldPos("A1_IBGE"))>0,.t.,.f.)
//
// Verifica as perguntas selecionadas ============================================================================

ValidPerg()
PERGUNTE(cPerg,.t.) // .f. / .t.= nใo mostra / mostra janela da PERGUNTE()

For cP := 1 to 8
	cc := strzero(cP,2)
	If Mv_Par&cc == 1
		cPar&cc := "I"
	ElseIf Mv_Par&cc == 2
		cPar&cc := "U"
	ElseIf Mv_Par&cc == 3
		cPar&cc := "D"
	Else
		cPar&cc := " "
	Endif
Next

RptStatus( { |lEnd| FS_GERARQ(@lEnd,cNomeRel,cAlias) } , cTitulo )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GERARQ บAutor  ณFabio               บ Data ณ  08/24/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera arquivo.			                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GERARQ()

Local aObjects   := {} , aInfo := {}, aPos := {}
Local aSizeHalf  := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local lNewVend    := ( VCF->(FieldPos("VCF_VENVEU")) > 0 ) // Possui campos novos Vendedores

Private oOk		  := LoadBitmap( GetResources(), "LBTIK" )
Private oNo		  := LoadBitmap( GetResources(), "LBNO" )
Private lMarcar  := .f.
Private aNewBotA  := {{"Analitic" ,{|| FS_GerRel() },STR0027}} //Gera o relatorio

DBSelectArea("VE4")
DBSetOrder(1)
dbseek(xfilial("VE4")+"SC ")

DBSelectArea("VCF") 	// DADOS DO CLIENTE CEV
DBSetOrder(1)			// VCF_FILIAL+VCF_CODCLI+VCF_LOJCLI
DBGoTop()

aVetVCF := {}

while !Eof()
	If lNewVend
		if Empty(Alltrim(VCF->VCF_VENVEI+VCF->VCF_VENPEC+VCF->VCF_VENSRV+VCF->VCF_VENVEU+VCF->VCF_VENPNE+VCF->VCF_VENOUT))
			DBSkip()
			loop
		endif
	Else
		if Empty(Alltrim(VCF->VCF_VENVEI+VCF->VCF_VENPEC+VCF->VCF_VENSRV))
			DBSkip()
			loop
		endif
	EndIf
	//
	DBSelectArea("SA1")
	DBSetOrder(1)
	If DBSeek(xFilial("SA1")+VCF->VCF_CODCLI+VCF->VCF_LOJCLI)
	
		aadd(aVetVCF,{.f.,VCF->VCF_CODCLI,VCF->VCF_LOJCLI,SA1->A1_NOME,VCF->(Recno()),SA1->(Recno()),cPar01,cPar02,cPar03,cPar04,cPar05,cPar06,cPar07,cPar08})
	
	EndIf
	
	DBSelectArea("VCF") 	// DADOS DO CLIENTE CEV
	DbSkip()
	
Enddo

If Len(aVetVCF)<=0
	aadd(aVetVCF,{.f.,"","",0,0,"","","","","","","",""})
EndIF
aSort(aVetVCF,,,{|x,z| x[4]+x[2]+x[3] < z[4]+z[2]+z[3]})

aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Total

aPos := MsObjSize( aInfo, aObjects )

	DEFINE MSDIALOG oExporCli FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] TITLE STR0025 OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS
	oExporCli:lEscClose := .F.
	
	@ aPos[1,1],aPos[1,2] LISTBOX oLbox FIELDS HEADER "",STR0029,STR0066,STR0030,OemToAnsi("RMA"),OemToAnsi("RMB"),OemToAnsi("RMC"),OemToAnsi("RMD"),OemToAnsi("RMF"),OemToAnsi("RMG"),OemToAnsi("RMH"),OemToAnsi("RMJ") ;
	COLSIZES 10,30,20,98,20,20,20,20,20,20,20,20 SIZE aPos[1,4]-2,aPos[1,3]-aPos[1,1]-3 OF oExporCli PIXEL ON ;
	DBLCLICK (FS_MarcaSeg(oLbox:nAt))
	oLbox:SetArray(aVetVCF)
	oLbox:bLine := { || { If(aVetVCF[oLbox:nAt,1],oOk,oNo),;
	aVetVCF[oLbox:nAt,02],;
	aVetVCF[oLbox:nAt,03],;
	aVetVCF[oLbox:nAt,04],;
	aVetVCF[oLbox:nAt,07],;
	aVetVCF[oLbox:nAt,08],;
	aVetVCF[oLbox:nAt,09],;
	aVetVCF[oLbox:nAt,10],;
	aVetVCF[oLbox:nAt,11],;
	aVetVCF[oLbox:nAt,12],;
	aVetVCF[oLbox:nAt,13],;
	aVetVCF[oLbox:nAt,14]}}
	oLbox:bHeaderClick := {|oObj,nCol| IIf( nCol==1 , ( lMarcar := !lMarcar , FS_TIK(lMarcar) ) , ) , }
	ACTIVATE MSDIALOG oExporCli ON INIT EnchoiceBar(oExporCli,{ || oExporCli:End() }, { || oExporCli:End() },,aNewBotA)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GerRel บAutor  ณFabio               บ Data ณ  08/24/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera relatorio.	                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GerRel()
Local cTipoReg   := "I"
Local nTotN      := 0
Local nTotNE     := 0
Local nValNE     := 0
Local nImpNE     := 0
Local nImpNSF    := 0
Local nTotNR     := 0
Local nImpNR     := 0
Local nId        := 0
Local aVetCampos := {}
Local aTabulacao := {10,30,40,25} // Tabula็๕es dos registros dos relatorios
Local aSM0 := FWArrFilAtu(cEmpAnt,cFilAnt) // Filial Origem (Filial logada)
Local cEmpFil := ALLTRIM(aSM0[1])+ALLTRIM(aSM0[2])
Local nnni := 1
Local iVCF := 1
Local nni := 0
Local nj := 1
Local lNewVend    := ( VCF->(FieldPos("VCF_VENVEU")) > 0 ) // Possui campos novos Vendedores

// Cria็ใo de Arquivos de Trabalho e Indices =====================================================================
// Arquivo de trabalho para armazenar relat๓rio
aadd(aVetCampos,{ "REL_LINHA" , "C" , 120 , 0 })  //  Linha do Relat๓rio
cArqTra := CriaTrab(aVetCampos, .T.)
DbUseArea( .T.,, cArqTra, "REL", .F. , .F. )    // 5o.PARAM .F. -> exclusivo
//
// Arquivo de Trabalho para exporta็ใo
//
aadd(aVetCampos,{ "TRB_LINHA" , "C" , 355 , 0 })   //  Linha Texto
aadd(aVetCampos,{ "TRB_ID"    , "N" , 5 , 0 })     //
cArqTra1 := CriaTrab(aVetCampos, .T.)
DbUseArea( .T.,, cArqTra1, "TRB", .F. , .F. )    // 5o.PARAM .F. -> exclusivo

SetRegua(1)

for iVCF = 1 to Len(aVetVCF)
	
	IncRegua()
	
	If aVetVCF[iVCF,1]
		DBSelectArea("VCF")
		DbGoTo(aVetVCF[iVCF,5])
		
		//
		DBSelectArea("SA1")
		DBSetOrder(1)
		DbGoTo(aVetVCF[iVCF,6])
		//
		nPos := aScan(aCGC,{|x| x == STRZERO(VAL(SA1->A1_CGC),20)})
		if nPos <> 0
			FS_GRAVAREL({SA1->A1_COD,SA1->A1_NOME,STR0031,SA1->A1_MUN},aTabulacao)
			DBSelectArea("VCF")
			DBSkip()
			loop
		else
			aAdd(aCGC,STRZERO(VAL(SA1->A1_CGC),20))
		endif
		//
		if Empty(SA1->A1_CEP)
			FS_GRAVAREL({SA1->A1_COD,SA1->A1_NOME,STR0032,SA1->A1_MUN},aTabulacao)
		elseif Len(Alltrim(SA1->A1_CEP)) <> 8
			FS_GRAVAREL({SA1->A1_COD,SA1->A1_NOME,STR0033,SA1->A1_MUN},aTabulacao)
		endif
		nID ++
		
		// ------------
		// registro RMA
		// ------------
		cGrava := '"RMA","'+RIGHT(VE4->VE4_CODCON,5)+'",'+;
		'"'+STRZERO(VAL(SA1->A1_CGC),20)+'",'+;
		'"'+IF(LEN(ALLTRIM(SA1->A1_CGC))<=11,"1","2")+'",'+;
		'"'+Left(SA1->A1_NOME,37)+'",'+;
		'"'+Left(SA1->A1_NREDUZ,20)+'","S",'+;
		'"'+iif(VCF->VCF_OFIPRO=="0",'N','Y')+'",'+;
		'"'+SA1->A1_TEL+'",'+;
		'"'+SA1->A1_FAX+'",'+;
		'"'+Left(SA1->A1_EMAIL,40)+'",'+;
		'"'+aVetVCF[iVCF,7]+'",'+;
		'"'+left(SA1->A1_INSCR,15)+'"'
		
		DbSelectArea("TRB")
		RecLock("TRB",.t.)
		TRB_LINHA := Alltrim(cGrava)
		TRB_ID    := nID
		MsUnlock()
		
		// ------------
		// registro RMB
		// ------------
		DBSelectARea("SA3")
		DBSetOrder(1)
		Do Case
			Case !Empty(VCF->VCF_VENVEI)
				DBSeek(xFilial("SA3")+VCF->VCF_VENVEI)
				cCPF := strzero(VAL(SA3->A3_CGC),11)
				if Empty(SA3->A3_CGC)
					FS_GRAVAREL({SA1->A1_COD,SA1->A1_NOME,STR0034,SA1->A1_MUN},aTabulacao)
				endif
				cClasse := "01"
			Case lNewVend .and. !Empty(VCF->VCF_VENVEU)
				DBSeek(xFilial("SA3")+VCF->VCF_VENVEU)
				cCPF := strzero(VAL(SA3->A3_CGC),11)
				if Empty(SA3->A3_CGC)
					FS_GRAVAREL({SA1->A1_COD,SA1->A1_NOME,STR0034,SA1->A1_MUN},aTabulacao)
				endif
				cClasse := "01"
			Case !Empty(VCF->VCF_VENPEC)
				DBSeek(xFilial("SA3")+VCF->VCF_VENPEC)
				cCPF := strzero(val(SA3->A3_CGC),11)
				if Empty(SA3->A3_CGC)
					FS_GRAVAREL({SA1->A1_COD,SA1->A1_NOME,STR0034,SA1->A1_MUN},aTabulacao)
				endif
				cClasse := "03"
			Case !Empty(VCF->VCF_VENSRV)
				DBSeek(xFilial("SA3")+VCF->VCF_VENSRV)
				cCPF := strzero(val(SA3->A3_CGC),11)
				if Empty(SA3->A3_CGC)
					FS_GRAVAREL({SA1->A1_COD,SA1->A1_NOME,STR0034,SA1->A1_MUN},aTabulacao)
				endif
				cClasse := "03"
			Case lNewVend .and. !Empty(VCF->VCF_VENPNE)
				DBSeek(xFilial("SA3")+VCF->VCF_VENPNE)
				cCPF := strzero(VAL(SA3->A3_CGC),11)
				if Empty(SA3->A3_CGC)
					FS_GRAVAREL({SA1->A1_COD,SA1->A1_NOME,STR0034,SA1->A1_MUN},aTabulacao)
				endif
				cClasse := "03"
			Case lNewVend .and. !Empty(VCF->VCF_VENOUT)
				DBSeek(xFilial("SA3")+VCF->VCF_VENOUT)
				cCPF := strzero(VAL(SA3->A3_CGC),11)
				if Empty(SA3->A3_CGC)
					FS_GRAVAREL({SA1->A1_COD,SA1->A1_NOME,STR0034,SA1->A1_MUN},aTabulacao)
				endif
				cClasse := "03"
		EndCase
		//
		cGrava := '"RMB","'+RIGHT(VE4->VE4_CODCON,5)+'",'+;
		'"'+STRZERO(VAL(SA1->A1_CGC),20)+'",'+;
		'"'+cCPF+'",'+;
		'"'+cClasse+'",'
		cGrava += '"'+aVetVCF[iVCF,8]+'"'
		
		DbSelectArea("TRB")
		RecLock("TRB",.t.)
		TRB_LINHA := Alltrim(cGrava)
		TRB_ID    := nID
		MsUnlock()
		
		// ============
		// registro RMC
		// ============
		
		cGrava := '"RMC","'+RIGHT(VE4->VE4_CODCON,5)+'",'+;
		'"'+STRZERO(VAL(SA1->A1_CGC),20)+'",'+;
		'"1",'+;
		'"'+left(Alltrim(SA1->A1_END)+","+IIF(SA1->(FieldPos("A1_NUMERO"))>0,Alltrim(SA1->A1_NUMERO),"")+space(55),55)+'",'+;
		'"'+Left(Alltrim(SA1->A1_TEL)+SPACE(15),15)+'",'+;
		'"'+Subs(Iif(lA1_IBGE,SA1->A1_IBGE,"000000"),1,6)+'",'//TROCAR POR VAM
		cGrava+= '"'+SA1->A1_EST+'",'+;
		'"BRA",'+;
		'"'+space(60)+'",'+;
		'"'+SA1->A1_FAX+'",'+;
		'"'+SA1->A1_CEP+'",'+;
		'"'+Left(SA1->A1_CXPOSTA,15)+'",'+;
		'"'+Left(SA1->A1_EMAIL,40)+'",'+;
		'"'+Left(SA1->A1_BAIRRO,30)+'",'+;
		'"'+aVetVCF[iVCF,9]+'",'+;
		'"'+left(IIF(SA1->(FieldPos("A1_NUMERO"))>0,SA1->A1_NUMERO,""),5)+'"'
		
		DbSelectArea("TRB")
		RecLock("TRB",.t.)
		TRB_ID    := nID
		TRB_LINHA := Alltrim(cGrava)
		MsUnlock()
		
		// ============
		// registro RMD
		// ============
		aMod := {}
		DBSelectArea("VC3")
		DBSetOrder(1)
		DBSeek(xFilial("VC3")+SA1->A1_COD+SA1->A1_LOJA)
		while !eof() .and. VC3->VC3_CODCLI+VC3->VC3_LOJA == SA1->A1_COD+SA1->A1_LOJA
			DBSelectArea("VV2")
			DBSetOrder(1)
			if DBSeek(xFilial("VV2")+VC3->VC3_CODMAR+VC3->VC3_MODVEI)
				
				If VV2->(FieldPos("VV2_CODFAB")) > 0
					if Empty(VV2->VV2_CODFAB)//CAMPO CUSTOMIZADO->PROJETO (cod enviado pela Scania no layout de modelo que vem n marcas)
						//verificar OBS1 na Sugestao do M_ACMODSC
						FS_GRAVAREL({"C๓d. :",VC3->VC3_MODVEI,STR0035,""},aTabulacao)
					endif
				EndIf
				
				//verificar OBS1 na Sugestao do M_ACMODSC  qtod ao VV2_CODFAB e VV2_3EIXO
				nPos := aScan(aMod,{|x| x[1]+x[2]+x[4] == STRZERO(VAL(SA1->A1_CGC),20)+Left(VC3->VC3_FABMOD,4)+strzero(val(IIF(VV2->(FieldPos("VV2_CODFAB"))>0,VV2->VV2_CODFAB,"0")),6)})
				if nPos == 0
					aAdd(aMod,{STRZERO(VAL(SA1->A1_CGC),20),Left(VC3->VC3_FABMOD,4),VC3->VC3_QTDFRO,strzero(val(IIF(VV2->(FieldPos("VV2_CODFAB"))>0,VV2->VV2_CODFAB,"0")),6),IIF(VV2->(FieldPos("VV2_3EIXO"))>0,If(Empty(VV2->VV2_3EIXO),"N",VV2->VV2_3EIXO),"N") })
				else
					aMod[nPos,3] +=VC3->VC3_QTDFRO
				endif
			endif
			DBSelectArea("VC3")
			DBSkip()
		enddo
		for nnni := 1 to Len(aMod)
			cGrava := '"RMD","'+RIGHT(VE4->VE4_CODCON,5)+'",'+;
			'"'+aMod[nnni,1]+'",'+;
			'"'+aMod[nnni,2]+'",'+;
			'"'+STRZERO(aMod[nnni,3],4)+'",'+;
			'"'+aMod[nnni,4]+'",'+;    //'"N",'+;
			'"'+aMod[nnni,5]+'",'+;
			'"'+aVetVCF[iVCF,10]+'"'
			
			//
			DbSelectArea("TRB")
			RecLock("TRB",.t.)
			TRB_ID    := nID
			TRB_LINHA := Alltrim(cGrava)
			MsUnlock()
			//
		next
		
		// ============
		// registro RMF
		// ============
		DBSelectArea("VC2")
		DBSetOrder(1)
		DBSeek(xFilial("VC2")+SA1->A1_COD+SA1->A1_LOJA)
		while !eof() .and. VC2->VC2_CODCLI+VC2->VC2_LOJA == SA1->A1_COD+SA1->A1_LOJA
			//
			cGrava := '"RMF","'+RIGHT(VE4->VE4_CODCON,5)+'",'+;
			'"'+STRZERO(VAL(SA1->A1_CGC),20)+'",'+;
			'"'+"00000000000"+'",'+;
			'"'+VC2->VC2_NOMCON+'",'+;
			'"03",'+;
			'"'+VC2->VC2_TELRES+'",'+;
			'"'+Left(VC2->VC2_EMAILC,40)+'",'+;
			'"'+aVetVCF[iVCF,11]+'"'
			
			//
			DbSelectArea("TRB")
			RecLock("TRB",.t.)
			TRB_ID    := nID
			TRB_LINHA := Alltrim(cGrava)
			MsUnlock()
			//
			DBSelectArea("VC2")
			DBSkip()
		enddo
		
		// ============
		// registro RMG
		// ============
		cGrava := '"RMG","'+RIGHT(VE4->VE4_CODCON,5)+'",'+;
		'"'+STRZERO(VAL(SA1->A1_CGC),20)+'",'+;
		'"00000000000",'+;
		'"01",'+;
		'"'+aVetVCF[iVCF,12]+'"'
		
		DbSelectArea("TRB")
		TRB_ID    := nID
		RecLock("TRB",.t.)
		TRB_LINHA := Alltrim(cGrava)
		MsUnlock()
		
		// ============
		// registro RMH
		// ============
		cGrava := '"RMH","'+RIGHT(VE4->VE4_CODCON,5)+'",'+;
		'"'+STRZERO(VAL(SA3->A3_CGC),20)+'",'+;
		'"'+Left(SA3->A3_NOME,30)+'",'+;
		'"'+SA3->A3_TEL+'",'+;
		'"'+Substr(SA3->A3_EMAIL,1,40)+'",'+;
		'"'+aVetVCF[iVCF,13]+'"'
		
		DbSelectArea("TRB")
		TRB_ID    := nID
		RecLock("TRB",.t.)
		TRB_LINHA := Alltrim(cGrava)
		MsUnlock()
		
	Endif
	
Next

FM_Direct("\INT\EXP\CDB\"+cEmpFil+"\",.f.,.T.)

for nj := 1 to nID step 40
	
	cNomeArq := "\INT\EXP\CDB\"+cEmpFil+"\CDB"+strzero(val(left(time(),2)),2)+strzero(val(substr(time(),4,2)),2)+".txt"
	nHnd := FCREATE(cNomeArq,0)
	
	fwrite(nHnd,'"UNH","S'+RIGHT(POSICIONE("VE4",1,XFILIAL("VE4")+VH1->VH1_CODMAR,"VE4_CODCON"),3)+'U","URGCDB","1","005","SC"'+chr(13)+chr(10))
	fwrite(nHnd,'"BGM","0","' + RIGHT(STRZERO(YEAR(DDATABASE),4),2)+STRZERO(MONTH(DDATABASE),2)+STRZERO(DAY(DDATABASE),2) +;
	SUBSTR(TIME(),1,2)+SUBSTR(TIME(),4,2)+SUBSTR(TIME(),7,2)+"00"+'","'+RIGHT(STRZERO(YEAR(DDATABASE),4),2)+STRZERO(MONTH(DDATABASE),2)+STRZERO(DAY(DDATABASE),2)+'"'+chr(13)+chr(10))
	nLinha := 2
	cStr := "UNH.BGM.RMA.RMB.RMC.RMD.RME.RMF.RMG.RMH.RMI.RMJ.UNT"
	for nni := 0 to 12
		cStr2 := Subs(cStr,(nni*4)+1,3)
		DBSelectArea("TRB")
		DBGoTop()
		while !eof()
			if Subs(TRB_LINHA,2,3) == cSTR2 .and. TRB_ID <= nj+40 //.and. (If(Left(cSTR2,2)$"RM",Right(Alltrim(TRB_LINHA),2) != ' "',.t.))//.and. TRB_ID >= nj
				cLinha := Alltrim(TRB_LINHA)
				for nnni := 1 to Len(cLinha)
					if ASC(Subs(cLinha,nnni,1)) > 127
						cLinha := STUFF(cLinha,nnni,1," ")
					endif
				next
				fwrite(nHnd,cLinha+chr(13)+chr(10))
				nLinha ++
			endif
			dbskip()
		enddo
	next
	
	fwrite(nHnd,'"UNT","'+STRZERO(nLinha+1,6)+'","S'+RIGHT(POSICIONE("VE4",1,XFILIAL("VE4")+VH1->VH1_CODMAR,"VE4_CODCON"),3)+'U"'+chr(13)+chr(10))
	fClose(nHnd)
	
next

TRB->(DbCloseArea())
&& Apaga Arquivo de Trabalho
#IFNDEF TOP
	If File(cArqTra1+".dbf")
		fErase(cArqTra1+".dbf")
	Endif
#ENDIF
//
MsgAlert(STR0036) //Arquivo gerado com sucesso
FS_IMPRIME()
//
REL->(DbCloseArea())
&& Apaga Arquivo de Trabalho
#IFNDEF TOP
	If File(cArqTra+".dbf")
		fErase(cArqTra+".dbf")
	Endif
#ENDIF
//
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRAVARELบAutor  ณFabio              บ Data ณ  08/24/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava arquivo.	                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GRAVAREL(aInf,aTab)
Local nTab := 1
Private cLinha := ""
for nTab := 1 to Len(aTab)
	cLinha += Left(aInf[nTab]+space(aTab[nTab]),aTab[nTab]-1)+" "
next
//
reclock("REL",.t.)
REL->REL_LINHA := cLinha
msunlock()
//
return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_IMPRIME บAutor  ณFabio              บ Data ณ  08/24/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImpressao.     	                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_IMPRIME()

// Chamada da fun็ใo SetPrint() ==================================================================================
cNomeRel := SetPrint(cAlias,cNomeRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.f.,,.t.,cTamanho) // TODO: parโmetros
// Verifica se teclou <ESC> para abortar relat๓rio
If nLastKey == 27
	Return
EndIf
// Chamada do Relatorio
SetDefault(aReturn,cAlias)

nLin := cabec(ctitulo,cabec1,cabec2,cNomeRel,ctamanho,nCaracter) + 1
//
DBSelectArea("REL")
DBGoTop()
while !eof()
	if nLin == nQuebra
		nLin := cabec(ctitulo,cabec1,cabec2,cNomeRel,ctamanho,nCaracter) + 1
	endif
	@nLin++,00 psay REL->REL_LINHA
	DBSkip()
enddo

If aReturn[5] == 1
	OurSpool( cNomeRel )
EndIf
//
Ms_Flush()


//
return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_TIK     บAutor  ณFabio              บ Data ณ  08/24/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMarca listbox.  	                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_TIK( lMarcar )
Local ni := 0
For ni := 1 to Len(aVetVCF)
	If lMarcar
		aVetVCF[ni,1] := .t.
	Else
		aVetVCF[ni,1] := .f.
	EndIf
Next
oLbox:SetFocus()
oLbox:Refresh()
Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_MarcaSeg บAutor  ณFabio             บ Data ณ  08/24/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMarca listbox.  	                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_MarcaSeg(nATT)


aVetSeg   := {}
aVetSeg   := {STR0037,STR0038,STR0039,"     "}

lMarcarP  := aVetVCF[nATT,01]
cVetSeg1  := If(aVetVCF[nATT,07]=="I",1,If(aVetVCF[nATT,07]=="U",2,If(aVetVCF[nATT,07]=="D",3,4)))
cVetSeg2  := If(aVetVCF[nATT,08]=="I",1,If(aVetVCF[nATT,08]=="U",2,If(aVetVCF[nATT,08]=="D",3,4)))
cVetSeg3  := If(aVetVCF[nATT,09]=="I",1,If(aVetVCF[nATT,09]=="U",2,If(aVetVCF[nATT,09]=="D",3,4)))
cVetSeg4  := If(aVetVCF[nATT,10]=="I",1,If(aVetVCF[nATT,10]=="U",2,If(aVetVCF[nATT,10]=="D",3,4)))
cVetSeg5  := If(aVetVCF[nATT,11]=="I",1,If(aVetVCF[nATT,11]=="U",2,If(aVetVCF[nATT,11]=="D",3,4)))
cVetSeg6  := If(aVetVCF[nATT,12]=="I",1,If(aVetVCF[nATT,12]=="U",2,If(aVetVCF[nATT,12]=="D",3,4)))
cVetSeg7  := If(aVetVCF[nATT,13]=="I",1,If(aVetVCF[nATT,13]=="U",2,If(aVetVCF[nATT,13]=="D",3,4)))
cVetSeg8  := If(aVetVCF[nATT,14]=="I",1,If(aVetVCF[nATT,14]=="U",2,If(aVetVCF[nATT,14]=="D",3,4)))

nOpca := 0

DEFINE MSDIALOG oDlgP TITLE OemToAnsi(STR0040) From 5,1 to 16,83 of oMainWnd


@ 017,004 SAY "     RMA      " SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 023,004 SAY STR0041 SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 029,004 SAY STR0042 SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 038,004 MSCOMBOBOX oPesq1 VAR cVetSeg1 SIZE 40,8 COLOR CLR_BLACK;
ITEMS aVetSeg OF oDlgP PIXEL
@ 017,044 SAY "     RMB      " SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 023,044 SAY STR0043 SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 029,044 SAY STR0042 SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 038,044 MSCOMBOBOX oPesq1 VAR cVetSeg2 SIZE 40,8 COLOR CLR_BLACK;
ITEMS aVetSeg OF oDlgP PIXEL
@ 017,084 SAY "     RMC      " SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 023,084 SAY STR0044 SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 029,084 SAY STR0042 SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 038,084 MSCOMBOBOX oPesq1 VAR cVetSeg3 SIZE 40,8 COLOR CLR_BLACK;
ITEMS aVetSeg OF oDlgP PIXEL
@ 017,124 SAY "     RMD      " SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 023,124 SAY STR0045 SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 029,124 SAY STR0042 SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 038,124 MSCOMBOBOX oPesq1 VAR cVetSeg4 SIZE 40,8 COLOR CLR_BLACK;
ITEMS aVetSeg OF oDlgP PIXEL
@ 017,164 SAY "     RMF      " SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 023,164 SAY STR0046 SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 029,164 SAY STR0042 SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 038,164 MSCOMBOBOX oPesq1 VAR cVetSeg5 SIZE 40,8 COLOR CLR_BLACK;
ITEMS aVetSeg OF oDlgP PIXEL
@ 017,204 SAY "      RMG      " SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 023,204 SAY STR0047 SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 029,204 SAY STR0048 SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 038,204 MSCOMBOBOX oPesq1 VAR cVetSeg6 SIZE 40,8 COLOR CLR_BLACK;
ITEMS aVetSeg OF oDlgP PIXEL
@ 017,244 SAY "      RMH       " SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 023,244 SAY STR0049 SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 029,244 SAY STR0050 SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 038,244 MSCOMBOBOX oPesq1 VAR cVetSeg7 SIZE 40,8 COLOR CLR_BLACK;
ITEMS aVetSeg OF oDlgP PIXEL
@ 017,284 SAY "      RMJ       " SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 023,284 SAY STR0051 SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 029,284 SAY STR0052 SIZE 70,06 OF oDlgP PIXEL COLOR CLR_BLUE
@ 038,284 MSCOMBOBOX oPesq1 VAR cVetSeg8 SIZE 40,8 COLOR CLR_BLACK;
ITEMS aVetSeg OF oDlgP PIXEL

@ 056, 004 CHECKBOX oRFic VAR lMarcarP PROMPT STR0053 ;
OF oDlgP ;
ON CLICK ( aVetVCF[nATT,1] := !aVetVCF[nATT,1] ) SIZE 80,08 PIXEL COLOR CLR_BLUE


ACTIVATE MSDIALOG oDlgP CENTERED ON INIT EnchoiceBar(oDlgP,{||nOpca:=1,oDlgP:End()},{||oDlgP:End()})

If nOpca == 1
	aVetVCF[nATT,07] := If(Type("cVetSeg1")=="C",Left(cVetSeg1,1),If(cVetSeg1==1,"I",If(cVetSeg1==2,"U",If(cVetSeg1==3,"D"," "))))
	aVetVCF[nATT,08] := If(Type("cVetSeg2")=="C",Left(cVetSeg2,1),If(cVetSeg2==1,"I",If(cVetSeg2==2,"U",If(cVetSeg2==3,"D"," "))))
	aVetVCF[nATT,09] := If(Type("cVetSeg3")=="C",Left(cVetSeg3,1),If(cVetSeg3==1,"I",If(cVetSeg3==2,"U",If(cVetSeg3==3,"D"," "))))
	aVetVCF[nATT,10] := If(Type("cVetSeg4")=="C",Left(cVetSeg4,1),If(cVetSeg4==1,"I",If(cVetSeg4==2,"U",If(cVetSeg4==3,"D"," "))))
	aVetVCF[nATT,11] := If(Type("cVetSeg5")=="C",Left(cVetSeg5,1),If(cVetSeg5==1,"I",If(cVetSeg5==2,"U",If(cVetSeg5==3,"D"," "))))
	aVetVCF[nATT,12] := If(Type("cVetSeg6")=="C",Left(cVetSeg6,1),If(cVetSeg6==1,"I",If(cVetSeg6==2,"U",If(cVetSeg6==3,"D"," "))))
	aVetVCF[nATT,13] := If(Type("cVetSeg7")=="C",Left(cVetSeg7,1),If(cVetSeg7==1,"I",If(cVetSeg7==2,"U",If(cVetSeg7==3,"D"," "))))
	aVetVCF[nATT,14] := If(Type("cVetSeg8")=="C",Left(cVetSeg8,1),If(cVetSeg8==1,"I",If(cVetSeg8==2,"U",If(cVetSeg8==3,"D"," "))))
	
	oLbox:SetArray(aVetVCF)
	oLbox:bLine  := { || { If(aVetVCF[oLbox:nAt,1],oOk,oNo),;
	aVetVCF[oLbox:nAt,02],;
	aVetVCF[oLbox:nAt,03],;
	aVetVCF[oLbox:nAt,04],;
	aVetVCF[oLbox:nAt,07],;	
	aVetVCF[oLbox:nAt,08],;
	aVetVCF[oLbox:nAt,09],;
	aVetVCF[oLbox:nAt,10],;
	aVetVCF[oLbox:nAt,11],;
	aVetVCF[oLbox:nAt,12],;
	aVetVCF[oLbox:nAt,13],;
	aVetVCF[oLbox:nAt,14]}}
		
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidPerg  บAutor  ณFabio              บ Data ณ  08/24/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPergunte.		  	                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValidPerg
Local _sAlias := Alias()
Local aRegs := {}
Local i,j
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,Len(SX1->X1_GRUPO))
aAdd(aRegs,{cPerg,"01",STR0054    ,"","","mv_ch1","N",1,0,0,"C","","MV_PAR01",STR0055,"","","","",STR0056,"","","","",STR0057,"","","","",STR0058,"","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02",STR0059    ,"","","mv_ch2","N",1,0,0,"C","","MV_PAR02",STR0055,"","","","",STR0056,"","","","",STR0057,"","","","",STR0058,"","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03",STR0060    ,"","","mv_ch3","N",1,0,0,"C","","MV_PAR03",STR0055,"","","","",STR0056,"","","","",STR0057,"","","","",STR0058,"","","","","","","","","",""})
aAdd(aRegs,{cPerg,"04",STR0061    ,"","","mv_ch4","N",1,0,0,"C","","MV_PAR04",STR0055,"","","","",STR0056,"","","","",STR0057,"","","","",STR0058,"","","","","","","","","",""})
aAdd(aRegs,{cPerg,"05",STR0062    ,"","","mv_ch5","N",1,0,0,"C","","MV_PAR05",STR0055,"","","","",STR0056,"","","","",STR0057,"","","","",STR0058,"","","","","","","","","",""})
aAdd(aRegs,{cPerg,"06",STR0063    ,"","","mv_ch6","N",1,0,0,"C","","MV_PAR06",STR0055,"","","","",STR0056,"","","","",STR0057,"","","","",STR0058,"","","","","","","","","",""})
aAdd(aRegs,{cPerg,"07",STR0064    ,"","","mv_ch7","N",1,0,0,"C","","MV_PAR07",STR0055,"","","","",STR0056,"","","","",STR0057,"","","","",STR0058,"","","","","","","","","",""})
aAdd(aRegs,{cPerg,"08",STR0065    ,"","","mv_ch8","N",1,0,0,"C","","MV_PAR08",STR0055,"","","","",STR0056,"","","","",STR0057,"","","","",STR0058,"","","","","","","","","",""})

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
