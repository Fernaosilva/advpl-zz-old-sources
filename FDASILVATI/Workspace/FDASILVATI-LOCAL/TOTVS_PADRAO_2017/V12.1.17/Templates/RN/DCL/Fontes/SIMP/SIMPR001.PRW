#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ TSMPR001 ³ Autor ³ ITAMAR OLIVEIRA		³ Data ³ 01/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera arquivo TXT, com informacoes do i-SIMP para (ANP)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SB9,SD1,SD2,SD3,SB6, SFT                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³EspecIfico³ Template Combustiveis i-SIMP                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function TSMPR001()

Local i				:= 0
Local j				:= 0
Local cFilAtu		:= cFilAnt
Local cArqTCO		:= ""

Private aRegs		:= {}
Private aStruc 		:= {}
Private aOperInt  	:= {}	// Posicao 1 - Saldos Iniciais
							// Posicao 2 - Saldos Finais
							// Posicao 3 - Estoque em Terceiros
							// Posicao 4 - Estoque de Terceiros

Private cObs    	:= ""
Private cTxt    	:= ""
Private cPerg  		:= ""

Private dDataIni	:= CTOD("  /  /  ")
Private dDataFim	:= CTOD("  /  /  ")

// Variáveis para impressão
Private Tamanho   := "G"
Private Titulo    := "Relatorio de Logs de Erros da geracao do SIMP"
Private Limite    := 220
Private cDesc1    := PadC("Este programa tem como objetivo imprimir o relatorio de   ",74)
Private cDesc2    := PadC("log de erros de geracao do arquivo iSIMP para ANP        ",74)
Private cDesc3    := PadC("",74)
Private wnrel     := "CPR003"
Private nomeprog  := "TSMPR00"
Private nLastkey  :=  0
Private cString   := "SD2"
Private aReturn   := {"Branco",1,"Comercial",2,2,1,"",1}
Private li        :=  66
Private lContinua := .T.
Private m_pag     := 1
Private lMovi	  := .T.
Private lRecSD2   := .T.

// Valida alteração de layout Fev/2017
If LI2->(Fieldpos("LI2_MODFRT")) == 0 
	Aviso("SIMPR001_MODFRT","É necessário a criação do campo LI2_MODFRT para continuar o processamento,Layout Fev/2017",{"Ok"})
	Return
Endif

ajustaSIX()
AjustaSX3()

MsgRun("Aguarde.... Validando dados iniciais para geracao do arquivo",, {|| lContinua := T_ValidaSIMP()})

If !lContinua
	Return Nil
EndIf

AADD(aStruc,{ "TIPO"    , "C" ,20, 0 })
AADD(aStruc,{ "DATA1"   , "D" ,8, 0 })
AADD(aStruc,{ "DOC"     , "C" ,TamSX3("D1_DOC")[1], 0 })
AADD(aStruc,{ "SERIE"   , "C" ,3, 0 })
AADD(aStruc,{ "OPERAC"  , "C" ,7, 0 })
AADD(aStruc,{ "COD"     , "C" ,15, 0 })
AADD(aStruc,{ "OBS"     , "C" ,100, 0 })
  
cArqTMP := Criatrab(aStruc,.T.)
dbUseArea(.T.,,cArqTMP,"TMP",.F.,.F.)
IndRegua("TMP",cArqTMP,"TIPO",,,"Selecionando Registros...")

//Tabela temporaria para gerar consolidado
aStruc := {}
AADD(aStruc,{ "LI2_ARI"		,"C",010,0 })        
AADD(aStruc,{ "LI2_MES"		,"C",002,0 })
AADD(aStruc,{ "LI2_ANO"		,"C",004,0 })
AADD(aStruc,{ "LI2_OPERAC"	,"C",007,0 })
AADD(aStruc,{ "LI2_INST1"	,"C",007,0 })
AADD(aStruc,{ "LI2_INST2"	,"C",007,0 })
AADD(aStruc,{ "LI2_PRODUT"	,"C",009,0 })
AADD(aStruc,{ "LI2_QTDE"	,"N",015,2 })
AADD(aStruc,{ "LI2_QTDEKG"	,"N",015,2 })
AADD(aStruc,{ "LI2_MODAL"	,"C",001,0 })
AADD(aStruc,{ "LI2_VEICUL"	,"C",007,0 })
AADD(aStruc,{ "LI2_TERCEI"	,"C",014,0 })
AADD(aStruc,{ "LI2_MUNIC"	,"C",007,0 })
AADD(aStruc,{ "LI2_ATIVEC"	,"C",005,0 })
AADD(aStruc,{ "LI2_PAIS"	,"C",004,0 })
AADD(aStruc,{ "LI2_LI"		,"C",010,0 })
AADD(aStruc,{ "LI2_DI"		,"C",010,0 })
AADD(aStruc,{ "LI2_NF"		,"C",007,0 })
AADD(aStruc,{ "LI2_SERIE"	,"C",002,0 })
AADD(aStruc,{ "LI2_DATAOP"	,"C",008,0 })
AADD(aStruc,{ "LI2_SERVIC"	,"C",001,0 })
AADD(aStruc,{ "LI2_CFQP"	,"C",003,0 })
AADD(aStruc,{ "LI2_METAFE"	,"C",003,0 })
//AADD(aStruc,{ "LI2_UM_CFQ"	,"C",002,0 })
AADD(aStruc,{ "LI2_MODFRT"	,"C",002,0 })
AADD(aStruc,{ "LI2_VALOR"	,"C",010,0 })
AADD(aStruc,{ "LI2_PROOPE"	,"C",009,0 })
AADD(aStruc,{ "LI2_MASSA"	,"C",007,0 }) 
AADD(aStruc,{ "LI2_RECGLP"	,"C",002,0 })
AADD(aStruc,{ "LI2_IDENT"	,"C",005,0 })     
AADD(aStruc,{ "LI2_CHVNFE"	,"C",044,0 })     

cArqTCO := Criatrab(aStruc,.T.)
dbUseArea(.T.,,cArqTCO,"TCO",.F.,.F.)	
IndRegua("TCO",cArqTCO,"LI2_MES+LI2_ANO+LI2_INST1+LI2_OPERAC+LI2_PRODUT",,,"Selecionando Registros...")

cPerg := PadR("CPR001",Len(SX1->X1_GRUPO))   
AADD(aRegs,{cPerg,"01","Mes............... ?","","","mv_ch1","C",02,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Ano............... ?","","","mv_ch2","C",04,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Path Gravacao..... ?","","","mv_ch3","C",30,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Reprocessa Arquivo ?","","","mv_ch4","N",01,0,0,"C","","mv_par04","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Produto De ....... ?","","","mv_ch5","C",15,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SB1","",""})
AADD(aRegs,{cPerg,"06","Produto Ate ...... ?","","","mv_ch6","C",15,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SB1","",""})
AADD(aRegs,{cPerg,"07","Poder Terceiros... ?","","","mv_ch7","N",01,0,0,"C","","mv_par07","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Filial De ........ ?","","","mv_ch8","C",02,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"09","Filial Ate ....... ?","","","mv_ch9","C",02,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"10","Armazem De........ ?","","","mv_cha","C",02,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"11","Armazem Ate....... ?","","","mv_chb","C",02,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"12","TES não movim Estoq?","","","mv_chc","N",01,0,2,"C","","mv_par12","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If ! SX1->(DbSeek(cPerg+aRegs[i,2]))
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			EndIf
		Next
		MsUnlock()
	EndIf
Next

If !Pergunte(cPerg,.T.)
	//Deletando o arquivo temporario - Consolidado
	dbSelectArea("TCO")
	dbCloseArea()
	Ferase(cArqTCO+OrdBagExt())
	Ferase(cArqTCO+".DBF")

	DbSelectArea("TMP")
	DbCloseArea()
	Ferase(cArqTMP+OrdBagExt())
	Ferase(cArqTMP+".DBF")
	Return
EndIf

// O mes de referencia nao pode ser menor que 11/2004
// O SIMP passou a funcionar apos esse mes
If (MV_PAR02 == "2004" .Or. MV_PAR02 == "04") .And. Val(MV_PAR01) < 11
	Alert("O Arquivo SIMP não será gerado. O mês escolhido deve ser maior que 10/2004.")
	
	//Deletando o arquivo temporario - Consolidado
	dbSelectArea("TCO")
	dbCloseArea()
	Ferase(cArqTCO+OrdBagExt())
	Ferase(cArqTCO+".DBF")

	DbSelectArea("TMP")
	DbCloseArea()
	Ferase(cArqTMP+OrdBagExt())
	Ferase(cArqTMP+".DBF")
	Return
EndIf

If !MV_PAR01 $ "01/02/03/04/05/06/07/08/09/10/11/12"
	Alert(" Mês informado incorreto: "+MV_PAR01)
	
	//Deletando o arquivo temporario - Consolidado
	dbSelectArea("TCO")
	dbCloseArea()
	Ferase(cArqTCO+OrdBagExt())
	Ferase(cArqTCO+".DBF")

	DbSelectArea("TMP")
	DbCloseArea()
	Ferase(cArqTMP+OrdBagExt())
	Ferase(cArqTMP+".DBF")
	Return
EndIf

If MV_PAR01=="12"
	dDAtaFim:=CTOD("01/"+"01/"+STR(VAL(MV_PAR02)+1,4)) - 1
Else
	dDataFim:=CTOD("01/"+StrZero(VAL(MV_PAR01)+1,2)+"/"+MV_PAR02)  - 1
EndIf

dDataIni:=CTOD("01/"+MV_PAR01+"/"+Substr(MV_PAR02,3,2))
cTxt    :=Alltrim(MV_PAR03)+Alltrim(GetMv("MV_T_CSIMP"))+MV_PAR01+Substr(MV_PAR02,3,2)+".TXT"

Processa({|| RunProc() }, "Processa")

cFilAnt := cFilAtu

//Deletando o arquivo temporario - Consolidado
dbSelectArea("TCO")
dbCloseArea()
Ferase(cArqTCO+OrdBagExt())
Ferase(cArqTCO+".DBF")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ RunProc  ³ Autor ³ ITAMAR OLIVEIRA		³ Data ³ 01/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera arquivo TXT, com informacoes do i-SIMP para (ANP)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SB9,SD1,SD2,SD3,SB6,SFT                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³EspecIfico³ Template Combustiveis i-SIMP                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunProc()

Local cAliasLI2		:= ""
Private cCDSMP  	:= ""
Private cMassa		:= ""
Private cFilDe		:= ""
Private cFilAte		:= ""    
Private cOPSMP		:= ""
Private cInst 		:= GetMv("MV_T_INST")
Private cModal 		:= Space(01)
Private cVeiculo 	:= Space(07)
Private cPais 		:= Space(4)
Private cSerie 		:= Space(02)
Private cInst2 		:= Space(07)
Private cMunicTer 	:= Space(07)
Private cAtividTer 	:= Space(05)
Private cTerceiro 	:= Space(14)
Private cDataOp 	:= Space(08)
Private cOperacao	:= Space(07)
private cChDanfe    := Space(44)
Private aCarac		:= {}
Private aUnMed		:= {}
Private aMAfer		:= {}
Private aValor		:= {}
Private aClasse		:= {}
Private aAreaLI2	:= {}
Private aOpTotal	:= {}
Private aOpera		:= {}
Private aProdut		:= {}
Private aQtde		:= {}
Private aQtdeKG		:= {}
Private aMassa		:= {}
Private aMassaEsp	:= {}
Private aInst		:= {}
Private aOpTotalTo	:= {}
Private aProdutTo	:= {}
Private aQtdeTo		:= {}
Private aFilial		:= {}
Private aFilialTo	:= {}
Private aQtdeKGTo	:= {}
Private aMassaTo	:= {}
Private aClasseTo	:= {}
Private aInstTo		:= {}
Private aIdent		:= {}
Private aAreaTer	:= {}
Private aAreaAnterior := {}
Private aAcerto		:= {}
Private nHdl 		:= 0
Private nIdent 		:= 0
Private nProc		:= 0
Private nProc2		:= 0   
Private nReg 		:= 0
Private lnLoop		:= .F.
Private lAchou 		:= .F.
Private lContTPL 	:= .T.
Private lFirst      := .T.

wnrel := SetPrInt(cString,wnrel,,Titulo,cDesc1,cDesc2,cDesc3,.F.,.F.,.F.,Tamanho,.F.)
If nLastKey == 27
	DbSelectArea("TMP")
	DbCloseArea()
	Ferase(cArqTMP+OrdBagExt())
	Ferase(cArqTMP+".DBF")	
	Return
EndIf

SetDefault(aReturn,cString)
If nLastKey == 27
	DbSelectArea("TMP")
	DbCloseArea()
	Ferase(cArqTMP+OrdBagExt())
	Ferase(cArqTMP+".DBF")
	Return
EndIf

cCDSMP 	:= StrZero(Val(GetMv("MV_T_CSIMP")), 10) //Codigo SIMP do Distribuidor

cFilDe  := MV_PAR08
cFilAte := MV_PAR09

// Se for re-processamento. 
If MV_PAR04 == 1

	//Deleta registros do mes para processar e criar novos registros
	DbSelectArea("LI2")
	DbSetOrder(1)

	If (TcSrvType ()<>"AS/400")

		cAliasLI2	:=	GetNextAlias()

		BeginSql Alias cAliasLI2
	
			SELECT 
				LI2.LI2_FILIAL, LI2.LI2_ARI, LI2.LI2_MES, LI2.LI2_ANO, LI2.R_E_C_N_O_ AS REGISTRO
			FROM
				%table:LI2% LI2
			WHERE
				LI2.LI2_MES=%Exp:Alltrim(MV_PAR01)% AND
				LI2.LI2_ANO=%Exp:Alltrim(MV_PAR02)% AND		
				LI2.%NotDel%
		EndSql
	
		DbSelectArea(cAliasLI2)
		(cAliasLI2)->(DbGoTop())

		DbSelectArea("LI2")

		While (cAliasLI2)->( !EoF())
			LI2->( DbGoTo((cAliasLI2)->REGISTRO) )
			RecLock("LI2",.F.)
			dbDelete()
			MsUnlock()
			(cAliasLI2)->( DbSkip())
		EndDo

		dbSelectArea(cAliasLI2)  
		dbCloseArea()
		DbSelectArea("LI2")

	ElseIf DbSeek(cFilDe+cCDSMP+MV_PAR01+MV_PAR02,.T.)
		While !Eof() .And. LI2->LI2_FILIAL >= cFilDe .And. LI2->LI2_FILIAL <= cFilAte .And.;
			LI2->LI2_ARI == cCDSMP
			If LI2->LI2_MES == MV_PAR01 .And. LI2_ANO == MV_PAR02
				RecLock("LI2",.F.)
				Delete
				MsUnlock()
			EndIf
			DbSkip()
			Loop
		Enddo
	EndIf
	
	ProcIni() //Processa saldos iniciais
            
	If lContTPL == .T.
		ProcSD1() //Processa notas de entrada
		ProcSD2() //Processa notas de saida
		ProcSD3() //Processa movimentos internos
		
		If MV_PAR07 == 1
			ProcSB6() //Processa poder de/em terceiros
		EndIf
		
		ProcTot() //Processa totalizadores por operação
		ProcFim() //Processa saldos finais         
	EndIf		
EndIf

If lContTPL == .T.         

	// Geracao do arquivo Texto para ANP
	DbSelectArea("LI2")
	DbSetOrder(1)
	DbSeek(cFilDe+cCDSMP+MV_PAR01+MV_PAR02, .T.)

	If lMovi
		// Se achou algum registro do ARI e do mes e ano do parametro, gerar arquivo texto
		nHdl := FCreate(cTxt, 0)
		If nHdl == -1
			DbSelectArea("TMP")
			DbCloseArea()
			Ferase(cArqTMP+OrdBagExt())
			Ferase(cArqTMP+".DBF")
			MsgInfo("Ocorreu um erro na criacao do arquivo")
			Return
		EndIf

		//Gera consolidado
		While ! Eof() .And. LI2->LI2_FILIAL >= cFilDe .And. LI2->LI2_FILIAL <= cFilAte
			If LI2->(Deleted())
				dbSkip()
				Loop
			EndIf
			If LI2->LI2_MES <> MV_PAR01 .Or. LI2->LI2_ANO <> MV_PAR02
				dbSkip()
				Loop
			EndIf
			// Estou verificando a quantidade pois se for zero não deverá estar no txt, só se Saldos Inicial ou Final
			If LI2->LI2_QTDE == 0 .And. (LI2->LI2_OPERAC <> aOperInt[1] .And. LI2->LI2_OPERAC <> aOperInt[2])
				dbSkip()
				Loop
			EndIf
			dbSelectArea("TCO")
			dbSetOrder(1)
			If Right(LI2->LI2_OPERAC,3) == "998" .And. dbSeek(LI2->LI2_MES+LI2->LI2_ANO+LI2_INST1+LI2->LI2_OPERAC+LI2->LI2_PRODUT)
				RecLock("TCO",.F.)
				TCO->LI2_QTDE	+= LI2->LI2_QTDE
				TCO->LI2_QTDEKG	+= LI2->LI2_QTDEKG
				MsUnlock()
			Else
				RecLock("TCO",.T.)
				TCO->LI2_ARI	:= LI2->LI2_ARI
				TCO->LI2_MES	:= LI2->LI2_MES
				TCO->LI2_ANO	:= LI2->LI2_ANO
				TCO->LI2_OPERAC	:= LI2->LI2_OPERAC
				TCO->LI2_INST1	:= LI2->LI2_INST1
				TCO->LI2_INST2	:= LI2->LI2_INST2
				TCO->LI2_PRODUT	:= LI2->LI2_PRODUT
				TCO->LI2_QTDE	:= LI2->LI2_QTDE
				TCO->LI2_QTDEKG	:= LI2->LI2_QTDEKG
				TCO->LI2_MODAL	:= LI2->LI2_MODAL
				TCO->LI2_VEICUL	:= LI2->LI2_VEICUL
				TCO->LI2_TERCEI	:= LI2->LI2_TERCEI
				TCO->LI2_MUNIC	:= LI2->LI2_MUNIC
				TCO->LI2_ATIVEC	:= LI2->LI2_ATIVEC
				TCO->LI2_PAIS	:= LI2->LI2_PAIS
 				TCO->LI2_LI		:= LI2->LI2_LI
				TCO->LI2_DI		:= LI2->LI2_DI
				TCO->LI2_NF		:= LI2->LI2_NF
				TCO->LI2_SERIE	:= LI2->LI2_SERIE
				TCO->LI2_DATAOP	:= LI2->LI2_DATAOP
				TCO->LI2_SERVIC	:= LI2->LI2_SERVIC
				TCO->LI2_CFQP	:= LI2->LI2_CFQP
				TCO->LI2_METAFE	:= LI2->LI2_METAFE
				//TCO->LI2_UM_CFQ	:= LI2->LI2_UM_CFQ
				TCO->LI2_MODFRT	:= LI2->LI2_MODFRT
				TCO->LI2_VALOR	:= LI2->LI2_VALOR
				TCO->LI2_PROOPE	:= LI2->LI2_PROOPE
				TCO->LI2_MASSA	:= LI2->LI2_MASSA
				TCO->LI2_RECGLP	:= LI2->LI2_RECGLP  
				TCO->LI2_CHVNFE := LI2->LI2_CHVNFE
				MsUnlock()
			Endif
			dbSelectArea("LI2")
			dbSkip()                           
		Enddo

		dbSelectArea("TCO")
		dbGoTop()				
		nContSeq:=0
		While ! Eof()
			 
			If nContSeq == 0
				// REGISTRO DE CONTROLE
				cLinha := Space(33) + CHR(13) + CHR(10)
				FWrite(nHdl, cLinha)
				nContSeq++
			EndIf
	                    
			cLinha := StrZero(nContSeq, 10)
			cLinha += LI2_ARI
			cLinha += LI2_MES+LI2_ANO
			cLinha += LI2_OPERAC
			cLinha += LI2_INST1
			cLinha += LI2_INST2
			cLinha += LI2_PRODUT
			cLinha += StrZero(LI2_QTDE,15)
			cLinha += Iif(LI2_QTDEKG== 0,"000000000000000",StrZero(LI2_QTDEKG,15))
			cLinha += LI2_MODAL
			cLinha += LI2_VEICUL
			cLinha += LI2_TERCEI
			cLinha += LI2_MUNIC
			cLinha += LI2_ATIVEC
			cLinha += LI2_PAIS
			cLinha += LI2_LI
			cLinha += LI2_DI
			cLinha += LI2_NF
			cLinha += LI2_SERIE
			cLinha += LI2_DATAOP
			cLinha += LI2_SERVIC
			cLinha += LI2_CFQP
			cLinha += LI2_METAFE
			//cLinha += LI2_UM_CFQ
			cLinha += LI2_MODFRT
			cLinha += LI2_VALOR
			cLinha += LI2_PROOPE
			cLinha += LI2_MASSA
			cLinha += LI2_RECGLP  
			cLinha += LI2_CHVNFE
			cLinha += CHR(13) + CHR(10)
	
			FWrite(nHdl, cLinha)
		
			dbSelectArea("TCO")
			dbSkip()                           
			nContSeq++
		Enddo
		                 
		cLinha := "0000000000" + cCDSMP + MV_PAR01 + MV_PAR02 + StrZero(nContSeq, 7) + CHR(13) + CHR(10)
	 	FSeek(nHdl, 0, 0)
		FWrite(nHdl, cLinha)
		FClose(nHdl)
	
	EndIf
EndIf
	
// Imprime Log de Erros
RptStatus({|| RptDetail()})

Return
        
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ProcIni  ³ Autor ³ ITAMAR OLIVEIRA		³ Data ³ 01/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera arquivo TXT, com informacoes do i-SIMP para (ANP)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SB9                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³EspecIfico³ Template Combustiveis i-SIMP                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcIni()

Local cCodAnt 	:= ""
Local lAntigo	:= .F.				
Local cFilCtrl  := cFilAnt
Local cSkpLoc	:= GetNewPar("MV_T_SKPLO", "")  
Local aSalTer := {}
Local nB9Qini := 0
Local nB9Qi2UM:= 0

lFirst := .T.

	// Processa Saldos Iniciais
	dbSelectArea("SB1")
	DbSelectArea("SB9")
	DbOrderNickName("DCLSB9_01")
	ProcRegua(RecCount())
	If DbSeek(cFilDe+DTOS(dDataIni-1))
	
		While !Eof() .And. SB9->B9_FILIAL >= cFilDe .And. SB9->B9_FILIAL <= cFilAte 

			If SB9->B9_DATA <> (dDataIni-1)
				DbSkip()
				Loop
			EndIf

			If Alltrim(MV_PAR05) != ""
				If SB9->B9_COD < MV_PAR05 .Or. SB9->B9_COD > MV_PAR06
					DbSkip()
					Loop
				EndIf
			EndIf
			                           
			If Alltrim(MV_PAR10) != "" 			
				If SB9->B9_LOCAL < MV_PAR10 .Or. SB9->B9_LOCAL > MV_PAR11
					DbSkip()
					Loop
				EndIf
			Endif
	        
	   		If SB9->B9_FILIAL <> cFilAnt .or. lFirst
	   			lFirst  := .F.
				cFilAnt := SB9->B9_FILIAL
				cInst	:= GetNewPar("MV_T_INST", "")
				If Alltrim(cInst) == ""
					cObs := "Codigo da Instalação (MV_T_INST) não preenchido para a Filial: " + SB9->B9_FILIAL
					ErroSB9()
				EndIf
			Endif
			cSkpLoc	:= GetNewPar("MV_T_SKPLO", "")
			
			If !Empty(cSkpLoc) .And. SB9->B9_LOCAL$Alltrim(cSkpLoc)
				DbSkip()
				Loop
			EndIf
			
			SB1->(DbSeek(xFilial("SB1")+SB9->B9_COD))
  			If SB1->B1_MSBLQL == "1"
      			dbSelectArea("SB9")
         		dbSkip()
       			Loop
    		EndIf
	
			If Empty(SB1->B1_CODSIMP)
				DbSelectArea("SB9")
				DbSkip()
				Loop
			EndIf
					
			If SB9->B9_QINI < 0
				cObs := "Quantidade Negativa"
				ErroSB9()
			EndIf

			DbSelectArea("SB5")
			SB5->(DbSetOrder(1))
			If SB5->(DbSeek(xFilial("SB5")+SB9->B9_COD))
				If SB5->(Fieldpos("B5_SIMPANT")) <> 0 .And. !Empty(SB5->B5_SIMPANT) // Código Simp do Produto - Antigo
					cCodAnt := SB5->B5_SIMPANT
					lAntigo	:= .T.
				Else
					cCodAnt := ""
					lAntigo	:= .F.
				Endif
			Else
				cCodAnt := ""
				lAntigo	:= .F.										
			Endif	         
			// Busca saldo de terceiros no periodo anterior para deduzir do saldo inicial do periodo em processamento.
			aSalTer	:= SaldoTerc(SB9->B9_COD,SB9->B9_LOCAL,"D",dDataIni-1,SB9->B9_LOCAL,.T.,SB9->B9_COD,.T.)
			If len(aSalTer) > 0 
				nB9Qini := SB9->B9_QINI - aSalTer[1,2]
				nB9Qi2UM:= SB9->B9_QISEGUM - convum(SB9->B9_COD,aSalTer[1,2],0,2)
			Else
				nB9Qini := SB9->B9_QINI
				nB9Qi2UM:= SB9->B9_QISEGUM
			EndIf			
			DbSelectArea("LI2")
			DbSetOrder(2)
			If Empty(cObs) // Se nao deu nenhum erro, grava o registro			
             	If !lAntigo
					If LI2->(DbSeek(xFilial("LI2")+MV_PAR01+MV_PAR02+aOperInt[1]+StrZero(Val(SB1->B1_CODSIMP), 9)))
						//Ja existe um registro com esses dados 
						lAchou := .T.
						RecLock("LI2",.F.)
					Else             
						lAchou := .F.
						RecLock("LI2",.T.)
					EndIf
					
					LI2->LI2_FILIAL	:= SB9->B9_FILIAL 					// Filial
					LI2->LI2_ARI	:= cCDSMP 							// Codigo SIMP do ARI
					LI2->LI2_MES	:= MV_PAR01 						// Mes
					LI2->LI2_ANO	:= MV_PAR02 						// Ano
					LI2->LI2_OPERAC	:= aOperInt[1] 						// Operacao                         
					LI2->LI2_INST1	:= StrZero(Val(cInst), 7) 		    // Instalacao 1 (armazem)
					LI2->LI2_INST2	:= "0000000" 						// Instalacao 2 (armazem)
					LI2->LI2_PRODUT	:= StrZero(Val(SB1->B1_CODSIMP),9)// Codigo SIMP do Produto
	                
					DbSelectArea("SB5")
					SB5->(DbSetOrder(1))
	
					SB5->(DbSeek(xFilial("SB5")+SB9->B9_COD))
					If lAchou
						If SB5->(Fieldpos("B5_CDCL1")) <> 0 .and. SB5->B5_CDCL1 <> 0 // Fator de conversão para a primeira unidade de medida
							If SB5->B5_TCDCL1 == "M"
								LI2->LI2_QTDE += Round((nB9Qini * SB5->B5_CDCL1),0)
							Else
								LI2->LI2_QTDE += Round((nB9Qini / SB5->B5_CDCL1),0)
							EndIf
						Else					
							LI2->LI2_QTDE += Round((nB9Qini),0)	// Qtde
						EndIf
	
						If SB5->(Fieldpos("B5_CONVDCL")) <> 0 // Fator de conversão para a terceira unidade de medida
							If SB5->B5_TCONDCL == "M" 
								LI2->LI2_QTDEKG	+= Round((nB9Qini * SB5->B5_CONVDCL),0)
							Else
								LI2->LI2_QTDEKG	+= Round((nB9Qini / SB5->B5_CONVDCL),0)
							EndIf
						Else					
							If SB9->B9_QISEGUM == 0
								LI2->LI2_QTDEKG	+= Round((nB9Qini),0)
							Else
								LI2->LI2_QTDEKG	+= Round((nB9Qi2UM),0)
							EndIf
						EndIf
					Else
						If SB5->(Fieldpos("B5_CDCL1")) <> 0 .and. SB5->B5_CDCL1 <> 0 // Fator de conversão para a primeira unidade de medida
							If SB5->B5_TCDCL1 == "M"
								LI2->LI2_QTDE := Round((nB9Qini * SB5->B5_CDCL1),0)
							Else                                                         
								LI2->LI2_QTDE := Round((nB9Qini / SB5->B5_CDCL1),0)
							EndIf
						Else					
							LI2->LI2_QTDE := Round((nB9Qini),0)	// Qtde
						EndIf
						
						If SB5->(Fieldpos("B5_CONVDCL")) <> 0 // Fator de conversão para a terceira unidade de medida
							If SB5->B5_TCONDCL == "M"
								LI2->LI2_QTDEKG	:= Round((nB9Qini * SB5->B5_CONVDCL),0) 
							Else
								LI2->LI2_QTDEKG	:= Round((nB9Qini / SB5->B5_CONVDCL),0) 
							EndIf
						Else					
							// A quantidade em KG devera ser extraida do campo de qtde da 2nd. Un. Medida
							LI2->LI2_QTDEKG	:= Round(IIf(nB9Qi2UM <= 0, (nB9Qini), (nB9Qi2UM)),0)
						EndIf
					EndIf
								
					LI2->LI2_MODAL	:= "0" 						// Modal
					LI2->LI2_VEICUL	:= "0000000" 				// Veiculo (Embarcacao)
					LI2->LI2_TERCEI	:= "00000000000000" 		// Codigo do Terceiro (Campo 12)
					LI2->LI2_MUNIC	:= "0000000" 				// Codigo do Municipio do Terceiro que foi identIficado no campo acima (12)
					LI2->LI2_ATIVEC	:= "00000" 					// Codigo da Atividade Economica do Agente economico identIficado no campo 12
					LI2->LI2_PAIS	:= "0000" 					// Codigo do Pais de importacao ou exportacao do produto
					LI2->LI2_LI		:= "0000000000" 			// Numero da Licenca de Importacao
					LI2->LI2_DI		:= "0000000000" 			// Numero da Declaracao de Importacao
					LI2->LI2_NF		:= "0000000" 				// Numero da NF
					LI2->LI2_SERIE	:= "00"						// Codigo SIMP da Serie da NF
					LI2->LI2_DATAOP	:= "00000000" 				// Data da emissao da NF
					LI2->LI2_SERVIC	:= "0" 						// Codigo do Servico Acordado (DUTOS)
					LI2->LI2_CFQP	:= "000"		 			// Codigo da Caracteristica Fisico-Quimica do Produto
					LI2->LI2_METAFE	:= "000"					// Codigo do Metodo de Afericao utilizado para afericao da Car. Fis-Quim.
					//LI2->LI2_UM_CFQ	:= "00"						// Codigo da Unidade de Medida da Carac. Fis-Quim. do Produto
					LI2->LI2_MODFRT	:= "00"						
					LI2->LI2_VALOR	:= "0000000000" 			// Valor da Caracteristica Fis-Quim. Expresso na un. medida acima
					LI2->LI2_PROOPE	:= "000000000" 				// Codigo do produto quando Operacao de Transferencia ou Codigo da Operacao origem, quando operacao de devolucao
					// Esta sendo enviada a quantidade de massa especifica zerada para saldos iniciais e finais
					LI2->LI2_MASSA	:= "0000000"
					LI2->LI2_RECGLP	:= 	"00"					// Codigo do Recipiente utilizado em operacoes com botijoes de GLP
				    LI2->LI2_CHVNFE := "00000000000000000000000000000000000000000000" //Chave de Identificação DANFE
					LI2->(MsUnlock())
				Else
					ProcAnt(SB1->B1_CODSIMP, SB9->B9_FILIAL, cCDSMP, cInst, SB9->B9_COD,;
							SB9->B9_QINI, SB9->B9_QISEGUM, cCodAnt)
				Endif
			EndIf
			cObs	:= ""
			lAchou 	:= .F.			
			DbSelectArea("SB9")
			DbSkip()
			IncProc("Processando Saldo Inicial")
		Enddo
	Else
		cObs := "Filial Inicial não encontrada ou data de fechamento ("+DTOC(dDataIni-1)+") não encontrada."
		Alert("Filial Inicial não encontrada ou data de fechamento ("+DTOC(dDataIni-1)+") não encontrada.")
		lContTPL := .F.
		ErroSB9()
		cObs := ""
	EndIf
	
cFilAnt := cFilCtrl

Return(lContTPL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ProcAnt  ³ Autor ³ Luciana Pires         ³ Data ³ 22.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³			 ³ Gera linhas do TXT, para acerto dos novos codigos SIMP dos ³±±
±±³Descri‡ao ³ produtos  												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ Tabelas SB9/SB5/SB1/LI2                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Especifico³ Template Combustiveis i-SIMP                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcAnt(cCodSIMP, cFilSB9, cCDSMP, cInst, cCodProd, nQuantSB9, nQtdKg, cCodAnt)

Local nX 		:= 1       
Local aDados 	:= {}
/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quando o código antigo na tabela SB5 estiver preenchido, por orientação da ANP deverá ser seguido os seguintes passos:                   ³
//³1 - Declarar o estoque inicial do produto (Codigo Antigo) igual ao estoque final deste mesmo produto do mês anterior;                    ³
//³2 - Declarar o estoque inicial do produto (Codigo Novo) como zero;                                                                       ³
//³3 - Informar a saida do produto com Código Antigo através do codigo de operação 1062001 - saida por transferência de outro produto;      ³
//³4 - Informar a entrada do produto com Código Novo através do código de operação 1061001 - recebimento por transferência de outro produto;³
//³5 - Declarar estoque final do produto (Código Antigo) como zero.                                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
	DbSelectArea("LI2")
	DbSetOrder(2)

	For nX:= 1 to 5
		aDados := {}

		Do Case
		Case nX == 1
			aadd(aDados,{cCodAnt,;
				cFilSB9,;
				cCDSMP,;
				cInst,;
				cCodProd,;
				nQuantSB9,;
				nQtdKg,;
				aOperInt[1]}) // Estoque Inicial produto cod. antigo
		Case nX == 2
			aadd(aDados,{cCodSIMP,;
				cFilSB9,;
				cCDSMP,;
				cInst,;
				cCodProd,;
				0,;
				0,;
				aOperInt[1]}) // Estoque Inicial produto cod. novo
		Case nX == 3
			aadd(aDados,{cCodAnt,;
				cFilSB9,;
				cCDSMP,;
				cInst,;
				cCodProd,;
				nQuantSB9,;
				nQtdKg,;
				"1062001"}) // Saida produto cod. antigo
		Case nX == 4
			aadd(aDados,{cCodSIMP,;
				cFilSB9,;
				cCDSMP,;
				cInst,;
				cCodProd,;
				nQuantSB9,;
				nQtdKg,;
				"1061001"}) // Entrada produto cod. novo
		Case nX == 5
			aadd(aDados,{cCodAnt,;
				cFilSB9,;
				cCDSMP,;
				cInst,;
				cCodProd,;
				0,;
				0,;
				aOperInt[2]}) // Estoque Final produto cod. antigo
		EndCase
			
		If LI2->(DbSeek(xFilial("SB9")+MV_PAR01+MV_PAR02+aDados[1][8]+StrZero(Val(aDados[1][1]), 9)))
			//Ja existe um registro com esses dados 
			lAchou := .T.
			RecLock("LI2",.F.)
		Else             
			lAchou := .F.
			RecLock("LI2",.T.)
		EndIf
		
		LI2->LI2_FILIAL	:= aDados[1][2]		 				// Filial
		LI2->LI2_ARI	:= aDados[1][3] 					// Codigo SIMP do ARI
		LI2->LI2_MES	:= MV_PAR01 						// Mes
		LI2->LI2_ANO	:= MV_PAR02 						// Ano
		LI2->LI2_OPERAC	:= aDados[1][8] 					// Operacao                         
		LI2->LI2_INST1	:= StrZero(Val(aDados[1][4]), 7)   // Instalacao 1 (armazem)
		LI2->LI2_INST2	:= "0000000" 						// Instalacao 2 (armazem)
		LI2->LI2_PRODUT	:= StrZero(Val(aDados[1][1]),9)	// Codigo SIMP do Produto
                
		DbSelectArea("SB5")
		SB5->(DbSetOrder(1))

		SB5->(DbSeek(xFilial("SB5")+aDados[1][5]))
		If lAchou
			If SB5->(Fieldpos("B5_CDCL1")) <> 0 .and. SB5->B5_CDCL1 <> 0// Fator de conversão para a primeira unidade de medida
				If SB5->B5_TCDCL1 == "M"
					LI2->LI2_QTDE += Round((aDados[1][6] * SB5->B5_CDCL1),0)
				Else
					LI2->LI2_QTDE += Round((aDados[1][6] / SB5->B5_CDCL1),0)
				EndIf
			Else					
				LI2->LI2_QTDE += Round((aDados[1][6]),0)	// Qtde
			EndIf

			If SB5->(Fieldpos("B5_CONVDCL")) <> 0 // Fator de conversão para a terceira unidade de medida
				If SB5->B5_TCONDCL == "M" 
					LI2->LI2_QTDEKG	+= Round((aDados[1][6] * SB5->B5_CONVDCL),0)
				Else
					LI2->LI2_QTDEKG	+= Round((aDados[1][6] / SB5->B5_CONVDCL),0)
				EndIf
			Else					
				If aDados[1][7] == 0
					LI2->LI2_QTDEKG	+= Round((aDados[1][6]),0)
				Else
					LI2->LI2_QTDEKG	+= Round((aDados[1][7]),0)
				EndIf
			EndIf
		Else
			If SB5->(Fieldpos("B5_CDCL1")) <> 0 .and. SB5->B5_CDCL1 <> 0 // Fator de conversão para a primeira unidade de medida
				If SB5->B5_TCDCL1 == "M"
					LI2->LI2_QTDE := Round((aDados[1][6] * SB5->B5_CDCL1),0)
				Else                                                         
					LI2->LI2_QTDE := Round((aDados[1][6] / SB5->B5_CDCL1),0)
				EndIf
			Else					
				LI2->LI2_QTDE := Round((aDados[1][6]),0)	// Qtde	
			EndIf
			
			If SB5->(Fieldpos("B5_CONVDCL")) <> 0 // Fator de conversão para a terceira unidade de medida
				If SB5->B5_TCONDCL == "M"
					LI2->LI2_QTDEKG	:= Round((aDados[1][6] * SB5->B5_CONVDCL),0)
				Else
					LI2->LI2_QTDEKG	:= Round((aDados[1][6] / SB5->B5_CONVDCL),0) 
				EndIf
			Else					
				// A quantidade em KG devera ser extraida do campo de qtde da 2nd. Un. Medida
				LI2->LI2_QTDEKG	:= Round((IIf(aDados[1][7] <= 0, (aDados[1][6]), (aDados[1][7]))),0)
			EndIf
		EndIf
					
		LI2->LI2_MODAL	:= "0" 						// Modal
		LI2->LI2_VEICUL	:= "0000000" 				// Veiculo (Embarcacao)
		LI2->LI2_TERCEI	:= "00000000000000" 		// Codigo do Terceiro (Campo 12)
		LI2->LI2_MUNIC	:= "0000000" 				// Codigo do Municipio do Terceiro que foi identIficado no campo acima (12)
		LI2->LI2_ATIVEC	:= "00000" 					// Codigo da Atividade Economica do Agente economico identIficado no campo 12
		LI2->LI2_PAIS	:= "0000" 					// Codigo do Pais de importacao ou exportacao do produto
		LI2->LI2_LI		:= "0000000000" 			// Numero da Licenca de Importacao
		LI2->LI2_DI		:= "0000000000" 			// Numero da Declaracao de Importacao
		LI2->LI2_NF		:= "0000000" 				// Numero da NF
		LI2->LI2_SERIE	:= "00"						// Codigo SIMP da Serie da NF
		LI2->LI2_DATAOP	:= "00000000" 				// Data da emissao da NF
		LI2->LI2_SERVIC	:= "0" 						// Codigo do Servico Acordado (DUTOS)
		LI2->LI2_CFQP	:= "000"		 			// Codigo da Caracteristica Fisico-Quimica do Produto
		LI2->LI2_METAFE	:= "000"					// Codigo do Metodo de Afericao utilizado para afericao da Car. Fis-Quim.
		//LI2->LI2_UM_CFQ	:= "00"						// Codigo da Unidade de Medida da Carac. Fis-Quim. do Produto
		LI2->LI2_MODFRT	:= "00"					
		LI2->LI2_VALOR	:= "0000000000" 			// Valor da Caracteristica Fis-Quim. Expresso na un. medida acima
		LI2->LI2_PROOPE	:= "000000000" 				// Codigo do produto quando Operacao de Transferencia ou Codigo da Operacao origem, quando operacao de devolucao
		// Esta sendo enviada a quantidade de massa especifica zerada para saldos iniciais e finais
		LI2->LI2_MASSA	:= "0000000"
		LI2->LI2_RECGLP	:= 	"00"					// Codigo do Recipiente utilizado em operacoes com botijoes de GLP
		LI2->LI2_CHVNFE := "00000000000000000000000000000000000000000000" //Chave de Identificação DANFE
 	    MsUnlock()
    Next
    
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ProcSD1  ³ Autor ³ ITAMAR OLIVEIRA		³ Data ³ 01/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera arquivo TXT, com informacoes do i-SIMP para (ANP)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SD1,SFT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³EspecIfico³ Template Combustiveis i-SIMP                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcSD1()

Local operEnt    :=""         
Local lAgRegulado:=.F.
Local cFilCtrl   := cFilAnt 

lFirst := .T.

// Processa Notas de Entrada
DbSelectArea("SD1")
DbSetOrder(6)
ProcRegua(RecCount())
DbSeek(cFilDe+DTOS(dDataIni),.T.)

While !SD1->(Eof()) .And. SD1->D1_FILIAL >= cFilDe .And. SD1->D1_FILIAL <= cFilAte

	If SD1->D1_DTDIGIT < dDataIni .Or. SD1->D1_DTDIGIT > dDatafim
		SD1->(DbSkip())
		Loop
	EndIf

	//Tratamento para retirar a preh nota da tabela LI2
	If Empty(SD1->D1_TES)
		SD1->(DbSkip())
		Loop
	EndIf
	
	If Alltrim(MV_PAR05) != ""
		If SD1->D1_COD < MV_PAR05 .Or. SD1->D1_COD > MV_PAR06
			SD1->(DbSkip())
			Loop
		EndIf
	EndIf
	
	If Alltrim(MV_PAR10) != ""
		If SD1->D1_LOCAL < MV_PAR10 .Or. SD1->D1_LOCAL > MV_PAR11
			SD1->(DbSkip())
			Loop
		EndIf
	Endif

	If SD1->D1_FILIAL <> cFilAnt  .or. lFirst
		lFirst  := .F.
		cFilAnt := SD1->D1_FILIAL
		cInst	:= GetNewPar("MV_T_INST", "")
		If Alltrim(cInst) == ""
			cObs := "Codigo da Instalação (MV_T_INST) não preenchido para a Filial: " + SD1->D1_FILIAL
			ErroSD1()
		EndIf
	Endif
	
	SB1->(DbSeek(xFilial("SB1")+SD1->D1_COD))
	If Empty(SB1->B1_CODSIMP)
		SD1->(DbSkip())
		Loop
	EndIf
	
    If SB1->B1_MSBLQL == "1"
       SD1->(DbSkip())
       Loop
    EndIf
    
	//Tem que trazer apenas o saldo inicial e final, que já está sendo executado pela funcao PROCSB6.
   If Posicione("SF4",1,xFilial("SF4")+SD1->D1_TES,"F4_PODER3") <> "N"
      SD1->(DbSkip())
      Loop
   EndIf
	lMovi := .T.
	lAgRegulado:=.F.
	nReg++
	
	// Codigo da instalacao 2 - Caso seja uma NF de devolucao, procurar
	// codigo na tabela de clientes. Caso contrario procurar na tabela
	// de fornecedores.
	// Campo 12 - Terceiro. Se nao possui codigo de instalacao, procurar
	// codigo ANP do cliente/fornecedor. Se nao possuir Codigo ANP,
	// procurar por CNPJ. Se nao existir mandar em branco.
	// Nao esta contemplando uma operacao com 3 empresas. Analisar
	// e customizar para cada caso.
	cInst2 		:= "0000000"
	cTerceiro 	:= "00000000000000"
	cMunicTer 	:= "0000000"
	cAtividTer 	:= "00000"

	If SD1->D1_TIPO $ "DB"
		If SA1->(DbSeek(xFilial("SA1")+SD1->D1_FORNECE+SD1->D1_LOJA)) // Instalacao de Saida do Produto
			If Alltrim(SA1->A1_T_INST) <> ""
				lAgRegulado :=.T.
				cInst2      := StrZero(Val(SA1->A1_T_INST),7)
				cTerceiro 	:= "00000000000000"
				cMunicTer 	:= "0000000"
				cAtividTer 	:= "00000"
			Else
				lAgRegulado :=.F.
				cInst2      := "0000000"
				cTerceiro 	:= StrZero(Val(SA1->A1_CGC),14)
				cMunicTer 	:= StrZero(Val(SA1->A1_T_MUNSI),7)
				cAtividTer 	:= StrZero(Val(SA1->A1_T_ATVSI),5)
			EndIf
         EndIf
	Else
			If SA2->(DbSeek(xFilial("SA2")+SD1->D1_FORNECE+SD1->D1_LOJA)) // Instalacao de Saida do Produto
				If Alltrim(SA2->A2_T_INST) <> ""
					lAgRegulado   :=.T.
					cInst2        := StrZero(Val(SA2->A2_T_INST),7)
					cTerceiro 	:= "00000000000000"
					cMunicTer 	:= "0000000"
					cAtividTer 	:= "00000"
				ELSE
					lAgRegulado   :=.F.
					cInst2        := "0000000"
					cTerceiro 	:= StrZero(Val(SA2->A2_CGC),14)
					cMunicTer 	:= StrZero(Val(SA2->A2_T_MUNSI),7)
					cAtividTer 	:= StrZero(Val(SA2->A2_T_ATVSI),5)
				ENDIF
			EndIf
	EndIf
		
		// Nota de Devolucao de Produtos que fazem parte de Estruturas
		// nao sao processados como NFE, pois o template realiza a devolucao
		// no estoque dos itens da estrutura do produto gerando movimentacoes
		// Internas, sendo assim essas devolucoes serao processadas como MI (SD3)
				
		// Caso nao possua operacao SIMP cadastrada ou o TES nao atualize
		// estoque, nao sera processado. O codigo de Operacao e obrigatorio
		// e as operacoes que nao atualizam estoque nao sao transmitidas a ANP 
		
		// O parametro MV_PAR12 = sim irá considerar as notas de entradas e saidas onde a TES não atualiza
		// estoque desde que tenha a operação SIMP para permitir demonstrar devoluções e reenvio de notas 
		// com intuito de correção de valores.
		
		//(A ANP instruiu o cliente para gerar notas sem mov de estoque) portanto 
		// notas com que não atualiza estoque mas com codigo simp 3030004 (NF emitida e não entrou no estoque 
		// ou 1010003 (NF mãe com entregas nas filhas) serão consideradas.
		
		If SF4->(DbSeek(xFilial("SF4")+SD1->D1_TES))
			If Empty(SF4->F4_T_OPSIM)
				SD1->(DbSkip())
				Loop
			EndIf			
			If SF4->F4_ESTOQUE == "N" .and. Iif(MV_PAR12==2,!AllTrim(SF4->F4_T_OPSIM) $  ('30300041010003'),SD1->D1_TIPO<>"D")
				SD1->(DbSkip())
				Loop
			else
				IF lAgRegulado
					operEnt:=SF4->F4_T_OPSIM // Agente regulado
				ELSE
					IF ! EMPTY(SF4->F4_T_OPNRE)
						operEnt:=SF4->F4_T_OPNRE // Agente nao regulado
					ELSE
						operEnt:=SF4->F4_T_OPSIM // Agente regulado
					ENDIF
				ENDIF
			EndIf
		EndIf
		
		If SD1->D1_QUANT < 0
			cObs:="Quantidade Negativa"
			ErroSD1()
		EndIf
		
		// Validacao da Via transporte (Modal) Aquaviario
		If Alltrim(SD1->D1_T_MODAL) == ""
			cModal 	 := "9" //Sem modal
		Else
			cModal 	 := Alltrim(Str(Val(SD1->D1_T_MODAL)))
			cVeiculo := "0000000"
			If Val(cModal) == 4 .Or. Val(cModal) == 5 // 4-Aquaviario / 5-Dutoviario
/*				If Alltrim(SD1->D1_T_EMBAR) == ""
					cObs 	 := "E necessario informar a embarcacao para modal aquaviario/dutoviario"
					ErroSD1()
				Else
					cVeiculo := StrZero(Val(SD1->D1_T_EMBAR), 7)
				EndIf*/
				If Alltrim(SD1->D1_T_EMBAR) <> ""
					cVeiculo := StrZero(Val(SD1->D1_T_EMBAR), 7)
				EndIf
			EndIf
		EndIf
		
		// Codigo do Pais de Importacao
		If 	Left(Alltrim(SF4->F4_T_OPSIM), 1) == "2" .And. ;
			Right(Alltrim(SF4->F4_T_OPSIM), 3) != "998"
			If Alltrim(SA2->A2_T_PAISI) == ""
				cObs 	:= "Codigo ANP do Pais de importacao nao preenchido."
				ErroSD1()
			Else
				cPais 	:= StrZero(Val(SA2->A2_T_PAISI), 4)
			EndIf
		Else
			cPais := "0000"
		EndIf
		
		// Numero da Licenca de Importacao e Declaracao de Importacao
		If 	(SF4->F4_T_OPSIM >= "2011001" .And. SF4->F4_T_OPSIM <= "2011999") ;
			.And. Right(Alltrim(SF4->F4_T_OPSIM	), 3) != "998" ;
			.And. (Alltrim(SD1->D1_T_LI) == "" .Or. Alltrim(SD1->D1_T_DI) == "")
			If SF4->F4_T_OPSIM <> '2011003'
				cObs := "Numero da Licenca ou Declaracao de Importacao nao preenchido."
				ErroSD1()
			EndIf
		EndIf
		
		//Serie da NF
		If Alltrim(SD1->D1_SERIE) $ "A"
			cSerie := StrZero(Val(GetMv("MV_SERIEA")),2)
		ElseIf 	Alltrim(SD1->D1_SERIE) $ "B"
			cSerie := StrZero(Val(GetMv("MV_SERIEB")),2)
		ElseIf 	Alltrim(SD1->D1_SERIE) $ "C"
			cSerie := StrZero(Val(GetMv("MV_SERIEC")),2)
		ElseIf 	Alltrim(SD1->D1_SERIE) $ "UNI" .Or. ;
			Alltrim(SD1->D1_SERIE) $ "U"   .Or. ;
			Alltrim(SD1->D1_SERIE) $ "1"
			cSerie := StrZero(Val(GetMv("MV_SERIEU")),2)
		ElseIf Alltrim(SD1->D1_SERIE) $ "E"
			cSerie := StrZero(Val(GetMv("MV_SERIEE")),2)
		Else
			cSerie := StrZero(Val(GetMv("MV_SERIEO")),2)
		EndIf
		
		// Campo 26 - Quando a Operacao for de Devolucao informar a
		// Operacao original que gerou a devolucao.
		// Quando a Operacao for de transferencia informar o codigo do Produto
		
		// Operacoes de Devolucao (Entradas)
		If SF4->F4_T_OPSIM == "1011004" .Or. SF4->F4_T_OPSIM == "1011005"
			// VERIfICAR O POSICIONAMENTO DO PONTEIRO
			aAreaAnterior := GetArea()
			DbSelectArea("SD2")
			DbSetOrder(1)
			
			If SD2->(DbSeek(SD1->(D1_FILIAL+D1_NFORI+D1_SERIORI)))
				If SF4->(DbSeek(xFilial('SF4')+SD2->D1_TES))
					cOperacao 	:= StrZero(Val(SF4->F4_T_OPSIM), 7)
				Else
					cOperacao	:= "000000000"
				EndIf
			Else
				cOperacao := "000000000"
			EndIf
			RestArea(aAreaAnterior)
			// Operacoes de Transferencia
		ElseIf 	SF4->F4_T_OPSIM == "1061001" .Or. SF4->F4_T_OPSIM == "1061002" ;
			.Or. SF4->F4_T_OPSIM == "1061003"
			cOperacao := SB1->B1_CODSIMP
		Else
			cOperacao := "000000000"
		EndIf
		
		// Campo 28 - Recipiente GLP - Devera ser preenchido obrigatoriamente quando
		// Codigo de Operacao estiver entre (inclusive codigos extremos)
		// 4020001 e 4020012 (exceto codigos com final 998 - Totalizacao)
		If 	(SF4->F4_T_OPSIM >= "4020001" .And. SF4->F4_T_OPSIM <= "4020012") ;
			.And. Right(Alltrim(SF4->F4_T_OPSIM), 3) != "998"
			If Alltrim(SD1->D1_T_VGLP) == ""
				cObs := "Codigo do Recipiente GLP nao preenchido. Campo obrigatorio para essa operacao"
				ErroSD1()
			Else
				cGLP := StrZero(Val(SD1->D1_T_VGLP), 2)
			EndIf
		Else
			cGLP := "00"
		EndIf
		
		cDataOp := StrZero(Day(SD1->D1_EMISSAO), 2)
		cDataOp := cDataOp + StrZero(Month(SD1->D1_EMISSAO), 2)
		cDataOp := cDataOp + Alltrim(Str(Year(SD1->D1_EMISSAO)))
		
		If Empty(cObs) // Se nao deu nenhum erro, gravar os dados
			//VerIficar se o registro atual ja existe no arquivo LI2. Pode ser uma nota de devolucao ou
			//uma nota com precos dIferentes para o mesmo produto. Ex.: 500 L Gas. com um valor e 300 L com outro.
			//Pode vir na mesma nota o mesmo produto com o preco dIferente. Porem, no arquivo SIMP deve-se
			//apenas somar as quantidades.
			
			// Posiciona SFT para busca do campo FT_CHVNFE
			SFT->(DbSetOrder(1))	//FT_FILIAL+FT_TIPOMOV+FT_SERIE+FT_CLIFOR+FT_LOJA
			SFT->(dbSeek(SD1->D1_FILIAL+"E"+SD1->(D1_SERIE+D1_DOC+D1_FORNECE+D1_LOJA)))
			
			IF empty(SFT->FT_CHVNFE)
				DbSelectArea("LI2")
				DbOrderNickName("LI2SIMP1")
				If LI2->(DbSeek(SD1->D1_FILIAL+cCDSMP+MV_PAR01+MV_PAR02+StrZero(Val(Right(Alltrim(SD1->D1_DOC),7)),7)+cSerie+StrZero(Val(SB1->B1_CODSIMP), 9)))
					//Ja existe um registro com esses dados
					lAchou := .T.
					RecLock("LI2",.F.)
				Else
					lAchou := .F.
					RecLock("LI2",.T.)
				EndIf
			ELSE
				DbSelectArea("LI2")
				DbOrderNickName("LI2SIMP2")
				If LI2->(DbSeek(SD1->D1_FILIAL+cCDSMP+MV_PAR01+MV_PAR02+SFT->FT_CHVNFE+StrZero(Val(SB1->B1_CODSIMP), 9)))
					//Ja existe um registro com esses dados
					lAchou := .T.
					RecLock("LI2",.F.)
				Else
					lAchou := .F.
					RecLock("LI2",.T.)
				EndIf
			EndIf
			
			LI2->LI2_FILIAL	:= SD1->D1_FILIAL 							// Filial
			LI2->LI2_ARI	:= cCDSMP 									// Codigo SIMP do ARI
			LI2->LI2_MES	:= MV_PAR01 								// Mes
			LI2->LI2_ANO	:= MV_PAR02 								// Ano
			LI2->LI2_OPERAC	:= operEnt //SF4->F4_T_OPSIM 							// Operacao
			LI2->LI2_INST1	:= StrZero(Val(cInst), 7)					// Instalacao 1 (armazem)
			LI2->LI2_INST2	:= cInst2 									// Instalacao 2 (armazem)
			LI2->LI2_PRODUT	:= StrZero(Val(SB1->B1_CODSIMP), 9)  		// Codigo SIMP do Produto
			
			SB5->(DbSeek(xFilial('SB5')+SD1->D1_COD))
			
			If lAchou
				If SB5->(Fieldpos("B5_CDCL1")) <> 0 .and. SB5->B5_CDCL1 <> 0// Fator de conversão para a primeira unidade de medida
					If SB5->B5_TCDCL1 == "M"
						LI2->LI2_QTDE += Round((SD1->D1_QUANT * SB5->B5_CDCL1),0)
					Else
						LI2->LI2_QTDE += Round((SD1->D1_QUANT / SB5->B5_CDCL1),0)
					EndIf
				Else
					LI2->LI2_QTDE += Round((SD1->D1_QUANT),0)	// Qtde
				EndIf
				
				If SB5->(Fieldpos("B5_CONVDCL")) <> 0 // Fator de conversão para a terceira unidade de medida
					If SB5->B5_TCONDCL == "M"
						LI2->LI2_QTDEKG	+= Round((SD1->D1_QUANT * SB5->B5_CONVDCL),0)
					Else
						LI2->LI2_QTDEKG	+= Round((SD1->D1_QUANT / SB5->B5_CONVDCL),0)
					EndIf
				Else
					If SD1->D1_QTSEGUM == 0
						LI2->LI2_QTDEKG	+= Round((SD1->D1_QUANT),0)
					Else
						LI2->LI2_QTDEKG	+= Round((SD1->D1_QTSEGUM),0)
					EndIf
				EndIf
			Else
				If SB5->(Fieldpos("B5_CDCL1")) <> 0 .and. SB5->B5_CDCL1 <> 0 // Fator de conversão para a primeira unidade de medida
					If SB5->B5_TCDCL1 == "M"
						LI2->LI2_QTDE := Round((SD1->D1_QUANT * SB5->B5_CDCL1),0)
					Else
						LI2->LI2_QTDE := Round((SD1->D1_QUANT / SB5->B5_CDCL1),0)
					EndIf
				Else
					LI2->LI2_QTDE := Round((SD1->D1_QUANT),0)	// Qtde
				EndIf
				
				If SB5->(Fieldpos("B5_CONVDCL")) <> 0 // Fator de conversão para a terceira unidade de medida
					If SB5->B5_TCONDCL == "M"
						LI2->LI2_QTDEKG	:= Round((SD1->D1_QUANT * SB5->B5_CONVDCL),0)
					Else
						LI2->LI2_QTDEKG	:= Round((SD1->D1_QUANT / SB5->B5_CONVDCL),0)
					EndIf
				Else
					// A quantidade em KG devera ser extraida do campo de qtde da 2nd. Un. Medida
					LI2->LI2_QTDEKG	:= Round((IIf(SD1->D1_QTSEGUM <= 0, SD1->D1_QUANT, SD1->D1_QTSEGUM)),0)
				EndIf
			EndIf
			
			LI2->LI2_MODAL	:= cModal		   							// Modal
			LI2->LI2_VEICUL	:= cVeiculo 								// Veiculo (Embarcacao)
			LI2->LI2_TERCEI	:= cTerceiro 	 							// Codigo do Terceiro (Campo 12)
			LI2->LI2_MUNIC	:= cMunicTer 	   							// Codigo do Municipio do Terceiro que foi identIficado no campo acima (12)
			LI2->LI2_ATIVEC	:= cAtividTer 								// Codigo da Atividade Economica do Agente economico identIficado no campo 12
			LI2->LI2_PAIS	:= cPais 									// Codigo do Pais de importacao ou exportacao do produto
			LI2->LI2_LI		:= StrZero(Val(SD1->D1_T_LI),10) 	   		// Numero da Licenca de Importacao
			LI2->LI2_DI		:= StrZero(Val(SD1->D1_T_DI),10) 			// Numero da Declaracao de Importacao
			LI2->LI2_NF		:= IIF(empty(SFT->FT_CHVNFE),StrZero(Val(Right(Alltrim(SD1->D1_DOC),7)),7),"0000000") 	// Numero da NF
			LI2->LI2_SERIE	:= IIF(empty(SFT->FT_CHVNFE),cSerie,"00")		// Codigo SIMP da Serie da NF
			LI2->LI2_DATAOP	:= cDataOp									// Data da emissao da NF
			LI2->LI2_SERVIC	:= StrZero(Val(SD1->D1_T_SERVI),1) 		// Codigo do Servico Acordado (DUTOS)
			LI2->LI2_CFQP	:= "000"		 	   						// Codigo da Caracteristica Fisico-Quimica do Produto
			LI2->LI2_METAFE	:= "000"			  						// Codigo do Metodo de Afericao utilizado para afericao da Car. Fis-Quim.
			//LI2->LI2_UM_CFQ	:= "00"			  							// Codigo da Unidade de Medida da Carac. Fis-Quim. do Produto
			LI2->LI2_MODFRT	:= SimpFrete(alltrim(Posicione("SF1",1,xFilial("SD1")+SD1->(D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_TIPO),"F1_TPFRETE")))			  							
			LI2->LI2_VALOR	:= "0000000000"    							// Valor da Caracteristica Fis-Quim. Expresso na un. medida acima
			LI2->LI2_PROOPE	:= cOperacao 	  							// Codigo do produto quando Operacao de Transferencia ou Codigo da Operacao origem, quando operacao de devolucao
			LI2->LI2_MASSA	:= Right("0000000" + Alltrim(StrTran(Transform(SD1->D1_T_MASSA, "99999999.999"), ".", "")),7)	// Massa especIfica expressa em kg/m3 a 1 (uma) atmosfera
			LI2->LI2_RECGLP	:= cGLP			   							// Codigo do Recipiente utilizado em operacoes com botijoes de GLP
			//LI2->LI2_CHVNFE := iif(SFT->FT_FORMUL='S',SFT->FT_CHVNFE,'00000000000000000000000000000000000000000000')  //chvnfe
			LI2->LI2_CHVNFE := iif(!empty(SFT->FT_CHVNFE),SFT->FT_CHVNFE,'00000000000000000000000000000000000000000000')  //chvnfe
			MsUnlock()
		EndIf
		
		cObs	:= ""
		lAchou	:= .F.
		SD1->(DbSkip())
		IncProc("Processando Notas de Entrada. Registro: " + Str(nReg))
   Enddo
cFilAnt := cFilCtrl

Return()		
         
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ProcSD2  ³ Autor ³ ITAMAR OLIVEIRA		³ Data ³ 01/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera arquivo TXT, com informacoes do i-SIMP para (ANP)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SD2,SFT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³EspecIfico³ Template Combustiveis i-SIMP                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcSD2()

Local nConta     := 0    
Local operSai    := ""
Local lAgRegulado:=.F.
Local cFilCtrl   := cFilAnt   

lFirst := .T.

	// Processa Notas de Saida
	DbSelectArea("SD2")
	DbSetOrder(5)
	ProcRegua(RecCount())
	DbSeek(cFilDe+DTOS(dDataIni),.T.)
	nReg := 0

	While !Eof() .And. SD2->D2_FILIAL >= cFilDe .And. SD2->D2_FILIAL <= cFilAte 

		If SD2->D2_EMISSAO < dDataIni .Or. SD2->D2_EMISSAO > dDatafim
			DbSkip()
			Loop
		EndIf
		If Alltrim(MV_PAR05) != ""
			If SD2->D2_COD < MV_PAR05 .Or. SD2->D2_COD > MV_PAR06
				DbSkip()
				Loop
			EndIf
		EndIf

		If Alltrim(MV_PAR10) != "" 				
			If SD2->D2_LOCAL < MV_PAR10 .Or. SD2->D2_LOCAL > MV_PAR11
				DbSkip()
				Loop
			EndIf
	    Endif
	    
   		If SD2->D2_FILIAL <> cFilAnt  .or. lFirst
   		    lFirst := .F.
			cFilAnt := SD2->D2_FILIAL
			cInst	:= GetNewPar("MV_T_INST", "")
			If Alltrim(cInst) == ""
				cObs := "Codigo da Instalação (MV_T_INST) não preenchido para a Filial: " + SD2->D2_FILIAL
				ErroSD2()
			EndIf			
		Endif
	    
		SB1->(DbSeek(xfilial('SB1')+SD2->D2_COD))		
		// Valida preenchimento do codigo SIMP do produto
		If Empty(SB1->B1_CODSIMP)
			DbSelectArea("SD2")
			DbSkip()
			Loop
		EndIf
	
//Tem que trazer apenas o saldo inicial e final, que já está sendo executado pela funcao PROCSB6.
//Segundo a PB (BETE), tudo que for saida, precisa sim, contar no arquivo SIMP, portanto o trecho abaixo, estou comentando. 
//Segundo ANA, por último, precisa sim, desconsiderar notas que envolvam poder de terceiros

       If Posicione("SF4",1,xFilial("SF4")+SD2->D2_TES,"F4_PODER3") <> "N"
	      dbSkip()
	      Loop
	   EndIf
        lMovi := .T.
    	lAgRegulado:=.F.
		nReg++
		cObs := ""

		// Atualiza flag de geracao para 2 (Nao)
		// Esse flag serve para filtrar os dados no momento do cadastramento
		// dos laudos de qualidade. Somente para as vendas (NFS)
		RecLock("SD2",.F.)
			SD2->D2_T_GEROU := "2"
		MsUnlock()
		
		// Codigo de Instalacao 1 e 2   
		// Segundo site da ANP, na venda a instalacao 1 eh a instalacao de onde
		// o produto esta saindo e a instalacao 2 eh a instalacao onde o produto
		// ira entrar (instalacao do cliente)
 		// Codigo da instalacao 2 - Caso seja uma NF de devolucao, procurar
		// codigo na tabela de Fornecedores. Caso contrario procurar na tabela 
		// de clientes. 
		// Campo 12 - Terceiro. Se nao possui codigo de instalacao, procurar
		// codigo ANP do cliente/fornecedor. Se nao possuir Codigo ANP, 
		// procurar por CNPJ. Se nao existir mandar em branco.
		// Nao esta contemplando uma operacao com 3 empresas. Analisar
		// e customizar para cada caso.

		cInst2 		:= "0000000"  
		cTerceiro 	:= "00000000000000"
		cMunicTer 	:= "0000000"
		cAtividTer 	:= "00000"
		
	 	If SD2->D2_TIPO $ "DB"
			If SA2->(DbSeek(xFilial("SA2")+SD2->D2_CLIENTE+SD2->D2_LOJA)) // Instalacao de Saida do Produto
			   If Alltrim(SA2->A2_T_INST) <> ""
                  lAgRegulado   :=.T.
                  cInst2        := StrZero(Val(SA2->A2_T_INST),7)
				  cTerceiro 	:= "00000000000000"
				  cMunicTer 	:= "0000000"
				  cAtividTer 	:= "00000"
               ELSE   
                  lAgRegulado   :=.F.
                  cInst2        := "0000000"
				  cTerceiro 	:= StrZero(Val(SA2->A2_CGC),14)
				  cMunicTer 	:= StrZero(Val(SA2->A2_T_MUNSI),7)
				  cAtividTer 	:= StrZero(Val(SA2->A2_T_ATVSI),5)
               ENDIF
			EndIf

		Else
			If SA1->(DbSeek(xFilial("SA1")+SD2->D2_CLIENTE+SD2->D2_LOJA)) // Instalacao de Saida do Produto
				If Alltrim(SA1->A1_T_INST) <> ""
                    lAgRegulado :=.T.
                    cInst2      := StrZero(Val(SA1->A1_T_INST),7)
				    cTerceiro 	:= "00000000000000"
				    cMunicTer 	:= "0000000"
				    cAtividTer 	:= "00000"
				Else 
                    lAgRegulado :=.F.
                    cInst2      := "0000000"
				    cTerceiro 	:= StrZero(Val(SA1->A1_CGC),14)
				    cMunicTer 	:= StrZero(Val(SA1->A1_T_MUNSI),7)
				    cAtividTer 	:= StrZero(Val(SA1->A1_T_ATVSI),5)
				EndIf
			EndIf
		Endif
		If SD2->D2_EST = 'EX' .and. !lAgRegulado .and. (cMunicter == '0000000' .or. empty(cMunicter))
			dbSelectArea("SM0")
			MsSeek(cEmpAnt+iif(!empty(xfilial('SD2')),xfilial('SD2'),cFilant))
			While !Eof() .And. SM0->M0_CODIGO == cEmpAnt .And. SM0->M0_CODFIL == iif(!empty(xfilial('SD2')),xfilial('SD2'),cFilant)
				cMunicTer:=SM0->M0_CODMUN
				Exit
			EndDo
			//restaura SM0 com filial 
			dbgotop()
			MsSeek(cEmpAnt+cFilCtrl)
		EndIF	
		
		// Caso nao possua operacao SIMP cadastrada ou o TES nao atualize
		// estoque, nao sera processado. O codigo de Operacao e obrigatorio
		// e as operacoes que nao atualizam estoque nao sao transmitidas a ANP

		If SF4->(DbSeek(xFilial("SF4")+SD2->D2_TES))
			If Iif(MV_PAR12==2,Empty(SF4->F4_T_OPSIM) .or. SF4->F4_ESTOQUE == "N",Empty(SF4->F4_T_OPSIM))
				DbSelectArea("SD2")
				DbSkip()
				Loop
			else
			    IF lAgRegulado
                   operSai:=SF4->F4_T_OPSIM // Agente regulado
			    ELSE
                   IF ! EMPTY(SF4->F4_T_OPNRE)
                      operSai:=SF4->F4_T_OPNRE // Agente nao regulado
                   ELSE
                      operSai:=SF4->F4_T_OPSIM // Agente regulado
                   ENDIF   
			    ENDIF
			EndIf
		EndIf
		
		SC5->(DbSeek(xFilial("SC5")+SD2->D2_PEDIDO))
        // Validacao da Via transporte (Modal) Aquaviario 
		If Alltrim(SC5->C5_T_MODAL) == ""
			cModal 	 := "9" //Sem Modal
		Else
			cModal	 := Alltrim(Str(Val(SC5->C5_T_MODAL)))
			cVeiculo := "0000000"
			If Val(cModal) == 4  // 4-Aquaviario 
/*				If Alltrim(SC5->C5_T_EMBAR) == ""
					cObs := "E necessario informar a embarcacao para modal aquaviario"
					ErroSD2()
				Else
					cVeiculo := StrZero(Val(SC5->C5_T_EMBAR),7)
				EndIf*/
				If Alltrim(SC5->C5_T_EMBAR) <> ""
					cVeiculo := StrZero(Val(SC5->C5_T_EMBAR), 7)
				EndIf
			EndIf
		EndIf

		// Codigo do Pais de Importacao
		If 	Left(Alltrim(SF4->F4_T_OPSIM),1) == "2" .And. ;
			Right(Alltrim(SF4->F4_T_OPSIM),3) != "998"
			If Alltrim(SA1->A1_T_PAISI) == ""
				cObs := "Codigo ANP do Pais de exportacao nao preenchido."
				ErroSD2()
			Else
				cPais := StrZero(Val(SA1->A1_T_PAISI),4)			
			EndIf
		Else
			cPais:="0000"
		EndIf
		
		//Serie da NF
		If Alltrim(SD2->D2_SERIE) $ "A"
			cSerie := StrZero(Val(GetMv("MV_SERIEA")),2)
		ElseIf 	Alltrim(SD2->D2_SERIE) $ "B"
			cSerie := StrZero(Val(GetMv("MV_SERIEB")),2)
		ElseIf 	Alltrim(SD2->D2_SERIE) $ "C"
			cSerie := StrZero(Val(GetMv("MV_SERIEC")),2)
		ElseIf 	Alltrim(SD2->D2_SERIE) $ "UNI" .Or. ;
				Alltrim(SD2->D2_SERIE) $ "U"   .Or. ;
				Alltrim(SD2->D2_SERIE) $ "1"
			cSerie := StrZero(Val(GetMv("MV_SERIEU")),2)
		ElseIf Alltrim(SD2->D2_SERIE) $ "E"
			cSerie := StrZero(Val(GetMv("MV_SERIEE")),2)
		Else
			cSerie := StrZero(Val(GetMv("MV_SERIEO")),2)
		EndIf

		// Valida preenchimento do codigo SIMP da Caracteristica
		// Fisico-Quimica do Produto e seleciona a Unidade de 
		// Medida padrao para a Caracteristica.
        If Alltrim(SD2->D2_LAUDO) <> ""
			// Se achou o laudo eh necessario contar quantas linhas de caracteristicas
			// o produto em questao possui. Eh necessario enviar no arquivo todas as
			// caracteristicas. Se o produto possui 3 caracteristicas, sao 3 linhas 
			// a enviar com as caracteristicas dIferentes e os outros dados todos iguais
			DbSelectArea("LHW")
			DbSetOrder(1)
       		
       		If LHW->(DbSeek(xFilial("SD2")+SD2->D2_LAUDO))
	       		While LHW->LHW_LAUDO == SD2->D2_LAUDO
	       			IF LHW->LHW_CODPRO == SD2->D2_COD
							AADD(aCarac, StrZero(Val(LHW->LHW_CODCAR), 3))
							AADD(aUnMed, StrZero(Val(LHW->LHW_UNMEDI), 2))
							AADD(aMAfer, StrZero(Val(LHW->LHW_MAFER), 3))
							AADD(aValor, StrZero(Val(LHW->LHW_VALOR), 10))
							AADD(aMassaEsp, Right("0000000" + Alltrim(StrTran(Transform(LHW->LHW_MASSA, "99999999.999"), ".", "")), 7))
						EndIf
					DbSkip()
	       		Enddo
	    	Else
				AADD(aCarac, Replicate("0", 3))
				AADD(aUnMed, Replicate("0", 2))
				AADD(aMAfer, Replicate("0", 3))
				AADD(aValor, Replicate("0", 10))
				AADD(aMassaEsp, Replicate("0", 7))
			Endif 	    	
	    Else
			AADD(aCarac, Replicate("0", 3))
			AADD(aUnMed, Replicate("0", 2))
			AADD(aMAfer, Replicate("0", 3))
			AADD(aValor, Replicate("0", 10))
			AADD(aMassaEsp, Replicate("0", 7))
    	EndIf

		// Campo 26 - Quando a Operacao for de Devolucao informar a
		// Operacao original que gerou a devolucao.
		// Quando a Operacao for de transferencia informar o codigo do Produto
		
 		// Operacoes de Devolucao (Saida)
		If SF4->F4_T_OPSIM == "1012004" .Or. SF4->F4_T_OPSIM == "1012005" 
			// Verificar o posicionamento do ponteiro
			aAreaAnterior := GetArea()
			DbSelectArea("SD1")
			DbSetOrder(1)

			If SD1->(DbSeek(SD2->(D2_FILIAL+D2_NFORI+D2_SERIORI)))
				If SF4->(DbSeek(xFilial("SF4")+SD1->D1_TES))
					cOperacao := StrZero(Val(SF4->F4_T_OPSIM), 7)
				Else
					cOperacao := "000000000"
				EndIf 
				lRecsd2:=.T.                   
			Else                               
				cOperacao := "000000000"
				lRecsd2:=.F.
			EndIf
			RestArea(aAreaAnterior)
		// Operacoes de Transferencia
		Else
			cOperacao := "000000000"
		EndIf

		// Campo 28 - Recipiente GLP - Devera ser preenchido obrigatoriamente quando
		// Codigo de Operacao estiver entre (inclusive codigos extremos)
		// 4020001 e 4020012 (exceto codigos com final 998 - Totalizacao)
		If 	(SF4->F4_T_OPSIM >= "4020001" .And. SF4->F4_T_OPSIM <= "4020012") ;
			.And. Right(Alltrim(SF4->F4_T_OPSIM), 3) != "998"
			If Alltrim(SC5->C5_T_VGLP) == ""
				cObs := "Codigo do Recipiente GLP nao preenchido. Campo obrigatorio para essa operacao"
				ErroSD2()
			Else
				cGLP := StrZero(Val(SC5->C5_T_VGLP), 2)
			EndIf
		Else
			cGLP := "00"
		EndIf

		cDataOp := StrZero(Day(SD2->D2_EMISSAO), 2)
		cDataOp := cDataOp + StrZero(Month(SD2->D2_EMISSAO), 2)
		cDataOp := cDataOp + Alltrim(Str(Year(SD2->D2_EMISSAO)))

		DbSelectArea("LI2")
		DbSetOrder(1)
		If Empty(cObs) // Se nao deu erro
			// Loop para caracteristicas fisico-quimicas do produto.
			// Caso o produto possua mais que uma caracteristica eh necessario 
			// enviar uma caract. por linha, repetindo os outros dados
     		nIdent++
			
			For nConta := 1 To Len(aCarac)
				// Notas de Saida
				
				//VerIficar se o registro atual ja existe no arquivo LI2. Pode ser uma nota de devolucao ou
				//uma nota com precos dIferentes para o mesmo produto. Ex.: 500 L Gas. com um valor e 300 L com outro.
				//Pode vir na mesma nota o mesmo produto com o preco dIferente. Porem, no arquivo SIMP deve-se 
				//apenas somar as quantidades.

				// Posiciona SFT para busca do campo FT_CHVNFE
				SFT->(DbSetOrder(1))	//FT_FILIAL+FT_TIPOMOV+FT_SERIE+FT_CLIFOR+FT_LOJA
				SFT->(dbSeek(SD2->D2_FILIAL+"S"+SD2->(D2_SERIE+D2_DOC+D2_CLIENTE+D2_LOJA)))

				IF empty(SFT->FT_CHVNFE)
					DbSelectArea("LI2")
					DbOrderNickName("LI2SIMP1")
					If LI2->(DbSeek(SD2->D2_FILIAL+cCDSMP+MV_PAR01+MV_PAR02+StrZero(Val(Right(Alltrim(SD2->D2_DOC),7)),7)+cSerie+StrZero(Val(SB1->B1_CODSIMP), 9)+aCarac[nConta]+aMAfer[nConta]+aUnMed[nConta]+aValor[nConta]))
						//Ja existe um registro com esses dados 						
						lAchou:=.T.
						RecLock("LI2",.F.)
					Else             
						lAchou:=.F.
						RecLock("LI2",.T.)
					EndIf
				ELSE
					DbSelectArea("LI2")
					DbOrderNickName("LI2SIMP2")
					If LI2->(DbSeek(SD2->D2_FILIAL+cCDSMP+MV_PAR01+MV_PAR02+SFT->FT_CHVNFE+StrZero(Val(SB1->B1_CODSIMP), 9)+aCarac[nConta]+aMAfer[nConta]+aUnMed[nConta]+aValor[nConta]))
						//Ja existe um registro com esses dados 						
						lAchou:=.T.
						RecLock("LI2",.F.)
					Else             
						lAchou:=.F.
						RecLock("LI2",.T.)
					EndIf
				EndIf

					LI2->LI2_FILIAL	:= SD2->D2_FILIAL 							// Filial
					LI2->LI2_ARI	:= cCDSMP 									// Codigo SIMP do ARI
					LI2->LI2_MES	:= MV_PAR01 		   						// Mes
					LI2->LI2_ANO	:= MV_PAR02 								// Ano
					LI2->LI2_OPERAC	:= operSai  //SF4->F4_T_OPSIM 							// Operacao
					LI2->LI2_INST1	:= StrZero(Val(cInst), 7)					// Instalacao 1 (armazem)
					LI2->LI2_INST2	:= cInst2 									// Instalacao 2 (armazem)
					LI2->LI2_PRODUT	:= StrZero(Val(SB1->B1_CODSIMP), 9)  		// Codigo SIMP do Produto

					SB5->(DbSeek(xFilial("SB5")+SD2->D2_COD))
					
					If lAchou
						If SB5->(Fieldpos("B5_CDCL1")) <> 0 .and. SB5->B5_CDCL1 <> 0// Fator de conversão para a primeira unidade de medida
							If SB5->B5_TCDCL1 == "M"
								LI2->LI2_QTDE += Round((SD2->D2_QUANT * SB5->B5_CDCL1),0)
							Else
								LI2->LI2_QTDE += Round((SD2->D2_QUANT / SB5->B5_CDCL1),0)
							EndIf
						Else					
							LI2->LI2_QTDE += Round((SD2->D2_QUANT),0)	// Qtde
						EndIf

						// VerIfica se existe o Fator de Conversão para o DCL - SIMP
						If SB5->(Fieldpos("B5_CONVDCL")) <> 0   
							If SB5->B5_TCONDCL == "M"
								LI2->LI2_QTDEKG	+= Round((SD2->D2_QUANT * SB5->B5_CONVDCL),0)
							Else
								LI2->LI2_QTDEKG	+= Round((SD2->D2_QUANT / SB5->B5_CONVDCL),0)
							EndIf
						Else					
							If SD2->D2_QTSEGUM == 0
								LI2->LI2_QTDEKG	+= Round((SD2->D2_QUANT),0)
							Else
								LI2->LI2_QTDEKG	+= Round((SD2->D2_QTSEGUM),0)
							EndIf
						EndIf
					Else
						If SB5->(Fieldpos("B5_CDCL1")) <> 0 .and. SB5->B5_CDCL1 <> 0 // Fator de conversão para a primeira unidade de medida
							If SB5->B5_TCDCL1 == "M"
								LI2->LI2_QTDE := Round((SD2->D2_QUANT * SB5->B5_CDCL1),0)
							Else
							LI2->LI2_QTDE := Round((SD2->D2_QUANT / SB5->B5_CDCL1),0)
							EndIf
						Else					
							LI2->LI2_QTDE := Round((SD2->D2_QUANT),0)	// Qtde
						EndIf
                                                                  
						If SB5->(Fieldpos("B5_CONVDCL")) <> 0 // Fator de conversão para a terceira unidade de medida
							If SB5->B5_TCONDCL == "M"
								LI2->LI2_QTDEKG	:= Round((SD2->D2_QUANT * SB5->B5_CONVDCL),0)
							Else
								LI2->LI2_QTDEKG	:= Round((SD2->D2_QUANT / SB5->B5_CONVDCL),0) 
							EndIf
						Else
							// A quantidade em KG devera ser extraida do campo de qtde da 2nd. Un. Medida
							LI2->LI2_QTDEKG	:= Round((IIf(SD2->D2_QTSEGUM <= 0, SD2->D2_QUANT, SD2->D2_QTSEGUM)),0)
						EndIf
					EndIf

					LI2->LI2_MODAL	:= cModal							// Modal
					LI2->LI2_VEICUL	:= cVeiculo 		   				// Veiculo (Embarcacao)
					LI2->LI2_TERCEI	:= cTerceiro 						// Codigo do Terceiro (Campo 12)
					LI2->LI2_MUNIC	:= cMunicTer 						// Codigo do Municipio do Terceiro que foi identIficado no campo acima (12)
					LI2->LI2_ATIVEC	:= cAtividTer 						// Codigo da Atividade Economica do Agente economico identIficado no campo 12
					LI2->LI2_PAIS	:= cPais 		   					// Codigo do Pais de importacao ou exportacao do produto
					LI2->LI2_LI		:= "0000000000"	   					// Numero da Licenca de Importacao
					LI2->LI2_DI		:= "0000000000"	  					// Numero da Declaracao de Importacao
					LI2->LI2_NF		:= IIF(empty(SFT->FT_CHVNFE),StrZero(Val(Right(Alltrim(SD2->D2_DOC),7)),7),"0000000") 	// Numero da NF
					LI2->LI2_SERIE	:= IIF(empty(SFT->FT_CHVNFE),cSerie,"00")		// Codigo SIMP da Serie da NF
					LI2->LI2_DATAOP	:= cDataOp 							// Data da emissao da NF
					LI2->LI2_SERVIC	:= "0" 								// Codigo do Servico Acordado (DUTOS)
					LI2->LI2_CFQP	:= aCarac[nConta]					// Codigo da Caracteristica Fisico-Quimica do Produto
					LI2->LI2_METAFE	:= aMAfer[nConta]					// Codigo do Metodo de Afericao utilizado para afericao da Car. Fis-Quim.
					//LI2->LI2_UM_CFQ	:= aUnMed[nConta]					// Codigo da Unidade de Medida da Carac. Fis-Quim. do Produto
					LI2->LI2_MODFRT	:= SimpFrete(alltrim(Posicione("SF2",1,xFilial("SD2")+SD2->(D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_FORMUL+D2_TIPO),"F2_TPFRETE")))					
					LI2->LI2_VALOR	:= aValor[nConta] 					// Valor da Caracteristica Fis-Quim. Expresso na un. medida acima
					LI2->LI2_PROOPE	:= cOperacao 						// Codigo do produto quando Operacao de Transferencia ou Codigo da Operacao origem, quando operacao de devolucao
					LI2->LI2_MASSA	:= aMassaEsp[nConta]	
					LI2->LI2_RECGLP	:= cGLP			   					// Codigo do Recipiente utilizado em operacoes com botijoes de GLP
					LI2->LI2_CHVNFE := IIF(!EMPTY(SFT->FT_CHVNFE),SFT->FT_CHVNFE,'00000000000000000000000000000000000000000000')  //chvnfe
					If Len(aCarac) > 1 
						LI2->LI2_IDENT := Alltrim(Str(nIdent))
					Else
						nIdent--
					EndIf
									
				MsUnlock()
				If SB1->B1_X_DISCO = 'S' //tratamento para dispensa de coleta sb1
					DbSelectArea("LI2")
					Dbsetorder(2)
					If LI2->(DbSeek(SD2->D2_FILIAL+MV_PAR01+MV_PAR02+'4030001'+StrZero(Val(SB1->B1_CODSIMP), 9)))
						//Ja existe um registro de dispensa de coleta para a filial mes ano produto 						
						RecLock("LI2",.F.)
					Else             
						RecLock("LI2",.T.)
					EndIf					
					LI2->LI2_FILIAL	:= xFilial("LI2")
					LI2->LI2_ARI		:= cCDSMP 					// Codigo SIMP do ARI
					LI2->LI2_MES		:= MV_PAR01 				// Mes
					LI2->LI2_ANO		:= MV_PAR02 				// Ano
					LI2->LI2_OPERAC	:= '4030001'
					LI2->LI2_INST1	:= cInst					// Instalacao 1 (armazem)
					LI2->LI2_INST2	:= "0000000"				// Instalacao 2 (armazem)
					LI2->LI2_PRODUT	:= StrZero(Val(SB1->B1_CODSIMP), 9)  		// Codigo SIMP do Produto
					If SB5->(Fieldpos("B5_CDCL1")) <> 0 .and. SB5->B5_CDCL1 <> 0// Fator de conversão para a primeira unidade de medida
						If SB5->B5_TCDCL1 == "M"
							LI2->LI2_QTDE += Round((SD2->D2_QUANT * SB5->B5_CDCL1),0)
						Else
							LI2->LI2_QTDE += Round((SD2->D2_QUANT / SB5->B5_CDCL1),0)
						EndIf
					Else					
						LI2->LI2_QTDE += Round((SD2->D2_QUANT),0)	// Qtde
					EndIf
					If SB5->(Fieldpos("B5_CONVDCL")) <> 0   
						If SB5->B5_TCONDCL == "M"
							LI2->LI2_QTDEKG	+= Round((SD2->D2_QUANT * SB5->B5_CONVDCL),0)
						Else
							LI2->LI2_QTDEKG	+= Round((SD2->D2_QUANT / SB5->B5_CONVDCL),0)
						EndIf
					Else					
						If SD2->D2_QTSEGUM == 0
							LI2->LI2_QTDEKG	+= Round((SD2->D2_QUANT),0)
						Else
							LI2->LI2_QTDEKG	+= Round((SD2->D2_QTSEGUM),0)
						EndIf
					EndIf					
					LI2->LI2_MODAL	:= "0"						// Modal
					LI2->LI2_VEICUL	:= "0000000"				// Veiculo (Embarcacao)
					LI2->LI2_TERCEI	:= "00000000000000"			// Codigo do Terceiro (Campo 12)
					LI2->LI2_MUNIC	:= "0000000" 				// Codigo do Municipio do Terceiro que foi identIficado no campo acima (12)
					LI2->LI2_ATIVEC	:= "00000" 					// Codigo da Atividade Economica do Agente economico identIficado no campo 12
					LI2->LI2_PAIS	:= "0000" 					// Codigo do Pais de importacao ou exportacao do produto
					LI2->LI2_LI		:= "0000000000"				// Numero da Licenca de Importacao
					LI2->LI2_DI		:= "0000000000"				// Numero da Declaracao de Importacao
					LI2->LI2_NF		:= "0000000"				// Numero da NF
					LI2->LI2_SERIE	:= "00"						// Codigo SIMP da Serie da NF
					LI2->LI2_DATAOP	:= "00000000"				// Data da emissao da NF
					LI2->LI2_SERVIC	:= "0" 						// Codigo do Servico Acordado (DUTOS)
					LI2->LI2_CFQP	:= "000"		 			// Codigo da Caracteristica Fisico-Quimica do Produto
					LI2->LI2_METAFE	:= "000"					// Codigo do Metodo de Afericao utilizado para afericao da Car. Fis-Quim.
					//LI2->LI2_UM_CFQ	:= "00"						// Codigo da Unidade de Medida da Carac. Fis-Quim. do Produto
					LI2->LI2_MODFRT	:= "00"					
					LI2->LI2_VALOR	:= "0000000000" 			// Valor da Caracteristica Fis-Quim. Expresso na un. medida acima
					LI2->LI2_PROOPE	:= "000000000"				// Codigo do produto quando Operacao de Transferencia ou Codigo da Operacao origem, quando operacao de devolucao
					LI2->LI2_MASSA  := "0000000"
					LI2->LI2_RECGLP	:= "00"						// Codigo do Recipiente utilizado em operacoes com botijoes de GLP
					LI2->LI2_CHVNFE := "00000000000000000000000000000000000000000000" //Chave DANFE
					MsUnlock()
				EndIf 
			Next
			// Atualiza o flag para 1 (Sim)
			// Esse flag serve para filtrar os dados no momento do cadastramento
			// dos laudos de qualidade. Somente para as vendas (NFS)
		    If lRecsd2
		 	   RecLock("SD2",.F.)
			   SD2->D2_T_GEROU := "1"
			   MsUnlock()
            EndIf
			aCarac		:= {} 
			aUnMed		:= {} 
			aMAfer		:= {} 
			aValor		:= {}
			aMassaEsp	:= {}
		EndIf
		cObs := ""
		DbSelectArea("SD2")
		DbSkip()
		IncProc("Processando Notas de Saída. Registro: " + Str(nReg))
	Enddo
cFilAnt := cFilCtrl
	
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ProcSD3  ³ Autor ³ ITAMAR OLIVEIRA		³ Data ³ 01/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera arquivo TXT, com informacoes do i-SIMP para (ANP)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SD3                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³EspecIfico³ Template Combustiveis i-SIMP                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcSD3()

Local cFilCtrl  := cFilAnt   
Local cPROOPE	 
Local nRecSB1 
Local lREOP  := .F.
Local cSeek

lFirst := .T.

	// Processa Movimentos Internos
	DbSelectArea("SD3")
	DbSetOrder(6)
	ProcRegua(RecCount())
	DbSeek(cFilDe+DTOS(dDataIni),.T.)                    
	nReg := 0

	While !SD3->(Eof()) .And. SD3->D3_FILIAL >= cFilDe .And. SD3->D3_FILIAL <= cFilAte 

		If SD3->D3_EMISSAO < dDataIni .Or. SD3->D3_EMISSAO > dDatafim
			SD3->(DbSkip())
			Loop
		EndIf
		
		If Alltrim(MV_PAR05) != ""
			If SD3->D3_COD < MV_PAR05 .Or. SD3->D3_COD > MV_PAR06
				SD3->(DbSkip())
				Loop
			EndIf
		EndIf
	
		If Alltrim(MV_PAR10) != "" 			
			If SD3->D3_LOCAL < MV_PAR10 .Or. SD3->D3_LOCAL > MV_PAR11
				SD3->(DbSkip())
				Loop
			EndIf
        Endif
        
   		If SD3->D3_FILIAL <> cFilAnt .or. lfirst
   		    lFirst  := .F.
			cFilAnt := SD3->D3_FILIAL
			cInst	:= GetNewPar("MV_T_INST", "")
			If Alltrim(cInst) == ""
				cObs := "Codigo da Instalação (MV_T_INST) não preenchido para a Filial: " + SD3->D3_FILIAL
				ErroSD3()
			EndIf
		Endif
        
		SB1->(DbSeek(xFilial('SB1')+SD3->D3_COD))
		If Empty(SB1->B1_CODSIMP)
			DbSelectArea("SD3")
			DbSkip()
			Loop
		EndIf
		
		If SD3->D3_ESTORNO == "S"
			SD3->(DbSkip())
			Loop
		EndIf
		lREOP:=.F.
		cPROOPE:="000000000"
		// Se nao for TM padrao Microsiga (499/999) utilizar codigo da operacao
		// SIMP informado no cadastro de TM
		If !SD3->D3_TM $ "499/999"  
			SF5->(DbSeek(xFilial("SF5")+SD3->D3_TM))
			If SF5->F5_T_OPSIM == "0000000" .Or. Empty(SF5->F5_T_OPSIM) .Or. SD3->D3_QUANT <= 0
				DbSelectArea("SD3")
				DbSkip()
				Loop
			Else
				cOPSMP := SF5->F5_T_OPSIM
			EndIf
		Else
			// Se for operacao padrao microsiga (499/999), utilizar codigo de 
			// Operacao SIMP cadastrado na tabela IB, de acordo com o definido
			// pelo usuario.
			If !(SX5->(DbSeek(xFilial('SX5')+"IB"+"I"+SD3->D3_CF))) .Or. SD3->D3_QUANT <= 0
				DbSelectArea("SD3")
				DbSkip()
				Loop
			Else
				cOPSMP := Substr(SX5->X5_DESCRI,1,7)
			EndIf
			If SubStr(SD3->D3_CF,1,2) = 'RE' .And. SD3->D3_OP <> ' ' .and. cOPSMP = '1022015' 
				DbSelectArea('SC2')
				DbSetOrder(1)
				If SC2->(DbSeek(xFilial('SC2')+SD3->D3_OP))
					nRecSB1:= SB1->(recno())
					SB1->(DbSeek(xFilial('SB1')+SC2->C2_PRODUTO))
					cPROOPE:=SB1->B1_CODSIMP
					SB1->(Dbgoto(nRecSB1))
					lREOP := .T.
				EndIf
			EndIf				
		EndIf
		lMovi := .T.
		nReg++
		
		If SD3->D3_TM > "500"
			If SD3->(Fieldpos("D3_T_TIPO"))<>0 .And. SD3->D3_T_TIPO $ "DB"		
				If SA2->(DbSeek(xFilial("SA2")+SD3->D3_X_CLI+SD3->D3_X_LOJA))
					If Alltrim(SA2->A2_T_INST) <> ""   
						cInst2 := StrZero(Val(SA2->A2_T_INST),7)
					Else
						cInst2 := "0000000"
					EndIf
				Else
					cInst2 := "0000000"		
				Endif
			Else
				If SA1->(DbSeek(xFilial('SA1')+SD3->D3_X_CLI+SD3->D3_X_LOJA))
					If Alltrim(SA1->A1_T_INST) <> ""
						cInst2 := StrZero(Val(SA1->A1_T_INST),7)
					Else
						cInst2 := "0000000"
					EndIf
				Else
					cInst2 := "0000000"		
				Endif		
			Endif
	    Else
			If SD3->(Fieldpos("D3_T_TIPO"))<>0 .And. SD3->D3_T_TIPO $ "DB"		
				If SA1->(DbSeek(xFilial("SA1")+SD3->D3_X_CLI+SD3->D3_X_LOJA))
					If Alltrim(SA1->A1_T_INST) <> ""   
						cInst2 := StrZero(Val(SA1->A1_T_INST),7)
					Else
						cInst2 := "0000000"
					EndIf
				Else
					cInst2 := "0000000"		
				Endif
			Else
				If SA2->(DbSeek(xFilial('SA2')+SD3->D3_X_CLI+SD3->D3_X_LOJA))
					If Alltrim(SA2->A2_T_INST) <> ""   
						cInst2 := StrZero(Val(SA2->A2_T_INST),7)
					Else
						cInst2 := "0000000"
					EndIf
				Else
					cInst2 := "0000000"		
				Endif			
			Endif
		Endif
		
		cDataOp := StrZero(Day(SD3->D3_EMISSAO), 2)
		cDataOp := cDataOp + StrZero(Month(SD3->D3_EMISSAO), 2)
		cDataOp := cDataOp + Alltrim(Str(Year(SD3->D3_EMISSAO)))
                                                                                          
		DbSelectArea("LI2")
		DbSetOrder(1)

		If Empty(cObs) // Se nao deu erro

			DbSelectArea("LI2")
			DbOrderNickName("LI2SIMP1")
			// Tirado o agupamento para o D3, pois ele soma no item que veio do D2. 
			//Se agrupasse, levaria a operacao do D2 e ficaria errado

			LI2->(DbSetOrder(5))
			IF lREOP
				//LI2_FILIAL+LI2_ARI+LI2_MES+LI2_ANO+LI2_OPERAC+LI2_INST1+LI2_INST2+LI2_PRODUT
				cSeek := SD3->D3_FILIAL+cCDSMP+MV_PAR01+MV_PAR02+cOPSMP+StrZero(Val(cInst), 7)+StrZero(Val(cInst2), 7)+StrZero(Val(SB1->B1_CODSIMP), 9)
				LI2->(DbSeek(cSeek))
				lachou:=.F.
				while cSeek == LI2_FILIAL+LI2_ARI+LI2_MES+LI2_ANO+LI2_OPERAC+LI2_INST1+LI2_INST2+LI2_PRODUT 
					If LI2->LI2_PROOPE == alltrim(cPROOPE) .and. LI2->LI2_DATAOP == cDataOp
						If Iif(SD3->(Fieldpos("D3_T_MODAL"))<>0 .And. !Empty(SD3->D3_T_MODAL),Iif(LI2->LI2_MODAL=SD3->D3_T_MODAL,.T.,.F.),.T.)	 // ?? Modal
							lAchou:=.T.
							Exit
						else						
							lAchou:=.F.
						EndIf
					EndIf
					LI2->(DBSKIP())
				EndDo
				If lAchou
					RecLock("LI2",.F.)
				else						
					RecLock("LI2",.T.)
				EndIf
			Else 
				//LI2_FILIAL+LI2_ARI+LI2_MES+LI2_ANO+LI2_OPERAC+LI2_INST1+LI2_INST2+LI2_PRODUT
			If LI2->(DbSeek(SD3->D3_FILIAL+cCDSMP+MV_PAR01+MV_PAR02+cOPSMP+StrZero(Val(cInst), 7)+StrZero(Val(cInst2), 7)+StrZero(Val(SB1->B1_CODSIMP), 9)))
				If Iif(SD3->(Fieldpos("D3_T_MODAL"))<>0 .And. !Empty(SD3->D3_T_MODAL),Iif(LI2->LI2_MODAL=SD3->D3_T_MODAL,.T.,.F.),.T.)				// ?? Modal
					RecLock("LI2",.F.)
					lAchou:=.T.
				else						
					RecLock("LI2",.T.)
					lAchou:=.F.
				EndIf
			Else 
			   	RecLock("LI2",.T.)
				lAchou:=.F.
			EndIf 
			EndIf
			LI2->LI2_FILIAL	:= SD3->D3_FILIAL							// Filial
			LI2->LI2_ARI	:= cCDSMP 									// Codigo SIMP do ARI
			LI2->LI2_MES	:= MV_PAR01 								// Mes
			LI2->LI2_ANO	:= MV_PAR02 								// Ano
			LI2->LI2_OPERAC	:= cOPSMP		 	   						// Operacao
			LI2->LI2_INST1	:= StrZero(Val(cInst), 7)					// Instalacao 1 (armazem)
			LI2->LI2_INST2	:= StrZero(Val(cInst2), 7)				// ?? Instalacao 2 (armazem) (Onde achar na Mov. Int)
			LI2->LI2_PRODUT	:= StrZero(Val(SB1->B1_CODSIMP), 9)  		// Codigo SIMP do Produto
			
			SB5->(DbSeek(xFilial("SB5")+SD3->D3_COD),.T.)
			
			If lAchou
				If SB5->(Fieldpos("B5_CDCL1")) <> 0 .and. SB5->B5_CDCL1 <> 0// Fator de conversão para a primeira unidade de medida
					If SB5->B5_TCDCL1 == "M"
						LI2->LI2_QTDE += Round((SD3->D3_QUANT * SB5->B5_CDCL1),0)
					Else   	
						LI2->LI2_QTDE += Round((SD3->D3_QUANT / SB5->B5_CDCL1),0)
					EndIf
				Else					
					LI2->LI2_QTDE += Round((SD3->D3_QUANT),0)	// Qtde
				EndIf
                                                          
				If SB5->(Fieldpos("B5_CONVDCL")) <> 0 // Fator de conversão para a terceira unidade de medida
					If SB5->B5_TCONDCL == "M"
						LI2->LI2_QTDEKG	+= Round((SD3->D3_QUANT * SB5->B5_CONVDCL),0)
					Else
						LI2->LI2_QTDEKG	+= Round((SD3->D3_QUANT / SB5->B5_CONVDCL),0)
					EndIf
				Else
					If SD3->D3_QTSEGUM == 0
						LI2->LI2_QTDEKG	+= Round((SD3->D3_QUANT),0)
					Else
						LI2->LI2_QTDEKG	+= Round((SD3->D3_QTSEGUM),0)
					EndIf
				EndIf
			Else
				If SB5->(Fieldpos("B5_CDCL1")) <> 0 .and. SB5->B5_CDCL1 <> 0 // Fator de conversão para a primeira unidade de medida
					If SB5->B5_TCDCL1 == "M"
						LI2->LI2_QTDE := Round((SD3->D3_QUANT * SB5->B5_CDCL1),0)
					Else
						LI2->LI2_QTDE := Round((SD3->D3_QUANT / SB5->B5_CDCL1),0)
					EndIf
				Else					
					LI2->LI2_QTDE := Round((SD3->D3_QUANT),0)	// Qtde
				EndIf
				
				If SB5->(Fieldpos("B5_CONVDCL")) <> 0 // Fator de conversão para a terceira unidade de medida   
					If SB5->B5_TCONDCL == "M"
						LI2->LI2_QTDEKG	:= Round((SD3->D3_QUANT * SB5->B5_CONVDCL),0) 
					Else
						LI2->LI2_QTDEKG	:= Round((SD3->D3_QUANT / SB5->B5_CONVDCL),0) 
					EndIf
				Else
					// A quantidade em KG devera ser extraida do campo de qtde da 2nd. Un. Medida
					LI2->LI2_QTDEKG	:= Round((IIf(SD3->D3_QTSEGUM <= 0, SD3->D3_QUANT, SD3->D3_QTSEGUM)),0)
				EndIf
			EndIf
			LI2->LI2_MODAL	:= Iif(SD3->(Fieldpos("D3_T_MODAL"))<>0 .And. !Empty(SD3->D3_T_MODAL),Alltrim(Str(Val(SD3->D3_T_MODAL))),"0")							// ?? Modal
			LI2->LI2_VEICUL	:= "0000000"					// ?? Veiculo (Embarcacao)
			LI2->LI2_TERCEI	:= "00000000000000"				// ?? Codigo do Terceiro (Campo 12)
			LI2->LI2_MUNIC	:= "0000000" 					// ?? Codigo do Municipio do Terceiro que foi identIficado no campo acima (12)
			LI2->LI2_ATIVEC	:= "00000" 						// ?? Codigo da Atividade Economica do Agente economico identIficado no campo 12
			LI2->LI2_PAIS	:= "0000" 						// Codigo do Pais de importacao ou exportacao do produto
			LI2->LI2_LI		:= "0000000000"					// Numero da Licenca de Importacao
			LI2->LI2_DI		:= "0000000000"					// Numero da Declaracao de Importacao			
			LI2->LI2_NF		:= "0000000"	// Numero da NF					
			LI2->LI2_SERIE	:= "00"						// Codigo SIMP da Serie da NF
			LI2->LI2_DATAOP	:= cDataOp						// Data da emissao da NF
			LI2->LI2_SERVIC	:= "0" 							// Codigo do Servico Acordado (DUTOS)
			LI2->LI2_CFQP	:= "000"		 				// Codigo da Caracteristica Fisico-Quimica do Produto
			LI2->LI2_METAFE	:= "000"						// Codigo do Metodo de Afericao utilizado para afericao da Car. Fis-Quim.
			//LI2->LI2_UM_CFQ	:= "00"							// Codigo da Unidade de Medida da Carac. Fis-Quim. do Produto
			LI2->LI2_MODFRT	:= "00"							
			LI2->LI2_VALOR	:= "0000000000" 				// Valor da Caracteristica Fis-Quim. Expresso na un. medida acima
			LI2->LI2_PROOPE	:= cPROOPE 					// Codigo do produto quando Operacao de Transferencia ou Codigo da Operacao origem, quando operacao de devolucao
			LI2->LI2_MASSA	:= Right("0000000" + Alltrim(StrTran(Transform(SD3->D3_T_MASSA, "99999999.999"), ".", "")), 7)	// Massa especIfica expressa em kg/m3 a 1 (uma) atmosfera
			LI2->LI2_RECGLP	:= "00"							// ?? Codigo do Recipiente utilizado em operacoes com botijoes de GLP
			LI2->LI2_CHVNFE := "00000000000000000000000000000000000000000000" //Chave DANFE
			MsUnlock()
		EndIf
		
		cObs := ""
		DbSelectArea("SD3")
		DbSkip()
		IncProc("Processando Movimentação Interna. Registro: " + Str(nReg))
	Enddo
cFilAnt := cFilCtrl

Return()
      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ProcFim  ³ Autor ³ ITAMAR OLIVEIRA		³ Data ³ 01/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera arquivo TXT, com informacoes do i-SIMP para (ANP)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SB9                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³EspecIfico³ Template Combustiveis i-SIMP                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcFim()

Local cFilCtrl		:= cFilAnt
Local cSkpLoc		:= GetNewPar("MV_T_SKPLO", "") 
Local aQtdIni		:= {}
Local lSlTerFPro  := SuperGetMV("MV_DCSTSPR",.F.,.F.) 
Local nQtdSB9		:= 0
Local nQtdLI2		:= 0
Local aOPEmT 	:= &(GetNewPar("MV_T_OPEMT", "{}"))
Local lAchou	:= .F.

lFirst := .T.

	// Grava Saldo Final
	DbSelectArea("SB9")
	DbOrderNickName("DCLSB9_01")
	
	ProcRegua(RecCount())
	
	If DbSeek(cFilDe+DTOS(dDataIni-1)) //dDataFim

		While !Eof() .And. SB9->B9_FILIAL >= cFilDe .And. SB9->B9_FILIAL <= cFilAte
			
			If SB9->B9_DATA <> dDataIni-1 //dDatafim
				DbSkip()
				Loop
			EndIf

			If SB9->B9_FILIAL <> cFilAnt .or. lFirst
				lFirst := .F.
				cFilAnt := SB9->B9_FILIAL
				cInst	:= GetNewPar("MV_T_INST", "")
				If Alltrim(cInst) == ""
					cObs := "Codigo da Instalação (MV_T_INST) não preenchido para a Filial: " + SB9->B9_FILIAL
					ErroSB9()
				EndIf
			Endif
			cSkpLoc	:= GetNewPar("MV_T_SKPLO", "")

			If !Empty(cSkpLoc) .And. SB9->B9_LOCAL$Alltrim(cSkpLoc)
				DbSkip()
				Loop
			EndIf
			
 			SB1->(DbSeek(xFilial("SB1")+SB9->B9_COD))
		    If SB1->B1_MSBLQL == "1"
    		    dbSelectArea("SB9")
       			dbSkip()
       			Loop
    		EndIf


			If Alltrim(MV_PAR05) != "" 
				If SB9->B9_COD < MV_PAR05 .Or. SB9->B9_COD > MV_PAR06
					DbSkip()
					Loop
				EndIf
			EndIf
			
			If Alltrim(MV_PAR10) != "" 			
				If SB9->B9_LOCAL < MV_PAR10 .Or. SB9->B9_LOCAL > MV_PAR11
					DbSkip()
					Loop
				EndIf
		    Endif
		    
			SB1->(DbSeek(xfilial("SB1")+SB9->B9_COD))
			If Empty(SB1->B1_CODSIMP)
				DbSelectArea("SB9")
				DbSkip()
				Loop
			EndIf
								
			If SB9->B9_QINI < 0
				cObs := "Quantidade Negativa"
				ErroSB9()
			EndIf

			DbSelectArea("LI2")
			DbSetOrder(2)
			If Empty(cObs)
				If nQtdSB9 == 0 
					If LI2->(DbSeek(SB9->B9_FILIAL+MV_PAR01+MV_PAR02+aOPEmT[2]+StrZero(Val(SB1->B1_CODSIMP), 9)))
						nQtdSB9:= LI2->LI2_QTDE
					EndIf
				EndIf
				nQtdSB9+= SB9->B9_QINI
				lAchou:=.F.
				If LI2->(DbSeek(SB9->B9_FILIAL+MV_PAR01+MV_PAR02+aOperInt[2]+StrZero(Val(SB1->B1_CODSIMP), 9)))
					//Ja existe um registro com esses dados 
					lAchou:=.T.
					If !lSlTerFPro
						DbSelectArea("SB9")
						DbSkip()
						Loop
					EndIf
				EndIf 
				         
				if lSlTerFPro .And. lAchou
					RecLock("LI2",.F.)
				Else
					RecLock("LI2",.T.)
				EndIf
				LI2->LI2_FILIAL	:= SB9->B9_FILIAL						// Filial
				LI2->LI2_ARI	:= cCDSMP 								// Codigo SIMP do ARI
				LI2->LI2_MES	:= MV_PAR01 							// Mes
				LI2->LI2_ANO	:= MV_PAR02 							// Ano
				LI2->LI2_OPERAC	:= aOperInt[2] 							// Operacao
				LI2->LI2_INST1	:= StrZero(Val(cInst), 7)				// Instalacao 1 (armazem)
				LI2->LI2_INST2	:= "0000000" 							// Instalacao 2 (armazem)
				LI2->LI2_PRODUT	:= StrZero(Val(SB1->B1_CODSIMP), 9)  	// Codigo SIMP do Produto
                            
  				SB5->(DbSeek(xFilial("SB5")+SB9->B9_COD))
  				
  				// Tratamendo Saldo Final
  				aQtdIni := CalcFim(SB1->B1_CODSIMP)
				
				If SB5->(Fieldpos("B5_CDCL1")) <> 0 .and. SB5->B5_CDCL1 <> 0 // Fator de conversão para a primeira unidade de medida
					If SB5->B5_TCDCL1 == "M"
						LI2->LI2_QTDE := Round((aQtdIni[1] * SB5->B5_CDCL1),0)
					Else
						LI2->LI2_QTDE := Round((aQtdIni[1] / SB5->B5_CDCL1),0)
					EndIf
				Else					
					LI2->LI2_QTDE := Round((aQtdIni[1]),0)	// Qtde
				EndIf						
                                                      
//				If aQtdIni[1] <> nQtdSB9
//					cObs := "Divergencia : Saldo de Fechamento : "+cvaltochar(nQtdSB9)+" Arquivo ANP = "+cvaltochar(aQtdIni[1])
//					ErroSb9()
//				EndiF
									
                                                      
				If SB5->(Fieldpos("B5_CONVDCL")) <> 0 // Fator de conversão para a terceira unidade de medida
					If SB5->B5_TCONDCL == "M"
						LI2->LI2_QTDEKG	:= Round((aQtdIni[1] * SB5->B5_CONVDCL),0) 
					Else
						LI2->LI2_QTDEKG	:= Round((aQtdIni[1] / SB5->B5_CONVDCL),0) 
					EndIf
				Else					
					// A quantidade em KG devera ser extraida do campo de qtde da 2nd. Un. Medida
					LI2->LI2_QTDEKG	:= Round((IIf(aQtdIni[2] <= 0, aQtdIni[1], aQtdIni[2])),0)
				EndIf

				LI2->LI2_MODAL	:= "0"				// Modal
				LI2->LI2_VEICUL	:= "0000000"		// Veiculo (Embarcacao)
				LI2->LI2_TERCEI	:= "00000000000000"	// Codigo do Terceiro (Campo 12)
				LI2->LI2_MUNIC	:= "0000000" 		// Codigo do Municipio do Terceiro que foi identIficado no campo acima (12)
				LI2->LI2_ATIVEC	:= "00000" 			// Codigo da Atividade Economica do Agente economico identIficado no campo 12
				LI2->LI2_PAIS	:= "0000" 			// Codigo do Pais de importacao ou exportacao do produto
				LI2->LI2_LI		:= "0000000000"		// Numero da Licenca de Importacao
				LI2->LI2_DI		:= "0000000000"		// Numero da Declaracao de Importacao
				LI2->LI2_NF		:= "0000000"		// Numero da NF
				LI2->LI2_SERIE	:= "00"				// Codigo SIMP da Serie da NF
				LI2->LI2_DATAOP	:= "00000000"		// Data da emissao da NF
				LI2->LI2_SERVIC	:= "0" 				// Codigo do Servico Acordado (DUTOS)
				LI2->LI2_CFQP	:= "000"			// Codigo da Caracteristica Fisico-Quimica do Produto
				LI2->LI2_METAFE	:= "000"			// Codigo do Metodo de Afericao utilizado para afericao da Car. Fis-Quim.
				//LI2->LI2_UM_CFQ	:= "00"				// Codigo da Unidade de Medida da Carac. Fis-Quim. do Produto
				LI2->LI2_MODFRT	:= "00"				
				LI2->LI2_VALOR	:= "0000000000" 	// Valor da Caracteristica Fis-Quim. Expresso na un. medida acima
				LI2->LI2_PROOPE	:= "000000000"		// Codigo do produto quando Operacao de Transferencia ou Codigo da Operacao origem, quando operacao de devolucao
				LI2->LI2_MASSA	:= "0000000"		// Massa especIfica expressa em kg/m3 a 1 (uma) atmosfera
				LI2->LI2_RECGLP	:= "00"				// Codigo do Recipiente utilizado em operacoes com botijoes de GLP
  			    LI2->LI2_CHVNFE := "00000000000000000000000000000000000000000000" //Chave DANFE
  			    nQtdLI2:= LI2->LI2_QTDE
				MsUnlock()
			EndIf
	
			cObs	:= ""      
			DbSelectArea("SB9")
			DbSkip()
			IncProc("Processando Saldo Final")
		Enddo
		If nQtdLI2 <> nQtdSB9
			cObs := "Divergencia : Saldo de Fechamento : "+cvaltochar(nQtdSB9)+" Arquivo ANP = "+cvaltochar(nQtdLI2)
			ErroSb9()
		EndiF
	Else
		cObs := "Saldo atual(fechamento do mês) não localizado na data: "+DTOC(dDataFim)
		ErroSB9()
	EndIf
	
cFilAnt := cFilCtrl

Return()	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ProcSB6  ³ Autor ³ ITAMAR OLIVEIRA		³ Data ³ 01/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera arquivo TXT, com informacoes do i-SIMP para (ANP)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SB6                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Especifico³ Template Combustiveis i-SIMP                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcSB6()

Local aArea     := GetArea()
Local aAreaSM0  := SM0->(GetArea())
Local aOPEmT 	:= &(GetNewPar("MV_T_OPEMT", "{}"))
Local aOPDeT	:= &(GetNewPar("MV_T_OPDET", "{}"))      
Local aSaldo	:= {}
Local cTpCliFor	:= ""
Local cCliFor	:= ""
Local cLoja		:= ""
Local cProduto	:= ""
Local nTamCli	:= TamSx3("B6_CLIFOR")[1]
Local nTamLoja	:= TamSx3("B6_LOJA")[1]
Local nTamProd	:= TamSx3("B6_PRODUTO")[1]
Local cCodOper	:= ""
Local lCDCL1 	:= SB5->(Fieldpos("B5_CDCL1")) <> 0
Local lCONVDCL 	:= SB5->(Fieldpos("B5_CONVDCL")) <> 0
Local cInst2	:= "0000000"
Local cFilialDe := cFilDe
Local cFilialAte:= cFilAte
Local nX 		:= 1
Local nY		:= 1
Local cFilCtrl	:= cFilAnt
Local lGeraInst2  := SuperGetMV("MV_DCLINS2",.F.,.F.) 
Local lSlTerFPro  := SuperGetMV("MV_DCSTSPR",.F.,.F.) 
Local lexist		:=.F.
Local aAreaLI2	:= LI2->(GetArea())

// Verifica se o arquivo é compartilhado para rodar por filial
If Empty(xFilial("LI2"))
	cFilialDe := cFilAnt
	cFilialAte:= cFilAnt
EndIf
                   
dbSelectArea("SB5")
dbSelectArea("SB1")
dbSelectArea("SA1")
dbSelectArea("SA2")
dbSelectArea("SM0")   
SM0->(MsSeek(cEmpAnt+cFilialDe))

While SM0->(!Eof()) .And. SM0->M0_CODIGO == cEmpAnt .And. SM0->M0_CODFIL >= cFilialDe .And. SM0->M0_CODFIL <= cFilialAte
      
	// Troca a Filial
	cFilAnt := FWCodFil()
	cInst	:= GetNewPar("MV_T_INST", "")

	For nY := 1 to 4
	
		If nY == 1    			// EM Terceiro

			// Saldo Inicial em Terceiros
			aSaldo		:= SaldoTerc(MV_PAR05,MV_PAR10,"T",dDataIni-1,MV_PAR11,.T.,MV_PAR06,.T.)
			cCodOper	:= aOPEmT[1]
		ElseIf nY == 2

			// Saldo Final em Terceiros
			aSaldo 		:= SaldoTerc(MV_PAR05,MV_PAR10,"T",dDataFim,MV_PAR11,.T.,MV_PAR06,.T.)
			cCodOper	:= aOPEmT[2]
	    ElseIf nY == 3           // DE Terceiro

			// Saldo Inicial de Terceiros
			aSaldo		:= SaldoTerc(MV_PAR05,MV_PAR10,"D",dDataIni-1,MV_PAR11,.T.,MV_PAR06,.T.)
			cCodOper	:= aOPDeT[1]
		Else

			// Saldo Final de Terceiros	
			aSaldo 		:= SaldoTerc(MV_PAR05,MV_PAR10,"D",dDataFim,MV_PAR11,.T.,MV_PAR06,.T.)	
			cCodOper	:= aOPDeT[2]
	    EndIf
		
		If  aSaldo <> Nil .And. Len(aSaldo) > 0 .And. Len(aSaldo[1]) > 3
	        
			For nX := 1 to Len(aSaldo)  // Quebra por Produto/Cli-For 
		   		
				cTpCliFor 	:= Substr(aSaldo[nX][1], 1,1)          			//C= Cliente e F = Fornecedor
				cCliFor		:= Substr(aSaldo[nX][1], 2,nTamCli)
	 			cLoja		:= Substr(aSaldo[nX][1], 2+nTamCli,nTamLoja)
				cProduto	:= Substr(aSaldo[nX][1], 2+nTamCli+nTamLoja,nTamProd)
			
			    SB1->(MsSeek(xFilial("SB1")+cProduto ))
			    
			    If !Empty(SB1->B1_CODSIMP)
			
					If cTpCliFor == "F"
						// Instalacao 2 - Fornecedor
						If SA2->(DbSeek(xFilial("SA2")+cCliFor+cLoja))
							cTerceiro 	:= StrZero(Val(SA2->A2_CGC),14)
							cMunicTer 	:= StrZero(Val(SA2->A2_T_MUNSI),7)
							cAtividTer 	:= StrZero(Val(SA2->A2_T_ATVSI),5)
    
							If lGeraInst2
								cInst2 := StrZero(Val(SA2->A2_T_INST),7)
							Else
								cInst2 := "0000000"
							EndIf
						Else
							cTerceiro 	:= "00000000000000"
							cMunicTer 	:= "0000000"
							cAtividTer 	:= "00000"
							cInst2      := "0000000"
						EndIf
						
					Else
						// Instalacao 2 - Cliente
						If SA1->(DbSeek(xFilial("SA1")+cCliFor+cLoja))
							cTerceiro 	:= StrZero(Val(SA1->A1_CGC),14)
							cMunicTer 	:= StrZero(Val(SA1->A1_T_MUNSI),7)
							cAtividTer 	:= StrZero(Val(SA1->A1_T_ATVSI),5)
 
							If lGeraInst2
							   cInst2 := StrZero(Val(SA1->A1_T_INST),7)
							Else
								cInst2 := "0000000"
							Endif
						Else
							cInst2 := "0000000"
							cTerceiro 	:= "00000000000000"
							cMunicTer 	:= "0000000"
							cAtividTer 	:= "00000"
						EndIf
						
					EndIf

					cMassa := "0000000"
					lexist:=.F.
					areaLI2:=LI2->(GetArea ())
					LI2->(DbSetOrder(5))
					//LI2_FILIAL+LI2_ARI+LI2_MES+LI2_ANO+LI2_OPERAC+LI2_INST1+LI2_INST2+LI2_PRODUT+LI2_TERCEI
					If LI2->(DbSeek(cFilAnt+cCDSMP+MV_PAR01+MV_PAR02+cCodOper+StrZero(Val(cInst), 7)+StrZero(Val(cInst2), 7)+StrZero(Val(SB1->B1_CODSIMP), 9)+cTerceiro))
						RecLock("LI2",.F.)
						lexist:=.T.
					else						
						RecLock("LI2",.T.)
					EndIf
					LI2->LI2_FILIAL	:= cFilAnt 								// Filial
					LI2->LI2_ARI	:= cCDSMP 								// Codigo SIMP do ARI
					LI2->LI2_MES	:= MV_PAR01 							// Mes
					LI2->LI2_ANO	:= MV_PAR02 							// Ano
					LI2->LI2_OPERAC	:= cCodOper								// Operacao
					LI2->LI2_INST1	:= StrZero(Val(cInst), 7)				// Instalacao 1 (armazem)
					LI2->LI2_INST2	:= StrZero(Val(cInst2), 7)				// ?? Instalacao 2 (armazem)
					LI2->LI2_PRODUT	:= StrZero(Val(SB1->B1_CODSIMP), 9)  	// Codigo SIMP do Produto
					
					
					SB5->(MsSeek(xFilial("SB5")+SB1->B1_COD))
					If lexist
						If lCDCL1  	// Fator de conversão para a primeira unidade de medida
							If SB5->B5_TCDCL1 == "M"
								LI2->LI2_QTDE +=  Round((aSaldo[nX][2] * SB5->B5_CDCL1),0)
							Else
								LI2->LI2_QTDE +=  Round((aSaldo[nX][2] / SB5->B5_CDCL1),0)
							EndIf
						Else
							LI2->LI2_QTDE += Round((aSaldo[nX][2]),0)	// Qtde
						EndIf
						
						If lCONVDCL 	// Fator de conversão para a terceira unidade de medida
							If SB5->B5_TCONDCL == "M"
								LI2->LI2_QTDEKG	+= Round((aSaldo[nX][2] * SB5->B5_CONVDCL),0)
							Else
								LI2->LI2_QTDEKG	+= Round((aSaldo[nX][2] / SB5->B5_CONVDCL),0)
							EndIf
						Else
							// A quantidade em KG devera ser extraida do campo de qtde da 2nd. Un. Medida
							LI2->LI2_QTDEKG	+= Round((aSaldo[nX][2]),0)
						EndIf
					Else
						If lCDCL1  	// Fator de conversão para a primeira unidade de medida
							If SB5->B5_TCDCL1 == "M"
								LI2->LI2_QTDE :=  Round((aSaldo[nX][2] * SB5->B5_CDCL1),0)
							Else
								LI2->LI2_QTDE :=  Round((aSaldo[nX][2] / SB5->B5_CDCL1),0)
							EndIf
						Else
							LI2->LI2_QTDE := Round((aSaldo[nX][2]),0)	// Qtde
						EndIf
						
						If lCONVDCL 	// Fator de conversão para a terceira unidade de medida
							If SB5->B5_TCONDCL == "M"
								LI2->LI2_QTDEKG	:= Round((aSaldo[nX][2] * SB5->B5_CONVDCL),0)
							Else
								LI2->LI2_QTDEKG	:= Round((aSaldo[nX][2] / SB5->B5_CONVDCL),0)
							EndIf
						Else
							// A quantidade em KG devera ser extraida do campo de qtde da 2nd. Un. Medida
							LI2->LI2_QTDEKG	:= Round((aSaldo[nX][2]),0)
						EndIf
					EndIf			
					LI2->LI2_MODAL	:= "0"				// Modal
					LI2->LI2_VEICUL	:= "0000000"		// Veiculo (Embarcacao)
					LI2->LI2_TERCEI	:= cTerceiro   	    // Codigo do Terceiro (Campo 12) CNPJ
					LI2->LI2_MUNIC	:= cMunicTer 		// Codigo do Municipio do Terceiro que foi identIficado no campo acima (12)
					LI2->LI2_ATIVEC	:= cAtividTer		// Codigo da Atividade Economica do Agente economico identIficado no campo 12
					LI2->LI2_PAIS	:= "0000" 			// Codigo do Pais de importacao ou exportacao do produto
					LI2->LI2_LI		:= "0000000000"		// Numero da Licenca de Importacao
					LI2->LI2_DI		:= "0000000000"		// Numero da Declaracao de Importacao
					LI2->LI2_NF		:= "0000000"		// Numero da NF
					LI2->LI2_SERIE	:= "00"				// Codigo SIMP da Serie da NF
					LI2->LI2_DATAOP	:= "00000000"		// Data da emissao da NF
					LI2->LI2_SERVIC	:= "0" 				// Codigo do Servico Acordado (DUTOS)
					LI2->LI2_CFQP	:= "000"		 	// Codigo da Caracteristica Fisico-Quimica do Produto
					LI2->LI2_METAFE	:= "000"			// Codigo do Metodo de Afericao utilizado para afericao da Car. Fis-Quim.
					//LI2->LI2_UM_CFQ	:= "00"				// Codigo da Unidade de Medida da Carac. Fis-Quim. do Produto
					LI2->LI2_MODFRT	:= "00"				
					LI2->LI2_VALOR	:= "0000000000" 	// Valor da Caracteristica Fis-Quim. Expresso na un. medida acima
					LI2->LI2_PROOPE	:= "000000000"		// Codigo do produto quando Operacao de Transferencia ou Codigo da Operacao origem, quando operacao de devolucao
					LI2->LI2_MASSA	:= cMassa			// Massa espeficia do produto expressa em kg/m3 a 1 (uma) atmosfera
					LI2->LI2_RECGLP	:= "00"				// Codigo do Recipiente utilizado em operacoes com botijoes de GLP
					LI2->LI2_CHVNFE := "00000000000000000000000000000000000000000000" //Chave DANFE
					MsUnlock() 
					
					LI2->(DbSetOrder(2))
					If lSlTerFPro
						If nY == 1
							nQTdeSP   := LI2->LI2_QTDE          // armazena saldo inicial terceiros para agregar no saldo inicial proprio. 
							nQtdeKgSP := LI2->LI2_QTDEKG
							If LI2->(DbSeek(LI2->LI2_FILIAL+MV_PAR01+MV_PAR02+aOperInt[1]+StrZero(Val(SB1->B1_CODSIMP), 9)))							
								RecLock("LI2",.F.)
								LI2->LI2_QTDE   += nQTdeSP
								LI2->LI2_QTDEKG	+= nQtdeKgSP
								MsUnlock()
							EndIf
						EndIf					 
						If nY == 2
							nQTdeSP   := LI2->LI2_QTDE          // armazena saldo final terceiros para agregar no saldo final proprio. 
							nQtdeKgSP := LI2->LI2_QTDEKG
							If LI2->(DbSeek(LI2->LI2_FILIAL+MV_PAR01+MV_PAR02+aOperInt[2]+StrZero(Val(SB1->B1_CODSIMP), 9)))
								RecLock("LI2",.F.)
								LI2->LI2_QTDE   += nQTdeSP
								LI2->LI2_QTDEKG	+= nQtdeKgSP
							Else
								RecLock("LI2",.T.)
								LI2->LI2_FILIAL	:= cFilAnt 								// Filial
								LI2->LI2_ARI	:= cCDSMP 										// Codigo SIMP do ARI
								LI2->LI2_MES	:= MV_PAR01 									// Mes
								LI2->LI2_ANO	:= MV_PAR02 									// Ano
								LI2->LI2_PRODUT	:= StrZero(Val(SB1->B1_CODSIMP), 9)  	// Codigo SIMP do Produto
								LI2->LI2_OPERAC	:= aOperInt[2] 							// Operacao								
								LI2->LI2_QTDE   	+= nQTdeSP
								LI2->LI2_QTDEKG	+= nQtdeKgSP		
								LI2->LI2_INST1	:= StrZero(Val(cInst), 7)				// Instalacao 1 (armazem)
								LI2->LI2_INST2	:= "0000000"			// ?? Instalacao 2 (armazem)
								LI2->LI2_MODAL	:= "0"				// Modal
								LI2->LI2_VEICUL	:= "0000000"		// Veiculo (Embarcacao)
								LI2->LI2_TERCEI	:= "00000000000000"   	    // Codigo do Terceiro (Campo 12) CNPJ
								LI2->LI2_MUNIC	:= "0000000" 		// Codigo do Municipio do Terceiro que foi identIficado no campo acima (12)
								LI2->LI2_ATIVEC	:= "00000"		// Codigo da Atividade Economica do Agente economico identIficado no campo 12
								LI2->LI2_PAIS	:= "0000" 			// Codigo do Pais de importacao ou exportacao do produto
								LI2->LI2_LI		:= "0000000000"		// Numero da Licenca de Importacao
								LI2->LI2_DI		:= "0000000000"		// Numero da Declaracao de Importacao
								LI2->LI2_NF		:= "0000000"		// Numero da NF
								LI2->LI2_SERIE	:= "00"				// Codigo SIMP da Serie da NF
								LI2->LI2_DATAOP	:= "00000000"		// Data da emissao da NF
								LI2->LI2_SERVIC	:= "0" 				// Codigo do Servico Acordado (DUTOS)
								LI2->LI2_CFQP	:= "000"		 	// Codigo da Caracteristica Fisico-Quimica do Produto
								LI2->LI2_METAFE	:= "000"			// Codigo do Metodo de Afericao utilizado para afericao da Car. Fis-Quim.
								//LI2->LI2_UM_CFQ	:= "00"				// Codigo da Unidade de Medida da Carac. Fis-Quim. do Produto
								LI2->LI2_MODFRT	:= "00"				
								LI2->LI2_VALOR	:= "0000000000" 	// Valor da Caracteristica Fis-Quim. Expresso na un. medida acima
								LI2->LI2_PROOPE	:= "000000000"		// Codigo do produto quando Operacao de Transferencia ou Codigo da Operacao origem, quando operacao de devolucao
								LI2->LI2_MASSA	:= cMassa			// Massa espeficia do produto expressa em kg/m3 a 1 (uma) atmosfera
								LI2->LI2_RECGLP	:= "00"				// Codigo do Recipiente utilizado em operacoes com botijoes de GLP
								LI2->LI2_CHVNFE := "00000000000000000000000000000000000000000000" //Chave DANFE
							EndIf		
							MsUnlock()				
						EndIf
					EndIf	
					RestArea(aAreaLI2)
              EndIf
			Next nX
	    EndIf
	Next nY
	IncProc("Processando Saldo em/de Poder de Terceiros")
	SM0->(DbSkip())
EndDo

RestArea(aAreaSM0)
cFilAnt := FWCodFil()
RestArea(aArea)

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ProcTot  ³ Autor ³ ITAMAR OLIVEIRA		³ Data ³ 01/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera arquivo TXT, com informacoes do i-SIMP para (ANP)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ LI2                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³EspecIfico³ Template Combustiveis i-SIMP                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcTot()

Local aArea     := GetArea()
Local aAreaSM0  := SM0->(GetArea())
Local aSubTot   := {}
Local aTotal    := {}
Local cIdent    := ""
Local nNext     := 0
Local nPosicao 	:= 0
Local cFilialDe := cFilDe
Local cFilialAte:= cFilAte

// Verifica se o arquivo é compartilhado para rodar por filial
If Empty(xFilial("LI2"))
	cFilialDe := cFilAnt
	cFilialAte:= cFilAnt
EndIf

dbSelectArea("SM0")
MsSeek(cEmpAnt+cFilialDe)
While !Eof() .And. SM0->M0_CODIGO == cEmpAnt .And.;
					SM0->M0_CODFIL >= cFilialDe .And.;
					SM0->M0_CODFIL <= cFilialAte 

 	// Troca a Filial
	cFilAnt := SM0->M0_CODFIL
	cInst	:= GetNewPar("MV_T_INST", "")
	cIdent  := ""
	aSubTot := {}
	aTotal  := {}
		
	// Calcular totalizadores por operacao 	
	DbSelectArea("LI2")
	DbSetOrder(2)
	LI2->(DbSeek(xFilial("LI2")+MV_PAR01+MV_PAR02))
	While !Eof() .And. LI2->LI2_FILIAL == xFilial("LI2") .And.;
		LI2->LI2_MES == MV_PAR01 .And.;
		LI2->LI2_ANO == MV_PAR02
		
		If (Empty(cIdent) .Or. Empty(LI2->LI2_IDENT) .Or. cIdent <> LI2->LI2_IDENT) .And. SubStr(LI2->LI2_OPERAC,5,3) <> "998"
		
			// Verifica se existe a operacao totalizadora cadastrada
			DbSelectArea("LJ1")
			DbSetOrder(1)
			If LJ1->(DbSeek(xFilial("LJ1")+Left(LI2->LI2_OPERAC,4)+"998"))
				nPosicao := aScan(aSubTot,{|x| x[1] == LI2->LI2_PRODUT .And. x[2] == Left(LI2->LI2_OPERAC,4) })
				If nPosicao == 0
					aadd(aSubTot,{LI2->LI2_PRODUT,;
									Left(LI2->LI2_OPERAC,4),;
									0,;
									0,;
									"0"})
					nPosicao := Len(aSubTot)
				EndIf
				aSubTot[nPosicao][3] += LI2->LI2_QTDE
				aSubTot[nPosicao][4] += LI2->LI2_QTDEKG
				aSubTot[nPosicao][5] := StrZero(Val(aSubTot[nPosicao][5]) + Val(LI2->LI2_MASSA),7)
	
				nPosicao := aScan(aTotal,{|x| x[1] == LJ1->LJ1_CLASSE .And. x[2] == LI2->LI2_PRODUT })
				If nPosicao == 0
					aadd(aTotal,{ LJ1->LJ1_CLASSE,;
									LI2->LI2_PRODUT,;
									0,;
									0,;
									"0"})
					nPosicao := Len(aTotal)
				EndIf
				aTotal[nPosicao][3] += LI2->LI2_QTDE
				aTotal[nPosicao][4] += LI2->LI2_QTDEKG
				aTotal[nPosicao][5] := StrZero(Val(aTotal[nPosicao][5]) + Val(LI2->LI2_MASSA),7)
			EndIf
		EndIf
		
		cIdent := LI2->LI2_IDENT
			
		DbSelectArea('LI2')
		DbSkip()  
	EndDo
		
	For nPosicao := 1 To Len(aSubTot)
		RecLock("LI2",.T.)
		LI2->LI2_FILIAL	:= xFilial("LI2")
		LI2->LI2_ARI	:= cCDSMP 					// Codigo SIMP do ARI
		LI2->LI2_MES	:= MV_PAR01 				// Mes
		LI2->LI2_ANO	:= MV_PAR02 				// Ano
		LI2->LI2_OPERAC	:= aSubTot[nPosicao][2] + "998"
		LI2->LI2_INST1	:= cInst					// Instalacao 1 (armazem)
		LI2->LI2_INST2	:= "0000000"				// Instalacao 2 (armazem)
		LI2->LI2_PRODUT	:= aSubTot[nPosicao][1]		// Codigo SIMP do Produto
		LI2->LI2_QTDE	:= aSubTot[nPosicao][3]		// Qtde
		LI2->LI2_QTDEKG	:= aSubTot[nPosicao][4]		// Qtde em KM - Fazer funcao para converter UM
		LI2->LI2_MODAL	:= "0"						// Modal
		LI2->LI2_VEICUL	:= "0000000"				// Veiculo (Embarcacao)
		LI2->LI2_TERCEI	:= "00000000000000"			// Codigo do Terceiro (Campo 12)
		LI2->LI2_MUNIC	:= "0000000" 				// Codigo do Municipio do Terceiro que foi identIficado no campo acima (12)
		LI2->LI2_ATIVEC	:= "00000" 					// Codigo da Atividade Economica do Agente economico identIficado no campo 12
		LI2->LI2_PAIS	:= "0000" 					// Codigo do Pais de importacao ou exportacao do produto
		LI2->LI2_LI		:= "0000000000"				// Numero da Licenca de Importacao
		LI2->LI2_DI		:= "0000000000"				// Numero da Declaracao de Importacao
		LI2->LI2_NF		:= "0000000"				// Numero da NF
		LI2->LI2_SERIE	:= "00"						// Codigo SIMP da Serie da NF
		LI2->LI2_DATAOP	:= "00000000"				// Data da emissao da NF
		LI2->LI2_SERVIC	:= "0" 						// Codigo do Servico Acordado (DUTOS)
		LI2->LI2_CFQP	:= "000"		 			// Codigo da Caracteristica Fisico-Quimica do Produto
		LI2->LI2_METAFE	:= "000"					// Codigo do Metodo de Afericao utilizado para afericao da Car. Fis-Quim.
		//LI2->LI2_UM_CFQ	:= "00"						// Codigo da Unidade de Medida da Carac. Fis-Quim. do Produto
		LI2->LI2_MODFRT	:= "00"
		LI2->LI2_VALOR	:= "0000000000" 			// Valor da Caracteristica Fis-Quim. Expresso na un. medida acima
		LI2->LI2_PROOPE	:= "000000000"				// Codigo do produto quando Operacao de Transferencia ou Codigo da Operacao origem, quando operacao de devolucao

        LI2->LI2_MASSA  := "0000000"
		LI2->LI2_RECGLP	:= "00"						// Codigo do Recipiente utilizado em operacoes com botijoes de GLP
		LI2->LI2_CHVNFE := "00000000000000000000000000000000000000000000" //Chave DANFE
		MsUnlock()
	Next nPosicao

	For nPosicao := 1 To Len(aTotal)
		RecLock("LI2",.T.)
		LI2->LI2_FILIAL	:= xFilial("LI2")
		LI2->LI2_ARI	:= cCDSMP 					// Codigo SIMP do ARI
		LI2->LI2_MES	:= MV_PAR01 				// Mes
		LI2->LI2_ANO	:= MV_PAR02 				// Ano
		LI2->LI2_OPERAC	:= IIF(aTotal[nPosicao][1]=="1",GetMv("MV_T_OPENT"),GetMv("MV_T_OPSAI"))
		LI2->LI2_INST1	:= cInst					// Instalacao 1 (armazem)
		LI2->LI2_INST2	:= "0000000"				// Instalacao 2 (armazem)
		LI2->LI2_PRODUT	:= aTotal[nPosicao][2]		// Codigo SIMP do Produto
		LI2->LI2_QTDE	:= aTotal[nPosicao][3]		// Qtde
		LI2->LI2_QTDEKG	:= aTotal[nPosicao][4]		// Qtde em KM - Fazer funcao para converter UM
		LI2->LI2_MODAL	:= "0"						// Modal
		LI2->LI2_VEICUL	:= "0000000"				// Veiculo (Embarcacao)
		LI2->LI2_TERCEI	:= "00000000000000"			// Codigo do Terceiro (Campo 12)
		LI2->LI2_MUNIC	:= "0000000" 				// Codigo do Municipio do Terceiro que foi identIficado no campo acima (12)
		LI2->LI2_ATIVEC	:= "00000" 					// Codigo da Atividade Economica do Agente economico identIficado no campo 12
		LI2->LI2_PAIS	:= "0000" 					// Codigo do Pais de importacao ou exportacao do produto
		LI2->LI2_LI		:= "0000000000"				// Numero da Licenca de Importacao
		LI2->LI2_DI		:= "0000000000"				// Numero da Declaracao de Importacao
		LI2->LI2_NF		:= "0000000"				// Numero da NF
		LI2->LI2_SERIE	:= "00"						// Codigo SIMP da Serie da NF
		LI2->LI2_DATAOP	:= "00000000"				// Data da emissao da NF
		LI2->LI2_SERVIC	:= "0" 						// Codigo do Servico Acordado (DUTOS)
		LI2->LI2_CFQP	:= "000"		 			// Codigo da Caracteristica Fisico-Quimica do Produto
		LI2->LI2_METAFE	:= "000"					// Codigo do Metodo de Afericao utilizado para afericao da Car. Fis-Quim.
		//LI2->LI2_UM_CFQ	:= "00"						// Codigo da Unidade de Medida da Carac. Fis-Quim. do Produto
		LI2->LI2_MODFRT	:= "00"	
		LI2->LI2_VALOR	:= "0000000000" 			// Valor da Caracteristica Fis-Quim. Expresso na un. medida acima
		LI2->LI2_PROOPE	:= "000000000"				// Codigo do produto quando Operacao de Transferencia ou Codigo da Operacao origem, quando operacao de devolucao

        LI2->LI2_MASSA  := "0000000"
		LI2->LI2_RECGLP	:= "00"						// Codigo do Recipiente utilizado em operacoes com botijoes de GLP
    	LI2->LI2_CHVNFE := "00000000000000000000000000000000000000000000" //Chave DANFE
		MsUnlock()
	Next nPosicao	
	
	DbSelectArea('SM0')
	DbSkip() 
EndDo
RestArea(aAreaSM0)
cFilAnt := SM0->M0_CODFIL
RestArea(aArea)

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ RptDetail³ Autor ³ ITAMAR OLIVEIRA		³ Data ³ 01/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime relatorio com informacoes do i-SIMP para (ANP)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SB9,SD1,SD2,SD3,SB6                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±             
±±³EspecIfico³ Template Combustiveis i-SIMP                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RptDetail()

If MV_PAR04 == 1
	Cabec1:= "Documento               Data         Doc    Serie   Oper.SIMP  Cod.Prod.          Obs."
//	Cabec1:= "Documento               Data         Doc    Serie   Oper.SIMP  Tipo Cli/For  Tipo Cod.Orig/Dest    Orig/Dest  Cod.Ativ.  Cod.Prod.          Obs."
			//Documento               Data         Doc    Serie   Oper.SMP  Tp.Cli. Orig/Dest  Cod.Ativ.  Cod.Prod.       Obs."
	Cabec2:=""
	DbSelectArea("TMP")
	DbGoTop()
	li:=60
	SetRegua(RecCount())
	While ! Eof()
		IncRegua()
		If li > 55
			li :=1
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
			LI:=li+1
		EndIf
		@ LI,00 psay Substr(TMP->TIPO,1,20)
		@ LI,23 psay DTOC(TMP->DATA1)
		@ LI,36 psay TMP->DOC
		@ LI,45 psay TMP->SERIE
		@ LI,54 psay TMP->OPERAC
		@ LI,63 psay TMP->COD
		@ LI,77 psay TMP->OBS
		//Documento               Data         Doc    Serie   Oper.SMP  Tipo Cli/For  Tipo Cod.Orig/Dest    Orig/Dest  Cod.Ativ.  Cod.Prod.       Obs."
		//XXXXXXXXXXXXXXXXXXXX  99/99/99     XXXXXX   XXX      9999     XXXXXXXXXX    XXXXXXXXXXXXXXXXXXXXX   XXXXXXX      XXXX    XXXXXXXXXXXXXXX  X
		//                      23            36       45       54      63            77                      101          114     122              139
		LI:=LI+1
		DbSkip()
	Enddo
	Roda(0," ",Tamanho)
	Set device to Screen
	If aReturn[5] == 1    // Se Saida para disco, ativa SPOOL
		Set Printer to
		Commit
		Ourspool(wnrel)
	EndIf
	Ms_Flush()
EndIf

DbSelectArea("TMP")
DbCloseArea()
Ferase(cArqTMP+OrdBagExt())
Ferase(cArqTMP+".DBF")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ErroSB9  ³ Autor ³ ITAMAR OLIVEIRA		³ Data ³ 01/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Erro da tabela SB9 - Saldos Inicial e/ou Final             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SB9                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³EspecIfico³ Template Combustiveis i-SIMP                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ErroSB9()

DbSelectArea("TMP")
RecLock("TMP",.T.)
TMP->TIPO    	:= "SALDO INICIAL/FINAL"
If ! Eof()
	TMP->DATA1  := SB9->B9_DATA
	TMP->COD    := SB9->B9_COD
EndIf
TMP->OBS     	:= cObs
MsUnlock()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ErroSD1  ³ Autor ³ ITAMAR OLIVEIRA		³ Data ³ 01/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Erro da tabela SD1 - Nota Fiscal de Entrada                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SD1                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³EspecIfico³ Template Combustiveis i-SIMP                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ErroSD1()

DbSelectArea("TMP")
RecLock("TMP",.T.)
TMP->TIPO    := "NOTA DE ENTRADA"
TMP->DATA1   := SD1->D1_DTDIGIT
TMP->COD     := SD1->D1_COD
TMP->DOC     := SD1->D1_DOC
TMP->SERIE   := SD1->D1_SERIE
TMP->OPERAC  := SF4->F4_T_OPSIM
TMP->OBS     := cObs
MsUnlock()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ErroSD2  ³ Autor ³ ITAMAR OLIVEIRA		³ Data ³ 01/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Erro da tabela SD2 - Nota Fiscal de Saida                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SD2                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³EspecIfico³ Template Combustiveis i-SIMP                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ErroSD2()

DbSelectArea("TMP")
RecLock("TMP",.T.)
TMP->TIPO    := "NOTA DE SAIDA"
TMP->DATA1   := SD2->D2_EMISSAO
TMP->COD     := SD2->D2_COD
TMP->DOC     := SD2->D2_DOC
TMP->SERIE   := SD2->D2_SERIE
TMP->OPERAC  := SF4->F4_T_OPSIM
TMP->OBS     := cObs
MsUnlock()

Return               

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ErroSD3  ³ Autor ³ ITAMAR OLIVEIRA		³ Data ³ 01/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Erro da tabela SD3 - Movimentação Interna                  ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SD3                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³EspecIfico³ Template Combustiveis i-SIMP                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ErroSD3()

DBSelectArea("TMP")
RecLock("TMP",.T.)
TMP->TIPO    :=	" MOVIMENTO INTERNO "
TMP->DATA1   := SD3->D3_EMISSAO
TMP->COD     := SD3->D3_COD
TMP->OPERAC  := SF5->F5_T_OPSIM
TMP->OBS     := cObs
MsUnlock()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ValidaSIMP³ Autor ³ ITAMAR OLIVEIRA		³ Data ³ 01/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Validacao das obrigatoriedades do SIMP                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³EspecIfico³ Template Combustiveis i-SIMP                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function ValidaSIMP()

Local lValida 	:= .T.
Local cMensagem := ""
Local cCodSimp	:= GetMv("MV_T_CSIMP")
Local cOpEnt	:= GetMv("MV_T_OPENT") 
Local cOpSai	:= GetMv("MV_T_OPSAI")    
Local cOpAcS	:= GetMv("MV_T_ACSOB")
Local cOpAcP	:= GetMv("MV_T_ACPER")
Local aOPEmT 	:= &(GetNewPar("MV_T_OPEMT", "{}"))
Local aOPDeT	:= &(GetNewPar("MV_T_OPDET", "{}"))      

	DbSelectArea("SX5")
	DbSetOrder(1) //Tabela + Chave
	If !DbSeek(xFilial()+"00"+"IB")	
		RecLock("SX5", .T.)
		SX5->X5_FILIAL	:=	xFilial()
		SX5->X5_TABELA	:=  "00"
		SX5->X5_CHAVE	:=	"IB"
		SX5->X5_DESCRI	:=  "Operacoes SIMP para movimentacoes Interna"
		SX5->X5_DESCSPA :=  "Operacoes SIMP para movimentacoes Interna"
		SX5->X5_DESCENG :=  "Operacoes SIMP para movimentacoes Interna"
		MsUnlock()
		lValida := .F.
		cMensagem := "É necessario preecher os codigos de movimentacoes Internas na "
		cMensagem += "Tabela IB. Por favor contate o administrador do sistema"
		Alert(cMensagem)
	EndIf
	
	If DbSeek(xFilial()+"IB"+"SB9ISI")	
		AADD(aOperInt, Substr(X5DESCRI(), 1, 7))
	Else
		RecLock("SX5", .T.)
		SX5->X5_FILIAL	:=	xFilial()
		SX5->X5_TABELA	:=  "IB"
		SX5->X5_CHAVE	:=	"SB9ISI"
		SX5->X5_DESCRI	:=  "        / Cod. Operacao Saldos Iniciais SIMP"
		SX5->X5_DESCSPA :=  "        / Cod. Operacao Saldos Iniciais SIMP"
		SX5->X5_DESCENG :=  "        / Cod. Operacao Saldos Iniciais SIMP"
		MsUnlock()
	 	If lValida
	 		cMensagem := "É necessario o preenchimento do codigo de operacao "
	 		cMensagem += "para Saldos Iniciais na Tabela IB. Por favor, "
	 		cMensagem += "contate o Administrador do Sistema"
	 		Alert(cMensagem)
			lValida := .F.		 		
	 	EndIf	
	EndIf
	
	If DbSeek(xFilial()+"IB"+"SB9ISF")	      
		AADD(aOperInt, Substr(X5DESCRI(), 1, 7))
	Else
		RecLock("SX5", .T.)
		SX5->X5_FILIAL	:=	xFilial()
		SX5->X5_TABELA	:=  "IB"
		SX5->X5_CHAVE	:=	"SB9ISF"
		SX5->X5_DESCRI	:=  "        / Cod. Operacao Saldos Finais SIMP"
		SX5->X5_DESCSPA :=  "        / Cod. Operacao Saldos Finais SIMP"
		SX5->X5_DESCENG :=  "        / Cod. Operacao Saldos Finais SIMP"
		MsUnlock()
	 	If lValida
	 		cMensagem := "É necessario o preenchimento do codigo de operacao "
	 		cMensagem += "para Saldos Finais na Tabela IB. Por favor, "
	 		cMensagem += "contate o Administrador do Sistema"
	 		Alert(cMensagem)
			lValida := .F.		 		
	 	EndIf	
	EndIf

	If DbSeek(xFilial()+"IB"+"SB6ETS")	
		AADD(aOperInt, Substr(X5DESCRI(), 1, 7))
	Else
		RecLock("SX5", .T.)
		SX5->X5_FILIAL	:=	xFilial()
		SX5->X5_TABELA	:=  "IB"
		SX5->X5_CHAVE	:=	"SB6ETS"
		SX5->X5_DESCRI	:=  "        / Cod. Operacao estoque em terceiros"
		SX5->X5_DESCSPA :=  "        / Cod. Operacao estoque em terceiros"
		SX5->X5_DESCENG :=  "        / Cod. Operacao estoque em terceiros"
		MsUnlock()
	 	If lValida
	 		cMensagem := "É necessario o preenchimento do codigo de operacao "
	 		cMensagem += "para Estoque em Terceiros na Tabela IB. Por favor, "
	 		cMensagem += "contate o Administrador do Sistema"
	 		Alert(cMensagem)
			lValida := .F.		 		
	 	EndIf	
	EndIf
	 
 	If DbSeek(xFilial()+"IB"+"SB6DTS")	
		AADD(aOperInt, Substr(X5DESCRI(), 1, 7))
	Else
		RecLock("SX5", .T.)
		SX5->X5_FILIAL	:=	xFilial()
		SX5->X5_TABELA	:=  "IB"
		SX5->X5_CHAVE	:=	"SB6DTS"
		SX5->X5_DESCRI	:=  "        / Cod. Operacao estoque de terceiros"
		SX5->X5_DESCSPA :=  "        / Cod. Operacao estoque de terceiros"
		SX5->X5_DESCENG :=  "        / Cod. Operacao estoque de terceiros"
		MsUnlock()
	 	If lValida
	 		cMensagem := "É necessario o preenchimento do codigo de operacao "
	 		cMensagem += "para Estoque de Terceiros na Tabela IB. Por favor, "
	 		cMensagem += "contate o Administrador do Sistema"
	 		Alert(cMensagem)
			lValida := .F.		 		
	 	EndIf	
	EndIf

	
	If lValida
		cMensagem := "É necessario o preenchimento do codigo de operacoes na Tabela "
		cMensagem += "IB (SX5) para as seguIntes operacoes: "

		If Alltrim(aOperInt[1]) == ""
			cMensagem += "Saldos Iniciais (SB9ISI)"
			lValida := .F.
		EndIf
		
		If Alltrim(aOperInt[2]) == ""                        
			If Right(cMensagem, 1) == ")"
				cMensagem += ", Saldos Finais (SB9ISF)"
			Else
				cMensagem += "Saldos Finais (SB9ISF)"
			EndIf
			lValida := .F.
		EndIf
		
		If Alltrim(aOperInt[3]) == ""
			If Right(cMensagem, 1) == ")"
				cMensagem += ", Estoque em Terceiros (SB6ETS)"
			Else
				cMensagem += "Estoque em Terceiros (SB6ETS)"
			EndIf
			lValida := .F.
		EndIf
		
		If Alltrim(aOperInt[4]) == ""      
			If Right(cMensagem, 1) == ")"
				cMensagem += ", Estoque de Terceiros (SB6DTS)"
			Else
				cMensagem += "Estoque de Terceiros (SB6DTS)"
			EndIf
			lValida := .F.
		EndIf

		If lValida == .F.
    		Alert(cMensagem)
		EndIf
	EndIf
	
	If 	Alltrim(cCodSimp) == "" .Or. Alltrim(cOpEnt) == "" .Or. Alltrim(cOpSai) == "" .Or.;
		Alltrim(cOpAcS) == "" .Or. Alltrim(cOpAcP) == "" .Or. Len(aOPEmT) == 0 .Or. Len(aOPDeT) == 0
		cMensagem := "Os seguintes parametros devem estar corretamente preenchidos: "
		cMensagem += "MV_T_OPENT (Operacao SIMP totalizadora de entrada), "
		cMensagem += "MV_T_OPSAI (Operacao SIMP totalizadora de saida), "
		cMensagem += "MV_T_CSIMP (Codigo SIMP do ARI), "
		cMensagem += "MV_T_ACSOB (Operacao SIMP Sobras), "
		cMensagem += "MV_T_ACPER (Operacao SIMP Perdas), "
		cMensagem += "MV_T_OPEMT (Operacao SIMP de produtos Em terceiros (Inicial e Final)), "
		cMensagem += "MV_T_OPDET (Operacao SIMP de produtos De terceiros (Inicial e Final))"			
		
		Alert(cMensagem)
		lValida:=.F.
	EndIf

Return lValida


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ CalcFim  ³ Autor ³ Materiais     		³ Data ³ 03/2016  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Calcula saldo final para o produto                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³EspecIfico³ Template Combustiveis i-SIMP                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CalcFim(cProduto)

Local aAreaLI2	:= LI2->(GetArea())
Local cOpTTEnt	:= GetMv("MV_T_OPENT")
Local cOpTTSai	:= GetMv("MV_T_OPSAI")
Local nQtFim	:= 0
Local nQtFim2UM	:= 0

//"LI2_FILIAL+LI2_MES+LI2_ANO+LI2_OPERAC+LI2_PRODUT"
DbSelectArea("LI2")
DbSetOrder(2)

// Saldo Inicial
If LI2->(DbSeek(SB9->B9_FILIAL+MV_PAR01+MV_PAR02+aOperInt[1]+StrZero(val(cProduto), 9)))
	nQtFim		+= LI2->LI2_QTDE
	nQtFim2UM	+= LI2->LI2_QTDEKG
EndIf

// Total de Entradas
If LI2->(DbSeek(SB9->B9_FILIAL+MV_PAR01+MV_PAR02+cOpTTEnt+StrZero(val(cProduto), 9)))
	nQtFim		+= LI2->LI2_QTDE
	nQtFim2UM	+= LI2->LI2_QTDEKG
EndIf

// Total de Saidas
If LI2->(DbSeek(SB9->B9_FILIAL+MV_PAR01+MV_PAR02+cOpTTSai+StrZero(val(cProduto), 9)))
	nQtFim		-= LI2->LI2_QTDE
	nQtFim2UM	-= LI2->LI2_QTDEKG
EndIf

RestArea(aAreaLI2)

Return {nQtFim,nQtFim2UM}


//----------------------------------------------------------
/*/{Protheus.doc} AjustaSIX()
Cria indice LI2 para agrupamento de operações
/*/
//----------------------------------------------------------
Static Function AjustaSIX()
Local aArea	:= GetArea()

DbSelectArea("SIX")
DbSetOrder(1)

If !(MsSeek("LI25")) 
		RecLock("SIX",.T.)
		SIX->INDICE	    := "LI2"
		SIX->ORDEM		:= "5"
		SIX->CHAVE		:= "LI2_FILIAL+LI2_ARI+LI2_MES+LI2_ANO+LI2_OPERAC+LI2_INST1+LI2_INST2+LI2_PRODUT+LI2_TERCEI"
		SIX->DESCRICAO  := "Fil + ARI + Mes + Ano + Operac + Inst1 + Inst2 + prod+Terc"
		SIX->DESCSPA	:= "Fil + ARI + Mes + Ano + Operac + Inst1 + Inst2 + prod+Terc"
		SIX->DESCENG	:= "Fil + ARI + Mes + Ano + Operac + Inst1 + Inst2 + prod+Terc"
		SIX->PROPRI	    := "S"
		SIX->F3		    := ""
		SIX->NICKNAME	:= ""
		SIX->SHOWPESQ	:= "S"
		SIX->(MsUnlock())
EndIf

RestArea( aArea )

Return

// AjustaSx3

Static Function AjustaSX3()

DbSelectARea("SX3")
DbSetOrder(2)

	  
If SX3->(!MsSeek("B1_X_DISCO"))
		RecLock('SX3', .T.)
		SX3->X3_ARQUIVO := 'SB1'
		SX3->X3_ORDEM   := 'S1'
		SX3->X3_CAMPO   := 'B1_X_DISCO'
		SX3->X3_TIPO    := 'C'
		SX3->X3_TAMANHO := 1
		SX3->X3_DECIMAL := 0
		SX3->X3_TITULO  := 'Disp.Coleta'
		SX3->X3_DESCRIC := 'Produto Dispensa Coleta'
		SX3->X3_PICTURE := '@!'
		SX3->X3_USADO   := '€€€€€€€€€€€€€€ '
		SX3->X3_RELACAO := "N"
		SX3->X3_CBOX	  := "S=Sim;N=Nao"
		SX3->X3_NIVEL   := 0
		SX3->X3_RESERV  := 'þÀ'
		SX3->X3_VISUAL  := 'A'
		SX3->X3_CONTEXT := 'R'
		SX3->X3_PROPRI  := 'S'
		MsUnLock()    
	    X31UpdTable ("SB1")
EndIf 

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} SimpFrete
Recebe o tipo de frete dos campos F1_TPFRETE e F2_TPFRETE
e retorna conforme conforme ISIMP

10 - Por conta do emitente (CIF) 
11 - Por conta do destinatário/remetente (FOB)
12 - Por conta de terceiros 
19 - Sem frete.

@author Alexandre Gimenez 
@since 30/03/2017
@version 12.1.7 /*/
//-------------------------------------------------------------------
Static Function SimpFrete(cTipo)
Local cRet := "" 

Do Case
	Case cTipo == "C" // CIF
		cRet := "10"	
	Case cTipo == "F" // FOB
		cRet := "11"	
	Case cTipo == "T" //Terceiros
		cRet := "12"
	Case cTipo == "S" //Sem Frete
		cRet := "19"
	OtherWise 
		cRet := "00"	
End Case

Return cRet
