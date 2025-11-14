/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ NFENTVEI ³ Autor ³  Renata               ³ Data ³ 14/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Imprime Nota Fiscal de Veiculos (Entrada) - Geral          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER FUNCTION NFENTVEI()

//IF SM0->M0_CODIGO = "01" //EMPRESA
//   EXECBLOCK("MS_NEVEI",.F.,.F.,{VVF->VVF_NUMNFI,VVF->VVF_SERNFI,VVF->VVF_CODFOR,VVF->VVF_LOJA})                
//ENDIF

Local xz := 0
Local i := 0

SetPrvt("aDriver,cTitulo,cDesc1,cDesc2,cDesc3,cNomeImp,lServer,cTamanho,cObserv1,cObserv2,cObserv3,cObserv4,cObserv5")

aReturn :=  { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }

aDriver := LeDriver()
cCompac := aDriver[1]
cNormal := aDriver[2]

cNumNF := ParamIxb[1]
cSerNF := ParamIxb[2]
cCdFor := ParamIxb[3]
cLojaF := ParamIxb[4]

cTitulo := cDesc1  := cDesc2 := cDesc3 := ""

cNomeRel :=  "NFENTVEI"
lServer    := ( GetMv("MV_LSERVER") == "S" )
cDrive     := GetMv("MV_DRVNFI")
cNomeImp   := GetMv("MV_PORNFI")
ctamanho := "M"
cAlias   := "VVF"
lServer  := .f.
nLastKey:= 0

cNomeRel:=SetPrint(cAlias,cNomeRel,nil ,@ctitulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,cTamanho,nil    ,nil    ,nil    ,cDrive,.T.  ,lServer,cNomeImp)

//Do While File(__RELDIR+cNomeRel+".##R")
//	Dele File &(__RELDIR+cNomeRel+".##R")
//EndDo	

//aReturn 	:= { "Zebrado", 1,"Administracao", 1, 1, 1, "",1 }
//lServer  := .t.
	
//__AIMPRESS[1] := 1
//__AIMPRESS[3] := 1
	
//cNomeRel := SetPrint(cAlias,cNomeRel,nil ,@ctitulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,cTamanho,nil    ,nil    ,nil    ,,.T.  ,lServer)

If nLastKey == 27
	Set Filter To
	Return
Endif

SetDefault(aReturn,cAlias)

Set Printer to &cNomeRel
Set Printer On
Set device to Printer

cbTxt    := Space(10)
cbCont   := 0
cString  := "VVF"
Li       := 80
m_Pag    := 1

wnRel    := "VEIVM000"

nomeprog  := "NFENTVEI"
tamanho   := "M"
nCaracter := 15

FG_SEEK("VVF","cCdFor+cLojaF+cNumNF+cSerNF",4,.f.)
FG_SEEK("VVG","VVF->VVF_TRACPA",1,.f.)
FG_SEEK("VV1","VVG->VVG_CHAINT",1,.f.)
FG_SEEK("VV2","VV1->VV1_CODMAR+VV1->VV1_MODVEI",1,.f.)
FG_SEEK("VV8","VV2->VV2_TIPVEI",1,.f.)
FG_SEEK("VVB","VV2->VV2_CATVEI",1,.f.)
FG_SEEK("VVE","VV2->VV2_ESPVEI",1,.f.)
FG_SEEK("VE1","VV1->VV1_CODMAR",1,.f.)
FG_SEEK("SA2","VVF->VVF_CODFOR+VVF->VVF_LOJA",1,.f.)
FG_SEEK("SA1","VVF->VVF_CODFOR+VVF->VVF_LOJA",1,.f.)
FG_SEEK("SA3","VVF->VVF_CODCOM",1,.f.)
FG_Seek("SB1","VVG->VVG_CHAINT",1,.f.)
FG_Seek("SE4","VVF->VVF_FORPAG",1,.f.)
FG_Seek("SD1","VVF->VVF_NUMNFI+VVF->VVF_SERNFI+cCdFor+cLojaF",1,.f.)
FG_Seek("SF1","VVF->VVF_NUMNFI+VVF->VVF_SERNFI+cCdFor+cLojaF",1,.f.)
FG_Seek("SF4","VVG->VVG_CODTES",1,.f.)

aTit  := {}
aTit1 := {}

dbselectArea("SE2")
DbSetOrder(1)
dbgotop()
DbSeek(xFilial("SE2")+SF1->F1_PREFIXO+SF1->F1_DUPL)

do while !eof() .and. SE2->E2_FILIAL+SE2->E2_PREFIXO+SE2->E2_NUM = SF1->F1_FILIAL+SF1->F1_PREFIXO+SF1->F1_DUPL
	if SE2->E2_BAIXA = ctod("  /  /  ")
		aAdd(aTit,{SE2->E2_PREFIXO+SE2->E2_NUM+"/"+SE2->E2_PARCELA,transform(SE2->E2_VALOR,"@e 999,999.99"),SE2->E2_VENCTO})
		if SE4->E4_TIPO = "A"
			if SE2->E2_PARCELA = "1"
				n_Razao := SE2->E2_VENCTO - SE2->E2_EMISSAO
				d_Ant := SE2->E2_VENCTO
				aAdd(aTit1,strzero(n_Razao,3))
			else
				n_Razao := SE2->E2_VENCTO - d_Ant
				d_Ant := SE2->E2_VENCTO
				aAdd(aTit1,strzero(n_Razao,3))
			endif
		endif
	endif
	dbselectArea("SE2")
	dbskip()
	
enddo

DbSelectArea("SE4")
Dbsetorder(1)
dbgotop()
DbSeek(xFilial("SE4")+SF1->F1_COND)
if SE4->E4_TIPO # "A"
	cDesFpg :=SF1->F1_COND+" - "+SE4->E4_DESCRI
else
	cDescri := ""
	for xz = 1 to len(aTit1)
		cDescri := cDescri + atit1[xz] + ","
	next
	cDescri := cDescri + " Dias"
	cDesFpg :=SF1->F1_COND+" - "+cDESCRI
endif

DbSelectArea("VVF")
nSavRec := recno()

if !Empty(VVF->VVF_NUMTRA)
	cNumFre := VVF->VVF_NUMTRA
	FG_SEEK("VVF","cNumFre",5,.f.)
Endif

if FG_SEEK("SA4","VVF->VVF_CODFOR",1,.f.)
	cEmiFre := "1"
	cNomTra := SA4->A4_NOME
	cEndTra := SA4->A4_END
	cCidTra := SA4->A4_MUN
	cEstTra := SA4->A4_EST
	cCGCTra := transform(left(SA4->A4_CGC,14),"@R 99.999.999/9999-99")
	cINSTra := SA4->A4_INSEST
Else
	cEmiFre := "2"
	cNomTra := Space(1)
	cEndTra := Space(1)
	cCidTra := Space(1)
	cEstTra := Space(1)
	cCGCTra := Space(1)
	cINSTra := Space(1)
Endif

DbGoto(nSavRec)

for i:= 1 to 5

    cKeyAce := VVF->VVF_OBSMEM + strzero(i,3)
    cCampo  := "cObserv"+STR(i,1)
                                                                        
    if FG_SEEK("SYP","cKeyAce",1,.f.)
      
       nPos1 := AT("\13\10",SYP->YP_TEXTO)
       if nPos1 > 0
          nPos := len(alltrim(SYP->YP_TEXTO)) - 6
       else
          nPos := len(alltrim(SYP->YP_TEXTO))
       endif
          
       &cCampo := Substr(SYP->YP_TEXTO,1,nPos)

    Else
       &cCampo := " "

    Endif   

next

cNomEmp := left(SM0->M0_NOMECOM,30)
cCGCFil := transform(left(SM0->M0_CGC,14),"@R 99.999.999/9999-99")

cEndEmp := left(SM0->M0_ENDENT,30)
cCEPFil := transform(SM0->M0_CEPENT,"@R 99999-999")
cInMFil := transform(SM0->M0_CODMUN,"@R 999.999/9")
cTelFil := SM0->M0_TEL
cFaxFil := SM0->M0_FAX
cInsFil := SM0->M0_INSC
cCidFil := SM0->M0_CIDENT
cEstFil := SM0->M0_ESTENT

if SF1->F1_TIPO = "N"
	cNomPro := SA2->A2_NOME
   cCodPro := SA2->A2_COD
	cEndPro := SA2->A2_END
	cBaiPro := Subs(SA2->A2_BAIRRO,1,15)
	cCepPro := transform(SA2->A2_CEP,"@R 99999-999")
	IF sA2->a2_tipo == "J"
		cCGCPro := transform(left(SA2->A2_CGC,14),"@R 99.999.999/9999-99")
	Else
		cCGCPro := Space(02)+transform(left(SA2->A2_CGC,14),"@R 999.999.999-99")+Space(02)
	Endif
	cInsPro := SA2->A2_INSCR
	cCidPro := SA2->A2_MUN
	cEstPro := SA2->A2_EST
	cFonPro := left(SA2->A2_TEL,15)
else
	cNomPro := SA1->A1_NOME
	cCodpro := SA1->A1_COD
	cEndPro := Alltrim(SA1->A1_END)
	cBaiPro := Subs(SA1->A1_BAIRRO,1,15)
	cCepPro := transform(SA1->A1_CEP,"@R 99999-999")
	IF sA1->a1_tipo == "J"
		cCGCPro := transform(left(SA1->A1_CGC,14),"@R 99.999.999/9999-99")
	Else
		cCGCPro := Space(02)+transform(left(SA1->A1_CGC,14),"@R 999.999.999-99")+Space(02)
	Endif
   cInsPro := SA1->A1_INSCR                                        //22	   
	cCidPro := SA1->A1_MUN
	cEstPro := SA1->A1_EST
	cFonPro := left(SA1->A1_TEL,15)
endif

cMarca  := Subs(VE1->VE1_DESMAR,1,18)

cChassi := Alltrim(VV1->VV1_CHASSI)
cPlaVei := VV1->VV1_PLAVEI + Space(05)
cNumMot := VV1->VV1_NUMMOT + Space(05)
cDifere := VV1->VV1_TIPDIF + Space(5)
cCMT    := Str(VV1->VV1_CAPTRA,5) + Space(10)
cPotMot := Str(VV1->VV1_POTMOT,5) + Space(10)
cQtdCil := Str(VV1->VV1_QTDCIL,2) + Space(13)
cNumEix := Str(VV1->VV1_QTDEIX,2) + Space(13)
cDisEix := Str(VV1->VV1_DISEIX,6) + Space(09)
cAnoFab := Subs(VV1->VV1_FABMOD,1,4)+ Space(11)
cAnoMod := Subs(VV1->VV1_FABMOD,5,4)+ Space(11)
cRenava := VV1->VV1_RENAVA
cProced := if(VV1->VV1_PROVEI="1 ","NACIONAL","IMPORTADO")
cEstado := if(VVG->VVG_ESTVEI=="1","USADO","NOVO")

if VV1->VV1_COMVEI = "0"
	cCombus := "GASOLINA"
Elseif VV1->VV1_COMVEI == "1"
	cCombus := "ALCOOL"
Elseif VV1->VV1_COMVEI == "2"
	cCombus := "DIESEL"
Elseif VV1->VV1_COMVEI == "3"
	cCombus := "GAS NATURAL"
Elseif VV1->VV1_COMVEI == "4"
	cCombus := "GASOLINA/ALCOOL"
Elseif VV1->VV1_COMVEI == "9"
	cCombus := "SEM COMBUSTIVEL"
Else
	cCombus := Space(15)
Endif

FG_SEEK("VVC","VV1->VV1_CODMAR+VV1->VV1_CORVEI",1,.f.)
cCorVei := Subs(VVC->VVC_DESCRI,1,15)
FG_SEEK("VVC","VV1->VV1_CODMAR+VV1->VV1_CORFXA",1,.f.)
cFaixa  := Subs(VVC->VVC_DESCRI,1,15)

cDesMod := Subs(VV2->VV2_DESMOD,1,15)
cNumPas := StrZero(VV2->VV2_QTDPAS,3) + Space(12)
cModVei := subs(VV2->VV2_MODVEI,1,8)
cTipVei := Subs(VV8->VV8_DESCRI,1,17)
cCatego := Subs(VVB->VVB_DESCRI,1,15)
cEspeci := Subs(VVE->VVE_DESCRI,1,15)
cVended := SA3->A3_COD + " - " + SA3->A3_NOME
cDesFpg := alltrim(SE4->E4_DESCRI)
if VVF->VVF_OPEMOV == "0"
	cNatOpe := "Normal " + Subs(cEstado,1,5)
Elseif VVF->VVF_OPEMOV == "2"
	cNatOpe := "Remessa " + Subs(cEstado,1,5)
Elseif VVF->VVF_OPEMOV == "3"
	cNatOpe := "Transferencia " + Subs(cEstado,1,5)
Elseif VVF->VVF_OPEMOV == "4"
	cNatOpe := "Consignacao"
Elseif VVF->VVF_OPEMOV == "5"
	cNatOpe := "Devolucao " + Subs(cEstado,1,5)
Endif

aPag := 1
nQtdPag := 1

cDatEmi := Subs(Dtos(SF1->F1_EMISSAO),7,2) + "/" + Subs(Dtos(SF1->F1_EMISSAO),5,2) + "/" + Subs(Dtos(SF1->F1_EMISSAO),1,4)
cNum := SF1->F1_DOC + " " + StrZero(aPag,2) + "/" + Strzero(nQtdPag,2)

//************************** IMPRESSAO ***********************************************

SETPRC(1,0)
cNormal := "CHR(18)"
cCompac := "CHR(15)"
@ 01, 01 pSay CHR(27) + '0' + &cNormal           //8 linhas por polegada
@ 01, 01 pSay CHR(27) + 'C' + CHR(96) + &cNormal //TAMANHO DO FORMULARIO

@ 03,61  psay "X" +space(7)+cNum //1

@ 04,02 psay &cCompac
@ 13,02 psay SF4->F4_TEXTO
@ 13,48 psay SD1->D1_CF

@ 17,01 psay &cNormal + cNomPro + " (" + cCodPro + ")"
@ 17,51 psay cCGCPro
@ 17,71 psay cDatEmi

@ 20,01 psay cEndPro
@ 20,42 psay cBaiPro
@ 20,60 psay cCepPro
@ 20,71 pSay cDatEmi

@ 23,01 psay cCidPro
@ 23,32 psay cFonPro
@ 23,48 psay cEstPro
@ 23,51 psay cInsPro + &cCompac

//FS_FATUR()    // 11

nLin := 27

while VVG->VVG_FILIAL == xFilial("VVG") .and. VVG->VVG_TRACPA == VVF->VVF_TRACPA .and. !eof()
	
	FG_Seek("SD1","VVg->VVG_CHAINT+Space(9)+VVF->VVF_NUMNFI+VVF->VVF_SERNFI+cCdFor+cLojaF",2,.f.)
   
	@ nLin,30 psay &cCompac  + cTipVei + " Marca: " + cMarca + Space(11) + VVG->VVG_SITTRI + Space(2) + SD1->D1_UM + Space(3) + Transform(SD1->D1_QUANT,"@E 99999") + Space(3) + Transform((SD1->D1_TOTAL-VVF->VVF_TOTSEG-VVF->VVF_TOTFRE-VVF->VVF_DESACE)/SD1->D1_QUANT,"@E 999,999,999.99") + Space(3) + Transform(SD1->D1_TOTAL-VVF->VVF_TOTSEG-VVF->VVF_TOTFRE-VVF->VVF_DESACE,"@E 999,999,999.99") + Space(1) + Transform(SD1->D1_PICM,"@E 99.99")
   nLin++ 
	@ nLin,30 psay "COD. " + "Modelo: " + " " + cModVei + " " + cDesMod   // Modelo Veiculo
	nLin++
	@ nLin,30 psay "Chassi: " + VVG->VVG_CHASSI + If( VVG->VVG_ESTVEI=="1" , " Placa..... " + cPlavei + " " , " " ) // Usado: Placa Veiculo
	nLin++
	@ nLin,30 psay "Categoria: " + cCatego + " Especie: " + cEspeci + " Renavan: " + cRenava   //OemToAnsi(STR0036) + cNumPas
	nLin++
	@ nLin,30 psay "Procedencia: " + cProced + " Cor: " + cCorVei + " Estado: " + cEstado   //+ OemToAnsi(STR0037) + cFaixa
	nLin++
	@ nLin,30 psay "Combustivel: " + cCombus + " Ano Fabric: " + cAnoFab +" Ano Modelo: "+ cAnoMod
	nLin++
	
	VVG->(DbSkip())
	
Enddo

@ 35,01 psay cObserv1
@ 36,01 psay cObserv2
@ 37,01 psay cObserv3
@ 38,01 psay cObserv4
@ 39,01 psay cObserv5
         
@ 60,001 psay &cNormal
@ 60,004 psay Transform(SF1->F1_BASEICM,"@E 999,999,999.99")  
@ 60,019 psay Transform(SF1->F1_VALICM ,"@E 999,999,999.99") 
@ 60,063 psay Transform(SF1->F1_VALBRUT-VVF->VVF_VALIPI-VVF->VVF_TOTSEG-VVF->VVF_TOTFRE-VVF->VVF_DESACE,"@E 999,999,999.99")

@ 63,004 psay Transform(VVF->VVF_TOTFRE,"@E 999,999,999.99")  //FRETE
@ 63,019 psay Transform(VVF->VVF_TOTSEG,"@E 999,999,999.99")  //SEGURO
@ 63,034 psay Transform(VVF->VVF_DESACE,"@E 999,999,999.99")  //DESP ACESSORIA
@ 63,063 psay Transform(SF1->F1_VALBRUT,"@E 999,999,999.99")

@ 67,002 psay cNomTra
@ 67,048 psay cEmiFre
@ 67,063 psay cCGCTra

@ 70,001 psay cEndTra
@ 70,042 psay cCidTra
@ 70,058 psay cEstTra
@ 70,063 psay cINSTra

@ 72,026 psay cMarca

nlin := 75
if VVF->VVF_OPEMOV ="0"  //venda
	@ nlin,001  psay "Vendedor: " + cVended  //50
	nlin++
	@ nlin,001  psay "Pagamento: " + cDesFpg
else
	@ nlin,001  psay "Vendedor: " + "DIRETORIA"   //cVended  - 50
endif
nlin++
@ nlin,001  psay "Via de transporte rodoviario"

FG_Seek("SM4","SF4->F4_FORMULA",1,.F.)   //MENSAGENS DA NOTA FISCAL
nlin++
@ nlin,001  psay subs(SM4->M4_FORMULA,1,64)
nlin++
@ nlin,001  psay subs(SM4->M4_FORMULA,65,64)

if SF1->F1_VALIPI > 0
	nLin++
	@ nLin, 002 psay "Valor do IPI destacado R$ " + Transform(SF1->F1_VALIPI,"@Z 999,999,999.99")  //VALOR IPI
endif

@ 89,01 psay &cNormal
@ 90,69 psay cNum


Set Printer to
Set Printer Off
Set device to Screen

Ms_Flush()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ LeDriver ³ Autor ³ Tecnologia            ³ Data ³ 17/05/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Emissao da Nota Fiscal de Balcao                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LeDriver()

Local aSettings := {}
Local cStr, cLine, i

If !File(__DRIVER)
	aSettings := {"CHR(15)","CHR(18)","CHR(15)","CHR(18)","CHR(15)","CHR(15)"}
Else
	cStr := MemoRead(__DRIVER)
	For i:= 2 to 7
		cLine := AllTrim(MemoLine(cStr,254,i))
		aAdd(aSettings,SubStr(cLine,7))
	Next
EndIf

Return aSettings

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ FG_Seek  ³ Autor ³Alvaro/Andre           ³ Data ³ 05/07/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Posiciona Reg e permanece nele. Atribui Valor a outro Campo³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ (Alias,Chave,Ordem,.t./.f.-p/softseek on/off,CpoDes,CpoOri)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
   Sintaxe: FG_Seek( <ExpC1>, <ExpC2>, [ExpN], [ExpL], <ExpC3>, <ExpC4> )
   Funcao.: Executa pesquisa em tabelas
              ExpC1 = arquivo alvo
              ExpC2 = chave de pesquisa
              ExpN  = numero do indice associado a ExpC1  (Opcional)
                      Se nao informado assume 1
              ExpL  = se .t. softseek ON                  (Opcional)
                      Se nao informado assume .f.
              ExpC3 = Campo Destino (que recebera conteudo)
              ExpC4 = Campo Origem do conteudo
   Retorna: .t. se o reg. existir, deixando posicionado no mesmo
            .f. se o reg. nao existir, deixando posic. no final do Arquivo
*/
Static Function FG_Seek(cAlias,Chv_,Ord_,Sss_,cCpoDest,cCpoOrig)
LOCAL Atu_:=SELECT(),Ind_, Sem_dbf:=ALIAS(), Achou_
Local i := 0 
Ord_:=IF(Ord_=NIL,1,Ord_)
Sss_:=IF(Sss_=NIL,.f.,Sss_)
cCom:=IF(cCpoOrig=NIL," ",cAlias+"->"+cCpoOrig)

Select(cAlias)
Ind_:=IndexOrd()
DbSetOrder(Ord_)
Set SoftSeek (Sss_)

if Type("aCols") == "A"    && Modelo 3

   cChave := ""

   if type(readvar()) == "U"
	  cUlCpo := ""
   Else
	  cUlCpo := &(readvar())
   Endif

   //k > 0 .and. ( Subs(chv_,k-1,1) == "+" .or. Subs(chv_,k-1,1) == "" .or. !SX2->(dbSeek(Subs(chv_,k-2,3))) )

   k := at("M->",chv_)
   if k > 0 .and. ( Subs(chv_,k-1,1) == "+" .or. (k-1 == 0) .or. !SX2->(dbSeek(Subs(chv_,k-2,3))) )
      bCampo := {|x| aHeader[x,2]}
      w1 := READVAR()
      For i=1 to Len(aHeader)
         wVar := "M->"+(EVAL(bCampo,i))
         If wVar != w1
            Private &wVar := aCols[n,i]
         Endif
      Next
   Endif

   While .t.

      k := at("+",chv_)
      if k > 0
         cCPO := substr(chv_,1,k-1)
         chv_ := substr(chv_,k+1)
         if at("->",cCpo) == 0 .and. type(cCpo) == "U"
            cChave := cChave + FieldGet(FieldPos(cCPO))
         else
            cChave := cChave + &cCpo
         endif
     Else
         if !Chv_ == readvar()
            cUlCpo := &Chv_
         endif
         Exit
     Endif

   Enddo

   cChv_ := cChave+cUlCpo

Else

   cChv_ := (&Chv_) 

Endif

DbGotop()
DbSeek(xFilial(cAlias)+cChv_)
Achou_:=FOUND()

DbSetOrder(ind_)
IF Empty(sem_dbf)
   Sele 0
ELSE
   Sele (Atu_)
ENDI

Set SoftSeek (.f.)

if cCom != " "
   M->&cCpoDest := &cCom
endif

RETU Achou_

Return

