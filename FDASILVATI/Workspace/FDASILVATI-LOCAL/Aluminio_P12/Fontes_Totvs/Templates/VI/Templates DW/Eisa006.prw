#include "fivewin.ch"        // incluido pelo assistente de conversao do AP5 IDE em 01/02/01
#include "topconn.ch"
#include "tbiconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ EISa006  ³ Autor ³ Joao Marcelo Selleiro        ³ 20/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Criacao de um cubo que armazena a numa data base os t¡tulos³±±
±±³           ³ vencidos e a vencer em faixas (aging).                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ EIS                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro  ³ dtInicial  Data                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function Eisa006(ParWF)
Local lCreate, lDiario, nInd
Local _aCampos  := {}
Local _dDataIni := Date()
Local _cHoraIni := Time()

SetPrvt("CPERG,dDataRef,APARAM")
SetPrvt("CARQEIS,CFILE,HDL,CR,CLIN")
SetPrvt("_CCHVEIS,_CINDEIS,CFILELCK,HDLLCK,DMEI15,DMEF15")
SetPrvt("DMEI30,DMEF30,DMEI45,DMEF45,DMEI60,DMEF60")
SetPrvt("DMEI90,DMEF90,DMEI180,DMEF180,DMAI15,DMAF15")
SetPrvt("DMAI30,DMAF30,DMAI60,DMAF60,DMAI90,DMAF90")
SetPrvt("_CCODCLI,NSALDO,CFAIXA,")
   
/*If 'EIS' $ FunName()

  	cPerg     := 'EISA06'
	ValidPerg()
	If !Pergunte(cPerg,.T.)
		Return
	Endif
	dDataRef  := MV_PAR01
	lCreate   := IIF(MV_PAR02==1, .T., .F.)
	lDiario   := IIF(MV_PAR03==1, .T., .F.)
	If !MsgYESNO("Confirma Geração do Arquivo ?","Aging")
	   Return .T.
	Endif
Else
  aParam     := T_EisParIXB(ParamIXB)
  If Len(aParam) < 3 
     aParam := {}
     AAdd(aParam, "dDataBase")
     AAdd(aParam, "S")
     AAdd(aParam, "D")
  Endif
  dDataRef  := IIF('/'$aParam[1],CTOD(aParam[1]), dDataBase - Val(aParam[1]))
  lCreate   := IIF(aParam[2]$"Ss", .T., .F.)
  lDiario   := IIF(aParam[3]$"Dd", .T., .F.)
  
ENDIF */

If Select("SX6") = 0  //Rotina Automática
//   ParWF := {"99","01"}
   Prepare Environment Empresa ParWF[1] Filial ParWF[2]
   aParam := ParWF
   If Len(aParam) = 2 
     aParam := {ParWF[1],ParWF[2]}
     AAdd(aParam, DTOS(dDataBase))
     AAdd(aParam, "S")
     AAdd(aParam, "D")
   Endif
   dDataRef  := IIF('/'$aParam[3],CTOD(aParam[3]), dDataBase - Val(aParam[3]))
   lCreate   := IIF(aParam[4]$"Ss", .T., .F.)
   lDiario   := IIF(aParam[5]$"Dd", .T., .F.)

else

  	cPerg     := 'EISA06'
	ValidPerg()
	If !Pergunte(cPerg,.T.)
		Return
	Endif
	dDataRef  := MV_PAR01
	lCreate   := IIF(MV_PAR02==1, .T., .F.)
	lDiario   := IIF(MV_PAR03==1, .T., .F.)
	If !MsgYESNO("Confirma Geração do Arquivo ?","Aging")
	   Return .T.
	Endif
	
Endif	
//----------------------- GERA ARQUIVO TEMPORARIO
//ChkTemplate('VIAGING')
aPARAM   := {"MV_EISDIR","C","Especifico EIS","Contem o diretório a ser gerado Dbf's ","para os cubos de EIS","\EIS\"}
If !ExisteSX6("MV_EISDIR")
    EisSaveMv(aPARAM,"")
Endif

//cArqEIS     := alltrim(GetMv("MV_EISDIR")) + "EISA006"
cArqEIS := "EISA006"
If lCreate
	
	AAdd(_aCampos, {"FILIAL"     ,"C",02,00})
	AAdd(_aCampos, {"DTEMIS"     ,"D",08,00})
	AAdd(_aCampos, {"DTVENC"     ,"D",08,00})
	AAdd(_aCampos, {"DTREF"      ,"D",08,00})
	AAdd(_aCampos, {"CODCLI"     ,"C",08,00})
//	AAdd(_aCampos, {"CLIENTE"    ,"C",50,00})
  	AAdd(_aCampos, {"NATUREZA"   ,"C",10,00})
  	AAdd(_aCampos, {"SITUACAO"   ,"C",30,00})
	AAdd(_aCampos, {"FAIXA"      ,"C",20,00})
	AAdd(_aCampos, {"VALOR"      ,"N",18,02})  // Valor em Aberto
	AAdd(_aCampos, {"VALOR2"     ,"N",18,02})  // Valor de NCC
	AAdd(_aCampos, {"VALOR3"     ,"N",18,02})  // Valor de RA
  	AAdd(_aCampos, {"VALOR4"     ,"N",18,02})  // A Vencer
  	AAdd(_aCampos, {"VALOR5"     ,"N",18,02})  // Vencidos
  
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
      dbUseArea(.T.,"DBFCDXADS",cArqEIS,"EIS",.F.,.F.)      
    #ENDIF  
Endif



dbSelectArea("EIS")

//----------  VENCIDOS - INICIO E FIM

/*
For nInd := 1 To nFaixa
  	cFaixa 		:= StrZero(nInd,2)
  	
	AAdd(aFaixa,{cFaixa,0,0,""})
Next nInd
*/

aParam := {}
aFaixa := {}
nFaixa := GetMv("MV_EISFXN")

For nInd := 1 To nFaixa
  	cFaixa 		:= StrZero(nInd,2)
	cConteudo 	:= GetMv("MV_EISFX" + StrZero(nInd,2))
	aParam    	:= IIF( Empty(cConteudo), "", VerParam(cConteudo))
  
  	If val(aParam[1]) =0 .or. val(aParam[2]) = 0 .or. !Empty( aParam[3] )
		AAdd( aFaixa, { cConteudo, Val(aParam[1]),	 Val(aParam[2]), aParam[3] })
	Endif
//	aFaixa[nInd][2] := IIF(Len(aParam)>0,Val(aParam[1]),0)        // Dias De
//	aFaixa[nInd][3] := IIF(Len(aParam)>0,Val(aParam[2]),0)			// Dias Até
//	aFaixa[nInd][4] := IIF(Len(aParam)>0,aParam[3] ,"") 				// Descrição da Faixa
Next nInd

//-------------------- INICIO

MV_CRNEG    :=  GetNewPar("MV_CRNEG","NCC,NDE")

dbSelectArea("SA1")
dbSetOrder(1)

dbSelectArea("SED")
dbSetOrder(1)

dbSelectArea("SX5")
dbSetOrder(1)

dbSelectArea("SE1")
dbSetOrder(1)

//------------ IDENTIFICA O TIPO DE AMBIENTE / TOP(SQL) OU OUTROS ( NÃO SQL)

#IFDEF TOP
   	_Sql(lDiario)
#ELSE          
   	_While()
#ENDIF

dbSelectArea("EIS")
DBCloseArea()

//---------- GERAÇÃO ARQUIVO DE LOG
T_EisLog( cArqEis, "SIGAEIS - LOG de Registro - Aging List", dDataRef, _dDataIni, _cHoraIni )

ConOut(" Template Aging Finalizado ")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ CriaSQL    ³Autor³ Joao Marcelo Selleio         ³ 16/03/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Cria a rotina em SQL do Contas a Receber                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _Sql(lDiario)
Local _cQuery := ""

_cQuery += " SELECT " 
_cQuery += " E1_CLIENTE AS CLIENTE,"
_cQuery += " E1_EMISSAO AS EMISSAO,"
_cQuery += " E1_LOJA    AS LOJA,"
_cQuery += " E1_NATUREZ AS NATUREZ,"
_cQuery += " E1_NUM     AS NUM,"
_cQuery += " E1_PARCELA AS PARCELA,"
_cQuery += " E1_PREFIXO AS PREFIXO,"
_cQuery += " E1_SITUACA AS SITUACA,"
_cQuery += " E1_TIPO    AS TIPO,"
_cQuery += " E1_VENCREA AS VENCREA,"
_cQuery += " E1_SALDO   AS SALDO"
_cQuery += " FROM "
_cQuery += RetSQLName("SE1") + " SE1 "
_cQuery += " WHERE SE1.D_E_L_E_T_ <>       '*'  	 AND"
_cQuery += "       SE1.E1_EMISSAO <>       ' '   	 AND"
_cQuery += "       SE1.E1_TIPO    NOT LIKE '%-' 	 AND"
_cQuery += "       SE1.E1_EMISSAO <=       '" + DTOS(dDataRef) + "' "
_cQuery += IIF (lDiario, " AND SE1.E1_SALDO <> 0 ", "")
_cQuery += " ORDER BY SE1.E1_EMISSAO, SE1.E1_CLIENTE"


TcQuery _cQuery New Alias "TRB"

TRB->(dbGoTop())

While TRB->(!Eof())

  	dbSelectArea("SE1")
  	dbSetOrder(1)
  	dbSeek(xFilial("SE1")+TRB->(PREFIXO + NUM + PARCELA + TIPO))

	If ( !Empty(SE1->E1_FATURA) .and. Substr(SE1->E1_FATURA,1,6) != "NOTFAT" .and. SE1->E1_DTFATUR <= dDataRef)
	    TRB->(dbSkip())
	    Loop
	Endif

	Grava_EIS()	

  	TRB->(dbSkip())
Enddo

TRB->(dbCloseArea())

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ CriaTRB    ³Autor³ Joao Marcelo Selleio         ³ 16/03/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Cria a rotina em SQL do Contas a Receber                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _While()

dbSelectArea("SE1")
dbSetOrder(6)
dbGotop()

While !SE1->(Eof()) .and. SE1->E1_EMISSAO <= dDataRef // Ricardo

	If '-' $ SE1->E1_TIPO .or. ;
		( !Empty(SE1->E1_FATURA) .and. Substr(SE1->E1_FATURA,1,6) != "NOTFAT" .and. SE1->E1_DTFATUR <= dDataRef) .or. ;
		( SE1->E1_SALDO == 0 )

		SE1->(dbSkip())
		Loop
	Endif

	Grava_EIS()	

	SE1->(dbSkip())
Enddo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Grava_EIS ºAutor  ³Microsiga           º Data ³  06/13/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Grava_EIS
Local nInd,nRecno
nEstorno := 0
	
dbSelectArea("SE5")
nSE5Order:= dbSetOrder()
	
dbSetOrder(7)
dbSeek(xFilial("SE5")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA))
	
while	SE1->(E1_PREFIXO+E1_NUM   +E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA) == ;
 		SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR +E5_LOJA)
	 		
	If SE5->E5_TIPODOC = "ES" .AND. SE5->E5_RECPAG = "P"
			nEstorno += SE5->E5_VALOR
	Endif
	SE5->(dbSkip())

Enddo

dbSetOrder(nSE5Order)
	
dbSelectArea("SE1")
nRecno:=Recno()

nTotAbat := SomaAbat(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,"R",1,,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_FILIAL)
nSaldo   := SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZ,"R",SE1->E1_CLIENTE,1,dDataRef,,SE1->E1_LOJA, SE1->E1_FILIAL)-nTotAbat+nEstorno

dbGoto(nRecno)

If nSaldo == 0  
  	Return
Endif
          
cFaixa 	:= ''

For nInd := 1 to len( aFaixa )
    nDiasDe 	:= aFaixa[nInd][2]
    nDiasAte   := aFaixa[nInd][3]
    cFaixa 		:= aFaixa[nInd][4]
		
	 If Len(trim(cFaixa)) > 0 .and. ((nDiasDe + nDiasAte)<> 0 )
		 dtIni 		:= dDataBase + nDiasDe
		 dtFim 		:= dDataBase + nDiasAte
	   		                      
		 If nDiasDe < 0		// Vencidas
			 If (SE1->E1_VENCREA >= dtIni .and. SE1->E1_VENCREA <= dtFim) .or. (SE1->E1_VENCREA <= dtIni .and. nDiasAte == 0)
				 exit
			 Endif
		 Else    				// A Vencer
			 If (SE1->E1_VENCREA >= dtIni .and. SE1->E1_VENCREA <= dtFim) .or. (SE1->E1_VENCREA >= dtIni .and. nDiasAte == 0)
				 exit
			 Endif
		 Endif
	 Endif
Next
	
//----------- CLIENTE
dbSelectArea("SA1")
dbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)
	
//----------- NATUREZA
dbSelectArea("SED")
dbSeek(xFilial("SED") + SE1->E1_NATUREZ)

//----------- SITUAÇÃO
dbSelectArea("SX5")
dbSeek(xFilial("SX5") + "07" + SE1->E1_SITUACA)
cSITUACA := SX5->X5_DESCRI
	
dbSelectArea("EIS")
RecLock("EIS", .T.)
	EIS->FILIAL    := cFilAnt
	EIS->DTVENC    := SE1->E1_VENCREA
	EIS->DTEMIS    := SE1->E1_EMISSAO      
  	EIS->DTREF     := STOD(DTOS(dDataRef))
	EIS->CODCLI    := SA1->(A1_COD+A1_LOJA)
//	EIS->CLIENTE   := TRIM(SA1->A1_NREDUZ) 
	EIS->NATUREZA  := SED->ED_CODIGO
	EIS->SITUACAO  := cSITUACA
	EIS->FAIXA     := cFaixa

	EIS->VALOR     := IIF( SE1->E1_TIPO $ 'RA ,'+MV_CRNEG, nSaldo * -1, nSaldo)
	EIS->VALOR2    := IIF( SE1->E1_TIPO == "NCC"   , nSaldo, 0)
	EIS->VALOR3    := IIF( SE1->E1_TIPO == "RA "   , nSaldo, 0)
  	EIS->VALOR4    := IIF( SE1->E1_VENCREA >= dDataRef , EIS->VALOR, 0)
  	EIS->VALOR5    := IIF( SE1->E1_VENCREA <  dDataRef , EIS->VALOR, 0)
MsUnLock()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³Funcao    ³VerParam      								                       ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
                                       
Static Function VerParam(ParamIXB)
Local nPos
LOCAL aParam := {}
Local wParam := ""

For nPos := 1 To Len(ParamIXB)
    wCarac := Substr(ParamIXB,nPos,1)
	 If ! wCarac == ';' 
		 wParam += wCarac
	 Else
		 AADD(aParam, Trim(wParam))
		 wParam := ''
	 Endif
Next
                                    
If wCarac == ';' .or. !Empty(wParam)
	AADD(aParam, Trim(wParam))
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
If "5.07" $ cVersao
	AAdd(aRegs,{cPerg,"01","Data De            ?","mv_ch1","D", 8,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
	AAdd(aRegs,{cPerg,"02","Recria Arquivo     ?","mv_ch2","N", 1,0,0,"C","","mv_par02","Sim","","","Nao","","","","","","","","","","",""})
	AAdd(aRegs,{cPerg,"03","Tipo               ?","mv_ch3","N", 1,0,0,"C","","mv_par03","Diario","","","Mensal","","","","","","","","","","",""})
Else
	AAdd(aRegs,{cPerg,"01","Data De            ?","Data De            ?","Data De            ?","mv_ch1","D", 8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AAdd(aRegs,{cPerg,"02","Recria Arquivo     ?","Recria Arquivo     ?","Recria Arquivo     ?","mv_ch2","N", 1,0,0,"C","","mv_par02","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AAdd(aRegs,{cPerg,"03","Tipo               ?","Tipo               ?","Tipo               ?","mv_ch3","N", 1,0,0,"C","","mv_par03","Diario","","","","","Mensal","","","","","","","","","","","","","","","","","","","",""})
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

User Function Tst_Agi()
   T_EISA006({'01','01', '01/06/04','S','D'})
Return .T.

