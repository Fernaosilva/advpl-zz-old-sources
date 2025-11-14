#include "rwmake.ch"

User Function CEAEST01()

SetPrvt("CNREL,CTITULO,CPERG,CDESC1,CDESC2,CDESC3")
SetPrvt("ARETURN,CIMPNORM,CIMPCOMP,CIMPON,CIMPOFF,CIMPRESET")
SetPrvt("TAMANHO,NTIPO,CRODATXT,NCNTIMPR,CNOMARQ,CABEC1")
SetPrvt("CABEC2,CABEC3,CTAMANHO,M_PAG,NLASTKEY,LCONTINUA")
SetPrvt("MV_PAR01,MV_PAR02,NLIN,ATICKETS,ACERTIFICADOS,ADADOS")
SetPrvt("TOT_ROM,CROMANEIO,MPESQ,MPOS,TITULO,LI")
SetPrvt("I,MCOD,MTYPE,MKIND,MCOLOR,MTABCOLOR")
SetPrvt("MDATAPR,MMACHINE,MCDIAMET,MUNITS2,MCOPENIN,MDEPTH")
SetPrvt("MPOPFORC,MPUSHFOR,MTABSTRE,MBUCKLE,MMETAL,MBOARDING")
SetPrvt("J,MQUANT,K,MPOSICAO,M,L")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ CEAEST01 ³ Marion              ³ Data ³02/05/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Impressao Romaneio CEA                           ³±±
±±³          ³ Baseado no CCIMPZ1.prw                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Crown Cork - CEA                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Aletrado ³ Dia 19.09.2002 -Analista Alexandre Jose Conselvan³±±
±±³          ³ Efetuado a Troca do Comando Say por Psay.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Utilizadas Para Parametros                             ³
//³ mv_par01    - Do Romaneio                                        ³
//³ mv_par02    - Ao Romaneio                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNrel     := "CEAEST01"
cTitulo   := "ROMANEIO"
cPerg     := "CCROM"
cDesc1    := "RELATORIO DE ROMANEIO"
cDesc2    := ""
cDesc3    := ""
aReturn   := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 ,.T.}
cImpNorm  := chr(18)            //impressora - normal
cImpComp  := chr(15)            //             comprimido
cImpOn    := chr(17)            //             on-line
cImpOff   := chr(19)            //             off-line
cImpReset := chr(27) + "@"      //             reset

Tamanho  := "M"
nTipo    := 0
cRodaTxt := "REGISTRO(S)"
nCntImpr := 0

cNomArq := CriaTrab("",.F.)

Cabec1    := "N.Etiqueta     O.P.     Codigo     Descricao                                          Quantidade    Engraving   T/L  DATA PRODUCAO"
Cabec2    := ""
Cabec3    := ""
cTamanho  := "M"                //cabecalho compactado em papel 80 col.
m_pag     := 1
nLastkey  := 0
lContinua := .T.
mv_par01  := space(2)
mv_par02  := space(2)
nLin      := 99

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pergunta                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte(cPerg,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If LastKey() == 27 .OR. nLastKey == 27
	Return
EndIf

cNrel:=SetPrint("CB0",cNrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,"")

If LastKey() == 27 .OR. nLastKey == 27
	Return
EndIf

SetDefault(aReturn,"CB0")

If LastKey() == 27 .OR. nLastKey == 27
	Return
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona todos os indices necessarios                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("CB0")
DbOrderNickName("CB0NFSAI")                        
CB0->( dbSeek(XFILIAL("CB0")+mv_par01) )

//nLin := 60
//@00,00 say chr(15)

aTICKETS     :={ }
aCERTIFICADOS:={ }
aDADOS       :={ }

While !CB0->( Eof() ) .And. CB0->CB0_NFSAI <= mv_par02
	
	TOT_ROM := 0
	cRomaneio := CB0->CB0_NFSAI
	
	dbSelectArea("SF2")
	dbSetOrder(1)
	dbSeek(XFILIAL("SF2")+CB0->CB0_NFSAI)
	
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(XFILIAL("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA)
	
	dbSelectArea("CB0")
	
	While !CB0->( Eof() ) .And. CB0->CB0_NFSAI == cRomaneio
		mPESQ:=(Iif(Val(CB0_Clinha)<4,"1","2")+Dtos(CB0_DTNASC)+CB0_CODPRO)
		AADD(aTICKETS,{(Iif(Val(CB0_Clinha)<4,"1","2")+Dtos(CB0_DTNASC)+CB0_CODPRO),CB0_CODETI,CB0_QTDE})
		mPOS := ASCAN(aDADOS,mPESQ)
		If mPOS == 0
			AADD(aDADOS,(Iif(Val(CB0_Clinha)<4,"1","2")+Dtos(CB0_DTNASC)+CB0_CODPRO))
			AADD(aCERTIFICADOS, { (Iif(Val(CB0_Clinha)<4,"1","2")+Dtos(CB0_DTNASC)+CB0_CODPRO),DTOC(SF2->F2_EMISSAO),Iif(Val(CB0_Clinha)<4,"1","2"),CB0_DTNASC,CB0_CODPRO} )
		Endif
		CB0->( dbskip() )
	enddo
	nLin := 60
	
enddo
dbSelectArea("CB0")

*--*
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CRWRDQA  ³ Autor ³Eduardo Arcieri        ³ Data ³ 02/12/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Emissao de Certificado de Analise                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFAT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo   := "CERTIFICADO DE ANALISE (Analysis Certificate)"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li := 1
m_pag := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona o Arquivo de Cadastro Generico de Produtos na ordem correta.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ALERT(__RELDIR)
//Set Printer To ("L:\DQA\"+cRomaneio+".TXT")
Set Printer To (__RELDIR+cRomaneio+".TXT")

dbSelectArea("SB1")
dbSetOrder(1)
dbSelectArea("SB1")

dbSelectArea("SZW")
dbSetOrder(1)
dbSelectArea("SZW")

*--*
For I := 1 To Len(aDADOS)
	dbSeek(xFilial()+aDADOS[I])
	If Found()
		mCOD         := ZW_COD
		mTYPE        := ZW_TYPE
		mKIND        := ZW_KIND
		mCOLOR       := ZW_COLOR
		mTABCOLOR    := ZW_TABCOL
		mDATAPR      := STRZERO(DAY(ZW_DATAPR),2)+"/"+STRZERO(MONTH(ZW_DATAPR),2)+"/"+STRZERO(YEAR(ZW_DATAPR),4)
		mMACHINE     := ZW_MACHINE
		mCDIAMET     := ZW_CDIAMET
		mUNITS2      := ZW_UNITS2
		mCOPENIN     := ZW_COPENIN
		mDEPTH       := ZW_DEPTH
		mPOPFORC     := ZW_POPFORC
		mPUSHFOR     := ZW_PUSHFOR
		mTABSTRE     := ZW_TABSTRE
		mBUCKLE      := ZW_BUCKLE
		mMETAL       := ZW_METAL
        mA_ESP       := ZW_A_ESP
        mA_INS       := ZW_A_INS
        mA_VED       := ZW_A_VED 
		*--*
		If li==1
			li := 1
		ElseIf li == 45
			@ li+2,000 PSAY ""
			li:=1
		ElseIf li == 46
			@ li+1,000 PSAY ""
			li:=1
		ElseIf li == 47
			@ li,000 PSAY ""
			li:=1
		Endif
		*--*
		@ li,015 PSAY "CROWN EMBALAGENS DA AMAZONIA LTDA. - MANAUS/AM - BRASIL"
		li:=li+1
		@ li,015 PSAY "    DEPARTAMENTO DE QUALIDADE ASSEGURADA"
		li:=li+2
		@ li,001 PSAY "Ref. ao Romaneio No.: "+cRomaneio
		li:=li+1
        @ li,001 PSay " -------------------------------------------------------------------------------"
        li:=li+1
        @ li,001 PSay "|                                DADOS DA TAMPA                                 |"
        li:=li+1
        @ li,001 PSay "|-------------------------------------------------------------------------------|"
        li:=li+1
        @ li,001 PSay "|        TAMANHO       |      TIPO      |       COR        |     COR DO ANEL    |"
        li:=li+1
        @ li,001 PSay "|----------------------|----------------|------------------|--------------------|"
        li:=li+1
        @ li,001 PSay "|"   
        @ li,009 PSay mTYPE
        @ li,024 PSay "|"
        @ li,032 PSay mKIND
        @ li,041 PSay "|"
        @ li,048 PSay mCOLOR
        @ li,060 PSay "|"
        @ li,069 PSay mTABCOLOR
        @ li,081 PSay "|"
		li:=li+1
        @ li,001 PSay " -------------------------------------------------------------------------------"
        li:=li+2
        @ li,001 PSay " -------------------------------------------------------------------------------"
        li:=li+1
        @ li,001 PSay "|                               DADOS DA PRODUCAO                               |"
        li:=li+1
        @ li,001 PSay "|---------------------------------------|---------------------------------------|"
        li:=li+1
        @ li,001 PSay "|          DATA        |    MAQUINA     |  DATA EXPEDICAO  |    QUANTIDADE      |"
        li:=li+1
        @ li,001 PSay "|----------------------|----------------|------------------|--------------------|"
        li:=li+1
        @ li,001 PSay "|"   
        @ li,009 PSay mDATAPR
        @ li,024 PSay "|"   
        @ li,032 PSay mMACHINE
		*--*
		@ li,041 PSAY "|"
		mBOARDING := CTOD("  /  /  ")
		For J := 1 To Len(aCERTIFICADOS)
			If aDADOS[I] == aCERTIFICADOS[J,1]
				mBOARDING := aCERTIFICADOS[J,2]
			Endif
		Next
		@ li,046 PSAY STRZERO(DAY(CTOD(mBOARDING)),2)+"/"+STRZERO(MONTH(CTOD(mBOARDING)),2)+"/"+STRZERO(YEAR(CTOD(mBOARDING)),4)
		*--*
		@ li,060 PSAY "|"
		mQUANT := 0.000
		For K := 1 To Len(aTICKETS)
			If aDADOS[I] == aTICKETS[K,1]
				mQUANT := mQUANT+aTICKETS[K,3]
			Endif
		Next
		@ li,065 PSAY mQUANT PICTURE "@E 999,999.999"
		@ li,081 PSAY "|"
		li:=li+1
        @ li,001 PSay " -------------------------------------------------------------------------------"
		li:=li+2
        @ li,001 PSay "                                                           RESULTADOS"
        li:=li+1
        @ li,001 PSay " ------------------------------------------------------------------------------------------------------ "
        li:=li+1
        @ li,001 PSay "|                                                        |     ESPECIFICACOES    |                     |"
        li:=li+1
        @ li,001 PSay "|--------------------------------------------------------|-----------------------|---------------------|"
        li:=li+1
        @ li,001 PSay "|         CARACTERISTICAS                                |    MIN.   |    MAX.   | UNIDADE|*RESULTADOS |"
        li:=li+1
        @ li,001 PSay "|--------------------------------------------------------|-----------|-----------|--------|------------|"
		li:=li+1
        @ li,001 PSay "|1. CURL DIAMETER (DIAMETRO DA REBORDA)                  |   2,330   |   2.350   |  Inch  |"
        @ li,096 PSay mCDIAMET Picture "@E 9.999"
        @ li,104 PSay "|"
        li:=li+1
        @ li,001 PSay "|2. UNITS PER 2 INCH (UNIDADES POR 2 POLEGADAS)          |    23     |    26     |  Units |"
        @ li,097 PSay mUNITS2  Picture "@E 99"
        @ li,104 PSay "|"
        li:=li+1
        @ li,001 PSay "|3. CURL OPENING (ABERTURA DA REBORDA)                   |   0.107   |     -     |  Inch  |"
        @ li,096 PSay mCOPENIN Picture "@E 9.999"
        @ li,104 PSay "|"
        li:=li+1
        @ li,001 PSay "|4. COUNTERSINK DETPH (PROFUNDIDADE DO ESCAREADO)        |   0.265   |   0.275   |  Inch  |"
        @ li,096 PSay mDEPTH   Picture "@E 9.999"
        @ li,104 PSay "|"
        li:=li+1
        @ li,001 PSay "|5. POP FORCE (FORCA POP)                                |     -     |   5,00    |  Lbf   |"
        @ li,096 PSay mPOPFORC Picture "@E 9.99"
        @ li,104 PSay "|"
        li:=li+1
        @ li,001 PSay "|6. PUSH FORCE (FORCA PUSH)                              |     -     |   6,00    |  Lbf   |"
        @ li,096 PSay mPUSHFOR Picture "@E 9.99"
        @ li,104 PSay "|"
        li:=li+1
        @ li,001 PSay "|7. TAB STRENGTH (RESISTENCIA DO ANEL)                   |   6,00    |    -      |  Lbf   |"
        @ li,096 PSay mTABSTRE Picture "@E 9.99"                    
        @ li,104 PSay "|"
        li:=li+1
        @ li,001 PSay "|8. BUCKLE RESISTANCE (RESISTENCIA AO ESTUFAMENTO)       |   90,0    |    -      |  PSI   |"
        @ li,096 PSay mBUCKLE  Picture "@E 999.9"                    
        @ li,104 PSay "|"
        li:=li+1
        @ li,001 PSay "|9. METAL EXPOSURE(BEVERAGE)(METAL EXPOSTO-REFRIGERANTE) |     -     |   25,0    |  mA    |"
        @ li,096 PSay mMETAL   Picture "@E 99.9"                    
        @ li,104 PSay "|"
        li:=li+1
        @ li,001 PSay "|10. ESPESSURA DO ALUMINIO S/ REVESTIMENTO               |   0,0083  |   0,0093  |  pol   |"
        @ li,096 PSay mA_ESP   Picture "@E 9.9999"                    
        @ li,104 PSay "|"
        li:=li+1
        @ li,001 PSay "|11. ESPECIFICACAO DO VEDANTE                            |    16     |    24     |  mg    |"
        @ li,097 PSay mA_VED   Picture "@E 99"
        @ li,104 PSay "|"
        li:=li+1
        @ li,001 PSay "|12. INSPECAO VISUAL / DESEMPENHO DE ABERTURA            |     -     |     -     |   -    |"
        @ li,096 PSay mA_INS   Picture "@!"                    
        @ li,104 PSay "|"
        li:=li+1 
        @ li,001 PSay " ------------------------------------------------------------------------------------------------------ "
        li:=li+3
        @ li,001 PSay "   * Medias obtidas diretamente do sistema de CEP da producao do dia"
        li:=li+1
        @ li,001 Psay "   * O prazo de validade para as tampas e de 2 anos"
		li:=li+2
		*--*
		@ li,001 PSAY "ESTE CERTIFICADO E VALIDO PARA AS ETIQUETAS ABAIXO: "
		li:=li+1
		mPosicao := 0
		For M := 1 To Len(aTICKETS)
			If aDADOS[I] == aTICKETS[M,1]
				mPosicao:=mPosicao+8
				@ li,mPosicao PSAY aTICKETS[M,2]
				If mPosicao>=50
					li:=li+1
					mPosicao := 0
				Endif
			Endif
		Next
		li:=li+2
        @ li,001 PSay "            Aprovado por: ____________________________         Telefone.    "
        li:=li+1
        @ li,001 PSay "                             Inspetor da Qualidade         055 (092) 2126 4971 / 4972"
		li:=li+1
	Else
		li:=li+2
		@ li,001 PSAY "CERTIFICADO DE QUALIDADE NAO ENCONTRADO"
		li:=li+1
		For L := 1 To Len(aCERTIFICADOS)
			If aDADOS[I] == aCERTIFICADOS[L,1]
				@ li,001 PSAY "Maquina          : "
				@ li,020 PSAY aCERTIFICADOS[L,3]
				li:=li+1
				@ li,001 PSAY "Data de Producao : "
				@ li,020 PSAY aCERTIFICADOS[L,4]
				li:=li+1
				@ li,001 PSAY "Produto          : "
				@ li,020 PSAY aCERTIFICADOS[L,5]
			Endif
		Next
		
	Endif
	li:=li+2
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve as ordens originais do arquivo                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetIndex("SZW")
Set Filter to

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indice de trabalho                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNomArq :=cNomArq+ OrdBagExt()
Delete File &(cNomArq)

Set Device to Screen

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(cNrel)
Endif

MS_FLUSH()

Return(nil)
