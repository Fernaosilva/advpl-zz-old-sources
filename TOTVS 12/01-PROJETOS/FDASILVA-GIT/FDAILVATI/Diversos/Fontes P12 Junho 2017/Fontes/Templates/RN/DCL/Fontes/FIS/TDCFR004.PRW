/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³          ³   Adalberto Moreno Batista    ³ Data ³06.05.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Emissao do ANEXO IV conforme convenio 54/02                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico PDV Brasil                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#include "rwmake.ch"
#include "TOPCONN.CH"

Template Function TDCFR004()

Local cDesc1	:= "Este programa tem como objetivo imprimir o ANEXO IV conforme legislacao para empresas que comercializam produtos derivados de petroleo"
Local titulo	:= "Anexo IV do Convenio 54/02"
Local imprime	:= .T.
Local aRegs		:= {}
Local I:=0, J:=0          
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private limite     := 132
Private tamanho    := "M"
Private nomeprog   := "TDCFR004" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo      := 15
Private aReturn    := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey   := 0
Private cPerg      := PadR("ANXIV",Len(SX1->X1_GRUPO)) 
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ANXIV" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString    := "LDI"
Private nLin
Private nPag


CHKTEMPLATE("DCLFIS")

//---- DELETE PERGUNTA CPR004 ----      
DbSelectArea("SX1")
SX1->(DbSetOrder(1))   

If SX1->(DbSeek("CFR004"))
	Do while Alltrim(SX1->X1_GRUPO) == "CFR004"
		RecLock("SX1",.F.)
		SX1->(dbDelete())
		MsUnLock()
		SX1->(DBSKIP())
	Enddo
EndIf    

//---- DELETE PERGUNTA ANEXIV ----      
DbSelectArea("SX1")
SX1->(DbSetOrder(1))   

If SX1->(DbSeek("ANEXIV"))
	Do while Alltrim(SX1->X1_GRUPO) == "ANEXIV"
		RecLock("SX1",.F.)
		SX1->(dbDelete())
		MsUnLock()
		SX1->(DBSKIP())
	Enddo
EndIf


//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//						"ANXIV"							Ù±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±

/*-----------------------"mv_par01"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Informar o Mês para gerar")
Aadd( aHelpPor, " o relatório Anexo IV ")
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "01","Mês:","Mês:","Mês:",;
	"mv_ch1","C",2,0,0,"G","Pertence('01/02/03/04/05/06/07/08/09/10/11/12')","","","","mv_par01","","","","",;
	"","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa)

/*-----------------------"mv_par02"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Informar o Ano para gerar")
Aadd( aHelpPor, " o relatório Anexo IV ")
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "02","Ano:","Ano:","Ano:",;
	"mv_ch2","C",4,0,0,"G",,"","","","mv_par02","","","","",;
	"","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa)    
	
/*-----------------------"mv_par03"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Informar o Grupo do Anexo (Chave)")       
Aadd( aHelpPor, " para geração do relatório Anexo IV - ")
Aadd( aHelpPor, " ÁLCOOL ETÍLICO ANIDRO")
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "03","Grupo do Anexo:","Grupo do Anexo:","Grupo do Anexo:",;
	"mv_ch3","C",5,0,0,"G","ValidSX1mv(mv_par03)","","","","mv_par03","","","","",;
	"","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa)   
	
	
/*-----------------------"mv_par03"--------------------------*/

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Informar o Grupo do Anexo (Chave)")       
Aadd( aHelpPor, " para geração do relatório Anexo IV - ")
Aadd( aHelpPor, " COMBUSTÍVEL BIODIESEL-B100  ")
HelpEng	:=	aHelpSpa	:=	aHelpPor
      
PutSx1(cPerg, "04","Grupo do Anexo:","Grupo do Anexo:","Grupo do Anexo:",;
	"mv_ch4","C",5,0,0,"G","ValidSX1mv(mv_par04)","","","","mv_par04","","","","",;
	"","","","","","","","","","",""," ",aHelpPor,aHelpEng,aHelpSpa) 		

Pergunte("CFAIMP",.F.)
mv_tpemp	:= mv_par01
mv_nome		:= mv_par02
mv_cpf		:= mv_par03
mv_rg		:= mv_par04
mv_ufrg		:= mv_par05
mv_cargo	:= mv_par06
mv_fone		:= mv_par07

if Pergunte(cPerg,.T.)

	If Empty(MV_PAR03) .And. Empty(MV_PAR04)
   		Alert("Informe uma chave, para impressão do relatório!")
		Pergunte(cPerg,.T.)
	Endif            
	
	wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,"","",.F.,,.F.,Tamanho,,.F.)
	
	If nLastKey == 27
		Return
	Endif
	
	SetDefault(aReturn,cString)
	
	If nLastKey == 27
		Return
	Endif
	
	nTipo := If(aReturn[4]==1,15,18)      

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RptStatus({|| RunReport() },Titulo)
endif
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ RunReport    ³                               ³      ³          ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RunReport()
Local _cQuery, aCad, nBase
Local _aLCab	:= T_LOAnexo("C",4)
Local _aLQd2   	:= {}
Local _aLRod   	:= T_LOAnexo("R")
Local aSubT    	:= {0,0,0,0}
Local aTotG    	:= {0,0,0,0}

Local _cListaMV3 := "" 
Local _cListaMV4 := ""

Local _aPxChvMV3 	:= IIf (!Empty(mv_par03),ListaIN(mv_par03),{}) // Filtra da função ListaIN - colhendo em um Array os Subprodutos de tal chave.
Local _aPxChvMV4 	:= IIf (!Empty(mv_par04),ListaIN(mv_par04),{}) // Filtra da função ListaIN - colhendo em um Array os Subprodutos de tal chave.

Local nA 		:= 0
Local nB 		:= 0

Private cEst

//                    1         2         3         4         5         6         7         8         9         0         1         2         3
//           123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789
aAdd(_aLQd2,'                                           2 - RELACAO DOS RECEBIMENTOS NO PERIODO')
aAdd(_aLQd2,'+------+--------------------+                                                         +--------------------+---------------------+')
aAdd(_aLQd2,'| CNPJ | ################## |                                                         | INSCRICAO ESTADUAL | ################### |')
aAdd(_aLQd2,'+------+-------+------------+---------------------------------------------------------+--------------------+---------------------+')
aAdd(_aLQd2,'| RAZAO SOCIAL | ############################################################################################################### |')
aAdd(_aLQd2,'+----------+---+-------------------------------------------------------------------------------------------------------+----+----+')
aAdd(_aLQd2,'| ENDERECO | ######################################################################################################### | UF | ## |')
aAdd(_aLQd2,'+----------+--------+-------+-----+----------+--------------+--------------+--------------+---------------+------+----+----+-----+')
aAdd(_aLQd2,'|    NOTA FISCAL    | CFOP  |FRETE| PLACAS DO|QUANTIDADE    |     VALOR    |     VALOR DA |       BASE DE | ALI- |         ICMS  |')
aAdd(_aLQd2,'| NUMERO | DATA     |       |     | VEICULO  |   DE AEAC    |    UNITARIO  |     OPERACAO |       CALCULO | QUO- |       DEVIDO  |')
aAdd(_aLQd2,'|        |          |       |     | TRANSP.  |              |              |              |               | TA   |               |')
aAdd(_aLQd2,'+--------+----------+-------+-----+----------+--------------+--------------+--------------+---------------+------+---------------+')
aAdd(_aLQd2,'| ###### | ######## | ##### |  #  | ######## |############# |############# |############# |#############  |  ##  |############## |')
aAdd(_aLQd2,'+-------------------+-------+-----+----------+--------------+--------------+--------------+---------------+------+---------------+')
aAdd(_aLQd2,'| TOTAL DO REMETENTE                         |############# |              |############# |############## |      |############## |')
aAdd(_aLQd2,'+--------------------------------------------+--------------+--------------+--------------+---------------+------+---------------+')
aAdd(_aLQd2,'| TOTAL DOS RECEBIMENTOS                     |############# |              |############# |############## |      |############## |')
aAdd(_aLQd2,'+--------------------------------------------+--------------+--------------+--------------+---------------+------+---------------+')


// Ordena em uma lista para tratamento na Query  

If !Empty(_aPxChvMV3)
	For nA := 1 To Len(_aPxChvMV3)  
   		_cListaMV3 += "'"    
		_cListaMV3 += _aPxChvMV3[nA]
   		_cListaMV3 += "'"    			
		IIf(nA <> Len(_aPxChvMV3),_cListaMV3 += ",",)                           
	Next 
Else
   _cListaMV3 := "''"
Endif 

// Ordena em uma lista para tratamento na Query
If !Empty(_aPxChvMV4)
	For nB := 1 To Len(_aPxChvMV4)  
   		_cListaMV4 += "'"    
		_cListaMV4 += _aPxChvMV4[nB]
   		_cListaMV4 += "'"    			
		IIf(nB <> Len(_aPxChvMV4),_cListaMV4 += ",",)                           
	Next 
Else
   _cListaMV4 := "''"
Endif 

	

#IFDEF TOP
	//Selecionando as informacoes para impressao do ANEXO IV
	_cQuery := "SELECT * "
	_cQuery += "FROM "+RetSQLName("LDI")+" LDI "
	_cQuery += "WHERE LDI.LDI_FILIAL = '"+xFilial("LDI")+"'"
	_cQuery +=       " AND LDI.LDI_ANOMES = '"+mv_par02+mv_par01+"'"
	_cQuery +=       " AND (LDI.LDI_COD IN ("+_cListaMV3+") " 
	_cQuery +=       " OR LDI.LDI_COD IN ("+_cListaMV4+")) "
	_cQuery +=       " AND LDI.LDI_EST <> '"+SM0->M0_ESTENT+"'"
	_cQuery +=       " AND LDI.LDI_TPMOV = '1'"  //Somente registros de entrada
	_cQuery +=       " AND LDI.LDI_TPDORI <> 'C' "  //nao considerar Notas de Re-processamento/devolucao
	_cQuery +=       " AND LDI.D_E_L_E_T_ <> '*' "
	_cQuery += "ORDER BY LDI.LDI_EST, LDI.LDI_CNPJ, LDI.LDI_DOC"
	
	// Verificando se a existencia da area TRB
	if Select("TRB") > 0
		dbSelectArea("TRB")
		dbCloseArea()
	endif
	// Criando a tabela temporaria
	_cQuery := ChangeQuery(_cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,_cQuery),"TRB", .F., .T.)
	
#ELSE
	_cQuery := ""
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo Temporario                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_aTRB := {}
	AADD(_aTRB,{"LDI_EST"    ,"C",02,0})
	AADD(_aTRB,{"LDI_TPDEST" ,"C",01,0})
	AADD(_aTRB,{"LDI_CLIFOR" ,"C",06,0})
	AADD(_aTRB,{"LDI_LOJA"   ,"C",02,0})
	AADD(_aTRB,{"LDI_CNPJ"   ,"C",14,0})
	AADD(_aTRB,{"LDI_TOTAL"  ,"N",12,2})
	AADD(_aTRB,{"LDI_DOC"    ,"C",06,0})
	AADD(_aTRB,{"LDI_EMISSA" ,"C",08,0})
	AADD(_aTRB,{"LDI_CFOP"   ,"C",05,0})
	AADD(_aTRB,{"LDI_FRETE"  ,"C",01,0})
	AADD(_aTRB,{"LDI_QTDE"   ,"N",09,0})
	AADD(_aTRB,{"LDI_VLUNIT" ,"N",12,2})
	AADD(_aTRB,{"LDI_PMPFD"  ,"N",8,4})
	AADD(_aTRB,{"LDI_ALIQD"  ,"N",6,2})
	
	// Verificando se a existencia da area TRB
	if Select("TRB") > 0
		dbSelectArea("TRB")
		dbCloseArea()
	endif

	c_ArqTRB := CriaTrab(_aTRB,.t.)
	dbUseArea(.t.,,c_ArqTRB,"TRB")
	dbSelectArea("TRB")
	IndRegua("TRB",c_ArqTRB,"LDI_EST+LDI_CNPJ+LDI_DOC",,,"Criando Indice...")
	
	dbSelectArea("LDI")
	dbSetOrder(1)
	If dbSeek(xFilial("LDI")+MV_PAR02+MV_PAR01)
		Do While !eof() .and. LDI->LDI_FILIAL == SM0->M0_CODFIL .AND. ;
			LDI->LDI_ANOMES == MV_PAR02+MV_PAR01
			
			//somente o produto especificado na Tabela como Alcool Anidro 
			If !(LDI->LDI_COD $ _cListaMV3) .Or. !(LDI->LDI_COD $ _cListaMV4)
				dbSkip()
				Loop
			EnDif
			
			//somente operacoes interestaduais 
			If LDI->LDI_EST == SM0->M0_ESTENT
				dbSkip()
				Loop
			EnDif
			
			//somente Notas de Entrada    
			If LDI->LDI_TPMOV <> "1"
				dbSkip()
				Loop
			EnDif
			
			//nao considerar notas de reprocesamento/devolução
			if LDI->LDI_TPDORI $ "C"
				dbSkip()
				Loop
			enDif

			dbSelectArea("TRB")
			RecLock("TRB",.T.)
			TRB->LDI_EST 	:= LDI->LDI_EST
			TRB->LDI_TPDEST	:= LDI->LDI_TPDEST
			TRB->LDI_CLIFOR	:= LDI->LDI_CLIFOR
			TRB->LDI_LOJA	:= LDI->LDI_LOJA
			TRB->LDI_CNPJ	:= LDI->LDI_CNPJ
			TRB->LDI_TOTAL	:= LDI->LDI_TOTAL
			TRB->LDI_DOC	:= LDI->LDI_DOC
			TRB->LDI_EMISSA	:= DTOS(LDI->LDI_EMISSA)
			TRB->LDI_CFOP	:= LDI->LDI_CFOP
			TRB->LDI_FRETE	:= LDI->LDI_FRETE
			TRB->LDI_QTDE	:= LDI->LDI_QTDE
			TRB->LDI_VLUNIT	:= LDI->LDI_VLUNIT
			TRB->LDI_PMPFD  := LDI->LDI_PMPFD
			TRB->LDI_ALIQD  := LDI->LDI_ALIQD
			msUnlock()
			
			dbSeLectArea("LDI") 
			dbSkip()
			Loop
		Enddo
	EnDif
	
#ENDIF

dbSelectArea("TRB")
dbGoTop()
if !eof()
	do while !eof()
		If lAbortPrint
			@ nLin,00 PSay "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		//Definindo as variaveis
		nPag 		:= 1
		nLin		:= 100
		cEst		:= TRB->LDI_EST
		aTotG		:= {0,0,0,0}

		dbSelectArea("TRB")
		ImpCab(_aLCab)
		do while !eof() .and. TRB->LDI_EST = cEst
			if nLin > 70
				ImpCab(_aLCab)
			endif
			
			if TRB->LDI_TPDORI = 'F'  //pode indicar (F)ornecedor ou (C)liente
				aCad := GetAdvFVal("SA2",{"A2_INSCR","A2_NOME","A2_END","A2_MUN","A2_CEP"},xFilial("SA2")+TRB->LDI_CNPJ,3)
			else
				aCad := GetAdvFVal("SA1",{"A1_INSCR","A1_NOME","A1_END","A1_MUN","A1_CEP"},xFilial("SA1")+TRB->LDI_CNPJ,3)
			endif
			
			
			FmtLin({},																_aLQd2[01],,,@nLin)
			FmtLin({},																_aLQd2[02],,,@nLin)
			FmtLin({TRB->LDI_CNPJ,aCad[1]},												_aLQd2[03],,,@nLin)
			FmtLin({},																_aLQd2[04],,,@nLin)
			FmtLin({aCad[2]},														_aLQd2[05],,,@nLin)
			FmtLin({},																_aLQd2[06],,,@nLin)
			FmtLin({AllTrim(aCad[3])+" - "+AllTrim(aCad[4])+", CEP: "+aCad[5],;
			TRB->LDI_EST},														_aLQd2[07],,,@nLin)
			FmtLin({},																_aLQd2[08],,,@nLin)
			FmtLin({},																_aLQd2[09],,,@nLin)
			FmtLin({},																_aLQd2[10],,,@nLin)
			FmtLin({},																_aLQd2[11],,,@nLin)
			FmtLin({},																_aLQd2[12],,,@nLin)
			cCNPJ	:= TRB->LDI_CNPJ
			aSubT	:= {0,0,0,0}
			
			do while !eof() .and. TRB->LDI_EST=cEst .and. TRB->LDI_CNPJ = cCNPJ
				nBase := TRB->LDI_TOTAL/((100-TRB->LDI_ALIQD)/100)
				FmtLin({TRB->LDI_DOC,;
				T_STOD(TRB->LDI_EMISSA),;
				TRB->LDI_CFOP,;
				iif(Empty(TRB->LDI_FRETE),"1","2"),;
				"",;
				Transf(TRB->LDI_QTDE,"@E 99,999,999.99"),;
				Transf(TRB->LDI_VLUNIT,"@E 99,999,999.99"),; //7  VL UNI
				Transf(TRB->LDI_TOTAL,"@E 99,999,999.99"),;  //8  VL OP
				Transf(nBase,"@E 99,999,999.99"),;  // BASE
				Transf(TRB->LDI_ALIQD,"99"),;    //ALID
				Transf(nBase*(TRB->LDI_ALIQD/100),"@E 99,999,999.99")},	_aLQd2[13],,,@nLin) //ICM DEV
				FmtLin({},														_aLQd2[14],,,@nLin)
				aSubT[1] += TRB->LDI_QTDE
				aSubT[2] += TRB->LDI_TOTAL
				aSubT[3] += nBase
				aSubT[4] += nBase*(TRB->LDI_ALIQD/100)
				aTotG[1] += TRB->LDI_QTDE
				aTotG[2] += TRB->LDI_TOTAL
				aTotG[3] += nBase
				aTotG[4] += nBase*(TRB->LDI_ALIQD/100)
				dbSkip()         

				if nLin > 70
					ImpCab(_aLCab)
				endif
		
			enddo
			FmtLin({Transf(aSubT[1],"@E 99,999,999.99"),;
			Transf(aSubT[2],"@E 99,999,999.99"),;
			Transf(aSubT[3],"@E 99,999,999.99"),;
			Transf(aSubT[4],"@E 99,999,999.99")},	_aLQd2[15],,,@nLin)
			FmtLin({},										_aLQd2[16],,,@nLin)
		enddo
		FmtLin({Transf(aTotG[1],"@E 99,999,999.99"),;
		Transf(aTotG[2],"@E 99,999,999.99"),;
		Transf(aTotG[3],"@E 99,999,999.99"),;
		Transf(aTotG[4],"@E 99,999,999.99")},	_aLQd2[17],,,@nLin)
		FmtLin({},										_aLQd2[18],,,@nLin)
		//Imprimindo o rodape
		T_IRodAnexo(_aLRod)
		
	enddo
	
else
	
	nPag 		:= 1
	ImpCab(_aLCab)
	nLin++
	T_ISemMovAnexo()
	T_IRodAnexo(_aLRod)
	
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Set Device to Screen

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ ImpCab       ³                               ³      ³          ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpCab(_aLCab)
nLin := 0
FmtLin({},															_aLCab[01],,,@nLin)
FmtLin({},															_aLCab[02],,,@nLin)
FmtLin({},															_aLCab[03],,,@nLin)
FmtLin({T_NomeMes(Val(mv_par01)),;
mv_par02,;
cEst,;
Str(nPag++,2)},														_aLCab[04],,,@nLin)
FmtLin({},															_aLCab[05],,,@nLin)
FmtLin({},															_aLCab[06],,,@nLin)
FmtLin({},															_aLCab[07],,,@nLin)
FmtLin({Transf(SM0->M0_CGC,"@R 99.999.999/9999-99"),;
SM0->M0_INSC},												_aLCab[08],,,@nLin)
FmtLin({},															_aLCab[09],,,@nLin)
FmtLin({SM0->M0_NOMECOM},											_aLCab[10],,,@nLin)
FmtLin({},															_aLCab[11],,,@nLin)
FmtLin({AllTrim(SM0->M0_ENDENT)+" - "+AllTrim(SM0->M0_COMPENT)+" - "+AllTrim(SM0->M0_CIDENT),;
SM0->M0_ESTENT},											_aLCab[12],,,@nLin)
FmtLin({},															_aLCab[13],,,@nLin)
Return()
