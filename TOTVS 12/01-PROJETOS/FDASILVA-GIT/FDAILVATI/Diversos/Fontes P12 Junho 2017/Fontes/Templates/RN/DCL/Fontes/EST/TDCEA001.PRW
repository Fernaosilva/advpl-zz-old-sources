/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ TDCEA001 ³ Autor ³ TI0941 - ANTONIO CORD.³ Data ³   02/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Equaliza notas fiscais de saida de acordo com fator        ³±±
±±³          ³ informado no arquivo LBA, FATORES                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SF2,SD2, LB3-> Temperaturas                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³UpDate    ³ Matricula-Nome-Data-Solicitante                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#include "rwmake.ch"
Template Function TDCEA001()
Local I:=0, J:=0
Local nTamSX1   := Len(SX1->X1_GRUPO)
Local nTamNF	:= TamSX3('D3_X_NF')[1]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("_CAREA,_NREC,_CIND,TAMANHO,LIMITE,CDESC1")
SetPrvt("CDESC2,CDESC3,WNREL,CPERG,NOMEPROG,NLASTKEY")
SetPrvt("CSTRING,ARETURN,LI,LCONTINUA,M_PAG,TITULO")
SetPrvt("AMAT,lOkFat,_HORA,_DATA,_CCOMP1,_CCOMP2")
SetPrvt("_QUANT,NPOS,_PRODUTO,_CCAB2,CABEC1,CABEC2")
SetPrvt("I,lOkRegrav,_SALIAS,AREGS,J,")


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a integridade dos Arqquivos.                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aVetor := {}
_aRegs :={}
_SEQ:=""
_cArea     := Alias()
_nRec      := Recno()
_cInd      := IndexOrd()

Tamanho   := "M"
Limite    := 132
cDesc1    := PadC(" RELATORIO DE MOVIMENTACOES INTERNAS EQUALIZACAO ",74)
cDesc2    := ""
cDesc3    := ""
wnrel     := "CEA001"
_cPerg     := "CEA001"
nomeprog  := "TDCEA001"
nLastkey  :=  0
cString   := "SD2"
aReturn   := {"Branco",1,"Comercial",1,2,1,"",1}
li        :=  66
lContinua := .T.
m_pag     := 1        
_MV_PAR01 := CTOD('  /  /  ')
_MV_PAR02 := 1
lTemDados := .F.

CHKTEMPLATE("DCLEST")

Titulo    := PadC("Movimentacoes Internas a Equalizar ",74)

aAdd(_aRegs,{_cPerg,"01","Data Base......... ?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"02","Gera Mov.Interna.. ?","","","mv_ch2","N",01,0,0,"C","","mv_par02","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(_aRegs)
	If ! SX1->(dbSeek(PADR(_cPerg,nTamSX1)+_aRegs[i,2]))
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(_aRegs[i])
				FieldPut(j,_aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next


IF ! PERGUNTE(_CPERG,.T.)
	RETURN
ENDIF
_MV_PAR01:=MV_PAR01
_MV_PAR02:=MV_PAR02
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//areturn[4]==formato
//areturn[5]==m¡dia
//areturn[7]==filtro
//areturn[8]==ordem

//wnrel
// 8=.f.= desabilita dicionario de dados
// 9=mostra ordem
//10=comprimido/normal
//11=tamanho da letra
//12=habilita filtro

//m_pag:=1.1  NAO IMPRIME PAGINA DE PARAMETROS


RptStatus({|| RptDetail()})// Substituido pelo assistente de conversao do AP5 IDE em 21/01/01 ==> 	RptStatus({|| Execute(RptDetail)})

Return
	
// Substituido pelo assistente de conversao do AP5 IDE em 21/01/01 ==> 	Function RptDetail
Static Function RptDetail()
Local i:=0
Local nTamNF := TamSX3('D3_X_NF')[1]
Local lErroSG1:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio do processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DBSELECTAREA("SF2")
SetRegua(Reccount())
DBORDERNICKNAME("DCLSF2_01") //F2_FILIAL+DTOS(F2_X_DATA)+F2_X_HORA
aMat:={}
lOkFat:="S"
_DATA:=MV_PAR01

DBSEEK(XFILIAL("SF2")+DTOS(MV_PAR01),.T.)
WHILE ! EOF() .AND. SF2->F2_FILIAL == XFILIAL("SF2") .and. DTOS(SF2->F2_X_DATA) == DTOS(MV_PAR01)
	IncRegua()
	_HORA:=SUBSTR(SF2->F2_X_HORA,1,2)+SUBSTR(SF2->F2_X_HORA,4,2)
	
	IF EMPTY(SF2->F2_X_HORA) .OR. EMPTY(SF2->F2_X_DATA)
		DBSELECTAREA("SF2")
		DBSKIP()
		LOOP
	ENDIF
	
	IF SF2->F2_X_DATA <>  MV_PAR01
		DBSELECTAREA("SF2")
		DBSKIP()
		LOOP
	ENDIF
	
	DBSELECTAREA("SD2")
	DBSETORDER(3)
	DBSEEK(XFILIAL()+SF2->F2_DOC+SF2->F2_SERIE)
	
	WHILE SF2->F2_DOC == SD2->D2_DOC .AND. SF2->F2_SERIE == SD2->D2_SERIE
		
		SB1->(DBSEEK(XFILIAL()+SD2->D2_COD))
		DBSELECTAREA("SF4")
		DBSETORDER(1)
		IF ! DBSEEK(XFILIAL()+SD2->D2_TES)
			DBSELECTAREA("SD2")
			DBSKIP()
			LOOP
		ELSE
			IF SF4->F4_ESTOQUE<>"S"
				DBSELECTAREA("SD2")
				DBSKIP()
				LOOP
			ENDIF
		ENDIF
		
		DBSELECTAREA("LBA")
		DBSETORDER(1)
		lGravo:=.F.
		_DIF:=0
		IF SB1->B1_X_REQUI <> 'S'
			// PRODUTO DE APROPRIACAO DIRETA
			IF DBSEEK(XFILIAL()+DTOS(_DATA)+SD2->D2_COD)
				WHILE LBA->LBA_FILIAL == xFilial("LBA") .AND.;
					LBA->LBA_DATA   == _DATA          .AND.;
					LBA->LBA_COD    == SD2->D2_COD
					IF _HORA >= LBA->LBA_HORAIN .AND. _HORA < LBA->LBA_HORAFI
						DBSELECTAREA("SD2")
						RECLOCK("SD2",.F.)
						SD2->D2_X_TQ1 := LBA->LBA_TANQUE
						SD2->D2_X_QTD1:= (IF(SD2->D2_RET20G == 'S',1,LBA->LBA_FATOR) * SD2->D2_QUANT)
						MSUNLOCK()
						_DIF:=(SD2->D2_QUANT-SD2->D2_X_QTD1)
						lGravo:=.T.
						EXIT
					ENDIF
					DBSELECTAREA("LBA")
					DBSKIP()
				ENDDO
				nPos := aScan(aMat,{ |X| X[1] == SD2->D2_COD+SD2->D2_LOCAL+DTOS(_DATA)})
				if nPos == 0
					Aadd(aMat,{SD2->D2_COD+SD2->D2_LOCAL+DTOS(_DATA),SD2->D2_COD,SD2->D2_LOCAL,_DATA,(SD2->D2_QUANT-SD2->D2_X_QTD1),"          ",0})
				else
					aMat[nPos,5] := aMat[nPos,5] + (SD2->D2_QUANT-SD2->D2_X_QTD1)
				Endif
				IF ! lGravo
					MsgBox(" Nao Existe Fator Produto "+ALLTRIM(SD2->D2_COD)+" Data Saida: "+DTOC(SF2->F2_X_DATA)+" Hora: "+SF2->F2_X_HORA,"Atencao","Info")
					lOkFat:="N"
				ENDIF
			ELSE
				MsgBox("Nao Existe Fator Produto "+SD2->D2_COD+" Data Saida: "+DTOC(SF2->F2_X_DATA)+" Hora: "+SF2->F2_X_HORA,"Atencao","Info")
            lOkFat:="N"
			ENDIF
		ELSE
			DBSELECTAREA("SG1")
			DBORDERNICKNAME("DCLSG1_01")
			DBSEEK(XFILIAL()+SD2->D2_COD+DTOS(_DATA),.T.)
			dFim:=SG1->G1_FIM
			_VEZES:=0
			_SEQ:=""
			WHILE SD2->D2_COD == SG1->G1_COD .AND. ! EOF() .AND. dFim == SG1->G1_FIM
				_DIF:=0
				_VEZES:=_VEZES+1
				_SEQ:=SUBSTR(SG1->G1_TRT,3,1)
				DBSELECTAREA("LBA")
				DBSETORDER(1)
				
				//Valida cadastro de estrutura
				lErroSG1 := .F. 
				If Empty(_SEQ) .Or. SD2->(FieldPos("D2_X_TQ"+_SEQ)) == 0 .Or. SD2->(FieldPos("D2_X_QTD"+_SEQ)) == 0
					lErroSG1 := .T.
					Exit
				EndIf
				IF DBSEEK(XFILIAL()+DTOS(_DATA)+SG1->G1_COMP)
					WHILE LBA->LBA_FILIAL == xFilial("LBA") .AND.;
						LBA->LBA_DATA   == _DATA          .AND.;
						LBA->LBA_COD    == SG1->G1_COMP
						IF _HORA >= LBA->LBA_HORAIN .AND. _HORA < LBA->LBA_HORAFI
							DBSELECTAREA("SD2")
							RECLOCK("SD2",.F.)
							_Tanque:="SD2->D2_X_TQ"+_SEQ
							_QTD   :="SD2->D2_X_QTD"+_SEQ
							&(_Tanque):= LBA->LBA_TANQUE
							&(_QTD)   := (IF(SD2->D2_RET20G == 'S',1,LBA->LBA_FATOR) * (SD2->D2_QUANT*SG1->G1_QUANT))
							MSUNLOCK()
							_DIF:=(SD2->D2_QUANT*SG1->G1_QUANT) - (LBA->LBA_FATOR * (SD2->D2_QUANT*SG1->G1_QUANT))
							lGravo:=.T.
							EXIT
						ENDIF
						DBSKIP()
					ENDDO
					nPos := aScan(aMat,{ |X| X[1] == SG1->G1_COMP+SD2->D2_LOCAL+DTOS(_DATA)})
					if nPos == 0
						Aadd(aMat,{SG1->G1_COMP+SD2->D2_LOCAL+DTOS(_DATA),SG1->G1_COMP,SD2->D2_LOCAL,_DATA,_DIF,"          ",0})
					else
						aMat[nPos,5] := aMat[nPos,5] + _DIF
					ENDIF
				ELSE
					MsgBox("Nao Existe Fator Produto "+ALLTRIM(SG1->G1_COMP)+" Data Saida: "+DTOC(SF2->F2_X_DATA)+" Hora: "+SF2->F2_X_HORA,"Atencao","Info")
					lOkFat:="N"
					EXIT
				ENDIF
				DBSELECTAREA("SG1")
				DBSKIP()
			ENDDO
			IF lErroSG1
				MsgBox(" Erro no cadastro da Estrutura "+ALLTRIM(SD2->D2_COD),"Atencao","Info")
				lOkFat:="N"
			ElseIF _VEZES<VAL(_SEQ)
				MsgBox(" Nao Existe Fatores para algum Item da Estrutura "+ALLTRIM(SD2->D2_COD)+" DATA SAIDA: "+DTOC(SF2->F2_X_DATA)+" HORA: "+SF2->F2_X_HORA,"Atencao","Info")
				lOkFat:="N"
			ENDIF
		ENDIF
		DBSELECTAREA("SD2")
		DBSKIP()
	ENDDO
	DBSELECTAREA("SF2")
	DBSKIP()
ENDDO


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO DOS DADOS FILTRADOS  NO VETOR                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,.F.,.F.,Tamanho,.F.)
If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif
_cCab2:=""

Cabec1:="Produto                     Local   Data Ref.    Qtd.a Gerar     Qtd.ja Gravada   Status"
//XXXX  XXXXXXXXXXXXXXXXXXXX   XX     99/99/99     999,999,999       999,999,999   XXXXXXXXX
//1                            30     37           50                 69            83
cabec2:=""
li:=60
_MV_PAR01:=MV_PAR01
_MV_PAR02:=MV_PAR02


DBSELECTAREA("LB6") 
DBSETORDER(1)     
DBSEEK(XFILIAL("LB6"))
WHILE ! EOF() .AND. LB6->LB6_FILIAL == XFILIAL("LB6") 
	DBSELECTAREA("LBA")      
	DBSETORDER(1) 
	DBSEEK(XFILIAL("LBA")) 
	WHILE ! EOF() .AND. LBA->LBA_FILIAL = XFILIAL("LBA") 
		nPos := aScan(aMat,{ |X| X[1] == LBA->LBA_COD+LB6->LB6_LOCAL+DTOS(_DATA)})
		if nPos == 0
			Aadd(aMat,{LBA->LBA_COD+LB6->LB6_LOCAL+DTOS(_DATA),LBA->LBA_COD,LB6->LB6_LOCAL,_DATA,0,"          ",0})
		Endif
		DBSKIP()
	ENDDO
	DBSELECTAREA("LB6")
	DBSKIP()
ENDDO

lOkTm:=.T.
DBSELECTAREA("SF5")
DBORDERNICKNAME("DCLSF5_01")
IF ! DBSEEK(XFILIAL()+"EQ"+"R")
	MsgBox("Mov. Internos Req. para equalizacao nao cadastrado","Atencao","Info")
   lOkTm:=.F.
ELSE
	_TMR:=SF5->F5_CODIGO
ENDIF

IF ! DBSEEK(XFILIAL()+"EQ"+"D")
	MsgBox("Mov. Internos Dev. para equalizacao nao cadastrado","Atencao","Info")
   lOkTm:=.F.
ELSE
	_TMD:=SF5->F5_CODIGO
ENDIF

DBSELECTAREA("SF5")
DBSETORDER(1)

Begin Transaction

IF lOkTm
	For i:=1 to Len(aMat)
		lOkRegrav:=.T.
		If li > 55
			li :=1
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
			LI:=li+1
		EndIf
		IF _DATA > GETMV("MV_ULMES")
			DBSELECTAREA("SD3")
	        DBORDERNICKNAME("DCLSD3_01")
    	    IF SD3->(DBSEEK(XFILIAL("SD3")+Space(nTamNF)+"EQ"+" "+DTOS(_DATA)+aMat[i,2]+aMat[i,3]))
			   aMat[i,7]:=SD3->D3_QUANT
				//Se for diferente arredondando e não arredondando Ex.: 147,545 ... as vezes retorna 147,54 e as vezes retorna 147,55 -> Precisa entender melhor o que faz no SD3
				IF SD3->D3_QUANT <> NoRound(IIF(SD3->D3_TM<='500',aMat[i,5],(aMat[i,5] * -1))) .and.  SD3->D3_QUANT <> Round(IIF(SD3->D3_TM<='500',aMat[i,5],(aMat[i,5] * -1)),2)    
					aMat[i,6]:="###### <> #########"
					IF _MV_PAR02 == 1
						DBSELECTAREA("SD3")
						RECLOCK("SD3",.F.)
						SD3->D3_ESTORNO:="S"
						MSUNLOCK()
						_NUMSEQ:=SD3->D3_NUMSEQ
						lMsErroAuto:=.F.
						aVetor:={ {"D3_TM",IIF(SD3->D3_TM<"501",_TMR,_TMD),NIL},;
						{"D3_COD",SD3->D3_COD,NIL},;
						{"D3_QUANT",SD3->D3_QUANT,NIL},;
						{"D3_LOCAL",SD3->D3_LOCAL,NIL},;
						{"D3_NUMSEQ",SD3->D3_NUMSEQ,NIL},;
						{"D3_DOC"  ,NextNumero("SD3",2,"D3_DOC",.T.),NIL},;
						{"D3_EMISSAO",SD3->D3_EMISSAO,NIL}}
						MSExecAuto({|x,y| mata240(x,y)},aVetor,3) //Inclusao
						If lMsErroAuto
							MOSTRAERRO()
							DisarmTransaction()
						Endif
						RECLOCK("SD3",.F.)
						SD3->D3_ESTORNO:="S"
						SD3->D3_TM:=IIF(SD3->D3_TM==_TMR,"999","499")
						SD3->D3_NUMSEQ:=_NUMSEQ
						MSUNLOCK()
						aMat[i,6]:="Regravado com Sucesso"
					ENDIF
				ELSE
					aMat[i,6]:="======== OK ==========="
					lOkReGrav:=.F.
				ENDIF
			ENDIF
			
			IF lOkReGrav .AND. _MV_PAR02 == 1 .AND. aMat[i,5]<>0 .AND. lOkFat=="S"
				DBSELECTAREA("SB1")
				DBSEEK(XFILIAL()+aMat[i,2])
				lMsErroAuto := .F.
				DBSELECTAREA("SD3")
				aVetor:={ {"D3_TM"     ,IIF(aMat[i,5]>0,_TMD,_TMR),NIL},;
				{"D3_COD"    ,aMat[i,2],NIL},;
				{"D3_QUANT"  ,IIF(aMat[i,5]>0,aMat[i,5],(aMat[i,5] * -1)),NIL},;
				{"D3_LOCAL"  ,aMat[i,3],NIL},;
				{"D3_X_TMT"  ,"EQ",NIL},;
				{"D3_DOC"  ,NextNumero("SD3",2,"D3_DOC",.T.),NIL},;
				{"D3_EMISSAO",_DATA,NIL}}
				MSExecAuto({|x,y| mata240(x,y)},aVetor,3) //Inclusao
				If lMsErroAuto
					MOSTRAERRO()
					DisarmTransaction()
				Endif
				aMat[i,6]:=" Gravado com Sucesso "
			ENDIF
		ELSE
			aMat[i,6]:=" Fechamento ja Promovido "
		ENDIF
		aVetor:={}
		SB1->(DBSEEK(XFILIAL()+aMat[i,2]))
		If aMat[i,5] <> 0 .Or. aMat[i,7] <> 0  //Só imprime se tiver quantidade equalizada ou ajustada ou diferença
			lTemDados := .T.
			@ li,00 PSAY ALLTRIM(aMat[i,2])+"  "+SUBSTR(SB1->B1_DESC,1,20)
			@ li,31 PSAY aMat[i,3]
			@ li,38 PSAY aMat[i,4]
			@ li,50 PSAY aMat[i,5] PICTURE "@R 999,999,999"
			@ li,69 PSAY aMat[i,7] PICTURE "@R 999,999,999"
			@ li,83 PSAY aMat[i,6]
			LI:=li+1
		Endif
	next
ENDIF

If !lTemDados 
	Li:= 8
	@ li,00 PSAY "Não existem dados para ser impresso..."
Endif

End Transaction

LI:=li+1

Roda(0," ",Tamanho)
Set device to Screen
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se em disco, desvia para Spool                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1    // Se Saida para disco, ativa SPOOL
	Set Printer TO
	Commit
	ourspool(wnrel)
Endif
ms_flush()

dbSelectArea(_cArea)
dbSetOrder(_cInd)
dbGoto(_nRec)

RETURN


