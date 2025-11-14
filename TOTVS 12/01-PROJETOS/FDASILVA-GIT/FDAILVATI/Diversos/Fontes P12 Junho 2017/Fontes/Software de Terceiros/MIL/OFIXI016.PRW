// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 5      º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#include "protheus.ch"
#include "topconn.ch"
#include "fileio.ch"
#include "OFIXI016.CH"

/*
================================================================================
################################################################################
##+----------+------------+-------+-----------------------+------+-----------+##
##|Função    | OFIXI016   | Autor | Thiago                | Data | 26/02/13  |##
##+----------+------------+-------+-----------------------+------+-----------+##
##|Descrição | Importação do arquivo de comunicação EDI com a montadora 	 |##
##|			 | MITSUBISHI veículos - Assunto TABELA DE PREÇO DE PEÇAS.		 |##
##+----------+---------------------------------------------------------------+##
##|Uso       |                                                               |##
##+----------+---------------------------------------------------------------+##
################################################################################
================================================================================
*/
Function OFIXI016()
//
Local cDesc1  := STR0001
Local cDesc2  := STR0002

Local cDesc3  := STR0003
Local aSay := {}
Local aButton := {}

Private cTitulo := ""
Private cPerg := "OXI016" 	// TODO - Pergunte
Private lErro := .f.  	    // Se houve erro, não move arquivo gerado
Private cArquivo			// Nome do Arquivo a ser importado
Private aLinhasRel := {}	// Linhas que serão apresentadas no relatorio

if TamSX3("B1_CODITE")[1] < 17
	MsgInfo(STR0012)
	return .f.
endif
//
CriaSX1()
//
aAdd( aSay, cDesc1 ) // Um para cada cDescN
aAdd( aSay, cDesc2 ) // Um para cada cDescN
aAdd( aSay, cDesc3 ) // Um para cada cDescN
//
nOpc := 0
aAdd( aButton, { 5, .T., {|| Pergunte(cPerg,.T. )    }} )
aAdd( aButton, { 1, .T., {|| nOpc := 1, FechaBatch() }} )
aAdd( aButton, { 2, .T., {|| FechaBatch()            }} )
//
FormBatch( cTitulo, aSay, aButton )
//
If nOpc <> 1
	Return
Endif
//
Pergunte(cPerg,.f.)
//
RptStatus( {|lEnd| ImportArq(@lEnd)},"",STR0004)

//
return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | ImportArq  | Autor | Thiago                | Data | 26/02/13 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Importar arquivo.									        |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function ImportArq()
//
Local cGruVei  := PadR(AllTrim(GetMv("MV_GRUVEI")),TamSx3("B1_GRUPO")[1]," ") // Grupo do Veiculo
Local cAuxGrupo := MV_PAR02

if Empty(mv_par01)
	MsgInfo(STR0005)
	Return(.f.)
Endif
cGrpIte := "VW  "
If File(mv_par01)
	
	if (nHandle:= FT_FUse( mv_par01 )) == -1
		Return
	EndIf
	
	FT_FGotop()
	lRet := .f.
	While ! FT_FEof()
		
		cStr := FT_FReadLN()
		If !Empty(cStr)
			cOpcao := substr(cStr,134,2)
			if !Empty(cAuxGrupo)
				dbSelectArea("SB1")
				dbSetOrder(1)
				if !dbSeek(xFilial("SB1")+substr(cStr,1,17))
					aIncSB1:= {}
					aAdd(aIncSB1,{"B1_COD"     ,substr(cStr,1,17)     ,Nil})
					aAdd(aIncSB1,{"B1_CODITE"  , substr(cStr,1,17)    ,Nil})
					aAdd(aIncSB1,{"B1_GRUPO"  , cAuxGrupo     ,Nil})
					aAdd(aIncSB1,{"B1_TIPO"    ,"ME"                  ,Nil}) // Tipo do Produto
					aAdd(aIncSB1,{"B1_UM"      ,"PC"                  ,Nil}) //
					if cOpcao == "00" .or. cOpcao == "01" .or. cOpcao == "06" .or. cOpcao == "08" .or. cOpcao == "12" .or. cOpcao == "14"
						aAdd(aIncSB1,{"B1_IPI"  , 0   ,Nil})
					Else
						aAdd(aIncSB1,{"B1_IPI"  , val(substr(cStr,76,4))/100     ,Nil})
					Endif
					aAdd(aIncSB1,{"B1_PRV1"  , val(substr(cStr,80,10))/100     ,Nil})
					aAdd(aIncSB1,{"B1_DESC"  , substr(cStr,35,40)     ,Nil})
					aAdd(aIncSB1,{"B1_POSIPI"  , substr(cStr,121,13)     ,Nil})
					aAdd(aIncSB1,{"B1_LOCPAD"  ,"01"   				,Nil})
					if cOpcao == "00" .or. cOpcao == "02" .or. cOpcao == "04" .or. cOpcao == "13" .or. cOpcao == "14"
						aAdd(aIncSB1,{"B1_PPIS"  , 2.30     ,Nil})
						aAdd(aIncSB1,{"B1_PCOFINS"  , 10.80     ,Nil})
						if cOpcao == "13"
							aAdd(aIncSB1,{"B1_PICMENT"  , 40     ,Nil})
						Elseif cOpcao == "14"
							aAdd(aIncSB1,{"B1_PICMENT"  , 40     ,Nil})
						Endif
					Elseif cOpcao == "01" .or. cOpcao == "03" .or. cOpcao == "05" .or. cOpcao == "06" .or. cOpcao == "07" .or. cOpcao == "11" .or. cOpcao == "12"
						aAdd(aIncSB1,{"B1_PPIS"  , 1.65    ,Nil})
						aAdd(aIncSB1,{"B1_PCOFINS"  , 7.60     ,Nil})
						if cOpcao == "11"
							aAdd(aIncSB1,{"B1_PICMENT"  , 40     ,Nil})
						Elseif cOpcao == "12"
							aAdd(aIncSB1,{"B1_PICMENT"  , 40     ,Nil})
						Endif
					Elseif cOpcao == "08" .or. cOpcao == "10"
						aAdd(aIncSB1,{"B1_PICMENT"  , 42     ,Nil})
					Endif
					lMSHelpAuto := .t.
					lMSErroAuto := .f.
					
					
					MSExecAuto({|x| mata010(x)},aIncSB1)
					
					if lMSErroAuto
						MostraErro()
						DisarmTransaction()
						Break
					endif
					RecLock("SB5",.t.)
					SB5->B5_FILIAL := xFilial("SB5")
					SB5->B5_COD    := substr(cStr,1,17)
					SB5->B5_PRV2   := val(substr(cStr,90,10))/100
					SB5->B5_PRV3   := val(substr(cStr,100,10))/100
					MsUnlock()
					
				Else
					RecLock("SB1",.f.)
					SB1->B1_DESC   := substr(cStr,35,40)
					SB1->B1_PRV1   := val(substr(cStr,80,10))/100
					SB1->B1_POSIPI := substr(cStr,121,13)
					MsUnlock()
					dbSelectArea("SB5")
					dbSetOrder(1)
					if dbSeek(xFilial("SB5")+substr(cStr,1,17))
						RecLock("SB5",.f.)
						SB5->B5_FILIAL := xFilial("SB5")
						SB5->B5_COD    := substr(cStr,1,17)
						SB5->B5_PRV2   := val(substr(cStr,90,10))/100
						SB5->B5_PRV3   := val(substr(cStr,100,10))/100
						MsUnlock()
					Endif
				Endif
			Else
				MsgStop(STR0011)
				Return(.f.)
			Endif
		EndIf
		FT_FSkip()
	End
	FT_FUse()
	
Endif


MsgInfo(STR0006)
return

/*
=============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | CriaSX1    | Autor |  Luis Delorme         | Data | 30/05/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Criacao das perguntas.                                       |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function CriaSX1()
Local aSX1    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
Local lSX1	  := .F.
Local cTexto  := ''
Local nOpcGetFil := GETF_LOCALHARD + GETF_NETWORKDRIVE


dbSelectArea("SX1")
If dbSeek(cPerg)
	cTexto += STR0007+CHR(13)+CHR(10)
	Return cTexto
Endif

aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO" ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL"	,;
"X1_GSC"    ,"X1_VALID","X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02"  ,"X1_DEF02"  ,"X1_DEFSPA2"	,;
"X1_DEFENG2","X1_CNT02","X1_VAR03"  ,"X1_DEF03" ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04"  ,"X1_DEF04"  ,"X1_DEFSPA4"	,;
"X1_DEFENG4","X1_CNT04","X1_VAR05"  ,"X1_DEF05" ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3"     ,"X1_GRPSXG" ,"X1_PYME"}


aAdd(aSX1,{cPerg,"01",STR0008,"","","MV_CH1","C",99,0,0,"G","!Vazio().or.(Mv_Par01:=cGetFile('*.*','',,,,"+AllTrim(Str(nOpcGetFil))+"))","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""	  ,"S"})
aAdd(aSX1,{cPerg,"02",STR0009,"","","MV_CH2","C",4,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SBM","","S"})

ProcRegua(Len(aSX1))

dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1)
	If !Empty(aSX1[i][1])
		If !dbSeek(Left(Alltrim(aSX1[i,1])+SPACE(100),Len(SX1->X1_GRUPO))+aSX1[i,2])
			lSX1 := .T.
			RecLock("SX1",.T.)
			
			For j:=1 To Len(aSX1[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0010)
		EndIf
	EndIf
Next i

return
