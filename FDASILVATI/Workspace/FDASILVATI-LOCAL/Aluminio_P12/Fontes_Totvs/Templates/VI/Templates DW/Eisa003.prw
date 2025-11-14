//#include 'rwmake.ch'            // incluido pelo assistente de conversao do AP5 IDE em 04/05/01
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'EisA003.CH'
#include "fivewin.ch"
#include "tbiconn.ch"

Template Function EisA003(ParWF)   // incluido pelo assistente de conversao do AP5 IDE em 04/05/01
LOCAL bMsg
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("_DTINICIAL,_DTFINAL,_ACAMPOS,_CDIREIS,_CARQEIS,_CFILELCK")
SetPrvt("_HDLLCK,_CCHAVE,_CINDEIS,_CFILE,_HDL,_CR")
SetPrvt("_CLIN,_NPISCOFIN,_NQTFT,_NQTFT2,_NTESTE,_NVLFTLIQ")
SetPrvt("_CCODDEV,_NPISCOFIN,_NQTDEV,,_NTESTE,_NVLFTLIQ")
SetPrvt("_NVLFTBRT,_NVLFTIMP,_NVLFTST,_NVLFTDESC,")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ EISA003  ³ Autor ³ Joao Marcelo Selleiro ³ Data ³ 05/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao de um API de inteligencia - Meta de Vendas         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAEIS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

                    

//-------------- Recebe parametros externos

/*  lCreate := .T.
  lAp5    := IIF('EIS'$FunName(), .T., .F.)
                                                       	
  If lAp5
     cPerg     := 'EISA03'
     ValidPerg()
     IF !Pergunte(cPerg,.T.)
         RETURN
     ENDIF
     
	 If !MsgYESNO("Confirma a geração do Arquivo ?","Meta de Vendas")
	   Return
	 Endif
     _dtInicial := MV_PAR01
     _dtFinal   := MV_PAR02
     
     
  ELSE
     aParam    := T_EISParIXB(ParamIXB) // Tratamento dos parametros recebi7dos
	  
     IF LEN(aParam) = 0
        _cFile := "EISA003.LOG"
        IF FILE(_cFile)
           fErase(_cFile)
        ENDIF

        _hDL   := fCreate(_cFile, 0)
        _CR    := CHR(13) + CHR(10)

        _cLin := "SIGAEIS - LOG de Registro" + _CR + _CR
        fWrite(_hdl,_cLin)

        _cLin := "Erro no parametro informado" + _CR + _CR
        fWrite(_hdl,_cLin)

        _cLin := ParamIXB + _CR + _CR
        fWrite(_hdl,_cLin)

        _cLin := "Em "+ DTOC(DATE()) + " as " + TIME() + _CR
        fWrite(_hdl,_cLin)
        fClose(_hdl)

        RETURN .T.
     ENDIF
		
     _dtInicial := CTOD(aParam[1])
     _dtFinal   := CTOD(aParam[2])
 ENDIF                                        
*/
lAp5:=.F.
If Select("SX6") = 0 //via Job
  Prepare Environment Empresa ParWf[1] Filial ParWF[2]
  if Len(ParWF) < 3
    _dtInicial := CTOD("01/01/"+STR(YEAR(dDataBase)))
    _dtFinal   := dDataBase
  else  
    _dtInicial := CTOD(ParWF[3])
    _dtFinal   := CTOD(ParWF[4])
  endif

else //via Protheus
  lAP5 := .T.
  cPerg     := 'EISA03'
  IF !Pergunte(cPerg,.T.)
    RETURN
  ENDIF
   
  If !MsgYESNO("Confirma a geração do Arquivo ?","Meta de Vendas")
    Return
  Endif

  _dtInicial := MV_PAR01
  _dtFinal   := MV_PAR02

endif

ChkTemplate("VIMETAS")

//-------------- Checa se existem os parametros principais da rotina
lErr :=  CheckMV()  
IF lErr
   RETURN Nil
ENDIF


//------------ ARQUIVO DE LOG
   _cFile := "EISA003.LOG"
   IF FILE(_cFile)
   	fErase(_cFile)
   ENDIF         
   
   _hDL   := fCreate(_cFile, 0)
   _CR    := CHR(13) + CHR(10)

   _cLin := "META DE VENDAS [EISA003] - Log de Registro" + _CR + _CR
   fWrite(_hdl,_cLin)

   _cLin := "Data Inicio  : "+ DTOS(_dtInicial) + _CR
   fWrite(_hdl,_cLin)
   _cLin := "Data Final   : "+ DTOS(_dtFinal)   + _CR + _CR
   fWrite(_hdl,_cLin)

   _cLin := "Hora Inicio  : "+ DTOC(DATE()) + " as " + TIME() + _CR
   fWrite(_hdl,_cLin)
                                          
//------ BUSCA O CODIGO DE CADA NIVEL
   cCodNivel1 := SUBST(GetMv("MV_EISNIV1"),1,2)
   cCodNivel2 := SUBST(GetMv("MV_EISNIV2"),1,2)
   cCodNivel3 := SUBST(GetMv("MV_EISNIV3"),1,2)
   cCodNivel4 := SUBST(GetMv("MV_EISNIV4"),1,2)
   cCodValor  := SUBST(GetMv("MV_EISVLR"),1,2)

//------ ABRE OS ARQUIVOS E INDICES
  
   DBSelectArea("LG1")
   DBSetOrder(1) 

   DBSelectArea("SF4")
   DBSetOrder(1)

   DbSelectArea("SF2")
   DbSetOrder(1)

   DbSelectArea("SA1")
   DbSetOrder(1)

//   bMsg := {|msg| MsProcTxt(msg)}

//   MSAguarde({|| a003Proc(bMsg)}, STR0001)       // Processando . . .

	a003Proc()
   
   _cLin := "Hora Termino : "+ DTOC(DATE()) + " as " + TIME()
   fWrite(_hdl,_cLin)
   fClose(_hdl)

   ConOut( "Template Meta de Vendas Finalizado ")
   RETURN   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A003PROC   ºAutor  ³Microsiga           º Data ³  06/07/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//------ LEITURA DE NOTA FISCAL DE VENDA
Static FUNCTION a003PROC(bMsg)

   DBSelectArea("SD2")
//   if "AP6" $ cVersao 
//     DbSetOrder(4)
//   else          
   DbSetOrder(5)
//   endif  
   Dbseek(xFilial("SD2")+DTOS(_dtInicial),.T.)

   While !Eof() .AND. SD2->D2_FILIAL  == xFilial("SD2") .AND. ;
                      SD2->D2_EMISSAO <= _dtFinal
      
//      IF lAP5                
//      	Eval(bMsg, 'SD2 - ' + STR0002 + DTOC(SD2->D2_EMISSAO) + ' ' + STR0003 + SD2->(D2_DOC+ ' ' +D2_SERIE)) // 'Data / NF 
//      ENDIF
                     
      IF !SD2->D2_TIPO $ "N|C" .OR. SD2->D2_ORIGLAN == "LF" .OR. SD2->D2_TP # "PA"
         Dbskip()
         Loop
      Endif

      DbSelectArea("SF4")
      DbSeek(xFilial("SF4")+SD2->D2_TES)

      IF SF4->F4_DUPLIC # "S"
         DbSelectArea("SD2")
         DbSkip()
         Loop
      ENDIF

      DbSelectArea("SF2")
      IF DbSeek(SD2->(D2_FILIAL+D2_DOC+D2_SERIE))
         DbSelectArea("SA1")
         DbSeek(xFilial("SA1")+SF2->(F2_CLIENTE+F2_LOJA))

         cNivel1  := VerNivel(cCodNivel1,"SD2")
         cNivel2  := VerNivel(cCodNivel2,"SD2")
         cNivel3  := VerNivel(cCodNivel3,"SD2")
         cNivel4  := VerNivel(cCodNivel4,"SD2")
         nValor   := VerValor(cCodValor ,"SD2")

         DBSelectArea("LG1")
         IF DBSeek(xFilial("LG1")+ cNIVEL1 + cNIVEL2 + cNIVEL3 + cNIVEL4)
            RECLOCK("LG1", .F.)
            LG1->LG1_REALIZ  += nValor
            MSUNLOCK()
         ENDIF
      ENDIF

      DBSelectArea("SD2")
      dbSkip()
   End

//---------------- DEVOLUCAO

   DBSelectArea("SD1")
   DbSetOrder(6)
   DBSeek(xFilial("SD1")+DTOS(_dtInicial),.T.)

   While !Eof() .AND. SD1->D1_FILIAL == xFilial("SD1") .AND. SD1->D1_DTDIGIT <= _dtFinal
   
//      IF lAP5                
//      	Eval(bMsg, 'SD1 - ' + STR0002 + DTOC(SD1->D1_DTDIGIT) + ' ' + STR0003 + SD1->(D1_DOC+ ' ' +D1_SERIE)) // 'Data / NF 
//      ENDIF
      
      If SD1->D1_TIPO # "D" .or. SD1->D1_NFORI == Space(06) .or. D1_ORIGLAN == "LF" .or. D1_TP # "PA"
         DbSelectArea("SD1")
         DbSkip()
         Loop
      Endif

      DBSelectArea("SA1")
      If !Dbseek(xFILIAL("SA1")+SD1->D1_FORNECE+SD1->D1_LOJA)
          Dbselectarea("SD1")
          Dbskip()
          Loop
      Endif

      DbSelectArea("SF4")
      DbSeek(xFilial("SF4")+SD1->D1_TES)

      IF SF4->F4_DUPLIC # "S"
         DbSelectArea("SD1")
         DbSkip()
         Loop
      ENDIF

      DbSelectArea("SF2")
      IF DbSeek(SD1->(D1_FILIAL+D1_NFORI+D1_SERIORI))
         DbSelectArea("SA1")
         DbSeek(xFilial("SA1")+SF2->(F2_CLIENTE+F2_LOJA))

         cNivel1  := VerNivel(cCodNivel1,"SD1")
         cNivel2  := VerNivel(cCodNivel2,"SD1")
         cNivel3  := VerNivel(cCodNivel3,"SD1")
         cNivel4  := VerNivel(cCodNivel4,"SD1")
         nValor   := VerValor(cCodValor ,"SD1")

         DBSelectArea("LG1")
         IF DBSeek(xFilial("LG1")+ cNIVEL1 + cNIVEL2 + cNIVEL3 + cNIVEL4)
            RECLOCK("LG1", .F.)
            LG1->LG1_REALIZ  -= nValor
            MSUNLOCK()
         ENDIF

         MSUNLOCK()
      EndIf

      DBSelectArea("SD1")
      dbSkip()
   EndDo

   RETURN 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ VerNivel   ³Autor³ Joao Marcelo Selleio         ³ 05/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Busca o conteudo correto de acordo com parametros          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VerNivel(cCodNivel,cTabela)

Local cCampo := ""

DO CASE
   CASE cCodNivel == "01"                 // DATA DE EMISSAO
        IF cTabela == "SD2"
           cCAMPO :=  SUBST(DTOS(SD2->D2_EMISSAO),1,4)+ SUBST(DTOS(SD2->D2_EMISSAO),5,2) + "01"
        ELSEIF cTabela == "SD1"
           cCAMPO := SUBST(DTOS(SD1->D1_DTDIGIT),1,4)+ SUBST(DTOS(SD1->D1_DTDIGIT),5,2) + "01"
        ENDIF

   CASE cCodNivel == "02"                 // VENDEDORES
        cCAMPO := SF2->F2_VEND1

   CASE cCodNivel == "03"                 // PRODUTOS
        IF cTabela == "SD2"
           cCAMPO := SD2->D2_COD
        ELSEIF cTabela == "SD1"
           cCAMPO := SD1->D1_COD
        ENDIF

   CASE cCodNivel == "04"                 // GRUPO DE PRODUTOS
        IF cTabela == "SD2"
           cCAMPO := SD2->D2_GRUPO
        ELSEIF cTabela == "SD1"
           cCAMPO := SD1->D1_GRUPO
        ENDIF

   CASE cCodNivel == "05"                 // ESTADO DO CLIENTE
        cCAMPO := SA1->A1_EST

   CASE cCodNivel == "06"                 // REGIAO DO CLIENTE
        cCAMPO := SA1->A1_REGIAO

   CASE cCodNivel == "07"                 // CODIGO DO CLIENTE
        cCAMPO := SA1->(A1_COD+A1_LOJA)

   CASE cCodNivel == "08"                 // CGC DO CLIENTE
        cCAMPO := SUBST(SA1->A1_CGC,1,8)
ENDCASE

RETURN cCAMPO

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ VerValor   ³Autor³ Joao Marcelo Selleio         ³ 05/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Busca o conteudo correto de acordo com parametros          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VerValor(cCodValor,cTabela)

Local nCampo := 0

DO CASE
   CASE cCodValor == "01"               // QUANTIDADE 1 UM
        IF cTabela == "SD2"
           nCAMPO := SD2->D2_QUANT
        ELSEIF cTabela == "SD1"
           nCAMPO := SD1->D1_QUANT
        ENDIF

   CASE cCodValor == "02"               // QUANTIDADE 2 UM
        IF cTabela == "SD2"
           nCAMPO := SD2->D2_QTSEGUM
        ELSEIF cTabela == "SD1"
           nCAMPO := SD1->D1_QTSEGUM
        ENDIF

   CASE cCodValor == "03"               // VALOR TOTAL
        IF cTabela == "SD2"
           nCAMPO := SD2->D2_TOTAL
        ELSEIF cTabela == "SD1"
           nCAMPO := SD1->D1_TOTAL
        ENDIF

   CASE cCodValor == "04"               // VALOR TOTAL S/ICM  S/IPI
        IF cTabela == "SD2"
           nCAMPO := SD2->(D2_TOTAL - D2_VALICM - D2_VALIPI)
        ELSEIF cTabela == "SD1"
           nCAMPO := SD1->(D1_TOTAL - D1_VALICM - D1_VALIPI)
        ENDIF
ENDCASE

RETURN nCAMPO



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CheckMV   ³ Autor ³ Joao Marcelo Selleiro ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica a existencia dos s parametros do programa no SX6  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static FUNCTION CheckMV()                                                                

// DEVE EXISTIR ESTE PARAMETRO, CASO CONTRARIO ABORTAR ROTINA
IF !ExisteSX6("MV_EISNIV1") .OR. !ExisteSX6("MV_EISNIV2") .OR. !ExisteSX6("MV_EISNIV3") .OR. !ExisteSX6("MV_EISNIV4")
    RETURN .T.
ENDIF
RETURN .F.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³Funcao    ³EIS_ParamIXB 												  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
                                       
Static Function EIS_ParamIXB(ParamIXB)
LOCAL wParam1, wParam2, wParam3, dPar1, dPar2, cPar3, nPos1, nPos2
LOCAL	aParam
 	
	nPos1    := AT(",",ParamIXB)

	aParam	:= {}	
	IF nPos1 > 0 
		wParam1 := TRIM(SUBSTR(ParamIXB,1,nPos1 - 1))
		wParam2 := TRIM(SUBSTR(ParamIXB,nPos1 + 1,LEN(ParamIxb)-nPos1))

		dPar1	:= EIS_FormatoData(wParam1)
		dPar2	:= EIS_FormatoData(wParam2)

 		AADD(aParam, dPar1)
		AADD(aParam, dPar2)
	ENDIF

	RETURN aParam

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³Funcao    ³EIS_FormatoData 											  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function EIS_FormatoData(wParam)
LOCAL w1Param, nPos1, nPos2
LOCAL	wDia, wMes, wAno, dDia, dMes, dAno, nDia, nMes, nAno, dParam

	nPos1    := AT("/",wParam)
	nPos2		:= RAT("/",wParam)
	
	wDia 		:= SUBSTR(wParam,1,nPos1 - 1)
	wMes  	:= SUBSTR(wParam,nPos1 + 1,(nPos2 - nPos1)-1)
	wAno		:=	SUBSTR(wParam,nPos2 + 1)

	dDia		:= STRZERO(DAY(DATE()),2)                                                         
	dMes		:= STRZERO(MONTH(DATE()),2)                                                         
	dAno		:= STRZERO(YEAR(DATE()),4)
	
	dDia		:= IIF('DD'  $ wDia, STRTRAN(wDia,'DD'  ,dDia),wDia)
	dMes		:= IIF('MM'  $ wMes, STRTRAN(wMes,'MM'  ,dMes),wMes)
	dAno		:= IIF('YYYY'$ wAno, STRTRAN(wAno,'YYYY',dAno),wAno)  // wAno

	nDia		:= &dDia
	nMes		:= &dMes
	nAno		:= &dAno

  DO CASE
	   
    CASE  nMes  < 1
        nMes  := 12 + nMes
        nAno  := nAno - 1
    CASE  nMes  > 12
        nMes  := nMes - 12
        nAno  := nAno + 1     
  ENDCASE
                
   dMes	:= TRIM(STRZERO(nMes,2))
   dAno	:= TRIM(STRZERO(nAno,4))
                
	DO CASE
		CASE	dMes $ '01,03,05,07,08,10,12'
				IF nDia < 1
					nDia := 31
				ENDIF
				IF nDia > 31
					nDia := 1
				ENDIF
		
		CASE	dMes $ '04,06,09,11'
				IF nDia < 1
					nDia := 30
				ENDIF
				IF nDia > 30
					nDia := 1
				ENDIF

		CASE	dMes $ '02'
				IF nDia < 1
					nDia := 28
					IF MOD(nAno , 2) == 0
						nDia := 29
					ENDIF
				ELSE
					IF nDia > 28
						nDia := 1
						IF MOD(nAno , 2) == 0
							nDia := 29
						ENDIF
					ENDIF
				ENDIF
	ENDCASE  
	
  dDia   := TRIM(STRZERO(nDia,2))
	dParam	:= CTOD(dDia + "/" + dMES + "/" + dANO)
	
  RETURN dParam 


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
Local cAlias  := Alias(),i,j

cPerg   := PADR(cPerg,6)

//------------ Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aRegs   := {}

If "5.07" $ cVersao
	AAdd(aRegs,{cPerg,"01","Data De            ?","mv_ch1","D", 8,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
	AAdd(aRegs,{cPerg,"02","Data Ate           ?","mv_ch2","D", 8,0,0,"G","","mv_par02","","","","","","","","","","","","","","",""})
Else
	AAdd(aRegs,{cPerg,"01","Data De            ?","Data De            ?","Data De            ?","mv_ch1","D", 8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AAdd(aRegs,{cPerg,"02","Data Ate           ?","Data Ate           ?","Data Ate           ?","mv_ch2","D", 8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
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

User Function Tst_Meta()
  T_EISA003({'01','01'})
Return .T.

