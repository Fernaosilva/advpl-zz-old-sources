//#Include "NFSAIVEI.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ NFSAIVEI ³ Autor ³  Renata               ³ Data ³ 01/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Imprime Nota Fiscal de Veiculos (Saida) - Geral            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER FUNCTION NFSAIVEI()

//IF SM0->M0_CODIGO = "01" //EMPRESA      
//   EXECBLOCK("MS_NSVEI",.F.,.F.,{VV0->VV0_NUMNFI,VV0->VV0_SERNFI})
//ENDIF

LOCAL i := 0      
LOCAL xz := 0        
LOCAL cInsPro := ""
LOCAL cCompac := "" 

SetPrvt("aDriver,cObserv1,cObserv2,cObserv3,cObserv4,cObserv5,cTitulo,cDesc1,cDesc2,cDesc3,cNomeImp,lServer,cTamanho")

aReturn :=  { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }

aDriver := LeDriver()
cCompac := aDriver[1]
cNormal := aDriver[2]

cTitulo := cDesc1  := cDesc2 := cDesc3 := ""

cNomeRel :=  "NFSAIVEI"
cDrive     := GetMv("MV_DRVNFI")
cNomeImp   := GetMv("MV_PORNFI")
ctamanho := "M"
cAlias   := "VV0"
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
cString  := "VV0"
Li       := 80
m_Pag    := 1

wnRel    := "VEIVM010"

nomeprog  := "NFSAIVEI"
tamanho   := "M"
nCaracter := 15

cNumNF := ParamIxb[1]
cSerNF := ParamIxb[2]

FG_SEEK("VV0","cNumNF+cSerNF",4,.f.)
FG_SEEK("VVA","VV0->VV0_NUMTRA",1,.f.)
FG_SEEK("VVG","VVA->VVA_CHAINT+VVA->VVA_TRACPA",2,.f.)
FG_SEEK("VV1","VVA->VVA_CHAINT",1,.f.)
FG_SEEK("VV2","VV1->VV1_CODMAR+VV1->VV1_MODVEI",1,.f.)
FG_SEEK("VV8","VV2->VV2_TIPVEI",1,.f.)
FG_SEEK("VVB","VV2->VV2_CATVEI",1,.f.)
FG_SEEK("VVE","VV2->VV2_ESPVEI",1,.f.)
FG_SEEK("VE1","VV1->VV1_CODMAR",1,.f.)
FG_SEEK("SA1","VV0->VV0_CODCLI+VV0->VV0_LOJA",1,.f.)
FG_SEEK("SA2","VV0->VV0_CODCLI+VV0->VV0_LOJA",1,.f.)
FG_SEEK("SA3","VV0->VV0_CODVEN",1,.f.)
FG_Seek("SB1","VVA->VVA_CHAINT",1,.f.)
FG_Seek("SE4","VV0->VV0_FORPAG",1,.f.)
FG_Seek("SD2","VV0->VV0_NUMNFI+VV0->VV0_SERNFI",3,.f.)
FG_Seek("SF2","VV0->VV0_NUMNFI+VV0->VV0_SERNFI",1,.f.)
FG_Seek("SF4","VVA->VVA_CODTES",1,.f.)


if FG_SEEK("SA4","VV0->VV0_CODTRA",1,.f.)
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

for i:= 1 to 5
	
	cKeyAce := VVA->VVA_OBSMEM + strzero(i,3)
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
SM0->(dbseek(cEmpant+cFilant))
cCGCFil := transform(left(SM0->M0_CGC,14),"@R 99.999.999/9999-99")

cEndEmp := left(SM0->M0_ENDENT,30)
cCEPFil := transform(SM0->M0_CEPENT,"@R 99.999-999")
cInMFil := transform(SM0->M0_CODMUN,"@R 999.999/9")
cTelFil := SM0->M0_TEL
cFaxFil := SM0->M0_FAX
cInsFil := SM0->M0_INSC
cCidFil := SM0->M0_CIDENT
cEstFil := SM0->M0_ESTENT

//leasing - banco
if !EMPTY(VV0->VV0_CBCOAA)
   FG_SEEK("SA6","VV0->VV0_CBCOAA+VV0->VV0_ABCOAA",1,.f.)
//if !EMPTY(VV0->VV0_CLIALI)
//	FG_SEEK("SA6","VV0->VV0_CLIALI+VV0->VV0_LOJALI",1,.f.)
	cNomPro := SA6->A6_NOME
	cCodPro := SA6->A6_COD
	cEndPro := SA6->A6_END
	cBaiPro := Subs(SA6->A6_BAIRRO,1,15)
	cCepPro := transform(SA6->A6_CEP,"@R 99999-999")
	cCGCCPF1  := subs(transform(SA6->A6_CGC,PicPes(RetPessoa(SA6->A6_CGC))),1,at("%",transform(SA6->A6_CGC,PicPes(RetPessoa(SA6->A6_CGC))))-1)
	cCGCPro   := cCGCCPF1 + space(18-len(cCGCCPF1))
	//cInsPro := SA6->A6_INSCR - nao existe este campo no cadastro SA6
	cCidPro := SA6->A6_MUN
	cEstPro := SA6->A6_EST
	cFonPro := SA6->A6_TEL	
 else	
  IF SF2->F2_TIPO $ "B/D"                
     FG_SEEK("SA2","VV0->VV0_CLIALI+VV0->VV0_LOJALI",1,.f.)
     cNomPro := SA2->A2_NOME
	  cCodPro := SA2->A2_COD
	  cEndPro := SA2->A2_END
	  cBaiPro := Subs(SA2->A2_BAIRRO,1,15)
	  cCepPro := transform(SA2->A2_CEP,"@R 99999-999")
	  cCGCCPF1  := subs(transform(SA2->A2_CGC,PicPes(RetPessoa(SA2->A2_CGC))),1,at("%",transform(SA2->A2_CGC,PicPes(RetPessoa(SA2->A2_CGC))))-1)
	  cCGCPro   := cCGCCPF1 + space(18-len(cCGCCPF1))
	  cInsPro := SA2->A2_INSCR
	  cCidPro := SA2->A2_MUN
	  cEstPro := SA2->A2_EST
	  cFonPro := SA2->A2_TEL
  else
     FG_SEEK("SA1","VV0->VV0_CLIALI+VV0->VV0_LOJALI",1,.f.)
	  cNomPro := SA1->A1_NOME
	  cCodPro := SA1->A1_COD
	  cEndPro := Alltrim(SA1->A1_END)//+", "+Alltrim(SA1->A1_NUMERO)
	  cBaiPro := Subs(SA1->A1_BAIRRO,1,15)
	  cCepPro := transform(SA1->A1_CEP,"@R 99999-999")
	  cCGCCPF1  := subs(transform(SA1->A1_CGC,PicPes(RetPessoa(SA1->A1_CGC))),1,at("%",transform(SA1->A1_CGC,PicPes(RetPessoa(SA1->A1_CGC))))-1)
	  cCGCPro   := cCGCCPF1 + space(18-len(cCGCCPF1))
	  if len(Alltrim(SA1->A1_CGC)) > 12
	     cInsPro := SA1->A1_INSCR                                        //22
	  //else
	  //	cInsPro := SA1->A1_RGCLI
	  endif
	  cCidPro := SA1->A1_MUN
	  cEstPro := SA1->A1_EST
	  cFonPro := SA1->A1_TEL
  endif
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
cEstado := if(VV1->VV1_ESTVEI="1","USADO","NOVO") //usado / novo
cOpcFab := transform(VV1->VV1_OPCFAB,"@R !!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!/!!!")
cOpcFab := subs(cOpcFab,1,at("   /",cOpcFab))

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

aTit  := {}
aTit1 := {}

dbselectArea("SE1")
DbSetOrder(1)
dbgotop()
DbSeek(xFilial("SE1")+SF2->F2_PREFIXO+SF2->F2_DUPL)

nPar := 0
nValor := 0

//if SE4->E4_VISPRZ = "1"
	
  //	aAdd(aTit,{"VEI"+SF2->F2_DOC+"/1",transform(SF2->F2_VALBRUT,"@e 999,999.99"),dDatabase})
	
//else
	
	do while !eof() .and. SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM = SF2->F2_FILIAL+SF2->F2_PREFIXO+SF2->F2_DUPL
		
//		if SE4->E4_CODIGO = "006" //VIP
//			exit
//		endif
		
		if !SE1->E1_TIPO $ "DP /CD /TP /NF /"
			aAdd(aTit,{"ENTRADA",transform(SE1->E1_VALOR,"@e 999,999.99"),SE1->E1_VENCTO})
		else
			aAdd(aTit,{SE1->E1_PREFIXO+SE1->E1_NUM+"/"+SE1->E1_PARCELA,transform(SE1->E1_VALOR,"@e 999,999.99"),SE1->E1_VENCTO})
		endif
		
		if SE1->E1_PARCELA  >="1"
			nValor := nValor + SE1->E1_VALOR
		endif
		
		if SE4->E4_TIPO = "A"
			if SE1->E1_PARCELA = "0"
				n_Razao := SE1->E1_VENCTO - SE1->E1_EMISSAO
				d_Ant := SE1->E1_VENCTO
				aAdd(aTit1,strzero(n_Razao,3))
				npar++
			elseif SE1->E1_PARCELA = "1" .and. npar = 0
				n_Razao := SE1->E1_VENCTO - SE1->E1_EMISSAO
				d_Ant := SE1->E1_VENCTO
				aAdd(aTit1,strzero(n_Razao,3))
			else
				d_Ant := SE1->E1_VENCTO
				n_Razao := SE1->E1_VENCTO - d_Ant
				aAdd(aTit1,strzero(n_Razao,3))
			endif
		endif
		
		dbselectArea("SE1")
		dbskip()
		
	enddo
	
//endif

DbSelectArea("SE4")
Dbsetorder(1)
dbgotop()
DbSeek(xFilial("SE4")+SF2->F2_COND)

if SE4->E4_TIPO # "A"
	cDesFpg := SF2->F2_COND+" - "+SE4->E4_DESCRI
elseif SE4->E4_TIPO = "A" .and. SE4->E4_CODIGO = "006"   //VIP
	cDesFpg := SF2->F2_COND+" - "+"A PRAZO"
else
	cDescri := ""
	for xz = 1 to len(aTit1)
		cDescri := cDescri + atit1[xz] + ","
	next
	if len(aTit1) = 0
		cDescri := "A VISTA"
	else
		cDescri := cDescri + " Dias"
	endif
	cDesFpg := SF2->F2_COND+" - "+cDESCRI
endif

aPag := 1
nQtdPag := 1

cNum := SF2->F2_DOC + " " + StrZero(aPag,2) + "/" + Strzero(nQtdPag,2) + &cCompac

cDatEmi := Subs(Dtos(SF2->F2_EMISSAO),7,2) + "/" + Subs(Dtos(SF2->F2_EMISSAO),5,2) + "/" + Subs(Dtos(SF2->F2_EMISSAO),1,4)

//************************** IMPRESSAO ***********************************************

SETPRC(1,0)
cNormal := "CHR(18)"
cCompac := "CHR(15)"
@ 01, 01 pSay CHR(27) + '0' + &cNormal           //8 linhas por polegada
@ 01, 01 pSay CHR(27) + 'C' + CHR(96) + &cNormal //TAMANHO DO FORMULARIO


@ 03,53  psay "X" +space(15)+cNum //1

@ 12,01 psay &cCompac
@ 13,01 psay SF4->F4_TEXTO
@ 13,49 psay SD2->D2_CF

@ 17,01 psay &cNormal + left(cNomPro,40)  + " (" + cCodPro + ")"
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

@ 27,30 psay &cCompac  + cTipVei + " MARCA: " + cMarca + Space(11) + SB1->B1_ORIGEM + Space(4) + SD2->D2_UM + Space(3) + Transform(SD2->D2_QUANT,"@E 99999") + Space(3) + Transform(SF2->F2_VALMERC-VV0->VV0_DESACE,"@E 999,999,999.99") + Space(3) + Transform(SF2->F2_VALMERC-VV0->VV0_DESACE,"@E 999,999,999.99") + Space(1) + if(SD2->D2_VALICM>0, Transform(SD2->D2_PICM,"@E 99.99"),"00.00")
@ 28,30 psay "RENAVAM: " + cRenava   
@ 29,30 psay "COD. " + " MODELO: " + " " + cModVei + " " + cDesMod   // Modelo Veiculo
@ 30,30 psay "CHASSI: " + left(VV1->VV1_CHASSI,21) + If( VV1->VV1_ESTVEI=="1" , " PLACA.....: " + cPlavei + " " , " " ) //+ OemToAnsi(STR0023) // Usado: Placa Veiculo
@ 31,30 psay "CATEGORIA: " + cCatego + " ESPECIFICAO: " + cEspeci 
@ 32,30 psay "PROCED: " + cProced + " COR: " + cCorVei + " ESTADO: " + cEstado   
@ 33,30 psay "COMBUSTIVEL: " + cCombus + " ANO FABRIC: " + left(cAnoFab,4)+ " ANO MODELO: " + cAnoMod
@ 34,30 psay OemToAnsi("OPCIONAIS DE FABRICA: ") + Substr(cOpcFab,1,59)
@ 35,30 psay Substr(cOpcFab,61)

/*@ 36,30 psay cObserv1
@ 37,30 psay cObserv2
@ 38,30 psay cObserv3
@ 39,30 psay cObserv4
@ 40,30 psay cObserv5*/

cDecl  := ""
cDecl1 := ""
cDecl2 := ""
cDecl3 := ""
cDecl4 := ""
cCgcCpf3 := ""
cCid := ""
cEst := ""
cCep := ""
cIns := ""
cEnd := ""
cRg  := ""
//if !EMPTY(VV0->VV0_CLIALI)
//	FG_SEEK("SA1","VV0->VV0_CODCLI+VV0->VV0_LOJA",1,.f.)
if !EMPTY(VV0->VV0_CBCOAA)
	FG_SEEK("SA1","VV0->VV0_CODCLI+VV0->VV0_LOJA",1,.f.)
	cNom  := rtrim(SA1->A1_NOME)
	cCGCCPF2 := subs(transform(SA1->A1_CGC,PicPes(RetPessoa(SA1->A1_CGC))),1,at("%",transform(SA1->A1_CGC,PicPes(RetPessoa(SA1->A1_CGC))))-1)
	cCGCCPF3 := cCGCCPF2 + space(18-len(cCGCCPF2))
	cCid     := rtrim(SA1->A1_MUN)
	cEst     := SA1->A1_EST
	cIns     := SA1->A1_INSCR
	cRg      := SA1->A1_PFISICA
	cCep     := SA1->A1_CEP
	cEnd     := Alltrim(SA1->A1_END)//+", "+Alltrim(SA1->A1_NUMERO)
   cFon     := SA1->A1_TEL     
endif

FG_SEEK("VV3","VV0->VV0_TIPVEN",1,.F.)
if VV3->VV3_TIPVEN = "RD"
	cDecl := "COM RESERVA DE DOMINIO A FAVOR DE "
	cDecl := cDecl + rtrim(SA1->A1_NOME)
elseif VV3->VV3_TIPVEN = "AL"
	cDecl := "COM ALIENACAO FIDUCIARIA A FAVOR DE "
	cDecl := cDecl + rtrim(SA1->A1_NOME)	
elseif VV0->VV0_TIPVEN = "CA" .AND. VV0->VV0_CATVEN = "7" //LESING
	cDecl := "Arrendatario: "+cNom
	cDecl1:= "CNPJ/CPF: "+cCGCCPF3
	cDecl2:= "End: "+cEnd
	cDecl3:= "Cidade/UF: "+alltrim(cCid)+"-"+cEst
	cDecl4:= "Fone: "+cFon
elseif VV3->VV3_TIPVEN = "CA"
	cDecl := "COM ARRENDAMENTO MERCANTIL A FAVOR DE "
	cDecl := cDecl + rtrim(SA1->A1_NOME)
else
	cDecl := "SEM RESTRICOES "
endif

if VV0->VV0_OPEMOV ="0"  //venda
	if VV0->VV0_TIPVEN = "CA" .AND. VV0->VV0_CATVEN = "7"   
		@ 37,030 psay cDecl
		@ 38,030 psay cDecl1
		@ 39,030 psay cDecl2
		@ 40,030 psay cDecl3
		@ 41,030 psay cDecl4		
	else	
		@ 37,030 psay LEFT(cDecl,70)
		@ 38,030 psay SUBSTR(cDecl,71,70)
		@ 39,030 psay SUBS(cDecl,141)
	endif	
endif

@ 60,001 psay &cNormal
@ 60,004 psay Transform(SF2->F2_BASEICM,"@E 999,999,999.99")      
@ 60,019 psay Transform(SF2->F2_VALICM ,"@E 999,999,999.99")
@ 60,034 psay Transform(SF2->F2_BRICMS ,"@E 999,999,999.99")
@ 60,049 psay Transform(SF2->F2_ICMSRET,"@E 999,999,999.99")
@ 60,063 psay Transform(SF2->F2_VALMERC,"@E 999,999,999.99")
                                                                                 
@ 63,019 psay Transform(SF2->F2_SEGURO ,"@E 999,999,999.99")    //DESP. ACESSORIA
@ 63,034 psay Transform(VV0->VV0_DESACE,"@E 999,999,999.99")    //DESP. ACESSORIA
@ 63,063 psay Transform(SF2->F2_VALBRUT,"@E 999,999,999.99")

@ 67,002 psay cNomTra
@ 67,048 pSay cEmiFre
@ 67,063 psay cCGCTra

@ 70,001 psay cEndTra
@ 70,042 psay cCidTra
@ 70,058 psay cEstTra
@ 70,063 psay cINSTra

@ 72,026  psay cMarca  //48 52

nLin := 75  //52

if VV0->VV0_OPEMOV ="0"  //venda
	@ 	nLin,001  psay "VENDEDOR:" + cVended  //50
	nLin := nLin + 1
	@ nLin,001  psay "FORMA PGTO:" + cDesFpg
	nLin := nLin + 2
/*	@ nLin,001  psay ""//OemToAnsi(STR0060)  //via de transporte rodoviario
else
	@ nLin,001  psay ""//OemToAnsi(STR0059) + cVended  
	nLin := nLin + 1
	@ nLin,002  psay ""//OemToAnsi(STR0060)  //via de transporte rodoviario*/
endif

/*if FG_Seek("SM4","SF4->F4_FORMULA",1,.F.)   //MENSAGENS DA NOTA FISCAL
	nLin := nLin + 1
	@ nLin,001  psay subs(SM4->M4_FORMULA,1,64)
	nLin := nLin + 1
	@ nLin,001  psay subs(SM4->M4_FORMULA,65,64)
endif*/

if ALLTRIM(SD2->D2_CF) $ "5405/6404" //VENDA ZERO
	@ nLin,001  psay "Imposto Recolhido por Substituicao,"
	nLin := nLin + 1
	@ nLin,001  psay "atr. 374 do RICMS/00."
endif
if ALLTRIM(SD2->D2_CF) == "5912" //DEMONSTRACAO ZERO/USADO DENTRO DO ESTADO DE SP
	@ nLin,001  psay "Nao incidencia do ICMS cf.art.319,"
	nLin := nLin + 1
	@ nLin,001  psay "Livro II DO RICMS/00,devendo a"
	nLin := nLin + 1
   @ nLin,001  psay "mercadoria retornar a origem"
   nLin := nLin + 1
   @ nLin,001  psay "em 60 dias."
endif
if ALLTRIM(SD2->D2_CF) $ "5914" //EXPOSICAO ZERO/USADO
	@ nLin,001  psay "Isento de ICMS cf.art.33,Livro VI,"
	nLin := nLin + 1
   @ nLin,001  psay "Anexo I,Decreto do RICMS/00."
endif

@ 89,01 psay &cNormal
@ 90,69 psay cNum   

//eject

Set Printer to
Set Printer Off
Set device to Screen

Ms_Flush()

//Copy File &(__RELDIR+cNomeRel+".##R") to &(GetMv("MV_PORNFI"))

Return

// FUNCAO PARA IMPRIMIR OS TITULOS DA NOTA FISCAL
/*Static Function FS_FATUR()
***********************

if SE4->E4_TIPO = "A" .and. SE4->E4_CODIGO = "006"   //VIP
	return
endif

nLin := 17

if len(aTit) <= 12
	
	asort(aTit,1,,{|x,y| x[3] < y[3]})
	
	for xa = 1 to len(aTit)
		
		if strzero(xa,2) $ "01/04/07/10"
			@ nLin, 000 pSay aTit[xa,1] //DUPLICATA
			@ nLin, 017 pSay aTit[xa,2] //VALOR
			@ nLin, 032 pSay aTit[xa,3] //VENCTO
		elseif strzero(xa,2) $ "02/05/08/11"
			@ nLin, 047 pSay aTit[xa,1]
			@ nLin, 063 pSay aTit[xa,2]
			@ nLin, 078 pSay aTit[xa,3]
		elseif strzero(xa,2) $ "03/06/09/12"
			@ nLin, 093 pSay aTit[xa,1]
			@ nLin, 110 pSay aTit[xa,2]
			@ nLin, 126 pSay aTit[xa,3]
			nLin++
		endif
		
	next
	
else
	
	if subs(aTit[1,1],11,1) = "0"    //tem entrada
		
		@ nLin, 000 pSay aTit[xa,1] //DUPLICATA
		@ nLin, 017 pSay aTit[xa,2] //VALOR
		@ nLin, 032 pSay aTit[xa,3] //VENCTO
		
		@ nLin, 047 pSay "A Prazo"   // total a prazo
		@ nLin, 063 pSay nValor
		
	endif
	
endif

return
*/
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
LOCAL i := 0
LOCAL Atu_:=SELECT(),Ind_, Sem_dbf:=ALIAS(), Achou_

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