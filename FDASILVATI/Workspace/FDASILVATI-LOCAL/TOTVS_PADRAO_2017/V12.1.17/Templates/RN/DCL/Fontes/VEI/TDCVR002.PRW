 /*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ TDCVR002 ³ Autor ³ TI1549 - ANDRE MELO   ³ Data ³ABRIL/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Folha de Vistoria de Motoristas                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SX5 - LBY                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³UpDate    ³ Template DCL - Veiculos                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

#include "rwmake.ch"

Template Function TDCVR002()

SetPrvt("_CAREA,_NREC,_CIND,TITULO,CABEC1,CABEC2")
SetPrvt("TAMANHO,LIMITE,CDESC1,CDESC2,CDESC3,WNREL")
SetPrvt("CPERG,NOMEPROG,NLASTKEY,CSTRING,ARETURN,LI")
SetPrvt("LCONTINUA,M_PAG,CARACTER,NLIN,DESCR,_TABELA")
SetPrvt("AVETMAT,_CONT,_TOT,CONTROL,I,_SALIAS")
SetPrvt("AREGS,J,")
CHKTEMPLATE("DCLVEI")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Vari veis Parametros                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Tamanho   := "M"
Limite    := 220
cDesc1    := PadC("Este programa tem como objetivo imprimir a folha com as   ",74)
cDesc2    := PadC("informacoes dos itens vistoriados do motorista...         ",74)
cDesc3    := PadC("Template DCL - Veiculos                                   ",74)
wnrel     := "CVR002"
cPerg     := "CVR002"
nomeprog  := "TDCVR002"
nLastkey  :=  0
cString   := "LBY"
aReturn   := {"Branco",1,"Comercial",2,2,1,"",1}
li        :=  66
lContinua := .T.
m_pag     := 1
Caracter  := 18
Titulo    := PadC("INSPECAO DE MOTORISTA",74)
Cabec1    := ""
Cabec2    := ""

_cPerg:="CVR002"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas para parƒmetros              ³
//³ mv_par01  // CPF DO MOTORISTA                     ³
//³ mv_par02  // IMPRIME SOMENTE ITENS EM DESACORDO   ³
//³ mv_par03  // COM OU SEM OBSERVACOES               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//PutSx1( cPerg, "01","CPF..........?","","","mv_ch1","C",15,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","LBY","")
//PutSx1( cPerg, "02","Imprime......?","","","mv_ch2","N",01,0,0,"C","","mv_par02","Todos Itens","","","","","So Pendentes","","","","","","","","","","","","","")
//PutSx1( cPerg, "03","Com Obs......?","","","mv_ch3","N",01,0,0,"C","","mv_par03","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(_cPerg,.F.)
wnrel := SetPrint(cString,wnrel,_cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,.F.,.F.,Tamanho)
//                                                                  8   9  10  11    12
If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ ImpressÆo do dados.              ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RptDetail()},Titulo)// Substituido pelo assistente de conversao do AP5 IDE em 21/01/01 ==> 	RptStatus({|| Execute(RptDetail)},Titulo)
Return

Static Function RptDetail()
Local I:=0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO DOS DADOS             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DBSELECTAREA("LBY")
DBSETORDER(1)
IF DBSEEK(XFILIAL()+MV_PAR01)
	nlin:=Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,Limite)
	nlin:=nLin+1
	@nlin,00 PSAY "DATA EMISSAO..:"+DTOC(DATE())
	@nlin,90 PSAY "EMITENTE......:"+SUBSTR(CUSUARIO,7,15)
	nlin:= nlin+2
	@nlin,00 PSAY "NOME:"+LBY->LBY_NOME
	@nlin,46 PSAY "CPF...........:"+LBY->LBY_CPF
	@nlin,90 PSAY "DATA DE NASC..:"+DTOC(LBY->LBY_DTNASC)
	nlin:= nlin+2
	@nlin,00 PSAY "CATEGORIA CNH.:"+LBY->LBY_CATEGO
	@nlin,46 PSAY "NUMERO CNH....:"+LBY->LBY_NUMCNH
	nlin:= nlin+1
	@nlin,00 PSAY "VALIDADE EXAME:"+DTOC(LBY->LBY_DTVALE)
	@nlin,46 PSAY "VALIDADE MOPE.:"+DTOC(LBY->LBY_VENCTO)
	nlin:= nlin+1
	@nlin,00 PSAY "ULTIMA REVISAO:"+DTOC(LBY->LBY_DTREV)
	@nlin,46 PSAY "PROX. VISTORIA:"+DTOC(LBY->LBY_DTVIST)
	nlin:= nlin+2
	@nlin,0 PSAY REPLIC("-",216)
	nlin:=nlin+1
	@nlin,0 PSAY "ITENS EM DESACORDO "
	nlin:=nlin+1
	@nlin,0 PSAY "IT.   DESCRICAO                             |   IT.  DESCRICAO                           |   IT.  DESCRICAO                           "
	nlin:=nlin+1
	@nlin,00 PSAY REPLIC("-",216)
	nlin:=nlin+1
	
	// Armazena Itens em Desacordo Marcados
	Descr := alltrim(LBY->LBY_ITEMDE)
	
	// IMPRESSAO DOS ITENS DA TABELA
	aVetmat:={}
	
	_TABELA:="IE"
	DBSELECTAREA("SX5")
	DBSETORDER(1)
	IF 	SX5->(DBSEEK(XFILIAL()+_TABELA))
		
		_cont:=0
		_tot:=0
		
		WHILE _TABELA == SX5->X5_TABELA
			Control := alltrim(SX5->X5_CHAVE) + "/"
			IF LEN(ALLTRIM(SX5->X5_DESCRI))>27
				nTan:=27
				WHILE nTan > 0
					IF SUBSTR(SX5->X5_DESCRI,nTan,1)==" "
						EXIT
					ENDIF
					nTan:=nTan - 1
				ENDDO
				_Texto1:=Substr(sx5->x5_Descri,1,nTan)
				_Texto2:=Substr(sx5->x5_Descri,nTan+1,27)
				IF Control $ Descr
					AADD(aVetmat,{SX5->X5_CHAVE+"-",_Texto1,"          "})
					AADD(aVetmat,{"       ",_Texto2,"-->(X)    "})
					_CONT:=_CONT + 2
				ELSE
					IF MV_PAR02 == 1
						AADD(aVetmat,{SX5->X5_CHAVE+"-",_Texto1,"          "})
						AADD(aVetmat,{"       ",_Texto2,"-->( )    "})
						_CONT:=_CONT + 2
					ENDIF
				ENDIF
			ELSE
				IF Control $ Descr
					AADD(aVetmat,{SX5->X5_CHAVE+"-",SUBSTR(SX5->X5_DESCRI,1,27),"-->(X)    "})
					_CONT:=_CONT+1
				ELSE
					IF MV_PAR02==1
						AADD(aVetmat,{SX5->X5_CHAVE+"-",SUBSTR(SX5->X5_DESCRI,1,27),"-->( )    "})
						_CONT:=_CONT+1
					ENDIF
				ENDIF
			ENDIF
			DBSKIP()
		ENDDO
		
		
		IF LEN(aVetMat)>0
			WHILE _CONT/3 - INT(_CONT/3)<>0
				_CONT:=_CONT+1
				AADD(aVetmat,{"N","N","N"})
			ENDDO
			_TOT:=_CONT/3
			
			FOR I:=1 TO _TOT
				
				IF aVetmat[i,1]<>"N"
					@nlin,00 PSAY aVetMat[i,1]+aVetMat[i,2]+aVetMat[i,3]
				ENDIF
				@nlin,44 PSAY "|"
				IF aVetmat[i+_TOT,1]<>"N"
					@nlin,45 PSAY aVetMat[i+_TOT,1]+aVetMat[i+_TOT,2]+aVetMat[i+_TOT,3]
				ENDIF
				@nlin,89 PSAY "|"
				IF aVetmat[i+(2*_TOT),1]<>"N"
					@nlin,90 PSAY aVetMat[i+(2*_TOT),1]+aVetMat[i+(2*_TOT),2]+aVetMat[i+(2*_TOT),3]
				ENDIF
				nlin:=nLin+1
			NEXT
		ELSE
			nlin:=nLin+1
			@nlin,00 PSAY " NAO HA ITENS PENDENTES "
			nlin:=nLin+1
		ENDIF
	ENDIF
	@nlin,0 PSAY REPLIC("-",216)
	nlin:=nlin+1
	@nlin,00 PSAY "OBSERVACOES :"
	nlin:=nlin+1
	IF MV_PAR03 == 1
		@nlin,15 PSAY SUBSTR(ALLTRIM(LBY->LBY_HISLIB),1,117)+REPLIC("-",117-LEN(SUBSTR(ALLTRIM(LBY->LBY_HISLIB),1,117)))
		nlin:=nlin+2
		@nlin,15 PSAY SUBSTR(ALLTRIM(LBY->LBY_HISLIB),118,117)+REPLIC("-",117-LEN(SUBSTR(ALLTRIM(LBY->LBY_HISLIB),178,117)))
		nlin:=nlin+2
		@nlin,15 PSAY SUBSTR(ALLTRIM(LBY->LBY_HISLIB),235,117)+REPLIC("-",235-LEN(SUBSTR(ALLTRIM(LBY->LBY_HISLIB),235,117)))
		nlin:=nlin+2
	ELSE
		@nlin,15 PSAY REPLIC("-",117)
		nlin:=nlin+2
		@nlin,15 PSAY REPLIC("-",117)
		nlin:=nlin+2
		@nlin,15 PSAY REPLIC("-",117)
		nlin:=nlin+6
	ENDIF
	@nlin,01 PSAY "RESPONSAVEL PELA INSPECAO: "+LBY->LBY_RESLIB
	nlin:=nlin+4
	@nlin,00 PSAY "----------------------------------------         "
	nlin:=nlin+2
	@nlin,00 PSAY "             Assinatura                          "
	nlin:=nlin+1
	@nlin,00 PSAY REPLIC("-",216)
	nlin:=nlin+1
	@nlin,00 PSAY "                         O NAO CUMPRIMENTO DE QUALQUER UM DOS ITENS IMPEDE O CARREGAMENTO."
ELSE
	nlin:= Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho) + 1
	nlin:= nlin+6
	@nlin,10 PSAY "NAO EXISTE CPF INFORMADO"
ENDIF
nlin:=nlin+2
Roda(0," ",Tamanho)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta arquivos temporarios e Retorna Indices   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Set device to Screen
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se em disco, desvia para Spool         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1    // Se Saida para disco, ativa SPOOL
	Set Printer TO
	Commit
	ourspool(wnrel)
Endif
ms_flush()

RETURN
 