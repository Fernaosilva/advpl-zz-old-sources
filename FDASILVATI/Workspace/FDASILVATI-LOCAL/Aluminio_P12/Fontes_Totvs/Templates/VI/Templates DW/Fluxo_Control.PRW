/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ EISB02   ³ Autor ³ Joao Marcelo Selleiro   ³ Data ³ Fev/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Criacao de um cubo que armazena a numa data base             ³±±
±±³          ³ o fluxo de caixa da Empresa                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para clientes Microsiga - Control Tower Brasil    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Autor     ³  Data  ³ Motivo da Alteracao                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³???/2003³                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#include "rwmake.ch"
#include "topconn.ch"

User Function EISB02()

	/// EM DESENVOLVIMENTO - NAO TERMINADO

   LOCAL bMsg

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
   //³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
   //³ identificando as variaveis publicas do sistema utilizadas no codigo ³
   //³ Incluido pelo assistente de conversao do AP5 IDE                    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   SetPrvt("LCREATE,CROT,CPERG,DDATAREF,APARAM,CDIREIS")
   SetPrvt("CARQEIS,CFILE,HDL,CR,CLIN,ACAMPOS")
   SetPrvt("_CCHVEIS,_CINDEIS,CFILELCK,HDLLCK,DMEI15,DMEF15")
   SetPrvt("DMEI30,DMEF30,DMEI45,DMEF45,DMEI60,DMEF60")
   SetPrvt("DMEI90,DMEF90,DMEI180,DMEF180,DMAI15,DMAF15")
   SetPrvt("DMAI30,DMAF30,DMAI60,DMAF60,DMAI90,DMAF90,DDATAINI,CHORAINI")
   SetPrvt("_CCODCLI,NSALDO,CFAIXA,")

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Cria paramentro caso nao exista                                        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aPARAM   := {"MV_EISDIR","C","Especifico EIS","Contem o diretório a ser gerado Dbf's ","para os cubos de EIS","\EIS\"}
   IF !ExisteSX6(aParam[1])
       U_SaveMv(aPARAM,"")
   ENDIF

   _cNomeArq   := "EISB02"
   _cDirEIS    := ALLTRIM(GETMV("MV_EISDIR"))
   _cArqEIS    := _cDirEIS + _cNomeArq

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Tela de entrada                                                        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lMenu := IIF('EIS'$FunName(), .T., .F.)

	If lMenu
      cPerg     := _cNomeArq
      ValidPerg()
      IF !Pergunte(cPerg,.T.)
         RETURN
      ENDIF

      dDataRef   := MV_PAR01
   ELSE
     aParam     := U_EIS_ParamIXB(ParamIXB)
     IF Len(aParam) < 1
        aParam := {}
        AADD(aParam, "dDataBase")
     ENDIF

     dDataRef  := IF('/'$aParam[1],CTOD(aParam[1]), DDATABASE - VAL(aParam[1]))
   ENDIF

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Cria arquivo tempor rio para trabalho                                  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   _aCampos := {}
   aADD(_aCampos, {"CODEMP"     ,"C",02,00})
   aADD(_aCampos, {"EMPRESA"    ,"C",20,00})
   aADD(_aCampos, {"DTREF"      ,"D",08,00})
   aADD(_aCampos, {"BANCO"      ,"C",03,00})
   aADD(_aCampos, {"AGENCIA"    ,"C",05,00})
   aADD(_aCampos, {"CONTA"      ,"C",10,00})
   aADD(_aCampos, {"NREDUZ"     ,"C",15,00})

   aADD(_aCampos, {"VLRPAG"     ,"N",15,02})  // Valor a Pagar
   aADD(_aCampos, {"VLRREC"     ,"N",15,02})  // Valor a Receber

   aADD(_aCampos, {"VLRDISP"    ,"N",15,02})  // Disponivel
   aADD(_aCampos, {"VLBANCO"    ,"N",15,02})  // Disponivel
   aADD(_aCampos, {"VLCAIXA"    ,"N",15,02})  // Disponivel
   aADD(_aCampos, {"VLRECEB"    ,"N",15,02})  // Disponivel
   aADD(_aCampos, {"VLPAGAR"    ,"N",15,02})  // Disponivel
   aADD(_aCampos, {"VLCOMIS"    ,"N",15,02})  // Disponivel

   aADD(_aCampos, {"NCAIXA"     ,"N",15,02})  // Em Caixa
   aADD(_aCampos, {"NBANCO"     ,"N",15,02})  // Em Banco
   aADD(_aCampos, {"CXBANCO"    ,"N",15,02})  // Em Banco e Em Caixa

   IF TCCanOpen(_cNomeArq)
      TCDelFile(_cNomeArq)
   ENDIF
   DBCreate(_cNomeArq,_aCampos, "TOPCONN")

   DbUseArea(.T.,"TOPCONN",_cNomeArq,"EIS")
   DBSelectArea("EIS")

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Inicializa variaveis                                                   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dDataIni    := dDataBase
   cHoraIni    := Time()

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Processo                                                               ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   bMsg := {|msg| MsProcTxt(msg)}

   MSAguarde({|| aProc(bMsg)}, "Processando . . . ")

   EIS->(DBCloseArea())

   U_GeraLog(_cArqEIS , "MV_EISEB2",{DTOC(dDataRef)})
RETURN
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ APROC    ³ Autor ³ Joao Marcelo Selleio    ³ Data ³ ???/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria rotina em SQL do Fluxo de Caixa                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static FUNCTION aPROC(bMsg)
   	local _cQuery := ""
   	nBancos		:= 0
   	nCaixas		:= 0
	nAtrPagar 	:= 0
	nAtrReceber	:= 0
	nComissoes	:= 0
	
	dDataVenc := dDataBase-1

	DBSelectArea("SM0")
	DBSetOrder(1)
	DBSeek(cEmpAnt+cFilAnt)
	
	cCodEmp		:= SM0->M0_CODIGO
	cEmpresa	:= SM0->M0_NOME

	Pergunte("FIC020",.F.)

	IF mv_par01 == 0
		mv_par01 := 1
	EndIf
                                     
	cABATIM	:= Formato_IN(MVABATIM)
	cCPNEG	:= Formato_IN(MV_CPNEG)

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ QUERY DE TITULOS A PAGAR VENCIDOS                               ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    _cQuery := ""
    _cQuery += " SELECT "
    _cQuery += " SUM( CASE WHEN E2_TIPO IN ('" + cABATIM + "') OR E2_TIPO IN ('" + cCPNEG + "') THEN (E2_SALDO+E2_SDACRES-E2_SDDECRE) * -1 ELSE (E2_SALDO+E2_SDACRES-E2_SDDECRE) END) ATRPAGAR"
    _cQuery += " FROM "
    _cQuery += " SE2" + SM0->M0_CODIGO + "0 SE2 "
    _cQuery += " WHERE SE2.D_E_L_E_T_ <>       '*'"
    _cQuery += " AND   E2_VENCREA     <=       '" + DTOS(dDATAVenc) +  "'"
    _cQuery += " AND   E2_FLUXO       <>       'N'"
    _cQuery += " AND   E2_SALDO       <>        0"                     
    _cQuery += " AND   NOT E2_TIPO    IN        ('" + MVPAGANT + "')" 

	U_CONSOLE(_cQuery, "EISB02.SQ1")

    TcQuery _cQuery New Alias "TRB"
	    
    TRB->(dbgotop())
	nAtrPagar := TRB->ATRPAGAR
    TRB->(DBCloseArea())

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ QUERY DE TITULOS A RECEBER VENCIDOS                               ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cABATIM	:= Formato_IN(MVABATIM)
	cCRNEG	:= Formato_IN(MV_CRNEG)
	cRECANT	:= Formato_IN(MVRECANT)
	cIRF	:= Formato_IN(MVIRF)

    _cQuery := ""
    _cQuery += " SELECT "
    _cQuery += " SUM( CASE WHEN E1_TIPO IN ('" + cABATIM + "') OR E1_TIPO IN ('" + cCRNEG + "') THEN (E1_SALDO+E1_SDACRES-E1_SDDECRE) * -1 ELSE (E1_SALDO+E1_SDACRES-E1_SDDECRE) END) ATRRECEBE"
    _cQuery += " FROM "
    _cQuery += " SE1" + SM0->M0_CODIGO + "0 SE1 "
    _cQuery += " WHERE SE1.D_E_L_E_T_ <>       '*'"
    _cQuery += " AND   E1_VENCREA     <=       '" + DTOS(dDATAVenc) +  "'"
    _cQuery += " AND   E1_FLUXO       <>       'N'"
    _cQuery += " AND   E1_SALDO       <>        0"                     
    _cQuery += " AND   NOT E1_TIPO    IN        ('" + cRECANT + "')" 
    _cQuery += " AND   NOT E1_TIPO    IN        ('" + cIRF    + "')"
    _cQuery += " AND   NOT E1_SITUACA IN        ('2','7')"

	U_CONSOLE(_cQuery, "EISB02.SQ2")

    TcQuery _cQuery New Alias "TRB"

    TRB->(dbgotop())
	nAtrRecebe := TRB->ATRRECEBE
    TRB->(DBCloseArea())
      
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ QUERY DE COMISSOES NAO PAGAS  ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If mv_par07 == 1
		_cQuery := ""
      _cQuery += " SELECT "
      _cQuery += " SUM(E3_COMIS) COMISSAO"
      _cQuery += " FROM "
      _cQuery += " SE3" + SM0->M0_CODIGO + "0 SE3 "
      _cQuery += " WHERE SE3.D_E_L_E_T_ <>       '*'"
      _cQuery += " AND   E3_DATA  = '        '"

		U_CONSOLE(_cQuery, "EISB02.SQ3")

	    TcQuery _cQuery New Alias "TRB"
	    
	    TRB->(dbgotop())
		nComissoes := TRB->COMISSAO
	    TRB->(DBCloseArea())
    endif

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ CONSIDERA OU NAO SALDOS BANCARIOS
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If mv_par08 == 1

		cBancoCx := GetMV("MV_CARTEIR")

		_cQuery := ""
      _cQuery += " SELECT "
      _cQuery += " E8_BANCO, "
		_cQuery += " E8_AGENCIA, "
		_cQuery += " E8_CONTA, "
		_cQuery += " A6_NREDUZ, "
		_cQuery += " E8_SALATUA "
		_cQuery += " FROM "
		_cQuery += RetSqlName("SE8") + " SE8,"
		_cQuery += RetSqlName("SA6") + " SA6"
		_cQuery += " WHERE SE8.D_E_L_E_T_ <> '*' "
		_cQuery += " AND SA6.D_E_L_E_T_ <> '*' "
		_cQuery += " AND	E8_BANCO = A6_COD "
		_cQuery += " AND E8_AGENCIA = A6_AGENCIA "
		_cQuery += " AND E8_CONTA = A6_NUMCON"
		_cQuery += " AND A6_FLUXCAI IN ('S',' ')"
		_cQuery += " AND E8_DTSALAT = ("
		_cQuery += " 	SELECT "
		_cQuery += " 	MAX(E8_DTSALAT) "
		_cQuery += " 	FROM "
		_cQuery += RetSqlName("SE8") + " SE82 "
		_cQuery += " 	WHERE SE82.D_E_L_E_T_ <> '*' "
		_cQuery += " 	AND E8_DTSALAT <= '" + DTOS(dDataBase) + "'"
		_cQuery += " 	AND SE8.E8_BANCO = SE82.E8_BANCO "
		_cQuery += " 	AND SE8.E8_AGENCIA = SE82.E8_AGENCIA "
		_cQuery += " 	AND SE8.E8_CONTA = SE82.E8_CONTA"
		_cQuery += " )"
		_cQuery += " ORDER BY "
		_cQuery += " E8_BANCO, "
		_cQuery += " E8_AGENCIA, "
		_cQuery += " E8_CONTA, "
		_cQuery += " E8_DTSALAT "

		U_CONSOLE(_cQuery, "EISB02.SQ4")

	    TcQuery _cQuery New Alias "TRB"
	    
	    TRB->(dbgotop())
	    While !TRB->(EOF())
			nTrbSaldo := xMoeda(TRB->E8_SALATUA,1,mv_par02)
	
			If SubStr(TRB->E8_BANCO,1,2) == "CX" .or. TRB->E8_BANCO$cBancoCx
				nCaixas += nTrbSaldo
			Else
				nBancos += nTrbSaldo
			EndIf

			DBSelectArea("EIS")
			RecLock("EIS",.T.)
			EIS->CODEMP		:= cCodEmp
			EIS->EMPRESA	:= cEmpresa
			EIS->DTREF		:= dDATABASE
			EIS->BANCO		:= TRB->E8_BANCO
			EIS->AGENCIA	:= TRB->E8_AGENCIA
			EIS->CONTA		:= TRB->E8_CONTA
         EIS->NREDUZ    := TRB->A6_NREDUZ

			If SubStr(TRB->E8_BANCO,1,2) == "CX" .or. TRB->E8_BANCO$cBancoCx
				EIS->NCAIXA := nTrbSaldo
			Else
				EIS->NBANCO := nTrbSaldo
			EndIf
			EIS->CXBANCO	 := nTrbSaldo
						
			MSUnlock()
				    	
	    	TRB->(DBSkip())
	    End
	    
	    TRB->(DBCloseArea())
    endif
    
	nDisponivel := (nBancos + nCaixas + nAtrReceber - nAtrPagar - nComissoes) // Saldo Inicial

	DBSelectArea("EIS")
	RecLock("EIS",.T.)
	EIS->CODEMP		:= cCodEmp
	EIS->EMPRESA	:= cEmpresa
	EIS->DTREF		:= dDATABASE
	EIS->VLRDISP   := nDisponivel
	EIS->VLBANCO   := nBancos
	EIS->VLCAIXA   := nCaixas
	EIS->VLRECEB   := nAtrReceber
	EIS->VLPAGAR   := nAtrPagar
	EIS->VLCOMIS   := nComissoes
	
	MSUnlock()
      
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VALIDPERG ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica as perguntas incluindo-as caso n„o existam        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg
   Local cAlias  := Alias()
   cPerg   := PADR(cPerg,6)
   //------------ Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
   IF "5.0" $ cVersao
      aRegs   := {}                                                       // 10
      AADD(aRegs,{cPerg,"01","Data Ref         ?","mv_ch1","D", 8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","",""})
   ENDIF
   IF "6.09" $ cVersao
      aRegs   := {}                                                       // 10
      AADD(aRegs,{cPerg,"01","Data Ref         ?","","","mv_ch1","D", 8, 0, 0, "G", "", "mv_par01", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
   ENDIF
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

Static Function Formato_IN(cConteudo)
Local wParam
Local nPos
Local wCarac

wParam := ""
FOR nPos := 1 TO LEN(cConteudo)
   	wCarac := SUBSTR(cConteudo,nPos,1)
    IF ! wCarac == '|'
       	wParam += wCarac
   	ELSE
       	wParam += "','"
   	ENDIF
NEXT
RETURN wParam

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³        ±±±±±±±± ±±  ±± ±±±±±          ±±±±±± ±±±  ±±  ±±±±              ³±±
±±³           ±±    ±±  ±± ±±             ±±     ±±±± ±±  ±± ±±             ³±±
±±³           ±±    ±±±±±± ±±±±           ±±±±±± ±± ±±±±  ±±  ±±            ³±±
±±³           ±±    ±±  ±± ±±             ±±     ±±  ±±±  ±± ±±             ³±±
±±³           ±±    ±±  ±± ±±±±±          ±±±±±± ±±   ±±  ±±±±              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

