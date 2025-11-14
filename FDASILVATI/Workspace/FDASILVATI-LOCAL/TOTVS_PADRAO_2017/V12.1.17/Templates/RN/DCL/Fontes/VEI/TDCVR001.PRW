/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ TDCVR001 ³ Autor ³ TI0941 - ANTONIO CORD.³ Data ³JULHO/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Folha de Vistoria de Caminhoes                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SX5 - LBW                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³UpDate    ³ Especifico Template Combustiveis Veiculos                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

#include "rwmake.ch"

Template Function TDCVR001()
 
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
cDesc2    := PadC("informacoes de caminhoes vistoriados.........             ",74)
cDesc3    := PadC("Template Combustiveis Veiculos                            ",74)
wnrel     := "CVR001"
cPerg     := "CVR001"
nomeprog  := "TDCVR001"
nLastkey  :=  0
cString   := "LBW"
aReturn   := {"Branco",1,"Comercial",2,2,1,"",1}
li        :=  66
lContinua := .T.
m_pag     := 1
Caracter  := 18
Titulo    := PadC("INSPECAO DE VEICULOS",74)
Cabec1    := ""
Cabec2    := ""
_cPerg:="CVR001"



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas para parƒmetros                      ³
//³ mv_par01  // Placa do veiculo                             ³
//³ mv_par02  // Imprime somente os Itens pendentes ou todos  ³
//³ mv_par03  // Com ou sem observacao                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//PutSx1( _cPerg,"01","Placa......... ?","","","mv_ch1","C",07,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","LBW","")
//PutSx1( _cPerg,"02","Imprime....... ?","","","mv_ch2","N",01,0,0,"C","","mv_par02","Todos Itens","","","","","So Pendentes","","","","","","","","","","","","","")
//PutSx1( _cPerg,"03","Com Obs....... ?","","","mv_ch3","N",01,0,0,"C","","mv_par03","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","")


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


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do dados.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RptDetail()},Titulo)
Return

Static Function RptDetail()
Local I:=0

DBSELECTAREA("LBW")
DBSETORDER(1)
IF DBSEEK(XFILIAL("LBW")+MV_PAR01)
	nlin:=Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,Limite)
	nlin:=nLin+1
	@nlin,01 PSAY "PLACA........:"+LBW->LBW_PLACA
	@nlin,35 PSAY "DATA EMISSAO.:"+DTOC(DATE())
	@nlin,70 PSAY "EMITENTE.....:"+SUBSTR(CUSUARIO,7,15)
	nlin:= nlin+1
	@nlin,01 PSAY "VEICULO......:"+LBW->LBW_MARCA
	@nlin,35 PSAY "ANO FAB......:"+LBW->LBW_ANOFAB
	@nlin,70 PSAY "TIPO.........:"+IIF(LBW->LBW_TIPO=='CV',"CAVALO",IIF(LBW->LBW_TIPO=="TR","TRUCK","CARRETA"))
	nlin:= nlin+1
	@nlin,01 PSAY "ESPECIFI.....: "+ALLTRIM(LBW->LBW_DESCRI)
	nlin:= nlin+1
	IF LBW->LBW_TIPO<>"CV"
		@nlin,01  PSAY "CAPACIDADE...: "+STR(LBW->LBW_CAPTOT,6)
		nlin:= nlin+1
		@nlin,01  PSAY "COMP01.......: "+STR(LBW->LBW_COMP01,6)
		@nlin,35  PSAY "COMP02.......: "+STR(LBW->LBW_COMP02,6)
		@nlin,70  PSAY "COMP03.......: "+STR(LBW->LBW_COMP03,6)
		IF LBW->LBW_COMP04 <> 0
			nlin:= nlin+1
			@nlin,01  PSAY "COMP04.......: "+STR(LBW->LBW_COMP04,6)
			@nlin,35  PSAY "COMP05.......: "+STR(LBW->LBW_COMP05,6)
			@nlin,70  PSAY "COMP06.......: "+STR(LBW->LBW_COMP06,6)
		ENDIF
		nlin:= nlin+2
	ENDIF
	@nlin,01 PSAY "TRANSP.......: "+LBW->LBW_TRANSP+" / "+LBW->LBW_NOMTRA
	@nlin,70 PSAY "FRETE........: "+IIF(LBW->LBW_TFRETE=="C","CIF","FOB")
	nlin:=nlin+1
	@nlin,0 PSAY REPLIC("-",220)
	nlin:=nlin+1
	@nlin,0 PSAY "ITENS EM DESACORDO "
	nlin:=nlin+1
	@nlin,0 PSAY "IT.   DESCRIACAO                            |   IT.  DESCRICAO                            |   IT.  DESCRICAO                           "
	nlin:=nlin+1
	@nlin,00 PSAY REPLIC("-",220)
	nlin:=nlin+1
	
	// Armazena Itens em Desacordo Marcados
	Descr := alltrim(LBW->LBW_ITEMDE)
	
	// IMPRESSAO DOS ITENS DA TABELA
	aVetmat:={}
	_TABELA:=IIF(LBW->LBW_TFRETE=="F","IC","ID")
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
	@nlin,0 PSAY REPLIC("-",220)
	nlin:=nlin+1
	@nlin,00 PSAY "OBSERVACOES :"
	nlin:=nlin+1
	IF MV_PAR03 == 1
		@nlin,15 PSAY SUBSTR(ALLTRIM(LBW->LBW_HISLIB),1,117)+REPLIC("-",117-LEN(SUBSTR(ALLTRIM(LBW->LBW_HISLIB),1,117)))
		nlin:=nlin+2
		@nlin,15 PSAY SUBSTR(ALLTRIM(LBW->LBW_HISLIB),118,117)+REPLIC("-",117-LEN(SUBSTR(ALLTRIM(LBW->LBW_HISLIB),178,117)))
		nlin:=nlin+2
		@nlin,15 PSAY SUBSTR(ALLTRIM(LBW->LBW_HISLIB),235,117)+REPLIC("-",235-LEN(SUBSTR(ALLTRIM(LBW->LBW_HISLIB),235,117)))
		nlin:=nlin+2
	ELSE
		@nlin,15 PSAY REPLIC("-",117)
		nlin:=nlin+2
		@nlin,15 PSAY REPLIC("-",117)
		nlin:=nlin+2
		@nlin,15 PSAY REPLIC("-",117)
		nlin:=nlin+2
	ENDIF
	//@nlin,15 PSAY " MOTORISTA: "+SZI->ZI_NOMEMOT
	@nlin,70 PSAY "RESPONSAVEL PELA INSPECAO: "+LBW->LBW_RESLIB
	nlin:=nlin+2
	@nlin,00 PSAY "               ----------------------------------------           "
	nlin:=nlin+2
	@nlin,00 PSAY "                              Assinatura                          "
	nlin:=nlin+1
	@nlin,00 PSAY REPLIC("-",220)
	nlin:=nlin+1
	@nlin,00 PSAY "                       O NAO CUMPRIMENTO DE QUALQUER UM DOS ITENS IMPEDE O CARREGAMENTO"
ELSE
	nlin:= Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho) + 1
	nlin:= nlin+6
	@nlin,10 PSAY "NAO EXISTE PLACA INFORMADA"
ENDIF
nlin:=nlin+2
Roda(0," ",Tamanho)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta arquivos temporarios e Retorna Indices   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Set device to Screen
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se em disco, desvia para Spool   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1    // Se Saida para disco, ativa SPOOL
	Set Printer TO
	Commit
	ourspool(wnrel)
Endif
ms_flush()

RETURN

