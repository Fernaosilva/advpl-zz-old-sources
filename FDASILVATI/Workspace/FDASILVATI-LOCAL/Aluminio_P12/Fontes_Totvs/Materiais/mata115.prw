#Include "Mata115.ch"
#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATA115  ³ Autor ³ Gilson do Nascimento   ³ Data ³ 24/08/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Digitacao de Conhecimento de Frete              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Rodrigo Sartor³24/09/98³17699A³Habilitado para gerar custo no CQ        ³±±
±±³  Edson  M.   ³30/11/98³18767A³Acerto para suportar mais de 100 itens.  ³±±
±±³Ana Claudia   ³22/12/98³XXXXXX³Inclusao de IFDEF SHELL.                 ³±±
±±³Fernando Joly ³08/02/99³XXXXXX³Permitir a  escolha do  Almoxarifado para³±±
±±³              ³        ³      ³Produtos Rejeitados pelo CQ (a118GravaD3)³±±
±±³Rodrigo Sartor³10/02/99³19856A³Acerto nos parametros ICMS retido        ³±±
±±³Fernando Joly ³09/03/99³XXXXXX³Caracterizar a Mov. como Conhec. de Frete³±±
±±³Fernando Joly ³15/04/99³XXXXXX³Acerto de Macro para o PROTHEUS          ³±±
±±³Fernando Joly ³11/06/99³21842A³Zerar Quantidade na 2a unidade de medida ³±±
±±³Cesar Valadao ³29/07/99³22423A³Correcao nos arredondamentos             ³±±
±±³Alves         ³16/11/99³xxxxxx³Preparando mata115 a ser executado a     ³±±
±±³              ³        ³      ³partir de rotinas automaticas            ³±±
±±³Cesar Valadao ³22/11/99³25057A³Correcao de Duplicidade de Regs no SD3.  ³±±
±±³              ³        ³      ³Revisao de Entradas e Saidas no CQ.      ³±±
±±³Leonardo      ³18/02/00³xxxxxx³Substituir diretiva SPANISH por cPaisLoc ³±±
±±³Rubens Pante  ³30/03/01³xxxxxx³Feita localizacao do programa.           ³±±
±±³Sergio Camurca³23/08/01³xxxxxx³Correcao na Chamada ao Arquivo Perguntas ³±±
±±³              ³        ³      ³(MTA101) via comando SET KEY             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATA115(aAutoCab,aAutoItens)
LOCAL cMarca							// Variavel utilizada no controle das marcas
LOCAL cFiltraSF1
LOCAL aIndexSF1	:= {}
Local i

If cPaisLoc <> "BRA"
	Aviso('',STR0013,{'OK'},2,STR0014) //Use a rotina de inclusao de notas de entrada, selecionado o tipo FRETE, para incluir notas fiscais de FRETE. ### 'Rotina fora de uso'
	Return
Endif


PRIVATE bFiltraBrw := {|| Nil}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caracteriza a Movimentacao como Conhecimento de Frete        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lConFrete := .T.
Private lConImp   := .F.

PRIVATE lRefresh := .T.
PRIVATE aSalvaBase[900]				// Array utilizado para NF com mais de 99 itens
PRIVATE lMat115:=lAbandona:=.F.
PRIVATE cTes
PRIVATE aNotas := {}
PRIVATE cCadastro:=OemToAnsi(STR0008)	// "Nt Conhecimento de Frete"
Private lA115Aglut := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis usadas no MATA100.PRG                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCalcImpV:= GETMV("MV_GERIMPV")      // Internacionaliza‡„o
PRIVATE lIntegracao := .F.
PRIVATE cTipoNf:='E'
PRIVATE cNota:=""
Private l115Auto := (aAutoCab <> nil .and. aAutoItens <> nil)
Private aAutoNota
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia do parametro dos impostos variaveis.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÄÄÄÙ
If cPaisLoc != "BRA"
      PRIVATE aImpVarSF1 := {}, aImpVarSD1 := {0,0,0,0,0,{}}
      PRIVATE aImpVarDup := {}, aDescontos := {}
      PRIVATE cNFOri := Space(6), cSerieOri := Space(3)
      PRIVATE cCF := Space(3), nAliqImp := 0
      PRIVATE nValNeg := 0.00, nSeguro := 0.00
      PRIVATE aFieldTotais:={}, aHeadTotais:={}, aColsTotais:={}, aColsLbx1:={}
      PRIVATE aFieldImpostos:={}, aHeadImpostos:= {}, aColsImpostos:={}, aColsLbx2:={}
      PRIVATE aFieldLivros:={}, aHeadLivros:= {}, aColsLivros:={}, aColsLbx3:={}
      PRIVATE oLbx1, oLbx2, oLbx3
      PRIVATE aImps := {}, aRecnoSCM := {}
      PRIVATE l100 := .T.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina := { { STR0001,"PesqBrw", 0 , 1},;    	//"Pesquisar"
							{ STR0009,"A100Visual" ,0,2 } }		//"Visualizar"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³   Parametros                                     ³
//³   ==========                                     ³
//³   01 -  Data Inicial         mv_par01            ³
//³   02 -  Data Final           mv_par02            ³
//³   03 -  Quanto a Nota        mv_par03 GeraXExclui³
//³   04 -  Fornecedor/Cliente   mv_par04            ³
//³   05 -  Loja                 mv_par05            ³
//³   06 -  Considera Notas      mv_par06 DevXNormal ³
//³   07 -  Aglutina produtos    mv_par07 Sim x Nao  ³
//³   08 -  Estado NF de Frete   mv_par08            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(Pergunte("MTA117",.T.))
   Return
EndIf
If !(l115Auto)
	cMv_PAR01 := MV_PAR01
	cMv_PAR02 := MV_PAR02
	cMv_PAR03 := MV_PAR03
	cMv_PAR04 := MV_PAR04
	cMv_PAR05 := MV_PAR05
	cMv_PAR06 := MV_PAR06
	cMv_PAR08 := MV_PAR08
Else
	cMv_PAR01 := aAutoCab[1,2]
	cMv_PAR02 := aAutoCab[2,2]
	cMv_PAR03 := aAutoCab[3,2]
	cMv_PAR04 := aAutoCab[4,2]
	cMv_PAR05 := aAutoCab[5,2]
	cMv_PAR06 := aAutoCab[6,2]
	cMv_PAR08 := aAutoCab[8,2]
	aAutoNota := aClone(aAutoItens)
EndIf

cNota:=IIF(cMv_PAR06==1,"N","BD")

If !(l115Auto)
	lAglutina := Iif(mv_par07==1,.T.,.F.)
Else
	lAglutina := Iif(aAutoCab[7,2]==1,.T.,.F.)
EndIf
lA115Aglut := lAglutina
If cMv_PAR03 == 1
   AADD(aRotina, { OemToAnsi(STR0003),"A115Esto"  , 0 , 5})    //"Exclui NF Frete"
Else
   AADD(aRotina, { OemToAnsi(STR0004),"A115Nota"  , 0 , 6})    //"Gera Conhec."
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF1")
dbSetOrder(1)
cFiltraSF1	:= A115For()
bFiltraBrw 	:= {|| FilBrowse("SF1",@aIndexSF1,@cFiltraSF1) }
Eval(bFiltraBrw)

If BOF() .and. EOF()
   HELP(" ",1,"RECNO")
Else
   While .T.
      If cMV_PAR03==2
         If !Pergunte("MTA115",.T.)
            Return
         Endif
      Else
         Pergunte("MTA115",.F.)
      Endif

      If !(l115Auto)
	   	lForm115    := IIf(mv_par02==1,.T.,.F.)
  	   	cNFiscal    := mv_par03
      	cSerie      := mv_par04
      	ca100For    := mv_par05
      	cLoja       := mv_par06
      	cTes        := mv_par07
      	dDEmissao   := dDataBase
      	nBsRetFrete := mv_par08
      	nIcmRetFrete:= mv_par09
      Else
      	lForm115    := If (aAutoCab[10,2]==1,.T.,.F.)
      	cNFiscal    := aAutoCab[11,2]
      	cSerie      := aAutoCab[12,2]
      	ca100For    := aAutoCab[13,2]
      	cLoja       := aAutoCab[14,2]
      	cTes        := aAutoCab[15,2]
      	dDEmissao   := dDataBase
        nBsRetFrete := aAutoCab[16,2]
        nIcmRetFrete:= aAutoCab[17,2]
      EndIf

      If Empty(cTes)
         Help(" ",1,"A115TES")
			If ( l115Auto )
				Return
			EndIf
         Loop
      Endif

      If Empty(cNFiscal) .And. !lForm115
         Help(" ",1,"F1_DOC")
			If ( l115Auto )
				Return
			EndIf
         Loop
      Endif
      If l115Auto
      	If aAutoCab[9,2] <= 0
         	Help(" ",1,"A115VL")
				If ( l115Auto )
					Return
				EndIf
				Loop
			EndIf
		Else
      	If mv_par01 <= 0
      	   Help(" ",1,"A115VL")
				If ( l115Auto )
					Return
				EndIf
      	   Loop
      	Endif
      Endif

      dbSelectArea("SF4")
      dbSetOrder(1)
      If !(dbSeek(xFilial("SF4")+cTes))
         Help(" ",1,".MTA11506.")
         dbSelectArea("SF1")
			If ( l115Auto )
				Return
			EndIf
         Loop
      Else
         If cPaisLoc <> "BRA".And.SF4->F4_ESTOQUE # "S"
            If !MsgYesNo(OemtoAnsi(STR0011),OemToAnsi(STR0012)) //"El TES ingresado no actualiza Stocks, lo que significa que " + CHR(10)+CHR(13)+"tampoco actualizar  costos. "+CHR(10)+CHR(13)+"¨ Desea continuar con este TES ? " # "Modifique el TES"
               Loop
            Endif
         Endif
      EndIf

      If cMv_Par03 == 2

 		  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 		  	//³ Abre o arquivo SF1 sem filtros com outro Alias.              ³
 			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         ChkFile("SF1",.F.,"ARQF1")
			dbSelectArea("ARQF1")
            dbSetOrder(1)
		 	#IFDEF SHELL
				If dbSeek(xFilial("SF1")+cNFiscal+cSerie+ca100For+cLoja) .and. ARQF1->F1_CANCEL !="S"
                    HELP(" ",1,"A100EXIST")
					dbSelectArea("ARQF1")
					dbCloseArea()
					dbSelectArea("SF1")
                    Loop
                Endif
            #ELSE
				If dbSeek(xFilial("SF1")+cNFiscal+cSerie+ca100For+cLoja)
                If cPaisLoc == "BRA"
                    HELP(" ",1,"A100EXIST")
					dbSelectArea("ARQF1")
					dbCloseArea()
					dbSelectArea("SF1")
					If ( l115Auto )
						Return
					EndIf
                    Loop
                Else
                  While !EOF().And.xFilial("SF1")+cNFiscal+cSerie+ca100For+cLoja==;
                                    F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA
                     If Alltrim(F1_ESPECIE) $ "NF!FT!  "
                        Exit
                     Endif
                     DbSkip()
                  Enddo
                  If !EOF().And.xFilial("SF1")+cNFiscal+cSerie+ca100For+cLoja==;
                                  F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA.And.Alltrim(F1_ESPECIE) $ "NF!FT!  "
                     HELP(" ",1,"A118EXIST")
                     dbSelectArea("ARQF1")
                     dbCloseArea()
                     dbSelectArea("SF1")
                     If ( l115Auto )
						Return
                     EndIf
                     Loop
                  Endif
               Endif
            Endif
		 	#ENDIF
 		  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 		  	//³ Restaura a integridade.                                      ³
 			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("ARQF1")
			dbCloseArea()
			dbSelectArea("SF1")
      EndIf

      cMarca := GetMark()
      lInverte:= .F.
      Altera := .F.
      Inclui := .F.
      cCpoBase := NIL
	  #IFDEF SHELL
		If cMv_Par03 == 2
			 MarkBrow("SF1","F1_OK","F1_CANCEL",,,cMarca)
		Else
			 mBrowse( 6, 1,22,75,"SF1",,"F1_CANCEL")
		EndIf
      #ELSE
		If l115Auto
			A115Nota("SF1",,3,cMarca)
		Else
			If cMv_Par03 == 2
                If cPaisLoc != "BRA"                                
                	SetKey( VK_F12,{ || pergunte("MTA101",.T.) } ) 
                EndIf

                 MarkBrow("SF1","F1_OK","",,,cMarca)
			Else
				 mBrowse( 6, 1,22,75,"SF1")
			EndIf
		EndIf

	  #ENDIF
      Exit
   End
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada apos a escolha das notas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock('MT115MRK')
	ExecBlock('MT115MRK', .F., .F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza o uso da funcao FilBrowse e retorna os indices padroes.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
EndFilBrw("SF1",aIndexSF1)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A115Nota ³ Autor ³ Gilson do Nascimento  ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializa array's aHeader e aCols pelo arquivo SD1        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MatA115                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION A115Nota(cAlias,cCampo,nOpcE,cMarca,lInverte)
LOCAL dDataFec := If(FindFunction("MVUlmes"),MVUlmes(),GetMV("MV_ULMES"))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aTELA[0][0],aGETS[0],aHeader[0],Continua:=.F.,nOpc:=3,aDUPL[0],nUsado:=0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificar data do ultimo fechamento em SX6.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If dDataFec >= dDataBase
   Help ( " ", 1, "FECHTO" )
   Return .T.
EndIf

PRIVATE cTipo:="C",cES:="E",cFormul:="N",cEspecie:=Space(5)
PRIVATE cNumero
PRIVATE cArquivo:="", lLancPad50 := lLancPad60 := .F., cLoteFat:=""
PRIVATE nHdlPrv:=1,nTotal:=0,cLoteCom,nLinha:=2,nMoedaCor:=1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona arquivo de Fornecedores (Transportadora) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA2")
dbSetOrder(1)
If !dbSeek(xFilial()+cA100For+cLoja)
   Help(" ",1,"NOTRANSP")
   Return(.F.)
Endif
If !( l115Auto )
	Processa({|lEnd| A115Monta(cMarca)})
Else
	A115Monta(cMarca)
EndIf

If !(l115Auto)
	CloseBrowse()   // Volta para o Menu
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FA115Monta   ³ Autor ³ Cristina M. Ogura  ³ Data ³ 23/11/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta o aCols e aHeader do SF1                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA115                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A115Monta(cMarca)
LOCAL cChave,i
LOCAL nOpcA := 0, oDlg
LOCAL nReg  := 0
Local x     := 0
Local nY    := 0
Local nAux01:= 0
LOCAL nDif, nDifIcms, nDifBase, nDifIPI, nDifBIPI
Local nPosBase:=0
Local cMV_Estado:=GetMV("MV_ESTADO"),cMV_Norte:=GetMV("MV_NORTE")
Local nPosBIpi:=0
Local cLocCQ:=GetMV("MV_CQ")
Local aSaldoCQ:={}
Local lM115SKIP	:= ExistBlock("M115SKIP")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variavel usado para Pto.de Entrada apos gravacao.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSavAcols:={},nMaxItem:=GetMV("MV_NUMITEN"),ncw:=1
Local lMTA115I:=(ExistBlock("MTA115I"))
If Type("l115Auto") == "U" .or. !(l115Auto)
	ProcRegua(SF1->(RecCount())*5)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aHeader para GetDados() SD1              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSeek("SD1")

nPosOP		:=0
nPosProduto	:=0
nPosTotal 	:=0
nPosUnit	:=0
nPosVICM 	:=0
nPosICM 	:=0
nPosTes		:=0
nPosIPI		:=0
nPosVIPI	:=0
nPosCFO		:=0
nPosLoc		:=0
nPosNumCQ	:=0

aCPOS2:={"D1_TOTAL","D1_PICM","D1_IPI","D1_CONTA","D1_CC","D1_VALICM","D1_CF","D1_TES","D1_BASEICM","D1_BASEIPI","D1_VALIPI"}
While !Eof() .And. (x3_arquivo == "SD1")
   IF x3uso(x3_usado) .AND. cNivel >= x3_nivel
      nUsado++
      AADD(aHeader,{ TRIM(x3titulo()), x3_campo, x3_picture,;
                x3_tamanho, x3_decimal, x3_valid,;
                x3_usado, x3_tipo, x3_arquivo, x3_context } )
		If x3_propri =="U" .And. x3_visual != "V"
			AADD(aCpos2,Alltrim(x3_campo))
		EndIf
		If Subs(alltrim(x3_campo),3) == "_COD"
			nPosProduto := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_OP"
			nPosOP    := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_TOTAL"
			nPosTotal := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_VUNIT"
			nPosUnit  := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_VALICM"
			nPosVICM  := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_PICM"
			nPosICM  := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_TES"
			nPosTES  := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_VALIPI"
			nPosVIPI  := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_IPI"
			nPosIPI  := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_CF"
			nPosCFO  := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_BASEIPI"
			nPosBIPI := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_LOCAL"
			nPosLoc  := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_NUMCQ"
			nPosNumCQ  := nUsado
		Endif
	EndIf
   dbSkip()
EndDo

If cPaisLoc <> "BRA"  // somente consiste campos que nao sao de impostos Brasileiros
   If nPosProduto==0.or.nPosTotal==0.or.nPosUnit==0.or.nPosLoc==0.or.;
      nPosTES==0.or.nPosCFO==0.Or.nPosNumCQ==0
      Return .T.
   EndIf
Else
   If nPosOP==0.or.nPosProduto==0.or.nPosTotal==0.or.nPosUnit==0.or.;
      nPosLoc==0 .or.nPosVICM==0.or.nPosICM==0.or.nPosIPI==0.or.;
      nPosVIPI==0.or.nPosTES==0.or.nPosCFO==0.Or.nPosNumCQ==0
      Return .T.
   Endif
EndIf

dbSelectArea("SF1")
dbSeek(xFilial())
If ( Type("l115Auto") == "U" .or. !l115Auto )
    ProcRegua(RecCount())
EndIf

nCnt := 0
nD1VIcms:=0
nD1Total:=0
aPosSD1 := {}
aPosSF1 := {}

While !Eof() .and. xFilial() == F1_FILIAL   
   If ( Type("l115Auto") == "U" .or. !l115Auto )
      IncProc()
      IF !IsMark("F1_OK",cMarca,lInverte)
         dbSkip()
         Loop
      Endif
      If lM115SKIP
         If !ExecBlock("M115SKIP",.f.,.f.)
            dbSkip()
            Loop
         EndIf
      EndIf
   Else
      For i := 1 to Len(aAutoNota)
         nPosNota := ascan(aAutoNota[i],{|x| Upper(x[2]) == Upper(F1_DOC+F1_SERIE)})
         If ( nPosNota > 0 )
            Exit
         EndIf
      Next
      If !(nPosNota > 0)
         dbSkip()
         Loop
      EndIf
   Endif

   If cPaisLoc <> "BRA" //Bruno
      If !(Alltrim(SF1->F1_ESPECIE) $ "FT!NF!  ")
         DbSkip()
         Loop
      Endif
   Endif

   #IFDEF SHELL
		If ( F1_CANCEL == "S" )
			DbSkip()
			Loop
		EndIf
   #ENDIF

   AADD(aNotas,SF1->F1_DOC+SF1->F1_SERIE)
   AADD(aPosSF1,Recno())
   dbSelectArea("SF1")
   cSeek := SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
   dbSelectArea("SD1")
   cAlias:=alias()
   dbSetOrder(1)
   dbSeek(xFilial()+cSeek)
   While !Eof() .And. D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA == xFilial()+cSeek
      If !Empty(D1_ORIGLAN)
         dbSkip()
         Loop
      Endif
      If cPaisLoc <> "BRA" //Bruno
         If Alltrim(SF1->F1_ESPECIE) <> Alltrim(SD1->D1_ESPECIE)
            DbSkip()
            Loop
         Endif
      Endif

      #IFDEF SHELL
            If ( D1_CANCEL == "S" )
                DbSkip()
                Loop
            EndIf
      #ENDIF

      AADD(aPosSD1,Recno())
      nCnt++
      nD1Total += D1_TOTAL
      nD1VIcms += D1_VALICM
      dbSkip()
   End
   dbSelectArea("SF1")
   dbSkip()
End

If nCnt == 0
   cAlias := "SF1"
   Return .T.
Endif

PRIVATE aCOLS := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a aCols com os dados do SD1                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nDif:=0
nDifIcms:=0
nDifBase:=0
nDifIPI:=0
nDifBIPI:=0
For x:=1 to Len(aPosSD1)
   dbSelectArea("SD1")
   dbGoTo(aPosSd1[x])               // Posiciona no SD1
   nElem115 := aScan(aCols, {|x| x[nPosProduto]+x[nPosLoc]+x[nPosOP]+x[nPosNumCQ]==D1_COD+D1_LOCAL+D1_OP+D1_NUMCQ})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se a pergunta "Aglutina produtos" estiver com nao, sempre    ³
	//³ cria um elemento no array, mesmo que ja' exista.             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If nElem115 == 0 .Or. !lA115Aglut
      AADD(aCols,ARRAY(nUsado+1))
      nElem115:=Len(aCols)
      For ny:=1 to Len(aHeader)
         If aHeader[ny][10] # "V"
            aCOLS[nElem115][ny] := &(cAlias+'->'+Alltrim(aHeader[ny][2]))
         ElseIf aHeader[ny][10] == "V"
            aCols[nElem115][ny] := CriaVar(AllTrim(aHeader[ny][2]))
         Endif
         If Subs(AllTrim(aHeader[ny][2]),3) $ "_QUANT/_DESC/_VALDESC/_QTSEGUM"
            aCols[nElem115][ny]:=0
         Endif
         If Subs(AllTrim(aHeader[ny][2]),3) $ "_PEDIDO/_ITEMPC"
            aCols[nElem115][ny]:=""
         Endif
         If Subs(AllTrim(aHeader[ny][2]),3) $ "_CF"
            aCols[nElem115][ny]:=A115CFO(cTes)
         Endif
         If Subs(AllTrim(aHeader[ny][2]),3) $ "_PICM"
            aCols[nElem115][ny]:=A115Aliq(cMV_Estado,cMV_Norte)
         Endif
         If Subs(AllTrim(aHeader[ny][2]),3) $ "_TOTAL/_VUNIT/_BASEICM/_BRICMS/_ICMSRET"
            aCols[nElem115][ny]:=0
         Endif
         If Subs(AllTrim(aHeader[ny][2]),3) $ "_BASEICM"
            nPosBase:=ny
         Endif
         aCOLS[nElem115][ny+1] := .F.
      Next
   Endif

	aCols[nElem115][nPosTotal]+=NoRound(((D1_TOTAL/nD1Total)*mv_par01),2,@nDif)
	aCols[nElem115][nPosTotal]+=A115Dif(@nDif)

   aCols[nElem115][nPosTES]:=cTES
   dbSelectArea("SF4")
   dbSeek(xFilial()+cTes)
   nReducao:= 1
   aCols[nElem115][nPosUnit]:=aCols[nElem115][nPosTotal]

   If cPaisLoc == "BRA"

	   IF SF4->F4_ICM == "S"
          aCols[nElem115][nPosVICM] := NoRound(aCols[nElem115][nPosTotal] * (aCols[nElem115][nPosICM] / 100 * IIf(F4_BASEICM>0,F4_BASEICM/100,1)),2,@nDifIcms)
	      aCols[nElem115][nPosBase] := NoRound(aCols[nElem115][nPosTotal] * (IIf(F4_BASEICM>0,F4_BASEICM/100,1)),2,@nDifBase)
	      aCols[nElem115][nPosVICM] += A115Dif(@nDifIcms)
	      aCols[nElem115][nPosBase] += A115Dif(@nDifBase)
	
			// Verifica tamanho de array aSalvaBase
			If nElem115>Len(aSalvaBase)
				For ncw:=Len(aSalvaBase) To nElem115
					AADD(aSalvaBase,0)
				Next
				aSalvaBase[nElem115]:=aCols[nElem115][nPosTotal]
			Else
		      aSalvaBase[nElem115]:=aCols[nElem115][nPosTotal]
			Endif
	   Else
	      aCols[nElem115][nPosVICM]:=0
	      aCols[nElem115][nPosICM]:=0
			// Verifica tamanho de array aSalvaBase
			If nElem115>Len(aSalvaBase)
				For ncw:=Len(aSalvaBase) To nElem115
					AADD(aSalvaBase,0)
				Next
			Else
		      aSalvaBase[nElem115]:=0
			Endif
	   Endif
	   IF SF4->F4_IPI == "S"
	      aCols[nElem115][nPosVIPI] := NoRound(aCols[nElem115][nPosTotal] * (aCols[nElem115][nPosIPI] / 100) * IIf(F4_BASEIPI>0,F4_BASEIPI/100,1),2,nDifIPI)
	      aCols[nElem115][nPosVIPI] += A115Dif(@nDifIPI)
	      If nPosBIPI>0
	         aCols[nElem115][nPosBIPI] := NoRound(aCols[nElem115][nPosTotal] * IIf(F4_BASEIPI>0,F4_BASEIPI/100,1),2,nDifBIPI)
	         aCols[nElem115][nPosBIPI] += A115Dif(@nDifBIPI)
	      Endif
	   Else
	      aCols[nElem115][nPosVIPI]:=0
	      aCols[nElem115][nPosIPI]:=0
	      If nPosBIPI>0
	         aCols[nElem115][nPosBIPI]:= 0
	      Endif
	   Endif
	
   EndIf

	//-- Corrige Local a ser valorizado - NFs CQ
	If nPosLoc > 0 .And. SD1->D1_LOCAL == cLocCQ
		aCols[nElem115, nPosLoc] := cLocCQ
	Endif

Next x

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retira o Filtro do SF1.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF1")
dbClearFilter()
RetIndex("SF1")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta acols para NF de acordo com MV_NUMITEN ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lForm115
	cFormul:="S"
Endif
If lForm115 .And. Len(aCols)>nMaxItem
	aSavAcols:=aClone(aCols)
	aCols:={}
	For ncw:=1 To Len(aSavACols)
		AADD(aCols,aClone(aSavAcols[ncw]))
		If Mod(ncw,nMaxItem)==0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Chama funcao de NF de Entrada        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If cPaisLoc == "BRA"
                A100Inclui("SD1",1,3,,lConFrete,lConImp)
			Else
                A101Inclui("SD1",1,3,,lConFrete,lConImp)
            EndIf               
			For nAux01 := 1 To Len(aCols)
				If ((nPosREF := aScan(aREFs,{ |aItem| aItem[1]+aItem[2] == aCols[nAux01,nPosProduto]+aCols[nAux01,nPosOP] })) # 0)
					aREFs[nPosREF,4] := cNFiscal
					aREFs[nPosREF,5] := cSerie
				EndIf
			Next
			aCols:={}
		Endif
	Next
	If Len(aCols)>0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama funcao de NF de Entrada        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If cPaisLoc == "BRA"
            A100Inclui("SD1",1,3,,lConFrete,lConImp)
        Else
            A101Inclui("SD1",1,3,,lConFrete,lConImp)
        EndIf
		For nAux01 := 1 To Len(aCols)
			If ((nPosREF := aScan(aREFs,{ |aItem| aItem[1]+aItem[2] == aCols[nAux01,nPosProduto]+aCols[nAux01,nPosOP] })) # 0)
				aREFs[nPosREF,4] := cNFiscal
				aREFs[nPosREF,5] := cSerie
			EndIf
		Next
		aCols:={}
	Endif
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama funcao de NF de Entrada        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If cPaisLoc == "BRA"
        A100Inclui("SD1",1,3,,lConFrete,lConImp)
    Else
        A101Inclui("SD1",1,3,,lConFrete,lConImp)
    EndIf
Endif
             
If cPaisLoc == "BRA"
   dbSelectArea("SD1")
   dbSetOrder(1)
   cSeek := SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
   dbSeek(xFilial()+cSeek)
   While !Eof() .And. xFilial()+cSeek == D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA
      fGeraCQ8(SD1->D1_DOC, SD1->D1_SERIE, SD1->D1_FORNECE, SD1->D1_LOJA, SD1->D1_COD, SD1->D1_ITEM, 'CP', SD1->D1_LOCAL, aPosSF1)
	   dbSelectArea("SD1")
	  dbSkip()
   End
EndIf

Pergunte("MTA115",.F.)

dBSelectArea("SF1")

If lMat115
   For x:=1 to Len(aPosSF1)
      dbGoTo(aPosSF1[x])
      RecLock("SF1",.F.)
      Replace F1_ORIGLAN With IIF( F1_ORIGLAN == " D","FD","F ")
      If F1_DOC+F1_SERIE != MV_PAR03+MV_PAR04
         GravaSF8()
      End
      MsUnLock()
   Next x
Endif
MsUnLockAll()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada apos gravacao da Nota.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lMTA115I
	ExecBlock("MTA115I",.f.,.f.)
Endif

Return .T.

