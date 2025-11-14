#include "fivewin.ch"
//#include 'rwmake.ch'
#include 'topConn.ch' 
#include 'tbiconn.ch'
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ EIS012   ³ Autor ³ Business Intelligence ³ Data ³ 08/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cubo de Estoque                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAEIS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Template Function EISA012(ParWF)
Local _aCampos := {}
Local _lCreate
Local _dDataIni   // Guarda Data e Hora do inicio do processo
Local _cHoraIni  := Time()


Private _dDataRef


/*If 'EIS' $ FunName()
	cPerg     := 'EISA12'
	ValidPerg()
	If !Pergunte(cPerg,.T.)
		Return
	Endif

    If !MsgYesNo("Deseja Gerar o Arquivo?","Analise de Estoque")
      Return .f.
    Endif

	_dDataRef	:= MV_PAR01
	_lCreate   	:= IIF(MV_PAR02==1, .T., .F.)
	_cProdDe   	:= MV_PAR03
	_cProdAte  	:= MV_PAR04


	
Else

	aParam     := T_EisParIXB(ParamIXB) // Tratamento dos parametros recebidos
	If Len(aParam) < 4
		aParam := {}
		AAdd(aParam, "dDataBase")
		AAdd(aParam, "S")
		AAdd(aParam, "")
		AAdd(aParam,"ZZZZZZZZZZ")
	Endif
	
	_dDataRef  := IIF('/'$aParam[1],CTOD(aParam[1]), IIF("DATABASE"$Upper(aParam[1]), dDATABASE,dDATABASE - Val(aParam[1])))
	_lCreate   := IIF(aParam[2]$"Ss", .T., .F.)
	_cProdDe   := aParam[3]
	_cProdAte  := aParam[4]
Endif

*/

if Select("SX6") = 0
    Prepare Environment Empresa ParWF[1] Filial ParWF[2]
	If Len(ParWF) < 6
		aParam := {ParWF[1],ParWF[2]}
		AAdd(aParam, "dDataBase")
		AAdd(aParam, "S")
		AAdd(aParam, " ")
		AAdd(aParam,"ZZZZZZZZZZ")
	Endif

	_dDataRef  := IIF('/'$aParam[3],CTOD(aParam[3]), IIF("DATABASE"$Upper(aParam[3]), dDATABASE,dDATABASE - Val(aParam[3])))
	_lCreate   := IIF(aParam[4]$"Ss", .T., .F.)
	_cProdDe   := aParam[5]
	_cProdAte  := aParam[6]
	
	ConOut(_dDataRef)
	ConOut(_lcreate)
	ConOut(_cProdDe)
	ConOut(_cProdAte)

else

	cPerg     := 'EISA12'
//	ValidPerg()
	If !Pergunte(cPerg,.T.)
		Return
	Endif

    If !MsgYesNo("Deseja Gerar o Arquivo?","Analise de Estoque")
      Return .f.
    Endif

	_dDataRef	:= MV_PAR01
	_lCreate   	:= IIF(MV_PAR02==1, .T., .F.)
	_cProdDe   	:= MV_PAR03
	_cProdAte  	:= MV_PAR04


endif

//ChkTemplate("VIEST")

_dDataIni  := dDataBase
//Parametro de geracao do arquivo DBF
aPARAM   := {"MV_EISDIR","C","Especifico para o modulo SIGAEIS", ;
										"Contem o diretório onde sera gerado os arquivos DBF", ;
										"para os cubos que serao utilizados no SIGAEIS","\EIS\"}
If !ExisteSX6("MV_EISDIR")
	T_EisSaveMv(aPARAM,"")
Endif

//--- GERA ARQUIVO TEMPORARIO
//_cArqEIS     := AllTrim(GetMv("MV_EISDIR")) + "EISA012"
cArqEIS     := "EISA012"

If _lCreate
	
	AAdd(_aCampos ,{"DTREF"    , "D", 08 , 0} ) // 01 - Data de Referencia
	AAdd(_aCampos ,{"GRUPO"    , "C", 30 , 0} ) // 02 - Grupo de Material 
	AAdd(_aCampos ,{"CODPROD"  , "C", 15 , 0} ) // 03 - Codigo do Produto
//	AAdd(_aCampos ,{"DESCPROD" , "C", 30 , 0} ) // 04 - Descricao do Produto
	AAdd(_aCampos ,{"TPPROD"   , "C", 30 , 0} ) // 05 - Tipo de Produto
	AAdd(_aCampos ,{"ALMOX"    , "C", 02 , 0} ) // 06 - Almoxarifado
	                             
	AAdd(_aCampos ,{"QTD1"     , "N", 12 , 2} ) // 07 - Quant Estoque Unid Med 01
	AAdd(_aCampos ,{"QTD2"     , "N", 12 , 2} ) // 08 - Quant Estoque Unid Med 02
	AAdd(_aCampos ,{"VLEST"    , "N", 15 , 2} ) // 09 - Valor de Estoque pelo Custo Médio
	

	#IFDEF TOP
       IF TCCanOpen(cArqEIS)
          TCDelFile(cArqEIS)
       ENDIF
       DBCreate(cArqEIS,_aCampos, "TOPCONN")
	   DbUseArea(.T.,"TOPCONN",cArqEIS,"EIS")       
    #ELSE
 	   If File( cArqEIS + ".DBF" )
	      fERASE( cArqEIS + ".DBF" )
   	   Endif
       dbCreate( cArqEIS, _aCampos,"DBFCDXADS") 
	   DbUseArea(.T.,"DBFCDXADS",cArqEIS,"EIS")       
    #ENDIF   
	
Endif


dbSelectArea("EIS")

//bMsg := {|msg| MsProcTxt(msg)}

//MSAguarde({|| a012Proc(bMsg)}, "Estoque - Processando . . . ")

a012Proc()

EIS->(dbCloseArea())

//---------- GERAÇÃO ARQUIVO DE LOG
T_EisLog( cArqEis, "SIGAEIS - LOG de Registro - ESTOQUE", _dDataRef, _dDataIni, _cHoraIni )

ConOut("Template de Estoque Finalizado")
RETURN


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ A012Proc   ³Autor³ Joao Marcelo Selleio         ³ 16/03/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Processamento                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static FUNCTION a012PROC(bMsg)
Local _cQuery := "", _nInd
// Abre os Indices principais
_aTabela := {"SB1","SB2"}
For _nInd := 1 to Len(_aTabela)
	 dbSelectArea(_aTabela[_nInd])
	 dbSetOrder(1)
Next

#IFNDEF TOP
	dbSelectArea("SB1")
	dbGotop()
	
	While !SB1->(Eof())
    
	   GravaEis()
		SB1->(DBSkip())
		
	EndDo
#ELSE
	
	_cQuery += " SELECT "
	_cQuery += " B1_COD                AS CODPROD"
	_cQuery += " FROM "+  RETSQLNAME("SB1") +" SB1"
	_cQuery += " WHERE  SB1.D_E_L_E_T_      <> '*'"
	_cQuery += " AND    B1_COD		BETWEEN '" + _cProdDe + "' AND '" + _cProdAte +"'"
	_cQuery += " ORDER BY 1"
	
	TcQuery _cQuery New Alias "TRB"
	ConOut(_cQuery)
	
	TRB->(dbgotop())
	While TRB->(!Eof())
		dbSelectArea("SB1")
		dbSeek(xFilial("SB1") + TRB->CODPROD)
		
		GravaEis()
		
		TRB->(dbSkip())
	Enddo
	dbSelectArea("TRB")
	dbCloseArea()
#ENDIF
	
RETURN

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma   GRAVA_EIS ºAutor  ³Microsiga           º Data ³  06/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function GravaEIS()
Local _cGrupoMat, _cTipoMat
Local _nQtd1, _nQtd2
Local _aSaldo

//Eval(bMsg, 'Produto : ' + SB1->B1_COD + '  ' + Trim(SB1->B1_DESC))

_cGrupoMat := Tabela("03",SB1->B1_GRUPO,.F.)
_cTipoMat  := Tabela("02",SB1->B1_TIPO ,.F.)

dbSelectArea("SB2")
dbSeek( xFilial("SB2") + SB1->B1_COD, .T.)
While !SB2->(Eof()) .and. SB2->B2_FILIAL == xFilial("SB2") .and. SB2->B2_COD == SB1->B1_COD
		_aSaldo := {}
		_aSaldo := CalcEst(SB2->B2_COD,SB2->B2_LOCAL,_dDataRef) // 4 Parametro filtra movimento da filial, utilizar cFilAnt
				
		//Eval( bMsg, 'Produto : ' + SB1->B1_COD + '  ' + CHR(13) + CHR(10) + Trim(SB1->B1_DESC) + ' Local ' + SB2->B2_LOCAL )
               
		// Converte UM1 para UM2
		_nQtd1     := _aSaldo[1]
		_nQtd2     := 0
				
		If SB1->B1_TIPCONV = 'M'
			_nQtd2  := _nQtd1 * SB1->B1_CONV
		Else
			_nQtd2  := _nQtd1 / SB1->B1_CONV
		End
				
		If  .t. //_aSaldo[1] > 0.00001
			dbSelectArea("EIS")
			RecLock("EIS", .T.)
			EIS->DTREF		:= _dDataRef
			EIS->GRUPO		:= _cGrupoMat
//			EIS->DESCPROD	:= SB1->B1_DESC
			EIS->CODPROD	:= SB1->B1_COD
			EIS->TPPROD		:= _cTipoMat
			EIS->ALMOX		:= SB2->B2_LOCAL
			EIS->QTD1		:= _nQtd1
			EIS->QTD2		:= _nQtd2
			EIS->VLEST		:= _aSALDO[2]
			MsUnLock()
		Endif
			
		SB2->(dbSkip())
		
Enddo

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³Funcao    ³EIS_ParamIXB 															  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function EIS_ParamIXB(ParamIXB)
Local _nPos
Local _aParam := {}
Local _wParam, _wCarac := ""

For _nPos := 1 To Len(Trim(ParamIXB))
	_wCarac := Substr(ParamIXB,_nPos,1)
	If ! _wCarac == ','
		_wParam += _wCarac
	Else
		AAdd(aParam, Trim(_wParam))
		_wParam := ''
	endif
Next

If !Empty(_wParam)
	AAdd(_aParam, Trim(_wParam))
Endif

Return aParam

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VALIDPERG ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica as perguntas incluindo-as caso n„o existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg
Local cAlias  := Alias(),j,i

cPerg   := PADR(cPerg,6)

//------------ Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aRegs   := {}
If "5.07"$cVersao
	AADD(aRegs,{cPerg,"01","Data Ref           ?","mv_ch1","D", 8,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"02","Recria Arquivo     ?","mv_ch2","N", 1,0,0,"C","","mv_par02","Sim","","","","Nao","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"03","Produto De         ?","mv_ch3","C",15,0,0,"G","","mv_par03","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"04","Produto Ate        ?","mv_ch4","C",15,0,0,"G","","mv_par04","","","","","","","","","","","","","","",""})
Else
	AADD(aRegs,{cPerg,"01","Data Ref           ?","Data Ref           ?","Data Ref           ?","mv_ch1","D", 8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"02","Recria Arquivo     ?","Recria Arquivo     ?","Recria Arquivo     ?","mv_ch2","N", 1,0,0,"C","","mv_par02","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"03","Produto De         ?","Produto De         ?","Produto De         ?","mv_ch3","C",15,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"04","Produto Ate        ?","Produto Ate        ?","Produto Ate        ?","mv_ch4","C",15,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Endif

dbSelectArea("SX1")
dbSetOrder(1)

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			FieldPut(j,aRegs[i,j])
		Next
		MsUnlock()
	Endif
Next
dbSelectArea(cAlias)

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ SaveMV   ºAutor  ³Microsiga           º Data ³  06/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function SaveMV(aPar)

If !SX6->(dbSeek( SM0->M0_CODFIL + aPar[1]) ) .and. !SX6->(dbSeek("  " + aPar[1]) )
	RecLock("SX6",.T.)
	SX6->X6_VAR 		:= aPar[1]
	SX6->X6_TIPO 		:= aPar[2]
	SX6->X6_DESCRIC	:= aPar[3]
	SX6->X6_DESC1 		:= aPar[4]
	SX6->X6_DESC2 		:= aPar[5]
	SX6->X6_CONTEUD	:= aPar[6]
	SX6->(MsUnLock())
ENDIF
RETURN aPar[6]                                          

User Function Tst_Est
   T_EISA012({'01','01'})   
Return .T.
