#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUQDO06  º Autor ³ Luiz Cesar Silva   º Data ³  22/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Detalhamento de Melhorias                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ALUQDO06                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Controle de Documentos                                     º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Katia (JMJ)³13/06/08³ Alterada a variavel cusuario p/cusername,       ³±±
±±³            ³        ³ devido a conversao para o P10.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar ³31/10/08³ Correcao cperg,parametros CC,Matr               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar ³11/05/09³ Troca PA9 por CTT                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar ³13/05/09³ Ajuste da impressao de Centro de Custo          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar ³19/05/09³ Criacao de Status de Melhorias Inativas         ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe(MRC)³18/04/13³ Chamado 268125: Ajuste na query devido ao com-  ³±±
±±³            ³        ³ partilhamento das tabelas da contabilidade      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUQDO06


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local _cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local _cDesc2         := "de acordo com os parametros informados pelo usuario."
Local _cDesc3         := "Detalhamento de Melhorias"
Local _cPict          := ""
Local _titulo       := "Detalhamento de Melhorias"
Local _nLin         := 80
Local _Cabec1       := "" 
Local _Cabec2       := ""     
Local _imprime      := .T.
Local _lCTTExc      := .T.
Local _aOrd := {}
Local _cQuery

Private _apos        := {}
Private _cCabec      := ""
Private _aDados      := {}

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite           := 80
Private tamanho          := "G"
Private nomeprog         := "ALUQDO06" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 18
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey        := 0
// Luiz Cesar - Pergunta com 10 digitos
Private cPerg       := "ALUQDO06P1"
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ALUQDO06" // Coloque aqui o nome do arquivo usado para impressao em disco            

Private cString := "PA8"

_cADMELH := GETMV("CE_ADMELH")
If !UPPER(alltrim(cUserName)) $ UPPER(_cADMELH)
   ALERT("Usuario sem permissão para acesso")
   Return
endif

// Luiz Cesar - 19/05/2009 - Criacao de Melhorias inativas
Private _dInativas := ctod(GETMV("CE_INMELH"))

VldPerg()

pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@_titulo,_cDesc1,_cDesc2,_cDesc3,.T.,_aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

_cQuery := ""
_cEol := CHR(13)+CHR(10)

_cdatai := dtos(MV_PAR01)
_cdataf := dtos(MV_PAR02)

// Luiz Cesar - Acrescimo de CC e Matricula - 31/10/2008
_cCCi   := MV_PAR05
_cCCf   := MV_PAR06
_cMatri := MV_PAR07
_cMatrf := MV_PAR08

_cCabec := "Status;Codigo_Melhoria;Matricula;Nome_Funcionario;Superior;Nome_Superior;Data_Melhoria;Centro_Custo;Descricao_CC;Tipo_Melhoria;Descricao_Tipo_Melhoria;Data_Justificativa"
  //          1       2                 3             4             5          6         7              8           9           10                11                    12

		//0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
		//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//        Melhoria: xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx                              Justificativa:  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
//        00        10                                                                                                            120             136

		//0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
		//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
_Cabec1:="Status    C.Melh  Matric Nome                                    Superior Nome                                              Data   CC Descricao                     Tipo Desc Tipo                               Dt Justif"
//        REJEITADA 999999 9999999 xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx 9999999 xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx xx/xx/xx 9999 xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx xxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx 99/99/99
_apos :={ 0,      10,    17,     25,                                      66,     74,                                         120,     129,   134,                          165, 169,                                    210}
//        1        2      3       4                                        5        6                                           7        8      9                             10    11                                    12

If ( Select ( "TRB8" ) <> 0 )
	dbSelectArea ("TRB8")
	dbCloseArea ()
Endif                       

//Felipe - 18/04/13 - Verifica se a CTT eh exclusiva ou compartilhada
dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("CTT")
If SX2->X2_MODO == "C"
	_lCTTExc := .F.
EndIf

// Luiz Cesar - 11/05/2009 - Troca PA9 por CTT
// Luiz Cesar - 13/05/2009 - Acrescimo do campo CTT_CUSTO na linha SELECT
_cQuery := "SELECT CASE WHEN PA8_A_ST='R' THEN 'REJEITADA' WHEN PA8_A_ST='A' THEN 'APROVADA' ELSE 'PENDENTE' END AS STATUS," + _cEol
_cQuery += "       PA8_A_CODM,PA8_A_MATR,FUNC.PA5_A_NOM NOMEFUNC,PA8_A_CSUP,SUP.PA5_A_NOM SUPERIOR,PA8_A_DT," + _cEol
_cQuery += "       PA8_A_CC,CTT_DESC01,PA8_A_TPM,PA7_A_DESC,PA8_A_DTJ,CTT_CUSTO," + _cEol
_cQuery += "       PA8_A_CDSC,PA8_A_DSCJ" + _cEol
_cquery += "FROM " +Retsqlname("PA8")+" PA8, " +Retsqlname("PA5")+" FUNC, " +Retsqlname("PA5")+" SUP, " 
_cQuery +=          Retsqlname("CTT")+" CTT,"  +Retsqlname("PA7")+" PA7" + _cEol
_cQuery += " WHERE PA8_FILIAL='"+xFilial("PA8")+"'" + _cEol
_cQuery += "   AND PA8_FILIAL=FUNC.PA5_FILIAL" + _cEol
_cQuery += "   AND PA8_A_MATR=FUNC.PA5_A_MATR" + _cEol
_cQuery += "   AND PA8_FILIAL=SUP.PA5_FILIAL" + _cEol
_cQuery += "   AND PA8_A_CSUP=SUP.PA5_A_MATR" + _cEol
If _lCTTExc
	_cQuery += "   AND PA8_FILIAL=CTT_FILIAL" + _cEol
EndIf
_cQuery += "   AND PA8_A_CC=CTT_CUSTO" + _cEol
_cQuery += "   AND PA8_A_TPM=PA7_A_CTP" + _cEol
_cQuery += "   AND PA8_A_DT   BETWEEN '" +_cdatai+ "' AND '"+_cDataf+"'" + _cEol
_cQuery += "   AND PA8_A_CC   BETWEEN '" +_cCCi  + "' AND '"+_cCCf+"'" + _cEol
_cQuery += "   AND PA8_A_MATR BETWEEN '" +_cMatri+ "' AND '"+_cMatrf+"'" + _cEol
_cQuery += "   AND PA8.D_E_L_E_T_<>'*'" + _cEol
_cQuery += "   AND FUNC.D_E_L_E_T_<>'*'" + _cEol
_cQuery += "   AND SUP.D_E_L_E_T_<>'*'" + _cEol
_cQuery += "   AND PA7.D_E_L_E_T_<>'*'" + _cEol
_cQuery += "   AND CTT.D_E_L_E_T_<>'*'" + _cEol

memoWrite("qrymlh.sql", _cQuery)

_cQuery := ChangeQuery(_cQuery)
DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TRB8", .F.)                  
TcSetField("TRB8","PA8_A_DT","D")
TcSetField("TRB8","PA8_A_DTJ","D")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(_Cabec1,_Cabec2,_titulo,_nLin) },_titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  22/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(_Cabec1,_Cabec2,_titulo,_nLin)

Local nOrdem

dbSelectArea("TRB8")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetRegua(RecCount())
dbGoTop()
While !TRB8->(EOF())

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If lAbortPrint
      @_nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Impressao do cabecalho do relatorio. . .                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If _nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      Cabec(_titulo,_Cabec1,_Cabec2,NomeProg,Tamanho,nTipo)
      _nLin := 8
   Endif

   // Luiz Cesar - 19/05/2009 - Tratamento Melhorias Inativas                                                  
   @_nLin, _apos[1] PSAY IF(TRB8->STATUS="PENDENTE" .AND. TRB8->PA8_A_DT<_dInativas, "INATIVA", TRB8->STATUS )
   @_nLin, _apos[2] PSAY TRB8->PA8_A_CODM
   @_nLin, _apos[3] PSAY TRB8->PA8_A_MATR
   @_nLin, _apos[4] PSAY substr(TRB8->NOMEFUNC,1,40)
   @_nLin, _apos[5] PSAY TRB8->PA8_A_CSUP
   @_nLin, _apos[6] PSAY substr(TRB8->SUPERIOR,1,45)
   @_nLin, _apos[7] PSAY TRB8->PA8_A_DT
   @_nLin, _apos[8] PSAY substr(TRB8->PA8_A_CC,1,4)
   @_nLin, _apos[9] PSAY substr(TRB8->CTT_DESC01,1,30)
   @_nLin,_apos[10] PSAY TRB8->PA8_A_TPM
   @_nLin,_apos[11] PSAY substr(TRB8->PA7_A_DESC,1,40)
   @_nLin,_apos[12] PSAY TRB8->PA8_A_DTJ

   _nLin := _nLin + 1 // Avanca a linha de impressao  
   
   if MV_PAR03=1
   
      _cMelhoria := MSMM(TRB8->PA8_A_CDSC)
      _cJustif   := MSMM(TRB8->PA8_A_DSCJ) 
      _nTm1      := MlCount(_cMelhoria,80)
      _nTm2      := MlCount(_cJustif,80)      
      
      if !empty(_nTm1)      
         _nCont := if(_nTm1>_nTm2,_nTm1,_nTm2)
         
         _nLin := _nLin + 1
         @_nLin,00 PSAY "Melhoria: "
         For _nI := 1 to _nCont
             _cLinha := Memoline (_cMelhoria,80,_nI)
             @_nLin,010 PSAY _cLinha
                       
             _cLinha := Memoline (_cJustif,80,_nI)

             if _nI = 1 .and. !empty(_cJustif)                               
                @_nLin,120  PSAY "Justificativa: "
             endif

             @_nLin,136 PSAY _cLinha

			 _nLin := _nLin + 1
			 If _nLin > 55
				_nLin :=0
                Cabec(_titulo,_Cabec1,_Cabec2,NomeProg,Tamanho,nTipo)
                _nLin := 8
			 Endif                               
         Next              
         _nLin := _nLin + 1
      endif
         
   endif

   if MV_PAR04=1 // Gera Planilha Excel
      aadd(_aDados,{IF(TRB8->STATUS="PENDENTE" .AND. TRB8->PA8_A_DT<_dInativas, "INATIVA", TRB8->STATUS ),;
                         TRB8->PA8_A_CODM,;
                         TRB8->PA8_A_MATR,;
                         TRB8->NOMEFUNC,;
                         TRB8->PA8_A_CSUP,;
                         TRB8->SUPERIOR,;
                         TRB8->PA8_A_DT,;
                         TRB8->PA8_A_CC,;
                         TRB8->CTT_DESC01,;
                         TRB8->PA8_A_TPM,;
                         TRB8->PA7_A_DESC,;
                         TRB8->PA8_A_DTJ})
   endif

   TRB8->(dbSkip()) // Avanca o ponteiro do registro no arquivo
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

If len(_aDados) > 0
	Processa( { || U_ProcExM(_aDados,_ccabec,1) } )
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³    ProcExM³ Autor ³ Luiz Cesar           ³ Data ³ 06-07-2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Processa a exportacao da planilha de trabalho para o Excel.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ProcExM(_aCont,_cCabec,_nOpcao)
LOCAL cDirDocs   := MsDocPath()
Local cArquivo := CriaTrab(,.F.)
Local cPath		:= AllTrim(GetTempPath())
Local oExcelApp
Local nHandle
Local cCrLf 	:= Chr(13) + Chr(10)
Local nX
Local _aCont
Local _nCabec

ProcRegua(Len(_aDados)+2)

nHandle := MsfCreate(cDirDocs+"\"+cArquivo+".CSV",0)

If nHandle > 0
	
	// Grava o cabecalho do arquivo
	IncProc("Aguarde! Gerando arquivo de integração com Excel...") //
//	aEval(_aCabec, {|e, nX| fWrite(nHandle, e[1] + If(nX < Len(_aCabec), ";", "") ) } )

    fWrite(nHandle,_cCabec)
	fWrite(nHandle, cCrLf ) // Pula linha
	
	For nX := 1 to Len(_aCont)
		IncProc("Aguarde! Gerando arquivo de integração com Excel...") 

			fWrite(nHandle, Transform(_aCont[nX,1],"@!") + ";" )                           // STATUS
			fWrite(nHandle, Transform(_aCont[nX,2],"@!") + ";" )                           // PA8_A_CODM
			fWrite(nHandle, Transform(_aCont[nX,3],"@!") + ";" )                           // PA8_A_MATR
			fWrite(nHandle, Transform(_aCont[nx,4],"@!") + ";" )                           // NOMEFUNC
			fWrite(nHandle, Transform(_aCont[nx,5],"@!") + ";" )                           // PA8_A_CSUP
			fWrite(nHandle, Transform(_aCont[nx,6],"@!") + ";" )                           // PA8_SUPERIOR
			fWrite(nHandle, Transform(_aCont[nx,7],"@D") + ";" )                           // PA8_A_DT
			fWrite(nHandle, Transform(_aCont[nx,8],"@!") + ";" )                           // PA8_A_CC
			fWrite(nHandle, Transform(_aCont[nx,9],"@!") + ";" )                           // CTT_DESC01
			fWrite(nHandle, Transform(_aCont[nx,10],"@!") + ";" )                          // PA8_A_TPM
			fWrite(nHandle, Transform(_aCont[nx,11],"@!") + ";" )                          // PA7_A_DESC
			fWrite(nHandle, Transform(_aCont[nx,12],"@D") + ";" )                          // PA8_A_DTJ
			fWrite(nHandle, cCrLf ) // Pula linha

	Next
	
	IncProc("Aguarde! Abrindo o arquivo...") //
	
	fClose(nHandle)
	CpyS2T( cDirDocs+"\"+cArquivo+".CSV" , cPath, .T. )
	
	If ! ApOleClient( 'MsExcel' )
		MsgAlert('MsExcel nao instalado') //
		Return
	EndIf
	
	oExcelApp := MsExcel():New()
	oExcelApp:WorkBooks:Open( cPath+cArquivo+".CSV" ) // Abre uma planilha
	oExcelApp:SetVisible(.T.)
Else
	MsgAlert( "Falha na criação do arquivo" ) //
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Luiz Cesar             ³ Data ³ 12/01/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VldPerg()

_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
aRegs := {}
//
AADD(aRegs,{cPerg,"01","Data de"   ,"","","mv_ch1","D",08,0,0,"G","","mv_par01",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Data ate"  ,"","","mv_ch2","D",08,0,0,"G","","mv_par02",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Imprime Descr. Melhoria?","","","mv_ch3","N",01,0,0,"C","","mv_par03","SIM",""   ,"","","","NAO"   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Gera planilha Excel?","","","mv_ch4","N",01,0,0,"C","","mv_par04","SIM",""   ,"","","","NAO"   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})

// Luiz Cesar - Acrescimo de CC e Matricula - 31/10/2008
AADD(aRegs,{cPerg,"05","C Custo de"    ,"","","mv_ch5","C",09,0,0,"G","","mv_par05",''   ,''   ,"","","","",""   ,""  ,"","","","","","","CTT"})
AADD(aRegs,{cPerg,"06","C Custo de"    ,"","","mv_ch6","C",09,0,0,"G","","mv_par06",''   ,''   ,"","","","",""   ,""  ,"","","","","","","CTT"})
AADD(aRegs,{cPerg,"07","Matricula de"  ,"","","mv_ch7","C",07,0,0,"G","","mv_par07",""   ,""   ,"","","","",""  ,""  ,"","","","","","","PA5","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Matricula ate" ,"","","mv_ch8","C",07,0,0,"G","","mv_par08",""   ,""   ,"","","","",""  ,""  ,"","","","","","","PA5","","","","","","","","","","",""})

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